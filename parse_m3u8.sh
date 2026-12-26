#!/bin/bash

if [[ -f $1 ]]; then
   rm $2
   awk '/^#EXTINF/ {
    linha = $0
    sub(/^.*tvg-name="/, "", linha)
    sub(/".*/, "", linha)
    getline url
    print linha "|" url
  }' $1 >> $2
else
   echo 'e.g: ./parse_m3u8.sh itens.m3u8 itens.txt'
fi
