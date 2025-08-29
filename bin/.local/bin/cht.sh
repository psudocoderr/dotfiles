#!/usr/bin/env bash

languages=$(echo "golang lua cpp c typescript javascript nodejs python rust java perl haskell php")
core_utils=$(echo "xargs find mv sed awk grep cut tr sort uniq head tail tee diff wc basename dirname tar curl wget scp ssh jq git gh")
dev_tools=$(echo "make cmake bash zsh powershell docker kubectl ansible terraform strace lsof gdb valgrind")


all_options=$(printf "%s\n%s\n%s" "$languages" "$core_utils" "$dev_tools")

selected=$(printf "$all_options" | fzf)

read -p "query: " query

if echo "$languages" | grep -qw "$selected"; then
    tmux neww bash -c "curl cht.sh/$selected/$(echo $query | tr ' ' '+') & while :; do sleep 1; done"
else
    tmux neww bash -c "curl cht.sh/$selected~$query & while :; do sleep 1; done"
fi
