import sys
n=int(sys.argv[2]); hid=range(100,110); inv=(50,51,52,200); desc=(20,105,250)
o=['<?xml version="1.0" encoding="UTF-8"?>\n<gpx version="1.1" creator="t" xmlns="http://www.topografix.com/GPX/1/1" xmlns:ql="http://www.qlandkarte.org/xmlschemas/v1.1"><trk><name>%s</name><trkseg>'%sys.argv[3]]
import datetime
t=datetime.datetime(2026,5,1,8)
for i in range(n):
    e='' if i in inv else '<ele>%d</ele>'%(900+(i%100))
    d='<desc>Info %d</desc>'%i if i in desc else ''
    h='<extensions><ql:flags>4</ql:flags></extensions>' if i in hid else ''
    o.append('<trkpt lat="%.6f" lon="%.6f">%s<time>%s</time>%s%s</trkpt>'%(47.5+i*1e-5 if n>1000 else 47.5+i*1e-4,10.5+(i*1e-5 if n>1000 else i*5e-5),e,(t+datetime.timedelta(seconds=10*i)).isoformat()+'Z',d,h))
o.append('</trkseg></trk></gpx>'); open(sys.argv[1],'w').write('\n'.join(o))
