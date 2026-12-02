file_in = "./trajectory.dat"
file_out = "trajectory.png"
set terminal pngcairo size 800,1000
set output file_out

# --- Plot settings
set xlabel "x (m)"
set ylabel "z (m)"
set size ratio -1
set grid
set key font ",20"

set xrange [-0.8:0.8]
set yrange [-1.2:0.4]
set xtics font ",20"
set ytics font ",20"
set xlabel "x (m)" font ",20"
set ylabel "z (m)" font ",20"
# --- Plot
plot file_in using 2:3 with lines lw 2 title "(x0, z0) = (0.0, 0.0)", \
     file_in using 4:5 with lines lw 2 title "(x0, z0) = (0.0, -0.5)", \
     file_in using 6:7 with lines lw 2 title "(x0, z0) = (0.0, 1.0)"

unset output