csvcut -n NYCold50kfinal.csv
csvgrep -c 7 -r "(?i)pothole" NYCold50kfinal.csv > pothole.csv
csvcut -c 26 pothole.csv \
| tr '[:upper:]' '[:lower:]' \
| tr -c '[:alnum:]' '[\n*]' \
| grep -v '^$' \
| sort \
| uniq -c \
| sort -nr \
| awk 'BEGIN {
  print "<!DOCTYPE html><html><head><meta charset=\"UTF-8\"><title>Potholes per Borough Report</title></head><body>";
  print "<h1>Potholes per Borough Report</h1><table border=\"1\">";
  print "<tr><th>Word</th><th>Count</th></tr>";
}
{
  print "<tr><td>" $2 "</td><td>" $1 "</td></tr>";
}
END {
  print "</table></body></html>";
}' > RyanHealyboroughreport.html
