// SPDX-License-Identifier: GPL-3.0-only
package main

import (
	"bufio"
	"crypto/pbkdf2"
	"crypto/rand"
	"crypto/sha256"
	"crypto/subtle"
	"crypto/tls"
	"embed"
	"encoding/base64"
	"encoding/json"
	"fmt"
	"golang.org/x/term"
	"io"
	"log"
	"net"
	"net/http"
	"net/http/httputil"
	"net/netip"
	"net/url"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"strings"
	"sync"
	"time"
)

//go:embed web/*
var ui embed.FS

type Config struct {
	Language                                                     string
	Mode, Address, Host, Cert, Key, Salt, Hash, EngineToken, App string
	Auto                                                         bool
}

const backend = "127.0.0.1:7283"

func must(e error) {
	if e != nil {
		log.Fatal(e)
	}
}
func token() string {
	b := make([]byte, 32)
	_, e := rand.Read(b)
	must(e)
	return base64.RawURLEncoding.EncodeToString(b)
}
func hash(p, s string) string {
	b, e := pbkdf2.Key(sha256.New, p, []byte(s), 600000, 32)
	must(e)
	return base64.StdEncoding.EncodeToString(b)
}

var reader = bufio.NewReader(os.Stdin)

func ask(q, d string) string {
	fmt.Printf("  %s [%s] > ", q, d)
	s, e := reader.ReadString('\n')
	must(e)
	s = strings.TrimSpace(s)
	if s == "" {
		return d
	}
	return s
}
func secret() string {
	fmt.Print("  " + words(language())[3] + " (***) > ")
	b, e := term.ReadPassword(int(os.Stdin.Fd()))
	fmt.Println()
	must(e)
	return string(b)
}
func valid(p string, public bool) bool {
	return strong(p, public)
}
func setup(app string) {
	lang := language()
	t := words(lang)
	fmt.Printf("\n  ARCAE   /   %s   ·   %s\n  -----------------------------------\n", t[19], t[0])
	fmt.Printf("  1  %s\n  2  %s\n  3  Tailscale\n  4  %s\n  5  %s + Tailscale\n", t[11], t[12], t[13], t[12])
	fmt.Println(explain(lang, "  Enter accepts the value in brackets. y = yes, n = no.", "  回车采用方括号中的默认值。y 表示是，n 表示否。手机在家使用选 2，外出选 3。", "  按 Enter 採用預設值。y 表示是，n 表示否。在家使用選 2，外出選 3。", "  Enter = [ ]   y = ✓   n = ✗"))
	c := Config{Language: lang, App: app, Salt: token(), EngineToken: token()}
	var old Config
	if b, e := os.ReadFile("config.json"); e == nil {
		if json.Unmarshal(b, &old) == nil && old.EngineToken != "" {
			c.EngineToken = old.EngineToken
		}
	}
	for {
		c.Mode = ask(t[10], "1")
		if len(c.Mode) == 1 && strings.Contains("12345", c.Mode) {
			break
		}
		fmt.Println(t[23])
	}
	switch c.Mode {
	case "1":
		c.Address = "127.0.0.1:8787"
	case "2", "3", "5":
		var addrs []string
		if c.Mode != "3" {
			addrs = append(addrs, pickIP(t, false)+":8787")
		}
		if c.Mode != "2" {
			addrs = append(addrs, pickIP(t, true)+":8787")
		}
		c.Address = strings.Join(addrs, ",")
	case "4":
		c.Address = "0.0.0.0:8443"
		name := strings.ToLower(ask(explain(lang, "Public DNS name", "公网域名", "公開網域名稱", "DNS"), ""))
		if !regexp.MustCompile("^[a-z0-9-]+([.][a-z0-9-]+)+$").MatchString(name) {
			log.Fatal(t[23] + " DNS")
		}
		c.Host = name + ":8443"
		c.Cert = ask(explain(lang, "Full chain PEM path", "完整证书链 PEM 路径", "完整憑證鏈 PEM 路徑", "fullchain.pem"), "")
		c.Key = ask(explain(lang, "Private key PEM path", "私钥 PEM 路径", "私密金鑰 PEM 路徑", "privkey.pem"), "")
		pair, e := tls.LoadX509KeyPair(c.Cert, c.Key)
		must(e)
		must(pair.Leaf.VerifyHostname(name))
		if time.Now().After(pair.Leaf.NotAfter) || time.Now().Before(pair.Leaf.NotBefore) {
			log.Fatal(t[23] + " TLS")
		}
		if ask(t[24], "—") != "HTTPS" {
			log.Fatal(t[19] + " ×")
		}
	default:
		log.Fatal("Unknown mode")
	}
	fmt.Println("\n  02   " + t[3])
	fmt.Println(explain(lang, "  Private: 4–12 digits or a passphrase of 16+ characters. Public: 16+ characters. Max 128 UTF-8 bytes.", "  内网可用 4–12 位数字或至少 16 个字符的口令。公网只能用后者。最多 128 个 UTF-8 字节。输入时不会显示字符。", "  內網可用 4–12 位數字或至少 16 個字元的密碼。公開模式只能用後者。最多 128 個 UTF-8 位元組。輸入時不顯示字元。", "  PIN 4–12 (0–9) / 🔑 ≥16  ·  HTTPS ≥16  ·  UTF-8 ≤128 B"))
	var p string
	if yes(t[14], t) {
		p = token()[:24]
		fmt.Println("  " + t[17] + " → " + p)
		ask(t[16], "Enter")
	} else {
		for {
			p = secret()
			if !valid(p, c.Mode == "4") {
				fmt.Println(t[23])
				continue
			}
			fmt.Println("  " + t[16])
			if p == secret() {
				break
			}
			fmt.Println(t[7])
		}
	}
	c.Hash = hash(p, c.Salt)
	c.Auto = yes(t[15], t)
	b, e := json.MarshalIndent(c, "", "  ")
	must(e)
	must(os.WriteFile("config.new", b, 0600))
	must(os.Rename("config.new", "config.json"))
	for _, addr := range strings.Split(c.Address, ",") {
		fmt.Println("  "+t[20]+"  → ", origin(c, addr))
	}
}

