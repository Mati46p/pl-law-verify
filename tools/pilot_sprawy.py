"""Pilot przedawnienia: wyciąg dat „na nowo od X … upłynął Y” z orzeczeń sądów administracyjnych (Refs #130).

Użycie: python tools/pilot_sprawy.py K KATALOG  (K = 0..3, cztery procesy obok siebie, każdy ok. 50 s) -> KATALOG/xK.json.
Wzorzec nie zakłada wyniku: zapisuje każdą parę dat, także niezgodną z modelem. Przebieg jest próbą (limit czasu), a trafienia
trzeba przeczytać: część par to inne zdarzenia. Wynik po odczycie: results/pilot_sprawy.json, sprawdzany w Pilot/Sprawy.lean.
"""
import os,sys,re,glob,time,json,random
import pyarrow.parquet as q, pyarrow.compute as c
KORZEN=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
k=int(sys.argv[1]);t0=time.time()
fs=sorted(glob.glob(KORZEN+'/data/hf_orzeczenia/overthelex__pl-court-decisions/data/*.parquet'));G=[]
for f in fs:
    p=q.ParquetFile(f);i=p.schema_arrow.names.index('court_type')
    for g in range(p.num_row_groups):
        s=p.metadata.row_group(g).column(i).statistics
        if s is None or not(s.min==s.max=='ordinary_court'): G.append((f,g))
random.seed(5);random.shuffle(G);O=[];n=0;gr=0
M='stycznia|lutego|marca|kwietnia|maja|czerwca|lipca|sierpnia|września|października|listopada|grudnia'
dat=r'(\d{1,2}\.? ?(?:'+M+r') ?\d{4}|\d{1,2}\.\d{1,2}\.\d{4})'
# bez zalozenia o wyniku: start "na nowo od X", potem pierwsza data po slowie o uplywie/przedawnieniu
R=re.compile(r'na nowo[^.;]{0,40}?\bod (?:dnia )?'+dat+r'(.{0,260}?)(?:upły\w+|przedawni\w+|zakończy\w*)[^.;]{0,60}?'+dat)
for f,g in G[k::4]:
    if time.time()-t0>50: break
    t=q.ParquetFile(f).read_row_group(g,columns=['id','ecli','court_name','decision_date','full_text']);gr+=1;n+=len(t)
    t=t.filter(c.fill_null(c.match_substring(t['full_text'],'70 § 4'),False))
    for r in t.to_pylist():
        s=re.sub(r'\s+',' ',r['full_text']);h=[r['id'],r['ecli'],r['court_name'] or '',str(r['decision_date'])]
        for z in R.finditer(s): O.append(h+[z[1],z[3],s[max(0,z.start()-260):z.end()+40]])
json.dump([gr,n,O],open(f'{sys.argv[2]}/x{k}.json','w',encoding='utf8'),ensure_ascii=False)
