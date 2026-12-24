import hashlib,os,sys
root=sys.argv[1]
lst={}
for line in open(os.path.join(root,'OPENAI-SOURCES.txt'),encoding='utf8').read().splitlines()[3:]:
    h,p=line.split(None,1); lst[p]=h
diff=[];missing=[]
for p,h in lst.items():
    fp=os.path.join(root,p)
    if not os.path.exists(fp): missing.append(p); continue
    d=open(fp,'rb').read()
    g=hashlib.sha1(b'blob %d\0'%len(d)+d).hexdigest()
    if g!=h: diff.append(p)
extra=[]
for dp,_,fs in os.walk(os.path.join(root,'OAI')):
    for f in fs:
        rel=os.path.relpath(os.path.join(dp,f),root).replace('\\','/')
        if rel not in lst: extra.append(rel)
print('listados',len(lst),'distintos',len(diff),'faltan',len(missing),'extra',len(extra))
for x in diff: print('CAMBIADO',x)
for x in missing: print('FALTA',x)
for x in extra: print('EXTRA',x)