var cg = netip.MustParsePrefix("100.64.0.0/10")

func origin(c Config, addr string) string {
	if c.Mode == "4" {
		return "https://" + c.Host
	}
	return "http://" + addr
}
func allowed(addr, remote string) bool {
	a, e := netip.ParseAddrPort(addr)
	r, f := netip.ParseAddrPort(remote)
	if e != nil || f != nil {
		return false
	}
	ip := a.Addr()
	other := r.Addr()
	switch {
	case ip.IsUnspecified():
		return true
	case ip.IsLoopback():
		return other.IsLoopback()
	case cg.Contains(ip):
		return cg.Contains(other)
	case ip.IsPrivate():
		nets, _ := net.InterfaceAddrs()
		for _, n := range nets {
			p, e := netip.ParsePrefix(n.String())
			if e == nil && p.Addr() == ip && p.Contains(other) && other.IsPrivate() {
				return true
			}
		}
	}
	return false
}

var engineMu sync.Mutex
var running bool

func wake(c Config) bool {
	engineMu.Lock()
	defer engineMu.Unlock()
	ready := func() bool {
		con, e := net.DialTimeout("tcp", backend, 300*time.Millisecond)
		if e != nil {
			return false
		}
		con.Close()
		return true
	}
	if ready() {
		if running {
			return true
		}
		// Refuse to proxy an existing stock engine without its own session guard.
		client := http.Client{Timeout: 2 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse }}
		res, err := client.Get("http://" + backend + "/api/state")
		if err != nil {
			return false
		}
		res.Body.Close()
		return res.StatusCode == 403
	}
	if !running {
		cmd := exec.Command(filepath.Join(c.App, "python", "python.exe"), filepath.Join(c.App, "engine", "main.py"), "--no-browser", "--host", "127.0.0.1", "--port", "7283")
		cmd.Dir = c.App
		cmd.Env = append(os.Environ(), "SAVEGARAGE_DESKTOP=1", "SAVEGARAGE_TOKEN="+c.EngineToken, "SAVEGARAGE_LIFELINE=")
		hide(cmd)
		if e := cmd.Start(); e != nil {
			log.Print("Engine launch failed")
			return false
		}
		running = true
		go func() { cmd.Wait(); engineMu.Lock(); running = false; engineMu.Unlock() }()
	}
	for i := 0; i < 100; i++ {
		time.Sleep(200 * time.Millisecond)
		if ready() {
			return true
		}
	}
	return false
}
func main() {
	if len(os.Args) >= 3 && os.Args[1] == "setup" {
		setup(os.Args[2])
		return
	}
	if f, err := os.OpenFile("gateway.log", os.O_APPEND|os.O_CREATE|os.O_WRONLY, 0600); err == nil {
		log.SetOutput(f)
	}
	var c Config
	b, e := os.ReadFile("config.json")
	must(e)
	must(json.Unmarshal(b, &c))
	if c.Hash == "" || c.EngineToken == "" {
		log.Fatal("Incomplete config")
	}
	for _, addr := range strings.Split(c.Address, ",") {
		if c.Mode != "4" && (!strings.HasSuffix(addr, ":8787") || strings.HasPrefix(addr, "0.0.0.0")) {
			log.Fatal("Unsafe binding")
		}
		go func() {
			s := http.Server{Addr: addr, Handler: handler(c, addr), ReadHeaderTimeout: 8 * time.Second, ReadTimeout: 5 * time.Minute, IdleTimeout: 60 * time.Second, MaxHeaderBytes: 32768, TLSConfig: &tls.Config{MinVersion: tls.VersionTLS12}}
			for {
				log.Println("Listening", origin(c, addr))
				var e error
				if c.Mode == "4" {
					e = s.ListenAndServeTLS(c.Cert, c.Key)
				} else {
					e = s.ListenAndServe()
				}
				log.Print(e)
				time.Sleep(15 * time.Second)
			}
		}()
	}
	select {}
}
func handler(c Config, addr string) http.Handler {
	login := screen(c.Language)
	base := origin(c, addr)
	u, _ := url.Parse(base)
	secure := u.Scheme == "https"
	sessions := map[string]time.Time{}
	var mu sync.Mutex
	var failures []time.Time
	limit := make(chan struct{}, 2)
	dest, _ := url.Parse("http://" + backend)
	proxy := &httputil.ReverseProxy{Transport: &http.Transport{MaxConnsPerHost: 4, DisableKeepAlives: true, ResponseHeaderTimeout: 5 * time.Minute}, Rewrite: func(p *httputil.ProxyRequest) {
		p.SetURL(dest)
		p.Out.Host = backend
		p.Out.Header.Del("Cookie")
		p.Out.Header.Del("Authorization")
		p.Out.Header.Set("X-SaveGarage-Token", c.EngineToken)
		if p.In.Header.Get("Origin") != "" {
			p.Out.Header.Set("Origin", dest.String())
		}
	}, ModifyResponse: func(r *http.Response) error {
		r.Header.Del("Set-Cookie")
		r.Header.Set("X-Frame-Options", "DENY")
		r.Header.Set("Referrer-Policy", "same-origin")
		return nil
	}}
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Cache-Control", "no-store")
		w.Header().Set("X-Frame-Options", "DENY")
		w.Header().Set("Referrer-Policy", "same-origin")
		w.Header().Set("X-Content-Type-Options", "nosniff")
		deny := func() { http.Error(w, "Forbidden", 403) }
		if !allowed(addr, r.RemoteAddr) || r.Host != u.Host || r.URL.IsAbs() || strings.HasPrefix(r.URL.Path, "//") {
			deny()
			return
		}
		o := r.Header.Get("Origin")
		if (o != "" && o != base) || (r.Method == "POST" && o != base) || r.Header.Get("Sec-Fetch-Site") == "cross-site" && r.URL.Path != "/" {
			deny()
			return
		}
		if r.Method != "GET" && r.Method != "POST" && r.Method != "HEAD" {
			deny()
			return
		}
		page := func(status int, msg string) {

			w.Header().Set("Content-Type", "text/html; charset=utf-8")
			w.WriteHeader(status)
			io.WriteString(w, strings.ReplaceAll(login, "{{error}}", msg))
		}
		if r.Method != "POST" {
			switch r.URL.Path {
			case "/favicon.ico", "/apple-touch-icon.png", "/arcae.svg":
				http.ServeFileFS(w, r, ui, "web"+r.URL.Path)
				return
			case "/pair":
				http.Redirect(w, r, "/", 303)
				return
			}
		}
		if r.URL.Path == "/pair" && r.Method == "POST" {
			r.Body = http.MaxBytesReader(w, r.Body, 1024)
			if r.ParseForm() != nil {
				deny()
				return
			}
			select {
			case limit <- struct{}{}:
				defer func() { <-limit }()
			default:
				page(429, "busy")
				return
			}
			mu.Lock()
			now := time.Now()
			for len(failures) > 0 && now.Sub(failures[0]) >= 15*time.Minute {
				failures = failures[1:]
			}
			blocked := len(failures) >= 8
			mu.Unlock()
			if blocked {
				page(429, "busy")
				return
			}
			if subtle.ConstantTimeCompare([]byte(hash(r.PostForm.Get("pin"), c.Salt)), []byte(c.Hash)) != 1 {
				mu.Lock()
				failures = append(failures, now)
				mu.Unlock()
				log.Print("Pairing rejected")
				page(403, "wrong")
				return
			}
			key := token()
			mu.Lock()
			for k, end := range sessions {
				if time.Now().After(end) {
					delete(sessions, k)
				}
			}
			sessions[key] = time.Now().Add(12 * time.Hour)
			mu.Unlock()
			http.SetCookie(w, &http.Cookie{Name: "arcae", Value: key, Path: "/", Secure: secure, HttpOnly: true, SameSite: http.SameSiteStrictMode, MaxAge: 43200})
			http.Redirect(w, r, "/", 303)
			return
		}
		cookie, e := r.Cookie("arcae")
		var ok bool
		if e == nil {
			mu.Lock()
			ok = time.Now().Before(sessions[cookie.Value])
			mu.Unlock()
		}
		if !ok {
			if r.URL.Path == "/" && r.Method == "GET" {
				page(200, "")
				return
			}
			deny()
			return
		}
		if !wake(c) {
			http.Error(w, explain(c.Language, "Close other editor instances and check your installation.", "无法启动编辑器。请关闭其他 Save Garage 实例，再检查安装目录。", "無法啟動編輯器。請關閉其他實例後重試。", words(c.Language)[19]+" ×  ·  TCP 7283  ·  gateway.log"), 503)
			return
		}
		proxy.ServeHTTP(w, r)
	})
}
