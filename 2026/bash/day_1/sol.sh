#!/bin/sh

sort input | uniq -c | sort -n | tail -3 | awk '{p *= $2; if (NR == 1) p = $2} END {print p}'
sort input | uniq -c | sort -n | head -3 | awk '{p *= $2; if (NR == 1) p = $2} END {print p}'
