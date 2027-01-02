#!/bin/bash
while read -r l; do [ -n "$l" ] && ./sat.sh $l; done < $1
