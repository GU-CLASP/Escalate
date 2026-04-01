reset
set datafile separator ","
set term svg mouse size 1000,700
set multiplot layout 3,4 title ""
# set boxwidth 0.9
set yrange [0:17]
set ylabel "Frequency"
questions = "Q1 Q2 Q3 Q4 Q5_RC Q6 Q7_RC Q8_RC Q9_RC Q10 Q11_RC"

set tics nomirror
set style line 5 lt -1 lw 0.5
set border 3 ls 5

  do for [i=1:words(questions)] {
      v = word(questions,i)
      set style fill solid
      set xrange [0.5:5.5]
      set xlabel v
      
      set boxwidth 0.3 abs
      xcoord(k) =  (k == 1 ? -0.15 : 0.15) + (strcol(1) eq v ? column(2): 1/0)
      plot for [k=1:2] \
        "chattool_answer_counts.csv" using (xcoord(k)):(column(k+2)) with boxes title (k==1?"c":"iv") lw 0
  }


