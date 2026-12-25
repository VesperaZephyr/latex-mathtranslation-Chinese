"""Add ToUnicode only to untagged font subsets in the Bosch XeLaTeX PDF."""
import io
import re
from pathlib import Path
from collections import defaultdict
import pymupdf as pdf
from fontTools.agl import toUnicode
from fontTools.cffLib import CFFFontSet

SYMBOLS = dict(
    parenleft='(',parenright=')',bracketleft='[',bracketright=']',
    braceleft='{',braceright='}',angbracketleft='⟨',angbracketright='⟩',
    parenlefttp='⎛',parenleftex='⎜',parenleftbt='⎝',
    parenrighttp='⎞',parenrightex='⎟',parenrightbt='⎠',
    bracelefttp='⎧',braceleftmid='⎨',braceleftbt='⎩',braceex='⎪',
    bracerighttp='⎫',bracerightmid='⎬',bracerightbt='⎭',
    bracehtipdownleft='⏟',bracehtipdownright='⏟',
    bracehtipupleft='⏞',bracehtipupright='⏞',
    vextendsingle='⏐',union='⋃',intersection='⋂',unionsq='⨆',logicaland='⋀',
    circleplus='⨁',coproduct='∐',summation='∑',product='∏',integral='∫',
    tildewide='˜',tildewider='˜',radical='√',subsetnoteql='⊊',notbar='∤',
    Delta='Δ',mu='μ',phi='ϕ',phi1='φ',epsilon='ϵ',lscript='ℓ',
    arrowhookleft='↪',negationslash='̸',mapsto='↦',perpendicular='⊥',
    reflexsuperset='⊇',openbullet='∘',equivalence='≡',similarequal='≃')

def symbol(font,name):
    if font=='MSBM10' and name in ('C','F','K','N','Q','R','Z'):
        return dict(zip('CFKNQRZ','ℂ𝔽𝕂ℕℚℝℤ'))[name]
    if font=='CMSY10':
        return {'A':'𝒜','P':'𝒫','union':'∪','intersection':'∩',
                'logicaland':'∧','circleplus':'⊕','coproduct':'∐'}.get(
                name,SYMBOLS.get(name,toUnicode(name)))
    if font=='CMEX10':
        name=re.sub(r'(?:[bB]igg?|display|text)$','',name)
    return SYMBOLS.get(name,toUnicode(name))

def add_map(doc,xref,table,width):
    if not table:
        raise ValueError('Empty character map')
    rows=['/CIDInit /ProcSet findresource begin','12 dict begin','begincmap',
          '/CIDSystemInfo << /Registry (Adobe) /Ordering (UCS) /Supplement 0 >> def',
          f'/CMapName /Bosch{xref} def','/CMapType 2 def','1 begincodespacerange',
          '<'+'0'*width+'> <'+'F'*width+'>','endcodespacerange']
    items=sorted(table.items())
    for i in range(0,len(items),100):
        block=items[i:i+100]
        rows.append(f'{len(block)} beginbfchar')
        for code,text in block:
            if not text or any(0xe000<=ord(c)<=0xf8ff for c in text):
                raise ValueError((xref,code,text))
            rows.append(f'<{code:0{width}X}> <{text.encode("utf-16-be").hex()}>')
        rows.append('endbfchar')
    rows.extend(['endcmap','CMapName currentdict /CMap defineresource pop','end','end',''])
    ref=doc.get_new_xref()
    doc.update_object(ref,'<<>>')
    doc.update_stream(ref,'\n'.join(rows).encode('ascii'))
    doc.xref_set_key(xref,'ToUnicode',f'{ref} 0 R')

def fix(path):
    path=Path(path)
    temp=path.with_suffix('.mapped.pdf')
    with pdf.open(path) as d:
        entries={}
        # Fandol Adobe-GB1 Identity-H uses the CID as the glyph index.
        cids=defaultdict(dict)
        for p in d:
            for x,ext,kind,base,*_ in p.get_fonts():
                if d.xref_get_key(x,'ToUnicode')[0]=='null':
                    entries[x]=(base.split('+')[-1].removesuffix('-Identity-H'),ext,kind)
            for span in p.get_texttrace():
                font=span['font']
                if not font.startswith('Fandol'):
                    continue
                for u,g,*_ in span['chars']:
                    if g>0 and u>0 and u!=65533:
                        if cids[font].setdefault(g,chr(u))!=chr(u):
                            raise ValueError((font,g,'ambiguous'))
        for x,(font,ext,kind) in entries.items():
            if font.startswith('Fandol') and d.xref_get_key(x,'Encoding')[1]=='/Identity-H':
                add_map(d,x,cids[font],4)
            elif font in ('CMEX10','CMSY10','CMMI10','MSBM10') and ext=='cff':
                cs=CFFFontSet()
                cs.decompile(io.BytesIO(d.extract_font(x)[3]),None)
                table={i:symbol(font,n) for i,n in enumerate(cs[0].Encoding) if n!='.notdef'}
                add_map(d,x,table,2)
            else:
                print('Check unhandled font',font)
        d.save(temp)
    temp.replace(path)

if __name__=='__main__':
    fix('build_main.pdf')
