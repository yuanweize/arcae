package main

import (
	"net/http"
	"net/http/httptest"
	"net/url"
	"strings"
	"testing"
)

func TestSecretPolicy(t *testing.T) {
	for _, v := range []struct {
		s       string
		pub, ok bool
	}{{"1234", false, true}, {"1234", true, false}, {"abcd", false, false}, {"a sample passphrase", true, true}, {"123", false, false}} {
		if valid(v.s, v.pub) != v.ok {
			t.Fatal(v)
		}
	}
}
func TestNetwork(t *testing.T) {
	if allowed("127.0.0.1:8787", "192.0.2.3:55") || allowed("100.88.1.1:8787", "10.0.0.1:55") || !allowed("100.88.1.1:8787", "100.88.1.2:555") {
		t.Fatal("scope")
	}
}
func TestPairing(t *testing.T) {
	for _, mode := range []string{"1", "4"} {
		c := Config{Mode: mode, Host: "example.org:8443", Salt: token()}
		pw := token()
		c.Hash = hash(pw, c.Salt)
		a := "127.0.0.1:8787"
		if mode == "4" {
			a = "0.0.0.0:8443"
		}
		h := handler(c, a)
		base := origin(c, a)
		request := func(method, path, o, p string, status int) *httptest.ResponseRecorder {
			r := httptest.NewRequest(method, path, strings.NewReader("pin="+url.QueryEscape(p)))
			r.Host = strings.Split(base, "//")[1]
			r.RemoteAddr = "127.0.0.1:50000"
			r.Header.Set("Content-Type", "application/x-www-form-urlencoded")
			r.Header.Set("Origin", o)
			w := httptest.NewRecorder()
			h.ServeHTTP(w, r)
			if w.Code != status {
				t.Fatalf("%s %s got %d expected %d", method, path, w.Code, status)
			}
			return w
		}
		for _, path := range []string{"/", "/arcae.svg", "/apple-touch-icon.png", "/favicon.ico"} {
			request("GET", path, "", "", 200)
		}
		request("GET", "/api/state", "", "", 403)
		request("GET", "/pair", "", "", 303)
		request("POST", "/pair", "https://example.invalid", pw, 403)
		request("POST", "/pair", base, "incorrect", 403)
		w := request("POST", "/pair", base, pw, 303)
		cookies := w.Result().Cookies()
		if len(cookies) != 1 || cookies[0].Secure != (mode == "4") || !cookies[0].HttpOnly || cookies[0].SameSite != http.SameSiteStrictMode {
			t.Fatal("cookie flags")
		}
	}
}
