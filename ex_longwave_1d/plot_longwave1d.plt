file_timeseries = "./longwave1d_output.dat"
file_h = "./depth_h.dat"
file_max = "./eta_max.dat"
file_out = "longwave1d.png"
dt = 0.5

set terminal png
set xrange [-20:570]
set yrange [-0.05:0.22]
set grid
set key left top maxrows 5
set xlabel "x (m)"
set ylabel "eta (m)"
set output file_out

# --- Target positions
target(x) = (x==350 || x==400 || x==450 || x==500)


plot for [k=1:121:20] file_timeseries using 1:k+1 with lines title sprintf("t =%7.2f",(k-1)*dt), \
         file_max using 1:2 with lines lc 'orchid' lw 2 title "max", \
         file_max using 1:3 with lines lc 'red' lw 1 dt 2 title "Green's law", \
        file_max using 1:(target($1) ? $2 : 1/0) \
        with points pt 7 ps 1.5 lc 'orchid' notitle, \
        file_max using 1:(target($1) ? $3 : 1/0) \
        with points pt 5 ps 1.5 lc 'red' notitle, \
         file_h using 1:(-$2/1000) with lines lc black lw 2 title "h/1000"
