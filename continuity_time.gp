if (!exists("log")) log = "log.simpleFoam"
set grid
set xlabel "time"
set ylabel "Continuity error (sum local, |global|)"
set y2label "Cumulative continuity error"
set logscale y
set format y "10^{%L}"
set ytics nomirror
set y2tics
set key outside right
set title "Continuity errors (live): ".log noenhanced

# columns out: time, sum local, global, cumulative
cmd = sprintf("< awk '/^Time = / {t=$3+0} /^time step continuity errors/ {gsub(/,/, \"\", $9); gsub(/,/, \"\", $12); print t, $9, $12, $15}' %s", log)

while (1) {
    plot cmd using 1:($2 > 0 ? $2 : 1/0) with lines lw 2 title "sum local", \
         cmd using 1:($3 != 0 ? abs($3) : 1/0) with lines lw 2 title "|global|", \
         cmd using 1:4 axes x1y2 with lines lw 2 dt 2 title "cumulative (y2)"
    pause 2
}