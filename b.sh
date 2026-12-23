awk '
{
  line = $0
  pos = 1
  while (match(substr(line, pos), /https:\/\/[^"'\''` )\\]+/)) {
    url = substr(line, pos + RSTART - 1, RLENGTH)
    printf "%s | Line %d | Char %d | %s\n", FILENAME, FNR, pos + RSTART - 1, url
    pos += RSTART + RLENGTH - 1
  }
}
' index.html vm-sw.js vm-ws.js assets/*.js
