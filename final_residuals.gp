if (!exists("log")) log = "log.simpleFoam"
set logscale y
set format y "10^{%L}"
set grid
set xlabel "Iteration (Time)"
set ylabel "Final residual"
set key outside right
set title "Final residual per solve (live): ".log noenhanced

# Every solve is labelled field_n, where n is its index within the time step
# (e.g. p_1, p_2 for two pressure correctors). Columns out: time, final
cmd(k) = sprintf("< awk -v k=%s '/^Time = / {t=$3+0; split(\"\", c)} /Solving for/ {f=$4; sub(/,/, \"\", f); c[f]++; if (f \"_\" c[f] == k) {r=$12; sub(/,/, \"\", r); print t, r}}' %s", k, log)

findseries = sprintf("awk '/^Time = / {split(\"\", c)} /Solving for/ {f=$4; sub(/,/, \"\", f); c[f]++; k=f \"_\" c[f]; if (!s[k]++) print k}' %s | paste -sd' '", log)

while (1) {
    series = system(findseries)
    if (strlen(series) > 0) {
        plot for [n=1:words(series)] cmd(word(series,n)) using 1:($2 > 0 ? $2 : 1/0) \
                 with lines lw 2 lc n title word(series,n) noenhanced
    }
    pause 2
}