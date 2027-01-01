package main

import (
	"encoding/json"
	"fmt"
	"log"
	"net"
	"net/netip"
	"os"
	"regexp"
	"strconv"
	"strings"
	"unicode/utf8"
)

var languages = messages()

func messages() map[string][]string {
	b, e := ui.ReadFile("web/messages.txt")
	must(e)
	all := map[string][]string{}
	for _, line := range strings.Split(strings.TrimSpace(string(b)), "\n") {
		cols := strings.Split(strings.TrimSpace(line), "|")
		if len(cols) != 30 || all[cols[0]] != nil {
			panic("invalid language catalog")
		}
		all[cols[0]] = cols[1:]
	}
	return all
}
func screen(lang string) string {
	b, e := ui.ReadFile("web/index.html")
	must(e)
	j, e := json.Marshal(languages)
	must(e)
	if languages[lang] == nil {
		lang = "en"
	}
	return strings.NewReplacer("{{catalog}}", string(j), "{{lang}}", lang).Replace(string(b))
}
func words(lang string) []string {
	if languages[lang] != nil {
		return languages[lang]
	}
	return languages["en"]
}
func explain(lang, en, zh, tw, technical string) string {
	switch lang {
	case "en":
		return en
	case "zh-CN":
		return zh
	case "zh-TW":
		return tw
	}
	return technical
}
func pickIP(t []string, tail bool) string {
	var ips []string
	interfaces, e := net.Interfaces()
	must(e)
	label := t[12]
	if tail {
		label = "Tailscale"
	}
	fmt.Println("\n  " + label)
	for _, card := range interfaces {
		if card.Flags&net.FlagUp == 0 {
			continue
		}
		aa, _ := card.Addrs()
		for _, a := range aa {
			n, e := netip.ParsePrefix(a.String())
			ip := n.Addr()
			if e != nil || !ip.Is4() || !(tail && cg.Contains(ip) || !tail && ip.IsPrivate()) {
				continue
			}
			ips = append(ips, ip.String())
			fmt.Printf("  %d  %-18s %s\n", len(ips), ip, card.Name)
		}
	}
	if len(ips) == 0 {
		log.Fatal(label + ": IPv4 ×  →  ipconfig")
	}
	d := ""
	if len(ips) == 1 {
		d = "1"
	}
	for {
		v := ask(label+" IPv4 (1–"+strconv.Itoa(len(ips))+")", d)
		for i, ip := range ips {
			if v == ip || v == strconv.Itoa(i+1) {
				return ip
			}
		}
		fmt.Println(t[23])
	}
}
func yes(q string, t []string) bool {
	for {
		switch strings.ToLower(ask(q+" (y/n)", "n")) {
		case "y", "yes", "1", "是":
			return true
		case "n", "no", "0", "否":
			return false
		}
		fmt.Println(t[23])
	}
}
func strong(p string, public bool) bool {
	return utf8.ValidString(p) && len(p) <= 128 && (utf8.RuneCountInString(p) >= 16 || (!public && regexp.MustCompile("^[0-9]{4,12}$").MatchString(p)))
}
func language() string {
	if len(os.Args) > 3 && languages[os.Args[3]] != nil {
		return os.Args[3]
	}
	return "en"
}
