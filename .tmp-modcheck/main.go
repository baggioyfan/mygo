package main

import (
	"fmt"
	"os/exec"
	"strings"

	"github.com/egoist/mygo/internal/nativegen"
)

func main() {
	cmd := exec.Command("go", "list", "-e", "-deps", "-f", "{{if not .Standard}}{{.Dir}}{{end}}", ".")
	cmd.Dir = "/Users/yf/MyDouyin"
	cmd.Env = append(cmd.Environ(), "GOOS=android", "GOARCH=arm64", "CGO_ENABLED=0")
	out, err := cmd.Output()
	if err != nil {
		fmt.Println("go list:", err)
		return
	}
	n := 0
	for _, dir := range strings.Fields(string(out)) {
		if !nativegen.IsModule(dir) {
			continue
		}
		n++
		fmt.Printf("MODULE %s langs=%v\n", dir, nativegen.ModuleLangs(dir))
	}
	fmt.Println("modules:", n)
}
