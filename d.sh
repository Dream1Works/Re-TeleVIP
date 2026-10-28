for i in 1 2 3 4; do adb shell uiautomator dump /sdcard/d.xml 2>&1 | grep -q dumped && break; sleep 2; done; adb shell cat /sdcard/d.xml | python3 -c "
import sys,re
x=sys.stdin.read()
g=lambda p,n:(re.search(p,n).group(1) if re.search(p,n) else '')
for m in re.finditer(r'<node [^>]*>',x):
  n=m.group(0); s=(g(r' text=\"([^\"]*)\"',n) or g(r'content-desc=\"([^\"]*)\"',n)).replace('&#10;',' | ')
  if s: print(g(r'bounds=\"([^\"]*)\"',n), s[:160])
"
