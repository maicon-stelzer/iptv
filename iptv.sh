#!/bin/bash

function play {
   get_nome_url "${lst[$1]}"

   for i in {1..5}; do
      ffplay -max_delay 1000000 -reconnect 1 -reconnect_at_eof 1 -reconnect_streamed 1 -reconnect_delay_max 5 -err_detect ignore_err -fflags +discardcorrupt -fflags +genpts "$url"
      read -p '... ' -t 3 x

      if [ "$x" == 'q' ]; then
         break
      fi

      if [ "$x" == 'qq' ]; then
         parar=1
         break
      fi
   done
}

function get_itens {
   mapfile -t lst < itens.txt
}

function get_nome_url {
   IFS='|' read -r nome url <<< "$1"
}

function menu {
   clear

   if [[ $atual -gt 0 ]]; then
      less -N +$atual itens.txt
   else
      less -N itens.txt
   fi

   read -p 'De Nº ? ' de
   read -p 'Ate Nº ? ' ate

   if [ -z "$ate" ]; then
      ate=$de
   fi

   if [[ $de =~ ^[0-9]+$ && $ate =~ ^[0-9]+$ ]]; then
      (( de -= 1 ))
      (( ate -= 1 ))

      atual=$de
      parar=0

      while [ $atual -le $ate ]; do
         play $atual

         if [ $parar -eq 1 ]; then
            break
         fi

         (( atual += 1))
      done
   fi

   menu
}

if [[ ! -f itens.txt ]]; then
   echo 'dbg:32:No file itens.txt'
   exit
fi

get_itens
menu
