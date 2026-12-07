#!/bin/sh

song=$(mpc current)

if [ -z "$song" ]; then
  echo ""
else
  echo "    ${song##*/}"
fi
