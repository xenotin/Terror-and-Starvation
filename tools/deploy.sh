#!/bin/bash

#Run this in the repo root after compiling
#First arg is path to where you want to deploy
#creates a work tree free of everything except what's necessary to run the game

#second arg is working directory if necessary
if [[ $# -eq 2 ]] ; then
  cd $2
fi

#Some hosts change the permissions of every file. Git takes that for edits and then refuses to update.
if [ -e ".git" ]; then
	git config core.fileMode false || true
fi

mkdir -p $1/tgui/public $1/tgui/packages/tgfont/static

if [ -d ".git" ]; then
  mkdir -p $1/.git/logs
  cp -r .git/logs/* $1/.git/logs/
fi

cp roguetown.dmb roguetown.rsc $1/

#shows which version the server was last built from
if [ -f CHANGELOG.txt ]; then
	cp CHANGELOG.txt "$1/"
fi

#hosts with a ready-made SS13 setup (Physgun) start tgstation.dmb, so give them that name too
for ext in dmb rsc; do
	ln -f "$1/roguetown.$ext" "$1/tgstation.$ext" || cp -f "$1/roguetown.$ext" "$1/tgstation.$ext"
done
#The game opens many of these by path while running (instruments, voices, strings, html windows),
#so copy the folders whole instead of picking subfolders.
for dir in _maps html icons sound strings modular*/; do
	dir="${dir%/}"
	mkdir -p "$1/$dir"
	cp -r "$dir/." "$1/$dir/"
done
cp -r tgui/public/* $1/tgui/public/
cp -r tgui/packages/tgfont/static/* $1/tgui/packages/tgfont/static/

#First install only: without a config folder the game falls back to the Roguetest map.
#An existing config is never touched.
if [ ! -e "$1/config" ]; then
	cp -r config "$1/config"
fi

#remove .dm files from _maps

#this regrettably doesn't work with windows find
#find $1/_maps -name "*.dm" -type f -delete

#dlls on windows
if [ "$(uname -o)" = "Msys" ]; then
	cp ./*.dll $1/
fi

#sos on linux
#this will not work on the live server, and will mess with tgs
#useroth really needs to publish that rust-g release already
if [ "$(uname -o)" = "GNU/Linux" ]; then
	cp ./*.so $1/
fi
