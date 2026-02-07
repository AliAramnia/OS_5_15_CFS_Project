#!/usr/bin/env bash

ITERATIONS=5
LOAD_CPU=4
LOAD_IO=4
DURATION="60s"

declare -a CPUV
declare -a IOV

draw() { printf '%*s\n' 62 '' | tr ' ' '='; }

grab() {
    stress-ng --cpu "$LOAD_CPU" --io "$LOAD_IO" --timeout "$DURATION" --metrics-brief 2>/dev/null |
    awk '
        $4=="cpu" { print "cpu", $9 }
        $4=="io"  { print "io",  $9 }
    '
}

echo
echo "Load probe running ($ITERATIONS rounds)"
echo

printf "%-8s %-24s %-24s\n" "Round" "CPU ops/sec" "IO ops/sec"
draw

n=1
while [ $n -le $ITERATIONS ]; do
    mapfile -t vals < <(grab)

    cpu=0
    io=0

    for v in "${vals[@]}"; do
        set -- $v
        [[ $1 == cpu ]] && cpu=$2
        [[ $1 == io  ]] && io=$2
    done

    CPUV+=("$cpu")
    IOV+=("$io")

    printf "%-8s %-24s %-24s\n" "$n" "$cpu" "$io"
    n=$((n+1))
done

draw

s1=0
s2=0
for x in "${CPUV[@]}"; do s1=$(echo "$s1 + $x" | bc); done
for x in "${IOV[@]}";  do s2=$(echo "$s2 + $x" | bc); done

m1=$(echo "scale=2; $s1 / ${#CPUV[@]}" | bc)
m2=$(echo "scale=2; $s2 / ${#IOV[@]}" | bc)

printf "%-8s %-24s %-24s\n" "MEAN" "$m1" "$m2"

echo
echo "Summary:"
echo " CPU average ops/sec : $m1"
echo " IO  average ops/sec : $m2"

