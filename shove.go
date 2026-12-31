package main

import (
	"fmt"
	"log"
	"os"
	"os/exec"
	"path/filepath"
	"strings"

	"github.com/gen2brain/beeep"
)

func main() {
	if len(os.Args) < 3 {
		fmt.Println("usage: shove <full filepath> <change to filetype>")
		return
	}

	path := os.Args[1]
	format := os.Args[2]

	//find users downloads
	home, err := os.UserHomeDir()
	if err != nil {
		log.Fatal(err)
	}

	downloads := filepath.Join(home, "Downloads")

	//find the name of the file for transfer smooth
	fileName := filepath.Base(path)
	name := strings.TrimSuffix(fileName, filepath.Ext(fileName))

	//jimmy
	//thats the name of the helper btw
	//helper func
	transfer := exec.Command("ffmpeg", "-i", path, "-c", "copy", downloads+"/"+name+"."+format)
	transfer.Run()
	fmt.Print("your file is done its in your downloads")
	beeep.Notify("shove", "your file is finished, it's in your downloads folder", "")
}
