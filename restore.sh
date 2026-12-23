#!/usr/bin/env bash
set -eu
file=${1:?session list required}
prev=''
out='['
first=true
while IFS= read -r session; do
  [[ -z "$session" || "$session" == "$prev" ]] && continue
  tmux has-session -t "$session" 2>/dev/null || tmux new-session -d -s "$session"
  $first || out+=','; out+="\"$session\""; first=false; prev=$session
done < "$file"
printf '%s]\n' "$out"