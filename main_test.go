package main

import (
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
)

func TestGreet(t *testing.T) {
	if got := greet(""); got != "hello, world" {
		t.Fatalf("greet(\"\") = %q", got)
	}
}

func TestCleanup(t *testing.T) {
	rec := httptest.NewRecorder()
	newMux().ServeHTTP(rec, httptest.NewRequest(http.MethodPost, "/cleanup", nil))
	if rec.Code != http.StatusNoContent {
		t.Fatalf("POST /cleanup = %d, want %d", rec.Code, http.StatusNoContent)
	}
}

func TestRoot(t *testing.T) {
	rec := httptest.NewRecorder()
	newMux().ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/?name=devops", nil))
	if rec.Code != http.StatusOK || !strings.Contains(rec.Body.String(), "hello, devops") {
		t.Fatalf("unexpected response: %d %q", rec.Code, rec.Body.String())
	}
}
