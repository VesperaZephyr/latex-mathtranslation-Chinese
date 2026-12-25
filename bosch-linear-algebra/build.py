import subprocess as sp,os,re,pathlib
os.environ['LC_ALL']='C'
def tex():
 sp.run('xelatex -recorder -interaction=nonstopmode -halt-on-error build_main.tex'.split(),check=True,stdout=open('run.txt','w'))
tex()
tex()
idx=pathlib.Path('build_main.idx')
raw=idx.read_text('utf8')
keys={}
def key(m):
 a,k,v=m.groups()
 assert '{'+k+'@'+v+'}' in raw
 keys[k]=v
 return a+k+'}'
idx.write_text(re.sub(r'(\|see(?:also)?\{)([a-z]+)@([^}]+)\}',key,raw),'utf8')
sp.run('texindy -M texindy -I xelatex -C utf8 build_main.idx'.split(),check=True,stdout=open('index.txt','w'))
p=pathlib.Path('build_main.ind')
t=p.read_text('utf8')
for k,v in keys.items():
 assert t.count(r'\item '+v+',')==1
 t=t.replace(r'\item '+v+',',r'\item \hypertarget{idx.'+k+'}{'+v+'},')
 t=t.replace('{'+k+'}{}',r'{\hyperlink{idx.'+k+'}{'+v+'}}{}')
p.write_text(re.sub(r'(?<=, )(\d+)(?=,|$)',r'\\hyperlink{page.\1}{\1}',t,flags=re.M),'utf8')
tex()

tex()
from fontmap import fix
fix('build_main.pdf')
