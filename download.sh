#!/bin/bash

function get_itens {
   mapfile -t lst < itens.txt
}

function get_nome_url {
   IFS='|' read -r nome url <<< "$1"
}

mkdir -p tmp
get_itens

de=$1
ate=$2
prefixo=$3

if [[ $de =~ ^[0-9]+$ && $ate =~ ^[0-9]+$ && ! -z "$prefixo" ]]; then
   (( de -= 1 ))
   (( ate -= 1 ))
   (( total = ate - de ))

   atual=$de
   parar=0

   for (( i = 0; i <= ${total[@]}; i++ )); do
      get_nome_url "${lst[$atual]}"
      arquivo="tmp/$(printf ${prefixo}_%04i%s.mp4 $i)"
      wget -O $arquivo "$url"

      (( atual += 1))
   done
else
   echo 'e.g: ./download.sh 10 30 Filmes'
fi
