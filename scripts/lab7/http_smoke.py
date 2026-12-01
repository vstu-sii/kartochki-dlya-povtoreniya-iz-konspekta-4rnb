import argparse, json, urllib.request, time
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--base',required=True);p.add_argument('--mode',required=True);p.add_argument('--output',required=True);a=p.parse_args()
results=[]
def call(method,path,body=None,expected=200):
    data=None if body is None else json.dumps(body).encode()
    req=urllib.request.Request(a.base.rstrip('/')+path,data=data,method=method,headers={'Content-Type':'application/json','X-User-ID':'lab7-ci-synthetic'})
    started=time.monotonic()
    with urllib.request.urlopen(req,timeout=60) as r:
        raw=r.read();status=r.status
    try: value=json.loads(raw)
    except ValueError: value=raw.decode(errors='replace')[:200]
    results.append({'method':method,'path':path,'status':status,'seconds':time.monotonic()-started,'response':value})
    assert status==expected,(status,value)
    return value
try:
    call('GET','/health')
    if a.mode=='peer-release': call('GET','/')
finally:
    out=Path(a.output);out.parent.mkdir(parents=True,exist_ok=True);out.write_text(json.dumps(results,ensure_ascii=False,indent=2),encoding='utf-8')
