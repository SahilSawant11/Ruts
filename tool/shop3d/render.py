import bpy, math, sys, random
from mathutils import Vector
import os, numpy as np
"""Renders the shop seen from above (Blender, Cycles) for Inventory and Stock Places.

blender -b --factory-startup -P tool/shop3d/render.py -- <out folder> <parts> <samples>
parts: any of shop,one (single bottles),dark,light. Also writes spots.json: where
each piece of furniture stands in the picture (0..1), for shop_view.dart.
"""
OUT,PARTS,SAMPLES=sys.argv[-3],sys.argv[-2].split(','),int(sys.argv[-1]); PCT=100
os.makedirs(OUT,exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
sc=bpy.context.scene; sc.render.engine='CYCLES'
p=bpy.context.preferences.addons['cycles'].preferences; p.compute_device_type='METAL'; p.get_devices()
for d in p.devices: d.use=True
cy=sc.cycles; cy.device='GPU'; cy.samples=SAMPLES; cy.use_denoising=True; cy.max_bounces=14; cy.transmission_bounces=12; cy.transparent_max_bounces=12; cy.sample_clamp_indirect=6; cy.caustics_refractive=False; cy.caustics_reflective=False
sc.render.resolution_x,sc.render.resolution_y=1800,1000; sc.render.resolution_percentage=PCT
sc.view_settings.view_transform='AgX'; sc.view_settings.look='AgX - Medium High Contrast'; sc.view_settings.exposure=.35
def lin(h):
    c=[int(h[i:i+2],16)/255 for i in (0,2,4)]
    return tuple(x/12.92 if x<=.04045 else ((x+.055)/1.055)**2.4 for x in c)+(1,)
def mat(color='FFFFFF',rough=.5,metal=0,trans=0,ior=1.5,coat=0,tex=None,absorb=None):
    m=bpy.data.materials.new('m'); m.use_nodes=True; n=m.node_tree; b=n.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value=lin(color); b.inputs['Roughness'].default_value=rough; b.inputs['Metallic'].default_value=metal
    b.inputs['Transmission Weight'].default_value=trans; b.inputs['IOR'].default_value=ior; b.inputs['Coat Weight'].default_value=coat
    if tex:
        t=n.nodes.new('ShaderNodeTexImage'); t.image=bpy.data.images.load(tex); t.extension='EXTEND'; n.links.new(t.outputs['Color'],b.inputs['Base Color'])
    if absorb:
        v=n.nodes.new('ShaderNodeVolumeAbsorption'); v.inputs['Color'].default_value=lin(absorb[0]); v.inputs['Density'].default_value=absorb[1]
        n.links.new(v.outputs['Volume'],n.nodes['Material Output'].inputs['Volume'])
    return m
def wood(base,dark,scale=1,up=False,shine=.15):
    m=mat(base,.42 if shine else .7,coat=shine); n=m.node_tree; b=n.nodes['Principled BSDF']
    tc=n.nodes.new('ShaderNodeTexCoord'); mp=n.nodes.new('ShaderNodeMapping'); mp.inputs['Scale'].default_value=(9*scale,9*scale,.7*scale) if up else (.7*scale,9*scale,9*scale)
    no=n.nodes.new('ShaderNodeTexNoise'); no.inputs['Scale'].default_value=2.2; no.inputs['Detail'].default_value=9; no.inputs['Distortion'].default_value=.9
    r=n.nodes.new('ShaderNodeValToRGB'); r.color_ramp.elements[0].position=.32; r.color_ramp.elements[1].position=.7
    r.color_ramp.elements[0].color=lin(dark); r.color_ramp.elements[1].color=lin(base)
    bu=n.nodes.new('ShaderNodeBump'); bu.inputs['Strength'].default_value=.12
    L=n.links.new; L(tc.outputs['Object'],mp.inputs['Vector']); L(mp.outputs['Vector'],no.inputs['Vector']); L(no.outputs['Fac'],r.inputs['Fac']); L(r.outputs['Color'],b.inputs['Base Color']); L(no.outputs['Fac'],bu.inputs['Height']); L(bu.outputs['Normal'],b.inputs['Normal'])
    return m
def mesh(v,f,m,uv=None,smooth=True,parent=None):
    me=bpy.data.meshes.new('x'); me.from_pydata(v,[],f); me.materials.append(m)
    for q in me.polygons: q.use_smooth=smooth and len(q.vertices)==4
    if uv:
        u=me.uv_layers.new()
        for l in me.loops: u.data[l.index].uv=uv[l.vertex_index]
    o=bpy.data.objects.new('x',me); sc.collection.objects.link(o); o.parent=parent; return o
def lathe(pr,m,n=96,parent=None,cap=True):
    v=[(r*math.cos(2*math.pi*i/n),r*math.sin(2*math.pi*i/n),z) for z,r in pr for i in range(n)]; k=len(pr)
    f=[(j*n+i,j*n+(i+1)%n,(j+1)*n+(i+1)%n,(j+1)*n+i) for j in range(k-1) for i in range(n)]
    if cap: f+= [tuple(reversed(range(n))),tuple((k-1)*n+i for i in range(n))]
    return mesh(v,f,m,parent=parent)
def patch(pr,a,b,half,m,parent,grow=.0025,n=64):
    rows=[(z,r) for z,r in [(a+(b-a)*i/16,rad(pr,a+(b-a)*i/16)) for i in range(17)]]
    v=[];uv=[]
    for z,r in rows:
        for i in range(n+1):
            t=-half+2*half*i/n; v.append(((r+grow)*math.sin(t),-(r+grow)*math.cos(t),z)); uv.append((i/n,(z-a)/(b-a)))
    f=[(j*(n+1)+i,j*(n+1)+i+1,(j+1)*(n+1)+i+1,(j+1)*(n+1)+i) for j in range(16) for i in range(n)]
    return mesh(v,f,m,uv,parent=parent)
def smooth(P,per=10):
    out=[];Q=[P[0]]+P+[P[-1]]
    for i in range(1,len(Q)-2):
        a,b,c,d=Q[i-1:i+3]
        for s in range(per):
            t=s/per; out.append(tuple(.5*(2*b[k]+(c[k]-a[k])*t+(2*a[k]-5*b[k]+4*c[k]-d[k])*t*t+(3*b[k]-a[k]-3*c[k]+d[k])*t**3) for k in (0,1)))
    return out+[P[-1]]
def rad(pr,z):
    for (a,r),(b,s) in zip(pr,pr[1:]):
        if a<=z<=b: return r+(s-r)*(z-a)/max(1e-6,b-a)
    return pr[-1][1]
def cut(pr,a,b,g=0): return [(a,rad(pr,a)+g)]+[(z,r+g) for z,r in pr if a<z<b]+[(b,rad(pr,b)+g)]

SH={
'spirit':([(0,.14),(.01,.16),(.035,.168),(.3,.168),(.575,.168),(.635,.158),(.685,.115),(.725,.066),(.775,.053),(.9,.05),(1,.05)],.86,.75,(.13,.5)),
'squat':([(0,.17),(.012,.195),(.04,.203),(.3,.203),(.55,.203),(.63,.19),(.695,.13),(.735,.075),(.785,.058),(.9,.055),(1,.055)],.85,.74,(.12,.48)),
'wine':([(0,.115),(.01,.127),(.04,.131),(.3,.131),(.56,.131),(.615,.122),(.67,.085),(.725,.052),(.785,.045),(.96,.043),(1,.045)],.77,.72,(.15,.43)),
'beer':([(0,.115),(.01,.13),(.035,.135),(.3,.135),(.5,.135),(.575,.124),(.665,.086),(.76,.055),(.88,.045),(.965,.045),(1,.045)],.958,.84,(.14,.42)),
}

def area(loc,to,sx,sy,power,col=(1,1,1)):
    l=bpy.data.lights.new('a','AREA'); l.shape='RECTANGLE'; l.size=sx; l.size_y=sy; l.energy=power; l.color=col
    o=bpy.data.objects.new('a',l); o.location=loc; o.rotation_euler=(Vector(to)-Vector(loc)).to_track_quat('-Z','Y').to_euler(); sc.collection.objects.link(o); o.visible_camera=False
def px(path):
    i=bpy.data.images.load(path,check_existing=False); i.colorspace_settings.name='Non-Color'; a=np.empty(len(i.pixels),dtype=np.float32); i.pixels.foreach_get(a); r=a.reshape(i.size[1],i.size[0],4).copy(); bpy.data.images.remove(i); return r
def webp(a,name,q=90):
    h,w=a.shape[:2]; i=bpy.data.images.new('o',w,h,alpha=True); i.colorspace_settings.name='Non-Color'; i.alpha_mode='STRAIGHT'; i.pixels.foreach_set(np.clip(a,0,1).astype(np.float32).ravel())
    i.file_format='WEBP'; i.save(filepath=os.path.join(OUT,name+'.webp'),quality=q); bpy.data.images.remove(i)
def clear_all():
    for x in list(sc.objects): bpy.data.objects.remove(x)
for THEME in [t for t in ('light','dark') if t in PARTS]:
    clear_all()
    def box(a,b,m,bev=.012):
        v=[(x,y,z) for x in (a[0],b[0]) for y in (a[1],b[1]) for z in (a[2],b[2])]
        o=mesh(v,[(0,1,3,2),(4,6,7,5),(0,4,5,1),(2,3,7,6),(0,2,6,4),(1,5,7,3)],m,smooth=False)
        if bev: w=o.modifiers.new('b','BEVEL'); w.width=bev; w.segments=2
        return o
    random.seed(4)
    sc.view_settings.view_transform='Standard'; sc.view_settings.look='None'; sc.view_settings.exposure=0
    DARK=THEME=='dark'
    def tone(light,dark,rough=.75): return mat(dark if DARK else light,rough)
    wall=tone('e9e6e0','343846',.9); floor=tone('dedad2','272b37',.8); clay=tone('efece6','4a4f60'); shade=tone('c9c5bd','3a3f4e',.8); ink=tone('2a2730','14151c',.5)
    gold=mat('f2a51d',.5); carton=tone('e3cfa8','b0956a',.85); tape=mat('f2a51d',.7); leaf=tone('8fa58a','5f7a62',.8); glassy=tone('dfe8ea','56657a',.3)
    G={}; _seen=set()
    def group(name):
        """Everything made since the last call belongs to [name]."""
        G.setdefault(name,[]).extend(x for x in sc.objects if x.name not in _seen); _seen.update(x.name for x in sc.objects)
    P={}
    def proto(key,shape,col,cap):
        pr=smooth(SH[shape][0],4) if shape!='can' else [(0,.2),(.03,.23),(.1,.236),(.88,.236),(.97,.195),(1,.195)]
        lab=SH[shape][3] if shape!='can' else (.25,.7)
        P[key]=[(lathe(pr,mat(col,.35,coat=.3),24)).data]
        P[key].append(lathe(cut(pr,lab[0],lab[1],.006),mat('fbf6ea',.6),24,cap=False).data)
        if cap: P[key].append(lathe(cut(pr,.86,.99,.008)+[(1.0,.03)],mat(cap,.5),24).data)
    for k,s,c,cp in [('brown','beer','8a4a1c','f2a51d'),('green','beer','3f7d4e','f2a51d'),('whisky','spirit','d98a2b','2a2730'),('rum','squat','6b3018','2a2730'),('clear','spirit','dfe7ea','b9bcc4'),('red','wine','5a1626','2a2730'),('can','can','c9a24a',None)]: proto(k,s,c,cp)
    for o in list(sc.objects): bpy.data.objects.remove(o)
    def bottle(k,x,y,z,h):
        for d in P[k]:
            o=bpy.data.objects.new('b',d); o.location=(x,y,z); o.scale=(h,h,h); sc.collection.objects.link(o)
    def fill(kinds,a,b,axis,other,z,h,step=.2,rows=2,gap=.0,back=.18):
        n=int((b-a)/step); 
        for i in range(n):
            if random.random()<gap: continue
            k=kinds[int(i/n*len(kinds))]
            for r in range(rows):
                p=a+step*(i+.5); q=other+r*back
                bottle(k,*( (p,q) if axis=='x' else (-q,p) ),z,h)
    W,D,H=5,4,2.9
    box((-W-.16,-D,-.16),(W,D+.16,0),floor,.0)
    for i in range(1,10): box((-W+i,-D,0),(-W+i+.012,D,.002),shade,0)
    for i in range(1,8): box((-W,-D+i,0),(W,-D+i+.012,.002),shade,0)
    box((-W-.16,D,0),(W,D+.16,H),wall); box((-W-.16,-D,0),(-W,D,H),wall)
    group('room')
    # rack along the back wall
    def rack(x0,x1,kinds,gap=0):
        y0,y1=D-.62,D-.02
        for x in (x0,x1-.06): box((x,y0,0),(x+.06,y1-.041,2.439),clay)
        box((x0,y1-.04,0),(x1,y1,2.439),shade,0)
        for i,z in enumerate((.12,.72,1.32,1.92)):
            box((x0+.06,y0,z-.06),(x1-.06,y1,z),clay); box((x0+.06,y0-.015,z-.07),(x1-.06,y0,z+.01),gold if i==3 else clay,0)
            fill(kinds[i],x0+.12,x1-.12,'x',y0+.13,z,.47,gap=gap,step=.185)
        box((x0,y0,2.44),(x1,y1,2.5),clay)
    rack(-3.1,-.7,[['rum','whisky'],['whisky','clear'],['whisky','rum','clear'],['red','whisky']]); group('rack1')
    rack(-.6,1.8,[['red'],['red','clear'],['whisky','red'],['clear','rum']],.12); group('rack2')
    # door in the back wall
    box((2.35,D-.05,0),(3.75,D+.0,2.35),ink); box((2.45,D-.08,.0),(3.65,D-.04,2.25),glassy); box((3.03,D-.1,0),(3.07,D-.03,2.25),ink,0)
    group('room')
    # fridges along the left wall
    def fridge(y0,y1,kinds):
        x0,x1=-W+.02,-W+.74
        
        for y in (y0,y1-.06): box((x0,y,.201),(x1,y+.06,2.099),ink)
        box((x0,y0,0),(x1,y1,.2),ink); box((x0,y0,2.1),(x1,y1,2.35),ink); box((x1,y0+.2,2.17),(x1+.01,y1-.2,2.28),gold,0)
        box((x0+.06,y0+.06,.2),(x0+.08,y1-.06,2.1),clay,0)
        for i,z in enumerate((.22,.86,1.5)):
            box((x0+.06,y0+.06,z-.03),(x1-.04,y1-.06,z),clay,0)
            fill(kinds[i],y0+.12,y1-.12,'y',W-.62,z,.46,step=.185)
    fridge(1.0,2.6,[['can'],['green','brown'],['brown']]); group('fridge2'); fridge(-.75,.85,[['can'],['brown','green'],['green']]); group('fridge1')
    # counter with till
    box((.9,-2.1,0),(3.9,-1.3,1.05),clay,.03); box((.8,-2.2,1.05),(4.0,-1.2,1.13),ink,.02); box((.9,-2.115,.12),(3.9,-2.1,.2),gold,0)
    for i in range(4): box((1.0+i*.72,-2.13,.3),(1.62+i*.72,-2.1,.95),shade,.01)
    box((3.0,-1.75,1.13),(3.5,-1.45,1.17),shade); box((3.22,-1.62,1.17),(3.28,-1.56,1.35),ink); box((2.95,-1.66,1.3),(3.55,-1.61,1.7),ink); box((2.98,-1.668,1.33),(3.52,-1.66,1.67),gold,0)
    for i,k in enumerate(['whisky','red','rum','clear','green']): bottle(k,1.1+i*.27,-1.55,1.13,.5)
    group('counter')
    # cartons and crates
    def crate(x,y,z,s=.62):
        box((x,y,z),(x+s,y+s*.8,z+s*.62),carton,.015); box((x+s*.42,y-.004,z),(x+s*.58,y+s*.8+.004,z+s*.62+.004),tape,0)
    for a in [(-2.6,-2.6,0),(-1.9,-2.6,0),(-2.6,-2.0,0),(-1.9,-2.0,0),(-2.5,-2.5,.39),(-1.85,-2.1,.39),(-2.3,-2.3,.78)]: crate(*a)
    box((-2.8,-2.75,-.0),(-1.05,-1.35,.03),shade); group('boxes')
    for a in [(4.2,.5,0),(4.2,1.1,0),(4.2,.8,.39)]: crate(*a)
    group('room')
    box((2.3,2.75,0),(3.8,3.75,.02),ink,.01)
    box((-3.1,D-.03,2.56),(1.8,D-.0,2.84),ink,.01); box((-3.0,D-.04,2.67),(1.7,D-.02,2.73),gold,0)
    box((-W,-D,0),(-2.2,-D+.14,.55),wall); box((W-.14,-D,0),(W,-1.0,.55),wall); box((1.0,-D,0),(W,-D+.14,.55),wall)
    lathe([(0,.2),(.03,.2),(.05,.04),(.6,.04),(.62,.21),(.68,.21)],ink,28).location=(2.4,-.75,0)
    group('room'); _old=set(sc.objects)
    box((-1.0,-.35,0),(.3,.35,.5),clay,.02); box((-.75,-.2,.5),(.05,.2,.85),clay,.02); box((-1.0,-.365,.06),(.3,-.35,.12),gold,0)
    for i in range(6):
        for yy in (-.25,.25): bottle(('whisky','red')[i%2],-.88+i*.21,yy,.5,.42)
    for i in range(3): bottle('green',-.6+i*.24,0,.85,.45)
    for x in set(sc.objects)-_old: x.location.x-=1.0; x.location.y+=.55
    group('stand')
    # plant
    lathe([(0,.2),(.45,.27)],ink,24).location=(4.45,-.55,0)
    for i in range(22):
        a=i*2.4; r=.1+.02*i; lathe([(0,.0),(.12,.1),(.3,.09),(.5,.0)],leaf,8).location=(4.5+r*math.cos(a)*.7,-.55+r*math.sin(a)*.7,.4+.035*(22-i))
    w=bpy.data.worlds.new('w'); sc.world=w; w.use_nodes=True; w.node_tree.nodes['Background'].inputs[0].default_value=(1,.985,.96,1); w.node_tree.nodes['Background'].inputs[1].default_value=.42 if DARK else .62
    l=bpy.data.lights.new('s','SUN'); l.energy=1.7 if DARK else 2.3; l.angle=.12; l.color=(1,.95,.86); o=bpy.data.objects.new('s',l); o.rotation_euler=(math.radians(42),math.radians(8),math.radians(38)); sc.collection.objects.link(o)
    if DARK:  # the shelves glow a little, so the bottles stay readable
        for x0,x1 in ((-3.04,-.76),(-.54,1.74)):
            for z in (.62,1.22,1.82,2.4): area(((x0+x1)/2,D-.5,z),((x0+x1)/2,D-.25,z-1),x1-x0,.08,5,(1,.8,.55))
        for y in (1.8,.05):
            for z in (.8,1.44,2.07): area((-W+.6,y,z),(-W+.4,y,z-1),.08,1.4,4,(.85,.93,1))
    c=bpy.data.cameras.new('c'); c.type='ORTHO'; c.ortho_scale=15.4; o=bpy.data.objects.new('c',c); t=Vector((0,0,.95)); o.location=t+Vector((14,-16,13)); o.rotation_euler=(t-o.location).to_track_quat('-Z','Y').to_euler(); sc.collection.objects.link(o); sc.camera=o
    sc.render.resolution_x,sc.render.resolution_y=2000,1334; sc.render.resolution_percentage=100
    sc.render.film_transparent=True; sc.render.image_settings.file_format='PNG'; sc.render.image_settings.color_mode='RGBA'; sc.render.filepath=OUT+f'/shop_{THEME}.png'
    if 'shop' in PARTS:
        bpy.ops.render.render(write_still=True)
    if 'shop' in PARTS and THEME=='light':
        import json
        from bpy_extras.object_utils import world_to_camera_view as see
        bpy.context.view_layer.update(); spots={}
        sc.render.resolution_percentage=50; cy.samples=12
        for name,objs in G.items():
            if name=='room': continue
            pts=[see(sc,o,x.matrix_world@Vector(q)) for x in objs for q in x.bound_box]; xs=[q.x for q in pts]; ys=[1-q.y for q in pts]
            top=max((x.matrix_world@Vector(q)).z for x in objs for q in x.bound_box); mid=sum((x.matrix_world@Vector(q) for x in objs for q in x.bound_box),Vector())/(8*len(objs)); mid.z=top; pin=see(sc,o,mid)
            spots[name]=[round(v,4) for v in (min(xs),min(ys),max(xs),max(ys),pin.x,1-pin.y)]
            mine=set(x.name for x in objs)
            for x in sc.objects:
                if x.type=='MESH': x.is_holdout=x.name not in mine
            sc.render.filepath=OUT+f'/mask_{name}.png'; bpy.ops.render.render(write_still=True)
        for x in sc.objects: x.is_holdout=False
        json.dump(spots,open(OUT+'/spots.json','w')); sc.render.resolution_percentage=100; cy.samples=SAMPLES
    if 'one' in PARTS:
        for x in list(sc.objects):
            if x.type=='MESH': bpy.data.objects.remove(x)
        c.ortho_scale=1.25; t=Vector((0,0,.5)); o.location=t+Vector((8,-10,3.2)); o.rotation_euler=(t-o.location).to_track_quat('-Z','Y').to_euler(); sc.render.resolution_x=sc.render.resolution_y=360
        for k in P:
            bottle(k,0,0,0,1); sc.render.filepath=OUT+f'/b_{k}_{THEME}.png'; bpy.ops.render.render(write_still=True)
            for x in list(sc.objects):
                if x.type=='MESH': bpy.data.objects.remove(x)

# Cut every picture to the shop itself and save them as the app wants them.
import glob, json
full=px(OUT+'/shop_light.png'); ys,xs=np.where(full[...,3]>.02); h,w=full.shape[:2]
x0,x1,y0,y1=max(0,xs.min()-4)&~1,min(w,xs.max()+6)&~1,max(0,ys.min()-4)&~1,min(h,ys.max()+6)&~1
for f in sorted(glob.glob(OUT+'/*.png')):
    name=os.path.basename(f)[:-4]; a=px(f)
    if name.startswith('shop_'): webp(a[y0:y1,x0:x1],name,88)
    elif name.startswith('mask_'): a[...,:3]=1; webp(a[y0//2:y1//2,x0//2:x1//2],name,50)
    elif name.startswith('b_'): webp(a[8:352,90:270],name,88)
spots=json.load(open(OUT+'/spots.json')); top=h-y1  # numpy rows run from the bottom
print('ASPECT',round((x1-x0)/(y1-y0),4))
for n in ('rack1','rack2','fridge2','fridge1','boxes','stand','counter'):
    q=spots[n]; print('SPOT',n,*[round((v*w-x0)/(x1-x0) if i%2==0 else (v*h-top)/(y1-y0),4) for i,v in enumerate(q)])
