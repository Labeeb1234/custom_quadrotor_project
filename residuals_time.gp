if (!exists("log")) log = "log.simpleFoam"
set logscale y
set format y "10^{%L}"
set grid
set xlabel "Time"
set ylabel "Initial residual"
set title "Initial Residuals (live): ".log
set key outside right

# First initial residual per time step for field f
cmd(f) = sprintf("< awk '/^Time = / {t=$3+0; seen=0} /Solving for %s,/ && !seen {gsub(/,/, \"\", $8); print t, $8; seen=1}' %s", f, log)

findfields = sprintf("grep -o 'Solving for [^,]*' %s | awk '!s[$3]++ {print $3}' | paste -sd' '", log)

while (1) {
    fields = system(findfields)
    if (strlen(fields) > 0) {
        plot for [f in fields] cmd(f) using 1:($2 > 0 ? $2 : 1/0) with lines lw 2 title f
    }
    pause 2
}