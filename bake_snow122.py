"""Bake the eight existing snow strips into native textures without runtime file IO."""
import json, re, uuid
from PIL import Image
from create_project import PROJECT,load,save

def bake():
    yyp=PROJECT/'nuclearthronemobile.yyp'
    game=load(yyp)
    keys={r["id"]["name"] for r in game["resources"]}
    for action,frames in zip('Idle Walk Fire Tell Dash Stop Hurt Dead'.split(),[6,8,2,2,2,2,3,9],strict=True):
        name='sprSnowBigBandit'+action
        base='sprBanditBoss'+action
        sheet=Image.open(PROJECT/'datafiles/hardmode/resources/Enemies/SnowBigBandit'/f'{name}.png').convert('RGBA')
        text=json.dumps(load(PROJECT/f'sprites/{base}/{base}.yy')).replace(base,name)
        text=re.sub(r'[a-f0-9]{8}-(?:[a-f0-9]{4}-){3}[a-f0-9]{12}',lambda m:str(uuid.uuid5(uuid.NAMESPACE_URL,'hardmode/snow/'+name+'/'+m.group())),text)
        yy=json.loads(text)
        out=PROJECT/'sprites'/name
        out.mkdir(exist_ok=True)
        assert frames==len(yy['frames']) and len(yy['layers'])==1
        width,height=sheet.width//frames,sheet.height
        yy.update(width=width,height=height,origin=9)
        yy["sequence"].update(xorigin=width//2,yorigin=height//2)
        boxes=[]
        for i,item in enumerate(yy['frames']):
            img=sheet.crop((width*i,0,width*(i+1),height))
            fid=item['name']
            layer=out/'layers'/fid
            layer.mkdir(exist_ok=True,parents=True)
            img.save(out/(fid+'.png'))
            img.save(layer/(yy['layers'][0]['name']+'.png'))
            assert Image.open(out/(fid+'.png')).tobytes()==img.tobytes()
            if img.getbbox(): boxes.append(img.getbbox())
        yy.update(bbox_left=min(b[0] for b in boxes),bbox_top=min(b[1] for b in boxes),bbox_right=max(b[2] for b in boxes)-1,bbox_bottom=max(b[3] for b in boxes)-1)
        save(out/(name+'.yy'),yy)
        if name not in keys: game['resources'].append({'id':{'name':name,'path':f'sprites/{name}/{name}.yy'}})
    save(yyp,game)
if __name__=='__main__': bake()
