package main

import (
	"strings"
	"testing"
)

func TestLocales(t *testing.T) {
	if len(languages) < 30 {
		t.Fatal("missing languages")
	}
	for id, l := range languages {
		for _, v := range l {
			if strings.TrimSpace(v) == "" {
				t.Fatal(id)
			}
		}
		html := screen(id)
		if !strings.Contains(html, l[1]) || strings.Contains(html, "{{catalog}}") || strings.Contains(html, "{{lang}}") {
			t.Fatal(id)
		}
	}
	if valid("密码很短但是字节很多", true) {
		t.Fatal("count Unicode characters, not bytes")
	}
	if !valid("一个足够长的口令示例请不要用于实际登录", true) {
		t.Fatal("Unicode secret")
	}
}
