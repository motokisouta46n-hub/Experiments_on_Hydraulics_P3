file_in = "./velocity.dat"
file_out = "velocity.png"

# --- Output settings
set terminal pngcairo size 800,1000 font "Arial,16"
set output file_out

# --- Axis labels
set xlabel "Horizontal velocity amplitude (m/s)" font ",20"
set ylabel "z (m)" font ",20"

# --- Axis settings
set xrange [0:0.8]
set yrange [-3:0]

set xtics 0.1 font ",16"
set ytics 0.5 font ",16"

set grid

# --- Legend
set key bottom right
set key font ",16"
set key box

# --- Plot
plot file_in using 2:1 with lines lw 3 lc rgb "blue" title "L = 5 m", \
     file_in using 3:1 with lines lw 3 lc rgb "green" title "L = 15 m", \
     file_in using 4:1 with lines lw 3 lc rgb "red" title "L = 50 m"

unset output