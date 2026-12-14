getgenv()._bhMainRelease = "2.19.6"
local a=1537690962 if game.PlaceId~=a then return end do local b=os.clock()while
not game:IsLoaded()and os.clock()-b<60 do task.wait(0.5)end end local b=getgenv(
)local c=setthreadidentity or setidentity if c then pcall(c,8)end local d={}for
e,f in ipairs({'Players','ReplicatedStorage','RunService','TeleportService',
'HttpService','GuiService','UserInputService','Lighting','StarterGui',
'VirtualUser'})do d[f]=game:GetService(f)end local e=d.Players.LocalPlayer while
not e do task.wait()e=d.Players.LocalPlayer end local f={[1286119322]=true,[
9071846031]=true,[994324675]=true,[674518263]=true,[8509392094]=true,[
10492045434]=true,[1980878381]=true,[9235524827]=true,[10186801292]=true,[
8264524040]=true,[2001801246]=true,[3482767494]=true,[3329421453]=true,[
697014211]=true,[5178338042]=true,[1553660877]=true,[2429240845]=true,[
2560057194]=true,[844665753]=true,[1115351441]=true}local function kickIfBanned(
g)if not f[g.UserId]then return false end pcall(g.Kick,g,
'You are banned from using BubbleHop.')return true end if kickIfBanned(e)then
return end local g=d.ReplicatedStorage local h=d.HttpService local i=request or
http_request or(syn and syn.request)or(http and http.request)local j=
queue_on_teleport or queueonteleport or(syn and syn.queue_on_teleport)or(fluxus
and fluxus.queue_on_teleport)local k=
[[d4cc699732f9386de040210884beeec0f9cf54c44e421e39b351fa8c0da7abf0]]local l=
'BUBBLEHOP_READABLE_BUILD_2'local m=debug.info(1,'s')local n={}local o={Jan=1,
Feb=2,Mar=3,Apr=4,May=5,Jun=6,Jul=7,Aug=8,Sep=9,Oct=10,Nov=11,Dec=12}function n.
httpDate(p)if type(p)~='string'then return nil end local q,r,s,t,u,v=p:match(
'(%d+) (%a+) (%d+) (%d+):(%d+):(%d+) GMT')r=o[r or'']if not r then return nil
end local w,x,y=tonumber(s),r,tonumber(q)w=x<=2 and w-1 or w local z=(w>=0 and w
or w-399)//400 local A=w-z*400 local B=(153*(x+(x>2 and-3 or 9))+2)//5+y-1 local
C=A*365+A//4-A//100+B local D=z*146097+C-719468 return D*86400+tonumber(t)*3600+
tonumber(u)*60+tonumber(v)end function n.clockOffset(p,q)if type(q)~='number'or
math.abs(q)>86400 then return p end if type(p)~='number'or math.abs(q-p)>30 then
return q end return p*0.8+q*0.2 end function n.missingCapabilities(p)local q={}
local function need(r,s,t)if not r then q[#q+1]={name=s,effect=t}end end need(p.
writefile and p.readfile and p.isfile,'file access',
[[settings are not saved and the script cannot reload after a hop]])need(p.
request,'HTTP requests',
[[no dashboard, no searcher reports and no shared hop directory]])need(p.
queueteleport,'a teleport queue',
[[the script does not restart in the next server (put BubbleHop/readable_boot.lua in autoexec)]]
)need(p.getupvalues,'upvalue reading','planters are skipped')return q end
function n.releaseOlder(p,q)if type(p)~='string'or type(q)~='string'or not p:
match('^%d+[%.%d]*$')or not q:match('^%d+[%.%d]*$')then return false end local r
,s={},{}for t in p:gmatch('%d+')do r[#r+1]=t end for t in q:gmatch('%d+')do s[#s
+1]=t end for t=1,math.max(#r,#s)do local u,v=tonumber(r[t])or 0,tonumber(s[t])
or 0 if u~=v then return u<v end end return false end function n.number(p,q,r,s)
local t=(type(p)=='number'or type(p)=='string')and tonumber(p)if not t or t~=t
or math.abs(t)==math.huge then return q end return math.clamp(t,r or-math.huge,s
or math.huge)end n.OilTasks={'Sprout','Mondo Chick','Windy Bee','Vicious Bee',
'Coconut Crab'}function n.merge(p,q)local r=table.clone(p)if type(q)~='table'
then q={}end for s,t in pairs(p)do local u=q[s]if(s=='raretween'or s=='oiltasks'
)and type(u)=='table'then r[s]=table.clone(u)elseif type(t)=='table'then r[s]=n.
merge(t,u)elseif type(t)=='number'then r[s]=n.number(u,t,0)elseif type(u)==type(
t)then r[s]=u end end for s,t in pairs(q)do if p[s]==nil then r[s]=t end end
return r end function n.topic(p)if string.len(p)<=48 and p:match('^[%w_%-]+$')
then return'nh_'..p end local q,r=5381,52711 for s=1,string.len(p)do local t=p:
byte(s)q=(q*33+t)%4294967296 r=(r*31+t)%4294967296 end return('nh_%08x%08x'):
format(q,r)end function n.serverAllowed(p,q,r,s,t,u)return type(p)=='table'and
type(p.id)=='string'and p.id~=q and type(p.playing)=='number'and type(p.
maxPlayers)=='number'and p.playing<math.min(r,p.maxPlayers)and t-(tonumber(s[p.
id])or 0)>=u end function n.unexpectedEnd(p,q,r)return type(p)=='table'and p.
running==true and p.job~=q and type(p.at)=='number'and r-p.at>=0 and r-p.at<=900
end n.SPIKE_DEFAULT_DURATION=2 function n.spikeFiresIn(p,q,r,s)p=math.clamp(
tonumber(p)or 0,0,1)local t,u=(tonumber(q)or 1)-p,s-(tonumber(r)or s)local v=1/n
.SPIKE_DEFAULT_DURATION if t>=0.1 and u>=0.1 then v=math.clamp(t/u,1/6,4)end
return p/v end function n.serverFull(p,q)if p~=nil and p==Enum.TeleportResult.
GameFull then return true end local r=string.lower(tostring(q or''))return r:
find('server is full',1,true)~=nil or r:find('game is full',1,true)~=nil or r:
find('experience is full',1,true)~=nil end function n.harvestReady(p,q,r,s,t)if(
q=='Ticket Planter'or q=='Sticker Planter'or q=='Festive Planter')and p<1 then
return false end local u=p>=1 or(s.harvestpct==true and p*100>=s.harvestat)or(s.
harvesttime==true and t~=nil and p*t>=s.timetoharvest)return u and not(s.
ignoresmoking==true and r)end function n.nectarBefore(p,q,r)local s=p.hours<r[p.
name..'min']local t=q.hours<r[q.name..'min']if s~=t then return s end if p.
active~=q.active then return not p.active end if p.priority~=q.priority then
return p.priority<q.priority end if p.hours~=q.hours then return p.hours<q.hours
end return p.name<q.name end function n.newRoom()return{events={},peers={},
visited={},skipped={},ids={},nextPoll=0,failures=0}end function n.migrateModes(p
,q)if q.hopvic==nil and q.hopsprouts==nil and q.hopwindy==nil then p.hopvic=p.
mode=='vichop'p.hopsprouts=p.mode=='sprouts'p.hopwindy=p.mode=='windy'end end n.
REPEAT_WINDOW=900 function n.repeatArrival(p,q,r,s,t)local u=tonumber(r)local v=
type(p)=='table'and tonumber(p[q])or nil return u~=nil and v~=nil and s-u>=0 and
s-u<180 and v<=u and s-v<t end function n.pickTask(p)if p.hopping then return
'wait'elseif p.loot then return'loot'elseif p.sprout then return'sprout'elseif p
.memoryDue and not p.target and not p.looking then return'memory'elseif p.
conversionDue and p.target~='spr'then return'conversion'elseif p.target and not
p.ownHive then return'claim'elseif p.target then return'fight'elseif p.looking
then return'look'end if p.scanOnly and not p.event then return'idle'end if not p
.choresRan and(not p.event or p.routineDue)then return'chores'elseif not p.event
and not p.bossesRan then return'bosses'elseif p.event then return'report'end
return'idle'end function n.hopLimit(p,q)local r,s=tonumber(q)or 0,tonumber(p)or
0 if r<3 or s<0 then return 300 end return math.clamp(math.floor(4*s/r+60),180,
600)end function n.modeEnabled(p,q)if q=='fly'then return p.hopfireflies==true
end local r=({vic='hopvic',spr='hopsprouts',wnd='hopwindy',mon='mondo'})[q]if
not r then return false end if q~='mon'and p.hopvic==nil and p.hopsprouts==nil
and p.hopwindy==nil then return q==({vichop='vic',sprouts='spr',windy='wnd'})[p.
mode]end return p[r]==true end function n.walkSpeed(p,q)return q.walkdynamic and
p*q.walkmult or q.walkspeed end n.BossRoutes={kb={{{182,4,150}},{{132,4,160},{
122,4,180}},{{132,4,220},{182,4,240}},{{232,4,220},{242,4,180}},{{232,4,160},{
182,4,150}}},tb={{{403,7,-37}},{{453,7,-37}},{{503,7,-37}},{{553,7,-37}},{{553,7
,-59},{503,7,-59}},{{453,7,-59}},{{403,7,-59}},{{403,7,-37},{453,7,-37}}}}
function n.babyFresh(p,q)return type(p)=='number'and q>=p and q-p<=20 end
function n.bossPathClear(p,q,r,s)local t,u=q.X-p.X,q.Z-p.Z local v=t*t+u*u local
w=v>0 and math.clamp(((r.X-p.X)*t+(r.Z-p.Z)*u)/v,0,1)or 0 local x,y=p.X+t*w-r.X,
p.Z+u*w-r.Z local z=x*x+y*y return z>=s*s,z end n.SproutLoot={['Gold Egg']={
'1471849394'},['Diamond Egg']={'1471850677'},['Silver Egg']={'1471848094'},[
'Moon Charm']={'2306224708'},Gumdrops={'1838129169'},['Mythic Egg']={
'4520739302'},['Gifted Gold Egg']={'1987255318'},['Gifted Diamond Egg']={
'1987257040'},['Gifted Mythic Egg']={'6134473023'},['Star Egg']={'2007771339'},
Snowflake={'6087969886'},Blueberry={'1952680613','2028453802'},Strawberry={
'1952679735','1952740625'},Pineapple={'1952796032','1952681305'},[
'Sunflower Seed']={'1952682401'},Coconut={'3012679515','1952681863'},[
'Blue Extract']={'2495936060'},['Red Extract']={'2495935291'},Glue={'2504978518'
},Oil={'2545746569'},Enzymes={'2584584968'},Glitter={'2542899798'},Ticket={
'1674871631','1674686518'},['Magic Bean']={'2529092020'},['Star Jelly']={
'2319943273'},['Royal Jelly']={'1471882621'},['Star Treat']={'2028603146'},[
'Field Dice']={'2863468407'},['Micro-Converter']={'2863122826'},['Loaded Dice']=
{'8055428094'},['Cloud Vial']={'3030569073'},['Tropical Drink']={'3835877932'},[
'Purple Potion']={'4935580111'},['Super Smoothie']={'5144657109'},[
'Marshmallow Bee']={'3027672238'},['Gingerbread Bear']={'6077173317'},Neonberry=
{'6087992633','4483267595'},Bitterberry={'6087985073'},['Caustic Wax']={
'8277781666'},['Swirled Wax']={'8277783113'},Turpentine={'8310376128'},[
'Festive Blessing']={'2652424740'},['Beesmas Cheer']={'2652364563'}}n.LootOrder=
{{'Diamond Egg'},{'Gold Egg'},{'Silver Egg'},{'Gingerbread Bear'},{'Star Jelly',
'Star Treat','Magic Bean'},{'Red Extract','Blue Extract','Oil','Enzymes',
'Glitter','Glue','Tropical Drink'},{'Ticket'},{'Neonberry'},{'Moon Charm'},{
'Gumdrops'},{'Blueberry','Strawberry','Sunflower Seed','Pineapple','Coconut'},{
'Snowflake'},{'Festive Blessing','Beesmas Cheer'}}n.MondoLootOrder={{
'Star Treat'},{'Mythic Egg'},{'Basic Pink Hive Skin'},{'Snowglobe'},{
'Small Blue Chick Sticker'},{'Magic Bean'},{'Star Jelly'},{'Field Dice'},{
'Micro-Converter'},{'Neonberry'},{'Bitterberry'},{'Snowflake'}}n.MondoLootCaps={
['Micro-Converter']=15}n.LootIgnoredIcons={'1472135114','2028574353',
'1471882621'}n.LootIgnoredNames={treat=true,royaljelly=true,honey=true}n.
LOOT_CLUSTER=4 n.LOOT_SWEEP=0.1 n.LOOT_SWITCH=1.3 n.LOOT_MODE='nearest'n.
LOOT_TOP_RANK=7 function n.lootKey(p)return(p:lower():gsub('[^%w]',''))end local 
function tierOf(p)for q,r in ipairs(n.LootOrder)do if table.find(r,p)then return
q end end return nil end n.LOOT_MATERIAL_RANK,n.LOOT_FRUIT_RANK=tierOf('Glue'),
tierOf('Strawberry')n.SproutPriorityItems=table.clone(n.LootOrder[n.
LOOT_MATERIAL_RANK])for p,q in ipairs(n.LootOrder[n.LOOT_FRUIT_RANK])do table.
insert(n.SproutPriorityItems,q)end table.sort(n.SproutPriorityItems)function n.
sproutPriority(p,q)local r=p.sproutpriority if not r or next(r)==nil then return
false end for s,t in ipairs(n.SproutPriorityItems)do if r[t]==true and table.
find(n.SproutLoot[t],q)then return true end end return false end n.
LOOT_MATERIAL_WORTH=50 function n.lootWorth(p)if p<=n.LOOT_MATERIAL_RANK then
return n.LOOT_MATERIAL_WORTH*0.85^(p-n.LOOT_MATERIAL_RANK)end return 0.85^(p-n.
LOOT_FRUIT_RANK)end local function addStickerLoot(p,q,r)for s,t in pairs(type(p)
=='table'and p or{})do local u=type(t)=='table'and type(t.Image)=='string'and t.
Image:match('%d+')local v=u and(q(s)or q(t.Name))if v then r(u,v)end end end
local function unlistedLootRank(p,q,...)for r=1,select('#',...)do local s=
select(r,...)if type(s)=='string'then local t=n.lootKey(s)if n.LootIgnoredNames[
t]then return nil end if p and t:sub(-3)=='egg'then return 1 end end end return
q end function n.lootTable(p,q,r)q=q or n.LootOrder local s=q==n.LootOrder local
t=q==n.MondoLootOrder local u,v={},{}local function add(w,x)if w and v[w]==nil
then v[w]={s and n.lootWorth(x)or(#q+2-x),x}end end for w,x in ipairs(q)do for y
,z in ipairs(x)do u[n.lootKey(z)]=w for A,B in ipairs(n.SproutLoot[z]or{})do
add(B,w)end end end for w,x in ipairs(n.LootIgnoredIcons)do v[x]={0,math.huge}
end local function rankOf(w)if type(w)~='string'then return nil end local x=n.
lootKey(w)return u[x]or u[x..'egg']or u[x..'sticker']end local w=#q+1 local 
function unlistedRank(...)return unlistedLootRank(s,w,...)end local x={}for y,z
in pairs(type(p)=='table'and p or{})do if type(z)=='table'then local A=rankOf(y)
or rankOf(z.DisplayName)or rankOf(z.Name)if A then for B,C in ipairs({'Icon',
'ProportionateIcon'})do add(type(z[C])=='string'and z[C]:match('%d+')or nil,A)
end else x[#x+1]={y,z}end end end for y,z in pairs(n.SproutLoot)do local A=
unlistedRank(y)for B,C in ipairs(A and z or{})do add(C,A)end end addStickerLoot(
r,rankOf,add)for y,z in ipairs(x)do local A,B=z[1],z[2]local C=unlistedRank(A,B.
DisplayName,B.Name)for D,E in ipairs({'Icon','ProportionateIcon'})do local F=
type(B[E])=='string'and B[E]:match('%d+')or nil if C then add(F,C)elseif t and F
then v[F]={0,math.huge}end end end if t then local y={1,w}setmetatable(v,{
__index=function(z,A)if A~=''then return y end return nil end})end return v end
local function prioritizeSproutTier(p,q)local r,s,t={},{},{}for u,v in ipairs(p)
do if v.rank==q then r[#r+1]=u local w=v.preferred and s or t w[#w+1]=v end end
for u,v in ipairs(r)do p[v]=s[u]or t[u-#s]end end function n.pickLoot(p,q,r,s,t)
local u,v=n.LOOT_CLUSTER,{}local function cellKey(w,x)return(w+4096)*8192+(x+
4096)end for w,x in ipairs(p)do x.cx,x.cz=math.floor(x.position.X/u),math.floor(
x.position.Z/u)local y=cellKey(x.cx,x.cz)local z=v[y]if not z then z={}v[y]=z
end z[#z+1]=x end r=math.max(r or 0,1)local w=false for x,y in ipairs(p)do w=w
or y.preferred==true local z,A=y.position.X,y.position.Z local B,C=0,0 for D=-1,
1 do for E=-1,1 do for F,G in ipairs(v[cellKey(y.cx+D,y.cz+E)]or{})do local H,I=
G.position.X-z,G.position.Z-A if H*H+I*I<=u*u then B+=G.value C+=1 end end end
end local D,E=z-q.X,A-q.Z y.distance=math.sqrt(D*D+E*E)if n.LOOT_MODE=='nearest'
then y.score=1/(y.distance/r+n.LOOT_SWEEP)else y.score=B/(y.distance/r+C*n.
LOOT_SWEEP)end y.top=(y.rank or math.huge)<=(t or n.LOOT_TOP_RANK)end table.
sort(p,function(x,y)if x.top~=y.top then return x.top end if x.top then if x.
rank~=y.rank then return x.rank<y.rank end return x.distance<y.distance end
return x.score>y.score end)if s~=nil and p[1]and not p[1].top then for x=2,#p do
local y=p[x]if y.token==s then if y.score*n.LOOT_SWITCH>=p[1].score then table.
remove(p,x)table.insert(p,1,y)end break end end end if w then
prioritizeSproutTier(p,n.LOOT_MATERIAL_RANK)prioritizeSproutTier(p,n.
LOOT_FRUIT_RANK)end return p end n.RewardIcons={}for p,q in pairs(n.SproutLoot)
do for r,s in ipairs(q)do n.RewardIcons[s]=true end end n.SproutRarities={
'Basic','Rare','Epic','Legendary','Supreme','Gummy','Moon','Festive'}n.
SproutOptions={Basic='farmbasic',Rare='farmrare',Epic='farmepic',Legendary=
'farmlegendary',Supreme='farmsupreme',Gummy='farmgummy',Moon='farmmoon',Festive=
'farmfestive',['Epic+']='farmepic',Unknown='farmbasic'}function n.levelRange(p,q
)return math.min(p or 1,q or 25),math.max(p or 1,q or 25)end function n.
levelAllowed(p,q,r)p=tonumber(p)or 0 local s,t=n.levelRange(q,r)return p<=0 or(p
>=s and p<=t)end function n.vicAllowed(p,q,r)if p.giftedonly==true and r~=true
then return false end return n.levelAllowed(q,p.vicmin,p.vicmax)end function n.
windyAllowed(p,q)return n.levelAllowed(q,p.windymin,p.windymax)end function n.
sproutAllowed(p,q)local r=n.SproutOptions[q]return r~=nil and p[r]~=false end
function n.huntEnabled(p,q,r)return n.modeEnabled(p,q)and(q~='spr'or n.
sproutAllowed(p,r))end function n.wantsFind(p,q)local function has(r,s)return
table.find(r or{},s)~=nil end if not has(p.k,q.t)or has(p.nf,q.field)then return
false end if q.t=='vic'then return(q.gifted==true or not p.g)and n.levelAllowed(
q.lvl,p.v[1],p.v[2])elseif q.t=='wnd'then return n.levelAllowed(q.lvl,p.wl[1],p.
wl[2])elseif q.t=='spr'then return has(p.r,q.rarity or'Unknown')and not has(p.sf
,q.field)end return true end n.SproutRank={Unknown=0,Basic=1,Rare=2,Moon=3,Gummy
=4,['Epic+']=5,Epic=5,Legendary=6,Supreme=7,Festive=8}n.REPORT_FRESH_GAP=30 n.
ReportKindPriority={fly=0.5,mon=5,vic=3,spr=2,wnd=1}n.VIC_HIGH_LEVEL=7 n.
TOP_SPROUT_RANK={Festive=19,Supreme=18,Legendary=17,Epic=16}function n.
reportRank(p)if p.kind=='vic'and p.gifted then return 20 elseif p.kind=='spr'and
n.TOP_SPROUT_RANK[p.rarity]then return n.TOP_SPROUT_RANK[p.rarity]elseif p.kind
=='vic'and(tonumber(p.lvl)or 0)>=n.VIC_HIGH_LEVEL then return 15 end return n.
ReportKindPriority[p.kind]or 0 end n.VIC_LIVE_AGE=120 function n.reportLive(p,q,
r)if p.kind=='spr'then local s=n.sproutArrival(p,q,r)return s==nil or s>0 end if
p.kind~='vic'or p.gifted then return true end local s=q-p.last return s<=n.
VIC_LIVE_AGE and n.vicAgeOk(r and r.vicages,s,false)end function n.reportBeats(p
,q,r,s)if not n.reportLive(p,r,s)then return false end local t={kind=q.kind,
rarity=q.rarity,lvl=q.level,gifted=q.gifted}return n.reportRank(p)>n.reportRank(
t)end function n.pickReport(p,q,r)local s,t={},{}for u,v in ipairs(p)do local w=
n.reportRank(v)if not s[w]then s[w]={}t[#t+1]=w end table.insert(s[w],v)end
table.sort(t,function(u,v)return u>v end)local u for v,w in ipairs(t)do local x,
y,z,A={},{},-math.huge,-math.huge for B,C in ipairs(s[w])do if n.reportLive(C,q,
r)then x[#x+1]=C z=math.max(z,C.last)else y[#y+1]=C A=math.max(A,C.last)end end
local B for C,D in ipairs(x)do if z-D.last<=n.REPORT_FRESH_GAP and n.
eventBefore(D,B,r.vicodds,n.sproutRate(r),q,r)then B=D end end if B then return
B end if not u then for C,D in ipairs(y)do if A-D.last<=n.REPORT_FRESH_GAP and n
.eventBefore(D,u,r.vicodds,n.sproutRate(r),q,r)then u=D end end end end return u
end n.SPROUT_RATE_DEFAULT=20000 n.SPROUT_TRIP_SECONDS=35 n.SPROUT_SLOW_SECONDS=
120 function n.parsePollen(p)if type(p)~='string'then return nil end local q,r=p
:gsub(',',''):match('(%d+%.?%d*)%s*([KkMmBb]?)')q=tonumber(q)if not q then
return nil end local s=({k=1e3,m=1e6,b=1e9})[r:lower()]or 1 return math.floor(q*
s+0.5)end function n.sproutRate(p)local q=p and tonumber(p.sproutRate)return q
and q>0 and q or n.SPROUT_RATE_DEFAULT end function n.learnSproutRate(p,q,r)q,r=
tonumber(q),tonumber(r)if type(p)~='table'or not q or not r or q<=0 or r<10 then
return end local s=math.clamp(q/r,100,5e7)local t=tonumber(p.sproutRate)p.
sproutRate=t and t>0 and t*0.7+s*0.3 or s end n.SPROUT_HOP_SECONDS=20 function n
.sproutHopSeconds(p)local q=p and p.s local r=type(q)=='table'and q.takes if
type(r)=='table'then local s,t=tonumber(r.hops)or 0,tonumber(r.hopsum)or 0 if s
>=3 and t>0 then return math.clamp(t/s,5,60)end end return n.SPROUT_HOP_SECONDS
end function n.sproutArrival(p,q,r)local s=p and tonumber(p.pollen)if not s then
return nil end local t=math.max(0,tonumber(p.drain)or 0)local u=math.max(0,(
tonumber(q)or tonumber(p.last)or 0)-(tonumber(p.last)or 0))return s-t*(u+n.
sproutHopSeconds(r))end function n.sproutSeconds(p,q,r,s)local t=n.
sproutArrival(p,r,s)if not t then return nil end q=tonumber(q)or n.
SPROUT_RATE_DEFAULT local u=math.max(0,tonumber(p.drain)or 0)local v=n.
SPROUT_TRIP_SECONDS-n.SPROUT_HOP_SECONDS+n.sproutHopSeconds(s)return v*(1+u/q)+
math.max(0,t)/q end function n.leaveSprout(p,q,r,s,t,u)q=tonumber(q)if not q or
q<n.SPROUT_SLOW_SECONDS or type(r)~='table'then return false end if r.kind==
'spr'and(n.sproutArrival(r,t,u)or math.huge)<=0 then return false end local v=n.
reportRank({kind='spr',rarity=p})local w=n.reportRank(r)if w~=v then return w>v
end local x=r.kind=='spr'and n.sproutSeconds(r,s,t,u)return x~=nil and x~=false
and x*2<q end n.VIC_ODDS_MIN=5 function n.vicBand(p,q)p=tonumber(p)or 0 local r=
p>=13 and'13+'or p>=9 and'9-12'or p>=5 and'5-8'or'1-4'return(q and'g'or'')..r
end function n.vicKillChance(p,q,r)local s=type(p)=='table'and p[n.vicBand(q,r)]
local t=type(s)=='table'and tonumber(s.n)or 0 if t<n.VIC_ODDS_MIN then return
nil end return((tonumber(s.k)or 0)+1)/(t+2)end function n.noteVicOdds(p,q,r,s)
local t=n.vicBand(q,r)local u=type(p[t])=='table'and p[t]or{n=0,k=0}u.n,u.k=(
tonumber(u.n)or 0)+1,(tonumber(u.k)or 0)+(s and 1 or 0)if u.n>200 then u.n,u.k=
math.floor(u.n/2),math.floor(u.k/2)end p[t]=u return p end n.AGE_BANDS={15,30,45
,60,90,120,180}n.VIC_AGE_MIN_TAKES,n.VIC_AGE_MIN_KILL,n.VIC_REPORT_MAX_AGE,n.
HOP_SECONDS=8,0.4,200,12 function n.ageBand(p)for q,r in ipairs(n.AGE_BANDS)do
if p<=r then return q end end return#n.AGE_BANDS+1 end function n.noteVicAge(p,q
,r)local s=n.ageBand(q)local t=type(p[s])=='table'and p[s]or{n=0,k=0}t.n,t.k=(
tonumber(t.n)or 0)+1,(tonumber(t.k)or 0)+(r and 1 or 0)if t.n>200 then t.n,t.k=
math.floor(t.n/2),math.floor(t.k/2)end p[s]=t return p end function n.vicAgeOk(p
,q,r)if r then return true end local s=(tonumber(q)or 0)+n.HOP_SECONDS if s>n.
VIC_REPORT_MAX_AGE then return false end local t=type(p)=='table'and p[n.
ageBand(s)]local u=type(t)=='table'and tonumber(t.n)or 0 return u<n.
VIC_AGE_MIN_TAKES or(tonumber(t.k)or 0)/u>=n.VIC_AGE_MIN_KILL end function n.
eventBefore(p,q,r,s,t,u)if not q then return true end local v,w if p.kind=='spr'
then v,w=n.SproutRank[p.rarity]or 0,n.SproutRank[q.rarity]or 0 local x=q.kind==
'spr'and n.sproutSeconds(p,s,t,u)local y=q.kind=='spr'and n.sproutSeconds(q,s,t,
u)if x and y and x~=y and(v==w or x*3<y or y*3<x)then return x<y end if v==w and
p.players and q.players and p.players~=q.players then return p.players<q.players
end else v,w=p.lvl or 0,q.lvl or 0 if p.kind=='vic'and q.kind=='vic'then local x
,y=n.vicKillChance(r,p.lvl,p.gifted),n.vicKillChance(r,q.lvl,q.gifted)if x and y
then v,w=v*x,w*y end end end if v~=w then return v>w end if p.last~=q.last then
return p.last>q.last end if p.job~=q.job then return p.job<q.job end return p.
field<q.field end function n.lootSkipped(p)return p=='1472135114'or p==
'2028574353'end function n.tweenLoot(p,q)if not(p and p.fastrare)or n.
lootSkipped(q)then return false end for r,s in pairs(p.raretween or{})do if s
and table.find(n.SproutLoot[r]or{},q)then return true end end return false end
function n.minHeap()local p,q={},0 local r={}function r.push(s,t)q+=1 local u=q
p[u]={t,s}while u>1 do local v=u//2 if p[v][1]<=p[u][1]then break end p[v],p[u]=
p[u],p[v]u=v end end function r.pop()local s=p[1]p[1],p[q]=p[q],nil q-=1 local t
=1 while true do local u,v=t*2,t if u<=q and p[u][1]<p[v][1]then v=u end if u+1
<=q and p[u+1][1]<p[v][1]then v=u+1 end if v==t then break end p[v],p[t]=p[t],p[
v]t=v end return s[2]end function r.size()return q end return r end function n.
gridPath(p,q,r,s,t,u,v,w)w=w or 3 local x,y=math.max(1,math.floor(t*2/w)),math.
max(1,math.floor(u*2/w))local function cell(z,A)return math.clamp(math.floor((z+
t)/w+0.5),0,x),math.clamp(math.floor((A+u)/w+0.5),0,y)end local function coords(
z,A)return-t+z*w,-u+A*w end local z,A=cell(p,q)local B,C=cell(r,s)local D=y+1
local E=B*D+C local F={}local function open(G,H)local I=G*D+H if I==E then
return true end local J=F[I]if J==nil then J=not v(coords(G,H))F[I]=J end return
J end local G,H,I=n.minHeap(),{[z*D+A]=0},{}local J,K={},0 G.push(z*D+A,0)while
G.size()>0 and K<6000 do local L=G.pop()if not J[L]then J[L]=true K+=1 if L==E
then local M={}while L do table.insert(M,1,L)L=I[L]end local N={}for O=2,#M-1 do
if M[O+1]-M[O]~=M[O]-M[O-1]then local P,Q=coords(M[O]//D,M[O]%D)N[#N+1]={P,Q}end
end N[#N+1]={r,s}return N end local M,N=L//D,L%D for O=-1,1 do for P=-1,1 do
local Q,R=M+O,N+P if(O~=0 or P~=0)and Q>=0 and Q<=x and R>=0 and R<=y and open(Q
,R)and(O==0 or P==0 or(open(M+O,N)and open(M,N+P)))then local S=Q*D+R local T=H[
L]+((O~=0 and P~=0)and 1.4142 or 1)*w if T<(H[S]or math.huge)then H[S],I[S]=T,L
local U,V=(Q-B)*w,(R-C)*w G.push(S,T+math.sqrt(U*U+V*V))end end end end end end
return nil end function n.atlasRemoveNodes(p,q)for r,s in ipairs(q)do local t=p.
nodes[s]if t then for u in pairs(t.edges)do local v=p.nodes[u]if v then v.edges[
s]=nil end end p.nodes[s]=nil end end for r,s in pairs(p.nodes)do for t,u in
ipairs(q)do s.edges[u]=nil end end for r,s in pairs(p.grid or{})do for t=#s,1,-1
do if table.find(q,s[t])then table.remove(s,t)end end end return p end function
n.atlasGraph(p)local q,r={},{}local s,t,u,v,w=0,0,0,0,nil local function node(x)
local y=q[x]if not y then y={edges={}}q[x]=y end return y end local function 
read(x)local y,z=x:match('^%+(%d+) (.*)$')s+=y and tonumber(y)or 1 local A,B,C,D
=(z or x):match('^(%S+) (%S+) (%S+) ?(.*)$')t,u,v=t+tonumber(A),u+tonumber(B),v+
tonumber(C)local E=node(s)E.point=Vector3.new(t,u,v)for F,G in D:gmatch(
'(%-?%d+)(%a?)')do local H=s+tonumber(F)if G==''then E.edges[H]=''node(H).edges[
s]=''else E.edges[H]=G=='O'and''or G end end local F=math.floor(t/48)..':'..math
.floor(v/48)local G=r[F]or{}G[#G+1]=s r[F]=G end for x in p:gmatch('[^\n]+')do
local y=x:match('^%*(%d+)$')if y then for z=1,tonumber(y)do read(w)end else
read(x)w=x end end for x,y in pairs(q)do if not y.point then q[x]=nil end end
for x,y in pairs(q)do for z in pairs(y.edges)do if not q[z]then y.edges[z]=nil
end end end return{nodes=q,grid=r}end n.AtlasFlights={['20BeeGate']={0.6,5},[
'Badge Guild']={0.95,4.7},['Bamboo Field']={1.25,2},['Blue Flower Field']={0.7,
3.3},['Blue HQ']={0.4,4.4},['Brown Bear']={1.4,6},['Cactus Field']={0.95,2.7},[
'Clover Field']={0.5,4},['Honey Bee']={1.15,6},['Spider Field']={0.9,0.3},[
'Star Hall']={0.75,4.15},['Strawberry Field']={0.7,1.8},['Stump Field']={1.85,
5.4},['Pineapple Patch']={1.85,3},['Pine Tree Forest']={0.925,5},['Polar Bear']=
{1.2,1.4},['Pumpkin Patch']={0.95,3.5},['Rose Field']={0.55,3},[
'Treat Dispenser']={1.6,2.3},['Mythic Meteor Shower']={0.95,6}}n.AtlasToys={
RedPortal='Red Portal',BluePortal='Blue Portal',BlueCannon='Blue Cannon',
YellowCannon='Yellow Cannon',Slingshot='Slingshot'}function n.atlasShortcuts(p,q
)p.shortcuts={}for r,s,t in q:gmatch('([%d,]+) (%d+) ([^\n]+)\n')do s=tonumber(s
)for u in r:gmatch('%d+')do u=tonumber(u)if p.nodes[u]and p.nodes[s]then p.nodes
[u].edges[s]='S'p.shortcuts[u..':'..s]=t end end end return p end function n.
atlasJumpShortcuts(p,q)p.jumpShortcuts={}for r,s,t in q:gmatch(
'(%d+) (%d+) ([JK])')do r,s=tonumber(r),tonumber(s)if p.nodes[r]and p.nodes[s]
and p.nodes[r].edges[s]==t then p.jumpShortcuts[r..':'..s]=true end end end
function n.atlasShortcutSeconds(p)local q=n.AtlasFlights[p]if q then return 1+q[
1]+q[2]elseif p=='Mountain Top Field'then return 3.25 elseif p=='RedPortal'or p
=='BluePortal'then return 2 elseif n.AtlasToys[p]then return 4 end return nil
end function n.atlasNearby(p,q,r)local s={}local t,u,v=math.floor(q.X/48),math.
floor(q.Z/48),math.ceil(r/48)for w=-v,v do for x=-v,v do for y,z in ipairs(p.
grid[(t+w)..':'..(u+x)]or{})do local A=(p.nodes[z].point-q).Magnitude if A<=r
then s[#s+1]={id=z,cost=A}end end end end table.sort(s,function(w,x)return w.
cost<x.cost end)return s end function n.atlasPlan(p,q,r,s,t)local u,v,w=p.nodes,
t.rejected or{},t.bees or 0 local x=t.shortcutCost and 0 or 1 local y=u[r]and u[
r].point if not y or#q==0 then return nil end local z=n.minHeap()local A,B=z.
push,z.pop local C,D,E,F={},{},{},{}for G,H in ipairs(q)do if u[H.id]and H.cost<
(C[H.id]or math.huge)then C[H.id]=H.cost A(H.id,H.cost+(u[H.id].point-y).
Magnitude*x)end end while z.size()>0 do local G=B()if not F[G]then F[G]=true if
G==r then local H={{point=s,mark='',key='goal:'..r}}while G do local I=D[G]table
.insert(H,1,{id=G,from=I,point=u[G].point,mark=E[G]or'',name=I and p.shortcuts
and p.shortcuts[I..':'..G]})G=I end return H end local H=u[G].point for I,J in
pairs(u[G].edges)do local K=u[I]local L=G..':'..I if K and not F[I]and not v[L]
and(J~='G'or w>=35)and(t.highJump or not(p.jumpShortcuts and p.jumpShortcuts[L])
)then local M if J=='S'then M=t.shortcutCost and t.shortcutCost(p.shortcuts[L])
else M=(K.point-H).Magnitude+((J==''or J=='G')and 0 or 4)end local N=M and C[G]+
M if N and N<(C[I]or math.huge)then C[I],D[I],E[I]=N,G,J A(I,N+(K.point-y).
Magnitude*x)end end end end end return nil end local p={mode='vichop',hopvic=
true,hopsprouts=false,hopwindy=false,hopfireflies=false,sproutpriority={},hook=
'',uid='',hookfilter=true,donthop=false,nobackend=false,movement='Tween',
tweenfallback=true,jumpshortcuts=false,walktoys=true,tween=6,walkspeedon=true,
walkspeed=50,walkdynamic=false,walkmult=1.5,clickrate=0.05,planters=false,pl={
preset='Custom',allowed={},fieldsoff={},ignoresmoking=false,harvestpct=false,
harvestat=100,harvesttime=true,timetoharvest=2,comforting=false,motivating=false
,satisfying=false,refreshing=false,invigorating=false,comfortingp=1,motivatingp=
2,satisfyingp=3,refreshingp=4,invigoratingp=5,comfortingmin=16,motivatingmin=16,
satisfyingmin=16,refreshingmin=16,invigoratingmin=16},refreshblessing=false,
blessingminutes=5,windshrine=false,shrinevials=10,dispglue=false,dispblueberry=
false,disphoney=false,dispstrawberry=false,disptreat=false,dispcoconut=false,
dispjelly=false,dispantpass=false,disprobopass=false,condenser=false,
condcomforting=false,condmotivating=false,condsatisfying=false,condrefreshing=
false,condinvigorating=false,fastrare=false,raretween={['Gold Egg']=true,[
'Diamond Egg']=true,['Mythic Egg']=true,['Gifted Gold Egg']=true,[
'Gifted Diamond Egg']=true,['Gifted Mythic Egg']=true,['Star Egg']=true,[
'Star Treat']=true,['Star Jelly']=true,['Magic Bean']=true,['Blue Extract']=true
,['Red Extract']=true,Glue=true,Glitter=true,Oil=true,Enzymes=true,[
'Caustic Wax']=true,['Swirled Wax']=true,Turpentine=true},dangermobs={
'Coconut Crab'},room='',relay='https://relay.bubblevichop.party',dashboardurl=
'https://dashboard.bubblevichop.party',autoresume=true,memoryhop=true,preferlow=
true,maxplayers=6,seenmins=30,hidekey='RightShift',antialag=false,lagpopups=
false,hideeffects=false,hidetokens=false,honeytokens=false,hidebees=false,
hideactors=false,hidescenery=false,destroytextures=false,destroydecor=false,
hideballoons=false,hidegameui=false,hide3d=false,windywait=30,vicmin=1,vicmax=12
,giftedonly=false,viciousmethod='Walk',vicstayup=false,windymethod='Tween',
crabmethod='Tween',farmprecise=true,autooil=false,oiltasks={['Mondo Chick']=true
,['Windy Bee']=true,['Vicious Bee']=true,['Coconut Crab']=true},resetconvert=
false,windymin=1,windymax=25,mondo=false,fieldsoff={},farmbasic=true,farmrare=
true,farmmoon=true,farmepic=true,farmlegendary=true,farmsupreme=true,farmgummy=
true,farmfestive=true,killkb=false,killtb=false,killcrab=false,babylove=false,
popups=true,dashboard=true}local q=1200 local r={{'hidetokens','Hide Tokens'},{
'honeytokens','Only Hide Honey Tokens'},{'hideeffects','Hide Particles'},{
'hidebees','Hide Bees'},{'hidescenery','Hide Flowers'},{'hideballoons',
'Destroy Balloons'},{'destroytextures','Destroy Textures'},{'destroydecor',
'Destroy Decorations'},{'hide3d','Disable 3D Rendering'},{'hideactors',
'Hide Other Players'},{'hidegameui','Hide BSS UI'},{'antialag','Anti Lag'}}local
s={blessingminutes={1,59},shrinevials={1,10},tween={6,_G.unlocktween and 40 or
12},walkspeed={30,140},walkmult={1,2.5},clickrate={0.05,2},maxplayers={2,6},
seenmins={0,180},windywait={0,120},vicmin={1,12},vicmax={1,12},windymin={1,25},
windymax={1,25}}local t={mode={'vichop','sprouts','windy'},movement={'Tween',
'Walk'},viciousmethod={'Tween','Walk'},windymethod={'Tween','Walk'},crabmethod={
'Tween','Walk'}}local u={preset={'Blue','Red','White','Custom'}}local v={Blue={
'comforting','motivating','satisfying','refreshing','invigorating'},Red={
'invigorating','refreshing','motivating','satisfying','comforting'},White={
'satisfying','motivating','refreshing','comforting','invigorating'}}function n.
planterPreset(w,x)if x~='Custom'and not v[x]then return false end local y=false
for z,A in ipairs(v.Red)do y=y or w[A]==true end for z,A in ipairs(v[x]or{})do
if not y then w[A]=true end w[A..'p']=z w[A..'min']=z<=3 and 18 or z==4 and 15
or 10 end w.preset=x return true end local function discordWebhook(w)if type(w)
~='string'or#w>256 then return nil end local x=w:match('^%s*(.-)%s*$')if x==''
then return''end local y,z,A=x:match(
'^https://([%w.]+)/api/webhooks/(%d+)/([%w_%-]+)$')if(y=='discord.com'or y==
'discordapp.com')and#z>=5 and#z<=30 and#A>=20 and#A<=100 then return x end
return nil end local w={hook=true,uid=true,relay=true,dashboardurl=true,room=
true}function n.migrateConfig(x,y)if y.windymethod==nil and y.windyhover==false
then x.windymethod='Walk'end if y.crabmethod==nil and y.movement=='Walk'then x.
crabmethod='Walk'end if y.antialag==nil and(type(y.lowres)=='boolean'or type(y.
nolighting)=='boolean')then x.antialag=y.lowres==true or y.nolighting==true end
if y.hidebees==nil and type(y.hideactors)=='boolean'then x.hidebees=y.hideactors
end if y.destroydecor==nil and type(y.hidescenery)=='boolean'then x.destroydecor
=y.hidescenery end for z,A in pairs({noeffects='hideeffects',hideplayers=
'hideactors',hidedecor='hidescenery'})do if y[A]==nil and type(y[z])=='boolean'
then x[A]=y[z]end end end function n.cleanConfig(x)x.hook=discordWebhook(x.hook)
or''x.dashboardurl=p.dashboardurl if x.oiltasks then for y,z in pairs(x.oiltasks
)do if z~=true or not table.find(n.OilTasks,y)then x.oiltasks[y]=nil end end end
if x.walkdynamic==true then x.walkspeedon=false end if x.main==true then x.
donthop=true end if type(x.pl)=='table'then for y in pairs(x.pl)do if p.pl[y]==
nil then x.pl[y]=nil end end end for y in pairs(x)do if p[y]==nil then x[y]=nil
end end return x end function n.configPatch(x,y)if type(x)~='table'then return
nil,'Config must be a JSON object'end x=table.clone(x)n.migrateConfig(x,x)local 
function apply(z,A,B,C)local D,E=table.clone(B),0 for F,G in pairs(z)do local H=
A[F]if H~=nil then E+=1 local I=C..tostring(F)if type(G)~=type(H)then error(
'Invalid setting: '..I,0)end if type(H)=='table'then if F=='dangermobs'or F==
'raretween'or F=='oiltasks'or next(H)==nil then local J,K={},0 for L,M in pairs(
G)do K+=1 if K>128 then error('Too many selections: '..I,0)end if F==
'dangermobs'then if type(L)~='number'or L%1~=0 or L<1 or L>32 or type(M)~=
'string'or#M>80 then error('Invalid monster list',0)end J[L]=M else if type(L)~=
'string'or#L>80 or type(M)~='boolean'then error('Invalid selections: '..I,0)end
if M then J[L]=true end end end D[F]=J else D[F]=apply(G,H,B[F],I..'.')end
elseif type(H)=='number'then local J=n.number(G,nil)if J==nil then error(
'Invalid number: '..I,0)end D[F]=J elseif type(H)=='string'then if#G>2048 then
error('Setting is too long: '..I,0)end D[F]=G else D[F]=G end end end return D,E
end local z,A,B=pcall(apply,x,p,n.merge(p,y or{}),'')if not z then return nil,
tostring(A)end if B==0 then return nil,'No BubbleHop settings found'end for C,D
in pairs(t)do if not table.find(D,A[C])then return nil,'Invalid setting: '..C
end end if not table.find(u.preset,A.pl.preset)then return nil,
'Invalid planter preset'end for C,D in pairs(s)do A[C]=math.clamp(A[C],D[1],D[2]
)end if x.mode~=nil then n.migrateModes(A,x)end A.alt,A.altquick,A.followmain=
nil,nil,nil if x.walkspeedon==true and x.walkdynamic~=true then A.walkdynamic=
false end return n.cleanConfig(A)end local x={Version='2.19.6',Marker=l,Job=game
.JobId,Alive=true,Running=false,Generation=0,Moving=false,Hopping=false,
Connections={},Collision={},PerformanceChanges={},Logs={},SeenTokens={},
Completed={},WindyRetry={},Status='Ready',Folder='BubbleHop',Prefix=
'BubbleHop/readable_'..e.UserId,SourceFile='BubbleHop/source_readable.lua',
LastSave=os.clock(),Logic=n,PerformanceOptions=r,Defaults=p,Ranges=s,Choices=t,
Room=n.newRoom(),Dashboard={events={},nextPoll=0,failures=0,commands={}},
BossDone={},Workers={}}x.ReleaseURL=
[[https://raw.githubusercontent.com/BubbleHop/BubbleHop/refs/heads/main/BubbleHop.lua]]
local y=
[[47 30 479 1 7 8 2744
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 2737 2760
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 2730 2753
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 2740 2741 2746
0 0 13 1 8 2740
0 0 13 1 7 8
0 0 13 1 6 7 8
*2
0 0 13 6 7
+3 13 0 -52 1 7 8 2732
0 0 13 1 6 7 8
*2
0 0 13 6 7
+3 13 0 -52 1 2725 2726 2727 2752 2753
0 0 13 1 2726 2751 2752
0 0 13 1 2725 2748 2750
0 0 13 1 2746 2747 2749
0 0 13 2745 2746
-23 -12 -618 1 6 7
0 0 13 1 6 7 86 95 96
0 0 13 1 5 6 7 85 94 95 96
0 0 13 1 5 6 7 94 95 96
*1
0 0 13 5 6 94 95 96
13 0 -65 1 7 2933
0 0 13 1 6 7
0 0 13 1 5 6 7
*2
0 0 13 5 6 88 89 90
13 0 -65 1 6 7
0 0 13 1 5 6 7
*3
0 0 13 5 6
13 0 -65 1 6 7
0 0 13 1 5 6 7
*3
0 0 13 5 6
13 0 -65 1 6 7
0 0 13 1 5 6 7
*3
0 0 13 5 6
13 0 -65 1 6 7
0 0 13 1 5 6 7
*3
0 0 13 5 6 85
13 0 -65 1 6 7
0 0 13 1 5 6 7
*3
0 0 13 5 6 79 83
13 0 -65 1 6
0 0 13 1 6 7
0 0 13 1 5 6 7
*2
0 0 13 5 6 73 77 81
13 0 -65 1 6
0 0 13 1 6 7
0 0 13 1 5 6 7
*2
0 0 13 5 6 71 75
13 0 -65 1
0 0 13 1
*1
0 0 13 1 2805
0 0 13 1
0 0 13 69
-177 0 -52 1 9 10 2357 2358 2359
0 0 13 1 8 9 10 2357 2358 2359
*5
0 0 13 8 9 2357 2358 2879
+2 13 0 -91 1 9 10
0 0 13 1 8 9 10
*5
0 0 13 8 9
+2 13 0 -91 1 9 10
0 0 13 1 8 9 10
*5
0 0 13 8 9
+2 13 0 -91 1 9 10
0 0 13 1 8 9 10
*3
0 0 13 1 8 9
0 0 13 1 8
0 0 13
+2 13 0 -91 1
0 0 13 1
*3
0 0 13
+2 0 0 26 1 2837 2841
0 0 13 143O 148O 153O 2836 2840
-213 0 -52 1 5 6 2403 2404 2405 2832
0 0 13 4 5 2403 2404 2405 2819
+2 0 0 26 1 5 6 2395 2404
0 0 13 4 5 1061O 1072O 2394 2403 3145
13 0 -52 1 5 6 2240 2398 2399 2400 2827
0 0 13 1 4 5 6 2814
0 0 13 1 4 5 6 2813
0 0 13 1 4 5 6
0 0 13 4 5 1067O 1078O 1089O 2398
13 0 -52 1 2234 2235 2236 2822
0 0 13 1 2234 2235 2236
*1
0 0 13 1 2234 2235 2244 2742
0 0 13 1073O 1084O 1095O 2234 2741
275 0 -36 1 4 5
0 0 13 1 3 4 5
0 0 13 1 3 4 2739
0 0 13 3 163O 164O 168O 169O 173O 174O 179O 2738
13 0 -39 1 4 5
0 0 13 1 3 4 5
0 0 13 3 4 5 2735
+2 13 0 -26 1
0 0 13 1
*1
0 0 13 161O 165O 166O 170O 171O 175O 176O
+2 -103 16 -23 -41O -30O 1 4 5
0 0 13 -40O -31O -30O 1 3 4 5 113O
0 0 13 -31O 3 4 117O 122O 127O 132O
13 0 -39 -131O -125O 1 4 5
0 0 13 1 3 4 5
*1
0 0 13 3 4 123O 128O 133O
13 0 -39 -129O -123O -117O 1 5
0 0 13 1 4 5
0 0 13 1 3 4 5
0 0 13 3 4 124O 129O 134O
+2 13 0 -26 1 4 5
0 0 13 1 3 4 5
0 0 13 3 4 125O 130O 135O
+2 13 0 -26 1 4 5
0 0 13 1 3 4 5
0 0 13 3 4 126O 131O 136O
13 0 -39 -123O -117O -105O -32O -31O -30O -28O -27O 1
0 0 13 -106O -33O -32O -31O -29O -28O -27O 1
0 0 13 -33O -32O -31O -29O 1 2707
0 0 13 -33O -32O -29O 127O 132O 137O
-36 -32 87 1 8 9 2529
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9 2521
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9 2472
0 0 13 1 7 8 9 2471
0 0 13 1 7 8 9
*4
0 0 13 7 8
13 0 -91 1 8 9 2464
0 0 13 1 7 8 9 2463
0 0 13 1 7 8 9
*4
0 0 13 7 8
13 0 -91 1
0 0 13 1
*5
0 0 13
-209 0 -172 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5 2078 2080
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5 2073 2075 2566
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5 2070 2561
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5 2556
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 -168K 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 -170K 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5 2369B
13 0 -52 1
0 0 13 1 2520
0 0 13 1 2518 2519
0 0 13 1 2517 2518
0 0 13 2516
35 0 -38 1 4 5 2517
0 0 13 1 3 4 5 2516 2517
0 0 13 1 3 4 5 2515 2516
0 0 13 3 4 2516
13 0 -39 1 4 5
0 0 13 1 3 4 5
*1
0 0 13 3 4 2512 2513
13 0 -39 1 4 5
0 0 13 1 3 4 5 2512
0 0 13 1 3 4 5
0 0 13 3 4 2509 2510
13 0 -39 1 4 5
0 0 13 1 3 4 5
*1
0 0 13 3 4 2506
13 0 -39 1 4 5 2507
0 0 13 1 3 4 5
0 0 13 1 3 4
0 0 13
13 0 -39 1 2502 2503
0 0 13 1
*1
0 0 13
-50 54 -58 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3 2502 2504 2505K 2506
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3 2502K
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3 2499K
13 0 -26 1
0 0 13 1
0 0 13
-698 10 -303 1 12 13 1084 1085 1088
0 0 13 1 11 12 13 1084
0 0 13 1 11 12 13
*4
0 0 13 1 11 12 13 1180
0 0 13 1 11 12 13 1179 1180
0 0 13 1 11 12 13 1178 1179 1180
0 0 13 1 11 12 13 1146 1176 1178 1179
0 0 13 11 12 1145 1146 1178 2784
13 0 -143 1 12 13 1073 1076 1079
0 0 13 1 11 12 13
*9
0 0 13 11 12 1133 2772 2773 2779
13 0 -143 1 12 13 1064 1067 1070
0 0 13 1 11 12 13
*9
0 0 13 11 12 2767
13 0 -143 1 12 13 1055 1058 1061
0 0 13 1 11 12 13
*9
0 0 13 11 12 2754
13 0 -143 1 12 13 1046 1049 1052
0 0 13 1 11 12 13
*9
0 0 13 11 12 2742 2744
13 0 -143 1 12 13 1037 1040 1043
0 0 13 1 11 12 13
*9
0 0 13 11 12 2671 2732
13 0 -143 1 12 13 1028 1031 1034
0 0 13 1 11 12 13
*9
0 0 13 11 12 2659
13 0 -143 1 12 13 1019 1022 1025
0 0 13 1 11 12 13
*9
0 0 13 11 12 2647
13 0 -143 1 13 1010 1013 1016
0 0 13 1 12 13
0 0 13 1 11 12 13
*1
0 0 13 1 11 12
0 0 13 1 11 13
0 0 13 1 12 13
0 0 13 1 11 12 13
0 0 13 1 12 13
0 0 13 1 11 12 13
*1
0 0 13 11 12
+2 13 0 -130 1 11 12 13
0 0 13 1 11 12 13
*1
0 0 13 11 12
+2 0 0 26 1 11 12 13
0 0 13 11 12
0 0 13 1 11 12 13
*2
0 0 13 11 12 2756
13 0 -143 1 12 13 992 994 995
0 0 13 1 11 12 13
*9
0 0 13 11 12 2744 2768
13 0 -143 1 12 13 983
0 0 13 1 11 12 13
*9
0 0 13 11 12 2732 2756
13 0 -143 1 12 13
0 0 13 1 11 12 13
*8
0 0 13 1 11 12
0 0 13 11
13 0 -143 1 12 13
0 0 13 1 11 12 13
*8
0 0 13 11 12 13
+2 13 0 -130 1 12 13
0 0 13 1 11 12 13
*9
0 0 13 11 12
13 0 -143 1 12 13
0 0 13 1 11 12 13
*9
0 0 13 11 12
13 0 -143 1 12 13
0 0 13 1 11 12 13
*9
0 0 13 11 12 1919O 1928O 1937O 1938O 1948O
13 0 -143 1 12 13
0 0 13 1 11 12 13
*9
0 0 13 11 12 1916O 1925O 1934O
13 0 -143 1 12 13
0 0 13 1 11 12 13
*5
0 0 13 1 11 12
0 0 13 1 11 13
0 0 13 1 12 13
0 0 13 1 11 12
0 0 13 11 1904O 1913O 1921O 1922O
13 0 -143 1
0 0 13 1
*5
0 0 13
+2 0 0 26 1
0 0 13
+2 233 -35 221 -332O -327O -322O 1 10 11
0 0 13 1 9 10 11
0 0 13 1 9 10 11 1739O 2219O
0 0 13 1 9 10 11 1738O 1739O 2217
0 0 13 1 9 10 11 1738O 1739O 2216
0 0 13 1 9 10 11 1738O 1739O
*2
0 0 13 1 9 10 11 1738O
0 0 13 9 10
13 0 -117 -337O -332O -327O 1 10 11
0 0 13 1 9 10 11
*1
0 0 13 1 9 10 11 2207
0 0 13 1 9 10 11 2206
0 0 13 1 9 10 11
*3
0 0 13 9 10
13 0 -117 -342O -337O -332O 1 10 11
0 0 13 1 9 10 11
*7
0 0 13 9 10
13 0 -117 -347O -342O -337O 1 10 11
0 0 13 1 9 10 11
*7
0 0 13 9 10
13 0 -117 -352O -347O -342O 1 10 11
0 0 13 1 9 10 11
*7
0 0 13 9 10
13 0 -117 -357O -352O -347O 1 10 11
0 0 13 1 9 10 11
*7
0 0 13 9 10
13 0 -117 -362O -357O -352O 1 10 11
0 0 13 1 9 10 11
*7
0 0 13 9 10
13 0 -117 1 10 11
0 0 13 1 9 10 11
*7
0 0 13 9 10
13 0 -117 1 10 11
0 0 13 1 9 10 11
*6
0 0 13 1 9 10
0 0 13 9
13 0 -117 1 10 11 2149O
0 0 13 1 9 10 11
*6
0 0 13 9 10
+2 13 0 -104 -388O -383O -377O 1 10 11 2139O
0 0 13 1 9 10
0 0 13 1 10 11
0 0 13 1 9 10 11
*4
0 0 13 9 10
+2 13 0 -104 -387O 1 2129O
0 0 13 1 9 2111
0 0 13 1 8 9 2110
0 0 13 1 8 2110
0 0 13 1 2109
0 0 13 1
*2
0 0 13
+2 21 0 -82 1 2 3 2102
0 0 13 1 2 2101 2102 2103
13 0 -13 1 2 3
0 0 13 1 2 2101
13 0 -13 1 2 3
0 0 13 1 2
13 0 -13 1 2 3
0 0 13 1 2
13 0 -13 1 2 3
0 0 13 1 2
13 0 -13 1 2 3
0 0 13 1 2
13 0 -13 1 2 3
0 0 13 1 2
13 0 -13 1
0 0 13
-72 18 13 -15O -13O -11O 1 2 3 2087O
0 0 13 1 2 2086O 2097 2101
13 0 -13 -13O -11O 1 2 3
0 0 13 1 2 2099
13 0 -13 -13O -11O 1 2 3
0 0 13 1 2
13 0 -13 -13O -11O 1
0 0 13
+3 -30 10 11 -9O -7O -5O 1 2 3
0 0 13 1 2
13 0 -13 -9O -7O -5O 1 2 3
0 0 13 1 2
13 0 -13 -9O -7O 1 2 3
0 0 13 1 2
13 0 -13 -9O 1
0 0 13
-31 12 6 -8O -7O -6O -5O -3O 1 3 4
0 0 13 -8O -6O 1 2 3 4
0 0 13 2 3
13 0 -26 -10O -9O -8O -7O -6O -4O 1 3
0 0 13 1 2 4
0 0 13 3
13 0 -26 -11O -10O -9O -8O -7O 3 4
+2 0 0 26 3
13 0 -26 -12O -11O -10O 1
0 0 13 -11O 1
0 0 13
-657 -2 176 1 7 8 1370K 2814J 2815J
0 0 13 1 6 7 8 1369K 1370K
*1
0 0 13 1 6 7 8 1369K
0 0 13 1 6 7 8
*1
0 0 13 6 7
13 0 -78 1 7 8 2807J 2808J
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 2801J
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 2013O 2016O
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 2006O 2009O
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 1999O 2002O 2778O
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 1992O 1995O 2771O
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 2764O
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 2757O
0 0 13 1
*1
0 0 13 1 2736
0 0 13 1 2735 2736
0 0 13 1 2734 2735
0 0 13 2733 2734
88 -67 -294 1 4 5 365 376 387 1942
0 0 13 1 3 4 5 1940 1941
0 0 13 1 3 4 5 1939 1940
0 0 13 3 4 1366 1373 1380 1937 1938
13 0 -39 1 4 5 372 383 394
0 0 13 1 3 4 5
*1
0 0 13 3 4 1369 1376
13 0 -39 1 4 5 379 390 401
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 386 397 408
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 393 404 415
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 400 411 422
0 0 13 1 3 4 5
*1
0 0 13 3 4 1381 1388 1395
13 0 -39 1 4 5 407 418 429
0 0 13 1 3 4 5
*1
0 0 13 3 4 1384 1391 1398
13 0 -39 1 4 5 414 425 1285
0 0 13 1 3 4 5
*1
0 0 13 3 4 1387 1394
13 0 -39 1 4 5 421 1281 1285
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 1277 1281 1285
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 1277 1281 1285
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 1277 1281 1285
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 1277 1281 1285
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 1277 1281 1938
0 0 13 1 1937
0 0 13 1
0 0 13
-31 172 -494 11 12 2492J 2532 2533
+4 0 0 52 1 10 11 12 2467 2469
0 0 13 1 10 11 12 2466
0 0 13 1 10 11 12
*3
0 0 13 10 11 2460O
13 0 -130 1 11 12 2521 2522
0 0 13 1 10 11 12
0 0 13 1 10 11 12 2480J
0 0 13 1 10 11 12 2479J
0 0 13 1 10 11 12
*5
0 0 13 10 11
13 0 -130 1 11 12 2483 2510 2511
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11 2188 2189
13 0 -130 1 12
0 0 13 1 11 12
0 0 13 1 10 11 12
*7
0 0 13 10 11 2177 2178
+2 13 0 -117 1 12
0 0 13 1 11 12
0 0 13 1 10 11 12
*6
0 0 13 10 11 2166 2167
+3 13 0 -104 1 2404J
0 0 13 1 2408O
0 0 13 1 2406O 2407O
0 0 13 1 2404O 2406O
0 0 13 1 2410O
0 0 13 1 2406O 2409O
0 0 13 1
*1
0 0 13
+4 -168 0 -18 1 5 6 7
0 0 13 1 5 6 7
0 0 13 5 6
13 0 -65 1 6 7
0 0 13 1 5 6 7
*3
0 0 13 5 6
13 0 -65 1 2360
0 0 13 1
*3
0 0 13
+7 -32 56 -488 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1
0 0 13 1
*4
0 0 13 1 12
0 0 13 1 11 12
0 0 13 1 10 11 12
*1
0 0 13 10 11 2331
+8 13 0 -39 1 11 12 2354J
0 0 13 1 10 11 12
*1
0 0 13 10 11 2318 2320
+8 13 0 -39 1 11 12 2343J
0 0 13 1 10 11 12
*1
0 0 13 10 11 2307 2309
+8 13 0 -39 1 11 12 2332J
0 0 13 1 10 11 12
*1
0 0 13 10 11 2296 2298
+8 13 0 -39 1 10 11 12 2321J
0 0 13 1 10 11 12
*1
0 0 13 10 11 2285
13 0 -130 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11 2274
13 0 -130 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1
0 0 13 1
*8
0 0 13 2234O
-276 -229 532 1 11 12
0 0 13 1 10 11 12
*4
0 0 13 1 10 11 12 1508 1509
0 0 13 1 10 11 12 1507 1508 1509
0 0 13 1 10 11 12 1507 1508
0 0 13 10 11 12
+2 13 0 -117 -1061K 1 11 12
0 0 13 1 10 11 12
*2
0 0 13 1 10 11
0 0 13 1 10
0 0 13 1 12
0 0 13 1 11 12
0 0 13 1 10 11 12
*1
0 0 13 10 11
13 0 -130 -1072K -1067K 1 11 12
0 0 13 1 10 11 12
*2
0 0 13 10 11 12
+3 0 0 39 1 10 11 12
0 0 13 1 10 11 12
*1
0 0 13 10 11
13 0 -130 -1083K -1078K -1073K 1 11 12
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 -1089K -1084K 1 11 12 1657K
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 -1095K 1 11 12 1645K 1646K
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12 1634K 1635K
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12 1623K
0 0 13 1 10 11 12
0 0 13 1 10 11
0 0 13 1 12
0 0 13 1 11 12
0 0 13 1 10 11 12
*4
0 0 13 10 11
13 0 -130 1 11 12 1124K 1133K 1142K
0 0 13 1 10 11 12
0 0 13 10 11 12
+2 0 0 26 1 10 11 12
0 0 13 1 10 11 12
*4
0 0 13 10 11
13 0 -130 1 11 12 1122K 1131K 1140K
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1
0 0 13 1
*5
0 0 13 1 860 861 1501
0 0 13 1 859 860 861
*1
0 0 13 859 860
-508 120 269 1 11 12 2284 2285 2286
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12 2274 2275 2276 2277
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12 97K 2265 2266 2267
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12 94K 2255 2256 2257 2258
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12 83K 91K 2245 2246 2247 2248
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12 80K 88K 2236 2237 2238 2239
0 0 13 1 10 11 12
*8
0 0 13 10 11
13 0 -130 1 11 12 77K 85K 2226 2227 2228 2229
0 0 13 1 10 11 12 2161O
0 0 13 1 10 11 12 2159O 2160O
0 0 13 1 10 11 12 2157O 2158O 2159O
0 0 13 1 10 11 12 2154O 2155O 2156O 2157O 2158O
0 0 13 1 10 11 12 2152O 2153O 2154O 2155O
0 0 13 1 10 11 12 2150O 2151O 2152O 2153O
0 0 13 1 10 11 12 2148O 2149O 2150O 2151O
0 0 13 1 10 11 12 2145O 2146O 2147O
0 0 13 1 10 11 12 2143O 2144O
0 0 13 10 11
13 0 -130 1 752O 753O 758O 2133O 2134O 2135O 2217 2218
0 0 13 1 751O 752O 2132O 2133O 2134O 2135O
0 0 13 1 751O 2129O 2134O 2135O 2161O
0 0 13 1 2121O 2158O 2159O 2160O
0 0 13 1 2156O 2157O 2158O
0 0 13 1 2154O 2155O 2156O
0 0 13 1 2152O 2153O 2154O
0 0 13 1 2151O 2152O
0 0 13 1 2148O 2150O
0 0 13 1 2148O 2157O
0 0 13 2144O 2145O 2155O
-100 15 -231 1 8 9
0 0 13 1 7 8 9
*5
0 0 13 -95O 7 8
13 0 -91 1 8 9
0 0 13 1 7 8 9
*5
0 0 13 -103O -92O 7 8
13 0 -91 1 8
0 0 13 1 7 9
0 0 13 1 8 9
0 0 13 1 7 8 9
0 0 13 1 7 8
0 0 13 1 7
0 0 13 1 9
0 0 13 -111O -100O -89O 8
13 0 -91 8 9
+2 0 0 26 1 7 8 2169
0 0 13 1 7 2168
0 0 13 9 2167
+3 0 0 39 -108O -97O -86O 7 8
13 0 -91 1 8 9
0 0 13 1 7 8 9
0 0 13 7 8 2161
+3 0 0 39 1 8 9 2158
0 0 13 1 7 8 9
0 0 13 -105O -94O -83O 7 8
13 0 -91 1 8 9
0 0 13 1 7 8 9
0 0 13 7 8 9 2153
+3 0 0 39 1 7 8 9 2150
0 0 13 1 7 8 9
0 0 13 -102O -91O -80O 7 8
13 0 -91 1 8 9
0 0 13 1 7 8 9
0 0 13 1 7 8 9 2145
0 0 13 1 7 8 9 2144
0 0 13 1 7 8 9 2143
0 0 13 1 7 8 9 2142
0 0 13 1 7 8 9
0 0 13 -99O -88O -77O 7 8
13 0 -91 1 8 9
0 0 13 1 7 8 9
*5
0 0 13 -96O -85O -74O 7 8
13 0 -91 1 1997O 2156O 2157O
0 0 13 1 627O 1996O
0 0 13 1 626O 628O 629O 1991O 1995O
0 0 13 1 625O 627O 628O 629O 1990O 1994O
0 0 13 1 624O 626O 627O 628O 669O 670O 1989O 1993O
0 0 13 1 626O 668O 669O 673O 678O 1988O
0 0 13 1 626O 671O 672O 673O 675O 677O
0 0 13 -93O -82O 625O 671O 672O 673O 674O 676O 677O
68 -70 -712 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1
0 0 13 1 1653
0 0 13 1652
+2 -193 0 178 1 9 10 11
0 0 13 1 9 10 11
*1
0 0 13 1 9 10 11 1673 1674
0 0 13 1 9 10 11 1672 1673
0 0 13 1 9 10 11
0 0 13 9 10 11
+3 13 0 -91 1 10 11
0 0 13 1 9 10 11
*6
0 0 13 9 10 11
+2 13 0 -104 1 10 11
0 0 13 1 9 10 11
*7
0 0 13 9 10
13 0 -117 1 10 11
0 0 13 1 9 10 11
*7
0 0 13 9 10
13 0 -117 1 1639
0 0 13 1 1638
0 0 13 1
*6
0 0 13
-91 0 -166 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 4 1576
0 0 13 1 3 4
0 0 13 2 3
+2 13 0 -13 1 3 4 1572
0 0 13 2 3
+2 13 0 -13 1 4 1569 1570 1573J
0 0 13 3
+3 13 0 0 3 1566
+3 13 0 0 2 3 1561 1563 1568J
+2 13 0 -13 1 2 3 4 1558 1559
0 0 13 2 3
13 0 -26 1 1556
0 0 13 1
0 0 13
-91 22 -45 1 2 3
0 0 13 -25O 1 2
13 0 -13 1 2 3
0 0 13 -24O 1 2
13 0 -13 1 2 3
0 0 13 1 2
13 0 -13 1 2 3
0 0 13 1 2 1553O
13 0 -13 1 2 3
0 0 13 1 2 1550O
13 0 -13 1 2 3 14
0 0 13 1 2 1547O
13 0 -13 1 2 3 11 12 21 1545O
0 0 13 1 2 11
13 0 -13 -1198O -1197O 1 10 18 19
0 0 13 -1198O -1197O -18O 18
-13 0 -129 1 9 10 1551 1552
0 0 13 1 8 9 10 1550 1551
0 0 13 1 8 9 10 1544 1546 1549 1550
0 0 13 1 8 9 10 1543 1545 1546 1549
0 0 13 1 8 9 10
*3
0 0 13 8 9
13 0 -104 -132O -131O 1
0 0 13 -132O -131O 1
0 0 13 -1217O -132O 1
0 0 13 -1218O -1217O 1
*4
0 0 13 -1218O -1217O
-89 14 -106 1 4 5
0 0 13 1 3 4 5
*1
0 0 13 3 4 9J 14
13 0 -39 1 4 5
0 0 13 1 3 4 5
*1
0 0 13 3 4 5 10J 15
13 0 -39 1 1527O 1528O 1531
0 0 13 1 1530
0 0 13 1 1521O 1529 1530
0 0 13 6 11J 16 1529
-24 7 20 -9O 1 5
0 0 13 1 4
0 0 13 1 6
0 0 13 1 5 6
0 0 13 -50O -48O 4 5
13 0 -52 -10O 5
+3 0 0 39 1 5 6
0 0 13 -53O -51O 4 5
13 0 -52 -11O 5 6 1519
+3 0 0 39 1 6
0 0 13 -56O -54O 5
13 0 -52 1 5 6 1514 1515
0 0 13 4 5 6
+3 0 0 39 -59O -57O 4 5
13 0 -52 1 5 6 1509 1510
0 0 13 1 4 5 6
*2
0 0 13 -62O -60O 4 5
13 0 -52 -51O -50O 1 1505
0 0 13 -51O -50O 1
*2
0 0 13 -65O -63O -51O
+2 -126 -43 126 1 4
0 0 13 1
0 0 13 6
+2 13 0 -39 5
+4 0 0 52 5
13 0 -52 5 6
+4 0 0 52 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 1502
0 0 13 1 1501 1502
0 0 13 1 1500 1501
0 0 13 1 1500
0 0 13 1499
663 0 -276 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7 1289
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7 1282 1283
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7 1275 1276 1277
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7 1269 1270 1271
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7 1263 1264 1265
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7 1257 1258 1259
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7 1251 1252 1253
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7 1245 1246 1247
13 0 -78 1
0 0 13 1
*1
0 0 13 1 1319
0 0 13 1 1317 1318
0 0 13 1 1316
0 0 13 1239 1240
-184 0 30 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5 1227
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5 1221 1222
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5 1216 1217
13 0 -52 1 5 6 1214
0 0 13 1 4 5 6
*2
0 0 13 4 5 1211 1212
13 0 -52 1
0 0 13 1 5 6
0 0 13 1 4 5 6
*1
0 0 13 4 5 1206 1207
+2 13 0 -39 1 5 6
0 0 13 1 4 5 6
*1
0 0 13 4 5 1201
+2 13 0 -39 1 4 5 6
0 0 13 1 4 5 6
*1
0 0 13 4 5 1121
13 0 -52 1 5 6 1197 1198
0 0 13 1 4 5 6
*2
0 0 13 4 5 1115 1116
13 0 -52 1 5 6 1192 1193 1194
0 0 13 1 4 5 6
*2
0 0 13 4 5 1105 1110 1111
13 0 -52 1 5 6 1188 1189 1190
0 0 13 1 4 5 6
*2
0 0 13 4 5 1100 1105
13 0 -52 1 5 6 1184 1185 1186
0 0 13 1 4 5 6
*2
0 0 13 4 5 1197 1203
13 0 -52 1 5 6 1180 1181 1182
0 0 13 1 4 5 6
*2
0 0 13 4 5 1192 1198
13 0 -52 1 1176 1177 1178 1182 1185
0 0 13 1 1184 1185
*2
0 0 13 1160 1184 1185 1187
-675 -48 177 1 7 8 1381
0 0 13 1 6 7 8 1379 1380
0 0 13 6 7 8 1378 1404K 1460J
+5 13 0 -26 1 7 8 1374
0 0 13 1 6 7 8 1372 1373
0 0 13 1 6 7 8 1371
0 0 13 1 6 7 8
*2
0 0 13 6 7
13 0 -78 1 7 8 1364
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 1354 1357
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 1347 1350
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8 1340
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7
13 0 -78 1 7 8
0 0 13 1 6 7 8
*4
0 0 13 6 7 1350 1359
13 0 -78 1
0 0 13 1
*3
0 0 13 1 1342
0 0 13 1341 1342 1343
+6 -107 0 20 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5 37
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1 5 6
0 0 13 1 4 5 6
*2
0 0 13 4 5
13 0 -52 1
0 0 13 1 1321 1322
0 0 13 1 1320 1321
0 0 13 1 1319 1320
0 0 13
-109 26 24 1 4
0 0 13 1
0 0 13 1 5
0 0 13 4
13 0 -39 4 5
+3 0 0 39 3 4
13 0 -39 1 4 5
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5
0 0 13 1 3 4 5
*1
0 0 13 3 4 27O 29O
13 0 -39 1 5 1334 1349
0 0 13 1 4 5
0 0 13 1 3 4 5
0 0 13 3 4 23O 25O 27O
+2 13 0 -26 1 4 5 1329 1344
0 0 13 1 3 4 5
0 0 13 3 4 21O 23O 25O
+2 13 0 -26 1 4 5 1325 1326 1339
0 0 13 1 3 4 5
0 0 13 3 4 19O 21O 23O
+2 13 0 -26 1 4 5 1322
0 0 13 1 3 4 5
0 0 13 3 4 17O 19O 21O
+2 13 0 -26 1 4 5 1318
0 0 13 1 3 4 5
0 0 13 3 4 15O 17O 19O
+2 13 0 -26 1 1280O 1283O
0 0 13 1 365O 366O
0 0 13 15O 17O 364O 365O
-92 -26 14 1 2
0 0 13 1
13 0 -13 2 3
+2 13 0 0 1 2 3
0 0 13 1 2
13 0 -13 1 2 3
0 0 13 1 2
13 0 -13 1 2 3
0 0 13 1 2
13 0 -13 1 2 3
0 0 13 1 2
13 0 -13 1 2 3
0 0 13 1 2 1473
13 0 -13 1 2 3
0 0 13 1 2 847 1471
13 0 -13 1 351O 352O 808
0 0 13 807 845
-101 48 -155 -155O -148O 1 7 8
0 0 13 6 7
+6 13 0 -13 -162O -155O -148O 1 7 8
0 0 13 6 7
+4 0 0 52 1 7 8
0 0 13 -59O -55O 6 7
13 0 -78 -162O -155O -148O 1 7 8
0 0 13 6 7
+4 0 0 52 1 6 7 1275
0 0 13 -62O -57O 6 1274
13 0 -78 -162O -155O -148O 1 7 8
0 0 13 1 6 7 8
0 0 13 1 6 7 8 1275K
0 0 13 1 6 7 8 1273K
0 0 13 1 6 7 8 1271K
0 0 13 6 7 1268
+2 13 0 -65 -162O -155O -148O 1 7 8
0 0 13 1 6 7 8
*3
0 0 13 6 7 8 1261
+2 13 0 -65 -162O -155O -148O 1 7 8
0 0 13 1 6 7 8
*3
0 0 13 1 6 7 8 1254
0 0 13 -70O -66O 6 7 1253
13 0 -78 -162O -155O 1
0 0 13 1
*4
0 0 13 -73O -69O
-75 -18 106 1 4 5
0 0 13 1 3 4 5 57G
0 0 13 1G 3 4 5 56G 57G
0 0 13 -1O 3O 4O 55 56 57
13 0 -39 1 4 5
0 0 13 1 3 4 5 1583O
0 0 13 -3G 1 3 4
0 0 13 -4G 3
13 0 -39 1 4 5
0 0 13 1 3 4 5
0 0 13 3 4 5
+2 13 0 -26 1 4 5 1408O 1409G
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 1399O
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 771O
0 0 13 1
*1
0 0 13
-222 0 -14 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4
0 0 13 1 2 3 1386
0 0 13 2 40 1385
13 0 -26 1 3 4
0 0 13 2 3 1383
+2 13 0 -13 1 3 4
0 0 13 2 3 1380
+2 13 0 -13 1 3 4
0 0 13 2 3 1377
+2 13 0 -13 1 3 4
0 0 13 2 3
+2 13 0 -13 1 3 4
0 0 13 2 3 1375
+2 13 0 -13 1 3 4
0 0 13 2 3 1372
+2 13 0 -13 1 4 1373
0 0 13 3 1368 1369 1372
+3 13 0 0 2 3 4 1365 1369
+2 13 0 -13 -57O -56O 1 1367
0 0 13 -57O 1 1362 1366
0 0 13 1361
+13 -103 0 17 1 1345
0 0 13 1
*9
0 0 13
+13 64 22 -144 1 4 5
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 1320O 1321O 1322 1323
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 -45O 1 4 5 1316O
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 -106O -56O 1
0 0 13 1 1313 1314
0 0 13 1 1312 1313
0 0 13 1311 1312
+9 35 10 -16 1 2 3 4 1436 1437 1454K 1455K
0 0 13 2 3 1435 1436
13 0 -26 1 3 4 1453K 1454K
0 0 13 1 2 3 4 1452K
0 0 13 2 3
13 0 -26 1 3 4 1447 1450K 1451K
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 -1370O -1369O 1 1444 1448K
0 0 13 -1370O -1369O 1
0 0 13 -1370O -1369O
305 -78 -300 1 4 5 640 641
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 635 636
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 631 632
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 171 173
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 4 5 167 169 171
0 0 13 1 3 4 5
*1
0 0 13 3 4
13 0 -39 1 165 167
0 0 13 1 167K 168K
*1
0 0 13
-247 0 66 1 7 8 155 605
0 0 13 1 6 7 8 154 155 604
0 0 13 1 6 7 8 150 153 154 155
0 0 13 1 6 7 8 152 153 154
0 0 13 1 6 7 8 150 152 153 648 649
0 0 13 6 7 152 638 648
+2 13 0 -65 1 7 8
0 0 13 1 6 7 8
*3
0 0 13 6 7 631
+2 13 0 -65
0 0 13 1 6 7 8
*3
0 0 13 6 7
+2 13 0 -65 1 7 8 588
0 0 13 1 6 7 8
*3
0 0 13 6 7
+2 13 0 -65 1 7 8 581 583
0 0 13 1 6 7 8
*3
0 0 13 6 7
+2 13 0 -65 1 7 8 571 574
0 0 13 1 6 7 8
*3
0 0 13 6 7
+2 13 0 -65 1 7 8 564
0 0 13 1 6 7 8
*3
0 0 13 6 7
+2 13 0 -65 1 7 8
0 0 13 1 6 7 8
*3
0 0 13 6 7
+2 13 0 -65 1 8
0 0 13 1 7 8
0 0 13 1 6 7 8
*2
0 0 13 6 7
+3 13 0 -52 1 7 8
0 0 13 1 6 7 8
*2
0 0 13 6 7
+2 13 0 -65 1 7 575
0 0 13 1 6 8 574
0 0 13 1 7 8
0 0 13 1 6 7 8
*1
0 0 13 6 7
+2 13 0 -65 7 568 569
+2 0 0 26 1 7 8 565
0 0 13 1 6 7 8
*1
0 0 13 6 7
+2 13 0 -65 7 8 561 562
+2 0 0 26 1 6 7 8 558
0 0 13 1 6 7 8
*1
0 0 13 6 7
+2 13 0 -65 1 8 555
0 0 13 1 7 8 554
0 0 13 1 6 7 8
*2
0 0 13 6 7
+3 13 0 -52 1 7 8
0 0 13 1 6 7 8
*2
0 0 13 6 7
+3 13 0 -52 1 6 7 8
0 0 13 1 6 7 8
*2
0 0 13 6 7 8
+2 13 0 -65 1 7 8
0 0 13 1 6 7 8
*2
0 0 13 1 6 7
0 0 13 1 6
0 0 13 409M 410M
13 0 -78 1 7 8
0 0 13 1 6 7 8
*2
0 0 13 6 7 403J
+3 13 0 -52 1 7 8
0 0 13 1 6 7 8
*2
0 0 13 6 7 396J
+3 13 0 -52 1
0 0 13 1
0 0 13 1 457
0 0 13 1
0 0 13
+3 -324 0 -31 1 3 4
0 0 13 2 3 4
+2 13 0 -13 1 3 4
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4 456
0 0 13 1 2 3 4
0 0 13 2 3
13 0 -26 1 3 4 453
0 0 13 1 2 3 4
0 0 13 2 3 497 504
13 0 -26 1 3 4 450 452 453
0 0 13 1 2 3 4
0 0 13 2 3 494 501
13 0 -26 1 449 450
0 0 13 1
0 0 13 436 490 495 498
233 0 -181 1 2 3
0 0 13 1 2
13 0 -13 1 3 491
0 0 13 2 490
+2 13 0 0 488
16 15 21 -168O -167O 1 7 8 494J
0 0 13 -168O -167O 1 6 7 8
*1
0 0 13 -1449O -168O 1 6 7 8
0 0 13 -1450O -1449O 1 4 6 7 8 11 488
0 0 13 -1450O -1449O 1 6 7 8
0 0 13 -1450O -1449O 6 7
13 0 -78 1 7 8 487J
0 0 13 1 6 7 8
*3
0 0 13 1 6 7
0 0 13 6
13 0 -78 -1739K -1738K 1 480J 494
0 0 13 1 478
0 0 13 -1739K -1738K 1 493
0 0 13 1
*1
0 0 13
+2 -187 1 -293 1 9 10
0 0 13 1 8 9 10
*2
0 0 13 1 8 9 10 588
0 0 13 1 8 9 10 587
0 0 13 1 8 9 10
*1
0 0 13 8 9 506 507
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9 497 498
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9 488
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9 479
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9 470
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9 387 389
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9 377 378 380
13 0 -104 1
0 0 13 1
*6
0 0 13 368 369
+2 54 45 229 -141O -140O -139O 1 5 6 7
0 0 13 -142O -141O -140O -139O 5 6 7
+2 0 0 26 -142O -141O -140O 1 6 7
0 0 13 -142O -141O 5 6 260O
13 0 -65 -1552O -103O -102O -96O 1 6 7
0 0 13 1 5 6 7
*3
0 0 13 5 6 254O 260O
13 0 -65 -109O -108O -102O 1 6 7
0 0 13 1 5 6 7
*2
0 0 13 1 5 6
0 0 13 5 247O 254O
13 0 -65 -1839O -1829O -108O -102O 1 1150 1154
0 0 13 1 1149 1151 1152 1153 1175
0 0 13 1 1148 1150 1151 1152
0 0 13 1 1149
0 0 13 1148
+2 -321 -45 -372 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9 737K 769K
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9 760J
13 0 -104 1 9 10
0 0 13 1 8 9 10
*6
0 0 13 8 9
13 0 -104 1
0 0 13 1
*2
0 0 13 1 426J
0 0 13 1
*2
0 0 13
518 76 -264 1 8 9 526 534O
0 0 13 1 7 8 9 523O 525
0 0 13 1 7 8 9 522O 523O 524
0 0 13 1 7 8 9 448O 521O 522O
0 0 13 1 7 8 9 447O 520O
0 0 13 1 7 8 9 449O
0 0 13 1 7 8 9 448O 467O
0 0 13 7 8 447O 466O
13 0 -91 1 8 9 526O
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9 518O 519O
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9 511O 512O
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9 503O 504O
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9 496O
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 8 9 489O
0 0 13 1 7 8 9
*5
0 0 13 7 8
13 0 -91 1 481O 482O
0 0 13 1
*5
0 0 13
-715 -92 201 1 15 16
0 0 13 1 14 15 16
*6
0 0 13 1 14 15 16 614K
0 0 13 1 14 15 16 615K
0 0 13 1 14 15 16 614K 616K
0 0 13 1 14 15 16 615K 617K
0 0 13 1 14 15 16 616K 618K
0 0 13 14 15 16 610K 617K
+2 13 0 -169 1 15 16
0 0 13 1 14 15 16
*12
0 0 13 14 15 157 158
13 0 -182 1 15 16
0 0 13 1 14 15 16
*12
0 0 13 14 15 142 143 144
13 0 -182 1 15 16
0 0 13 1 14 15 16
*12
0 0 13 14 15 128 129
13 0 -182 1 15 16
0 0 13 1 14 15 16
*12
0 0 13 14 15
13 0 -182 1 15 16
0 0 13 1 14 15 16
*12
0 0 13 14 15
13 0 -182 1
0 0 13 1
*12
0 0 13
-115 15 127 79 115 118
597 117 -360 350 351 352O 353O
-95 -132 130
-96 0 -10 -2410J
-89 4 196 -410O -403O -396O 1J
-3 8 14 -409O -1O 1 4 6 8 9
-13 0 10 -410O 7 8 62O 63O
69 -2 -28 1
-18 0 3 1 2
-10 2 8 -5O 1 5
2 0 14 -6O 1
-11 0 16 1 3
-23 0 24 1 2 55K
-22 0 9 1 6
24 0 -32
53 11 -26 -8O -6O -5O
-8 1 19 -6O -5O -1O 1
-11 -1 17 -7O -6O
-23 8 42 -6O 1 2 3
-37 -1 -8 1 2
49 0 40 -8O 1 23
16 0 -6 21 22
158 13 29 1 5
-20 0 -17 1 3 4
-20 0 -19 2
-34 0 -2 1 4 5
17 0 18 1 2 3 4
21 0 23 1 2
-21 0 19 1 16O 17O
-21 0 -23 1
-17 0 -18 11
9 -13 -57 1 3
11 0 12 1
-22 1 20 1 2 3
-15 0 -11 1 2
-18 -1 14 1 7
11 0 17 1 6
-12 0 11 1 5 6
1 0 20 1 3
25 1 7 1 26 27
16 0 17 18 25 26
-18 10 -44 -2728O -4O -2O
-38 -11 -21 1
-5 0 19
89 0 55 1 14
11 0 24 1 15
-6 0 28 1 14
-4 0 133 1
-59 0 -5 1
-88 0 -9 1
-3 18 -65 1
-2 16 -73 -2772O -2771O -2770O 1
0 0 -19 -2773O -2772O -2771O 1K
0 6 -20 -2776O -2775O -2774O -2773O -1O 1 4
0 1 -31 1 2O 3
-6 -1 -23 -43O -36O 1O 2
-15 -9 -1 -37O -2J
39 9 32 -2774O -2773O -2772O -2771O
114 -40 35 1 6 8
4 0 30 1 5 7
16 0 1 1
-31 0 -1 1 3
-12 0 -1 1
-1 0 -12 1 2
11 0 0 1
-11 1 -14 1
10 -1 0
-99 -10 -116 -49J
-6 -11 -66 -473O -472O -460O -62J
-11 0 5 -473O -63J
59 -6 -60
-288 8 48 1 50O 54 59 60O 823
-9 4 10 1 5 48 53 822
-11 1 -2 1 2 3 46 47 59 821
-4 0 -10 1 2
-10 0 2 1 44
2 0 10 1 42 43 44
12 -1 14 1 41 43 817
0 1 22
-28 -1 -61 -457O -454O -453O -451O -450O 38 40 48 49
29 -13 -48 1 2
-1 0 -13 1
11 0 5 1
13 0 -3
78 1 -13 1 3 4
0 0 -15 1 2 3 7
0 0 -12 2 6
-13 0 26 1 2 3
0 0 -15 1 2
-13 -1 15 1
2 1 -15 1
3 -1 -19 1
11 1 4
152 3 -77 -627O -457O 1 3 4
-12 0 0 1 2 3 4
-13 0 0 -1502O 2 3
25 3 -14 -2538O -459O 1 3 4
-12 0 0 1 2 3 4
-13 0 0 -1518O -1516O 2 3
25 3 -15 -2542O -2541O -462O 1 3 4
-12 0 0 1 2 3 4
-13 0 0 -1521O -1520O 2 3
25 3 -15 -2545O -2544O -466O 1 3 4
-12 0 0 1 2 3 4
-13 0 0 -1525O -1524O 2 3
25 3 -15 -2549O -2547O 1 3 4
-12 0 0 1 2 3 4
-13 0 0 -1529O -1528O 2 3
25 0 -15 -2553O -2552O 1 3 4
-12 0 0 1 2 3 5
-10 0 3 2 3
21 0 -17 1
-12 0 -1 2
-19 0 13 -1536O 1
6 0 -13
-266 -3 305 1 2 3 4
-9 2 -11 1 625
9 0 -8 1 2 3 624
20 -2 21 1 2
2 0 -22 9
21 0 14 774
38 -11 -19 -50J 11J
153 -1 -50 1 2
-5 0 -9 1
10 0 0
-179 9 65 8
-4 -10 -24 7
-31 13 18 1
-9 0 6
320 -15 -215
-261 3 195
4 -2 5 -60J
-19 12 20 -11O
5 -11 -29
272 1 -101
48 29 -38
-26 -11 -31 -494O -487O -480O
178 11 7
3 -1 28 1 6 9 10
23 0 -1 5 8 9
-21 12 69 -2107O 1 5 6
0 0 -12 -2109O -2108O 1 4 5 6
0 0 -13 -2111O -2110O -2109O 1 4 5 6
0 0 -12 -2113O -2112O -2111O 1 4 5
0 -5 -13 -2115O -2114O -2113O 4
17 5 50 1
0 1 -12 1
0 0 -13 1 2K
4 -6 -23 5K
10 8 15 -3O -2O -1O
-190 -29 -46
0 0 13
-42 -15 32
228 43 -16 -5O
-41 -43 -95 1 2
0 0 -13 1
15 0 0 1
0 0 13
17 0 26 1
12 0 0 1
13 0 0
41 0 -56 1 2
-14 0 -11
14 9 35 -2507O -2506O 1
-1 11 30 1
-55 24 1 1
-23 10 -1 1 3
2 0 -13 2 4
51 0 15 -3O
-33 0 -21 -4O 1K 2
18 4 -7 -2505O -2502O -2499O -5O -1O
-31 -4 -20
-17 0 -8 -2542O -2541O -2537O
0 0 14 -2543O -2542O -2541O
0 0 24 -2543O -2542O -2541O
0 0 16 -2538O -2537O -2159O -2150O -2149O
-9 -9 -28 -2546O -2545O -2544O
-323 -29 -47 -1645O -1634O -1623O 1
-19 0 0 -1657O -1646O -1635O
262 0 -5
38 8 -45 -2810O -2809O -2734O 1
1 8 26 -2816O -2737O 1
3 5 19 -2740O -2567O -2562O -2557O -2552O -2547O -3O 1 2
8 0 -2 1 3 8
-1 0 6 -2564O -2559O -2554O -2549O 1
18 0 0 -2560O -2555O -2550O 6
-17 7 -28 1 5 6
0 6 -18 1 5 6
0 7 -23 1 4 5 6
*1
0 0 -23 4 5 6 7
19 -19 87 1
1 5 -19 1
1 8 -24 1 4
1 6 -22 1 3
2 0 -25 1 2
-24 0 -18 1
33 0 45 1
1 0 21 -6O -5O -4O 1
0 0 29 -7O -6O 1J
0 7 10 -17O -15O -14O -13O -8O -7O -1O 1
0 -4 11 -18O -16O -15O -14O 1 2
5 -4 17 1 2
-6 -3 10 -2574O -2568O -18O -12O
12 6 4 1 8 9
13 0 0 1 6 7 8
14 0 0 1 4 5 6
14 0 0 1 2 3 4
14 0 0 1 2
0 14 14 1 7 8
-14 -1 0 1 5 6 7
-14 0 0 1 3 4 5
-14 0 0 1 2 3
-13 0 0 1
13 9 13 1 6 7
14 0 0 1 4 5 6
14 0 0 1 2 3 4
14 0 0 1 2
0 0 23 1 2 7 8
-14 0 0 1 5 6 7
-14 0 0 1 3 4 5
-14 0 0 1 2 3
-13 -9 12 1 2 8
13 0 0 1 6 7
14 0 0 1 3 4 5 6
14 0 0 1 2 3 4
14 0 0 1 2
0 -13 14 1
-14 0 0 1
*1
-14 0 0
-24 -50 -81 -2597O -2596O 1
1 0 -12 1
2 0 -12 1J
4 9 -1 -2O -1O 1 2
8 0 1 1 2 3
0 0 12 1 2
13 0 0 1
0 0 -12
15 8 12 -2O -1O 1 2 3
0 0 -12 -3O -2O 1 2
20 0 12 1
0 0 -12
-438 -17 -17
18 13 -43 -579O -578O -577O 1 6 7
-9 0 0 1 4 5 6 8O 9O
-7 0 0 1 2 3 4 6O 7O
-8 0 0 -423O -422O -421O 1 2 5O
1 0 -11 -424O -423O 1
7 0 0 2
7 0 0 1
9 0 0 -586O -585O
-23 -5 21 -2829O -2824O -426O -425O -6J -5J 1
11 -2 -1 -8J -7J 1 2O
6 -1 1 1O
-1 -5 9 -2J -1J
276 0 54
-56 2 -114
-38 -3 112 4
-7 0 4 1 2
4 0 10 -2690O -2685O 1
-14 0 -6
20 0 5 -2697O -2692O -2687O -2682O
-35 0 -2 1
-6 0 -6
253 47 -125 1 26 27
0 22 21 1W
0 0 5 1D
0 -82 0 1
119 0 9
-237 61 -121
0 -1 90 -2927O -2922O -2921O -2916O -2915O -2910O -2909O -2903O 1
-18 0 0 -2934O -2929O -2928O -2923O -2922O -2917O -2916O -2910O
75 0 -86 1
11 0 0 1
13 0 0 1
*3
13 0 0 1 4
13 0 0 1 3 4
13 0 0 1 2 3 4
13 0 0 -448M -447M 2 3
-28 0 12 1 3 28
16 0 0 1 28
16 0 0 17 19
-46 0 9 1
0 0 13 1
*3
0 0 9 8
-24 0 0 1 6
0 0 10 1 5
7 0 0
23 0 27 1 4
-19 0 0 1
-22 0 -1 1
0 0 -17
41 0 -9
-9 16 17 -1O
-23 0 0 -1206O -8O
72 -16 -81 1 2 3
0 0 14 1 2
17 0 -14 1 2
0 0 14 1
15 0 6 1 2 3 4
0 0 22 1
21 0 13 1
23 0 -3 1
13 4 -7
-121 4 -39 -25O -24O -23O 1 2 3
16 0 0 -30O -27O 1 2
0 5 16 -31O -28O 1 2 3
-16 0 0 -27O -26O -25O 1 2
0 5 14 -27O -26O 1 2 3
16 0 0 1 2 10J
0 5 15 1 2 3 8J
-16 0 0 -29O -28O 1 2
0 5 15 -29O -28O 1 2 3
16 0 0 1 2
0 5 15 1 2 3
-16 0 0 1 2
0 4 17 1 8 9 12 13 14
16 0 0 7 8
10 -12 -48 -8O 1 2
0 0 -14 -10O 1 4
13 1 6 1 2 3
15 -1 8 1
-1 1 -14 -26O -24O 1
-14 -1 -8 -28O -27O -25O
-23 12 80 1 2 3
-16 0 0 1 2 3 4 5
0 0 13 1 3 4
16 0 0
-39 0 -20 1 12K
0 0 11 1 10J 11J
0 0 12 1 3 4 9J
-12 0 2 1 2 3 4 8J 11J
-12 0 0 -147J 2 3 10J
22 0 12 1 3
-10 0 0 1 2 3 4
-12 0 0 -151J -150J 2 3
21 0 14 1
-9 0 0 1
-12 0 0 -160J -154J -153J -143J
12 6 -36 -10O -9O -8O 1 2 3 4
0 1 -20 -46O -12O -11O 1 2 3
-11 0 0 -47O 2
1 -1 19 -11O -10O 1
-1 1 -10
50 23 25 -19O -15O -14O
0 2 27 -146J -145J -144J 2O
-18 -13 -19 -30O -17O -16O -12O -2O 1
0 0 27 -149J -148J -147J
33 -53 -223 -523M -522M -521M -520M 1
0 3 -15 -523M -522M 1O
36 21 -16 -1M 1
5 -8 -25 1J
2 3 -10 -1O 1 6
2 0 -19 1 5
18 0 -2 1 4 5
19 0 -2 1 3 4 5
19 0 -2 1 3 4
17 0 -1 3 4 6M
-53 0 17 -534J -526J -518J -8O -7O 1
19 0 0 -519J -511J -503J 1
23 0 0 -512J -504J -496J 1
42 0 6 -489J -481J 1
9 0 13 -482J
-44 13 -48 -6O 1 4
-22 0 2 -9O -8O 1 3
-21 0 2 -11O -10O 1 2 3
-13 0 1 -13O -12O 1 2
15 0 -19 1
-18 0 -21 3M
20 16 7 -2O 1
-15 -1 -15 1
-5 -1 -9 -3O 1
17 1 -18 1
16 1 -16 1
15 0 -15 1
16 0 -16 1J
7 6 -8 -1O 1J
6 7 5 -1O 1 5 9
1 0 27 4 8 9
-60 0 47 -14O -13O -10O 1 4 5
15 0 -19 -9O -8O -7O 1 4
15 0 -19 -9O -8O -7O 1
15 0 -19 -9O -8O -7O
-30 0 68 -19O -18O -17O 1 2 6 7
6 1 -10 1 5
8 -1 19 -21O -20O 3 4 6 7
54 0 -92
-28 0 50 2
-12 3 53 -29O -28O -24O 3 4 9 11O
-1 -3 -35 1
3 0 6 1J
13 7 12 -7O -1O 1 2 3 6
1 0 7 -8O 1 2 7O
33 1 -32 1 2 4 5
10 0 21 2 3
-8 0 -41 1 2 3
27 0 49 1
31 4 -47
-19 -4 -21
-71 -8 89 -40O -39O -11J -7J 1
11 0 6 -41O -40O 1
39 0 13 1
48 0 -24 1
47 0 -24 1O
4 -7 -8 -1J 1O
-4 -11 -8 -1J 1O
-9 -8 -12 -1J 1
-1 0 -10 1 2
18 0 -10 1
-14 0 -10
-907 -38 317 61 144 147
-92 0 -42 1 4J
-6 0 11 3J 7J
-45 2 -7 5J
25 0 12 5J
17 11 -19 -1545J -4O -3O 1 4
-6 0 0 -1547J 1 3
-13 0 0 -1573O -1550J 1 2
-13 0 0 -1553J -5O 1
21 0 8 -1568O -7O -5O
9 9 -104 1 2 3
-11 0 0 1 2 3
11 0 -13 1 2 3 4
-11 0 0 1 2
-10 1 -6 4J 5J
11 0 -8 1 3J
2 0 -13 1J
-8 7 -1 -1O 1 2 3
-1 0 12 -4O -3O 1 2
-7 0 -1 -5O 1 2J
-2 0 -9 1J
-8 7 12 -2O -1O 1
5 0 27 -11O -9O 1J
4 7 10 -1O 1
26 0 0 -1557O -1556O
212 -23 -28 1
53 23 0 1
25 8 0 1 3
-1 0 38 1 2
0 0 17 1
22 0 3 1
8 0 19 2 12
0 0 52 1 2 11 12K 18
8 0 9 1 2 7 10 17
-24 1 5 6 14 15 16
120 29 -2 1 3 4 5
67 28 2 1 2
15 1 10 -3133O -3127O -3121O -3038O 1
-54 -16 0 -3075O -3066O -3057O -3048O 1
-28 -13 0 1 2
-51 -23 0 -765O -756O -747O -738O 10
51 23 11 1D
0 -60 0
-105 30 -65 2K
-9 9 22 -12O 1 2
0 0 -19 -2O 1
-8 1 8 1
-13 -1 0 -2578O -2577O -2566O -2565O
5 -8 33 -2578J -2577J -2576J -2575J 1 2
0 0 10 -3043J -799J -791J -790J -651J -640J -639J 1
10 0 0 -800J -792J -791J
-351 -53 63 1
0 0 14
89 2 -72 1
5 0 11 1
2 0 110 -1338O -1331O 1 2
0 0 18 -1360O -1359O -1345O -1337O -1332O -1331O 1 2O
-20 0 -3 1O
-36 -5 11 10J
87 5 -151 1 2 3 6
-24 0 1 2 5
34 0 4 83 86
-11 -14 39 1
0 -18 47 1 4
0 -16 56 2 3
-22 34 -103 1
0 -18 47 1
0 -16 56
-95 22 34 3O 6 8 20O 21O 22O 23O 27O
53 -22 0 1 2K 26K
0 0 -14 1K 24K
-27 5 6 -3M -2O -1O 17J 23 24
-1 -2 51 1K 3M
0 2 -14 -1O 1M 22 78
-15 16 -9 -5O -4O -1O 1O 2 5 21O
-1 -4 26 -3O -2O -1K 4K 6
-24 4 -25 1K 3 6O
-12 6 -2 -1O 1 3 91 92
-2 13 -18 -10O -7O -4O 90
25 -19 31 -4O 2O 3O
-28 7 0 -1O 3O 87 88
31 -11 17 -2K 1 3O 6O
-16 0 -2 -6K -3K 1 3O 5O
-21 0 4 -3K 2O 3O
37 -7 10 -3K 1 3
-18 0 -4 -3K 2
-27 0 4 -3K
35 0 -7 -6K -5K
27 0 -70 -20M -17O 1K 5 6O
-10 7 -4 -21K -1O 1 4O 7O
-11 0 -5 -22K 1 6O 7O
-14 0 0 -23K 1 7O
-19 0 -3
57 -7 2 -4K 1O 3
12 -4 5 -1405O -24O -6K -1K 1
7 0 36 -1404O -26O 56
-31 4 -47 -7K -6K
-20 0 2 -7K 1
-10 0 0 -7K
205 -12 78 -613O -600O -599O 1 2O 20
0 0 15 -614O -613O -599O -598O 1 2 3
-15 0 0 1 2 9
15 0 15 -616O -615O -614O -601O -600O -599O 1 2 3
-15 0 0 1 2 7 8
15 0 15 -617O -616O -615O -602O -601O -600O 1 2 3
-15 0 0 1 2 5 6 7
15 0 15 -618O -617O -616O -603O -602O -601O 1 2 3
-15 0 0 1 2 4 5
15 0 15 -618O -617O -603O -602O -601O 1 5 6
-15 0 0 3 4 9
-7 0 -45 1
0 0 15 1
0 0 17
17 0 26 1 2K 5
6 0 -2 1K 3K
-6 9 17 -2O -1O 1 2 3O
19 0 8 -909O -906O -609O -453O -452O 1
-2 0 -17 -611O -610O -453O -3O
-31 -7 -8 -3K
19 10 -111 1
0 20 -46 -1374O -624O 1O 4 19
25 -16 -11 -640O -625O -610O 1 12 17 34 35
32 0 0 -611O -596O -581O 1O 16 34
12 -5 -14 -737O -1J 32
-75 22 7 1 15 16
-6 0 -12 1 15
-18 0 -6 1 15 16 17 34
-19 0 0 1 14 15 16 33
0 18 -16 1 2 18J
-3 -1 -31 -67O -65O -62O 1 15 18
7 0 0 14 15J 16J 17
28 6 -5 1 14 15
12 0 0 1J
17 -19 -1 1 4O 5O 23
23 0 0 -771O -770O -769O -768O 22 23
-32 -10 -51 1
0 0 29 1
0 0 26 -4J 1
1 0 20 -5J
-8 6 58 -18O 1 2 3
-9 0 -7 1 2
-11 0 -1 1
-11 0 7 -1410O -1403O -1396O 1
-13 0 0 -1418O -1411O -1404O
5 17 -93 1J
8 6 17 -15O -1O 1
13 0 18 -18O -16O
-32 -6 -48 -84O -81O
-22 -24 297 1 2
18 0 0 13
-18 22 -18
-58 -38 -125 -1460O
44 45 94 -1271O 1
0 0 -9 -1273O 1
0 0 -9 -1275O
169 -45 -151 -769O -760O 1
-45 7 -3
2 33 -104 -795O
-91 -17 99 1
11 0 -1 1
3 1 8
-36 -6 204 1 2
9 0 3
-19 0 0
-117 1 -134 -88O 5
-4 0 0
-12 0 0 1
0 0 5 1
6 0 3
9 0 1
-3 69 -205 -167O 1 8 9
15 0 0 -1737O -168O -167O 1 7 8 9
15 0 0 -1738O -1731O -169O -168O 1 7 8 9
15 0 0 -1739O -1732O -1730O -1729O -169O 1 7 8 9
15 0 0 -1731O -1730O -172O -170O 1 7 8 9
15 0 0 -2909O -2896O -2895O -2894O -173O 7 8 9
+3 -75 0 15 1 8 9
15 0 0 1 7 8 9
*4
15 0 0 -2917O -2905O -2904O -2903O -2892O 7 8 9
+2 -90 0 15 1 8 9
15 0 0 1 7 8 9
*5
15 0 0 -2913O -2901O -2888O -2876O 7 8
-105 0 15 1 8 9
15 0 0 1 7 8 9
*5
15 0 0 -2908O -2896O -2884O -138O -136O -135O 7 8
-105 0 15 1 8 9
15 0 0 1 7 8 9
*5
15 0 0 -2916O -2904O -2892O -146O -145O -143O 7 8
-105 0 15 1 8 9
15 0 0 1 7 8 9
*5
15 0 0 -2912O -2900O -153O 7 8
-105 0 15 1 8 32
15 0 0 1 7 9 31 32
15 0 0 1 8 9 31
15 0 0 1 7 8 9
*3
15 0 0 -161O 7 8
-105 0 15 8 9 24 25
+2 30 0 0 1 7 8 9 23
15 0 0 1 7 8 9
*3
15 0 0 -1509O -177O -169O 7 8
-105 0 15 1 8 9 16
15 0 0 1 7 8 9 15
15 0 0 1 7 8 9
*3
15 0 0 1 7 8
15 0 0 -1517O -185O -172O 7
-105 0 15 1
15 0 0 1
*2
15 0 0 -1542O -1535O 1
15 0 0 -1543O -1537O -1536O -189O 1
15 0 0 -1537O -1524O -192O -190O
+2 -82 0 -24 2
12 0 -12 1
-6 0 5
473 60 -121 -218D
-33 0 -91 1 2 19
-22 1 -10 18 19
35 -1 0 17
-47 8 -21 -230O -229O -228O -226O 1 4
22 0 0 1 2 3 4 16O
27 0 0 1 2 17O
0 0 -14 -2465O -2464O -2463O 1 2 15O
-32 0 -3 1 2J
23 0 -11 13O
-28 10 -3 -6O -5O -4O -2O 1J
1 12 -9 -1O 1
-92 26 0 1X
-210 -98 0 -2984O -2972O -2960O -2948O -2936O -1905O -1902O 1
0 -2 -15 1E
0 0 -27 -1H 1
0 0 -9 1E
0 0 -37 -1H 1
0 0 -11 1E
0 0 -31 -1F
320 44 192 1
-5 0 -10 -16J
35 3 -34 -2492O -15J 1
0 0 24 -2480O -2479O -17J
132 3 -11 -2404O 1 2O 4O 7O 8O
-17 0 -13 -2417O -2416O
76 -20 33 4 5 6 7 8
-69 8 20 -2404J 1 2
0 0 -8 -2406J
12 -1 5 1O
9 -9 -3 -1J 1 2 3
10 0 31 -1649O -1644O -1639O 1 3
37 0 -8 -1621O -428O 1 2
25 0 -34 -1694O -1692O -1691O -428O 1
-78 0 34
-98 69 -246 1J 2 4 27 28
-5 3 -10 -1O 1O 2
-21 -3 9 1J 25 26
-2 3 -9 -3O -1O
73 -3 -6 1
46 0 -31 -2234J 1N
12 2 5 -1N 1
11 0 6 1N
10 10 15 -1N 1
9 0 7 1N
5 7 24 -1N 1
0 0 11 1N
-1 8 19 -1N 1
-1 0 14 1N
-1 7 14 -1N 1
-5 0 11 1N
-7 10 11 -1N 1
-9 0 9 1N
-9 6 14 -1N 1
-10 0 6 1N
-13 6 12 -1N 1
-12 0 -1 1N
-29 25 -6 -1N 1
-56 -6 -14 1 3O
-52 6 15 1
1 3 13 -2O
51 -9 -55 1O
1 -105 -5 1
-14 -7 30 1K
-10 3 -1 -1O 1
-57 0 -2 1O 2O 3O
-40 -12 -20 1 2
-6 0 27 1
32 0 -9 -3J
93 53 -207 -2367O -2366O -2354O -2343O -2332O -2321O -2312O -2311O
-527 -184 922
194 -35 -67 1K
-24 16 6 -1408K -1O
-89 17 63 -1409O -1320C
-21 0 -5 -1321C
54 22 51 1 134K 135K
-1 0 -12 133K 134K
-25 -22 -59
86 45 84 -2659O -2658O -2657O -2656O -1300O -1297O 1 5 6
0 0 10 -2658O -2657O -2656O 1 4 5 6
0 0 10 -2658O -2657O 1 4 5 6
0 0 10 -2659O -2658O -2657O 1 4 5 6
0 0 10 -2659O -2658O 4 5 6
-8 0 -40 -1307O -1305O -1304O -1302O -1301O 1 6 7
0 0 10 1 5 6 7
*3
0 0 10 5 6 57
-8 0 -50 -1313O -1310O -1307O 1 6 7
0 0 10 1 5 6 7
*3
0 0 10 5 6 51
-8 0 -50 -1322O -1319O -1317O -1316O 1 6 7
0 0 10 1 5 6 7
*3
0 0 10 5 6 45
-8 0 -50 -1325O -1323O 1 6 7 108O
0 0 10 1 5 6 7
*3
0 0 10 5 6 39
-8 0 -50 -1334O -1331O 1 6 7
0 0 10 1 5 6 7
*2
0 0 10 1 5 6
0 0 10 5 10 33 88K
-8 0 -50 -1340O 1 5 6 96O
0 0 10 1 4 5 6
*2
0 0 10 4 5
-8 0 -40 -1356O 1 5 6 91O
0 0 10 1 4 5 6
*1
0 0 10 1 4 5
0 0 10 4 8 12 69K 75K
-8 0 -40 -1360O 1 4 5
0 0 10 1 3 4 5 85O
0 0 10 1 3 4 5
0 0 10 3 4
-8 0 -30 -1368O -1364O 1 4 5
0 0 10 1 3 4 5
*1
0 0 10 3 4
-8 0 -30 -1372O -1368O 1 4 5
0 0 10 1 3 4 5
0 0 10 1 3 4
0 0 10 3 6 43K
-8 0 -30 -1380O -1376O -1372O 1 3 4
0 0 10 1 2 3 4
0 0 10 2 3
-8 0 -20 -1387O -1383O -1379O 1 3 4
0 0 10 1 2 3
0 0 10 2 4 28K
-8 0 -20 -1390O -1386O -1382O 1 2 3
0 0 10 1 2
-8 0 -10 -1392O -1388O 1
0 0 10
88 0 47
-89 14 76 -2143K 1 12 13
0 0 -10 -2145K -2144K 1 11 12 13
0 0 -10 -2146K 1 11 12 13
0 0 -10 -2148K -2147K 1 11 12 13
0 0 -10 -2150K -2149K 1 11 12 13
0 0 -10 -2152K -2151K -2150K 1 11 12 13
0 0 -10 -2154K -2153K -2152K -2151K 1 11 12 13
0 0 -10 -2155K -2154K -2153K 1 11 12 13
0 0 -10 -2157K -2156K -2155K 1 11 12 13
0 0 -10 -2159K -2158K -2157K 1 11 12 13
0 0 -10 -2161K -2160K -2159K -2158K 1 11 12
0 0 -10 -18O -15O -13O 11
10 0 110 1 11
0 0 -10 1 10 11
0 0 -10 1 9 10 11
0 0 -10 1 9 10
0 0 -10 1 9 11
0 0 -10 1 10 11
0 0 -10 1 9 10 11
*2
0 0 -10 1 9 10 38
0 0 -10 -28O 37
10 0 90 1 9
0 0 -10 1 8 9
0 0 -10 7 8
+2 0 0 -20 1 8 9
0 0 -10 1 7 8 9
*2
0 0 -10 -43O 7 8 28
10 0 70 1 8
0 0 -10 7
+2 0 0 -20 1 7 8
0 0 -10 1 6 7 8
*2
0 0 -10 6 7 20
10 0 60 7
+2 0 0 -20 1 5 6 7
0 0 -10 1 5 6 7
*1
0 0 -10 -69O 1 5 6
0 0 -10 -71O -67O -66O -63O
10 0 50 1 5
0 0 -10 1 4 5
0 0 -10 1 3 4 5
*1
0 0 -10 -75O 3 4
10 0 30 1 4
0 0 -10 1 3 4
0 0 -10 -88O 1 3
0 0 -10 -96O -95O -90O -85O -80O
10 0 20 1 2
0 0 -10 1
10 0 0 -116O -111O -110O -105O -99O -93O
-60 0 -30 -77O -76O -73O -72O -69O -68O -66O -65O -63O
229 -37 5 1 2
46 0 -10 1
-40 1 34
-190 8 -74 -134O -133O -96K -91K -85K 1
0 0 -10 -135O -134O 17K
-115 61 -38
-60 -19 51 1
9 0 0 1
*9
9 0 0
240 -106 -92
-111 65 45 -2814O -2807O -1559O -1555O -1551O -1547O -777O 1
30 -3 1 -2815O -2808O -2801O -1555O -1551O -781O -778O
-85 9 20 -1454O -17O 1 3 4 5
18 1 -5 -1455O -1453O -1452O -1450O 1 2 3 4
18 0 -8 -1454O -1451O -1448O -4O 1 3
-1 -1 -17 -1568O -1564O -1560O -1556O 1
-15 0 5 -1565O -1564O -1561O 1
-21 -1 9 1O
-7 -6 -10 -1572O -1528O -1K 1
-9 0 -15 1
-6 0 -21 -1579O -1578O -1575O 1K
-5 11 -13 -1580O -1579O -1535O -1534O -163O -1O 1K 2
-12 9 -12 -1645O -1585O -1536O -1535O -1532O -1529O -1O 2O
16 -10 -1 -1646O 1
0 -1 -40 -1688O -1684O -1680O -1679O
41 -44 42 -1583K
-105 76 -3 -5O -4O
589 -57 -66 1 2 4 5 6 26
11 0 -11 2 3
-28 0 26 3 4 24
38 0 -37 -2972O -2962O -2952O -2942O -2932O 1
-31 0 0 -2993O -2983O -2973O -2963O -2953O -1255O
6 0 52 1 2 3 4 5 21
19 0 -14 1 2 3 4 20
-17 0 38 1 2 3
44 1 -26 1 2
2 -1 20 1 3K
-18 0 16 1K
8 6 8 -1O 1 2 3
17 0 -15 -3O 1 2
10 0 13 1 2K
-15 0 13 2K
20 6 -7 -2O 1 2 3
-14 0 13 -2O 1 2
21 0 21 1 3K
12 0 -10 1K
5 7 6 -1O 1 2 3
-12 0 10 -3O 1 2
27 0 10 1 2K
-8 0 7 2K
14 5 0 -2O 1 2
-8 0 6 -2O 1
18 2 15 1O
-94 -26 -108
118 25186 -1042 1
8 2 -8 1 6
-7 2 -7 1 2 5
-6 2 5 1 4
-8 -2 -5 1 3
-7 -2 7 1 2
8 -2 9
7 32 -123 1K 2 4
0 9 -7 -1O 2 4 7
-13 -7 -2 1K 5
5 7 -2 -1O 5
22 -7 2 1K 2
-5 7 -2 -1O 3
6 -2 -18 2
-28 0 0 1
13 2 0
]]
local z=
[[2725 382 BluePortal
2726 1916 RedPortal
2798,2799,2800,2801 70 Bamboo Field
2798,2799,2800,2801 326 Blue Flower Field
2798,2799,2800,2801 361 Blue HQ
2798,2799,2800,2801 411 Badge Guild
2798,2799,2800,2801 438 Pine Tree Forest
2798,2799,2800,2801 570 Pumpkin Patch
2798,2799,2800,2801 577 Cactus Field
2798,2799,2800,2801 685 Clover Field
2798,2799,2800,2801 777 Brown Bear
2798,2799,2800,2801 973 Mountain Top Field
2798,2799,2800,2801 1617 Honey Bee
2798,2799,2800,2801 1737 Pineapple Patch
2798,2799,2800,2801 1792 Treat Dispenser
2798,2799,2800,2801 1876 Rose Field
2798,2799,2800,2801 2426 Spider Field
2798,2799,2800,2801 2489 Star Hall
2798,2799,2800,2801 2524 Strawberry Field
2798,2799,2800,2801 2584 Stump Field
2798,2799,2800,2801 2743 20BeeGate
2798,2799,2800,2801 3176 Polar Bear
2798,2799,2800,2801 3367 Mythic Meteor Shower
2861 1782 Slingshot
3075 2252 YellowCannon
3288 714 BlueCannon
]]
local A=
[[334 166 K
1301 2423 K
1301 2432 K
1301 2441 K
2629 3244 K
2792 2743 J
1213 152 K
2632 3248 K
2632 3250 K
2631 3246 K
2631 3248 K
1257 162 K
1257 2902 K
1257 2903 K
2737 2792 K
2201 2368 K
2201 2369 K
1268 2902 K
1268 2903 K
2633 3243 K
2633 3250 K
1235 152 K
1235 157 K
1235 162 K
1224 152 K
1224 157 K
1290 2414 K
1290 2423 K
1290 2432 K
1246 157 K
1246 162 K
1246 2903 K
2628 3242 K
2200 2367 K
2200 2368 K
2381 642 K
2381 643 K
2630 3244 K
2630 3246 K
2383 644 K
2383 645 K
344 174 K
1279 2902 K
]]
function x:OwnsClient()return self.Alive and b.BubbleHop==self and game.JobId==
self.Job end function x:CheckReplaced()if not self.Alive or b.BubbleHop~=self
then self.Replaced=true error('replaced by a newer copy',0)end end function x:
IsRunning(B)return self:OwnsClient()and self.Running and self.Generation==B end
function x:Notify(B)if self.Config and not self.Config.popups then return end
pcall(d.StarterGui.SetCore,d.StarterGui,'SendNotification',{Title='BubbleHop',
Text=tostring(B):sub(1,180),Duration=5})end local function safeDiagnostic(B,...)
local C=tostring(B)if#C>16384 then return'Diagnostic message exceeded 16 KB'end
for D=1,select('#',...)do local E=select(D,...)if type(E)=='string'and E~=''and
C:find(E,1,true)then if#E<5 then return'Diagnostic contains a private setting'
end local F=E:gsub('(%W)','%%%1')C=C:gsub(F,'[redacted]')end end C=C:gsub(
'https://[%w%.]+/api/webhooks/[^%s"\']+','[redacted webhook]')C=C:gsub(
'([?&]code=)[%w_%-]+','%1[redacted]')return C end function x:DiagnosticText(B)
local C=self.Config or{}return safeDiagnostic(B,k,self.PersonalRoom,self.Backend
and self.Backend.Code,C.hook,C.room)end function x:Log(B)B=self:DiagnosticText(B
):sub(1,1000)table.insert(self.Logs,1,os.date('%H:%M:%S')..'  '..B)if#self.Logs>
80 then table.remove(self.Logs)end if self.LogLabel then self.LogLabel.Text=
table.concat(self.Logs,'\n')end end function x:SetStatus(B)if B~=self.Status
then self.Status=B self:Log(B)end if self.StatusLabel then self.StatusLabel.Text
=B end end function x:Read(B,C,D)if not(isfile and readfile)then return C end
local E,F=pcall(function()if not isfile(B)then return C end local E=readfile(B)
return D and E or h:JSONDecode(E)end)return E and F or C end function x:Write(B,
C,D)if not writefile then return false end local E=pcall(function()if isfolder
and makefolder and not isfolder(self.Folder)then makefolder(self.Folder)end
writefile(B,D and tostring(C)or h:JSONEncode(C))end)if not E then self:Log(
'Could not save a local BubbleHop file')end return E end function x:NewSession()
return{id=h:GenerateGUID(false),kills=0,gifted=0,stingers=0,sprouts=0,tokens=0,
windy=0,windyFound=0,wtokens=0,mondo=0,mtokens=0,start=os.time(),loot={},mt={},
srar={},boss={},planters=0}end function x:EnsureSession()local B=os.time()local
C=tonumber(self.Stats.sessionLastActive)or tonumber(self.Stats.last)or B if not
self.Running and B-C>=3600 then self.Stats.s=self:NewSession()self.Stats.hourly=
{at=B,sid=self.Stats.s.id}C=B end self.Stats.sessionLastActive=math.min(B,C)end
function x:Load()local B=self:Read(self.Prefix..'.json',nil)if type(B)~='table'
then B=self:Read('BubbleHop/'..e.UserId..'.json',{})end local C=type(B)=='table'
and type(B.cfg)=='table'self.Stats=n.merge({ttime=0,last=os.time(),on=false,ts=0
,tkills=0,tgifted=0,tstingers=0,tsprouts=0,twindy=0,tmondo=0,tplanters=0,mt={},
tboss={},s=self:NewSession(),cfg={}},B)self:EnsureSession()self.Stats.tgifted=
math.max(n.number(self.Stats.tgifted,0,0),n.number(self.Stats.s.gifted,0,0))self
.Config=n.merge(p,self.Stats.cfg)if not self.Stats.backendVersion then self.
Config.dashboard=true self.Stats.backendVersion=1 end if type(self.Stats.s.id)~=
'string'or#self.Stats.s.id<8 then self.Stats.s.id=h:GenerateGUID(false)end local
D=self:Read(self.Prefix..'.events.json',{})self.Dashboard.events=type(D)==
'table'and D or{}while#self.Dashboard.events>50 do table.remove(self.Dashboard.
events,1)end local E=type(self.Stats.cfg.pl)=='table'and self.Stats.cfg.pl or{}
if type(E.planters)=='boolean'then self.Config.planters=E.planters end if E.
allowed==nil then for F,G in pairs(E)do if type(F)=='string'and F:find('Planter'
,1,true)and type(G)=='boolean'then self.Config.pl.allowed[F]=G and true or nil
end end end if E.harvestat==nil and E.harvest~=nil then self.Config.pl.harvestat
=n.number(E.harvest,100,1,100)self.Config.pl.harvestpct,self.Config.pl.
harvesttime=true,false end self.Config.pl.harvest=nil if not C then for F in
pairs(p)do if b[F]~=nil then self.Config[F]=b[F]end end end for F,G in pairs(p)
do local H=self.Config[F]if type(G)~='table'and type(G)~='number'and type(H)~=
type(G)then self.Config[F]=G end if type(G)=='table'and type(H)~='table'then
self.Config[F]=table.clone(G)end end for F,G in pairs(s)do self.Config[F]=n.
number(self.Config[F],p[F],G[1],G[2])end for F,G in pairs(t)do if F=='mode'and
self.Config.mode=='mondo'then self.Config.mode,self.Config.mondo=p.mode,true end
if not table.find(G,self.Config[F])then self.Config[F]=p[F]end end n.
migrateModes(self.Config,C and self.Stats.cfg or b)n.migrateConfig(self.Config,C
and self.Stats.cfg or b)n.cleanConfig(self.Config)self:NormalizePlanters()self.
Config.alt,self.Config.altquick,self.Config.followmain=nil,nil,nil self.
SeenServers=self:Read(self.Prefix..'.seen.json',{})if type(self.SeenServers)~=
'table'then self.SeenServers={}end local F=os.time()local G=math.max(3600,self.
Config.seenmins*60)for H,I in pairs(self.SeenServers)do if F-(tonumber(I)or 0)>G
then self.SeenServers[H]=nil end end self.RepeatArrival=n.repeatArrival(self.
SeenServers,self.Job,self.Stats.matchmade,F,n.REPEAT_WINDOW)self.Stats.matchmade
=nil self.SeenServers[self.Job]=F local H=type(self.Stats.arrived)=='table'and
self.Stats.arrived or{}local I={}for J,K in pairs(H)do if type(J)=='string'and F
-(tonumber(K)or 0)<3600 then I[J]=tonumber(K)end end I[self.Job]=F self.Stats.
arrived=I self.RoomOverride=self:SavedRoomOverride()self.Config.room=self.
RoomOverride or self:PersonalRoomKey()self.ActiveClock=os.clock()self.Stats.on=
false end function x:ReadResumeTimestamp(B)if B and B.Alive then if B.Running
then return os.time()end if B.StartupReady==false and B.ResumeTimestamp then
return B.ResumeTimestamp end end return tonumber(self:Read(self.Prefix..'.run',
'0',true))or 0 end function x:Save()local B=os.clock()if self.Running then self.
Stats.sessionLastActive=os.time()local C=math.max(0,B-self.ActiveClock)self.
Stats.ttime+=C local D=self.Stats.s.mt local E=self.ActiveMode or self.Config.
mode D[E]=n.number(D[E],0,0)+C self.Stats.mt[E]=n.number(self.Stats.mt[E],0,0)+C
end self.ActiveClock=B self.Stats.last,self.Stats.on,self.Stats.cfg=os.time(),
self.Running,self.Config if not self.Hopping and not self.Rejoining then self.
Stats.alive={at=os.time(),job=self.Job,running=self.Running==true,v=self.Version
,task=self.TaskKind or self.ActiveTask,status=tostring(self.Status or''):sub(1,
60),mem=self.MemoryMb and math.floor(self.MemoryMb)or nil,memBase=self.
MemoryBase and math.floor(self.MemoryBase)or nil}end self.LastSave=B local C=
self:Write(self.Prefix..'.json',self.Stats)self.ConfigSaved,self.ConfigDirty=C,
not C self:Write(self.Prefix..'.run',self.Running and os.time()or self.
ResumeTimestamp or 0,true)self:Write(self.Prefix..'.seen.json',self.SeenServers)
return C end function x:QueueSave()self.ConfigDirty=true if self.SaveQueued then
return end self.SaveQueued=true task.delay(0.25,function()self.SaveQueued=false
if self.ConfigDirty and self:OwnsClient()then self:Save()end end)end function x:
TrackMode(B)if self.ActiveMode~=B then self:Save()self.ActiveMode=B end end
function x:ResetBackendSession()self.Room=n.newRoom()self.ReportWaitingSince=nil
self.Dashboard.nextPoll,self.Dashboard.failures=0,0 self.RelayFailures,self.
RelayQuietUntil=nil,nil self.Stats.leaseRetry=nil end function x:SetOption(B,C,D
)local E=p[B]if E==nil then return false end if s[B]then C=n.number(C,nil,s[B][1
],s[B][2])elseif type(C)~=type(E)then return false end if C==nil or(t[B]and not
table.find(t[B],C))then return false end if B=='hook'then C=discordWebhook(C)if
C==nil then return false end end if B=='room'then C=C:match('^%s*(.-)%s*$')local
F=self:PersonalRoomKey()if C~=''and C~=F then return false end C=F end local F=B
=='walkspeedon'and'walkdynamic'or B=='walkdynamic'and'walkspeedon'or nil if self
.Config[B]==C and not(F and C and self.Config[F])then return true end if B==
'planters'and C then local G,H=self:PlanterReady()if not G then self:Notify(H)
return false end end local G=self.Running and(B=='mode'or B=='room')if G then
self:Stop('setting change')end self.Config[B]=C if C==false and(B:sub(1,3)==
'hop'or B:sub(1,4)=='farm'or B=='mondo')then self:CheckHuntFilters()end if B==
'planters'then self.NextPlanterCheck=0 end if F and C then self.Config[F]=false
end if B=='movement'then self:CancelMovement()end if B=='room'or B=='relay'or B
=='nobackend'then self:ResetBackendSession()end if not D then self:Save()if self
.RefreshControls then self:RefreshControls()end else self:QueueSave()end if
table.find({'antialag','hideeffects','hidetokens','honeytokens','hidebees',
'hideactors','hidescenery','destroytextures','destroydecor','hideballoons',
'hidegameui','hide3d'},B)then self:ApplyPerformance()end if G then self:Start()
end return true end function x:ExportConfig()local B,C=n.configPatch(self.Config
,p)assert(B,C)for D in pairs(w)do B[D]=nil end return h:JSONEncode({format=
'BubbleHop',version=1,settings=B})end local function validRoomKey(B)return type(
B)=='string'and#B>=24 and#B<=80 and B:match('^[a-z0-9_]+$')~=nil end function x:
SavedRoomOverride()local B=self:Read(self.Folder..'/room_override_'..e.UserId..
'.txt','',true)return validRoomKey(B)and B or nil end function x:SetRoomOverride
(B)if B~=nil then B=B:match('^%s*(.-)%s*$')if not validRoomKey(B)then return
false,'Paste a room key copied from another Main.'end end local C=self:
PersonalRoomKey()if B==C then B=nil end if not self:Write(self.Folder..
'/room_override_'..e.UserId..'.txt',B or'',true)then return false,
'Could not save your room choice.'end self.RoomOverride,self.PendingRoom=B,B or
C if not self:ApplyPendingRoom()then self:RefreshControls()end return true end
function x:ApplyPendingRoom()local B=self.PendingRoom if not B or self.Hopping
or self.TaskThread or self.ActiveTask or self.ActiveSprout or self.
PendingEventLoot or self.PendingSproutLoot or self.PendingBossLoot or self.
PendingPlanterLoot or self.BlessingOwnChallenge then return false end self.
PendingRoom=nil if self.Config.room~=B then self.Config.room=B self.Take,self.
Stats.take,self.HopHold=nil,nil,nil self:ResetBackendSession()end self:
RefreshControls()return true end function x:PersonalRoomKey()if self.
PersonalRoom then return self.PersonalRoom end local B=self.Folder..'/room_'..e.
UserId..'.txt'local C=self:Read(B,'',true)if not validRoomKey(C)then C=
validRoomKey(self.Stats.personalRoom)and self.Stats.personalRoom or'bh_'..e.
UserId..'_'..h:GenerateGUID(false):gsub('%-',''):lower():sub(1,24)self.
RoomKeySaved=self:Write(B,C,true)else self.RoomKeySaved=true end self.
PersonalRoom,self.Stats.personalRoom=C,C return C end function x:ResetRoomKey()
self:PersonalRoomKey()local B='bh_'..e.UserId..'_'..h:GenerateGUID(false):gsub(
'%-',''):lower():sub(1,24)if not self:Write(self.Folder..'/room_'..e.UserId..
'.txt',B,true)then return false,'Could not save a new room key'end self.
PersonalRoom,self.Stats.personalRoom,self.RoomKeySaved=B,B,true if self.
RoomOverride then local C=self:SetRoomOverride(nil)if not C then return false,
[[New personal key saved, but this Main could not leave the shared room. Try Reset my key again.]]
end else self.PendingRoom=B if not self:ApplyPendingRoom()then self:
RefreshControls()end end return true end function x:ApplyConfig(B)n.cleanConfig(
B)B.room=self.Config.room self:NormalizePlanters(B.pl)local C,D=self.Config,self
.Running if D then self:Stop('new settings applied')end self.Config=B if not
self:Save()then self.Config,self.Stats.cfg=C,C if D then self:Start()end return
false,'Could not save config. Check executor file access.'end if C.room~=B.room
or C.relay~=B.relay or C.nobackend~=B.nobackend then self:ResetBackendSession()
end self:ApplyPerformance()self:RefreshControls()if D then self:Start()end
return true end function x:ImportConfig(B)if type(B)~='string'or#B==0 or#B>65536
then return false,'Paste a config under 64 KB'end local C,D=pcall(h.JSONDecode,h
,B)if not C or type(D)~='table'then return false,'Invalid config JSON'end if D.
format~=nil and(D.format~='BubbleHop'or D.version~=1)then return false,
'Unsupported config format or version'end local E=D.settings or D if type(E)~=
'table'then return false,'Config settings must be an object'end E=table.clone(E)
for F in pairs(w)do E[F]=nil end local F,G=n.configPatch(E,self.Config)if not F
then return false,G end return self:ApplyConfig(F)end n.PresetKeeps={hook=true,
uid=true,hookfilter=true,room=true,relay=true,dashboardurl=true,hidekey=true,
fieldsoff=true,popups=true,dashboard=true,nobackend=true,sproutpriority=true,
mode=true,antialag=true,lagpopups=true,hideeffects=true,hidetokens=true,
honeytokens=true,hidebees=true,hideactors=true,hidescenery=true,destroytextures=
true,destroydecor=true,hideballoons=true,hidegameui=true,hide3d=true,walkspeedon
=true,walkspeed=true,walkdynamic=true,walkmult=true,tweenfallback=true,
jumpshortcuts=true,walktoys=true,vicstayup=true,clickrate=true,oiltasks=true,
dispglue=true,dispblueberry=true,disphoney=true,dispstrawberry=true,disptreat=
true,dispcoconut=true,dispjelly=true,dispantpass=true,disprobopass=true,
condenser=true,condcomforting=true,condmotivating=true,condsatisfying=true,
condrefreshing=true,condinvigorating=true}function n.accountPreset(B,C,D)local E
=B=='Stingers only'local F=B=='Main (Searchers)'or E if not F and B~=
'Main (Solo)'then return nil end local G={hopvic=true,hopsprouts=true,hopwindy=
true,hopfireflies=false,donthop=F,autoresume=true,preferlow=true,maxplayers=F
and 6 or 5,seenmins=30,movement='Tween',tween=6,vicmin=1,vicmax=12,giftedonly=
false,windymin=1,windymax=F and 15 or 10,windywait=30,viciousmethod='Walk',
windymethod='Tween',crabmethod='Tween',farmprecise=true,fastrare=true,autooil=
true,resetconvert=false,mondo=true,killkb=true,killtb=true,killcrab=true,
babylove=true,farmbasic=true,farmrare=true,farmmoon=true,farmepic=true,
farmlegendary=true,farmsupreme=true,farmgummy=true,farmfestive=true,
refreshblessing=false,blessingminutes=5,windshrine=false,shrinevials=10,
memoryhop=true,planters=true,dangermobs={'Coconut Crab'},raretween=table.clone(p
.raretween),pl=n.merge(p.pl,C or{})}G.pl.harvesttime,G.pl.timetoharvest=true,2 G
.pl.harvestpct,G.pl.ignoresmoking=false,false n.planterPreset(G.pl,'Red')if D
then for H,I in pairs(n.SproutOptions)do G[I]=D[I]end if not E then for H,I in
ipairs({'hopvic','hopsprouts','hopwindy','hopfireflies','mondo','giftedonly',
'vicmin','vicmax','windymin','windymax'})do G[I]=D[I]end end end if E then G.
hopsprouts,G.hopwindy,G.mondo,G.babylove,G.planters=false,false,false,false,
false G.killkb,G.killtb,G.killcrab=false,false,false end return G end function x
:ApplyPreset(B)local C=n.accountPreset(B,self.Config.pl,self.Config)if not C
then return false,'Unknown preset'end if self.Config.room==''then C.room=self:
PersonalRoomKey()end local D,E=n.configPatch(C,self.Config)if not D then return
false,E end return self:ApplyConfig(D)end local B,C=5,60 local function 
relayPath(D)local E=D.Url if type(E)=='string'and E:sub(1,#p.relay)==p.relay
then return E:sub(#p.relay+1)end return nil end local function retryPause(D)
local E=1 if D and D.StatusCode>=500 then for F,G in pairs(type(D.Headers)==
'table'and D.Headers or{})do if type(F)=='string'and F:lower()=='retry-after'
then E=tonumber(G)or E break end end end return math.clamp(E,0.5,15)*(0.5+math.
random())end function x:NoteRelayResult(D)if D and D.StatusCode~=429 and D.
StatusCode<500 then self.RelayFailures,self.RelayQuietUntil=0,nil return end
self.RelayFailures=(self.RelayFailures or 0)+1 if self.RelayFailures>=B then
self.RelayQuietUntil=os.clock()+C end end function x:RequestOnce(D,E,F)local G=F
or i if not G then return nil,'Executor has no HTTP request function'end local H
=b._bhPendingHttp or 0 if H>=8 then return nil,
'Too many unfinished HTTP requests'end b._bhPendingHttp=H+1 local I,J,K=false,
false,nil task.spawn(function()J,K=pcall(G,D)b._bhPendingHttp-=1 I=true end)
local L=os.clock()while not I and self:OwnsClient()and os.clock()-L<(E or 6)do
task.wait(0.05)end if not I then return nil,
'Request timed out or owner unloaded'end if not J or type(K)~='table'then return
nil,tostring(K)end local M=tonumber(K.StatusCode or K.Status)local N=K.Body or''
if not M or M~=M or M<100 or M>599 or M%1~=0 or type(N)~='string'or#N>2097152
then return nil,'Invalid or oversized HTTP response'end K.StatusCode,K.Body=M,N
if relayPath(D)and type(K.Headers)=='table'then for O,P in pairs(K.Headers)do if
type(O)=='string'and O:lower()=='date'then local Q=n.httpDate(P)if Q then self.
ClockOffset=n.clockOffset(self.ClockOffset,Q-os.time())end break end end end
return K end function x:Request(D,E,F)local G=relayPath(D)if G and os.clock()<(
self.RelayQuietUntil or 0)and G:sub(1,6)~='/h/hop'then return nil,
'Relay requests paused after repeated failures'end local H=math.min(F or 1,2)
local I=self.Room local function relayDisabled()return G and((self.Config and
self.Config.nobackend)or self.Room~=I)end local J,K for L=1,H do if
relayDisabled()then return nil,'Relay is disabled or its settings changed'end J,
K=self:RequestOnce(D,E)if relayDisabled()then return nil,
'Relay is disabled or its settings changed'end if J and(J.StatusCode==429 or J.
StatusCode<500)or not self:OwnsClient()then break end if L<H then task.wait(
retryPause(J))end end if G then self:NoteRelayResult(J)end return J,K end
function x:Connect(D,E)local F=D:Connect(E)table.insert(self.Connections,F)
return F end function x:WatchFolder(D,E,F,G)for H,I in pairs({ChildAdded=F or
false,ChildRemoved=G or false})do local J=D..H if self.Connections[J]then self.
Connections[J]:Disconnect()self.Connections[J]=nil end if E and I then self.
Connections[J]=E[H]:Connect(I)end end end function x:Cache()local D,E=pcall(
function()return self.StatCache:Get()end)return D and type(E)=='table'and E or{}
end function x:LoadingScreenUp()local D=e:FindFirstChildOfClass('PlayerGui')
local E=D and D:FindFirstChild('LoadingScreenGui')local F=E and E:IsA(
'ScreenGui')and E.Enabled and E:FindFirstChild('LoadingMessage',true)return F
and F:IsA('GuiObject')and F.Visible and F or nil end function x:
HideLoadingScreen()pcall(function()require(game:GetService('ReplicatedFirst').
LoadingGui).Hide()end)task.wait(1)local D=self:LoadingScreenUp()if D then pcall(
function()D:FindFirstAncestorOfClass('ScreenGui').Enabled=false end)end end
function x:QueueReload()if j and b.queue~=false then pcall(j,
[[getgenv().queue = true loadstring(readfile("BubbleHop/readable_boot.lua"))()]]
)return true end return false end function x:Rejoin(D)self:QueueReload()pcall(
function()if D and game.JobId~=''then d.TeleportService:TeleportToPlaceInstance(
a,game.JobId,e)else d.TeleportService:Teleport(a,e)end end)end function x:
RejoinStuck(D)local E=os.time()local F=E-n.number(self.Stats.loadRejoinAt,0,0)<
600 and n.number(self.Stats.loadRejoins,0,0)or 0 self.Stats.loadRejoins,self.
Stats.loadRejoinAt=F+1,E self.Stats.s.stuckloads=n.number(self.Stats.s.
stuckloads,0,0)+1 self:Save()if F>=3 then self:SetStatus(
'Stuck loading after 3 rejoins. Waiting 5 minutes')self:Log(
[[Stuck on the loading screen after 3 rejoins; waiting 5 minutes before trying again]]
)local G=os.clock()+300 while self:IsRunning(D)and os.clock()<G do task.wait(1)
end end if not self:IsRunning(D)then return end self:SetStatus(
'Stuck loading. Rejoining')self:Log(
"Stuck on Bee Swarm's loading screen; rejoining "..(F==0 and'this server'or
'another server'))self:Rejoin(F==0)local G=os.clock()+30 while self:IsRunning(D)
and os.clock()<G do task.wait(1)end end function x:RejoinFailedStartup()local D=
self.Prefix..'.startup-rejoins.json'local E=self:Read(D,{})local F=os.time()E=
type(E)=='table'and E or{}local G=F-n.number(E.at,0,0)<600 and n.number(E.n,0,0)
or 0 if G>=3 then return false end self:Write(D,{n=G+1,at=F})self:Rejoin(G==0)
return true end local D,E,F=2,75,2 local function gameLoaded()local G,H=pcall(
function()return game:IsLoaded()end)return not G or H==true end local G=120
local function gameListenersReady()if type(getconnections)~='function'then
return nil end local H,I=pcall(function()local H=game:GetService(
'ReplicatedStorage'):FindFirstChild('Events')local I=H and H:FindFirstChild(
'ServerItemPackEvent')return I~=nil and#getconnections(I.OnClientEvent)>0 end)if
H then return I end return nil end function x:GameListenersBroken()return
gameListenersReady()==false end function x:GameClientReady()local H=
gameListenersReady()if H~=nil then return H end return not(self.LoadingScreenUp
and self:LoadingScreenUp())end function x:WaitGameStarted(H)local I=os.clock()
while not(gameLoaded()and e.Character and self:GameClientReady())do if os.clock(
)-I>=G then return false end(H or task.wait)(0.5)end return true end function x:
WaitGameData(H)local I=os.clock()while self:IsRunning(H)do local J=self:Cache()
local K=type(J.Honeycomb)=='table'and type(J.Eggs)=='table'and J.UserId==e.
UserId local L,M,N=self:Character()local O=self:LoadingScreenUp()local P=os.
clock()-I local Q=workspace:FindFirstChild('FlowerZones')and workspace:
FindFirstChild('HivePlatforms')if K and N and Q then if not O then self.Stats.
loadRejoins=0 return true end if P>=(type(self.Stats.take)=='table'and F or D)
then self:Log(
[[Bee Swarm's loading screen did not close; continuing without it]])self:
HideLoadingScreen()self.Stats.loadRejoins=0 return true end elseif P>=E and(
gameLoaded()or P>=E+60)then self:RejoinStuck(H)return false end self:SetStatus(O
and'Waiting for Bee Swarm to finish loading'or(K and N and
'Waiting for the map to load')or'Waiting for Bee Swarm account data')task.wait(
0.25)end return false end function x:Inventory(H)if H and self.StatCache and os.
clock()-(self.InventoryFetchedAt or-math.huge)>=1 then self.InventoryFetchedAt=
os.clock()local I,J=pcall(function()return self.StatCache:Update('Eggs')end)if I
and type(J)=='table'then return J end end return self:Cache().Eggs or{}end
function x:Remote(H,...)local I=g:FindFirstChild('Events')local J=I and I:
FindFirstChild(H)if not J then return false,'Missing game event '..H end local K
=table.pack(...)return pcall(function()if J:IsA('RemoteFunction')then return J:
InvokeServer(table.unpack(K,1,K.n))end J:FireServer(table.unpack(K,1,K.n))return
nil end)end local function direction(H)return H.Magnitude>1e-3 and H.Unit or
Vector3.zero end function x:Character()local H=e.Character local I=H and H:
FindFirstChildOfClass('Humanoid')local J=H and H:FindFirstChild(
'HumanoidRootPart')if I and I.Health>0 and J then return H,I,J end return nil
end function x:CloseTo(H,I)local J,K,M=self:Character()return M~=nil and(M.
Position-H).Magnitude<=I end function x:WaitCharacter(H,I)local K=os.clock()+(I
or 20)while self:IsRunning(H)and os.clock()<K do local M,N,O=self:Character()if
O then return M,N,O end task.wait(0.25)end return nil end function x:Position(H)
if typeof(H)=='Vector3'then return H end if not H or typeof(H)~='Instance'then
return nil end if H:IsA('BasePart')then return H.Position end local I=H:
FindFirstChild('HumanoidRootPart')or H:FindFirstChild('Plane')or H:
FindFirstChildWhichIsA('BasePart',true)return I and I.Position end function x:
Field(H,I)local K=workspace:FindFirstChild('FlowerZones')local M,N=nil,math.huge
if not K or not H then return nil end for O,P in ipairs(K:GetChildren())do if P:
IsA('BasePart')then local Q=P.CFrame:PointToObjectSpace(H)local R=math.abs(Q.X)
<=P.Size.X/2+3 and math.abs(Q.Z)<=P.Size.Z/2+3 local S=Vector3.new(Q.X,0,Q.Z).
Magnitude if(R or I)and S<N then M,N=P,S end end end return M end function x:
BeeCount()local H=0 for I,K in pairs(self:Cache().Honeycomb or{})do if type(K)==
'table'then for M,N in pairs(K)do if type(N)=='table'and N.Type and N.Type~=
'Empty'then H+=1 end end end end return H end function x:FieldAllowed(H,I)if not
H or(I and I[H.Name])then return false end local K={['Bamboo Field']=5,[
'Spider Field']=5,['Strawberry Field']=5,['Pineapple Patch']=10,['Stump Field']=
10,['Pine Tree Forest']=15,['Rose Field']=15,['Cactus Field']=15,[
'Pumpkin Patch']=15,['Mountain Top Field']=25,['Coconut Field']=35,[
'Pepper Patch']=35}return self:BeeCount()>=(K[H.Name]or 0)end function x:
RestoreCollision()for H,I in pairs(self.Collision)do if H.Parent then H.
CanCollide=I end end table.clear(self.Collision)end function x:MapRay()if not
self.MapRayParams then local H={}for I,K in ipairs({'Map','Decorations','Gates'}
)do local M=workspace:FindFirstChild(K)if M then H[#H+1]=M end end self.
MapRayParams=RaycastParams.new()self.MapRayParams.FilterType=Enum.
RaycastFilterType.Include self.MapRayParams.FilterDescendantsInstances=H end
return self.MapRayParams end function x:Unbury(H)local I=self:MapRay()local K=H.
Position local M=workspace:Raycast(K,Vector3.new(0,-60,0),I)if M and not M.
Instance:FindFirstAncestor('WhitePlane')and not M.Instance:FindFirstAncestor(
'WhitePlaneRoof')then return false end local N=workspace:Raycast(K+Vector3.new(0
,300,0),Vector3.new(0,-298,0),I)if not N then return false end H.
AssemblyLinearVelocity=Vector3.zero H.CFrame=CFrame.new(N.Position+Vector3.new(0
,4,0))*H.CFrame.Rotation self:Log((
[[Was inside the ground after a flight; moved back on top (%d studs up)]]):
format(N.Position.Y-K.Y))return true end function x:CancelMovement()self.
MovementSerial=(self.MovementSerial or 0)+1 self.Moving=false local H=self.
MovementObjects~=nil if self.MovementObjects then for I,K in ipairs(self.
MovementObjects)do K:Destroy()end self.MovementObjects=nil end self:
RestoreCollision()if self.FlightHumanoid then local I=self.FlightHumanoid self.
FlightHumanoid=nil if I.Parent and I.Health>0 then pcall(function()I:
ChangeState(Enum.HumanoidStateType.Freefall)end)end end local I,K,M=self:
Character()if M then if H then pcall(self.Unbury,self,M)end K:MoveTo(M.Position)
M.AssemblyLinearVelocity=Vector3.zero end end local H,I=1,45 local K={
'Collectibles','Particles','Bees','NPCBees','Flowers','FlowerZones','Monsters',
'Planters','Sprouts','Gadgets','Toys','HivePlatforms','Honeycombs'}function x:
GhostFieldObstacles(M)self.GhostedFields=self.GhostedFields or{}if not M or self
.GhostedFields[M]then return 0 end self.GhostedFields[M]=true self.GhostedParts=
self.GhostedParts or{}local N={}for O,P in ipairs(K)do local Q=workspace:
FindFirstChild(P)if Q then N[#N+1]=Q end end local O=workspace:FindFirstChild(
'Map')local P=O and O:FindFirstChild('Ground')if P then N[#N+1]=P end for Q,R in
ipairs(d.Players:GetPlayers())do if R.Character then N[#N+1]=R.Character end end
local Q=OverlapParams.new()Q.FilterType=Enum.RaycastFilterType.Exclude Q.
FilterDescendantsInstances=N local R=workspace:FindFirstChild('Flowers')local S=
OverlapParams.new()S.FilterType=Enum.RaycastFilterType.Include S.
FilterDescendantsInstances=R and{R}or{}local T=M.Position.Y local U=0 local V=
workspace:GetPartBoundsInBox(M.CFrame*CFrame.new(0,7,0),Vector3.new(M.Size.X,12,
M.Size.Z),Q)local W=workspace:FindFirstChild('FieldDecos')for X,Y in ipairs(V)do
local Z=Y.Size local _=Y.Position.Y+Z.Y/2 local aa=W~=nil and Y:IsDescendantOf(W
)if Y.CanCollide and(Y.Anchored or Y:IsGrounded())and self.GhostedParts[Y]==nil
and not Y.Name:find('BubbleHop',1,true)and _>=T+H and(aa or math.max(Z.X,Z.Z)<=I
)and#workspace:GetPartBoundsInBox(CFrame.new(Y.Position.X,_+1,Y.Position.Z),
Vector3.new(Z.X,3,Z.Z),S)==0 then self.GhostedParts[Y]=true Y.CanCollide=false U
+=1 end end return U end function x:RestoreFieldObstacles()for aa in pairs(self.
GhostedParts or{})do pcall(function()aa.CanCollide=true end)end self.
GhostedParts,self.GhostedFields={},{}end local aa,M=-20,-200 function x:InVoid()
local N,O,P=self:Character()return P~=nil and P.Position.Y<aa end function x:
RecoverFromVoid(O)local P=e:FindFirstChild('SpawnPos')local Q=P and P.Value.
Position+Vector3.new(0,3,0)or Vector3.new(0,10,300)local R,S,T=self:Character()
local U=T and T.Position.Y or 0 self:Log(('Under the map (height %d); %s'):
format(U,U<M and'respawning at the hive'or'flying back to the hive'))if U<M then
return self:ResetCharacter(O,'Under the map; respawning at the hive')end self:
SetStatus('Under the map; flying back')return self:MoveTo(Q,O,true)end function
x:AtlasEnds(O,P,Q,S)local T,U,V={},nil,0 for W,X in ipairs(n.atlasNearby(O,P,100
))do if not S[X.id]then U=U or X V+=1 local Y=O.nodes[X.id].point if not
workspace:Raycast(P,Y-P,self.AtlasRay)then T[#T+1]={id=X.id,cost=X.cost*2}if#T>=
4 or V>=24 then break end elseif V>=24 then break end end end if#T==0 and U then
T[1]={id=U.id,cost=U.cost*2}end local W,X={},nil for Y,Z in ipairs({48,120,400})
do for _,ab in ipairs(n.atlasNearby(O,Q,Z))do if not S['goal:'..ab.id]then local
ac=O.nodes[ab.id].point local ad=Q-ac if math.abs(ad.Y)<=9 and(ad.Magnitude<3 or
not workspace:Raycast(ac,ad,self.AtlasRay))then W[#W+1]=ab if#W>=4 then break
end else X=X or ab end end end if#W>0 then break end end if#W==0 and X then W[1]
=X end return T,W end function x:JumpShortcutsOn(ab)if self.Config.jumpshortcuts
~=true or not ab then return false end local ac=ab.UseJumpPower and ab.JumpPower
^2/(2*workspace.Gravity)or ab.JumpHeight return ac>=75^2/(2*196.2)-1e-6 end
function x:AtlasRayParams()if not self.AtlasRay then local ab={}for ac,ad in
ipairs({'Map','Decorations','Gates','Leaderboards'})do local O=workspace:
FindFirstChild(ad)if O then ab[#ab+1]=O end end self.AtlasRay=RaycastParams.new(
)self.AtlasRay.FilterType=Enum.RaycastFilterType.Include self.AtlasRay.
RespectCanCollide=true self.AtlasRay.FilterDescendantsInstances=ab end return
self.AtlasRay end function x:AtlasRoute(ab,ac,ad,O)if not self.AtlasGraph then
self.AtlasGraph=n.atlasShortcuts(n.atlasGraph(y),z)n.atlasJumpShortcuts(self.
AtlasGraph,A)if self.DecorationsDestroyed then n.atlasRemoveNodes(self.
AtlasGraph,n.ATLAS_DECORATION_NODES)end end local P=self.AtlasGraph self:
AtlasRayParams()local Q,S=self:AtlasEnds(P,ab,ac,ad)local T,U=self:Character()
local V=math.max(16,U and U.WalkSpeed or 16)local W={}local function toyCost(X)
local Y=n.atlasShortcutSeconds(X)if not Y then return nil end local Z=n.
AtlasToys[X]or'Red Cannon'if W[Z]==nil then W[Z]=self:ToyReady(Z)end return W[Z]
and Y*V or nil end local X={rejected=ad,bees=self:BeeCount(),highJump=self:
JumpShortcutsOn(U),shortcutCost=not O and self.Config.walktoys==true and toyCost
or nil}for Y=1,2 do for Z,_ in ipairs(S)do local ae=n.atlasPlan(P,Q,_.id,ac,X)if
ae then return ae end end if O or X.shortcutCost then break end X.shortcutCost=
toyCost end return nil end function x:ToyModule()if self.ToysModule==nil then
local ab,ac=pcall(function()return require(g.Activatables.Toys)end)self.
ToysModule=ab and type(ac)=='table'and ac or false end return self.ToysModule or
nil end function x:ToyReady(ab)self.ToyBlocked=self.ToyBlocked or{}if os.clock()
<(self.ToyBlocked[ab]or 0)then return false end local ac=workspace:
FindFirstChild('Toys')local ad=ac and ac:FindFirstChild(ab)local ae=self:
ToyModule()if not ad or not ad:FindFirstChild('Platform')or not ae or type(ae.
ButtonText)~='function'then return false end local O,P,Q=pcall(ae.ButtonText,e,
ad)return O and P~=nil and Q~='Red'end function x:UseToy(ab,ac,ad)local ae=
workspace:FindFirstChild('Toys')local O=ae and ae:FindFirstChild(ab)local P=O
and O:FindFirstChild('Platform')local Q=self:ToyModule()local S,T,U=self:
Character()if not P or not Q or not U then return false end local V,W,X,Y=P.
Position,os.clock(),U.Position,0 while(U.Position-V).Magnitude>8 do if not ac()
or os.clock()-W>6 then return false end T:Move(direction(Vector3.new(V.X-U.
Position.X,0,V.Z-U.Position.Z)),false)local Z=ad:Wait()if os.clock()-W>0.2 and(U
.Position-X).Magnitude<0.1 then Y+=tonumber(Z)or 1/60 if Y>0.3 then return false
end else X,Y=U.Position,0 end end T:Move(Vector3.zero,false)local Z,_,af=pcall(Q
.ButtonText,e,O)if not Z or af=='Red'or not pcall(Q.ButtonEffect,e,O)then return
false end local ag=os.clock()+(ab=='Red Cannon'and 0.1 or 1)while os.clock()<ag
do if not ac()then return false end ad:Wait()end return true end local function 
moveContext(ab)return ab.humanoid,ab.root,ab.frame,ab.alive,ab.flat end local 
function atlasJump(ab)local ac={}if type(getconnections)=='function'then local
ad,ae=pcall(getconnections,d.UserInputService.JumpRequest)for af,ag in ipairs(ad
and type(ae)=='table'and ae or{})do local O,P=pcall(function()if ag.Enabled==
false or type(ag.Enable)~='function'then return false end ag:Disable()return
true end)if O and P then ac[#ac+1]=ag end end end local ad,ae=pcall(function()ab
.Jump=true end)for af,ag in ipairs(ac)do pcall(ag.Enable,ag)end if not ad then
error(ae,0)end end function x:AtlasToyStep(ab,ac,ad)local ae,af,ag,O,P=
moveContext(ab)local Q,T,U=ab.pause,ab.land,ab.glide local V=ac.name local W=n.
AtlasToys[V]or'Red Cannon'if not self:UseToy(W,O,ag)then if not O()then return
false end self.ToyBlocked=self.ToyBlocked or{}self.ToyBlocked[W]=os.clock()+60
self.Stats.s.toyFails=(tonumber(self.Stats.s.toyFails)or 0)+1 ae:Move(Vector3.
zero,false)return nil end local X=n.AtlasFlights[V]if X then if not Q(X[1])then
return false end ae.Jump=true ae.Jump=false ae.Jump=true ae.Jump=false if not U(
ad,X[2])then return false end elseif V=='Mountain Top Field'then local Y=os.
clock()+2.25 while O()and os.clock()<Y and P(ad).Magnitude>=4 do ag:Wait()end
end if not T()then return false end if P(ad).Magnitude>24 or math.abs(af.
Position.Y-ad.Y)>16 then ae:Move(Vector3.zero,false)return nil end return true
end function x:AtlasWalkStep(ab,ac,ad,ae,af)local ag,O,P,Q,T=moveContext(ab)
local U,V=ab.land,ab.pause if af=='J'or af=='K'then if af=='K'and ag.WalkSpeed>
55 and not V(0.1)then return false end if not U()then return false end if T(ae).
Magnitude>4 or math.abs(O.Position.Y-ae.Y)>2 then atlasJump(ag)end end local W=O
.Position.Y local X=os.clock()local Y,Z=T(ae).Magnitude,X local _=X+Y/math.max(
16,ag.WalkSpeed)+3 local ah=ad==#ac local ai=0 local function retry(aj)if ai>=2
or ag.Jump or ag.FloorMaterial==Enum.Material.Air then return false end ai+=1
atlasJump(ag)Z,_=aj,math.max(_,aj+2)return true end while true do if not Q()then
ag:Move(Vector3.zero,false)return false end local aj=T(ae)if aj.Magnitude<(ah
and 3 or 4)then if math.abs(O.Position.Y-ae.Y)<10 then break end if not ag.Jump
and ag.FloorMaterial~=Enum.Material.Air and(ae.Y<O.Position.Y or not retry(os.
clock()))then ag:Move(Vector3.zero,false)return nil end end local ak=ac[ad+1]if
O.Position.Y+2<W and ak and T(ak.point).Magnitude<aj.Magnitude then break end
local al=os.clock()if aj.Magnitude<Y-0.5 then Y,Z=aj.Magnitude,al end if(al>_ or
al-Z>=1)and not(al<=_ and retry(al))then ag:Move(Vector3.zero,false)return nil
end ag:Move(direction(aj),false)P:Wait()end return true end function x:
FollowAtlasRoute(ab,ac,ad,ae,af)local ag,ah,ai=self:Character()if not ai then
return false end local aj=d.RunService.PreRender local function alive()return
self:IsRunning(ac)and self.MovementSerial==ad and ai.Parent~=nil and ah.Health>0
and os.clock()<af and(not ae or not ae())end local function flat(ak)return
Vector3.new(ak.X-ai.Position.X,0,ak.Z-ai.Position.Z)end local function airborne(
)local ak=ah:GetState()return ah.Jump or ak==Enum.HumanoidStateType.Freefall or
ak==Enum.HumanoidStateType.Jumping or ak==Enum.HumanoidStateType.Landed end
local function land()local ak=os.clock()+4 while alive()and airborne()and os.
clock()<ak do aj:Wait()end return alive()end local function pause(ak)local al=os
.clock()+ak while alive()and os.clock()<al do aj:Wait()end return alive()end
local function steer(ak,al,O)local P=os.clock()+al while alive()and os.clock()<P
do local Q=flat(ak)if Q.Magnitude<4 then return true end if O and math.abs(ai.
Position.Y-ak.Y)>2 then atlasJump(ah)end ah:Move(direction(Q),false)aj:Wait()end
return alive()end local function glider()local ak=os.clock()+1 while alive()and
os.clock()<ak do if ah.Parent and ah.Parent:FindFirstChild('Glider')then return
true end ah.Jump=true aj:Wait()ah.Jump=false aj:Wait()end return nil end local 
function glide(ak,al)steer(ak,al)if not alive()then return false end ah.Jump=
true return land()end local ak={humanoid=ah,root=ai,frame=aj,alive=alive,flat=
flat,land=land,pause=pause,steer=steer,glide=glide}for al,O in ipairs(ab)do if
not alive()then ah:Move(Vector3.zero,false)return false end local P,Q=O.mark,O.
point local T=O.key or(O.from and(O.from..':'..O.id)or O.id)if P=='S'then local
U=self:AtlasToyStep(ak,O,Q)if U==false then return false elseif U==nil then
return nil,T end elseif P=='X'or P=='E'or P=='F'or P=='H'then if P=='F'and not
steer(Vector3.new(-340,132,-378),5)then return false end if P~='X'then local U=P
=='E'and Vector3.new(0,0,-1)or Vector3.new(0,0,1)ai.CFrame=CFrame.lookAt(ai.
Position,ai.Position+U)end if not pause(0.3)or not glider()or not glide(Q,P=='X'
and 2.6 or 0.8)then ah:Move(Vector3.zero,false)if not alive()then return false
end return nil,T end elseif P=='D'then if not pause(0.5)or not land()then return
false end elseif P=='W'then if not pause(0.2)or not steer(Q,0.2)or not steer(Q+
Vector3.new(0,0,2),0.2)then return false end elseif P=='N'then if not pause(0.25
)then return false end atlasJump(ah)if not steer(Q,1)or not land()then return
false end elseif P=='M'then steer(Q,2,true)if not alive()then return false end
if flat(Q).Magnitude>=4 then ah:Move(Vector3.zero,false)return nil,T end elseif
P=='C'then local U,V,W=Q+Vector3.new(0,0,10),os.clock()+2,false while alive()and
os.clock()<V do if ah:GetState()==Enum.HumanoidStateType.Landed and math.abs(ai.
Position.Y-U.Y)<2 then W=true break end atlasJump(ah)ah:Move(direction(flat(U)),
false)aj:Wait()end if not alive()then return false elseif not W then ah:Move(
Vector3.zero,false)return nil,T end elseif P=='B'then local U=workspace:
FindFirstChild('Decorations')and workspace.Decorations:FindFirstChild('Misc')
local V=U and U:FindFirstChild('Blue Flower 5')and{Vector3.new(227,4,120),'jump'
,Vector3.new(219,18,132),Vector3.new(219,4,150)}or{Vector3.new(219,4,125),'jump'
,Vector3.new(219,4,150)}for W,X in ipairs(V)do if X=='jump'then if not pause(
0.35)then return false end atlasJump(ah)elseif not steer(X,4)then return false
end end else local U=self:AtlasWalkStep(ak,ab,al,Q,P)if U==false then return
false elseif U==nil then return nil,T end end end ah:Move(Vector3.zero,false)
return true end function x:LocalWalkRoute(ab,ac)if(ac-ab).Magnitude>180 then
return nil end local ad,ae=pcall(function()local ad=game:GetService(
'PathfindingService'):CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=true}
)ad:ComputeAsync(ab,ac)if ad.Status~=Enum.PathStatus.Success then return nil end
local ae={}for af,ag in ipairs(ad:GetWaypoints())do ae[af]={point=ag.Position,
mark=ag.Action==Enum.PathWaypointAction.Jump and'J'or''}end return#ae>0 and ae
or nil end)return ad and ae or nil end function x:AtlasWalk(ab,ac,ad,ae,af)local
ag={}local ah=os.clock()+120 for ai=1,4 do local aj,ak,al=self:Character()if not
al or not self:IsRunning(ac)or self.MovementSerial~=ad then return false end
local O=self:AtlasRoute(al.Position,ab,ag,af)if not O then break end local P,Q=
self:FollowAtlasRoute(O,ac,ad,ae,ah)if P~=nil then local T=al.Position-ab if not
P or(Vector3.new(T.X,0,T.Z).Magnitude<=6 and math.abs(T.Y)<10)then return P end
end if not Q then break end ag[Q]=true end local ai,ak,al=self:Character()if not
al or not al.Parent or not self:IsRunning(ac)or self.MovementSerial~=ad or os.
clock()>=ah or(ae and ae())then return false end local O=self:LocalWalkRoute(al.
Position,ab)return O~=nil and self:FollowAtlasRoute(O,ac,ad,ae,ah)==true end
function x:MoveTo(ab,ac,ad,ae,af,ag)if not self:IsRunning(ac)or(af and af())then
return false end local ah,ak,al=self:WaitCharacter(ac)if not al or not ab or not
self:IsRunning(ac)then return false end if ab.Y<-20 and al.Position.Y>=-20 then
self:Log(('Skipped a move to %.0f, %.0f, %.0f: it is under the map'):format(ab.X
,ab.Y,ab.Z))return false end self:CancelMovement()local O=self.MovementSerial
local P=(al.Position-ab).Magnitude if P<2 then return true end local Q=ag or(not
ad and self.Config.movement=='Walk')local T=ab-al.Position if Q and Vector3.new(
T.X,0,T.Z).Magnitude<32 and math.abs(T.Y)<7 and not workspace:Raycast(al.
Position,T,self:AtlasRayParams())then ak:MoveTo(ab)local U=os.clock()+math.min(
15,P/math.max(16,ak.WalkSpeed)+3)local V=os.clock()+2 while self:IsRunning(ac)
and self.MovementSerial==O and al.Parent and ak.Health>0 and(al.Position-ab).
Magnitude>4 and os.clock()<U and(not af or not af())do if os.clock()>=V then V=
os.clock()+2 ak:MoveTo(ab)end task.wait(0.1)end local W=self:IsRunning(ac)and
self.MovementSerial==O and al.Parent~=nil and ak.Health>0 and(not af or not af()
)local X=W and(al.Position-ab).Magnitude<=6 if self.MovementSerial==O then self:
CancelMovement()end if X or not W then return X end O=self.MovementSerial end if
Q then if self:AtlasWalk(ab,ac,O,af,ag)then local U=al.Position-ab local V=
Vector3.new(U.X,0,U.Z).Magnitude<=6 and math.abs(U.Y)<10 if V or not self:
IsRunning(ac)or self.MovementSerial~=O then return V end end if ag or self.
Config.tweenfallback==false or not self:IsRunning(ac)or self.MovementSerial~=O
or(af and af())then return false end self:Log(string.format(
[[Walking route blocked at %.0f, %.0f, %.0f toward %.0f, %.0f, %.0f; flying instead]]
,al.Position.X,al.Position.Y,al.Position.Z,ab.X,ab.Y,ab.Z))self.Stats.s.
routeBlocked=(tonumber(self.Stats.s.routeBlocked)or 0)+1 self:CancelMovement()O=
self.MovementSerial ah,ak,al=self:Character()if not al then return false end P=(
al.Position-ab).Magnitude end local U=ae ae=ae or self.Config.tween*10 self.
Moving,self.FlightHumanoid=true,ak for V in pairs(self:CharacterParts(ah))do if
V.Parent then if self.Collision[V]==nil then self.Collision[V]=V.CanCollide end
V.CanCollide=false end end al.AssemblyLinearVelocity,al.AssemblyAngularVelocity=
Vector3.zero,Vector3.zero ak:ChangeState(Enum.HumanoidStateType.Physics)local V=
Instance.new('Attachment')V.Name='BubbleHopMovement'V.Parent=al local W=Instance
.new('AlignPosition')W.Mode=Enum.PositionAlignmentMode.OneAttachment W.
Attachment0,W.Position=V,ab W.MaxForce,W.MaxVelocity,W.Responsiveness=math.huge,
ae,20 W.Parent=al local X=Instance.new('AlignOrientation')X.Mode=Enum.
OrientationAlignmentMode.OneAttachment local Y=Vector3.new(ab.X-al.Position.X,0,
ab.Z-al.Position.Z)local Z=Y.Magnitude>1 and CFrame.lookAt(Vector3.zero,Y.Unit)
or al.CFrame.Rotation X.Attachment0,X.CFrame=V,Z X.MaxTorque,X.Responsiveness,X.
RigidityEnabled=math.huge,20,true X.Parent=al self.MovementObjects={W,X,V}self.
Moving=true local _=os.clock()+30 local am=math.min(_,os.clock()+P/ae+3)while
self:IsRunning(ac)and self.MovementSerial==O and al.Parent and ak.Health>0 and(
al.Position-ab).Magnitude>2 and os.clock()<am and(not af or not af())do local an
=U or self.Config.tween*10 if W.MaxVelocity~=an then W.MaxVelocity=an am=math.
min(_,os.clock()+(al.Position-ab).Magnitude/an+3)end al.AssemblyAngularVelocity=
Vector3.zero task.wait(0.05)end local an=self:IsRunning(ac)and self.
MovementSerial==O and al.Parent~=nil and ak.Health>0 and(al.Position-ab).
Magnitude<=5 and(not af or not af())if self.MovementSerial==O then self:
CancelMovement()end return an end function x:BossAlive(ab,ac)local ad,ae,af=self
:Character()return self:IsRunning(ac)and ad==ab and ae~=nil and af~=nil end
function x:WalkBossPoint(ab,ac,ad,ae,af,ag,ah)ae=ae or select(1,self:Character()
)if not self:BossAlive(ae,ac)then return false end if not ag or self.Moving or
self.MovementObjects then self:CancelMovement()else self.MovementSerial=(self.
MovementSerial or 0)+1 end local ak=self.MovementSerial local al,am,an=self:
Character()local O,P,Q=os.clock(),an.Position,0 local T=math.max(8,(an.Position-
ab).Magnitude/math.max(16,am.WalkSpeed)+4)local U,V=false,1/60 while self:
BossAlive(ae,ac)and self.MovementSerial==ak and os.clock()-O<T do if af and af()
then break end if ah and not ah.Parent then U=true break end local W=Vector3.
new(ab.X-an.Position.X,0,ab.Z-an.Position.Z)local X=W.Magnitude if X<(ad or 8)
then U=true break end local Y=W.Unit if ah then local Z=am.WalkSpeed*V*2 if Z>X
then Y=Vector3.new(W.X/Z,0,W.Z/Z)end end am:Move(Y,false)local Z=d.RunService.
PreRender:Wait()V=math.clamp(tonumber(Z)or 1/60,1/60,0.15)if os.clock()-O>0.2
and(an.Position-P).Magnitude<0.1 then Q+=tonumber(Z)or 1/60 if Q>0.1 then break
end else P,Q=an.Position,0 end end if self.MovementSerial==ak and(not ag or not
U)then am:Move(Vector3.zero,false)local W=an.AssemblyLinearVelocity an.
AssemblyLinearVelocity=Vector3.new(0,W.Y,0)end return U and self:BossAlive(ae,ac
)end function x:BossPause(ab,ac,ad,ae)local af=os.clock()+ab while self:
BossAlive(ad,ac)and os.clock()<af do if ae and ae()then return false end d.
RunService.Heartbeat:Wait()end return self:BossAlive(ad,ac)end function x:
BuffStart(ab)return pcall(function()self.BuffTile=self.BuffTile or require(g.Gui
.TileDisplay.BuffTile)return self.BuffTile.GetBuffInfo(ab)end)end function x:
BabyLoveFresh()local ab,ac=self:BuffStart('Baby Love')return ab and n.babyFresh(
ac,os.time())end function x:AcquireBabyLove(ab,ac,ad,ae)if not self.Config.
babylove or self:BabyLoveFresh()then return true end local af=self.SubTask self.
SubTask='babylove'local ag,ah=pcall(self.FetchBabyLove,self,ab,ac,ad,ae)if self.
SubTask=='babylove'then self.SubTask=af end if not ag then error(ah,0)end return
ah end function x:FetchBabyLove(ab,ac,ad,ae)local af=workspace:FindFirstChild(
'FlowerZones')local ag=af and af:FindFirstChild(ac)if not ag or not self:
GoToField(ag,ad)then return false end local ah=os.clock()+120 while self:
BossAlive(ae,ad)and os.clock()<ah do if self:BabyLoveFresh()then return true end
self:SetStatus('Getting Baby Love for '..ab)self:AtlasFarmStep(ag,ad,{character=
ae,priorityIcon='1472256444'})end self:SetStatus(
'Baby Love unavailable; boss postponed')return false end function x:OwnHive()
local ab=workspace:FindFirstChild('HivePlatforms')for ac,ad in ipairs(ab and ab:
GetChildren()or{})do local ae=ad:FindFirstChild('PlayerRef')if ae and ae.Value==
e then return ad end end return nil end function x:FreeHives(ab)local ac=
workspace:FindFirstChild('HivePlatforms')local ad,ae,af=self:Character()local 
function flat(ag,ah)return Vector3.new(ag.X-ah.X,0,ag.Z-ah.Z).Magnitude end
local ag={}for ah,ak in ipairs(ac and ac:GetChildren()or{})do local al,am=ak:
FindFirstChild('PlayerRef'),ak:FindFirstChild('Hive')local an=ak:FindFirstChild(
'Platform')local O=am and am.Value and am.Value:FindFirstChild('HiveID')if al
and not al.Value and an and O then local P=(af and flat(af.Position,an.Position)
or 0)+(ab and flat(an.Position,ab)or 0)ag[#ag+1]={platform=an,id=O,owner=al,cost
=P}end end table.sort(ag,function(ah,ak)return ah.cost<ak.cost end)return ag end
function x:ClaimHive(ab,ac)if self:OwnHive()then return true end self:SetStatus(
'Claiming hive')local ae=self.Config.movement=='Walk'for af=1,3 do for ag,ah in
ipairs(self:FreeHives(ac))do if not self:IsRunning(ab)then return false end
local ak,al=ah.platform,ah.id if not ah.owner.Value then if self:MoveTo(ak.
Position+Vector3.new(0,5,0),ab,not ae,nil,nil,ae)and self:CloseTo(ak.Position,25
)then for am=1,3 do if not self:IsRunning(ab)then return false end self:Remote(
'ClaimHive',al.Value)task.wait(0.3)if self:OwnHive()then return true end end end
end end task.wait(0.5)end return self:OwnHive()~=nil end function x:MonsterLevel
(ab)local ac=ab and ab:FindFirstChild('Level')return ac and tonumber(ac.Value)or
tonumber(ab and ab.Name:match('%d+'))or 0 end function x:FindMonster(ab,ac)local
ae=workspace:FindFirstChild('Monsters')for af,ag in ipairs(ae and ae:
GetChildren()or{})do local ah=ag:FindFirstChildOfClass('Humanoid')if ag.Name:
find(ab,1,true)and(ah and ah.Health>0 or not ah and not ac)and self:Position(ag)
then return ag end end return nil end function x:FindViciousThorn(ab)local ac=
workspace:FindFirstChild('Particles')local ae=ac and ac:FindFirstChild('WTs')for
af,ag in ipairs(ae and ae:GetChildren()or{})do if ag.Name=='WaitingThorn'and ag:
IsA('BasePart')then local ah=self.ViciousThornRetry and self.ViciousThornRetry[
ag]local ak=self:Field(ag.Position)if self:FieldAllowed(ak)and(not ab or ak==ab)
then if ab or not ah or os.clock()>=ah then return ag,ak end end end end return
nil end function x:FindVicious(ab,ac)local ae=workspace:FindFirstChild(
'Monsters')local af,ag,ah,ak for al,am in ipairs(ae and ae:GetChildren()or{})do
if am.Name:find('Vicious Bee',1,true)and not self.Completed[am]then local an=am:
FindFirstChildOfClass('Humanoid')local O,P=am.Name:find('Gifted',1,true)~=nil,
self:MonsterLevel(am)local Q=self:Field(self:Position(am),true)if an and an.
Health>0 and self:FieldAllowed(Q)and(not ab or Q==ab)and(ac or n.vicAllowed(self
.Config,P,O))and(not af or(O and not ak)or(O==ak and P>ah))then af,ag,ah,ak=am,Q
,P,O end end end if ab or self.Config.giftedonly then return af,ag,ah,ak end
local al,am=self:FindViciousThorn(ag)return af,ag or am,ah,ak,al end function x:
DestroyPlatform()if self.Platform then self.Platform:Destroy()self.Platform=nil
end end function x:CreatePlatform(ab,ac,ae)self:DestroyPlatform()local af=
Instance.new('Part')af.Name='BubbleHopPlatform'af.Anchored,af.CanCollide,af.
Transparency=true,true,1 af.Size=Vector3.new(ab.Size.X+20,1,ab.Size.Z+20)af.
Position=ae or ab.Position+Vector3.new(0,ac or 20,0)af.Parent=workspace self.
Platform=af return af end function x:Webhook(ab)local ac=discordWebhook(self.
Config.hook)if not ac or ac==''then return false end ab.username='BubbleHop'ab.
allowed_mentions=ab.allowed_mentions or{parse={}}ab.avatar_url=
'https://dashboard.bubblevichop.party/icon.png'local ae=self:Request({Url=ac,
Method='POST',Headers={['Content-Type']='application/json'},Body=h:JSONEncode(ab
)})return ae~=nil and ae.StatusCode>=200 and ae.StatusCode<300 end function x:
RecordLoot(ab,ac)local ae=self.Stats.s.loot[ab]if type(ae)~='table'then ae={}
self.Stats.s.loot[ab]=ae end local af={}for ag,ah in pairs(self:Inventory(true))
do local ak=type(ah)=='number'and math.max(0,ah-(tonumber(ac[ag])or 0))or 0 if
ak>0 then ae[ag]=n.number(ae[ag],0,0)+ak af[ag]=ak end end self.RecentLoot=self.
RecentLoot or{}self.RecentLoot[ab]=af return af end function x:ReportEmbed(ab)
local ac=self.Stats.s local ae={}for af,ag in ipairs({'Supreme','Legendary',
'Epic','Epic+','Gummy','Moon','Rare','Basic','Festive','Unknown'})do local ah=
tonumber(ac.srar[ag])or 0 if ah>0 then ae[#ae+1]=ah..' '..ag end end local af={}
for ag,ah in pairs(ac.loot)do for ak,al in pairs(ah)do local am=ak:lower():gsub(
'[^%a]','')if am~='honey'and am~='royaljelly'and am~='royaljellies'and am~=
'treat'and am~='treats'and am~='stinger'and am~='stingers'and type(al)=='number'
and al>0 then af[ak]=(af[ak]or 0)+al end end end local ag={}for ah in pairs(af)
do ag[#ag+1]=ah end table.sort(ag)local ah={{name='\u{1f41d} Vicious Bee kills',
value=('**%d** \u{b7} +%d stingers'):format(ac.kills,ac.stingers),inline=true},{
name='\u{1f32a}\u{fe0f} Windy Bees found',value=tostring(ac.windyFound or 0),
inline=true},{name='\u{1f424} Mondo Chick kills',value=tostring(ac.mondo),inline
=true},{name='\u{1f331} Sprouts farmed',value='**'..ac.sprouts..'**'..(#ae>0 and
' ('..table.concat(ae,', ')..')'or''),inline=false}}local ak,al={},0 local 
function flush()if#ak>0 then ah[#ah+1]={name=#ah==4 and'\u{1f381} Loot'or
'\u{1f381} Loot continued',value=table.concat(ak,'\n'),inline=false}ak,al={},0
end end for am,an in ipairs(ag)do local O=self.EggTypes and self.EggTypes[an]
local P=type(O)=='table'and O.DisplayName or an:gsub('(%l)(%u)','%1 %2')local Q=
math.floor(af[an])local T=P..' \u{d7} **'..Q..'**'if type(ab)=='table'then local
U=Q-math.floor(tonumber(ab[an])or 0)if U>0 then T..=' (+'..U..')'end end if al+#
T+1>1000 then flush()end ak[#ak+1],al=T,al+#T+1 end flush()if#ah==4 then ah[5]={
name='\u{1f381} Loot',value='No items collected yet.',inline=false}end return{
title='\u{1f4ca} Hourly Farming Report',description='**'..e.Name..
'** \u{b7} Farming since <t:'..ac.start..':t>',color=7241983,fields=ah,footer={
text=type(ab)=='table'and
'BubbleHop \u{2022} Session totals \u{2022} (+) gained since the last hourly report'
or'BubbleHop \u{2022} Totals since this farming session began'},timestamp=os.
date('!%Y-%m-%dT%H:%M:%SZ')},af end function x:Event(ab,ac,ae)if self.Config.
nobackend then if self.RecentLoot then self.RecentLoot[ab]=nil end self:Save()
return end ae=ae or{}local af={id=h:GenerateGUID(false),sid=self.Stats.s.id,job=
self.Job,k=ab,at=os.time(),items=self.RecentLoot and self.RecentLoot[ab]or{},
gift=ae.Gifted==true,lvl=tonumber(ae.Level)or 0,n=ab=='wnd'and math.max(1,
tonumber(ae.Levels)or 1)or 1,r=ab=='spr'and type(ae.Rarity)=='string'and ae.
Rarity or nil}if self.RecentLoot then self.RecentLoot[ab]=nil end table.insert(
self.Dashboard.events,af)while#self.Dashboard.events>50 do table.remove(self.
Dashboard.events,1)end self:Write(self.Prefix..'.events.json',self.Dashboard.
events)self:Save()end function x:Report(ab)if self.ReportInFlight or self.Config
.hook==''then return false end local ac,ae=os.time(),self.Stats.s local af=self.
Stats.hourly if type(af)~='table'or af.sid~=ae.id or type(af.at)~='number'or af.
at>ac then self.Stats.hourly={at=ac,sid=ae.id}self:Save()af=self.Stats.hourly if
ab then return false end end if ab and(ac-af.at<3600 or ac<(self.
NextReportAttempt or 0))then return false end if ab then self.NextReportAttempt=
ac+30 end local ag,ah=self:ReportEmbed(af.loot)local ak={embeds={ag},
allowed_mentions={parse={}}}local al=tostring(self.Config.uid or''):match(
'^%s*(%d+)%s*$')if ab and al and#al>=15 and#al<=22 then ak.content='<@'..al..'>'
ak.allowed_mentions.users={al}end self.ReportInFlight=true local am,an=pcall(
self.Webhook,self,ak)self.ReportInFlight=false if am and an then if ab then af.
at,af.loot=ac,ah end self:Save()end self:Log(am and an and(ab and
'Hourly report sent'or'Report sent')or'Report failed')return am and an or false
end function x:ViciousPosition(ab,ac,ae,af)local ag=self:Hazards(nil,af)local ah
,ak local al=not self:SafePosition(ae.Position,nil,ag)for am=0,8 do local an=am*
math.pi/4 local O=am==0 and 0 or 20 local P=Vector3.new(ab.X+math.cos(an)*O,ac.
Position.Y+3,ab.Z+math.sin(an)*O)local Q=ac.CFrame:PointToObjectSpace(P)if math.
abs(Q.X)<ac.Size.X/2-2 and math.abs(Q.Z)<ac.Size.Z/2-2 and self:SafePosition(P,
nil,ag)and(al or self:FieldPathSafe(ae.Position,P,ag))then if am==0 then return
P end local T=(ae.Position-P).Magnitude if not ak or T<ak then ah,ak=P,T end end
end return ah end local ab,ac,ae=1.05,0.5,3 function x:ViciousSpikes()local af=
os.clock()if af<(self.NextViciousSpikeScan or 0)then return self.
ViciousSpikeHazards end self.NextViciousSpikeScan=af+0.05 local ag=self.
ViciousSpikePositions or{}self.ViciousSpikePositions=ag local ah=workspace:
FindFirstChild('Particles')for ak,al in ipairs(ah and ah:GetChildren()or{})do if
al.Name=='WarningDisk'and al:IsA('BasePart')and math.abs(al.Size.X-10)<0.01 then
local am=ag[al]if not am then am={position=al.Position,radius=al.Size.X/2+ae,
first=al.Transparency,seen=af}ag[al]=am end am.firesAt=af+n.spikeFiresIn(al.
Transparency,am.first,am.seen,af)am.expires=am.firesAt+ac end end local ak={}for
al,am in pairs(ag)do if al.Parent==nil and not am.gone then am.gone=true am.
expires=math.min(am.expires,af+ac)end if af>=am.expires then ag[al]=nil elseif
af>=am.firesAt-ab or am.gone then ak[#ak+1]=am end end self.ViciousSpikeHazards=
ak return ak end local af={['1442700745']=true,['1629649299']=true}local ag=14
function x:ApproachViciousField(ah,ak,al)local am,an,O=self:Character()if not O
then return false end if self:Field(O.Position)==ah and math.abs(O.Position.Y-ah
.Position.Y)<12 then return true end local P=self:Hazards()for Q,T in ipairs(
self:ViciousSpikes())do P[#P+1]=T end local Q,T if al then for U=0,7 do local V=
U*math.pi/4 local W=Vector3.new(al.X+math.cos(V)*ag,ah.Position.Y+3,al.Z+math.
sin(V)*ag)local X=ah.CFrame:PointToObjectSpace(W)local Y=(W-O.Position).
Magnitude if math.abs(X.X)<=ah.Size.X/2-3 and math.abs(X.Z)<=ah.Size.Z/2-3 and(
not T or Y<T)and self:SafePosition(W,nil,P)then Q,T=W,Y end end end for U,V in
ipairs(Q==nil and self:BossFieldPoints(ah)or{})do local W=(V-(al or O.Position))
.Magnitude if(not T or W<T)and self:SafePosition(V,nil,P)then Q,T=V,W end end
return Q~=nil and self:MoveTo(Q,ak,false,nil,function()return not self:
SafePosition(Q,nil,self:ViciousSpikes())end)end function x:ViciousWalkStep(ah,ak
,al,an,O,P,Q,T)local U=O.Health/math.max(O.MaxHealth,1)local V=T and 0.65 or
0.45 Q=U<(Q and(T and 0.85 or 0.7)or V)self:AtlasFarmStep(ah,ak,{avoid=self.
ViciousSpikes,avoidRadius=Q and 23 or(T and 15 or 13),origin=Vector3.new(P.X,ah.
Position.Y,P.Z),range=Q and 42 or 30,combatIcons=af,priorityIcon='2319083910',
recovering=Q,skipFieldApproach=true,interrupt=function()return not al.Parent or
an.Health<=0 or(not Q and O.Health/math.max(O.MaxHealth,1)<V)end})return Q end
local ah=600 function x:OilRemaining()local ak,al=self:BuffStart('Oil')if not ak
then return nil end if type(al)~='number'then return 0 end return math.max(0,ah-
(os.time()-al))end function x:UseOil(ak)if not self.Config.autooil or self.
Config.oiltasks[ak]~=true then return false end local al=os.clock()if al<(self.
NextOilCheck or 0)then return false end self.NextOilCheck=al+1 if(tonumber(self:
Inventory().Oil)or 0)<1 or self:OilRemaining()~=0 then return false end self.
NextOilCheck=al+10 return self:Remote('PlayerActivesCommand',{Name='Oil'})and
true or false end function x:ViciousTargetsMe(ak,al)local an=ak:FindFirstChild(
'Target')if not an or not an:IsA('ObjectValue')then return nil end local O=an.
Value if O==nil then return false end if O==e or O==al then return true end
local P,Q=pcall(function()return al~=nil and O:IsDescendantOf(al)end)return P
and Q==true end local ak,al=3,20 function x:EngageVicious(an,O,P,Q)local T,U,V=
self:Character()if not V then return false end local W=Vector3.new(V.Position.X-
O.X,0,V.Position.Z-O.Z)if W.Magnitude<=al then return false end local X=self:
Hazards(nil,an)for Y,Z in ipairs(self:ViciousSpikes())do X[#X+1]=Z end local Y=
math.atan2(W.Z,W.X)for Z=0,7 do local _=Y+(Z%2==0 and 1 or-1)*math.ceil(Z/2)*
math.pi/4 local ao=Vector3.new(O.X+math.cos(_)*ag,V.Position.Y,O.Z+math.sin(_)*
ag)if self:SafePosition(ao,nil,X)and self:FieldPathSafe(V.Position,ao,X)then
self:WalkBossPoint(ao,P,3,Q,function()return not an.Parent or self:
ViciousTargetsMe(an,Q)==true or not self:FieldPathSafe(V.Position,ao,self:
ViciousSpikes())end)return true end end return false end local an=4 local ao=
0.35 local O=0.8 local P=15 local Q=4 local U=1800 function x:ReconcileStingers(
)local V=self.Stats local W=os.clock()>=(self.NextFreshStingers or 0)if W then
self.NextFreshStingers=os.clock()+30 end local X=tonumber(self:Inventory(W).
Stinger)if not X then return end local Y,Z=tonumber(V.stingerSeen),tonumber(V.
stingerLateUntil)if Z and os.time()>Z then V.stingerLateUntil,V.stingerLateKills
,Z=nil,nil,nil end if Y and Z and X>Y then local _=X-Y V.tstingers=n.number(V.
tstingers,0,0)+_ V.s.stingers=n.number(V.s.stingers,0,0)+_ V.stingerLateKills=
math.max(0,n.number(V.stingerLateKills,1,0)-1)if V.stingerLateKills==0 then V.
stingerLateUntil=nil end self:Log((
'+%d Stingers from an earlier Vicious kill arrived late'):format(_))end V.
stingerSeen=X end function x:ReachVicious(V,W,X,Y,Z,_,ap)if self.Config.
giftedonly then if not V or Y~=true then return nil end _=nil end self:
SetStatus((ap and'Going to Vicious Bee at 'or'Flying to Vicious Bee at ')..W.
Name)local aq=_ and _.Parent and self:Position(_)local ar=aq and aq+Vector3.new(
0,2,0)or self:Position(V)if ap and aq then ar=aq+Vector3.new(0,0,5)end if not ar
then return nil end local as if ap and V then as=self:ApproachViciousField(W,Z,
self:Position(V))else as=self:MoveTo(ar,Z,not ap)end if not as and not(ap and
not V and _ and not _.Parent)then return nil end if V then return V,X,Y end self
:SetStatus('Waiting for Vicious Bee to spawn')local at=os.clock()+5 while self:
IsRunning(Z)do local au,av,aw,ax=self:FindVicious(W,true)V,X,Y=au,aw,ax if V or
os.clock()>=at then break end task.wait(0.05)end self.ViciousThornRetry=self.
ViciousThornRetry or{}if not V then self.ViciousThornRetry[_]=os.clock()+8
return nil end if not n.vicAllowed(self.Config,X,Y)then self.Completed[V]=true
self.ViciousThornRetry[_]=os.clock()+600 self:SetStatus((
'Skipped a level %d%s Vicious Bee (outside your filters)'):format(X or 0,Y and
' gifted'or''))return nil end return V,X,Y end function x:FinishVicious(ap,aq,ar
,as,at,au)self:SetStatus('Waiting for stingers')local av=os.clock()local aw=au.
startStingers local ax=os.clock()+(au.seenTarget and Q or P)while self:
IsRunning(at)and os.clock()<ax and(tonumber(self:Inventory(true).Stinger)or 0)<=
aw do task.wait(0.5)end if not self:IsRunning(at)then return false end local V=
tonumber(self:Inventory(true).Stinger)or 0 local W=math.max(0,V-aw)self.
Completed[ap]=true if W>0 then self.Stats.stingerSeen=V elseif au.seenTarget or
not au.knowsTarget then self.Stats.stingerSeen=aw self.Stats.stingerLateUntil=os
.time()+U self.Stats.stingerLateKills=n.number(self.Stats.stingerLateKills,0,0)+
1 self:Log(
[[Vic killed; the game has not shown its Stingers yet, they are counted when they arrive]]
)else self:SetStatus('Vic disappeared without confirmed stinger reward')return
false end self.Stats.tkills+=1 self.Stats.tstingers+=W self.Stats.s.kills+=1
self.Stats.s.stingers+=W if as then self.Stats.s.gifted+=1 self.Stats.tgifted=n.
number(self.Stats.tgifted,0,0)+1 end self:RecordLoot('vic',au.before)self.
ViciousStages={at=os.clock(),walk=au.started-au.walkStarted,fight=av-au.started,
reward=os.clock()-av}self:SetStatus(W>0 and'Vic killed (+'..W..' stingers)'or
'Vic killed (stingers not shown by the game yet)')self:Event('vic',(as and
'Gifted 'or'')..'Vicious Bee defeated',{Level=ar,Gifted=as,Field=aq.Name,
Stingers=W>0 and W or'arriving late',['Session kills']=self.Stats.s.kills})
return true end function x:FightVicious(ap,aq,ar,as,at,au)local av=os.clock()if
not self:ClaimHive(at,aq.Position)then self:SetStatus('No hive available')return
false end self:ReconcileStingers()local aw=table.clone(self:Inventory(true))
local ax=tonumber(aw.Stinger)or 0 local V=self.Config.viciousmethod=='Walk'ap,ar
,as=self:ReachVicious(ap,aq,ar,as,at,au,V)if not ap then return false end local
W=ap:FindFirstChildOfClass('Humanoid')if not W or not self:IsRunning(at)then
return false end local X=not V and self:CreatePlatform(aq,20)self:SetStatus((V
and'Fighting vic on foot at 'or'Attacking vic at ')..aq.Name)local Y,Z=os.clock(
),os.clock()local _=as==true or(tonumber(ar)or 0)>=9 local ay,az,aA=false,os.
clock(),false local aB,aC=false,false local aD,aE=false,false while self:
IsRunning(at)and ap.Parent and W.Health>0 and os.clock()-Y<480 do local aF,aG,aH
=self:Character()if not aH then self:SetStatus(
'Respawning and returning to the vic')if not self:WaitCharacter(at)then break
end az=os.clock()if V and not self:ApproachViciousField(aq,at,self:Position(ap))
then break end continue end local aI=self:Position(ap)if not aI then break end
if os.clock()-Z>=2 then Z=os.clock()if not self:OwnHive()and self:ClaimHive(at,
aq.Position)then continue end end self:UseOil('Vicious Bee')local aJ=select(1,
self:Character())local aK=self:ViciousTargetsMe(ap,aJ)if aK~=false then az=os.
clock()end aD,aE=aD or aK==true,aE or aK~=nil if V and aK==false and not ay and
os.clock()-az>=ak and aG.Health/math.max(aG.MaxHealth,1)>=(_ and 0.65 or 0.45)
then if not aA then aA=true self:Log(
[[The Vicious Bee is out of reach; walking up to it so the fight pays Stingers]]
)end if self:EngageVicious(ap,aI,at,aJ)then continue end elseif aK then aA=false
end if not V then local aL=not aC or aG.Health/math.max(aG.MaxHealth,1)>=O if aK
==false and os.clock()-az>=an and aL and self.Config.vicstayup~=true then self:
Log(
[[The Vicious Bee is fighting someone else; finishing it on foot so it pays Stingers]]
)self:SetStatus('Fighting vic on foot at '..aq.Name)self:DestroyPlatform()V,X,aB
,aC=true,nil,true,false az=os.clock()if not self:ApproachViciousField(aq,at,self
:Position(ap))then break end continue end end if V and aB and aG.Health/math.
max(aG.MaxHealth,1)<ao then self:Log(
'Low health; back up on the platform until it recovers')self:SetStatus(
'Attacking vic at '..aq.Name)V,aC,ay=false,true,false X=self:CreatePlatform(aq,
20)continue end if V then ay=self:ViciousWalkStep(aq,at,ap,W,aG,aI,ay,_)else
local aL=self:ViciousPosition(aI,X,aH,ap)if math.abs(aH.Position.Y-(X.Position.Y
+3))>5 then self:MoveTo(aL or Vector3.new(aI.X,X.Position.Y+3,aI.Z),at,true)else
aG:MoveTo(aL or aH.Position)end task.wait(0.12)end end self:DestroyPlatform()if
not self:IsRunning(at)then return false end local aF=not ap.Parent or W.Health<=
0 or not self:Position(ap)if not aF then self:SetStatus('Vic fight timed out')
return false end return self:FinishVicious(ap,aq,ar,as,at,{before=aw,
startStingers=ax,seenTarget=aD,knowsTarget=aE,started=Y,walkStarted=av})end
function x:PollenStats()local ap=e:FindFirstChild('CoreStats')return ap and ap:
FindFirstChild('Pollen'),ap and ap:FindFirstChild('Capacity')end function x:
PollenFull()local ap,aq=self:PollenStats()return ap~=nil and aq~=nil and aq.
Value>0 and ap.Value>=aq.Value end function x:Dig()local ap=self.DiggingSprout
if not ap or not ap.object.Parent or os.clock()-(self.LastDig or 0)<self.Config.
clickrate or self.Converting or self:PollenFull()then return end local aq,ar=
self:Character()if not aq then return end self.LastDig=os.clock()if not self.
CollectorRun and os.clock()>=(self.CollectorRetryAt or 0)then local as,at=pcall(
function()return require(g.Collectors.LocalCollect).Run end)self.CollectorRun=as
and type(at)=='function'and at or nil self.CollectorRetryAt=os.clock()+30 end if
self.CollectorRun and pcall(self.CollectorRun)then return end local as=aq:
FindFirstChildOfClass('Tool')if not as then local at=e:FindFirstChildOfClass(
'Backpack')as=at and at:FindFirstChildOfClass('Tool')if as then ar:EquipTool(as)
end end local at=as and as:FindFirstChild('ClickEvent')if as and type(as.
Activate)=='function'and pcall(as.Activate,as)then return elseif at and at:IsA(
'RemoteEvent')and pcall(at.FireServer,at)then return end self:Remote(
'ToolCollect')end function x:GoToField(ap,aq,ar)local as,at,au=self:Character()
if not au then return self:WaitCharacter(aq)~=nil and self:GoToField(ap,aq,ar)
end if self:Field(au.Position)==ap and math.abs(au.Position.Y-ap.Position.Y)<12
then return true end return self:MoveTo(ap.Position+Vector3.new(0,3,0),aq,nil,
nil,ar)end local ap={['Basic Sprinkler']=1,['Silver Soakers']=2,[
'Golden Gushers']=3,['Diamond Drenchers']=4,['The Supreme Saturator']=1}local aq
=6 function x:SprinklerSpots(ar,at)local au={ar.Position+Vector3.new(0,3,0)}for
av=2,at do local aw=(av-2)*math.pi*2/(at-1)au[av]=ar.Position+Vector3.new(math.
cos(aw)*aq,3,math.sin(aw)*aq)end return au end function x:PlaceSprinklers(ar,at,
au)if self.SprinklerField==ar then return end local av=self:Cache().
EquippedSprinkler if type(av)~='string'or av==''or av=='None'then return end
self:SetStatus('Placing sprinkler at the centre of '..ar.Name)local aw=0 for ax,
ay in ipairs(self:SprinklerSpots(ar,ap[av]or 1))do if not self:IsRunning(at)or(
au and au())or not self:GoToField(ar,at)then break end self:MoveTo(ay,at,true,
nil,au)local az,aA,aB=self:Character()local aC=aB and Vector3.new(aB.Position.X-
ay.X,0,aB.Position.Z-ay.Z).Magnitude if aC and aC<=8 and self:Field(aB.Position)
==ar and not(au and au())then self:Remote('PlayerActivesCommand',{Name=
'Sprinkler Builder'})aw+=1 task.wait(0.5)end end if aw>0 then self.
SprinklerField=ar end end function x:StopConversion()local ar=self.
ConversionStop self.ConversionStop,self.Converting=nil,false if ar then ar()end
end local ar=3 function x:PressHivePrompt(at,au,av)if type(keypress)~='function'
or type(keyrelease)~='function'or(self.HiveKeyPresses or 0)>=ar then return
false end local aw=e:FindFirstChildOfClass('PlayerGui')for ax,ay in ipairs(aw
and aw:GetDescendants()or{})do if(ay:IsA('TextLabel')or ay:IsA('TextButton'))and
ay.Text=='Make Honey'then local aA=ay while aA and aA~=aw do if(aA:IsA(
'GuiObject')and not aA.Visible)or(aA:IsA('LayerCollector')and not aA.Enabled)
then break end aA=aA.Parent end if aA==aw and at.Value==au and not av()and not d
.UserInputService:GetFocusedTextBox()then local aB=0x45 local aC=pcall(keypress,
aB)task.delay(0.06,function()pcall(keyrelease,aB)end)if aC then self.
HiveKeyPresses=(self.HiveKeyPresses or 0)+1 self.Stats.s.hivekeys=n.number(self.
Stats.s.hivekeys,0,0)+1 self:Log((
'Pressed E on the Make Honey prompt (%d of %d for this bag)'):format(self.
HiveKeyPresses,ar))end return aC end end end return false end function x:
StartHiveConversion(at,au,av,aw,ax,ay)if av.Value~='Idle'then return true end
local function waitForStart()local aA=os.clock()+3 while av.Value=='Idle'and ax.
Value>0 and not ay()and os.clock()<aA do task.wait(0.1)end return av.Value~=
'Idle'or ax.Value<=0 end local aA,aB=pcall(function()return require(g.
Activatables.Hives).ButtonEffect end)if ay()then return false end if av.Value~=
'Idle'then return true end local aC=aA and type(aB)=='function'and pcall(aB,e,aw
)and waitForStart()if aC then if self.Converting and av.Value~='Idle'then self.
ConversionStop=function()if at.Value==au and av.Value=='ProducingHoney'and ax.
Value>0 then pcall(aB,e,aw)end end end return true end if ay()or av.Value~=
'Idle'or ax.Value<=0 then return not ay()and(av.Value~='Idle'or ax.Value<=0)end
return self:PressHivePrompt(at,au,ay)and waitForStart()end function x:ReachHive(
at,au,av)local function inRange()local aw,ax,ay=self:Character()return ay and ay
.Position.Y>=at.Y-2 and(ay.Position-at).Magnitude<=9 end if not inRange()then
self:MoveTo(at+Vector3.new(0,2,6),au,false,nil,av)end return self:IsRunning(au)
and not(av and av())and inRange()==true end local at=150 function x:ResetToHive(
au,av)local ax,ay,aA=self:Character()if not aA or(aA.Position-au).Magnitude<at
then return false end return self:ResetCharacter(av,'Resetting to the hive')end
function x:ResetCharacter(au,av)local ay,aA=self:Character()if not aA then
return false end self:CancelMovement()self:SetStatus(av)self.ResetToHiveAt=os.
clock()aA.Health=0 local aB=os.clock()+20 while self:IsRunning(au)and os.clock()
<aB do local aC=self:Character()if aC and aC~=ay then return true end task.wait(
0.25)end return false end local au=15 local av=480 local ay=30 function x:
WaitHoneyConversion(aA,aB,aC,aD)self:SetStatus('Converting honey')local aE,aF,aG
,aH=os.clock(),os.clock(),aB.Value,aB.Value while not aC()and aB.Value>0 and aA.
Value~='Idle'do local aI=os.clock()if aB.Value<aG then aF,aG=aI,aB.Value end if
aI-aF>=au or aI-aE>=av then break end if aD and aD()then local aJ=(aH-aB.Value)/
math.max(aI-aE,0.25)if aJ<=0 or aB.Value/aJ>ay then return false end end task.
wait(0.25)end return true end function x:Convert(aA,aB)local function cancelled(
)return not self:IsRunning(aA)or(aB and aB())end if cancelled()then return false
end local aC,aD=self:PollenStats()if not aD or not aC or aD.Value<=0 then return
false end if aC.Value<=0 then self.ConversionPending,self.ConversionRetry,self.
HiveKeyPresses=nil,nil,nil return false end if not self.ConversionPending and aC
.Value<aD.Value then return false end self.ConversionPending=true if self.
ConversionRetry and os.clock()<self.ConversionRetry.at then return false end
self.DiggingSprout=nil local function postpone(aE)if not cancelled()then self.
ConversionRetry={at=os.clock()+10,reason=aE}self:Log((
'Honey conversion %s; retrying in 10 s'):format(aE))end return false end local
aE,aF=e:FindFirstChild('Honeycomb'),e:FindFirstChild('SpawnPos')local aG=aE and
aE.Value local aH,aI=aG and aG:FindFirstChild('Phase'),aG and aG:FindFirstChild(
'Platform')aI=aI and aI.Value if not aH or not aI or not aF then return
postpone('could not find the claimed hive')end if self.Config.resetconvert then
self:ResetToHive(aF.Value.Position,aA)if cancelled()then return false end end
self:SetStatus('Returning to hive')if not self:ReachHive(aF.Value.Position,aA,aB
)or cancelled()then return postpone('could not reach the hive')end if aC.Value<=
0 then self.ConversionPending,self.ConversionRetry,self.HiveKeyPresses=nil,nil,
nil return true end self.Converting=true if not self:StartHiveConversion(aE,aG,
aH,aI,aC,cancelled)then self:StopConversion()return postpone(
'did not start at the hive')end local aJ=function()return not self:IsRunning(aA)
end local aK=self:WaitHoneyConversion(aH,aC,aJ,aB)self:StopConversion()if aJ()or
(not aK and aC.Value>0)then return false end if aC.Value>0 then return postpone(
'stopped with pollen still in the bag')end self.ConversionPending,self.
ConversionRetry,self.HiveKeyPresses=nil,nil,nil return true end function x:
TokenIcon(aA)local aB=aA:FindFirstChildWhichIsA('Decal')return aB and aB.Texture
:match('%d+')or''end function x:Hazards(aA,aB)local aC={}local aD=workspace:
FindFirstChild('Monsters')for aE,aF in ipairs(aD and aD:GetChildren()or{})do if
aF==aB then continue end local aG=self:Position(aF)local aH=aF:
FindFirstChildOfClass('Humanoid')if aG and aH and aH.Health>0 then local aI=aF.
Name:find('Mondo',1,true)and 35 or aA or 13 for aJ,aK in ipairs(self.Config.
dangermobs)do if type(aK)=='string'and aF.Name:find(aK,1,true)then aI=math.max(
aI,40)end end aC[#aC+1]={position=aG,radius=aI}end end return aC end function x:
SafePosition(aA,aB,aC)for aD,aE in ipairs(aC or self:Hazards(aB))do local aF=aE.
position if Vector3.new(aF.X-aA.X,0,aF.Z-aA.Z).Magnitude<aE.radius then return
false end end return true end function x:ObserveTokenPickup(aA,aB,aC)self.
CountedTokens=self.CountedTokens or{}if self.CountedTokens[aA]then return false
end self.CountedTokens[aA]=true local aD=aA.Parent and aA.Position.Y local 
function confirm()local aE=not aA.Parent or(aD and aA.Position.Y-aD>1)if aE and
self:IsRunning(aB)then self.Stats.s.tokens+=1 if self.TokenPickupFailures then
self.TokenPickupFailures[aA]=nil end else self.CountedTokens[aA]=nil if aC and
self:IsRunning(aB)then self.TokenPickupFailures=self.TokenPickupFailures or{}
local aF=os.clock()local aG=self.TokenPickupFailures[aA]if not aG or aF-aG.last>
60 then aG={count=0,first=aF}self.TokenPickupFailures[aA]=aG end aG.count+=1 aG.
last=aF if aG.count>=3 and aF-aG.first>=6 then aG.untilAt=aF+60 end end end end
if not aA.Parent then confirm()return true end task.delay(0.15,confirm)return
false end function x:FieldPathSafe(aA,aB,aC)for aD,aE in ipairs(aC)do if not n.
bossPathClear(aA,aB,aE.position,aE.radius)then return false end end return true
end function x:WalkFieldPoint(aA,aB,aC,aD,aE,aF,aG,aH,aI)local aJ=0 local aK=aE
return self:WalkBossPoint(aA,aB,aF or 2,aC,function()if aG and aG()then return
true end if os.clock()<aJ then return false end aJ=os.clock()+(aI or 0.15)local
aL,V,W=self:Character()local X=aK or(aH and aH())or self:Hazards()aK=nil return
not W or not self:FieldPathSafe(W.Position,aA,X)end,true,aD)end function x:
WalkFieldDetour(aA,aB,aC,aD,aE,aF,aG,aH,aI,aJ)local aK,V,W=self:Character()if
not W then return false end local X,Y=aA.CFrame,aA.Size local Z={}for _,aM in
ipairs(aE)do local aN=X:PointToObjectSpace(aM.position)Z[#Z+1]={aN.X,aN.Z,(aM.
radius+1.5)^2}end local aM,aN=X:PointToObjectSpace(W.Position),X:
PointToObjectSpace(aB.Position)local _=aH or 1 local aO=n.gridPath(aM.X,aM.Z,aN.
X,aN.Z,Y.X/2+_,Y.Z/2+_,function(aO,aP)for aQ,aR in ipairs(Z)do local aS,aT=aO-aR
[1],aP-aR[2]if aS*aS+aT*aT<aR[3]then return true end end return false end)if not
aO then return false end for aP,aQ in ipairs(aO)do local aR=aP==#aO local aS=aR
and aB.Position or X:PointToWorldSpace(Vector3.new(aQ[1],aN.Y,aQ[2]))if not self
:WalkFieldPoint(aS,aC,aD,aR and aB or nil,nil,aR and aF or 3,aG,aI,aJ)then
return false end end return true end function x:EscapeFieldMobs(aA,aB,aC,aD,aE,
aF,aG)local aH,aI,aJ=self:Character()if not aJ or self:SafePosition(aJ.Position,
nil,aD)then return false end local aM,aN for aO,aP in ipairs(self:
BossFieldPoints(aA))do local aQ,aR=math.huge,0 for aS,aT in ipairs(aD)do local V
=Vector3.new(aP.X-aT.position.X,0,aP.Z-aT.position.Z).Magnitude aQ=math.min(aQ,V
-aT.radius)if aG then local W=aT.position local X=aJ.Position-W local Y,Z=aP.X-
aJ.Position.X,aP.Z-aJ.Position.Z if X.X^2+X.Z^2<aT.radius^2 then if X.X*Y+X.Z*Z<
0 then aR+=100 end elseif not n.bossPathClear(aJ.Position,aP,W,aT.radius)then aR
+=100 end end end local aS=(aG and math.min(aQ,5)or aQ)-(aJ.Position-aP).
Magnitude*(aG and 0.25 or 0.05)-aR if not aN or aS>aN then aM,aN=aP,aS end end
if aM and(aM-aJ.Position).Magnitude>3 then local aO=0 self:WalkBossPoint(aM,aB,3
,aC,function()if aF and aF()then return true end local aP=os.clock()if aP<aO
then return false end aO=aP+(aG and 0.05 or 0.15)local aQ=aE and aE()or self:
Hazards()return self:SafePosition(aJ.Position,nil,aQ)end)else self:
CancelMovement()end d.RunService.Heartbeat:Wait()return true end local aA={[
'Sage green']='Basic',['Light grey metallic']='Rare',['Medium blue']='Moon',
Alder='Gummy',['New Yeller']='Epic',Gold='Epic',['Pastel blue-green']=
'Legendary',Teal='Legendary',['Lime green']='Supreme'}function x:SproutType(aB)
if aB.Name~='Sprout'or not aB:IsA('BasePart')then return nil end for aC,aD in
ipairs({'Rarity','SproutType','Type'})do local aE=aB:GetAttribute(aD)if type(aE)
=='string'and n.SproutOptions[aE]then return aE end end local aC=aA[aB.
BrickColor.Name]if aC then return aC end local aD=aB.Color if aD then if aD.R>
0.55 and aD.G>0.4 and aD.B<0.3 then return'Epic'end if aD.G>0.5 and aD.B>0.45
and aD.R<aD.G*0.8 and aD.R<aD.B*0.8 then return'Legendary'end if aD.G>0.8 and aD
.R<0.45 and aD.B<0.45 then return'Supreme'end end return'Unknown'end function x:
FindSprout()local aB=workspace:FindFirstChild('Sprouts')local aC=n.SproutRank
local aD,aE,aF,aG for aI,aJ in ipairs(aB and aB:GetChildren()or{})do local aM=
self:SproutType(aJ)if aM=='Unknown'then self.UnknownSproutColours=self.
UnknownSproutColours or{}local aN=aJ.BrickColor.Name if not self.
UnknownSproutColours[aN]then self.UnknownSproutColours[aN]=true self:Log(
'Sprout of unknown rarity, colour '..aN..' (farmed when Basic sprouts are on)')
end end local aN=aM and self:Field(aJ.Position)if aM~=nil and not self.Completed
[aJ]and self:FieldAllowed(aN,self.Config.fieldsoff)and n.sproutAllowed(self.
Config,aM)then local aO=self:SproutPollen(aJ)or math.huge if not aD or aC[aM]>aC
[aF]or aC[aM]==aC[aF]and aO<aG then aD,aE,aF,aG=aJ,aN,aM,aO end end end return
aD,aE,aF end function x:SproutAt(aB,aC)local aD=workspace:FindFirstChild(
'Sprouts')for aE,aF in ipairs(aD and aD:GetChildren()or{})do if not self.
Completed[aF]and self:SproutType(aF)==aC and(aF.Position-aB).Magnitude<12 then
return aF end end return nil end function x:SproutPollen(aB)local aC=aB and aB:
FindFirstChild('GuiPos')aC=aC and aC:FindFirstChild('Gui')local aD=aC and aC:
FindFirstChild('Frame')local aE=aD and aD:FindFirstChildWhichIsA('TextLabel')
return aE and n.parsePollen(aE.Text)or nil end local aB=15 function x:
LearnSproutDrain(aC)if not aC.pollenAt or not aC.pollen0 then return end if os.
clock()-(aC.pollenSeen or 0)<=aB then n.learnSproutRate(self.Stats,aC.pollen0,os
.clock()-aC.pollenAt)elseif aC.pollen and aC.pollenSeen then n.learnSproutRate(
self.Stats,aC.pollen0-aC.pollen,aC.pollenSeen-aC.pollenAt)end end function x:
TrackSproutPollen(aC)local aD=self:SproutPollen(aC.object)if not aD then return
nil end local aE=os.clock()if not aC.pollenAt or aD>aC.pollen0 or aE-(aC.
pollenSeen or aE)>aB then aC.pollen0,aC.pollenAt=aD,aE end aC.pollen,aC.
pollenSeen=aD,aE local aF=aE-aC.pollenAt local aG=aC.pollen0-aD if aF<15 then
return nil end if aG<=0 then return math.huge end return aD/(aG/aF)end function
x:SproutPopped(aC)if aC.object.Parent then return false end local aD=self:
SproutAt(aC.position,aC.kind)if aD then self:Log(
'The sprout was replaced in the game; still farming it')aC.object=aD return
false end return true end function x:ConfirmSproutPop(aC,aD)if aC.returning and
os.clock()-aC.started<q then self:SetStatus('Checking '..aC.kind..' sprout at '
..aC.field.Name)if not self:GoToField(aC.field,aD)then return false end local aE
=os.clock()+2 while self:IsRunning(aD)do if not self:SproutPopped(aC)then aC.
verifiedReturn=true return false end if os.clock()>=aE then break end task.wait(
0.1)end if not self:IsRunning(aD)then return false end end self:
LearnSproutDrain(aC)self.PendingSproutLoot=aC return self:FinishSproutLoot(aD)
end function x:ReserveSprout(aC,aD,aE)local aF=self.ActiveSprout if aF and aF.
object~=aC then return false end if not aF then aF={object=aC,field=aD,kind=aE,
before=table.clone(self:Inventory(true)),started=os.clock()}self.ActiveSprout=aF
end aF.position=aF.position or aC.Position return aF end function x:FarmSprout(
aC,aD,aE,aF)local aG=self:ReserveSprout(aC,aD,aE)if not aG then return false end
local function popped()local aI=self:SproutPopped(aG)aC=aG.object return aI end
if not popped()and os.clock()-aG.started>=q then self.Completed[aC]=true self.
ActiveSprout=nil self.Stats.s.sproutsGaveUp=n.number(self.Stats.s.sproutsGaveUp,
0,0)+1 self:SetStatus('Gave up on a '..aE..' sprout that did not pop in time')
return false end local aI,aJ=false,os.clock()local aM={dig=true,interrupt=popped
,noLink=true}while self:IsRunning(aF)and not popped()and os.clock()-aJ<300 and
os.clock()-aG.started<q do if(self.ConversionPending or self:PollenFull())and os
.clock()>=(self.ConversionRetry and self.ConversionRetry.at or 0)then aG.
returning,aI=true,false aG.pollenAt,aG.leaveCheck=nil,nil end if self:Convert(aF
,function()return not aG.verifiedReturn and popped()end)then aG.returning,aI=
true,false continue end if not self:IsRunning(aF)or popped()then break end if
self:PollenFull()then self.DiggingSprout=nil local aN=self.ConversionRetry self:
SetStatus('Bag full: '..(aN and aN.reason or'waiting to convert'))task.wait(0.5)
continue end if not aI then if not self:GoToField(aD,aF,popped)then break end
self:PlaceSprinklers(aD,aF,popped)if not popped()then aG.returning,aG.
verifiedReturn=nil,nil end aI=true end if not popped()and self:IsRunning(aF)then
self:SetStatus('Farming '..aE..' sprout at '..aD.Name)self:UseOil('Sprout')self.
DiggingSprout=aG self:AtlasFarmStep(aD,aF,aM)if not self:PollenFull()and not
popped()and self:LeaveSlowSprout(aG)then return false end end end self.
DiggingSprout=nil if not self:IsRunning(aF)or not popped()then return false end
return self:ConfirmSproutPop(aG,aF)end local aC=3 function x:LootGiveUp(aD,aE,aF
)if self:IsRunning(aE)then aD.tries=(aD.tries or 0)+1 end if(aD.tries or 0)<aC
then return false end self:Log('Gave up on unreachable '..aF..' loot after '..aC
..' tries')return true end function x:FinishSproutLoot(aD)self.DiggingSprout=nil
local aE=self.PendingSproutLoot if not aE then return true end local aF=select(1
,self:Character())if not aF then return false end local aG=aE.field self:
SetStatus('Collecting sprout loot')local aI,aJ=0,false if self:GoToField(aG,aD)
then if not aE.recorded then aE.recorded=true self:RecordSproutDrops(aG)end aI,
aJ=self:AtlasLoot(aG,40,aD,aF,{edge=7,radius=1.25,noLink=true,sprout=true,
minSeconds=8})end aE.tokens=(aE.tokens or 0)+aI if(not aJ or not self:BossAlive(
aF,aD))and not self:LootGiveUp(aE,aD,'sprout')then return false end self.
Completed[aE.object]=true self.Stats.s.sprouts+=1 self.Stats.tsprouts+=1 self.
Stats.s.srar[aE.kind]=n.number(self.Stats.s.srar[aE.kind],0,0)+1 self.Stats.s.
sproutsec=n.number(self.Stats.s.sproutsec,0,0)+os.clock()-aE.started self:
RecordLoot('spr',aE.before)self:Event('spr','Sprout destroyed',{Rarity=aE.kind,
Field=aG.Name,Tokens=aE.tokens,Duration=os.clock()-aE.started})self.
PendingSproutLoot=nil if self.ActiveSprout and self.ActiveSprout.object==aE.
object then self.ActiveSprout=nil end return true end local aD=15 local aE=300
function x:RetryWindyLater(aF,aG)self.WindyRetry[aF]=os.clock()+aG end function
x:FindWindy()local aF=self:FindMonster('Windy Bee')if aF then local aG=self:
MonsterLevel(aF)local aI=self:Field(self:Position(aF),true)if self:FieldAllowed(
aI)and not self.Completed[aF]and os.clock()>=(self.WindyRetry[aF]or 0)and n.
windyAllowed(self.Config,aG)then return aF,aI,aG end end local aG=workspace:
FindFirstChild('NPCBees')for aI,aJ in ipairs(aG and aG:GetChildren()or{})do if
aJ.Name:find('Windy',1,true)and not self.Completed[aJ]and os.clock()>=(self.
WindyRetry[aJ]or 0)then local aM=self:Field(self:Position(aJ))if self:
FieldAllowed(aM)and n.windyAllowed(self.Config,self:MonsterLevel(aJ))then return
aJ,aM,self:MonsterLevel(aJ)end end end return nil end local aF=18 local aG=14
local aI=16 local aJ=10 local aM=45 local aN=0.4 local aO=0.7 local aP=32 local
aQ=20 local aR=0.75 local aS=12 local aT=22 local V=6 function x:WindyHazards()
local W={}local X=workspace:FindFirstChild('Particles')for Y,Z in ipairs(X and X
:GetChildren()or{})do if Z.Name=='Gust'or Z.Name=='TornadoInstance'then local _=
self:Position(Z)if _ then W[#W+1]={position=_,radius=aT}end end end return W end
function x:WindyPlatformTarget(W,X)local Y,Z,_=self:Character()if not _ then
return nil end local aU=self:WindyHazards()local function usable(aV,aW)local aX=
Vector3.new(aV.X-W.X,0,aV.Z-W.Z).Magnitude return aX>=aJ and aX<=aM and math.
abs(aV.Y-X)<=aW and self:SafePosition(aV,nil,aU)end local aV=self:PreciseTarget(
_,function(aV)return usable(aV,10)end)if aV then return aV.Position,nil,aV end
local aW,aX local aY=os.clock()for aZ,a_ in ipairs({self:TrackedTokens()})do for
a0 in pairs(a_)do if a0.Parent and a0.Transparency<0.1 and not self:TokenTaken(
a0)and aY-(self.SeenTokens[a0]or-10)>=0.8 and usable(a0.Position,8)and not n.
lootSkipped(self:TokenIcon(a0))then local a1=(a0.Position-_.Position).Magnitude
if not aX or a1<aX then aW,aX=a0,a1 end end end end return aW and aW.Position,aW
end local aU,aV=300,3 function x:WindyTimedOut(aW)self.WindyFirstSeen=self.
WindyFirstSeen or{}local aX=self.WindyFirstSeen[aW]if not aX then aX=os.clock()
self.WindyFirstSeen[aW]=aX end local aY pcall(function()for aZ,a_ in ipairs(aW:
GetDescendants())do if a_:IsA('TextLabel')then local a0,a1=tostring(a_.Text):
match('^%s*(%d+):(%d%d)%s*$')if a0 then aY=tonumber(a0)*60+tonumber(a1)break end
end end end)if aY then return aY<=aV end return os.clock()-aX>=aU-aV end
function x:WindyCloud()local aW=workspace:FindFirstChild('NPCBees')for aX,aY in
ipairs(aW and aW:GetChildren()or{})do if aY.Name:find('Windy',1,true)then return
aY end end return nil end function x:FieldAhead(aW,aX)local aY=workspace:
FindFirstChild('FlowerZones')local aZ,a_ for a0,a1 in ipairs(aY and aY:
GetChildren()or{})do if a1:IsA('BasePart')then local W=Vector3.new(a1.Position.X
-aW.X,0,a1.Position.Z-aW.Z)local X=W:Dot(aX)if X>5 then local Z=(W-aX*X).
Magnitude if Z<math.max(a1.Size.X,a1.Size.Z)/2 and(not a_ or Z<a_)then aZ,a_=a1,
Z end end end end return aZ end function x:WindyDestination(aW)local aX=self:
Position(aW)if not aX then return nil,nil end local aY,aZ=os.clock(),self.
WindyTrack if not aZ or aZ.bee~=aW or aY-aZ.at>2 then self.WindyTrack={bee=aW,at
=aY,position=aX}return nil,nil end if aY-aZ.at<0.25 then return aZ.field,aZ.
moving end local a_=Vector3.new(aX.X-aZ.position.X,0,aX.Z-aZ.position.Z)local a0
=a_.Magnitude/(aY-aZ.at)>aQ local a1=a0 and(aZ.fastSince or aZ.at)or nil local W
=a1~=nil and aY-a1>=aR local X if W then X=self:FieldAhead(aX,a_.Unit)else X=
self:Field(aX,true)end self.WindyTrack={bee=aW,at=aY,position=aX,field=X,moving=
W,fastSince=a1}return X,W end function x:SummonWindy(aW,aX)local function 
monster()return self:FindMonster('Windy Bee')end local aY=os.clock()+8 while
self:IsRunning(aX)and aW.Parent and not monster()and os.clock()<aY do local aZ=
self:Position(aW)if not aZ then break end self:MoveTo(aZ,aX,true,nil,function()
return monster()~=nil end)task.wait(0.1)end return monster()end function x:
FightWindyLevel(aW,aX,aY,aZ,a_)local a0={field=aZ}while self:IsRunning(a_)and aW
.Parent and aX.Health>0 do local a1,W,X=self:Character()if not X then if not
self:WaitCharacter(a_)then break end a0.platformY=nil continue end local Z=self:
Position(aW)if not Z then break end if self:WindyTimedOut(aW)then self:Log((
"Level %d Windy's timer ran out; letting it fly away"):format(aY))break end
local _=self:Field(Z)local a2,a3=self:WindyDestination(aW)local a4=a0.field
local a5=a4 and a4.CFrame:PointToObjectSpace(Z)local a6=not a5 or math.abs(a5.X)
>a4.Size.X/2+aS or math.abs(a5.Z)>a4.Size.Z/2+aS if a3 and a6 then task.wait(0.1
)continue end local a7=a3==false and _ and _~=a4 if a7 then if not self:
FieldAllowed(_)then break end a0.field,a0.platformY=_,nil end self:
WindyPlatformMove(a0,Z,aY,X,W,a7,a_)task.wait(0.1)end return a0.field end
function x:WindyPlatformMove(aW,aX,aY,aZ,a_,a0,a2)self:UseOil('Windy Bee')local
a3,a4,a5=aW.field,aW.platformY,aW.retreating local a6=aX.Y+aF if not a4 or math.
abs(a4-a6)>aG then a4=a6 aW.platformY=a4 self:CreatePlatform(a3,nil,Vector3.new(
a3.Position.X,a4,a3.Position.Z))end local a7=a4+3.5 local W=a_.Health/math.max(1
,a_.MaxHealth)if a5 then a5=W<aO else a5=W<aN end aW.retreating=a5 local X,Z,_
if not a5 then X,Z,_=self:WindyPlatformTarget(aX,a7)end if not X then local a8=
Vector3.new(aZ.Position.X-aX.X,0,aZ.Position.Z-aX.Z)a8=a8.Magnitude>0.5 and a8.
Unit or Vector3.new(1,0,0)local a9=a5 and aP or aI X=Vector3.new(aX.X+a8.X*a9,a7
,aX.Z+a8.Z*a9)end self:SetStatus((a5 and'Healing beside level %d Windy at %s'or
'Fighting level %d Windy from a platform at %s'):format(aY,a3.Name))if a0 or
math.abs(aZ.Position.Y-a7)>6 then self:MoveTo(Vector3.new(X.X,a7,X.Z),a2,true)
else a_:MoveTo(Vector3.new(X.X,aZ.Position.Y,X.Z))end local a8=Vector3.new(X.X-
aZ.Position.X,0,X.Z-aZ.Position.Z).Magnitude if a8<3 then if Z then self.
SeenTokens[Z]=os.clock()self:ObserveTokenPickup(Z,a2)elseif _ then self.
TouchedPrecise[_]=os.clock()end end end function x:FightWindyPlatform(aW,aX,aY)
local aZ=table.clone(self:Inventory(true))local a_,a0,a2={},0,0 local a3,a4=self
:MonsterLevel(aW),os.clock()self.TouchedPrecise=self.TouchedPrecise or{}while
self:IsRunning(aY)do local a5=self:FindMonster('Windy Bee')local a6=not a5 and
self:WindyCloud()if a6 then self:SetStatus("Flying to Windy's cloud")a5=self:
SummonWindy(a6,aY)end if not a5 then if os.clock()-a4>=math.max(5,self.Config.
windywait)then break end self:SetStatus("Waiting for Windy's next level")task.
wait(0.5)continue end local a7=self:MonsterLevel(a5)local a8=a5:
FindFirstChildOfClass('Humanoid')local a9=self:Position(a5)local W=a9 and self:
Field(a9)if not a8 or(W and not self:FieldAllowed(W))or not n.windyAllowed(self.
Config,a7)or self:WindyTimedOut(a5)then self.Completed[a5]=true break end aX,a3,
a4=W or aX,a7,os.clock()self.Stats.s.windySeen={job=self.Job,at=os.time()}aX=
self:FightWindyLevel(a5,a8,a7,aX,aY)self:DestroyPlatform()if not self:IsRunning(
aY)then return false end self.Completed[a5]=true if a8.Health>0 and a5.Parent
then break end a0+=1 local X=select(1,self:Character())if X then self:SetStatus(
('Collecting level %d Windy loot at %s'):format(a7,aX.Name))local Z,_=self:
AtlasLoot(aX,V,aY,X,{priorityIcon='3030569073'})a2+=Z a_[aX]=not _ or nil else
a_[aX]=true end end self:DestroyPlatform()if not self:IsRunning(aY)then return
false end self.Completed[aW]=true self.PendingEventLoot={kind='wnd',before=aZ,
fields=a_,kills=a0,level=a3,tokens=a2}return self:FinishEventLoot(aY)end
function x:Crosshairs()local aW=workspace:FindFirstChild('Particles')if not aW
then if self.CrosshairTracker then self:WatchFolder('Particles',nil)self.
CrosshairTracker=nil end return{}end if typeof(aW)~='Instance'then local aX={}
for aY,aZ in ipairs(aW:GetChildren())do if aZ.Name=='Crosshair'then aX[aZ]=true
end end return aX end local aX=self.CrosshairTracker if not aX or aX.folder~=aW
then aX={folder=aW,marks={}}self.CrosshairTracker=aX local function consider(aY)
if aY.Parent==aW and aY.Name=='Crosshair'and aY:IsA('BasePart')then aX.marks[aY]
=true end end for aY,aZ in ipairs(aW:GetChildren())do consider(aZ)end self:
WatchFolder('Particles',aW,function(aY)consider(aY)task.defer(consider,aY)end,
function(aY)aX.marks[aY]=nil end)end return aX.marks end function x:
PreciseTarget(aW,aX)if not self.Config.farmprecise or not aW then return nil end
self.TouchedPrecise=self.TouchedPrecise or{}local aY,aZ for a_ in pairs(self:
Crosshairs())do if a_.Parent and a_.Name=='Crosshair'and a_:IsA('BasePart')and
a_.BrickColor.Name~='Flint'and os.clock()-(self.TouchedPrecise[a_]or-10)>=3 and
aX(a_.Position)then local a0=Vector3.new(a_.Position.X-aW.Position.X,0,a_.
Position.Z-aW.Position.Z).Magnitude if not aZ or a0<aZ then aY,aZ=a_,a0 end end
end return aY end function x:FightWindy(aW,aX,aY,aZ)if self.Config.windymethod~=
'Walk'then return self:FightWindyPlatform(aW,aX,aZ)end local a_=table.clone(self
:Inventory(true))local a0=os.clock()local a2={}local a3=self:MonsterLevel(aW)
local a4,a5={},{}local a6=0 local function countDefeatedLevels()for a7,a8 in
pairs(a5)do if a8.humanoid.Health<=0 and not a4[a7]then a4[a7]=true a2[a8.field]
=true a6+=1 end end end local function windyMonster()return self:FindMonster(
'Windy Bee')end if not windyMonster()and aW.Parent then self:SetStatus(
'Chasing Windy at '..aX.Name)if not self:GoToField(aX,aZ)then return false end
local a7=os.clock()+6 while self:IsRunning(aZ)and aW.Parent and not
windyMonster()and os.clock()<a7 do local a8=self:Position(aW)local a9,W,X=self:
Character()if not a8 or not X then break end local Z=os.clock()+0.5 self:
WalkFieldPoint(Vector3.new(a8.X,X.Position.Y,a8.Z),aZ,nil,nil,{},8,function()
return os.clock()>Z or windyMonster()~=nil end)W.Jump=true end if not
windyMonster()then self:RetryWindyLater(aW,aD)return false end end local a7=
windyMonster()if a7 and not n.windyAllowed(self.Config,self:MonsterLevel(a7))
then self.Completed[aW],self.Completed[a7]=true,true return false end while self
:IsRunning(aZ)do countDefeatedLevels()local a8=windyMonster()if a8 and not n.
windyAllowed(self.Config,self:MonsterLevel(a8))then self.Completed[a8]=true
break end if a8 and self:WindyTimedOut(a8)then self:Log(
"Windy's timer ran out; letting it fly away")self.Completed[a8]=true break end
local a9=a8 or(aW.Parent and aW)local W=self:Position(a9)local X=self:Field(W)if
a9 and W and self:FieldAllowed(X)then self.Stats.s.windySeen={job=self.Job,at=os
.time()}aX,a0=X,os.clock()a3=self:MonsterLevel(a9)self:SetStatus(
'Fighting Windy at '..aX.Name)if a8 then local Z=a8:FindFirstChildOfClass(
'Humanoid')if Z then self:UseOil('Windy Bee')a5[a8]={humanoid=Z,field=aX}end end
self:AtlasFarmStep(aX,aZ,{loot=true,origin=W-Vector3.new(0,15,0),range=50})else
if os.clock()-a0>=math.max(5,self.Config.windywait)then break end self:
SetStatus("Waiting for Windy's next level")self:AtlasFarmStep(aX,aZ,{loot=true,
priorityIcon='3030569073'})end end if not self:IsRunning(aZ)then return false
end self:RetryWindyLater(aW,aE)countDefeatedLevels()self.PendingEventLoot={kind=
'wnd',before=a_,fields=a2,kills=a6,level=a3,tokens=0}return self:
FinishEventLoot(aZ)end function x:BossFieldPoints(aW)local aX,aY=aW.Size.X/2-5,
aW.Size.Z/2-5 local aZ={}for a_,a0 in ipairs({{-aX,-aY},{0,-aY},{aX,-aY},{aX,0},
{aX,aY},{0,aY},{-aX,aY},{-aX,0}})do aZ[#aZ+1]=aW.CFrame:PointToWorldSpace(
Vector3.new(a0[1],3,a0[2]))end return aZ end local aW,aX,aY,aZ,a_=26,36,50,0.6,6
function x:OffField(a0,a2,a3)if not a0 or not a2 then return false end local a4=
a0.CFrame:PointToObjectSpace(a2)a3=a3 or 3 return math.abs(a2.Y-a0.Position.Y)>=
12 or math.abs(a4.X)>a0.Size.X/2+a3 or math.abs(a4.Z)>a0.Size.Z/2+a3 end
function x:MondoPathClear(a0,a2,a3,a4,a5)local a6=self:Position(a0)if not a6
then return false end local a7=a0:FindFirstChild('HumanoidRootPart')local a8=a7
and a7.AssemblyLinearVelocity or Vector3.zero local a9=a6+Vector3.new(a8.X,0,a8.
Z)*aZ local function clear(W)local X,Z=n.bossPathClear(a2,a3,W,a4)if X or not a5
then return X end local _,ba=n.bossPathClear(a2,a2,W,a4)return Z+0.01>=ba end
return clear(a6)and clear(a9)end function x:MondoFightPoint(a0,a2,a3,a4,a5,a6)
local a7,a8=a0.CFrame,a0.Size local a9=a7:PointToObjectSpace(a3)local ba,W=n.
bossPathClear(a2,a2,a3,a5)local X,Z for _=0,15 do local bb=_*math.pi/8 local bc=
a5+a_ local bd=a9.X+math.cos(bb)*bc local be=a9.Z+math.sin(bb)*bc if math.abs(bd
)<=a8.X/2-2 and math.abs(be)<=a8.Z/2-2 then local bf=a7:PointToWorldSpace(
Vector3.new(bd,3,be))local bg,bh=n.bossPathClear(a2,bf,a3,a5)local bi=(bf-a2).
Magnitude if bh+0.01>=math.min(W,a5*a5)and(not a6 or a6(a2,bf,true))and self:
FieldPathSafe(a2,bf,a4)and(not Z or bi<Z)then X,Z=bf,bi end end end return X end
local function flatDistance(a0,a2)return Vector3.new(a0.X-a2.X,0,a0.Z-a2.Z).
Magnitude end function x:BossKeepDistance(a0,a2,a3,a4,a5,a6)local a7,a8,a9=a3.
character,a3.ended,a3.pathClear local ba,bb=a3.radius or 0,a3.engagementRange
local bc=flatDistance(a4.Position,a5)if bc<ba or(not a3.retreat and bc>bb)or not
a9(a4.Position,a4.Position,false)then local bd=self:MondoFightPoint(a0,a4.
Position,a5,a6,ba,a9)if bd then self:WalkBossPoint(bd,a2,2,a7,function()local be
=self:Position(a3.monster)if a8()or not be then return true end return(not a3.
retreat and a3.hit and a3.hit())or(not a3.retreat and flatDistance(bd,be)>bb)or
not a9(a4.Position,bd,true)end,true)elseif bc<ba then local be,bf for bg,bh in
ipairs(self:BossFieldPoints(a0))do local bi=flatDistance(bh,a5)if not bf or bi>
bf then be,bf=bh,bi end end self:WalkBossPoint(be,a2,3,a7,function()local bg=
self:Position(a3.monster)return a8()or not bg or flatDistance(a4.Position,bg)>=
ba end,true)else self:CancelMovement()end d.RunService.Heartbeat:Wait()return
true end return false end function x:BossFieldToken(a0,a2,a3,a4,a5,a6)local a7,
a8,a9=a2.pathClear,a2.radius or 0,a2.engagementRange local ba=workspace:
FindFirstChild('Collectibles')local bb,bc,bd for be,bf in ipairs(ba and ba:
GetChildren()or{})do if bf:IsA('BasePart')and bf.Transparency<0.1 and not self:
TokenTaken(bf)and os.clock()-(self.SeenTokens[bf]or-10)>=0.8 and a6(bf.Position)
and(not a9 or not a4 or flatDistance(bf.Position,a4)<=a9)then local bg=self:
TokenIcon(bf)local bh=n.lootSkipped(bg)local bi=(not a7 or a7(a3.Position,bf.
Position,false))and(not a4 or n.bossPathClear(a3.Position,bf.Position,a4,a8))and
(not a2.farm or self:FieldPathSafe(a3.Position,bf.Position,a5))local W=(bf.
Position-(a2.origin or a0.Position)).Magnitude<=(a2.range or 150)if a2.minY and
bf.Position.Y<a2.minY then W=false end local X=(bf.Position-a3.Position).
Magnitude local Z=X-(a2.tokenLink and bg=='1629547638'and 100000 or 0)if not bh
and bi and W and(not bd or Z<bd)then bb,bc,bd=bf,bg,Z end end end return bb,bc
end function x:BossFieldStep(a0,a2,a3)local a4,a5=a3.character,a3.ended if(a5
and a5())or not self:BossAlive(a4,a2)then return false end local a6,a7,a8=self:
Character()local a9=a3.farm and self:Hazards(nil,a3.monster)or{}local ba=a3.
monster and self:Position(a3.monster)local bb=a3.radius or 0 local bc,bd=a3.
engagementRange,a3.pathClear local function moveUnsafe(be)local bf=a3.monster
and self:Position(a3.monster)return(a5 and a5())or(a3.hit and a3.hit())or(bd and
not bd(a8.Position,be,false))or(bf and(flatDistance(a8.Position,bf)<bb or(bc and
(flatDistance(be,bf)>bc or not n.bossPathClear(a8.Position,be,bf,bb)))))end if
ba and bc and self:BossKeepDistance(a0,a2,a3,a8,ba,a9)then return false end if
a3.retreat then self:CancelMovement()d.RunService.Heartbeat:Wait()return false
end if a3.farm and self:EscapeFieldMobs(a0,a2,a4,a9,nil,function()return(a5 and
a5())or(a3.hit and a3.hit())or(bd and not bd(a8.Position,a8.Position,false))end)
then return false end local be,bf,bg=a0.CFrame,a0.Size.X/2+3,a0.Size.Z/2+3 local 
function inField(bh)local bi=be:PointToObjectSpace(bh)return math.abs(bi.X)<=bf
and math.abs(bi.Z)<=bg and(not bc or math.abs(bi.Y)<=12)end local bh,bi=self:
BossFieldToken(a0,a3,a8,ba,a9,inField)local W=bh and bh.Position local X if not
a3.loot and not(bh and n.tweenLoot(self.Config,bi))then local Z=self:
PreciseTarget(a8,function(Z)return inField(Z)and(not bd or bd(a8.Position,Z,
false))and(not bc or not ba or(flatDistance(Z,ba)>=bb+1 and flatDistance(Z,ba)<=
bc))and(Z-(a3.origin or a0.Position)).Magnitude<=(a3.range or 150)and(not a3.
minY or Z.Y>=a3.minY)and(not a3.farm or(self:SafePosition(Z,nil,a9)and self:
FieldPathSafe(a8.Position,Z,a9)))and(not ba or n.bossPathClear(a8.Position,Z,ba,
bb))end)if Z then X=Z bh,W=nil,Z.Position end end if W then if bh then self.
SeenTokens[bh]=os.clock()end if bh and n.tweenLoot(self.Config,bi)then self:
MoveTo(W,a2,true,nil,function()return moveUnsafe(W)end)elseif self:
WalkBossPoint(W,a2,X and 2 or 3,a4,function()return moveUnsafe(W)end,true,bh)and
X then self.TouchedPrecise[X]=os.clock()end if bh then return self:
ObserveTokenPickup(bh,a2)end else if bc then self:CancelMovement()end d.
RunService.Heartbeat:Wait()end return false end function x:ReturnToMondoField(a0
,a2,a3,a4,a5,a7)local a8,a9,ba=self:Character()local bb=self:Position(a0)if not
ba or not bb then return false end self:SetStatus(
"Returning to Mondo Chick's field")local bc=not self:OffField(a2,ba.Position,6)
and self:MondoFightPoint(a2,ba.Position,bb,self:Hazards(nil,a0),a4,a5)if not bc
then local bd for be,bf in ipairs(self:BossFieldPoints(a2))do local bg=Vector3.
new(bf.X-bb.X,0,bf.Z-bb.Z).Magnitude if not bd or bg>bd then bc,bd=bf,bg end end
end return bc~=nil and self:MoveTo(bc,a3,nil,nil,a7)end function x:FightMondo(a0
,a2,a3)local a4=select(1,self:Character())if not a4 then return false end local
a5,a7=table.clone(self:Inventory(true)),self:MonsterLevel(a0)local a9=a0:
FindFirstChildOfClass('Humanoid')local ba=self:Position(a0)local bb,bc,bd=self:
Character()if not bd or not ba or not a9 then return false end local function 
ended()return not a0.Parent or a9.Health<=0 end local be,bf=aW,aY local bg,bh,bi
=bc.Health,0,false local function hit()if bc.Health<bg then bh=os.clock()+4
return true end return false end local function pathClear(W,X,Z)return self:
MondoPathClear(a0,W,X,be,Z)end local W=ba while self:BossAlive(a4,a3)and not
ended()do hit()bb,bc,bd=self:Character()if not bd then break end bg=bc.Health W=
self:Position(a0)or W a2=self:Field(W)or a2 if self:Field(bd.Position)~=a2 or
self:OffField(a2,bd.Position,6)then if not self:ReturnToMondoField(a0,a2,a3,be,
pathClear,ended)and not ended()then return false end bg=bc.Health continue end
local X=bg/math.max(1,bc.MaxHealth)bi=X<(bi and 0.8 or 0.65)local Z=bi or os.
clock()<bh be=Z and aX or aW if not Z then self:UseOil('Mondo Chick')end self:
SetStatus(Z and'Backing away from Mondo Chick'or'Fighting Mondo Chick')self:
BossFieldStep(a2,a3,{character=a4,monster=a0,ended=ended,hit=hit,retreat=Z,
pathClear=pathClear,radius=be,engagementRange=bf,farm=true})end if not self:
IsRunning(a3)or not ended()then return false end self:CancelMovement()self.
Completed[a0]=true self:QueueMondoLoot(a2,self:Position(a0)or W,a5,a7)return
self:BossAlive(a4,a3)and self:FinishEventLoot(a3)end function x:QueueMondoLoot(
a0,a2,a3,a4)local a5=a2 and self:Field(a2)self.PendingEventLoot={kind='mon',
before=a3,fields={[a5 or a0]=true},ring=a2 and not a5 and a2 or nil,level=a4,
tokens=0}end function x:MondoLootOptions(a0)local a2={skipFieldApproach=true,
returnWhenOff=10,sprout=true,minSeconds=30,radius=1.25,lootValues=self:
MondoLootValues(),topRank=#n.MondoLootOrder}if a0.ring then a2.ignorefield,a2.
origin,a2.range=true,a0.ring,60 end return a2 end function x:FinishEventLoot(a0)
local a2=self.PendingEventLoot if not a2 then return true end local a3=select(1,
self:Character())if not a3 then return false end for a4 in pairs(a2.fields)do
self:SetStatus('Collecting '..(a2.kind=='wnd'and'Windy'or'Mondo')..' loot')local
a5,a7={priorityIcon='3030569073'},15 if a2.kind=='mon'then a5,a7=self:
MondoLootOptions(a2),75 if not a2.recorded and not a2.ring then a2.recorded=true
pcall(self.RecordSproutDrops,self,a4,'mondo',a5.lootValues)end end local a9,ba=
self:AtlasLoot(a4,a7,a0,a3,a5)a2.tokens+=a9 if a2.kind=='mon'and not ba and not
self:BossAlive(a3,a0)then return false end if not ba and not self:LootGiveUp(a2,
a0,a2.kind=='wnd'and'Windy'or'Mondo')then return false end a2.fields[a4]=nil end
self:RecordLoot(a2.kind,a2.before)if a2.kind=='wnd'then self.Stats.s.windy+=a2.
kills self.Stats.twindy+=a2.kills self.Stats.s.wtokens+=a2.tokens if a2.kills>0
then self:Event('wnd','Windy Bee defeated',{Levels=a2.kills,Level=a2.level,
Tokens=a2.tokens})end else self.Stats.s.mondo+=1 self.Stats.tmondo+=1 self.Stats
.s.mtokens+=a2.tokens self:Event('mon','Mondo Chick defeated',{Level=a2.level,
Tokens=a2.tokens})end self.PendingEventLoot=nil if a2.kind=='wnd'and a2.kills>0
and self:IsRunning(a0)then return self:DonateWindShrine(a0,nil,true)end return
true end local a0={}x.Backend=a0 function a0:Role()return x.Config.donthop and
'main'or'solo'end function a0:Request(a2,a3,a4,a5)local a7=x.Config.relay:gsub(
'/+$','')if a7~=p.relay then return nil,'Use the BubbleHop relay URL'end return
x:Request({Url=a7..a2,Method=a3 and'POST'or'GET',Headers={['Content-Type']=
'text/plain',['X-BubbleHop-Client']=k},Body=a3 and h:JSONEncode(a3)or nil},a4 or
6,a5)end function a0:Publish(a2,a3)if x.Config.room==''then return false end
local a4=self:Request('/'..n.topic(x.Config.room),a2,a3,a3 and 1 or 2)return a4
~=nil and a4.StatusCode>=200 and a4.StatusCode<300 end function a0:
HandleEnvelope(a2)local a3=x.Room if type(a2)~='table'or a2.event~='message'or
type(a2.id)~='string'or#a2.id==0 or#a2.id>128 or type(a2.message)~='string'or#a2
.message>8192 or a3.ids[a2.id]then return end local a4=os.time()local a5=n.
number(a2.time,nil,0)a5=a5 and math.floor(a5-(tonumber(x.ClockOffset)or 0)+0.5)
if not a5 or a5<a4-600 or a5>a4+60 then return end a3.ids[a2.id],a3.cursor=a4,a2
.id local a7,a9=pcall(h.JSONDecode,h,a2.message)if not a7 or type(a9)~='table'
then return end local ba=type(a9.name)=='string'and#a9.name<=32 and a9.name:
match('^[%w_]+$')if a9.t=='cmd'then if a9.name==e.Name then x.Dashboard.nextPoll
=0 end elseif a9.t=='here'and ba and a4-a5<90 then a3.peers[a9.name]={role=a9.
role,mode=a9.mode,job=a9.job,last=a5,running=type(a9.s)=='table'and a9.s.running
==true}elseif type(a9.job)=='string'and#a9.job==36 and a9.job:match(
'^%x+%-%x+%-%x+%-%x+%-%x+$')then if a9.t=='main'and a9.kind=='fly'and a9.night==
true then a9.t='fly'end if a9.t=='seen'then a3.visited[a9.job]=a4 elseif a9.t==
'take'then if a9.by==e.Name then return end local bb=a9.kind=='vic'if a3.skipped
and a4-a5<240 and not bb then a3.skipped[a9.job]=a5 end for bc,bd in pairs(a3.
events)do if bd.job==a9.job and not(bb and bd.kind=='vic')then a3.events[bc]=nil
end end elseif a9.t=='gone'then local bb=type(a9.field)=='string'and a9.field:
sub(1,80)or'?'local bc=a9.job..':'..tostring(a9.kind)..':'..bb if a3.events[bc]
then a3.events[bc]=nil a0:CountReport('warned')end elseif(a9.t=='vic'or a9.t==
'spr'or a9.t=='wnd'or a9.t=='mon'or a9.t=='fly')and a9.by~=e.Name then local bb=
math.max(0,a4-a5)if bb<270 then local bc=type(a9.field)=='string'and a9.field:
sub(1,80)or'?'a3.events[a9.job..':'..a9.t..':'..bc]={job=a9.job,kind=a9.t,lvl=n.
number(a9.lvl,0,0,25),gifted=a9.gifted==true,hold=a9.hold==true,field=bc,rarity=
type(a9.rarity)=='string'and a9.rarity:sub(1,16)or nil,players=tonumber(a9.
players)and n.number(a9.players,0,0,50)or nil,pollen=tonumber(a9.pollen)and n.
number(a9.pollen,nil,0,1e12)or nil,drain=tonumber(a9.drain)and n.number(a9.drain
,nil,0,1e9)or nil,last=a4-bb,by=a9.by,shared=a9.shared==true}end end end end
local function pollDue(a2)local a3=x.ActiveTask if a3=='vic'or a3=='wnd'or a3==
'mon'then a2.paused=true return false end if a2.paused then a2.paused,a2.
nextPoll=nil,0 end return os.clock()>=a2.nextPoll end function a0:CountReport(a2
)local a3=x.Stats and x.Stats.s if type(a3)~='table'then return end local a4=
type(a3.takes)=='table'and a3.takes or{}a4[a2]=n.number(a4[a2],0,0)+1 a3.takes=
a4 end function a0:ExpireRoom(a2)local a3=os.time()for a4,a5 in pairs(a2.events)
do if a3-a5.last>270 then a2.events[a4]=nil self:CountReport(a5.shared and
'sharedexpired'or'expired')end end for a4,a5 in ipairs({{a2.ids,600,2048},{a2.
visited,600,512},{a2.peers,90,512},{a2.skipped,240,512}})do local a7=0 for a9,ba
in pairs(a5[1])do local bb=type(ba)=='table'and ba.last or ba if a3-bb>a5[2]or
a7>=a5[3]then a5[1][a9]=nil else a7+=1 end end end end function a0:PollRoom()
local a2,a3=x.Room,x.Config if a3.nobackend or a3.room==''or not pollDue(a2)then
return end local a4,a5=a3.room,a3.relay local a7=n.topic(a4)if a2.topic~=a7 then
a2.topic,a2.cursor,a2.events,a2.ids,a2.peers,a2.visited=a7,nil,{},{},{},{}a2.
skipped={}end a2.nextPoll=os.clock()+3 local a9=a2.polledAt~=nil and os.clock()
>=(a2.shortPollUntil or 0)local ba='/'..a7..'/json?poll=1&since='..h:UrlEncode(
a2.cursor or'5m')local bb=self:Request(ba..(a9 and'&wait=25'or''),nil,a9 and 28
or 6)if not x:OwnsClient()or x.Room~=a2 or x.Config.room~=a4 or x.Config.relay~=
a5 then return end if not bb or bb.StatusCode~=200 then if a9 and(not bb or bb.
StatusCode==400 or bb.StatusCode==422)then a2.shortPollUntil=os.clock()+60 a2.
nextPoll=os.clock()+1 return end a2.failures+=1 a2.nextPoll=os.clock()+math.min(
60,3*2^math.min(a2.failures,5))return end a2.failures=0 a2.polledAt=os.clock()
for bc,bd in pairs(type(bb.Headers)=='table'and bb.Headers or{})do if type(bc)==
'string'and bc:lower()=='x-bubblehop-long-poll'and bd=='1'then a2.nextPoll=os.
clock()+0.25 break end end local bc=0 for bd in bb.Body:gmatch('[^\r\n]+')do bc
+=1 if bc>256 then break end local be,bf=pcall(h.JSONDecode,h,bd)if be then self
:HandleEnvelope(bf)end end self:ExpireRoom(a2)end function a0:SproutRarities()
local a2={}for a3,a4 in ipairs(n.SproutRarities)do if n.sproutAllowed(x.Config,
a4)then a2[#a2+1]=a4 end end if n.sproutAllowed(x.Config,'Unknown')then a2[#a2+1
]='Unknown'end return a2 end function a0:Wants()local a2=x.Config local a3,a4,a5
={},{},{}for a7,a9 in ipairs({'vic','wnd','spr','mon'})do if n.modeEnabled(a2,a9
)and(a9~='mon'or x:BeeCount()>=25)then a3[#a3+1]=a9 end end local a7=workspace:
FindFirstChild('FlowerZones')local a9=x:BeeCount()>0 for ba,bb in ipairs(a7 and
a7:GetChildren()or{})do if a9 and not x:FieldAllowed(bb)then a4[#a4+1]=bb.Name
elseif type(a2.fieldsoff)=='table'and a2.fieldsoff[bb.Name]then a5[#a5+1]=bb.
Name end end local ba,bb=n.levelRange(a2.vicmin,a2.vicmax)local bc,bd=n.
levelRange(a2.windymin,a2.windymax)return{k=a3,v={ba,bb},wl={bc,bd},g=a2.
giftedonly==true,r=self:SproutRarities(),nf=a4,sf=a5}end function a0:Heartbeat()
if x.Config.nobackend or x.Config.room==''then return end local a2=n.
modeEnabled(x.Config,'spr')and self:SproutRarities()or{}local a3,a4=false,nil if
x.Config.hookfilter~=false then a3,a4=pcall(self.Wants,self)end self:Publish({t=
'here',nonce=h:GenerateGUID(false),name=e.Name,role=self:Role()=='main'and'Main'
or'Solo',mode=x.Config.mode,s={sprouts=a2,w=a3 and a4 or nil,running=x.Running==
true,fireflies=x.Config.hopfireflies==true},job=x.Job})end function a0:
HeartbeatLoop()while x:OwnsClient()do local a2,a3=pcall(self.Heartbeat,self)if
not a2 then x:Log('Room heartbeat failed '..tostring(a3))end task.wait(60)end
end function a0:SearchersActive()local a2=os.time()local a3=x.Room.searchers if
a3 and a3.count>0 and a3.room==x.Config.room and a2-a3.at<150 then return true
end for a4,a5 in pairs(x.Room.peers)do if a4~=e.Name and a5.role=='Alt'and a2-(
tonumber(a5.last)or 0)<120 then return true end end for a4,a5 in pairs(x.Room.
events)do if a5.by~=e.Name and not a5.shared and a2-(tonumber(a5.last)or 0)<120
then return true end end return false end function a0:NextEvent()if x.Config.
nobackend then return nil end local a2,a3=x.Room,os.time()local a4={}local a5=
workspace:FindFirstChild('FlowerZones')for a7,a9 in pairs(a2.events)do local ba=
a2.skipped and a2.skipped[a9.job]local bb=a5 and a5:FindFirstChild(a9.field)
local bc=x.Stats and x.Stats.arrived local bd=type(bc)=='table'and tonumber(bc[
a9.job])local be=n.modeEnabled(x.Config,a9.kind)and a9.job~=x.Job and(not bd or
a9.last>bd)and a3-a9.last<240 and(a9.kind~='fly'or a3-a9.last<40)and(not ba or
a3-ba>=240)and(not bb or x:FieldAllowed(bb,a9.kind=='spr'and x.Config.fieldsoff
or nil))if a9.kind=='mon'then be=be and x:BeeCount()>=25 elseif a9.kind=='vic'
then be=be and n.vicAllowed(x.Config,a9.lvl,a9.gifted)elseif a9.kind=='wnd'then
be=be and n.windyAllowed(x.Config,a9.lvl)elseif a9.kind=='spr'then be=be and n.
sproutAllowed(x.Config,a9.rarity)end if be then a4[#a4+1]=a9 end end return n.
pickReport(a4,a3,x.Stats or{})end function a0:DashboardCode()if self.Code then
return self.Code end local a2=x:Read('BubbleHop/dashcode.txt','',true)a2=type(a2
)=='string'and a2:match('^%s*([a-z0-9]+)%s*$')or nil if not a2 or#a2<8 or#a2>32
then a2=h:GenerateGUID(false):gsub('%-',''):lower():sub(1,24)x:Write(
'BubbleHop/dashcode.txt',a2,true)end self.Code=a2 return a2 end local a2,a3=60,
15 function a0:RunUpdate(a4,a5,a7)if a5 and a4=='main'and not n.releaseOlder(x.
Version,a5)then x.Stats.updateWant=nil x:Log('Already on '..x.Version..
'; no update needed')return end x.Stats.updateWant=nil local a9,ba,bb=x:Update(
a4,a5)if a9 then x:Log(a4=='canary'and'Updating to the canary release'or
'Updating to the latest release')elseif a5 and a7<a3 then x.Stats.updateWant={v=
a5,ch=a4,n=a7,at=os.time()+a2}x:Log(ba=='stale'and(
[[GitHub still serves %s, not %s yet; trying again in a minute]]):format(
tostring(bb or'?'),a5)or('Update to %s failed (%s); trying again in a minute'):
format(a5,tostring(ba)))else x:Log('Update failed: '..(a5 and(
'GitHub never served '..a5)or tostring(ba)))end end function a0:RetryUpdate()
local a4=x.Stats.updateWant if type(a4)~='table'then return end if type(a4.v)~=
'string'or type(a4.at)~='number'or type(a4.n)~='number'then x.Stats.updateWant=
nil return end if os.time()>=a4.at then a4.at=os.time()+a2 self:RunUpdate(a4.ch
=='canary'and'canary'or'main',a4.v,a4.n+1)end end function a0:Command(a4)if x.
Config.nobackend or type(a4)~='table'or not x:OwnsClient()then return end local
a5,a7,a9=a4.a,a4.v,a4.k if a5=='start'then x:Start()elseif a5=='stop'then x:
Stop('Stop from the dashboard')elseif a5=='restart'then x:Stop(
'restart from the dashboard')x:Start()elseif a5=='config'and type(a7)=='table'
then local ba,bb=x:ImportConfig(h:JSONEncode({format='BubbleHop',version=1,
settings=a7}))x:Log(ba and'Dashboard config applied'or
'Dashboard config rejected: '..tostring(bb))x:Notify(ba and
'Config updated from the dashboard'or'Dashboard config rejected')elseif a5==
'update'then local ba=type(a4.t)=='string'and#a4.t<=16 and a4.t or nil self:
RunUpdate(a7=='canary'and'canary'or'main',ba,1)elseif a5=='hop'or a5=='rejoin'
then if x.Running then x:Hop(x.Generation,a5=='rejoin'and x.Job or nil,true)end
elseif a5=='mode'and table.find(t.mode,a7)then local ba=x.Running if ba then x:
Stop('mode change from the dashboard')end x:SetOption('mode',a7)x.Config.hopvic,
x.Config.hopsprouts,x.Config.hopwindy=a7=='vichop',a7=='sprouts',a7=='windy'x:
Save()x:RefreshControls()if ba then x:Start()end elseif a5=='set'and a9=='role'
and table.find({'main','solo'},a7)then local ba=x.Running x:Stop(
'role change from the dashboard')x.Config.donthop=a7=='main'x:Save()x:
RefreshControls()if ba then x:Start()end elseif a5=='set'and table.find({
'maxplayers','donthop','preferlow','popups','farmbasic','farmrare','farmmoon',
'farmepic','farmlegendary','farmsupreme','farmgummy','farmfestive','hopvic',
'hopsprouts','hopwindy','hopfireflies','mondo'},a9)then x:SetOption(a9,a7)end
end function a0:LoadDashboardReceipts(a4,a5)a4.receiptPath=a5 a4.commands={}a4.
receipts=x:Read(a5,{})if type(a4.receipts)~='table'then a4.receipts={}end for a7
,a9 in pairs(a4.receipts)do if type(a7)=='string'and type(a9)=='number'and os.
time()-a9<3600 then a4.commands[a7]=a9 else a4.receipts[a7]=nil end end end
local a4={'maxplayers','donthop','preferlow','popups','farmbasic','farmrare',
'farmmoon','farmepic','farmlegendary','farmsupreme','farmgummy','farmfestive',
'hopvic','hopsprouts','hopwindy','hopfireflies','mondo'}function a0:
DashboardConfig()local a5={role=self:Role()}for a7,a9 in ipairs(a4)do a5[a9]=x.
Config[a9]end return a5 end function a0:DashboardState()return{on=x.Running,sid=
x.Stats.s.id,sent=DateTime.now().UnixTimestampMillis,uptime=x.Stats.ttime+(x.
Running and math.max(0,os.clock()-x.ActiveClock)or 0),mode=(x.ActiveMode==
'vichop'or x.ActiveMode=='sprouts'or x.ActiveMode=='windy')and x.ActiveMode or x
.Config.mode,waitingForReports=x.ActiveTask==nil and x.Status==
'Waiting for searcher reports',takes=type(x.Stats.s.takes)=='table'and x.Stats.s
.takes or nil,issue=type(x.Stats.issue)=='table'and x.Stats.issue or nil,status=
x.Stuck and('%s (stuck %d min)'):format(tostring(x.Status),x.Stuck)or x.Status,
players=#d.Players:GetPlayers(),started=x.Stats.s.start,ver=x.Version,bees=x:
BeeCount(),job=x.Job,room=x.Config.room,personalRoom=x.Config.room==x:
PersonalRoomKey()and x.Config.room or'',hasHook=x.Config.hook~='',health={route=
tonumber(x.Stats.s.routeBlocked)or 0,toy=tonumber(x.Stats.s.toyFails)or 0,caps=#
(x.MissingCapabilities or{}),clockoff=math.floor(math.abs(tonumber(x.ClockOffset
)or 0)+0.5),cancels=tonumber(x.Stats.s.cancels)or 0,stuckloads=tonumber(x.Stats.
s.stuckloads)or 0,keys=tonumber(x.Stats.s.hivekeys)or 0},spr={rate=math.floor(
tonumber(x.Stats.sproutRate)or 0),left=tonumber(x.Stats.s.sproutsLeft)or 0,
gaveup=tonumber(x.Stats.s.sproutsGaveUp)or 0,secs=math.floor(tonumber(x.Stats.s.
sproutsec)or 0)},s=x.Stats.s,cfg=self:DashboardConfig()}end function a0:
NoteSearchers(a5,a7)local a9=a5.searchers x.Room.searchers=type(a9)=='number'and
a7~=''and{count=a9,at=os.time(),room=a7}or nil end function a0:
RunDashboardCommands(a5,a7,a9)for ba,bb in ipairs(a7.c)do if ba>24 then break
end if type(bb)=='table'then local bc=bb.id if type(bc)=='string'and#bc>0 and#bc
<=128 and not a5.commands[bc]then a5.commands[bc]=os.time()a5.receipts[bc]=os.
time()if not x:Write(a9,a5.receipts)then a5.commands[bc],a5.receipts[bc]=nil,nil
x:Log('Dashboard command skipped: cannot save receipt')continue end task.spawn(
function()local bd,be=pcall(self.Command,self,bb)if not bd then x:Log(
'Dashboard command failed '..tostring(be))end end)end end end end function a0:
PollDashboard()local a5=x.Dashboard if x.Config.nobackend or not x.Config.
dashboard or a5.inFlight or os.clock()<a5.nextPoll then return end a5.nextPoll=
os.clock()+15 if x.Stats and x.Stats.updateWant then task.spawn(function()local
a7,a9=pcall(self.RetryUpdate,self)if not a7 then x:Log('Update retry failed '..
tostring(a9))end end)end local a7=self:DashboardCode()local a9,ba=x.Config.relay
,x.Room local bb=x.Prefix..'.commands-'..a7..'.json'if a5.receiptPath~=bb then
self:LoadDashboardReceipts(a5,bb)end local bc={}for bd in pairs(a5.receipts)do
if#bc>=200 then break end table.insert(bc,bd)end local bd=table.clone(a5.events)
local be={nid=a5.notice,evts=bd,ack=bc,st=self:DashboardState(),w=x.Config.room
~=''and self:Wants()or nil}a5.inFlight=true local bf,bg=pcall(self.Request,self,
'/h/s?code='..self:DashboardCode()..'&name='..h:UrlEncode(e.Name),be)a5.inFlight
=false if not bf then bg=nil end if not x:OwnsClient()or x.Config.nobackend or
not x.Config.dashboard or x.Room~=ba or self:DashboardCode()~=a7 or x.Config.
relay~=a9 then return end if not bg or bg.StatusCode~=200 then a5.failures+=1 a5
.nextPoll=os.clock()+math.min(120,5*2^math.min(5,a5.failures))return end local
bh,bi=pcall(h.JSONDecode,h,tostring(bg.Body))if not bh or type(bi)~='table'then
return end a5.failures=0 a5.nextPoll=os.clock()+n.number(bi.n,15,3,60)self:
NoteSearchers(bi,be.st.room)local W,X={},{}for Z,_ in ipairs(bd)do W[_.id or _]=
true end if type(bi.evack)=='table'then for Z,_ in ipairs(bi.evack)do if type(_)
=='string'and W[_]then X[_]=true end end else X=W end local Z=#a5.events for _=Z
,1,-1 do local bj=a5.events[_]if X[bj.id or bj]then table.remove(a5.events,_)end
end if#a5.events~=Z then x:Write(x.Prefix..'.events.json',a5.events)end if#bc>0
then for bj,_ in ipairs(bc)do a5.receipts[_]=nil end x:Write(bb,a5.receipts)end
for bj,_ in pairs(a5.commands)do if os.time()-_>3600 then a5.commands[bj]=nil
end end if type(bi.notice)=='table'and bi.notice.id~=a5.notice then a5.notice=bi
.notice.id x:Notify(tostring(bi.notice.text or''))end if type(bi.c)=='table'then
self:RunDashboardCommands(a5,bi,bb)end end local a5=
'BubbleHop/source_readable.prev.lua'function x:KeepPreviousSource(a7,a9)if type(
a9)=='string'and#a9>10000 and a9~=a7 then self:Write(a5,a9,true)end end function
x:EnsureBoot()local a7,a9 local ba=self:Read(self.SourceFile,nil,true)local bb=b
and b._bhReadableBootLoading==game.JobId if self.ReleaseURL then a7,a9=self:
ReleaseSource(ba,bb)else local bc={self.SourceFile,'BubbleHop.readable.lua',
'BubbleHop.release.lua'}local bd=m if type(bd)=='string'and#bd<1000 then local
be=bd:match('^@(.+)$')if be then table.insert(bc,1,be)end end if type(bd)==
'string'and#bd>10000 and bd:find(l,1,true)then a7=bd else for be,bf in ipairs(bc
)do local bg=self:Read(bf,nil,true)if type(bg)=='string'and#bg>10000 and bg:
find(l,1,true)then a7=bg break end end end end if a7 and a7~=ba then self:
KeepPreviousSource(a7,ba)end if not a7 then return false,a9 or
'Reload source is missing'end if a7~=ba and not self:Write(self.SourceFile,a7,
true)then return false,
[[Cannot save the reload source. Check executor file permissions]]end local bc=
[[local environment = getgenv()
if environment.queue == false then return end
if environment._bhReadableBoot == game.JobId and environment.BubbleHop and environment.BubbleHop.Alive then return end
if environment._bhReadableBootLoading == game.JobId then return end
environment._bhReadableBootLoading = game.JobId
local players = game:GetService("Players")
repeat task.wait() until players.LocalPlayer
local runfile = "BubbleHop/readable_" .. players.LocalPlayer.UserId .. ".run"
local function running()
    local ok, timestamp = pcall(function() return tonumber(readfile(runfile)) end)
    return ok and timestamp and timestamp > 0 and os.time() - timestamp < 900
end
local previous = environment._bhBootWatch
if previous and previous.connection then pcall(function() previous.connection:Disconnect() end) end
local watch = {}
environment._bhBootWatch = watch
local function releaseWatch()
    if environment._bhBootWatch == watch then environment._bhBootWatch = nil end
    if watch.connection then pcall(function() watch.connection:Disconnect() end) end
    watch.connection = nil
end
local reconnecting = false
pcall(function() watch.connection = game:GetService("GuiService").ErrorMessageChanged:Connect(function(message)
    if environment._bhBootWatch ~= watch then return end
    if message == "" or not running() or reconnecting then return end
    local app = environment.BubbleHop
    if app and app.Alive and app.Running then return end
    reconnecting = true
    task.spawn(function()
        while environment._bhBootWatch == watch and running() do
            local current = environment.BubbleHop
            if current and current.Alive and current.Running then break end
            pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, players.LocalPlayer) end)
            task.wait(10)
        end
        reconnecting = false
    end)
end) end)
task.spawn(function()
    local identity = setthreadidentity or setidentity
    if identity then pcall(identity, 8) end
    -- No wait for game:IsLoaded(): compiling and starting the script overlaps with the game's own loading, and the
    -- farm loop waits for account data, character and map itself (App:WaitGameData).
    for attempt = 1, 3 do
        if environment.queue == false then break end
        local ok, message = pcall(function()
            local chunk, reason = loadstring(readfile("BubbleHop/source_readable.lua"))
            assert(chunk, reason)
            return chunk()
        end)
        local app = environment.BubbleHop
        if ok and app and app.Alive and app.StartupReady ~= false then
            releaseWatch()
            environment._bhReadableBoot = game.JobId
            environment._bhReadableBootLoading = nil
            return
        end
        warn("[BubbleHop] reload attempt " .. attempt .. " failed " .. tostring(message))
        if attempt < 3 then task.wait(attempt) end
    end
    -- The new build would not start: run the previous one that did.
    if environment.queue ~= false and isfile and isfile("BubbleHop/source_readable.prev.lua") then
        local ok, message = pcall(function()
            local chunk, reason = loadstring(readfile("BubbleHop/source_readable.prev.lua"))
            assert(chunk, reason)
            return chunk()
        end)
        local app = environment.BubbleHop
        if ok and app and app.Alive and app.StartupReady ~= false then
            warn("[BubbleHop] the new build did not start; running the previous build")
            releaseWatch()
            environment._bhReadableBoot = game.JobId
        else
            warn("[BubbleHop] the previous build did not start either " .. tostring(message))
        end
    end
    if environment.queue == false then releaseWatch() end
    environment._bhReadableBootLoading = nil
end)
]]
if self:Read('BubbleHop/readable_boot.lua',nil,true)==bc then return true end if
self:Write('BubbleHop/readable_boot.lua',bc,true)then return true end return
false,[[Cannot save the reload loader. Check executor file permissions]]end
function x:ReleaseSource(a7,a9)local ba,bb local bc=b and b._bhMainRelease==self
.Version local bd=('getgenv()._bhMainRelease = %q\n'):format(self.Version or'')
local function usable(be)if type(be)~='string'or#be<=10000 or(bc and be:sub(1,#
bd)~=bd)then return false end local bf,bg=pcall(loadstring,be)return bf and
type(bg)=='function'end local be=a9 and type(a7)=='string'and#a7>10000 and(not
bc or a7:sub(1,#bd)==bd)if be then ba=a7 elseif(a9 or bc)and usable(a7)then ba=
a7 else local bf=self:Request({Url=self.ReleaseURL..'?t='..os.time(),Method=
'GET',Headers={['Cache-Control']='no-cache',Pragma='no-cache'}})if bf and bf.
StatusCode==200 and usable(bf.Body)then ba=bf.Body else local bg=self:
RequestOnce({Url=self.ReleaseURL},6,function(bg)return{StatusCode=200,Body=game:
HttpGet(bg.Url)}end)if bg and usable(bg.Body)then ba=bg.Body elseif usable(a7)
then ba=a7 elseif bg or(bf and bf.StatusCode==200)then bb=
'Reload download does not match Main '..self.Version else bb=bf and(
'Reload download failed (GitHub HTTP %d)'):format(bf.StatusCode)or
'Reload download failed on both client download methods'end end end return ba,bb
end function x:Update(a7,a9)if not self.ReleaseURL then return false,
'No release URL'end local ba=self.ReleaseURL if a7=='canary'then ba=ba:gsub(
'BubbleHop%.lua$','BubbleHop.canary.lua')end local bb=self:Request({Url=ba..
'?t='..os.time(),Method='GET',Headers={['Cache-Control']='no-cache',Pragma=
'no-cache'}},20)local bc=bb and bb.StatusCode==200 and bb.Body local bd=
'getgenv()._bhMainRelease = "'if type(bc)~='string'or#bc<10000 or bc:sub(1,#bd)
~=bd then return false,'Release download failed'end local be=bc:match(
'^getgenv%(%)%._bhMainRelease = "([^"]+)"')if type(a9)=='string'and(not be or n.
releaseOlder(be,a9))then return false,'stale',be end local bf=loadstring(bc)if
type(bf)=='function'then self:KeepPreviousSource(bc,self:Read(self.SourceFile,
nil,true))end if type(bf)~='function'or not self:Write(self.SourceFile,bc,true)
then return false,'Release did not compile or could not be saved'end if self.
Running then self:Save()end task.spawn(bf)return true end function x:
FetchServerPage(a7,a9,ba)local bb=(
[[https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100]]
):format(a,a9=='Desc'and'Desc'or'Asc')if type(a7)=='string'and a7~=''then bb..=
'&cursor='..h:UrlEncode(a7)end local bc=self:Request({Url=bb,Method='GET'},ba)if
not bc or bc.StatusCode~=200 then return nil end local bd,be=pcall(h.JSONDecode,
h,bc.Body)if not bd or type(be)~='table'or type(be.data)~='table'then return nil
end local bf={}for bg,bh in ipairs(be.data)do if type(bh.id)=='string'and type(
bh.playing)=='number'and type(bh.maxPlayers)=='number'then bf[#bf+1]={bh.id,math
.floor(bh.playing),math.floor(bh.maxPlayers)}end end return{servers=bf,next=
type(be.nextPageCursor)=='string'and be.nextPageCursor or nil}end function x:
ClockObservation()local a7=d.Lighting.ClockTime if type(a7)~='number'or not(a7>=
0 and a7<24)then return nil end local a9=workspace:FindFirstChild('ServerTime')
local ba=a9 and a9:IsA('NumberValue')and a9.Value return{lighting=a7,
serverSeconds=type(ba)=='number'and ba>=0 and ba<=1e9 and ba or nil}end function
x:LeaseServer(a7,a9)if self.Config.nobackend or self.Config.relay:gsub('/+$','')
~=p.relay or os.time()<(tonumber(self.Stats.leaseRetry)or 0)then return nil end
local ba=self.FailedServer self.FailedServer=nil local function ask(bb)local bc=
a9-os.clock()if bc<=0 or not self:IsRunning(a7)then return nil end local bd=a0:
Request('/h/hop?name='..h:UrlEncode(e.Name),{room=self.Config.room~=''and self.
Config.room or nil,job=self.Job,scanned=not self.Config.donthop or nil,seen=self
.Config.donthop or nil,failed=ba,maxp=self.Config.maxplayers,list=bb,clock=not
self.Config.donthop and self:ClockObservation()or nil},bc)if not bd or bd.
StatusCode~=200 then local be=bd and bd.StatusCode local bf=not be or be==429 or
be>=500 self.Stats.leaseRetry=os.time()+(bf and 15 or 300)return nil end local
be,bf=pcall(h.JSONDecode,h,bd.Body)return be and type(bf)=='table'and bf or nil
end local bb=ask(nil)local bc=a9-os.clock()if bb and bb.fetch~=nil and bc>0 and
self:IsRunning(a7)then bb=ask(self:FetchServerPage(bb.fetch,nil,bc)or{servers={}
})end local bd=bb and bb.job return type(bd)=='string'and#bd==36 and bd~=self.
Job and bd or nil end function x:PickServer(a7)local a9=os.clock()local ba=a9+3
local bb=os.time()local function occupied(bc)for bd,be in pairs(self.Room.peers)
do if bd~=e.Name and be.job==bc and bb-be.last<90 then return true end end
return false end local bc=not self.Config.nobackend and self:LeaseServer(a7,a9+1
)local bd=self.Config.seenmins*60 if bc and bc~=self.Job and not occupied(bc)and
bb-(tonumber(self.SeenServers[bc])or 0)>=math.min(bd,300)then return bc end
local be,bf=nil,{}for bg=1,3 do local bh=ba-os.clock()if bh<=0 or not self:
IsRunning(a7)then return nil end local bi=self:FetchServerPage(be,self.Config.
preferlow and'Asc'or'Desc',bh)if not bi then break end for bj,W in ipairs(bi.
servers)do local X={id=W[1],playing=W[2],maxPlayers=W[3]}if n.serverAllowed(X,
self.Job,self.Config.maxplayers,self.SeenServers,bb,bd)then if not occupied(X.id
)then table.insert(bf,X)end end end be=bi.next if#bf>0 or not be then break end
end if#bf==0 then return nil end if self.Config.preferlow then table.sort(bf,
function(bg,bh)return bg.playing<bh.playing end)end return bf[math.random(1,math
.min(#bf,8))].id end function x:HopBlocked()if self.ActiveTask or self.
ActiveSprout or self.PendingSproutLoot or self.PendingBossLoot or self.
PendingPlanterLoot or self.PendingEventLoot or self.BlessingBusy or self.
BlessingOwnChallenge then self:SetStatus(
'Finishing current tasks before hopping')return true end return false end
function x:AnnounceTake(a7,a9)local ba=self.HopHold local bb=self.Stats.take
local bc=type(bb)=='table'and bb.job==a7 and bb.kind=='vic'or nil if a9 and self
.Config.room and self.Config.room~=''then local bd,be=self.Room,self.Config.room
local bf=type(bb)=='table'and bb.job==a7 and('_'..tostring(bb.kind)..'_'..
tostring(bb.field or''):gsub('[^%w]',''):sub(1,40))or''local bg='take_'..a7..(bc
and'_'..e.Name or bf)local bh,bi=pcall(a0.Request,a0,'/'..n.topic(be),{t='take',
job=a7,by=e.Name,rid=bg,kind=bc and'vic'or nil},4,1)if self.Room~=bd or self.
Config.room~=be then return false end local bj=bh and bi and bi.StatusCode if bj
~=200 then local W=bj==409 and 240 or bj==429 and 10 or 5 bd.skipped[a7]=os.
time()-(240-W)if bj==409 then self:SetStatus('Another Main claimed this server')
elseif bj==429 then self:SetStatus('Room claim rate limited. Retrying shortly')
else self:SetStatus(bj and('Room claim failed (HTTP %d). Retrying shortly'):
format(bj)or'Room claim did not respond. Retrying shortly')end return false end
else task.spawn(function()pcall(a0.Publish,a0,{t='take',job=a7,kind=bc and'vic'
or nil},ba and 2 or 1)end)end for bd,be in pairs(self.Room.events)do if be.job==
a7 then self.Room.events[bd]=nil end end return true end function x:
AwaitTeleport(a7,a9)local ba=math.min(os.clock()+10,a9 or math.huge)local bb
while self:IsRunning(a7)and not self.TeleportFailed do if self.
TeleportInProgress and not bb then bb=os.clock()+60 self:SetStatus(
'Roblox is transferring to another server')end local bc=(bb or ba)-os.clock()if
bc<=0 then self.TeleportFailed=true self:Log(bb and'Server transfer timed out'or
'Teleport did not start')break end task.wait(math.min(0.2,bc))end end function x
:LookUpServer(a7)self:SetStatus('Looking up a new server')local a9,ba=pcall(self
.PickServer,self,a7)if not a9 then self:Log('Server lookup failed: '..tostring(
ba):sub(1,120))return nil end return ba end function x:RequestTeleport(a7,a9)
self.Stats.matchmade=not a7 and os.time()or nil self:Save()self:SetStatus(
'Hopping (attempt '..a9..')')pcall(d.TeleportService.TeleportCancel,d.
TeleportService)self.TeleportFailed,self.TeleportFull,self.TeleportInProgress=
false,false,false if a7 then self.SeenServers[a7]=os.time()self:Write(self.
Prefix..'.seen.json',self.SeenServers)end local ba,bb=pcall(function()if a7 then
d.TeleportService:TeleportToPlaceInstance(a,a7,e)else d.TeleportService:
Teleport(a,e)end end)if not ba then self.TeleportFull=self.TeleportFull or n.
serverFull(nil,bb)self:Log('Teleport rejected '..tostring(bb):sub(1,120))end
return ba end function x:TeleportAttempts(a7,a9,ba)local bb=ba local bc=6 local
bd for be=1,bc do if ba and self.Config.nobackend then return bd,true end if not
self:IsRunning(a7)or(bd and os.clock()>=bd)then break end if not ba and a0:
NextEvent()then self:Log(
'A searcher report came in; taking it instead of hopping on')return bd,true end
local bf=a9 or self:LookUpServer(a7)if not self:IsRunning(a7)then break end if
not a9 and a0:NextEvent()then return bd,true end local bg=self:RequestTeleport(
bf,be)if bg then self:AwaitTeleport(a7,bd)end if bf and(not bg or self.
TeleportFailed)then self.FailedServer=bf end if not self:IsRunning(a7)then break
end if ba and self.TeleportFull then bd=bd or os.clock()+(bb and 20 or 8)elseif
not ba and(not self.Config.donthop or self.Config.nobackend)and a9~=self.Job
then a9=nil end if ba and not bd and be>=2 then break end if be<bc then if bd
then local bh=bd-os.clock()if bh<=0 then break end self:SetStatus(
'Server full. Waiting for a slot')task.wait(math.min(be+2,bh))else task.wait(
math.min(be,3))end end end return bd,false end function x:HopGaveUp(a7,a9,ba,bb,
bc)if self:IsRunning(a7)then if ba then if self.Room==bb then bb.skipped[a9]=os.
time()end if type(self.Stats.take)=='table'and self.Stats.take.job==a9 then self
.Stats.take=nil self:NoteTake('joinfail')end pcall(d.TeleportService.
TeleportCancel,d.TeleportService)self:SetStatus(bc and
'Server full. Checking the next report'or
'Server unavailable. Checking the next report')else self:SetStatus(
'Teleport attempts exhausted. Retrying on the next scan')end end end function x:
Hop(a7,a9,ba,bb)if not self:IsRunning(a7)or self.Hopping or(self.Config.donthop
and not self.Config.nobackend and not ba and not a9)then return false end if
self:HopBlocked()then return false end if b.queue~=false and not self.BootReady
then if os.clock()>=(self.NextBootRetry or 0)then self.NextBootRetry=os.clock()+
30 self.BootReady,self.BootError=self:EnsureBoot()end if not self.BootReady then
self:SetStatus(self.BootError or'Reload loader is unavailable')return false end
if not self:IsRunning(a7)or self.Hopping then return false end end self.Hopping=
true local bc=self.FarmWorker and self.FarmWorker~=coroutine.running()and self.
TaskThread~=coroutine.running()if bc then if self.Converting then self:
StopConversion()end pcall(task.cancel,self.FarmWorker)self.FarmWorker=nil self.
Generation+=1 a7=self.Generation end self:CancelMovement()self:DestroyPlatform()
self:ClearBossResources()local bd=a9~=nil and a9~=self.Job and not ba local be=
not a9 and not ba and self.TaskKind=='idle'and self:SoloQuickScan()local bf,bg,
bh=pcall(self.PrepareHop,self,a7,bd,bb,not a9 and(not ba or self.TaskKind==
'idle'),be,self.TaskKind=='memory')if not bf then self:Log(
'Before-hop work failed: '..tostring(bg))bg,bh=false,
'Before-hop work failed. See console'end if not bg then self:FinishHop(a7,bc)if
self:IsRunning(a7)then self:SetStatus(bh or'Finishing work before hopping')end
return false end local bi=self.Room local bj=bd if bj and self.Config.nobackend
then self:FinishHop(a7,bc)return false end if a9 and a9~=self.Job and not self.
Config.nobackend then if self:AnnounceTake(a9,bj)==false or not self:IsRunning(
a7)then self:FinishHop(a7,bc)return false end end if self.Take then self:
NoteTake('gone')end self.Stats.alive=nil if type(self.Stats.take)=='table'and
self.Stats.take.job==a9 then self.Stats.take.tpms=DateTime.now().
UnixTimestampMillis end self:Save()if not self:QueueReload()and b.queue~=false
then self:Log(
[[Executor has no teleport queue. Put BubbleHop/readable_boot.lua in autoexec for reloads]]
)end local W,X=self:TeleportAttempts(a7,a9,bj)if X then self:FinishHop(a7,bc)
return false end self:HopGaveUp(a7,a9,bj,bi,W)self:FinishHop(a7,bc)return false
end local a7=3 function x:BounceRepeat(a9)local ba=os.time()local bb=ba-n.
number(self.Stats.repeatAt,0,0)<600 and n.number(self.Stats.repeatHops,0,0)or 0
if bb>=a7 or self:FindTarget()then return false end self.Stats.repeatHops,self.
Stats.repeatAt=bb+1,ba self:Log(
[[Roblox matchmaking sent us back to a server we were just in; hopping again]])
self:SetStatus('Back in a server we just left. Hopping again')return self:Hop(a9
,nil,true,true)end function x:FinishHop(a9,ba)if self.Generation~=a9 then return
end self.Hopping=false if ba and self.Running and not self.FarmWorker then self.
Running=false self:Start()end end function x:BalloonBlessingRemaining()local a9,
ba=self:BuffStart('Balloon Blessing')if not a9 or type(ba)~='number'or ba>os.
time()then return nil end return math.max(0,3600-(os.time()-ba))end function x:
RoboChallenge()local a9=self:Cache().RoboChallenges local ba=a9 and a9.
ActiveChallenge if ba and ba.RoundState~='Lost'and ba.RoundState~='Complete'then
return ba end return nil end function x:BlessingDue()if not self.Config.
refreshblessing or os.time()<(self.Stats.nextBlessingAttempt or 0)then return
false end local a9=self:BalloonBlessingRemaining()return a9~=nil and a9>0 and a9
<=self.Config.blessingminutes*60 and not self:RoboChallenge()and(tonumber(self:
Inventory().RoboPass)or 0)>=1 and self:BeeCount()>=25 end function x:
BlessingPlatform()if not self.Config.refreshblessing or os.time()<(self.Stats.
nextBlessingAttempt or 0)then return nil end local a9=self:
BalloonBlessingRemaining()if not a9 or a9<=0 or a9>self.Config.blessingminutes*
60 or self:RoboChallenge()then return nil end self.Stats.nextBlessingAttempt=os.
time()+300 self:Save()if(tonumber(self:Inventory().RoboPass)or 0)<1 or self:
BeeCount()<25 then return nil end local ba,bb=pcall(function()return require(g.
StatReqs).Check(self:Cache(),{Type='Completed Quests',Name='Robo1'})end)if not
ba or not bb then return nil end local bc=workspace:FindFirstChild('NPCs')local
bd=bc and bc:FindFirstChild('Robo Bear')return bd and bd:FindFirstChild(
'Platform')or nil end function x:RefreshBalloonBlessing(a9,ba)local bb=self.
BlessingOwnChallenge if not bb then local bc=self:BlessingPlatform()if not bc
then return true end self.BlessingBusy=true self:SetStatus(
'Refreshing Balloon Blessing')local bd=self:MoveTo(bc.Position+Vector3.new(0,3,0
),a9,nil,nil,ba)if ba and ba()then self.BlessingBusy=false self.Stats.
nextBlessingAttempt=os.time()+30 return true end if not bd or not self:
IsRunning(a9)then self.BlessingBusy=false return false end if not self:CloseTo(
bc.Position,25)then self.BlessingBusy=false self.Stats.nextBlessingAttempt=os.
time()+60 self:Log('Balloon refresh: could not reach Robo Bear')return true end
if not self:Remote('SelectNPCOption','StartRoboBearChallenge')then self.
BlessingBusy=false return true end local be=os.clock()+8 repeat task.wait(0.2)
until self:RoboChallenge()or os.clock()>=be or not self:IsRunning(a9)if not self
:RoboChallenge()then self.BlessingBusy=false self:Log(
'Balloon refresh: RBC did not start')return true end self.BlessingOwnChallenge=
true end self.BlessingBusy=true self:Remote('RoboBearRoundEnd',true)local bc=os.
clock()+8 repeat task.wait(0.2)until not self:RoboChallenge()or os.clock()>=bc
if self:RoboChallenge()then self.BlessingBusy=false self.BlessingEndTries=(self.
BlessingEndTries or 0)+1 if self.BlessingEndTries<5 then return false end self:
Log([[Balloon refresh: the Robo Bear challenge would not end; carrying on]])end
self.BlessingOwnChallenge,self.BlessingBusy,self.BlessingEndTries=nil,false,nil
pcall(function()require(g.Gui.RoboBearGui).ClosePromptBox()end)local bd=self:
BalloonBlessingRemaining()self:Log(bd and bd>self.Config.blessingminutes*60 and
'Balloon Blessing refreshed'or
'Balloon refresh ended; waiting before another attempt')self:Save()return true
end function x:PrepareHop(a9,ba,bb,bc,bd,be)if self.ActiveTask or self.
BlessingBusy then return false,'Finishing current task'end if self.ActiveSprout
and not self.PendingSproutLoot then return false,
'Finishing the current sprout before hopping'end if not self:FinishSproutLoot(a9
)then return false,'Finishing sprout loot before hopping'end if not self:
FinishEventLoot(a9)then return false,'Finishing loot'end if be then return self:
IsRunning(a9)end if(self.BlessingOwnChallenge or(not bd and not ba and self:
OwnHive()))and not self:RefreshBalloonBlessing(a9)then return false,
'Finishing Balloon Blessing refresh'end if not self:IsRunning(a9)then return
false end if ba then return self:IsRunning(a9)end local function reportReady()
return bc and self.Config.room~=''and a0:NextEvent()~=nil end if not bb and self
:FindTarget()then return false,'Finishing remaining targets before hopping'end
if not bd then if reportReady()then return false,
'Taking a searcher report before a solo hop'end self:SetStatus(
'Checking planters before hopping')self.NextPlanterCheck=0 if self:
ManagePlanters(a9,reportReady)==false then return false,
'Collecting planter loot before hopping'end if not self:IsRunning(a9)then return
false end if self:OwnHive()then self:TrackMode('bosses')self:SetStatus(
'Checking bosses before hopping')if self:ManageBosses(a9,reportReady)==false
then return false,'Waiting for enabled bosses to finish'end self.
NextPlanterCheck=0 if self:ManagePlanters(a9,reportReady)==false then return
false,'Collecting planter loot before hopping'end end end if reportReady()then
return false,'Taking a searcher report before a solo hop'end if not bb and self:
FindTarget()then return false,'Finishing remaining targets before hopping'end
return self:IsRunning(a9)end local a9={comforting={'Pine Tree Forest',
'Bamboo Field','Dandelion Field'},invigorating={'Pepper Patch',
'Mountain Top Field','Cactus Field','Clover Field'},refreshing={'Coconut Field',
'Strawberry Field','Blue Flower Field'},satisfying={'Pumpkin Patch',
'Pineapple Patch','Sunflower Field'},motivating={'Rose Field','Spider Field',
'Stump Field','Mushroom Field'}}local ba={['8137322789']='comforting',[
'8137317537']='motivating',['8137320184']='satisfying',['8137318809']=
'refreshing',['8137321630']='invigorating'}local bb={['Plastic Planter']=2,[
'Candy Planter']=4,['Red Clay Planter']=6,['Blue Clay Planter']=6,[
'Tacky Planter']=8,['Pesticide Planter']=10,['Hydroponic Planter']=12,[
'Heat-Treated Planter']=12,['Petal Planter']=14,['The Planter Of Plenty']=16}
local bc=table.clone(bb)bc['Paper Planter'],bc['Ticket Planter']=1,2 bc[
'Sticker Planter'],bc['Festive Planter']=3,4 function x:NormalizePlanters(bd)bd=
bd or self.Config.pl for be,bf in pairs(p.pl)do if type(bf)=='boolean'and type(
bd[be])~='boolean'then bd[be]=bf elseif type(bf)=='table'and type(bd[be])~=
'table'then bd[be]={}end end bd.harvestat=n.number(bd.harvestat,100,1,100)bd.
timetoharvest=n.number(bd.timetoharvest,2,1,6)if not table.find(u.preset,bd.
preset)then bd.preset='Custom'end for be in pairs(a9)do bd[be..'p']=n.number(bd[
be..'p'],p.pl[be..'p'],1,5)bd[be..'min']=n.number(bd[be..'min'],16,1,24)end for
be,bf in pairs(bd.allowed)do if bf~=true then bd.allowed[be]=nil end end for be,
bf in pairs(bd.fieldsoff)do if bf~=true then bd.fieldsoff[be]=nil end end end
function x:PlanterReady()local bd=self.Config.pl if next(bd.allowed)==nil then
return false,'Pick at least one planter'end local be=false for bf in pairs(a9)do
be=be or bd[bf]==true end if not be then return false,'Pick at least one nectar'
end if not bd.harvestpct and not bd.harvesttime then return false,
'Pick a harvest rule'end return true end function x:PlanterName(bd)local be=self
.PlanterTypes and self.PlanterTypes[bd.Type]return be and be.DisplayName or(bd.
Type=='Plenty'and'The Planter Of Plenty'or bd.Type..' Planter')end function x:
PlanterSmoking(bd)if bd.Puffshroom==true then return true end local be=bd.
BulbPart and bd.BulbPart:FindFirstChild('PuffshroomSpores')return be~=nil and be
:IsA('ParticleEmitter')and be.Enabled end function x:NectarHours()local bd,be=
pcall(function()self.BuffTile=self.BuffTile or require(g.Gui.TileDisplay.
BuffTile)local bd=require(g.OsTime)()local be={}for bf in pairs(a9)do local bg=
self.BuffTile.GetBuffTile(bf:sub(1,1):upper()..bf:sub(2)..' Nectar')local bh=bg
and tonumber(bg.TimerStart)and tonumber(bg.TimerDur)and bg.TimerStart+bg.
TimerDur-bd or 0 be[bf]=math.clamp(bh/3600,0,24)end return be end)if bd and
type(be)=='table'then return be end local bf={}local bg=e:FindFirstChild(
'PlayerGui')local bh=bg and bg:FindFirstChild('ScreenGui')for bi,bj in ipairs(bh
and bh:GetDescendants()or{})do if bj.Name=='BG'then local W,X=bj:FindFirstChild(
'Icon'),bj:FindFirstChild('Bar')if W and W:IsA('ImageLabel')and X and X:IsA(
'GuiObject')then local Z=ba[W.Image:match('%d+')or'']if Z then bf[Z]=math.clamp(
X.Size.Y.Scale*24,0,24)end end end end return bf end function x:OwnedPlanters()
local bd=self.LocalPlanters local be=bd and bd.CheckForNearbyHarvestablePlanters
if not be then return{},false end local bf,bg=pcall(function()if debug.
getupvalues then for bf,bg in pairs(debug.getupvalues(be))do if type(bg)==
'table'then return bg end end elseif debug.getupvalue then local bf,bg=debug.
getupvalue(be,1)return type(bf)=='table'and bf or bg end return nil end)if not
bf or type(bg)~='table'then return{},false end local bh={}for bi,bj in pairs(bg)
do if type(bj)=='table'and bj.IsMine and bj.Active~=false and bj.ActorID and
typeof(bj.Pos)=='Vector3'then table.insert(bh,bj)end end return bh,true end
function x:PlanterInventory()local bd={}local be=self:Inventory()for bf,bg in
pairs(self.EggTypes or{})do if type(bg)=='table'and type(bg.DisplayName)==
'string'and bg.DisplayName:find('Planter',1,true)and(tonumber(be[bf])or 0)>0
then bd[bg.DisplayName]={key=bf,count=be[bf]}end end return bd end function x:
FinishPlanterLoot(bd)local be=self.PendingPlanterLoot if not be then return true
end local bf=select(1,self:Character())if not bf or not self:BossAlive(bf,bd)
then return false end self:SetStatus('Collecting '..be.name..' loot')local bg,bh
=self:AtlasLoot(be.field,5,bd,bf)if(not bh or not self:BossAlive(bf,bd))and not
self:LootGiveUp(be,bd,'planter')then return false end self:RecordLoot('planters'
,be.before)self.Stats.s.planters=n.number(self.Stats.s.planters,0,0)+1 self.
Stats.tplanters=n.number(self.Stats.tplanters,0,0)+1 self.PendingPlanterLoot=nil
self:Save()self:Log('Harvested '..be.name)return true end function x:
PlanterDefinition(bd)for be,bf in pairs(self.PlanterTypes or{})do if bf.
DisplayName==bd then return bf end end return{}end function x:
PlanterFieldPressure(bd)local be=self.Stats.planterFields and self.Stats.
planterFields[bd]return type(be)=='table'and math.max(0,(tonumber(be.pressure)or
0)-math.max(0,os.time()-(tonumber(be.at)or os.time())))or 0 end function x:
ObservePlanterField(bd,be,bf)if not be then return end self.Stats.planterFields=
self.Stats.planterFields or{}local bg=self:PlanterFieldPressure(be.Name)local bh
=n.number(bd.FieldDeg,nil,0,1)if bh then bg=bh*48*3600 end if bf then local bi=
self:PlanterDefinition(self:PlanterName(bd))bg+=3600+(tonumber(bi.MaxGrowth)or(
bc[self:PlanterName(bd)]or 2)*3600)*n.number(bd.GrowthPercent,0,0,1)end self.
Stats.planterFields[be.Name]={at=os.time(),pressure=math.min(48*3600,bg)}end
function x:PlanterFieldScore(bd,be,bf)local bg=self:PlanterDefinition(bd)local
bh=bg.GrowthMultipliers or{}local bi=(bh.Zones or{})[be.Name]or 1 local bj,W=0,0
for X,Z in ipairs({'Red','Blue','White'})do local _=be:FindFirstChild(Z)local bk
=_ and tonumber(_.Value)or 0 bj+=bk*((bh.Colors or{})[Z]or 1)W+=bk end if W>0
then bi*=bj/W end local bk=bf:sub(1,1):upper()..bf:sub(2)local X=(bg.
NectarMultipliers or{})[bk]or 1 local Z=tonumber(bg.MaxGrowth)or(bc[bd]or 2)*
3600 return X*bi*Z/(Z+self:PlanterFieldPressure(be.Name))end local bd={15,120,
600}local be=3600 function x:BackoffLeft(bf)local bg=self.Stats.backoff local bh
=type(bg)=='table'and bg[bf]return type(bh)=='table'and math.max(0,n.number(bh.
at,0,0)-os.time())or 0 end function x:BackoffFail(bf)local bg=os.time()local bh=
type(self.Stats.backoff)=='table'and self.Stats.backoff or{}for bi,bj in pairs(
bh)do if type(bj)~='table'or bg-n.number(bj.at,0,0)>be then bh[bi]=nil end end
local bi=n.number(type(bh[bf])=='table'and bh[bf].n,0,0)+1 local bj=bd[math.min(
bi,#bd)]bh[bf]={n=bi,at=bg+bj}self.Stats.backoff=bh return bi,bj end function x:
BackoffClear(bf)if type(self.Stats.backoff)=='table'then self.Stats.backoff[bf]=
nil end end function x:PlanterProblem(bf)if self.PlanterWarning~=bf then self.
PlanterWarning=bf self:Log(bf)end self:BackoffFail('planters')end function x:
HarvestPlanters(bf,bg,bh)local function yield()return bh~=nil and bh()end for bi
,bj in ipairs(bf)do if not self:IsRunning(bg)then return false end if yield()
then return true end self:ObservePlanterField(bj,self:Field(bj.Pos,true))local
bk=n.number(bj.GrowthPercent,0,0,1)local W=self:PlanterName(bj)if(bk>=1 or self.
Config.planters)and n.harvestReady(bk,W,self:PlanterSmoking(bj),self.Config.pl,
bc[W])then local X=self:Field(bj.Pos,true)if not X then self:PlanterProblem(
'Waiting for the field of a ready planter')self.NextPlanterCheck=os.clock()+5
return self:IsRunning(bg)end if bk>=1 or self:FieldAllowed(X,self.Config.pl.
fieldsoff)then if not self:GoToField(X,bg,bh)or not self:WalkBossPoint(bj.Pos+
Vector3.new(0,3,0),bg,3,nil,bh)then if yield()then return self:IsRunning(bg)end
self:PlanterProblem('Could not reach a ready planter')return self:IsRunning(bg)
end local Z=table.clone(self:Inventory(true))self:SetStatus('Harvesting '..
tostring(bj.Type)..' planter')for _=1,2 do if bj.Active==false or not bj.
PotModel or not bj.PotModel.Parent then break end if not self:CloseTo(bj.Pos,15)
then break end self:Remote('PlanterModelCollect',bj.ActorID)local bl=os.clock()+
2.5 repeat task.wait(0.2)until not self:IsRunning(bg)or bj.Active==false or not
bj.PotModel or not bj.PotModel.Parent or os.clock()>bl end if bj.Active==false
or not bj.PotModel or not bj.PotModel.Parent then self:ObservePlanterField(bj,X,
true)self.PendingPlanterLoot={name=W,field=X,origin=bj.Pos+Vector3.new(0,3,0),
range=math.sqrt(X.Size.X*X.Size.X+X.Size.Z*X.Size.Z),before=Z}if not self:
FinishPlanterLoot(bg)then return false end else self:PlanterProblem(
'Planter harvest was not confirmed')return self:IsRunning(bg)end end end end
return nil end function x:PlantPlanters(bf,bg)local function yield()return bg~=
nil and bg()end local bh,bi=self:PlanterReady()if not bh then self:
PlanterProblem(bi)return self:IsRunning(bf)end local bj=self:OwnedPlanters()if#
bj>=3 or not self:IsRunning(bf)then return self:IsRunning(bf)end local bk,bl={},
{}for W,X in ipairs(bj)do local Z=self:Field(X.Pos,true)if Z then bk[Z.Name]=
true end local _=self:PlanterName(X)bl[_]=true end local W,X=self:NectarHours(),
{}for Z,_ in pairs(a9)do local bm=W[Z]or 0 if self.Config.pl[Z]==true and bm<24
then local bn=false for bo,bp in ipairs(_)do bn=bn or bk[bp]==true end table.
insert(X,{name=Z,hours=bm,active=bn,priority=n.number(self.Config.pl[Z..'p'],1,1
,5)})end end table.sort(X,function(bm,bn)return n.nectarBefore(bm,bn,self.Config
.pl)end)local bm=self:PlanterInventory()for bn,bo in ipairs(X)do if#bj>=3 or not
self:IsRunning(bf)then break end local bp,Z=nil,-1 for _ in pairs(bm)do local bq
=self.Config.pl.allowed[_]==true if bq and not bl[_]and(bb[_]or 0)>Z then bp,Z=_
,bb[_]or 0 end end if bp then local bq={}local _=workspace:FindFirstChild(
'FlowerZones')for br,bs in ipairs(a9[bo.name])do local bt=_ and _:
FindFirstChild(bs)if not bk[bs]and self:FieldAllowed(bt,self.Config.pl.fieldsoff
)then bq[#bq+1]={field=bt,score=self:PlanterFieldScore(bp,bt,bo.name)}end end
table.sort(bq,function(br,bs)return br.score>bs.score or(br.score==bs.score and
br.field.Name<bs.field.Name)end)for br,bs in ipairs(bq)do local bt,bu=bs.field,
bs.field.Name do if yield()then return self:IsRunning(bf)end local bv,bw,bx=self
:Character()if self:GoToField(bt,bf,bg)and bx and self:Field(bx.Position)==bt
then self:SetStatus('Planting '..bp..' at '..bu)self:Remote(
'PlayerActivesCommand',{Name=bp})task.wait(1)local by=self:OwnedPlanters()if#by>
#bj then bj=by bk[bu],bl[bp]=true,true self:Save()else self:PlanterProblem(
'Planter placement was not confirmed')return self:IsRunning(bf)end elseif yield(
)then return self:IsRunning(bf)else self:PlanterProblem(
'Could not reach a planter field')return self:IsRunning(bf)end break end end end
end self.PlanterWarning=nil self:BackoffClear('planters')return self:IsRunning(
bf)end function x:ManagePlanters(bf,bg)if not self:FinishPlanterLoot(bf)then
return false end if os.clock()<(self.NextPlanterCheck or 0)or self:BackoffLeft(
'planters')>0 then return self:IsRunning(bf)end self.NextPlanterCheck=os.clock()
+30 local bh,bi=self:OwnedPlanters()if not bi then if self.Config.planters then
self:PlanterProblem(
[[Planters need an executor with upvalue inspection; skipping planters]])end
self.NextPlanterCheck=os.clock()+300 return self:IsRunning(bf)end local bj=self:
HarvestPlanters(bh,bf,bg)if bj~=nil then return bj end if not self.Config.
planters then return self:IsRunning(bf)end return self:PlantPlanters(bf,bg)end
local bf=3600 local bg=120 function x:DonateWindShrine(bh,bi,bj)if not self.
Config.windshrine or os.time()<(self.Stats.nextShrine or 0)then return true end
if not bj and os.time()<(self.NextShrineInventoryCheck or 0)then return true end
local bk=self:Cache()local bl=type(bk.SystemTimes)=='table'and tonumber(bk.
SystemTimes.WindShrine)if bl and os.time()-bl<bf then self.Stats.nextShrine=bl+
bf return true end local function vials()return math.floor(tonumber(self:
Inventory(true).CloudVial)or 0)end local bm=vials()if bm<n.number(self.Config.
shrinevials,10,1,10)then self.NextShrineInventoryCheck=os.time()+60 return true
end local bn=workspace:FindFirstChild('NPCs')local bo=bn and bn:FindFirstChild(
'Wind Shrine')local bp=bo and bo:FindFirstChild('Platform')if not bp then self.
Stats.nextShrine=os.time()+600 return true end self:SetStatus(
'Going to the Wind Shrine')if bi and bi()then return true end local bq=self:
MoveTo(bp.Position+Vector3.new(0,3,0),bh,false,nil,bi)if not bq or not self:
CloseTo(bp.Position,20)then if not self:IsRunning(bh)or(bi and bi())then return
self:IsRunning(bh)end self.Stats.nextShrine=os.time()+bg self:Log(
'Could not reach the Wind Shrine; trying again in 2 minutes')return self:
IsRunning(bh)end self:SetStatus(('Donating %d Cloud Vials to the Wind Shrine'):
format(bm))self.Stats.nextShrine=os.time()+bg local br,bs=self:Remote(
'WindShrineDonation','CloudVial',bm)if not br then self:Log(
'Wind Shrine donation failed: '..tostring(bs))return true end local bt=os.clock(
)+3 repeat task.wait(0.5)until not self:IsRunning(bh)or os.clock()>=bt or vials(
)<bm if vials()>=bm then self:Log(
[[The Wind Shrine did not take the Cloud Vials; trying again in 2 minutes]])
return self:IsRunning(bh)end self.Stats.nextShrine=os.time()+bf self:Remote(
'WindShrineTrigger')self:Log(('Donated %d Cloud Vials to the Wind Shrine'):
format(bm))local bu=select(1,self:Character())if bu then self:SetStatus(
'Collecting Wind Shrine drops')self:AtlasLoot(nil,8,bh,bu,{origin=bp.Position,
range=50,interrupt=bi})end return self:IsRunning(bh)end n.Dispensers={{key=
'dispglue',name='Glue Dispenser',label='Glue (uses a Gumdrop to enter the lair)'
,lair=true},{key='dispblueberry',name='Blueberry Dispenser',label='Blueberry'},{
key='disphoney',name='Honey Dispenser',label='Honey'},{key='dispstrawberry',name
='Strawberry Dispenser',label='Strawberry'},{key='disptreat',name=
'Treat Dispenser',label='Treat'},{key='dispcoconut',name='Coconut Dispenser',
label='Coconut',drops=true},{key='dispjelly',name='Free Royal Jelly Dispenser',
label='Royal Jelly (free)'},{key='dispantpass',name='Free Ant Pass Dispenser',
label='Ant Pass (free)'},{key='disprobopass',name='Free Robo Pass Dispenser',
label='Robo Pass (free)'}}local bh,bi,bj,bk=300,600,4,15 function n.
dispenserWait(bl,bm,bn)bm,bn=tonumber(bm),tonumber(bn)or 0 if not bm or bm>bl
then return 0 end return math.max(0,bn-(bl-bm))end function x:ToyUsable(bl)local
bm=self:ToyModule()local bn=bm and bm.ButtonText if type(bn)~='function'then
return nil end local bo,bp,bq=pcall(bn,e,bl)if not bo then return nil end return
bp~=nil and bq~='Red'end function x:ToyUsedAt(bl)local bm=self:Cache().ToyTimes
return type(bm)=='table'and tonumber(bm[bl])or nil end function x:DispenserWait(
bl,bm,bn)local bo=self.Stats.dispenserClaims local bp=type(bo)=='table'and
tonumber(bo[bl])local bq=self:Cache().ToyTimes local br=type(bq)=='table'local
bs=br and tonumber(bq[bl])return math.max(n.dispenserWait(bn,bp,bm),n.
dispenserWait(bn,bs,bm),br and 0 or bh)end function x:ReachToy(bl,bm,bn)if bn
and bn()then return false end if not self:MoveTo(bl.Position+Vector3.new(0,3,0),
bm,false,nil,bn)then return false end return self:CloseTo(bl.Position,bk)end
function x:NearGlue()local bl=workspace:FindFirstChild('Toys')local bm=bl and bl
:FindFirstChild('Glue Dispenser')local bn=bm and bm:FindFirstChild('Platform')
return bn~=nil and self:CloseTo(bn.Position,40)end local bl=1800 local bm,bn,bo=
'The Gummy Bee wants Gumdrops','Only Goo Hotshots',12 function x:GlueDue(bp)if
self.Config.dispglue~=true or bp<(tonumber(self.Stats.glueBlockedUntil)or 0)then
return false end local bq=type(self.Stats.dispenserRetry)=='table'and self.Stats
.dispenserRetry or{}local br=tonumber(bq['Glue Dispenser'])if br and br>bp and
br<=bp+bh then return false end local bs=workspace:FindFirstChild('Toys')local
bt=bs and bs:FindFirstChild('Glue Dispenser')local bu=bt and bt:FindFirstChild(
'Cooldown')return bu~=nil and self:DispenserWait('Glue Dispenser',bu.Value,bp)==
0 and self:ToyUsable(bt)~=false and(tonumber(self:Inventory().Gumdrops)or 0)>=1
end local function gummyMessage(bp)if type(bp)~='string'then return nil elseif
bp:find(bm,1,true)then return'prompt'elseif bp:find(bn,1,true)then return'badge'
end return nil end function x:EnterGummyLair(bp,bq)local br=workspace:
FindFirstChild('Toys')local bs=br and br:FindFirstChild('Gummy Bee Claimer')
local bt=bs and bs:FindFirstChild('GummyModel')local bu=e:FindFirstChildOfClass(
'PlayerGui')if not bt or not bu then return false end local bw local bx=bu.
DescendantAdded:Connect(function(bx)task.defer(function()if bx:IsA('TextLabel')
then bw=bw or gummyMessage(bx.Text)end end)end)self:SetStatus(
'Going to the Gummy Bee for the Glue Dispenser')local by=bt.Position+Vector3.
new(0,bt.Size.Y/2+3,0)local W=self:MoveTo(by+Vector3.new(0,30,0),bp,true,nil,bq)
and self:MoveTo(by,bp,true,nil,bq)and self:CloseTo(bt.Position,bo)local X=os.
clock()+5 while W and not bw and os.clock()<X and self:IsRunning(bp)and not(bq
and bq())do task.wait(0.25)end if bw=='prompt'and W and self:IsRunning(bp)and
not(bq and bq())and self:GlueDue(os.time())then self.Stats.glueBlockedUntil=os.
time()+bl self:Save()self:SetStatus(
"Using a Gumdrop to enter the Gummy Bear's lair")self:Remote(
'PlayerActivesCommand',{Name='Gumdrops'})X=os.clock()+6 while not self:NearGlue(
)and os.clock()<X and self:IsRunning(bp)do task.wait(0.25)end end bx:Disconnect(
)if self:NearGlue()then self:Log("Entered the Gummy Bear's lair")return true end
if bw=='badge'then self.Stats.glueBlockedUntil=os.time()+86400 self:Log(
[[Glue Dispenser needs the Goo Hotshot badge; trying again tomorrow]])elseif
self:IsRunning(bp)and not(bq and bq())then self.Stats.dispenserRetry=type(self.
Stats.dispenserRetry)=='table'and self.Stats.dispenserRetry or{}self.Stats.
dispenserRetry['Glue Dispenser']=os.time()+bh self:Log(W and
[[The Gummy Bee did not let the Main into its lair; trying again in 5 minutes]]
or'Could not reach the Gummy Bee; trying again in 5 minutes')end return false
end function x:UseDispenser(bp,bq,br,bs)local bt=br:FindFirstChild('Platform')if
(bq.lair==true)~=self:NearGlue()then return self:IsRunning(bp)end self:
SetStatus('Going to the '..bq.name)if not bt or not self:ReachToy(bt,bp,bs)then
if self:IsRunning(bp)and not(bs and bs())then self.Stats.dispenserRetry[bq.name]
=os.time()+bh self:Log(('Could not reach the %s; trying again in 5 minutes'):
format(bq.name))end return self:IsRunning(bp)end local bu=br:FindFirstChild(
'Cooldown')if not self:IsRunning(bp)or not self.Config[bq.key]or(bs and bs())or
not bu or self:DispenserWait(bq.name,bu.Value,os.time())>0 or self:ToyUsable(br)
==false then return self:IsRunning(bp)end self:SetStatus('Using the '..bq.name)
local bw=self:ToyUsedAt(bq.name)local bx,by=self:Remote('ToyEvent',bq.name)local
W=os.clock()+bj local X=false while bx and self:IsRunning(bp)and os.clock()<W do
task.wait(0.5)local Z=self:ToyUsedAt(bq.name)if Z and Z~=bw then X=true break
end end if not X and not self:IsRunning(bp)then return false end if not X then
self.Stats.dispenserRetry[bq.name]=os.time()+bh self:Log((
'The %s did not respond%s; trying again in 5 minutes'):format(bq.name,bx and''or
(': '..tostring(by):sub(1,80))))return self:IsRunning(bp)end local Z=type(self.
Stats.dispenserClaims)=='table'and self.Stats.dispenserClaims or{}Z[bq.name]=os.
time()self.Stats.dispenserClaims=Z self:Save()self.Stats.s.dispensers=n.number(
self.Stats.s.dispensers,0,0)+1 self:Log('Used the '..bq.name)local _=select(1,
self:Character())if _ then self:SetStatus('Collecting '..bq.name..' drops')self:
AtlasLoot(nil,bq.drops and 6 or 3,bp,_,{origin=bt.Position,range=bq.drops and 40
or 25,interrupt=bs})end return self:IsRunning(bp)end function x:ReadyDispensers(
bp)if type(self.Stats.dispenserRetry)~='table'then self.Stats.dispenserRetry={}
end local bq=self.Stats.dispenserRetry local br=workspace:FindFirstChild('Toys')
local bs,bt,bu=self:Character()local bw,bx={},bp+bi local by=self:NearGlue()for
W,X in ipairs(n.Dispensers)do local Z=self.Config[X.key]==true and br and br:
FindFirstChild(X.name)local _=Z and Z:FindFirstChild('Cooldown')local bz=Z and Z
:FindFirstChild('Platform')if _ and bz and(X.lair==true)==by then local bA=
tonumber(bq[X.name])if bA and bA>bp and bA<=bp+bh then bq[X.name]=bA else bq[X.
name]=nil end local bB=math.max(self:DispenserWait(X.name,_.Value,bp),(bq[X.name
]or 0)-bp)if bB>0 then bx=math.min(bx,bp+bB)elseif self:ToyUsable(Z)==false or(X
.drops and self:FindMonster('Coconut Crab',true))then bx=math.min(bx,bp+bh)else
bw[#bw+1]={dispenser=X,toy=Z,distance=bu and(bu.Position-bz.Position).Magnitude
or 0}end end end table.sort(bw,function(bz,bA)return bz.distance<bA.distance end
)return bw,bx end function x:UseDispensers(bp,bq)local br=os.time()local bt=self
:NearGlue()if bt~=self.GlueNearby then self.NextDispenserCheck=nil self.
GlueNearby=bt end local bu=false if not bt and self:GlueDue(br)and not(bq and
bq())then bu=self:EnterGummyLair(bp,bq)if not self:IsRunning(bp)then return
false end if bu then self.NextDispenserCheck,self.GlueNearby=nil,true end end if
br<(self.NextDispenserCheck or 0)then return true end local bw,bx=self:
ReadyDispensers(br)for by,bz in ipairs(bw)do if bq and bq()then if not bu then
return true end break elseif not self:UseDispenser(bp,bz.dispenser,bz.toy,bq)
then return false end local bA=bz.toy:FindFirstChild('Cooldown')local bB=os.
time()local W=bA and self:DispenserWait(bz.dispenser.name,bA.Value,bB)or 0 local
X=tonumber(self.Stats.dispenserRetry[bz.dispenser.name])or 0 bx=math.min(bx,math
.max(bB+30,bB+W,X))end if bu and self:NearGlue()and self:IsRunning(bp)then self:
Log("Leaving the Gummy Bear's lair")self:ResetCharacter(bp,
"Leaving the Gummy Bear's lair")self.NextDispenserCheck,self.GlueNearby=nil,
false return self:IsRunning(bp)end self.NextDispenserCheck=math.max(bx,os.time()
+30)return self:IsRunning(bp)end local bp,bq=12.05,10 n.CondenseNectars={
'comforting','motivating','satisfying','refreshing','invigorating'}function n.
condenseList(br,bt,bu)local bw={}for bx,by in ipairs(n.CondenseNectars)do local
bz=by:sub(1,1):upper()..by:sub(2)if br['cond'..by]==true and(tonumber(bt[by])or
0)>bp and(tonumber(bu[bz..'Vial'])or 0)<bq then bw[#bw+1]=bz end end return bw
end function x:CondenseOne(br,bt)local function vials()return tonumber(self:
Inventory(true)[bt..'Vial'])or 0 end local bu=vials()local bw=self:Remote(
'NectarCondenser',bt)local bx=os.clock()+5 while bw and self:IsRunning(br)and os
.clock()<bx do task.wait(0.5)if vials()>bu then return true end end return false
end function x:CondenseNectar(br,bt)if not self.Config.condenser or os.time()<(
self.NextCondense or 0)then return true end local bu=os.time()local bw=tonumber(
self.Stats.condenseRetry)if bw and bw>bu and bw<=bu+bi then return true end self
.Stats.condenseRetry=nil self.NextCondense=bu+120 local bx=n.condenseList(self.
Config,self:NectarHours(),self:Inventory(true))if#bx==0 then return true end
local by=workspace:FindFirstChild('Toys')local bz=by and by:FindFirstChild(
'Nectar Condenser')local bA=bz and bz:FindFirstChild('Platform')self:SetStatus(
'Going to the Nectar Condenser')if not bA or not self:ReachToy(bA,br,bt)then if
self:IsRunning(br)and not(bt and bt())then self.Stats.condenseRetry=os.time()+bh
self:Log([[Could not reach the Nectar Condenser; trying again in 5 minutes]])end
return self:IsRunning(br)end for bB,W in ipairs(bx)do if bt and bt()then return
true end if not self.Config.condenser or not self.Config['cond'..W:lower()]then
continue end self:SetStatus('Condensing '..W..' Nectar')if not self:CondenseOne(
br,W)then if not self:IsRunning(br)then return false end self.Stats.
condenseRetry=os.time()+bi self:Log((
[[The Nectar Condenser did not give a %s Vial; trying again in 10 minutes]]):
format(W))return self:IsRunning(br)end self:Log((
'Condensed %s Nectar into a vial'):format(W))end return self:IsRunning(br)end
local br={{key='kb',option='killkb',name='King Beetle',spawner=
'King Beetle Cave',bees=0,origin=Vector3.new(178,5,188),entry=Vector3.new(182,4,
150),range=50,cooldown=86400,lootSeconds=12,babyField='Blue Flower Field'},{key=
'tb',option='killtb',name='Tunnel Bear',spawner='TunnelBear',bees=15,origin=
Vector3.new(709,6,-42),entry=Vector3.new(403,7,-37),range=200,cooldown=172800,
lootSeconds=10,babyField='Pineapple Patch'},{key='crab',option='killcrab',name=
'Coconut Crab',spawner='CoconutCrab',bees=35,origin=Vector3.new(-258,106,483),
entry=Vector3.new(-450,123,483),range=140,cooldown=129600,lootSeconds=40,
babyField='Pepper Patch'}}x.Bosses=br function x:BossCooldown(bt)if not self.
MonsterTools then pcall(function()self.MonsterTools=require(g.ClientMonsterTools
)end)end if not self.MonsterTypes then pcall(function()self.MonsterTypes=
require(g.MonsterTypes).GetTypes()end)end local bu=bt.cooldown or({[
'King Beetle Cave']=86400,TunnelBear=172800,CoconutCrab=129600})[bt.spawner]
local bw=0 if self.MonsterTools then local bx,by=pcall(self.MonsterTools.
GetSpawner,bt.spawner)local bz=bx and by and by:FindFirstChild('MonsterType')
local bA=bz and self.MonsterTypes and self.MonsterTypes[bz.Value]if bA and bA.
Stats then bu=bA.Stats.RespawnCooldown or bu end local bB,W=pcall(self.
MonsterTools.GetMonsterCooldownReduction)if bB then bw=n.number(W,0,0,1)end end
local bx=n.number((self:Cache().MonsterTimes or{})[bt.spawner],0,0)return math.
max(0,bx+(bu or 86400)*(1-bw)-os.time())end function x:RewardIcons()if not self.
RewardTokenIcons then self.RewardTokenIcons=table.clone(n.RewardIcons)for bt,bu
in pairs(self.EggTypes or{})do for bw,bx in ipairs({'Icon','ProportionateIcon'})
do local by=type(bu)=='table'and bu[bx]local bz=type(by)=='string'and by:match(
'%d+')if bz then self.RewardTokenIcons[bz]=true end end end end return self.
RewardTokenIcons end function x:RecordSproutDrops(bt,bu,bw)local bx,by,bz=self:
Character()if not bz or not bt then return end local bA,bB=bw or self:
LootValues(),{}local W=bt.CFrame for X in pairs(self:TrackedTokens())do if X.
Parent and X:IsA('BasePart')and X.Transparency<0.1 then local Z=W:
PointToObjectSpace(X.Position)if math.abs(Z.X)<=bt.Size.X/2+7 and math.abs(Z.Z)
<=bt.Size.Z/2+7 then local _=self:TokenIcon(X)local bC=bA[_]bB[#bB+1]={icon=_,v=
bC and math.floor(bC[1]*100+0.5)/100 or nil,r=bC and bC[2]~=math.huge and bC[2]
or nil,x=math.floor((X.Position.X-bz.Position.X)*10+0.5)/10,z=math.floor((X.
Position.Z-bz.Position.Z)*10+0.5)/10}end end end if#bB==0 then return end local
bC=self.Prefix..'.'..(bu or'sprout')..'drops.json'local X=self:Read(bC,{})if
type(X)~='table'then X={}end table.insert(X,{field=bt.Name,at=os.time(),drops=bB
})while#X>30 do table.remove(X,1)end self:Write(bC,X)end function x:LootValues()
if not self.SproutLootValues then self.SproutLootValues=n.lootTable(self.
EggTypes)end return self.SproutLootValues end function x:MondoLootValues()if not
self.MondoLootBase then local bt pcall(function()local bu=require(g.Stickers.
StickerTypes)bt=type(bu.GetTypes)=='function'and bu.GetTypes()or bu end)self.
MondoLootBase=n.lootTable(self.EggTypes,n.MondoLootOrder,bt)end local bt=table.
clone(self.MondoLootBase)local bu=self:Inventory()for bw,by in pairs(n.
MondoLootCaps)do if(tonumber(bu[bw])or 0)>=by then for bz,bA in ipairs(n.
SproutLoot[bw]or{})do bt[bA]={0,math.huge}end end end return bt end function x:
NoteUnknownLoot(bt)self.UnknownLoot=self.UnknownLoot or{}if bt==''or bt==
'1629547638'or self.UnknownLoot[bt]or(self.UnknownLootCount or 0)>=50 then
return end self.UnknownLoot[bt]=os.time()self.UnknownLootCount=(self.
UnknownLootCount or 0)+1 self:Write(self.Prefix..'.unranked.json',self.
UnknownLoot)end function x:PickSproutLoot(bt,bu,bw,by,bz,bA)if#bt==0 then self.
LootTarget=nil return nil end local bB=bw and bw:FindFirstChildOfClass(
'Humanoid')local bC=bB and bB.WalkSpeed or 0 for W,X in ipairs(n.pickLoot(bt,bu,
bC>0 and bC or 30,self.LootTarget,bA))do if self:SafePosition(X.position,nil,by)
then local Z=self:FieldPathSafe(bu,X.position,by)if Z or bz then self.LootTarget
=X.token return{X.token,X.icon,not Z}end end end self.LootTarget=nil return nil
end local bt='1629547638'local bu,bw=1.5,1 function x:TokenTaken(by)local bz=
self.TokenPickupFailures and self.TokenPickupFailures[by]if bz and bz.untilAt
then if os.clock()<bz.untilAt then return true end self.TokenPickupFailures[by]=
nil end local bA=self.TokenTracker and self.TokenTracker.rest and self.
TokenTracker.rest[by]return bA~=nil and by.Position.Y-bA>bw end function x:
TrackedTokens()local by=self.TokenTracker if not by then by={tokens={},folders={
},rest={}}self.TokenTracker=by end local bz for bA,bB in ipairs({'Collectibles',
'TreasureCollectibles'})do local bC=workspace:FindFirstChild(bB)if bC and
typeof(bC)~='Instance'then bz=bz or{}for W,X in ipairs(bC:GetChildren())do if X:
IsA('BasePart')then bz[X]=true end end bC=nil end local W=by.folders[bB]if W==bC
then continue end local function forget(X)by.tokens[X],by.rest[X]=nil,nil self.
SeenTokens[X]=nil if self.TokenIconCache then self.TokenIconCache[X]=nil end if
self.CountedTokens then self.CountedTokens[X]=nil end if self.
TokenPickupFailures then self.TokenPickupFailures[X]=nil end end if W then for X
,Z in pairs(by.tokens)do if Z==W then forget(X)end end end by.folders[bB]=bC
self:WatchFolder(bB,bC,function(X)if X.Parent~=bC or by.folders[bB]~=bC or not X
:IsA('BasePart')then return end by.tokens[X]=bC task.delay(bu,function()if by.
tokens[X]==bC and X.Parent==bC then by.rest[X]=X.Position.Y end end)end,function
(X)if by.tokens[X]==bC then forget(X)end end)if bC then for X,Z in ipairs(bC:
GetChildren())do if Z:IsA('BasePart')then by.tokens[Z]=bC end end end end if bz
then for bA in pairs(by.tokens)do bz[bA]=true end return bz end return by.tokens
end function x:FieldTokenScan(by)local bz,bA,bB,bC=by.options,by.frame,by.halfX,
by.halfZ local W,X,Z,_,bD=by.origin,by.range,by.rootPosition,by.now,by.hazards
local bE,bF,bG,bH=by.sprout,by.lootValues,by.rewards,by.iconCache local bI,bJ,bK
,bL,bM,bN=nil,math.huge,nil,math.huge,0,false local bO={}for bP,bQ in ipairs({
self:TrackedTokens()})do for bR in pairs(bQ)do if bR.Parent and bR.Transparency<
0.1 and not self:TokenTaken(bR)then local bS=bR.Position local bT=true if bA
then local bU=bA:PointToObjectSpace(bS)bT=math.abs(bU.X)<=bB and math.abs(bU.Z)
<=bC and math.abs(bU.Y)<=12 elseif W then bT=math.abs(bS.Y-W.Y)<12 end if bT and
W and X then bT=(bS-W).Magnitude<=X end if bT and bz.checkheight then bT=math.
abs(bS.Y-Z.Y)<6 end if bT then local bU=bH[bR]if not bU then bU=self:TokenIcon(
bR)if bU~=''then bH[bR]=bU end end if bE then local bV=bF[bU]if not bV then self
:NoteUnknownLoot(bU)elseif bV[1]>0 then bN=true if _-(self.SeenTokens[bR]or-10)
>=0.8 then bO[#bO+1]={position=bS,value=bV[1],rank=bV[2],token=bR,icon=bU,
preferred=not bz.lootValues and n.sproutPriority(self.Config,bU)}end end
continue end local bV=bG[bU]==true local bW=bU==bt local bX=bz.priorityIcon==bU
local bY if bz.combatIcons then bY=not bz.recovering and(bW or bX or bz.
combatIcons[bU])elseif bz.loot then bY=bV or bX or bW else bY=bz.honey~=false or
not n.lootSkipped(bU)end bN=bN or bV or(bz.completeDrops and bY and not bW)if bY
and not bW then bM+=1 end if bY and _-(self.SeenTokens[bR]or-10)>=0.8 and not(bW
and bz.noLink)then local bZ=self:SafePosition(bS,nil,bD)local b_=bZ and self:
FieldPathSafe(Z,bS,bD)if b_ or(bA and bZ)then local b0=Vector3.new(bS.X-Z.X,0,bS
.Z-Z.Z).Magnitude+(b_ and 0 or 25)if bX then b0-=200000 elseif bV and(bz.loot or
not bz.ignoreprio)then local b1=bF[bU]b0-=(b1 and b1[2]<=n.LOOT_TOP_RANK)and
1800 or 1000 end local b1={bR,bU,not b_}if bW then if b0<bL then bK,bL=b1,b0 end
elseif b0<bJ then bI,bJ=b1,b0 end end end end end end end return{best=bI,
bestScore=bJ,link=bK,linkScore=bL,others=bM,pending=bN,candidates=bO}end
function x:CollectChosenToken(by,bz,bA,bB,bC,bD,bE,bF,bG)local bH,bI,bJ=by[1],by
[2],by[3]self.SeenTokens[bH]=os.clock()local bK if not bD.combatIcons and n.
tweenLoot(self.Config,bI)then bK=self:MoveTo(bH.Position,bA,true,nil,bD.
interrupt)elseif bJ then bK=self:WalkFieldDetour(bz,bH,bA,bB,bC,bD.radius,bD.
interrupt,bD.edge,bF,bG)elseif bE then bK=self:WalkFieldPoint(bH.Position,bA,bB,
bH,bC,bD.radius,bD.interrupt,bF,bG)else bK=self:WalkBossPoint(bH.Position,bA,bD.
radius or 2,bB,bD.interrupt,true,bH)end local bL,bM,bN=self:Character()if not bK
then self.SeenTokens[bH]=os.clock()+1 elseif not bH.Parent or(bN and(bH.Position
-bN.Position).Magnitude<=6)then self.SeenTokens[bH]=os.clock()+2 end local bO=bK
and bN and bH.Parent and(bH.Position-bN.Position).Magnitude<=4 self:
ObserveTokenPickup(bH,bA,bO==true)end function x:AtlasFarmStep(by,bz,bA)local bB
=bA.character or select(1,self:Character())if not self:BossAlive(bB,bz)or(bA.
interrupt and bA.interrupt())then d.RunService.Heartbeat:Wait()return false,
false end local bC=by and not bA.ignorefield if bC then pcall(self.
GhostFieldObstacles,self,by)end if bC and bA.skipFieldApproach and bA.
returnWhenOff then local bD,bE,bF=self:Character()if bF and self:OffField(by,bF.
Position,bA.returnWhenOff)and not self:GoToField(by,bz,bA.interrupt)then d.
RunService.Heartbeat:Wait()return false,false end end if bC and not bA.
skipFieldApproach then local bE,bF,bG=self:Character()local bH=self:Field(bG.
Position)if(bH~=by or math.abs(bG.Position.Y-by.Position.Y)>=12)and not self:
GoToField(by,bz)then d.RunService.Heartbeat:Wait()return false,false end end
local bF,bG,bH=self:Character()if not bH then d.RunService.Heartbeat:Wait()
return false,false end if bA.dig then self:Dig()end local function 
refreshHazards()local bI=self:Hazards(bA.avoidRadius)local bJ=bA.avoid if type(
bJ)=='function'then bJ=bJ(self)end for bK,bM in ipairs(bJ or{})do bI[#bI+1]=bM
end return bI end local bI=refreshHazards()local bJ=bA.combatIcons and 0.05 or
nil if bC and(bA.combatIcons or not bA.skipFieldApproach or self:Field(bH.
Position)==by)and self:EscapeFieldMobs(by,bz,bB,bI,refreshHazards,bA.interrupt,
bA.combatIcons~=nil)then return false,true end if bA.recovering and bA.
combatIcons then task.wait(0.05)return false,false end local bK=self:
RewardIcons()self.TokenIconCache=self.TokenIconCache or{}local bM=self.
TokenIconCache local bN,bO,bP if bC then bN=by.CFrame bO,bP=by.Size.X/2+(bA.edge
or 1),by.Size.Z/2+(bA.edge or 1)end local bQ,bR=bH.Position,os.clock()local bS,
bT=bA.origin,bA.range local bU=bA.loot and bA.sprout local bV=bA.lootValues or
self:LootValues()local bW=self:FieldTokenScan({options=bA,frame=bN,halfX=bO,
halfZ=bP,origin=bS,range=bT,rootPosition=bQ,now=bR,hazards=bI,sprout=bU,
lootValues=bV,rewards=bK,iconCache=bM})local bX,bY,bZ,b_,b0,b1=bW.best,bW.
bestScore,bW.link,bW.linkScore,bW.others,bW.pending local W=bW.candidates if bU
then bX=self:PickSproutLoot(W,bQ,bB,bI,bN,bA.topRank)end local X=bX if bZ and(bA
.combatIcons or b0>0)then X=bZ end if not bA.loot and not bA.recovering and not(
bA.combatIcons and X==bZ and bZ~=nil)then local Z=self:PreciseTarget(bH,function
(Z)if bN then local _=bN:PointToObjectSpace(Z)if math.abs(_.X)>bO or math.abs(_.
Z)>bP or math.abs(_.Y)>12 then return false end elseif bS and math.abs(Z.Y-bS.Y)
>=12 then return false end if bS and bT and(Z-bS).Magnitude>bT then return false
end return self:SafePosition(Z,nil,bI)and self:FieldPathSafe(bQ,Z,bI)end)local _
=X==bZ and b_ or bY local b2=Z and Vector3.new(Z.Position.X-bQ.X,0,Z.Position.Z-
bQ.Z).Magnitude-1500 if Z and b2<_ then self.TouchedPrecise[Z]=os.clock()if bN
then self:WalkFieldPoint(Z.Position,bz,bB,nil,bI,2,bA.interrupt,refreshHazards,
bJ)else self:WalkBossPoint(Z.Position,bz,2,bB,bA.interrupt)end d.RunService.
Heartbeat:Wait()return true,b1 end end if X then self:CollectChosenToken(X,by,bz
,bB,bI,bA,bN,refreshHazards,bJ)d.RunService.Heartbeat:Wait()return true,b1 end
if bN and not bA.noroam and not bA.loot then for b2=1,20 do local Z=(math.
random()*2-1)*math.max(1,bO-4)local _=(math.random()*2-1)*math.max(1,bP-4)local
b3=bN:PointToWorldSpace(Vector3.new(Z,0,_))b3=Vector3.new(b3.X,bQ.Y,b3.Z)if(b3-
bQ).Magnitude>6 and(not bS or not bT or(b3-bS).Magnitude<=bT)and self:
SafePosition(b3,nil,bI)and self:FieldPathSafe(bQ,b3,bI)then local b4=os.clock()+
1 self:WalkFieldPoint(b3,bz,bB,nil,bI,3,function()return os.clock()>b4 or(bA.
interrupt and bA.interrupt())end,refreshHazards,bJ)d.RunService.Heartbeat:Wait()
return false,b1 end end end d.RunService.Heartbeat:Wait()return false,b1 end
function x:AtlasLoot(by,bz,bA,bB,bC)bC=table.clone(bC or{})bC.loot,bC.character=
true,bB local bG,bH=os.clock(),self.Stats.s.tokens local bI,bJ,bK=bC.minSeconds
or math.min(bz,5),bG+bz+15,bG local bM,bN=0,false while self:BossAlive(bB,bA)do
local bO,bP=self:AtlasFarmStep(by,bA,bC)local bQ=os.clock()if bO or bP then bK=
bQ end if bQ>=bM then bM=bQ+1 bN=self.Config~=nil and self.Config.room~=''and a0
~=nil and a0:NextEvent()~=nil end local bR=bQ-bG if not bP and(bR>=bz or(bR>=bI
and bQ-bK>=2.5)or(bN and bR>=bI and bQ-bK>=0.5))then self:CancelMovement()return
self.Stats.s.tokens-bH,true end if bQ>=bJ then self:CancelMovement()return self.
Stats.s.tokens-bH,false end end self:CancelMovement()return self.Stats.s.tokens-
bH,false end function x:ClearBossResources()if self.CrabConnection then self.
CrabConnection:Disconnect()self.CrabConnection=nil end if self.BossRamp then
self.BossRamp:Destroy()self.BossRamp=nil end end function x:EnterBossArena(by,bz
,bA)self:SetStatus('Going to '..by.name)if by.key=='crab'then local bB=workspace
.FlowerZones:FindFirstChild('Coconut Field')if not bB then return false end
local bC=self:CreatePlatform(bB,0,by.origin)bC.Size=Vector3.new(bB.Size.X,1,bB.
Size.Z)local bG,bH,bI=self:Character()if not bI then return false end if(bI.
Position-by.origin).Magnitude>50 and self:Field(bI.Position)~=bB then if not
self:MoveTo(by.entry,bz,true)or not self:BossPause(8,bz,bA)then return false end
end return self:BossAlive(bA,bz)and self:MoveTo(by.origin+Vector3.new(0,4,0),bz,
true)end local bB,bC,bH=self:Character()if not bH then return false end if by.
key=='tb'then if bH.Position.Y>20 or bH.Position.X<260 then local bI=Instance.
new('Part')bI.Name,bI.Anchored,bI.CanCollide,bI.Transparency=
'BubbleHopTunnelRamp',true,true,1 bI.Position,bI.Orientation,bI.Size=Vector3.
new(284.25,75,-61),Vector3.new(135,0,0),Vector3.new(10,1,30)bI.Parent,self.
BossRamp=workspace,bI if not self:MoveTo(Vector3.new(284,66,-72),bz)then return
false end if not self:WalkBossPoint(Vector3.new(284,88,-51),bz,3,bA)then return
false end if not self:BossPause(0.2,bz,bA)then return false end if not self:
WalkBossPoint(Vector3.new(284,88,-46),bz,2,bA)then return false end local bJ=os.
clock()+8 repeat if not self:BossAlive(bA,bz)then return false end local bK,bM=
self:Character()local bN=Vector3.new(284-bH.Position.X,0,-46-bH.Position.Z)bM:
Move(bN.Magnitude>0.75 and bN.Unit or Vector3.zero,false)if bN.Magnitude<=0.75
then local bO=bH.AssemblyLinearVelocity bH.AssemblyLinearVelocity=Vector3.new(0,
bO.Y,0)end d.RunService.Heartbeat:Wait()bK,bK,bH=self:Character()until not bH or
bH.Position.Y<15 or os.clock()>bJ if not bH or bH.Position.Y>=15 then return
false end end return self:WalkBossPoint(by.entry,bz,8,bA)end if bH.Position.Z<
140 or bH.Position.Y>20 then local bI=workspace:FindFirstChild('Decorations')bI=
bI and bI:FindFirstChild('Misc')local bJ=bI and bI:FindFirstChild(
'Blue Flower 5')local bK=bJ and Vector3.new(227,4,120)or Vector3.new(219,4,125)
if not self:MoveTo(bK,bz)or not self:BossPause(0.35,bz,bA)then return false end
local bM,bN=self:Character()if not bN then return false end bN.Jump=true if bJ
and not self:WalkBossPoint(Vector3.new(219,18,132),bz,2,bA)then return false end
if not self:WalkBossPoint(Vector3.new(219,4,150),bz,2,bA)then return false end
end return self:WalkBossPoint(by.entry,bz,8,bA)end function x:WaitOwnBoss(by,bz,
bA)local bC=os.clock()+5 repeat local bH=workspace:FindFirstChild('Monsters')for
bI,bJ in ipairs(bH and bH:GetChildren()or{})do local bK=bJ:FindFirstChild(
'Target')local bM=bJ:FindFirstChild('HumanoidRootPart')local bN=bJ:
FindFirstChildOfClass('Humanoid')if bJ.Name:find(by.name,1,true)and bK and(bK.
Value==e or bK.Value==bA)and bM and bN and bN.Health>0 then return bJ,bN end end
d.RunService.Heartbeat:Wait()until not self:BossAlive(bA,bz)or os.clock()>bC
return nil end function x:GroundBossFight(by,bz,bA,bC,bH)local bI,bJ=n.
BossRoutes[by.key],1 local function ended()return not bz.Parent or bA.Health<=0
end while self:BossAlive(bH,bC)and not ended()do for bK,bM in ipairs(bI[bJ])do
if ended()or not self:BossAlive(bH,bC)then break end local bN=self:
WalkBossPoint(Vector3.new(table.unpack(bM)),bC,8,bH,ended)if not bN and not
ended()then return false end end if not ended()then if by.key=='tb'then while
self:BossAlive(bH,bC)and not ended()do local bK,bM,bN=self:Character()local bO=
self:Position(bz)if not bN or not bO then return false end if Vector3.new(bO.X-
bN.Position.X,0,bO.Z-bN.Position.Z).Magnitude<25 then break end d.RunService.
Heartbeat:Wait()end else self:BossPause(1,bC,bH,ended)end end bJ=bJ==#bI and(by.
key=='tb'and 3 or 2)or bJ+1 end return self:BossAlive(bH,bC)and ended()end
function x:CrabWalkFight(by,bz,bA,bC,bH)local bI=by:FindFirstChild(
'HumanoidRootPart')local bJ=workspace:FindFirstChild('Particles')local bM=0
local bN={}local bO=bJ and bJ.ChildAdded:Connect(function(bO)if bO.Name==
'WarningDisk'and bO:IsA('BasePart')and bO.Size.X>38 then bN[bO]=true bM+=1 end
end)self.CrabConnection=bO while self:BossAlive(bH,bC)and by.Parent and bz.
Health>0 do local bP=bI and bI.Parent and bI.Position or self:Position(by)if not
bP then break end self:UseOil('Coconut Crab')local bQ={{position=bP,radius=50}}
for bR=1,5 do bQ[#bQ+1]={position=bP+Vector3.new(30*bR,0,0),radius=30}bQ[#bQ+1]=
{position=bP-Vector3.new(30*bR,0,0),radius=30}end if bM==0 or bM>=8 then bM=0
for bR=1,4 do bQ[#bQ+1]={position=bP+Vector3.new(0,0,40*bR),radius=40}bQ[#bQ+1]=
{position=bP-Vector3.new(0,0,40*bR),radius=40}end end for bR in pairs(bN)do if
bR.Parent then bQ[#bQ+1]={position=bR.Position,radius=bR.Size.X/2+3}else bN[bR]=
nil end end self:AtlasFarmStep(bA,bC,{character=bH,avoid=bQ})end if bO and self.
CrabConnection==bO then bO:Disconnect()self.CrabConnection=nil end return self:
BossAlive(bH,bC)end function x:FightBoss(by,bz)local bA=select(1,self:Character(
))if not bA or not self:IsRunning(bz)then return false end local bC,bH=xpcall(
function()if not self:AcquireBabyLove(by.name,by.babyField,bz,bA)then return
false end local bC=table.clone(self:Inventory(true))local bH=by.key=='crab'and
self.Config.crabmethod=='Walk'local bI=workspace.FlowerZones:FindFirstChild(
'Coconut Field')if bH then self:SetStatus('Going to '..by.name)if not bI or not
self:GoToField(bI,bz)then return false end elseif not self:BossAlive(bA,bz)or
not self:EnterBossArena(by,bz,bA)then return false end local bJ,bM=self:
WaitOwnBoss(by,bz,bA)if not bJ then self:Log(by.name..
' did not spawn for this account')return false end local bN=bJ:FindFirstChild(
'HumanoidRootPart')local bO=os.clock()self:SetStatus('Fighting '..by.name)if bH
then if not self:CrabWalkFight(bJ,bM,bI,bz,bA)then return false end elseif by.
key=='crab'then local bP=workspace.FlowerZones:FindFirstChild('Coconut Field')
while self:BossAlive(bA,bz)and bJ.Parent and bM.Health>0 do local bQ,bR,bS=self:
Character()if math.abs(bS.Position.Y-by.origin.Y)>10 then if not self:MoveTo(by.
origin+Vector3.new(0,4,0),bz,true)then return false end end self:UseOil(
'Coconut Crab')self:BossFieldStep(bP,bz,{character=bA,origin=by.origin,range=30,
minY=by.origin.Y-8})end self:DestroyPlatform()if not self:BossAlive(bA,bz)then
return false end if not self:MoveTo(bP.Position+Vector3.new(0,3,0),bz,true)then
return false end elseif not self:GroundBossFight(by,bJ,bM,bz,bA)then return
false end if bM.Health>0 and self:BossCooldown(by)==0 then self:Log(by.name..
' disappeared without a confirmed defeat')return false end if not self:
BossAlive(bA,bz)then return false end self:SetStatus('Collecting '..by.name..
' loot')local bP=by.key=='crab'and workspace.FlowerZones['Coconut Field']or nil
self.PendingBossLoot={boss=by,origin=bP and bP.Position+Vector3.new(0,3,0)or(bN
and bN.Position)or by.origin,field=bP,before=bC,started=bO}return self:
FinishBossLoot(bz,bA)end,debug.traceback)if self.Generation==bz then self:
CancelMovement()self:ClearBossResources()self:DestroyPlatform()end if not bC
then self:Log('Boss fight failed: '..tostring(bH))return false end return bH end
function x:FinishBossLoot(by,bz)local bA=self.PendingBossLoot if not bA then
return true end bz=bz or select(1,self:Character())if not bz or not self:
BossAlive(bz,by)then return false end local bC=bA.boss self:SetStatus(
'Collecting '..bC.name..' loot')local bH,bI=self:AtlasLoot(bA.field,bC.
lootSeconds,by,bz,{origin=bC.key=='kb'and bC.origin or(not bA.field and bA.
origin or nil),range=not bA.field and bC.range or nil,honey=not bA.field,
ignoreprio=not bA.field,checkheight=bC.key=='tb',minSeconds=bC.key=='kb'and 10
or nil,radius=bC.key=='kb'and 1.25 or nil,completeDrops=bC.key=='kb'})if(not bI
or not self:BossAlive(bz,by))and not self:LootGiveUp(bA,by,bC.name)then return
false end self.Stats.s.boss[bC.key]=n.number(self.Stats.s.boss[bC.key],0,0)+1
self.Stats.tboss[bC.key]=n.number(self.Stats.tboss[bC.key],0,0)+1 self:
RecordLoot('boss',bA.before)self:Event('boss',bC.name..' defeated',{Boss=bC.key,
Duration=os.clock()-bA.started})self.BossDone[bC.key],self.PendingBossLoot=true,
nil return true end function x:ManageBosses(by,bz)if not self:FinishBossLoot(by)
then return false end local bA=self:OwnHive()if(not bA and#self:EnabledModes()>0
)or self:BackoffLeft('bosses')>0 then return self:IsRunning(by)end for bC,bH in
ipairs(br)do if not self:IsRunning(by)then return false end if bz and bz()then
return true end if self.Config[bH.option]and not self.BossDone[bH.key]and self:
BackoffLeft('boss:'..bH.key)==0 and self:BeeCount()>=bH.bees and self:
BossCooldown(bH)==0 then if not bA then if not self:ClaimHive(by)then self:
BackoffFail('bosses')return false end bA=true end if not self:FightBoss(bH,by)
then local bI,bJ=self:BackoffFail('boss:'..bH.key)if bI>=2 then self:Log((
'%s failed %d times; retrying in %d min'):format(bH.name,bI,math.floor(bJ/60)))
self:Save()end return false end self:BackoffClear('boss:'..bH.key)self.BossDone[
bH.key]=true end end return self:IsRunning(by)end function x:WatchPerformance(by
,bz)self.PerformanceGuards=self.PerformanceGuards or{}local bA=self.
PerformanceGuards[by]if not bA then bA={writing=false,connections={},watched={}}
self.PerformanceGuards[by]=bA end if bz==nil or bA.watched[bz]then return bA end
bA.watched[bz]=true pcall(function()bA.connections[bz]=by:
GetPropertyChangedSignal(bz):Connect(function()if bA.writing or self.
PerformanceGuards[by]~=bA then return end local bC=self.PerformanceTargets[by]
local bH=bC and bC[bz]if not bH then return end local bI,bJ=pcall(function()
return by[bz]end)if bI and bJ~=bH.value then self.PerformanceChanges[by][bz]=bJ
bA.writing=true pcall(function()by[bz]=bH.value end)bA.writing=false end end)end
)return bA end function x:FireflyNight()local by=d.Lighting.ClockTime return by
>=19 or by<=5 end function x:FindFireflies()if not self.Config.hopfireflies or
not self:FireflyNight()or os.clock()<(self.FireflyRetry or 0)then return nil end
local by=workspace:FindFirstChild('NPCBees')local bz,bA,bC=self:Character()if
not by or not bC then return nil end local bH=os.clock()self.FireflySeen=self.
FireflySeen or{}for bI,bJ in pairs(self.FireflySeen)do if bH-bJ>=2 or not bI.
Parent then self.FireflySeen[bI]=nil end end local bI,bJ,bM for bN,bO in ipairs(
by:GetChildren())do local bP=bO.Name=='Firefly'and bO:FindFirstChild(
'BodyVelocity')if bP and bP.Velocity.Magnitude<0.01 and bO:IsA('BasePart')and
not self.FireflySeen[bO]then local bR=(bC.Position-bO.Position).Magnitude if not
bM or bR<bM then local bS=self:Field(bO.Position)if bS and math.abs(bO.Position.
Y-bS.Position.Y)<15 and self:FieldAllowed(bS)then bI,bJ,bM=bO,bS,bR end end end
end return bI,bJ end function x:FarmFireflies(by,bA)local function stopped()
return not self:IsRunning(bA)or not self.Config.hopfireflies or not self:
FireflyNight()end self:SetStatus('Following Fireflies at '..by.Name)if not self:
GoToField(by,bA,stopped)then self.FireflyRetry=os.clock()+5 return end local bC,
bH=self:FindFireflies()if not bC or bH~=by or stopped()then return end local bI,
bJ,bM=self:Character()if not bM then return end local bN=bC.Position local bO=
Vector3.new(bN.X,bM.Position.Y,bN.Z)local bP=self:Hazards()if(bM.Position-bO).
Magnitude>3 and self:FieldPathSafe(bM.Position,bO,bP)then local bR=os.clock()+3
self:WalkFieldPoint(bO,bA,bI,nil,bP,2,function()return stopped()or not bC.Parent
or os.clock()>=bR or(bC.Position-bN).Magnitude>7 end)end self.FireflySeen[bC]=os
.clock()self.FireflyWaitUntil=os.clock()+6 if stopped()then return end self:
SetStatus('Collecting Firefly drops at '..by.Name)local bR,bS=os.clock()+2,self.
Stats.s.tokens local bT={loot=true,character=bI,origin=bO,range=30,priorityIcon=
'2306224708',skipFieldApproach=true,interrupt=function()return stopped()or os.
clock()>=bR end}while not bT.interrupt()and self:BossAlive(bI,bA)do local bU,bV=
self:AtlasFarmStep(by,bA,bT)if not bV and os.clock()>=bR-1.5 and self:
FindFireflies()then break end end if self:IsRunning(bA)then self:CancelMovement(
)end if self.Stats.s.tokens>bS then local bU=self.Stats.s bU.fireflies=(
tonumber(bU.fireflies)or 0)+1 end end function x:ChangeProperty(by,bA,bC)local
bH,bI=pcall(function()return by[bA]end)if not bH or bI==nil then return false
end self.PerformanceTargets=self.PerformanceTargets or{}local bJ=self.
PerformanceChanges[by]if not bJ then bJ={}self.PerformanceChanges[by]=bJ end if
bJ[bA]==nil then bJ[bA]=bI end local bM=self.PerformanceTargets[by]if not bM
then bM={}self.PerformanceTargets[by]=bM end bM[bA]={value=bC}local bN=self:
WatchPerformance(by,bA)bN.writing=true local bO=pcall(function()if by[bA]~=bC
then by[bA]=bC end end)bN.writing=false if not bO then self:RevertProperty(by,bA
)end return bO end function x:RevertProperty(by,bA)local bC=self.
PerformanceChanges[by]if not bC or bC[bA]==nil then return end local bH=self.
PerformanceGuards and self.PerformanceGuards[by]local bI=bH and bH.connections[
bA]if bI then pcall(bI.Disconnect,bI)end if bH then bH.connections[bA],bH.
watched[bA]=nil,nil end local bJ=bC[bA]bC[bA]=nil if self.PerformanceTargets and
self.PerformanceTargets[by]then self.PerformanceTargets[by][bA]=nil end pcall(
function()by[bA]=bJ end)if next(bC)==nil then self.PerformanceChanges[by]=nil if
self.PerformanceTargets then self.PerformanceTargets[by]=nil end if self.
PerformanceGuards then self.PerformanceGuards[by]=nil end end end function x:
SetVisual(by,bA,bC,bH)if by==nil then return end if bH then self:ChangeProperty(
by,bA,bC)else self:RevertProperty(by,bA)end end function x:StopVisualWatchers()
for by,bA in pairs(self.VisualConnections or{})do pcall(bA.Disconnect,bA)end
self.VisualConnections={}end function x:RestorePerformance()self.
PerformanceSweep=(self.PerformanceSweep or 0)+1 self:StopVisualWatchers()for by,
bA in pairs(self.PerformanceGuards or{})do for bC,bH in pairs(bA.connections)do
pcall(bH.Disconnect,bH)end end if self.PerformanceGuards then table.clear(self.
PerformanceGuards)end if self.PerformanceTargets then table.clear(self.
PerformanceTargets)end for by,bA in pairs(self.PerformanceChanges)do for bC,bH
in pairs(bA)do pcall(function()by[bC]=bH end)end end table.clear(self.
PerformanceChanges)pcall(function()d.RunService:Set3dRenderingEnabled(true)end)
end local by={'Amulets','Shell Amulets','Stickbug Amulets','BallArrowFolder',
'BoostBalls','Campsite','ClassicMinigame','Cubs','Faces','FieldDecos','Frame',
'Frogs','Goo','Paths','Invisible Walls','Leaderboards','Territories',
'TheGamesEvent','TheGames_WideBanners','Bee Bear Hive','Noob Bear','OnettNPC',
'Pro Bear','Top Bear','BuckoAtHQ','RileyAtHQ','Honey','Lion'}local bA={
'35ZoneCave','BubbleWandChimney','TreatBooth','Coconut Field','Pepper Patch',
'Pine Tree','SpiderCave','Petal Shop','JumpGames','PEggMaze'}local bC={
'Dandelion','Clover','Rose','Sign','Glider'}local bH={Bamboo=true,Bush=true,
Mushroom=true}n.ATLAS_DECORATION_NODES={3263,3264,3265}local function destroy(bI
,bJ)local bM=bI and bI:FindFirstChild(bJ)if bM then pcall(bM.Destroy,bM)return 1
end return 0 end function x:DestroyDecorations()local bI=0 for bJ,bM in ipairs(
by)do bI+=destroy(workspace,bM)end bI+=destroy(workspace:FindFirstChild('Map'),
'Fences')bI+=destroy(workspace:FindFirstChild('HiveDeco'),'HiveModels')local bJ=
workspace:FindFirstChild('Decorations')if bJ then local bM=bJ:FindFirstChild(
'Misc')for bN,bO in ipairs(bM and bM:GetChildren()or{})do if bH[bO.Name]or bO.
Name:find('Blue Flower',1,true)then pcall(bO.Destroy,bO)bI+=1 end end for bN,bO
in ipairs(bA)do bI+=destroy(bJ,bO)end for bN,bO in ipairs(bJ:GetChildren())do
local bP=bO.Name local bR=bP=='ShopWord'for bS,bT in ipairs(bC)do bR=bR or bP:
find(bT,1,true)~=nil end if bR then pcall(bO.Destroy,bO)bI+=1 end end end for bM
,bN in ipairs(workspace:GetChildren())do if bN:IsA('BasePart')and bN.
CollisionGroup=='BoostBallBarrier'then pcall(bN.Destroy,bN)bI+=1 end end self.
DecorationsDestroyed=true if self.AtlasGraph then n.atlasRemoveNodes(self.
AtlasGraph,n.ATLAS_DECORATION_NODES)end return bI end local function keepObject(
bI,bJ)for bM,bN in ipairs(bJ)do if bI==bN or bI:IsDescendantOf(bN)then return
true end end local bM=bI:FindFirstAncestorOfClass('Model')return bM~=nil and d.
Players:GetPlayerFromCharacter(bM)~=nil end local bI,bJ=0.004,25 function x:
FlattenMap()local bM=self.PerformanceSweep task.spawn(function()local bN={}for
bO,bP in ipairs({'Collectibles','TreasureCollectibles','Particles','Toys',
'Planters','Sprouts','Bees','NPCBees','Monsters','Gadgets'})do local bR=
workspace:FindFirstChild(bP)if bR then bN[#bN+1]=bR end end local bO,bP=os.
clock(),0 local bR=workspace:GetChildren()while#bR>0 do local bS=table.remove(bR
)if bP%bJ==0 and os.clock()-bO>=bI then task.wait()bO=os.clock()if self.
PerformanceSweep~=bM or not self:OwnsClient()then return end end bP+=1 if bS.
Parent and not keepObject(bS,bN)then for bT,bU in ipairs(bS:GetChildren())do bR[
#bR+1]=bU end pcall(function()if bS:IsA('BasePart')then if bS.CollisionGroup==
'BoostBallBarrier'then bS:Destroy()else bS.Material,bS.Reflectance=Enum.Material
.Plastic,0 end elseif bS:IsA('Decal')or bS:IsA('Texture')then bS:Destroy()elseif
bS:IsA('ParticleEmitter')and bS.Name~='PuffshroomSpores'then bS:Destroy()end end
)end end end)end function x:WatchVisual(bM,bN,bO)self.VisualConnections=self.
VisualConnections or{}local bP=bM:Connect(function(...)pcall(bN,...)end)self.
VisualConnections[bO or bP]=bP return bP end local bM={ParticleEmitter=true,
Trail=true,Beam=true,Smoke=true,Fire=true,Sparkles=true}local function quiet(bN)
if bM[bN.ClassName]then bN.Enabled=false end end local function hidePart(bN)if
bN:IsA('BasePart')then bN.LocalTransparencyModifier=1 elseif bN:IsA('Decal')or
bN:IsA('Texture')then bN.Transparency=1 else quiet(bN)end end local bN=
'1472135114'function x:ClearFolder(bO)if not bO then return end bO:
ClearAllChildren()self:WatchVisual(bO.ChildAdded,function(bP)d.RunService.
Heartbeat:Wait()bP:Destroy()end)end function x:HideTokens(bO)for bP,bR in
ipairs({'Collectibles','TreasureCollectibles'})do local bS=workspace:
FindFirstChild(bR)if bS and self.Config.honeytokens then local bT=self.
VisualConnections local bU,bV={},false local function check(bW)if bW.Parent==bS
and self:TokenIcon(bW)==bN then hidePart(bW)for bX,bY in ipairs(bW:
GetDescendants())do pcall(hidePart,bY)end end end local function drain()while
next(bU)do task.wait()if bT~=self.VisualConnections then return end local bW=bU
bU={}local bX=0 for bY in pairs(bW)do pcall(check,bY)bW[bY]=nil bX+=1 if bX%32==
0 then task.wait()if bT~=self.VisualConnections then return end end end end bV=
false end local function enqueue(bW)bU[bW]=true if not bV then bV=true task.
defer(drain)end end self:WatchVisual(bS.ChildAdded,enqueue)self:WatchVisual(bS.
ChildRemoved,function(bW)bU[bW]=nil end)for bW,bX in ipairs(bS:GetChildren())do
enqueue(bX)end elseif bS then bO(bS,hidePart)end end end function x:HidePlayers(
)self.VisualConnections=self.VisualConnections or{}local bO=self.
VisualConnections local function watchPlayer(bP)if bP==e or bO[bP]or self.
VisualConnections~=bO then return end local function dropCharacter(bR)d.
RunService.Heartbeat:Wait()if self.VisualConnections==bO and bO[bP]then bR:
Destroy()end end self:WatchVisual(bP.CharacterAdded,dropCharacter,bP)if bP.
Character then task.defer(dropCharacter,bP.Character)end end self:WatchVisual(d.
Players.PlayerRemoving,function(bP)if bO[bP]then bO[bP]:Disconnect()bO[bP]=nil
end end)self:WatchVisual(d.Players.PlayerAdded,watchPlayer)for bP,bR in ipairs(d
.Players:GetPlayers())do watchPlayer(bR)end end function x:StartVisualWatchers()
self:StopVisualWatchers()local bO=self.Config local function each(bP,bR)if not
bP then return end for bS,bT in ipairs(bP:GetDescendants())do pcall(bR,bT)end
self:WatchVisual(bP.DescendantAdded,bR)end if bO.hidebees then self:ClearFolder(
workspace:FindFirstChild('Bees'))end if bO.hideactors then self:HidePlayers()end
if bO.hidetokens then self:HideTokens(each)end if bO.hideeffects then each(
workspace:FindFirstChild('Particles'),hidePart)self:ClearFolder(workspace:
FindFirstChild('PlayerFlames'))if not bO.hidebees then each(workspace:
FindFirstChild('Bees'),function(bP)if bM[bP.ClassName]then bP:Destroy()end end)
end for bP,bR in ipairs({'Collectibles','TreasureCollectibles'})do each(
workspace:FindFirstChild(bR),quiet)end end if bO.hideballoons then local bP=
workspace:FindFirstChild('Balloons')destroy(bP,'FieldBalloons')if bP then self:
WatchVisual(bP.ChildAdded,function(bR)if bR.Name=='FieldBalloons'then bR:
Destroy()end end)end end end local function inGame(bO)return bO.Parent~=nil and
bO:IsDescendantOf(game)end function x:PrunePerformance()for bO in pairs(self.
PerformanceChanges)do if bO~=d.Lighting and bO~=self.RenderingSettings then
local bP,bR=pcall(inGame,bO)if not bP or not bR then local bS=self.
PerformanceGuards and self.PerformanceGuards[bO]if bS then for bT,bU in pairs(bS
.connections)do pcall(bU.Disconnect,bU)end self.PerformanceGuards[bO]=nil end if
self.PerformanceTargets then self.PerformanceTargets[bO]=nil end self.
PerformanceChanges[bO]=nil end end end end function x:PruneObjectMaps()for bO,bP
in ipairs({'Completed','SeenTokens','ViciousThornRetry','CountedTokens',
'TouchedPrecise','TokenIconCache','TokenPickupFailures','WalkMassChanges',
'WindyRetry','WindyFirstSeen'})do local bR=self[bP]if type(bR)=='table'then for
bS in pairs(bR)do local bT,bU=pcall(inGame,bS)if not bT or not bU then bR[bS]=
nil end end end end end function x:SetPollenPopUps(bO)local bP=self:Cache().
Settings if bO and not self.Config.lagpopups and type(bP)=='table'and bP.
PollenPopUps~=false then bP.PollenPopUps=false self.Config.lagpopups=true self:
Remote('PlayerSettingsEvent','PollenPopUps',false)self:QueueSave()elseif not bO
and self.Config.lagpopups then if type(bP)=='table'then bP.PollenPopUps=true end
self.Config.lagpopups=false self:Remote('PlayerSettingsEvent','PollenPopUps',
true)self:QueueSave()end end function x:DestroyOnce()local bO=self.Config if bO.
destroytextures and not self.TexturesDestroyed then self.TexturesDestroyed=true
self:FlattenMap()end if bO.destroydecor and not self.DecorationsDestroyed then
self:Log('Destroy Decorations: removed '..self:DestroyDecorations()..
' objects for this server')end if bO.hidescenery and not self.FlowersDestroyed
then self.FlowersDestroyed=true destroy(workspace,'Flowers')end end function x:
ApplyPerformance()if not self.Config then return end local bO=self.Config local
bP=bO.antialag==true pcall(function()self.RenderingSettings=settings().Rendering
self:SetVisual(self.RenderingSettings,'QualityLevel',Enum.QualityLevel.Level01,
bP)end)for bR,bS in pairs({GlobalShadows=false,FogStart=100000,FogEnd=100000,
Brightness=0})do self:SetVisual(d.Lighting,bR,bS,bP)end local bR=workspace:
FindFirstChildOfClass('Terrain')for bS,bT in pairs({WaterWaveSize=0,
WaterWaveSpeed=0,WaterReflectance=0,WaterTransparency=0})do self:SetVisual(bR,bS
,bT,bP)end for bS,bT in ipairs(d.Lighting:GetChildren())do if bT:IsA(
'PostEffect')then self:SetVisual(bT,'Enabled',false,bP)end end pcall(self.
SetPollenPopUps,self,bP)local bS=e:FindFirstChild('PlayerGui')self:SetVisual(bS
and bS:FindFirstChild('ScreenGui'),'Enabled',false,bO.hidegameui==true)self:
DestroyOnce()self:StartVisualWatchers()pcall(function()d.RunService:
Set3dRenderingEnabled(not bO.hide3d)end)end local bO={Controls={},Tabs={},
ActiveTab='main',Window=nil,Width=600,SidebarWidth=162,HeaderHeight=54,
FooterHeight=14,MinScale=0.4,MaxScale=1.5,MinHeight=200,Theme={Window=Color3.
fromRGB(17,18,23),Sidebar=Color3.fromRGB(11,12,16),Card=Color3.fromRGB(24,26,34)
,StatusCard=Color3.fromRGB(27,30,44),StatusLine=Color3.fromRGB(40,44,62),Tile=
Color3.fromRGB(17,18,23),Line=Color3.fromRGB(34,37,48),Control=Color3.fromRGB(44
,47,60),Selected=Color3.fromRGB(29,32,48),Accent=Color3.fromRGB(110,128,255),
Green=Color3.fromRGB(70,200,120),Red=Color3.fromRGB(235,110,125),Stop=Color3.
fromRGB(46,28,34),Hop=Color3.fromRGB(30,34,50),HopText=Color3.fromRGB(201,209,
255),Pill=Color3.fromRGB(35,42,69),ModePill=Color3.fromRGB(38,48,78),PillText=
Color3.fromRGB(170,182,255),Discord=Color3.fromRGB(88,101,242),Text=Color3.
fromRGB(236,238,245),Option=Color3.fromRGB(200,200,200),Muted=Color3.fromRGB(150
,155,172),Faint=Color3.fromRGB(98,103,122),White=Color3.new(1,1,1)},Icons={main=
'rbxassetid://10723407389',vicious='rbxassetid://10734975692',sprouts=
'rbxassetid://10734965572',windy='rbxassetid://10747382750',mondo=
'rbxassetid://10709818626',planters='rbxassetid://10747830374',utility=
'rbxassetid://10747383470',settings='rbxassetid://10734950309',close=
'rbxassetid://10747384394',minimize='rbxassetid://10734896206',play=
'rbxassetid://10734923549',stop='rbxassetid://10734965702',hop=
'rbxassetid://10734953451',arrow='rbxassetid://10709790948'}}x.UI=bO local bP=bO
.Theme local bR='rbxasset://fonts/families/GothamSSm.json'local function font(bS
)return Font.new(bR,Enum.FontWeight[bS or'Regular'],Enum.FontStyle.Normal)end
local function isPress(bS)return bS.UserInputType==Enum.UserInputType.
MouseButton1 or bS.UserInputType==Enum.UserInputType.Touch end local bS=
[[iVBORw0KGgoAAAANSUhEUgAAAHAAAABTCAMAAABwBnPhAAABgFBMVEWOpajm+PfP7fAWLTRSWmODoKyu0NnZ8vJ1kpqFnazg+fkVHiYiaWpIWWNGWGRykZ4YIy0YKjYPD2qRrbSu0Nex2OJTZXJyjJckNUQ1R1dqFRWMrsO32OIrPkg2TmRVVaphdoB7oK5/qtSjv8efv8f/AAD/AP/MmZkAAAAOFBsFCQ96mq0XJjJNY3BWc4SFpbMQGSMvTWTT+PtHW2n///8zSFemydCTtLrE6fB+fn5th5Lu/v4zUWew1Nu74+snOUiqqqq22+ObvMN8oLOBnKhVqqp/f795mKwPFBYHCA16mK0PFBt4lJsOFBohLDcPFBsnMjpQVVVacnxkfIez//9SboF7lqm3vb0GCAwQFRpBUlx/f/+dwccGCxA8UVl7mKx6max/v7+DmakAAD8AAP8OFBkeMkMA//8vSExxh4h///8OExo/Pz9xioqBnauBnK8DCAsHCQ8AVVU7O3Y/f39BTlpFUVtCUFxmenp4k5l2k5d6lpt9mKx9lKWVlZWGna7FnRJwAAAAgHRSTlMTYNYWHKubGSFQq6QOYaNjTeME4yZb89rlRAT/zE2sA4WVBkC9AQEFAP7+/v7+/v7+//3+Av7+/v4D/Pv+/v7+A/79/v0DBLMVKdPR/pT+c/4I/vwD/1IHcVD6Av/Q/WyQBCoEATH+AQ1MAq8EkW2TR7EDBAT1jM8yc7PSFSgHGdl8XX4AAAcoSURBVHja7ZpXW9tIFIa9lIQSIG3Tt7fRWLJkdcmWewHj2JRA6BBCQjrpfZO/vmdGMrZkWcjG5GKfnAvHT0Dz+jt1xkMEHdsMNKT/gOSQvx05PvAOmkp8Y+CzxJj8DYG30HAicTGsxC6AHVbcR+d5MbxPj69wHz04IeBp/zUfofe5xAkAZTTgv+hr9HBDTAz0HXgbUsOXeAs9VQFo9DtLi2hCT/h5VUaXASheBN/2N4YyupAYy5xuI8qZTwT4I0jtLzCDng4kxtokGsgoADBxCpzeb+B7zScbM+ghfzJAZBif9ASE8ZFH4aimiqJ441W47tYFsISmSDpGbslu4AcK1C+C2D4rRO8LqQSE0ZUd6/LHEwA2NJkkWt58/KSpOhBDpmlIhY/sID7ls7QC7rT8aCRqA0/1EQjpINsJWcjB2gO3Zbuv3CV+HuE1NQUuvYH6lzSRAbvFGKXLmkXE/PX7oPOjM+gDBeq6ejsUMRKyx5wmDjPQUz5nuw/kTa/Wp+HfjwDM6noq+0eorImEKvmHImhcRw/uPqzyEDA99WFlfJZhBGa2PtMApsKVfjiF81pijP6mbPI5C1ZXWSwwYILAmAC0UqlsH4GDr+VhPTE2dLZ+c3OrwIOelF4g+sAwWyXALNifMBr7VRbTv5ocRwQxdP1syrIWMcgTaveTBV7bULNZS81Bzsy/JJOslMns9Q6cWa3PMgLGmKG2ZoIgXbf4GqvE48k4x/NaTrUsVc1NXn3Q0pdK6z0CX2DiPFBjA7GQVpJcjFPiyWQ8HldiAASJqrqRi8WTP/8EcR49GF7+QpTeMXoBrhyKIz5l2fvptAIWd8zkqUQQuGHeT7PC5pVL0evX+Wh5dJd2/Ed7vQAJUhCARXRRa/CS1QIB5tSclqvSj8QwrMJF4WNEy1O7/5CdeVHuAYhxTWnhxJvAKPFpLpfTtILgeB6D3xcos7ITIc41MkZ44HMHCM5UPLBkUkkWyMKA1OCVdfwOVGAq0Wg0z/OVneWvJKCGHDZLD4Ese05pspJxBUImcAWK03Iab7KNSNsVGqWW5/MQ0H+7KIsWIJgdRgJjSfIyeE6RFqtVk9tKMy7DCh9tGDh3ePgrbe5dAwmSKGtZGduv2ANMN4E2s1zsDcgKrqUFO1FaPwIxtlWhjYz2DvSo8cJoR2I4D7A8RfZ14YGCC+h1YJtxWGoF7ix/DpU0e8XSq01/YCASz5k41gBWypQm/3IU0CjRct0U5uZ8gQFIzJnYbGgjjGJGDlS45zT7yOj2sCRxnMJixgfYkYijHDZ5om2EfPLifmBrW79ToifC3Wc7FegfMQASZDdA1lLw4sEy9ZN7NnqB6xna9kYi2+UK1E4eOoUN5DjpXGggVrIsQzZ2xaIcMJ6MElWGdrd/u2DDaGuygRIXiyWvtAOFOT+gqWJmxhgKGMDFDKlK9PfucrlMukLT8qajMBaL2Y51Ay/5AAWVx8xg54lvOMqeHVToUHFZK9BGuoF8rc2xeEvk8GzgnubLyFQjZl5zAwnSBcQa1x5JTa8FASOjB5V83qusYQUPMBaTWBeQx21Vr28wzONOQAOdWfRT1hnINUWSikux3jmxIMIm8mZnhfOwBwkwH+AhElZfFL0+xbyoBAEN9FaRovlugKT51Bygoltp7B6EugqzP0ghmlAkk+9I5NoVAlFxCp+1RHcUsSmaOBAIxKE30iIfGigRhXMOEPN6SmolClaWPQKInqChd8oCHwa4xBGXKunDoYglephqCpSoQKYeWIdP0INJifMPZGHhMIhLS0vwItWE1l7KwmFNZVuKkApkVoMPM/Po2ts1Kcp3BkocoUHdp1l388acnhWrjkQBc+Ib+v4IIBzW0ds3vqlToGkJYQN3kt0hy3qnxYae1Rewk6KW8+7ekce1J2hibcuPaCeJJCXTznzyAPGank3piu3fC1v22ZiZPvp8+ApdXduKRQte4GXIS6UmNPcYXoVQ/KkUrUa8pji8MEA7WX26TmWScW1q2gYwNi1dtFgaw0buhAFC6sy/uyS5NVa24VwwsxkIhIMEp1lzuHGuCA1EL0l5SGZz87r9FXYc+2fIqS0ICEiGbdn4hwaSZJ20vZq3tSHknO2enwsENmzRGcizob9UuIYmSD2Wdz7TvUBzEzQ/HgDETM3po5L9H+GBaAhNlJ+R7eS+4flS4GzHpGEXyC6GTMLGrKp38bWJgdyn5IadR4Pj/mXB5kTdMlnBnhMgr97dF0Pn10u+9x4vHZFtQF5MiVAXWZ2OjdnV6b5ddoFIyB3G61JN56uaalXpWLrX19u1u8StXiAcuzE5e8DLEbjervPOtieN/Wb25vRJ3B/eJV+H+dRhYOiOe2G50gZ8fC/ckz3fkL5wAeszYZ/r/Up25RD4uD4d/rFj3AE/36TAx6tdPXWsS+fxEGXQ31vumemuH+nDHw58B34H/t+A/wEG4ywnNUrd5AAAAABJRU5ErkJggg==]]
local function decodeBase64(bT)local bU=
[[ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/]]local bV,bW=
{},{}for bX=1,#bU do bV[bU:sub(bX,bX)]=bX-1 end for bX=1,string.len(bT),4 do
local bY,bZ,b_,b0=bT:sub(bX,bX),bT:sub(bX+1,bX+1),bT:sub(bX+2,bX+2),bT:sub(bX+3,
bX+3)local b1=bV[bY]*262144+bV[bZ]*4096+(bV[b_]or 0)*64+(bV[b0]or 0)bW[#bW+1]=
string.char(math.floor(b1/65536)%256)if b_~='='then bW[#bW+1]=string.char(math.
floor(b1/256)%256)end if b0~='='then bW[#bW+1]=string.char(b1%256)end end return
table.concat(bW)end function bO:Create(bT,bU,bV)x.UIStage='create '..bT local bW
=Instance.new(bT)for bX,bY in pairs(bU)do x.UIStage=bT..'.'..bX bW[bX]=bY end x.
UIStage=bT..'.Parent'bW.Parent=bV return bW end function bO:Corner(bT,bU)return
self:Create('UICorner',{CornerRadius=UDim.new(0,bU or 8)},bT)end function bO:
Stroke(bT,bU)return self:Create('UIStroke',{Color=bU or bP.Line,Thickness=1},bT)
end function bO:Pad(bT,bU,bV,bW,bX)return self:Create('UIPadding',{PaddingLeft=
UDim.new(0,bU or 0),PaddingTop=UDim.new(0,bV or 0),PaddingRight=UDim.new(0,bW or
bU or 0),PaddingBottom=UDim.new(0,bX or bV or 0)},bT)end function bO:List(bT,bU)
return self:Create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=
UDim.new(0,bU or 0)},bT)end function bO:Label(bT,bU,bV)local bW=self:Create(
'TextLabel',{Text=bU or'',FontFace=font(),TextSize=15,TextColor3=bP.Text,
TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,20)},bT)for bX,bY in pairs(bV or{}
)do bW[bX]=bY end return bW end function bO:Icon(bT,bU,bV)local bW=self:Create(
'ImageLabel',{Image=bU,BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,
AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(16,16)},bT)for bX,bY in
pairs(bV or{})do bW[bX]=bY end return bW end function bO:Pill(bT,bU,bV)local bW=
self:Label(bT,'',{FontFace=font('Bold'),TextSize=12,TextColor3=bP.PillText,
TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,
BackgroundTransparency=0,BackgroundColor3=bP.Pill,AutomaticSize=Enum.
AutomaticSize.X,AnchorPoint=Vector2.new(1,0.5),Size=UDim2.fromOffset(0,20)})for
bX,bY in pairs(bV or{})do bW[bX]=bY end self:Corner(bW,bU)self:Pad(bW,bU,0)
return bW end function bO:Preferences()if type(x.Stats.ui)~='table'then x.Stats.
ui={}end if type(x.Stats.ui.sections)~='table'then x.Stats.ui.sections={}end
return x.Stats.ui end function bO:On(bT,bU)x:Connect(bT.Activated,function()
local bV,bW=pcall(bU)if not bV then x:Log('UI action failed: '..tostring(bW))end
end)end function bO:Bind(bT)table.insert(self.Controls,bT)end function bO:
Visible(bT,bU)self:Bind(function()bT.Visible=bU()==true end)return bT end
function bO:Get(bT,bU)return(bU=='pl'and x.Config.pl or x.Config)[bT]end
function bO:Set(bT,bU,bV,bW)if bV~='pl'then return x:SetOption(bT,bU,bW)end if x
.Config.pl[bT]==bU then return true end if bT=='preset'then if not n.
planterPreset(x.Config.pl,bU)then return false end else x.Config.pl[bT]=bU if bT
:match('p$')or bT:match('min$')or a9[bT]then x.Config.pl.preset='Custom'end end
if not bW then x:Save()x:RefreshControls()else x:QueueSave()end return true end
function bO:Range(bT,bU,bV,bW)if bU~='pl'and s[bT]then return s[bT][1],s[bT][2]
end return bV,bW end local bT={}local function nextOrder(bU)bT[bU]=(bT[bU]or 0)+
1 return bT[bU]end function bO:Card(bU,bV,bW,bX)local bY=self:Create('Frame',{
Name='Card_'..(bV or'Panel'),BackgroundColor3=bW or bP.Card,BorderSizePixel=0,
Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=
nextOrder(bU)},bU)self:Corner(bY,10)self:Stroke(bY,bX)self:Pad(bY,12,10)self:
List(bY,6)if bV then self:Heading(bY,bV)end return bY end function bO:Heading(bU
,bV)return self:Label(bU,bV,{Name='Title',FontFace=font('Medium'),LayoutOrder=
nextOrder(bU)})end function bO:Text(bU,bV,bW)return self:Label(bU,bV,{TextSize=
13,TextColor3=bW or bP.Text,TextWrapped=true,TextTruncate=Enum.TextTruncate.None
,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=
nextOrder(bU)})end function bO:Row(bU,bV,bW)local bX=self:Create('Frame',{Name=
'Row_'..(bV or''),BackgroundTransparency=1,Size=UDim2.new(1,0,0,bW or 24),
LayoutOrder=nextOrder(bU)},bU)if bV then self:Label(bX,bV,{Name='Label',
TextColor3=bP.Muted,Size=UDim2.new(0.6,0,1,0)})end return bX end function bO:
Switch(bU,bV,bW)local bX=self:Create('TextButton',{Name='Switch',Text='',
AutoButtonColor=false,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,
0),Size=UDim2.fromOffset(40,20),BackgroundColor3=bP.Control,BorderSizePixel=0},
bU)self:Corner(bX,10)local bY=self:Create('Frame',{Name='Knob',Position=UDim2.
fromOffset(3,3),Size=UDim2.fromOffset(14,14),BackgroundColor3=bP.White,
BorderSizePixel=0},bX)self:Corner(bY,7)self:On(bX,function()bW(not bV())end)self
:Bind(function()local bZ=bV()==true bX.BackgroundColor3=bZ and bP.Green or bP.
Control bY.Position=UDim2.fromOffset(bZ and 23 or 3,3)end)return bX end function
bO:Toggle(bU,bV,bW,bX)local bY=self:Row(bU,bV)self:Switch(bY,function()return
self:Get(bW,bX)end,function(bZ)self:Set(bW,bZ,bX)end)return bY end function bO:
Button(bU,bV,bW,bX,bY)local bZ=bW=='accent'bY=table.clone(bY or{})local b_=bY.
Radius or 6 bY.Radius=nil local b0=self:Create('TextButton',{Name='Button_'..bV,
Text=bV,FontFace=font('Medium'),TextSize=14,TextColor3=bP.Text,AutoButtonColor=
true,BackgroundColor3=bZ and bP.Accent or bP.Control,BorderSizePixel=0,Size=
UDim2.new(1,0,0,28)},bU)for b1,b2 in pairs(bY)do b0[b1]=b2 end self:Corner(b0,b_
)if bX then self:On(b0,bX)end return b0 end function bO:WideButton(bU,bV,bW,bX,
bY)bY=table.clone(bY or{})bY.LayoutOrder=nextOrder(bU)return self:Button(bU,bV,
bW,bX,bY)end function bO:Buttons(bU,bV,bW,bX,bY)local bZ=self:Create('Frame',{
Name='Buttons',BackgroundTransparency=1,Size=UDim2.new(1,0,0,bW or 22),
LayoutOrder=nextOrder(bU)},bU)local b_,b0=#bV,{}for b1,b2 in ipairs(bV)do b0[b1]
=self:Button(bZ,b2[1],b2[2],b2[3],{TextSize=bX or 14,Position=UDim2.new((b1-1)/
b_,b1==1 and 0 or 3,0,0),Size=UDim2.new(1/b_,-3,1,0),Radius=bY})end return bZ,b0
end function bO:NumberBox(bU,bV,bW)local bX,bY=self:Range(bW)local bZ=self:Row(
bU,bV)local b_=self:Create('TextBox',{Name='Value',Text='',FontFace=font(
'Medium'),TextSize=15,TextColor3=bP.Text,ClearTextOnFocus=false,
BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-26
,0.5,0),Size=UDim2.fromOffset(30,22)},bZ)local function set(b0)self:Set(bW,math.
clamp(b0,bX,bY))end for b0,b1 in ipairs({{'+',0,1},{'-',-58,-1}})do local b2=b1[
3]self:Button(bZ,b1[1],nil,function()set((tonumber(self:Get(bW))or bX)+b2)end,{
FontFace=font('Bold'),TextSize=16,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.
new(1,b1[2],0.5,0),Size=UDim2.fromOffset(22,22)})end x:Connect(b_.FocusLost,
function()set(n.number(b_.Text,self:Get(bW),bX,bY))end)self:Bind(function()if
not b_:IsFocused()then b_.Text=tostring(self:Get(bW))end end)return bZ end
function bO:Stepper(bU,bV,bW,bX,bY)bX,bY=self:Range(bW,nil,bX,bY)local bZ=self:
Row(bU,bV,26)local b_=self:Create('Frame',{Name='Stepper',AnchorPoint=Vector2.
new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(82,22),
BackgroundTransparency=1},bZ)local function step(b0)local b1=tonumber(self:Get(
bW))or bX self:Set(bW,math.clamp(b1+b0,bX,bY))self:UpdateControls()end for b0,b1
in ipairs({{'-',0,-1},{'+',60,1}})do local b2=b1[3]self:Button(b_,b1[1],nil,
function()step(b2)end,{BackgroundColor3=bP.Selected,Position=UDim2.fromOffset(b1
[2],0),Size=UDim2.fromOffset(22,22),Radius=5})end local b0=self:Label(b_,'',{
Name='Value',TextSize=13,TextXAlignment=Enum.TextXAlignment.Center,Position=
UDim2.fromOffset(22,0),Size=UDim2.fromOffset(38,22)})self:Bind(function()b0.Text
=tostring(self:Get(bW))end)return bZ end function bO:Slider(bU,bV,bW,bX,bY,bZ,b_
,b0)bY,bZ=self:Range(bW,bX,bY,bZ)b_,b0=b_ or 1,b0 or''local b1=self:Create(
'Frame',{Name='Slider_'..bW,ClipsDescendants=true,BackgroundColor3=bP.Control,
BorderSizePixel=0,Size=UDim2.new(1,0,0,24),LayoutOrder=nextOrder(bU)},bU)self:
Corner(b1,6)local b2=self:Create('Frame',{Name='Fill',BackgroundColor3=bP.Accent
,BorderSizePixel=0},b1)self:Corner(b2,6)self:Label(b1,bV,{FontFace=font('Medium'
),TextSize=14,ZIndex=2,Position=UDim2.fromOffset(8,0),Size=UDim2.new(1,-64,1,0)}
)local b3=self:Label(b1,'',{FontFace=font('Bold'),TextSize=14,ZIndex=2,
TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,0),Position=
UDim2.new(1,-8,0,0),Size=UDim2.new(0,56,1,0)})local b4=self:Create('TextButton',
{Name='Hit',Text='',BackgroundTransparency=1,ZIndex=3,Size=UDim2.fromScale(1,1)}
,b1)local function drag(W)local X=math.clamp((W.Position.X-b1.AbsolutePosition.X
)/math.max(1,b1.AbsoluteSize.X),0,1)local Z=bY+math.floor(X*(bZ-bY)/b_+0.5)*b_
self:Set(bW,math.clamp(math.floor(Z*100+0.5)/100,bY,bZ),bX,true)self:
UpdateControls()end x:Connect(b4.InputBegan,function(W)if isPress(W)then self.
SliderDrag={input=W,update=drag}drag(W)end end)self:Bind(function()local W=
tonumber(self:Get(bW,bX))or bY b2.Size=UDim2.new(math.clamp((W-bY)/math.max(1e-6
,bZ-bY),0,1),0,1,0)b3.Text=tostring(W)..b0 end)return b1 end function bO:
Expander(bU,bV)local bW=self:Create('TextButton',{Name='Header',Text='',FontFace
=font('Bold'),TextSize=14,TextColor3=bP.Text,TextXAlignment=Enum.TextXAlignment.
Left,TextTruncate=Enum.TextTruncate.AtEnd,AutoButtonColor=false,BackgroundColor3
=bP.Control,BorderSizePixel=0,Size=UDim2.new(1,0,0,bV or 24),LayoutOrder=
nextOrder(bU)},bU)self:Corner(bW,6)local bX=self:Icon(bW,self.Icons.arrow,{
ImageColor3=bP.Muted,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,
0),Size=UDim2.fromOffset(15,15),Rotation=-90})return bW,bX end function bO:
CloseDropdown()if self.OpenDropdown then self.OpenDropdown.Visible=false self.
OpenDropdown=nil self:UpdateControls()end end function bO:Dropdown(bU,bV,bW,bX,
bY,bZ,b_)local b0,b1=self:Expander(bU)local b2=self:Create('ScrollingFrame',{
Name='Options_'..bV,Visible=false,BackgroundColor3=bP.Control,BorderSizePixel=0,
Size=UDim2.new(1,0,0,math.min(160,#bW*20+4)),CanvasSize=UDim2.new(),
AutomaticCanvasSize=Enum.AutomaticSize.Y,ElasticBehavior=Enum.ElasticBehavior.
Never,ScrollBarThickness=4,ScrollBarImageColor3=bP.Muted,LayoutOrder=nextOrder(
bU)},bU)self:Corner(b2,6)self:Pad(b2,2,2)self:List(b2,0)local b3={}for b4,W in
ipairs(bW)do local X=self:Create('TextButton',{Name='Option',Text='',FontFace=
font('Bold'),TextSize=15,TextColor3=bP.Option,TextXAlignment=Enum.TextXAlignment
.Left,TextTruncate=Enum.TextTruncate.AtEnd,AutoButtonColor=false,
BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,0,0,20),LayoutOrder=
b4},b2)b3[b4]=X self:On(X,function()if bZ then bY(W,not bX(W))else bY(W)self:
CloseDropdown()end x:Save()x:RefreshControls()end)end self:On(b0,function()local
b4=self.OpenDropdown==b2 self:CloseDropdown()if not b4 then b2.Visible=true self
.OpenDropdown=b2 self:UpdateControls()end end)self:Bind(function()b1.Rotation=b2
.Visible and 0 or-90 if not bZ then b0.Text='   '..bV..': '..tostring(bX())for
b4,W in ipairs(bW)do b3[b4].Text='   '..W end return end local b4=0 for W,X in
ipairs(bW)do local Z=bX(X)==true b4+=Z and 1 or 0 b3[W].Text='   '..(Z and
'\u{2713}  'or'   ')..X end local W=b4..'/'..#bW if b_ then W=b4==#bW and'All'or
b4==0 and'None'or W end b0.Text='   '..bV..': '..W end)return b0,b2 end function
bO:Collapsible(bU,bV,bW)local bX,bY=self:Expander(bU,26)local bZ=self:Create(
'Frame',{Name='Body_'..bW,BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=nextOrder(bU)},bU)self:List(bZ,6)
local function sections()return self:Preferences().sections end self:On(bX,
function()sections()[bW]=not sections()[bW]x:Save()self:UpdateControls()end)self
:Bind(function()local b_=sections()[bW]==true bZ.Visible=b_ bY.Rotation=b_ and 0
or-90 bX.Text='   '..(type(bV)=='function'and bV()or bV)end)return bZ end
function bO:Input(bU,bV,bW,bX,bY)local bZ=self:Create('TextBox',{Name='Input',
Text='',PlaceholderText=bV,ClearTextOnFocus=false,FontFace=font(),TextSize=14,
TextColor3=bP.Text,PlaceholderColor3=bP.Muted,TextXAlignment=Enum.TextXAlignment
.Left,TextTruncate=Enum.TextTruncate.AtEnd,BackgroundColor3=bP.Control,
BorderSizePixel=0,Size=UDim2.new(1,0,0,28),LayoutOrder=nextOrder(bU)},bU)local
b_=bW and bW.Size and bW.Size.Y.Offset>40 if b_ then bZ.TextSize,bZ.TextWrapped,
bZ.TextTruncate=12,true,Enum.TextTruncate.None bZ.TextYAlignment=Enum.
TextYAlignment.Top end for b0,b1 in pairs(bW or{})do bZ[b0]=b1 end self:Corner(
bZ,bZ.Size.Y.Offset>30 and 7 or 6)self:Pad(bZ,8,b_ and 8 or 0)if bY then x:
Connect(bZ.FocusLost,function(b0)local b1,b2=pcall(bY,bZ.Text,b0)if not b1 then
x:Log('UI action failed: '..tostring(b2))end end)end if bX then self:Bind(
function()if not bZ:IsFocused()then bZ.Text=bX()end end)end return bZ end
function bO:Value(bU,bV,bW)local bX=self:Row(bU,bV)local bY=self:Label(bX,'',{
Name='Value',FontFace=font('Medium'),TextXAlignment=Enum.TextXAlignment.Right,
Position=UDim2.fromScale(0.6,0),Size=UDim2.new(0.4,0,1,0)})self:Bind(function()
bY.Text=tostring(bW())end)return bX end function bO:Feedback(bU,bV)for bW,bX in
pairs({self.FeedbackLabel or false,self.MultiFeedback or false})do if bX then bX
.Text=bU or''bX.TextColor3=bV==false and bP.Red or(bV and bP.Green or bP.Muted)
end end end function bO:SidebarGroup(bU)local bV=self:Label(self.TabList,bU,{
Name='Group_'..bU,FontFace=font('Bold'),TextSize=12,TextColor3=bP.Faint,Size=
UDim2.new(1,0,0,16),LayoutOrder=nextOrder(self.TabList)})self:Pad(bV,10,0,0,0)
end function bO:Page(bU,bV,bW)if bW then self:SidebarGroup(bW)end local bX=self:
Create('Frame',{Name='Page_'..bU,Visible=false,BackgroundTransparency=1,Size=
UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},self.Scroll)self:List(bX,
8)local bY=self:Create('TextButton',{Name='Tab_'..bU,Text='',AutoButtonColor=
false,BackgroundColor3=bP.Sidebar,BorderSizePixel=0,Size=UDim2.new(1,0,0,32),
LayoutOrder=nextOrder(self.TabList)},self.TabList)self:Corner(bY)local bZ=self:
Icon(bY,self.Icons[bU],{Position=UDim2.new(0,18,0.5,0),ImageColor3=bP.Muted})
local b_=self:Label(bY,bV,{FontFace=font('Medium'),TextColor3=bP.Muted,Position=
UDim2.fromOffset(36,0),Size=UDim2.new(1,-40,1,0)})local b0=self:Create('Frame',{
Name='Marker',Visible=false,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,
-8,0.5,0),Size=UDim2.fromOffset(3,16),BackgroundColor3=bP.Green,BorderSizePixel=
0},bY)self:Corner(b0,2)table.insert(self.Tabs,{key=bU,title=bV,page=bX,button=bY
,icon=bZ,label=b_,marker=b0})self:On(bY,function()self:Select(bU)end)return bX
end function bO:Select(bU)self:CloseDropdown()self.ActiveTab=bU for bV,bW in
ipairs(self.Tabs)do local bX=bW.key==bU local bY=bX and bP.Text or bP.Muted bW.
page.Visible=bX bW.button.BackgroundColor3=bX and bP.Selected or bP.Sidebar bW.
label.TextColor3=bY bW.icon.ImageColor3=bY bW.marker.Visible=bX if bX then self.
TitleLabel.Text=bW.title end end self.Scroll.CanvasPosition=Vector2.zero self:
Update()end function bO:BuildSidebar()local bU=self:Create('Frame',{Name=
'Sidebar',BackgroundColor3=bP.Sidebar,BorderSizePixel=0,ZIndex=2,Size=UDim2.new(
0,self.SidebarWidth,1,0)},self.Window)self.Sidebar=bU self:Corner(bU,14)self:
Create('Frame',{Name='Edge',BackgroundColor3=bP.Sidebar,BorderSizePixel=0,
Position=UDim2.new(1,-14,0,0),Size=UDim2.new(0,14,1,0)},bU)self:Create('Frame',{
Name='Divider',BackgroundColor3=bP.Line,BorderSizePixel=0,Position=UDim2.new(1,-
1,0,0),Size=UDim2.new(0,1,1,0)},bU)local bV=self:Create('Frame',{Name='Badge',
BackgroundColor3=bP.White,Position=UDim2.fromOffset(13,13),Size=UDim2.
fromOffset(26,26)},bU)self:Corner(bV)self.BadgeGradient=self:Create('UIGradient'
,{Rotation=45,Color=ColorSequence.new(Color3.fromRGB(128,145,255),Color3.
fromRGB(92,64,240))},bV)self.Brand=self:Icon(bV,'',{AnchorPoint=Vector2.zero,
Size=UDim2.fromScale(1,1)})self:Label(bU,'BubbleHop',{FontFace=font('Bold'),
Position=UDim2.fromOffset(47,11),Size=UDim2.new(1,-52,0,16)})self:Label(bU,
'Forever Free',{TextSize=13,TextColor3=bP.Faint,Position=UDim2.fromOffset(47,27)
,Size=UDim2.new(1,-52,0,14)})self.TabList=self:Create('ScrollingFrame',{Name=
'Tabs',Active=true,BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.
fromOffset(0,56),Size=UDim2.new(1,0,1,-56-8),CanvasSize=UDim2.new(),
AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,
ScrollBarImageColor3=bP.Control,ScrollingDirection=Enum.ScrollingDirection.Y},bU
)self:Pad(self.TabList,8,0)self:List(self.TabList,4)end function bO:BuildHeader(
)local bU=self:Create('Frame',{Name='Header',Active=true,BackgroundTransparency=
1,Position=UDim2.fromOffset(self.SidebarWidth,0),Size=UDim2.new(1,-self.
SidebarWidth,0,self.HeaderHeight)},self.Window)self.Header=bU self.TitleLabel=
self:Label(bU,'',{FontFace=font('Bold'),TextSize=18,AnchorPoint=Vector2.new(0,
0.5),Position=UDim2.new(0,16,0.5,0),Size=UDim2.new(1,-270,0,20)})self:Button(bU,
'Reset size',nil,function()self:ResetWindowSize()end,{Name='ResetWindowSize',
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-162,0.5,0),Size=UDim2.
fromOffset(82,28),TextSize=12})self:Pill(bU,7,{Text=x.Version,Position=UDim2.
new(1,-100,0.5,0)})self.HeaderImage=self:Icon(bU,'',{AnchorPoint=Vector2.new(1,
0.5),Position=UDim2.new(1,-64,0.5,0),Size=UDim2.fromOffset(28,28)})local 
function iconButton(bV,bW,bX)local bY=self:Create('TextButton',{Text='',
BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,bW,
0.5,0),Size=UDim2.fromOffset(24,24)},bU)self:Icon(bY,bV,{Position=UDim2.
fromScale(0.5,0.5),ScaleType=Enum.ScaleType.Stretch,ImageColor3=bP.Muted})self:
On(bY,bX)end iconButton(self.Icons.minimize,-30,function()self:Show(false)end)
iconButton(self.Icons.close,-4,function()x:Unload('window closed')end)end
function bO:BuildWindow()self.Window=self:Create('Frame',{Name='BubbleHopWindow'
,Active=true,BackgroundColor3=bP.Window,BorderSizePixel=0,Size=UDim2.fromOffset(
self.Width,560+self.HeaderHeight+self.FooterHeight)},self.Gui)self:Corner(self.
Window,14)self:Stroke(self.Window)self.WindowScale=self:Create('UIScale',{Scale=
0.85},self.Window)self:BuildSidebar()self:BuildHeader()self.Scroll=self:Create(
'ScrollingFrame',{Name='Content',BackgroundTransparency=1,BorderSizePixel=0,
Position=UDim2.fromOffset(self.SidebarWidth,self.HeaderHeight),Size=UDim2.new(1,
-self.SidebarWidth,1,-self.HeaderHeight-self.FooterHeight),CanvasSize=UDim2.new(
),AutomaticCanvasSize=Enum.AutomaticSize.Y,ElasticBehavior=Enum.ElasticBehavior.
Never,ScrollBarThickness=5,ScrollBarImageColor3=bP.Control},self.Window)self:
Pad(self.Scroll,14,0,14,8)self:List(self.Scroll,8)self.CornerGrip=self:Create(
'TextButton',{Name='CornerGrip',Text='\u{25e2}',FontFace=font('Bold'),TextSize=
14,TextColor3=bP.Muted,AutoButtonColor=false,BackgroundTransparency=1,ZIndex=5,
AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-2,1,-2),Size=UDim2.
fromOffset(22,22)},self.Window)self.ResizeHandle=self:Create('TextButton',{Name=
'Resize',Text='\u{b7} \u{b7} \u{b7}',FontFace=font('Bold'),TextSize=14,
TextColor3=bP.Muted,AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=
Vector2.new(0,1),Position=UDim2.new(0,self.SidebarWidth,1,0),Size=UDim2.new(1,-
self.SidebarWidth,0,self.FooterHeight)},self.Window)end local bU={
'Sunflower Field','Dandelion Field','Mushroom Field','Blue Flower Field',
'Clover Field','Spider Field','Strawberry Field','Bamboo Field',
'Pineapple Patch','Stump Field','Cactus Field','Pumpkin Patch',
'Pine Tree Forest','Rose Field','Mountain Top Field','Pepper Patch',
'Coconut Field','Ant Field','Blue Brick Field','Hub Field','Mixed Brick Field',
'Red Brick Field','White Brick Field'}local bV={'Paper Planter','Ticket Planter'
,'Sticker Planter','Festive Planter','Plastic Planter','Candy Planter',
'Red Clay Planter','Blue Clay Planter','Tacky Planter','Pesticide Planter',
'Petal Planter','Heat-Treated Planter','Hydroponic Planter',
'The Planter Of Plenty'}function bO:LootItems()local bW={}for bX in pairs(n.
SproutLoot)do bW[#bW+1]=bX end table.sort(bW)return bW end function bO:
SetDropdown(bW,bX,bY,bZ,b_)return self:Dropdown(bW,bX,bZ,function(b0)return x.
Config[bY][b0]==true end,function(b0,b1)x.Config[bY][b0]=b1 and true or nil end,
true,b_)end function bO:BuildStatusCard(bW)local bX=self:Card(bW,nil,bP.
StatusCard,bP.StatusLine)local function dot(bY)local bZ=self:Create('Frame',{
Size=UDim2.fromOffset(8,8),Position=UDim2.new(0,0,0.5,-4),BackgroundColor3=bP.
Control,BorderSizePixel=0},bY)self:Corner(bZ,4)return bZ end local bY=self:Row(
bX,nil,20)local bZ=dot(bY)local b_=self:Label(bY,'',{FontFace=font('Bold'),
Position=UDim2.fromOffset(16,0),Size=UDim2.new(1,-90,1,0)})local b0=self:Pill(bY
,9,{BackgroundColor3=bP.ModePill,Position=UDim2.new(1,0,0.5,0),Size=UDim2.
fromOffset(0,18)})local b1=self:Row(bX,nil,18)dot(b1)x.StatusLabel=self:Label(b1
,'',{TextSize=14,TextColor3=bP.Muted,Position=UDim2.fromOffset(16,0),Size=UDim2.
new(1,-16,1,0)})local b2,b3=self:Buttons(bX,{{'Start','accent',function()if x.
Running then x:Stop('Stop button')else x:Start()end end},{'Hop server',nil,
function()if x.Running then task.spawn(function()x:Hop(x.Generation,nil,true)end
)end end}},30,14,9)local b4,W=b3[1],b3[2]x.StartButton=b4 for X,Z in ipairs(b3)
do Z.FontFace=font('Bold')self:Pad(Z,18,0,0,0)end b4.TextColor3=bP.White W.
BackgroundColor3,W.TextColor3=bP.Hop,bP.HopText local X=self:Icon(b4,self.Icons.
play,{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(0.5,-18,0.5,0),Size=
UDim2.fromOffset(14,14),ZIndex=2})local Z=self:Icon(W,self.Icons.hop,{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(0.5,-33,0.5,0),Size=UDim2.
fromOffset(14,14),ZIndex=2,ImageColor3=bP.HopText})self:Bind(function()local _=x
.Running bZ.BackgroundColor3=_ and bP.Green or bP.Control b_.Text=_ and'Running'
or'Stopped'b0.Text=x:ModeLabel():upper()x.StatusLabel.Text=x.Status b4.Text=_
and'Stop'or'Start'b4.BackgroundColor3=_ and bP.Stop or bP.Accent X.Image=_ and
self.Icons.stop or self.Icons.play W.TextTransparency=_ and 0 or 0.5 Z.
ImageTransparency=_ and 0 or 0.5 end)end function bO:BuildSummary(bW)local bX=
self:Create('Frame',{Name='InfoBoxes',BackgroundTransparency=1,Size=UDim2.new(1,
0,0,52),LayoutOrder=nextOrder(bW)},bW)self:Create('UIGridLayout',{CellSize=UDim2
.new(0.25,-6,0,52),CellPadding=UDim2.fromOffset(8,0),SortOrder=Enum.SortOrder.
LayoutOrder},bX)for bY,bZ in ipairs({{'sprouts','Sprouts'},{'windyFound',
'Windy Bees'},{'kills','Vicious Bees'},{'mondo','Mondo Chicks'}})do local b_=
self:Create('Frame',{Name=bZ[1],LayoutOrder=bY,BackgroundColor3=bP.Tile,
BorderSizePixel=0},bX)self:Corner(b_,5)self:Stroke(b_)local b0=self:Label(b_,'0'
,{FontFace=font('Bold'),TextSize=18,Position=UDim2.fromOffset(9,6),Size=UDim2.
new(1,-14,0,20)})self:Label(b_,bZ[2],{TextSize=12,TextColor3=bP.Muted,Position=
UDim2.fromOffset(9,27),Size=UDim2.new(1,-14,0,14)})self:Bind(function()b0.Text=
tostring(x.Stats.s[bZ[1] ]or 0)end)end local bY=self:Value(bW,'Session time',
function()local bY=math.max(0,os.time()-(x.Stats.s.start or os.time()))return(
'%02d:%02d:%02d'):format(bY//3600,bY%3600//60,bY%60)end)bY.Size=UDim2.new(1,0,0,
24)bY.Value.FontFace=font()end function bO:BuildMainPage()local bW=self:Page(
'main','Main','OVERVIEW')self:BuildStatusCard(bW)self:BuildSummary(self:Card(bW,
'This session'))local bX=self:Card(bW,'Hop for')self:Toggle(bX,'Vicious Bees',
'hopvic')self:Toggle(bX,'Sprouts','hopsprouts')self:Toggle(bX,'Windy Bees',
'hopwindy')self:Toggle(bX,'Fireflies (night)','hopfireflies')self:Toggle(bX,
'Mondo Chicks','mondo')self:Text(bX,
[[Order: gifted Vicious, then Festive, Supreme, Legendary and Epic sprouts, then Vicious level 7+, then the rest.]]
,bP.Muted)local bY=self:Card(bW,'Servers')local bZ=self:Toggle(bY,
'Wait for searcher reports (no solo hops)','donthop')self:Bind(function()bZ.
Visible=not x.Config.nobackend end)self:Toggle(bY,'Resume after hop',
'autoresume')self:Toggle(bY,'Prefer emptier servers','preferlow')self:NumberBox(
bY,'Max players in server','maxplayers')local b_=self:Collapsible(bY,'Advanced',
'mainadvanced')self:Toggle(b_,'Rejoin when memory runs high','memoryhop')self:
Toggle(b_,'No backend','nobackend')self:Text(b_,
[[Hops faster on its own, but servers may already be looted and there is no room, searchers or dashboard.]]
,bP.Muted)end function bO:KillMethod(bW,bX)return self:Dropdown(bW,'Kill method'
,t[bX],function()return x.Config[bX]end,function(bY)x:SetOption(bX,bY)end)end
function bO:BuildLevelPage(bW,bX,bY,bZ,b_)local b0=self:Card(self:Page(bW,bX,bZ)
,bY)self:KillMethod(b0,bW..'method')if bW=='vicious'then self:Toggle(b0,
'Only gifted','giftedonly')self:Visible(self:Toggle(b0,
'Stay on the platform (fewer Stingers)','vicstayup'),function()return x.Config.
viciousmethod=='Tween'end)end self:Stepper(b0,'Min level',b_..'min',1,bW==
'vicious'and 12 or 25)self:Stepper(b0,'Max level',b_..'max',1,bW=='vicious'and
12 or 25)if bW=='vicious'then self:Text(b0,
[[Several Mains? See Settings > Multi-main: Mains in one room all join the same Vicious.]]
,bP.Muted)end return b0 end function bO:BuildWindyPage()self:BuildLevelPage(
'windy','Windy','Windy Bee',nil,'windy')local bW=self:Card(self.Tabs[#self.Tabs]
.page,'Wind Shrine')self:Toggle(bW,'Donate Cloud Vials','windshrine')self:
Visible(self:Slider(bW,'Donate at','shrinevials','',1,10,1,' vials'),function()
return x.Config.windshrine end)end function bO:BuildSproutsPage()local bW=self:
Card(self:Page('sprouts','Sprouts'))local bX=n.SproutOptions self:Dropdown(bW,
'Farm sprouts',n.SproutRarities,function(bY)return n.sproutAllowed(x.Config,bY)
end,function(bY,bZ)self:Set(bX[bY],bZ)end,true,true)self:SetDropdown(bW,
'Priority fruits and materials','sproutpriority',n.SproutPriorityItems)self:
Dropdown(bW,'Sprout fields',bU,function(bY)return not x.Config.fieldsoff[bY]end,
function(bY,bZ)x.Config.fieldsoff[bY]=not bZ and true or nil end,true)self:
Buttons(bW,{{'All fields',nil,function()table.clear(x.Config.fieldsoff)x:Save()x
:RefreshControls()end},{'No fields',nil,function()for bY,bZ in ipairs(bU)do x.
Config.fieldsoff[bZ]=true end x:Save()x:RefreshControls()end}},22)end function
bO:BuildBossesPage()local bW=self:Card(self:Page('mondo','Bosses'))self:Toggle(
bW,'Get Baby Love before bosses','babylove')for bX,bY in ipairs({{'King Beetle',
'killkb','kb'},{'Tunnel Bear','killtb','tb'},{'Coconut Crab','killcrab','crab'}}
)do local bZ=self:Collapsible(bW,bY[1],bY[3])self:Toggle(bZ,'Auto kill '..bY[1],
bY[2])if bY[3]=='crab'then self:KillMethod(bZ,'crabmethod')end end end function
bO:BuildPlantersPage()local bW=self:Page('planters','Planters','FARMING')local
bX=self:Card(bW,'Planters')self:Toggle(bX,'Auto planters','planters')self:
Dropdown(bX,'Preset',u.preset,function()return x.Config.pl.preset end,function(
bY)self:Set('preset',bY,'pl')end)self:Dropdown(bX,'Allowed planters',bV,function
(bY)return x.Config.pl.allowed[bY]==true end,function(bY,bZ)x.Config.pl.allowed[
bY]=bZ and true or nil end,true)self:Dropdown(bX,'Allowed fields',bU,function(bY
)return not x.Config.pl.fieldsoff[bY]end,function(bY,bZ)x.Config.pl.fieldsoff[bY
]=not bZ and true or nil end,true)self:Toggle(bX,'Harvest at percentage',
'harvestpct','pl')self:Visible(self:Slider(bX,'Harvest at','harvestat','pl',1,
100,1,'%'),function()return x.Config.pl.harvestpct end)self:Toggle(bX,
'Harvest after time','harvesttime','pl')self:Visible(self:Slider(bX,
'Time to harvest','timetoharvest','pl',1,6,1,'h'),function()return x.Config.pl.
harvesttime end)self:Toggle(bX,"Don't harvest smoking",'ignoresmoking','pl')
local bY=self:Card(bW,'Nectar')for bZ,b_ in ipairs({'comforting','motivating',
'satisfying','refreshing','invigorating'})do self:Toggle(bY,b_:sub(1,1):upper()
..b_:sub(2),b_,'pl')local function on()return x.Config.pl[b_]end self:Visible(
self:Slider(bY,b_:sub(1,1):upper()..b_:sub(2)..' priority',b_..'p','pl',1,5,1,''
),on)self:Visible(self:Slider(bY,b_:sub(1,1):upper()..b_:sub(2)..' minimum',b_..
'min','pl',1,24,1,'h'),on)end end function bO:BuildUtilityPage()local bW=self:
Page('utility','Utility')local bX=self:Card(bW,'Movement')self:Dropdown(bX,
'Movement method',t.movement,function()return x.Config.movement end,function(bY)
x:SetOption('movement',bY)end)self:Visible(self:Toggle(bX,
'Tween fallback when walking','tweenfallback'),function()return x.Config.
movement=='Walk'end)self:Visible(self:Toggle(bX,
'Use jump shortcuts (jump power 75+)','jumpshortcuts'),function()return x.Config
.movement=='Walk'end)self:Visible(self:Toggle(bX,'Use cannons and portals',
'walktoys'),function()return x.Config.movement=='Walk'end)self:Visible(self:
Slider(bX,'Tween speed','tween',''),function()return x.Config.movement=='Tween'
or x.Config.tweenfallback or x.Config.fastrare end)self:Toggle(bX,
'Fixed walk speed','walkspeedon')self:Visible(self:Slider(bX,'Walk speed',
'walkspeed',''),function()return x.Config.walkspeedon and not x.Config.
walkdynamic end)self:Toggle(bX,'Dynamic walk speed','walkdynamic')self:Visible(
self:Slider(bX,'Walk speed multiplier','walkmult','',nil,nil,0.1,'x'),function()
return x.Config.walkdynamic end)local bY=self:Card(bW,'Loot')self:Toggle(bY,
'Farm precise targets','farmprecise')self:Toggle(bY,'Auto Oil','autooil')self:
SetDropdown(bY,'Auto Oil tasks','oiltasks',n.OilTasks,true)self:Toggle(bY,
'Fast tween to rare items','fastrare')self:SetDropdown(bY,
'Rare items to tween to','raretween',self:LootItems(),true)local bZ=self:Card(bW
,'Hive and items')self:Toggle(bZ,'Reset to the hive when converting',
'resetconvert')self:Toggle(bZ,'Refresh Balloon Blessing','refreshblessing')self:
Visible(self:Slider(bZ,'Refresh below','blessingminutes','',1,59,1,' min'),
function()return x.Config.refreshblessing end)local b_=self:Collapsible(bZ,
function()local b_=0 for b0,b1 in ipairs(n.Dispensers)do b_+=x.Config[b1.key]and
1 or 0 end return('Dispensers  (%d of %d on)'):format(b_,#n.Dispensers)end,
'dispensers')for b0,b1 in ipairs(n.Dispensers)do self:Toggle(b_,b1.label,b1.key)
end self:CondenserDropdown(bZ)local b0=self:Card(bW,'Performance')for b1,b2 in
ipairs(r)do self:Toggle(b0,b2[2],b2[1])end end function bO:WebhookEditor(bW)
local bX bX=self:Input(bW,'Paste Discord webhook and press Enter',nil,nil,
function(bY,bZ)bX.Text=''if bZ and bY~=''then if not self:Set('hook',bY)then
self:Feedback('Enter a valid Discord webhook URL.',false)elseif x.ConfigSaved
then self:Feedback('Webhook saved.',true)else self:Feedback(
'Webhook set for this run. Local save unavailable.',false)end end end)self:
WideButton(bW,'Clear webhook',nil,function()bX.Text=''self:Set('hook','')local
bY=x.ConfigSaved==true self:Feedback(bY and'Webhook cleared.'or
'Cleared for this run. Local save unavailable.',bY)end)end function bO:
BuildRoomCard(bW)local bX=self:Card(bW,'Room & dashboard')self:Text(bX,
[[Room key (Searchers and other Mains with this key share reports)]],bP.Muted)
self:Input(bX,'',{Size=UDim2.new(1,0,0,36),TextSize=12,TextEditable=false},
function()return x.PendingRoom or x.Config.room end)local bY=self:Text(bX,
'New key saved. Room switches after the current task.',bP.Muted)self:Visible(bY,
function()return x.PendingRoom~=nil end)self:Buttons(bX,{{'Copy key',nil,
function()if not setclipboard then return self:Feedback(
'Clipboard is unavailable in this executor.',false)end local bZ=pcall(
setclipboard,x.PendingRoom or x.Config.room)self:Feedback(bZ and
'Room key copied.'or'Could not copy the room key.',bZ)return nil end},{
'Reset my key',nil,function()local bZ,b_=x:ResetRoomKey()local b0=x.PendingRoom
and'New key saved. The room switches after the current task.'or
[[New key active. Give it to your Searchers and any Mains you want to join.]]
self:Feedback(bZ and b0 or b_,bZ)self:RefreshConfigExport()end}},32,13,7)self:
Value(bX,'Searchers on this key',function()if x.Config.nobackend then return
'No backend'end local bZ=x.Room and x.Room.searchers if bZ and bZ.room==x.Config
.room and os.time()-bZ.at<150 then return bZ.count>0 and tostring(bZ.count)or
'None. Check their room_key'end return a0:SearchersActive()and'Yes'or
'None seen yet'end)self:Heading(bX,'Dashboard')local bZ=self:Value(bX,
'Your code',function()return x.Config.nobackend and''or a0:DashboardCode()end)
local b_=self:WideButton(bX,'Copy dashboard link','accent',function()if
setclipboard and not x.Config.nobackend then setclipboard(p.dashboardurl..
'/dash?code='..a0:DashboardCode())self:Feedback('Dashboard link copied.',true)
end end)local b0=self:Text(bX,'Dashboard is off while No backend is on',bP.Muted
)self:Bind(function()bZ.Visible=not x.Config.nobackend b_.Visible=not x.Config.
nobackend b0.Visible=x.Config.nobackend end)self.FeedbackLabel=self:Text(bX,'',
bP.Muted)end function bO:BuildConfigCard(bW)local bX=self:Card(bW,
'Configuration')local bY=self:Collapsible(bX,'Export, import and presets',
'configtools')self:Text(bY,'Export config')self.ExportConfigBox=self:Input(bY,
'Your current config appears here',{Size=UDim2.new(1,0,0,96)})x:Connect(self.
ExportConfigBox.Focused,function()self.ExportConfigBox.Text=x:ExportConfig()self
.ExportConfigBox.CursorPosition,self.ExportConfigBox.SelectionStart=#self.
ExportConfigBox.Text+1,1 end)x:Connect(self.ExportConfigBox.FocusLost,function()
self:RefreshConfigExport()end)self:Text(bY,
'Import config \u{2014} paste and press Enter')self.ImportConfigBox=self:Input(
bY,'Paste config and press Enter',{Size=UDim2.new(1,0,0,72)},nil,function(bZ,b_)
if not b_ then return end local b0,b1=x:ImportConfig(bZ)self:Feedback(b0 and
'Config imported.'or b1,b0)if b0 then self.ImportConfigBox.Text=''end self:
RefreshConfigExport()end)self:Text(bY,
'Main presets keep your hop targets and sprout choices.')local bZ={}for b_,b0 in
ipairs({'Main (Searchers)','Main (Solo)','Stingers only'})do bZ[#bZ+1]={b0,nil,
function()local b1,b2=x:ApplyPreset(b0)self:Feedback(b1 and b0..' preset saved'
or b2,b1)self:RefreshConfigExport()end}end self:Buttons(bY,bZ,36,12,7)end
function bO:RoomMains()local bW,bX=x.Running and 1 or 0,os.time()for bY,bZ in
pairs(x.Room and x.Room.peers or{})do if bY~=e.Name and(bZ.role=='Main'or bZ.
role=='Solo')and bZ.running~=false and bX-(tonumber(bZ.last)or 0)<150 then bW+=1
end end return bW end function bO:BuildMultiMainCard(bW)local bX=self:Card(bW,
'Multi-main (several Mains, one set of Searchers)')self:Text(bX,
[[1. On the Main your Searchers already use, press Copy key above.]],bP.Muted)
self:Text(bX,
[[2. On every other Main, paste that key here and press Join this room.]],bP.
Muted)self:Text(bX,
[[3. Leave the Searchers alone. They keep the first Main's key and now report to all the Mains.]]
,bP.Muted)self:Text(bX,
[[Mains in one room all join the same Vicious (everyone gets the reward). Sprouts, Windy and Mondo go to one Main each, so they never fight over them.]]
,bP.Muted)self:Text(bX,
[[Each Main keeps its own dashboard and settings; the Searchers show on the first Main's dashboard.]]
,bP.Muted)self:Value(bX,'This Main',function()if x.Config.nobackend then return
'No backend (no room)'end return x.RoomOverride and'In a shared room'or
'In its own room'end)self:Value(bX,'Mains in this room now',function()return x.
Config.nobackend and'-'or tostring(self:RoomMains())end)local bY=self:Input(bX,
"Paste the first Main's room key")self:Buttons(bX,{{'Join this room','accent',
function()local bZ,b_=x:SetRoomOverride(bY.Text)if bZ then bY.Text=''end local
b0=x.Config.nobackend and'Room saved. Turn off No backend to use it.'or x.
PendingRoom and'Room saved. Joining after the current task.'or
[[Joined. This Main now takes reports from that room's Searchers.]]self:
Feedback(bZ and b0 or b_,bZ)end},{'Leave (use my own key)',nil,function()local
bZ,b_=x:SetRoomOverride(nil)local b0=x.PendingRoom and
'Room saved. Switching after the current task.'or"Back in this Main's own room."
self:Feedback(bZ and b0 or b_,bZ)end}},32,12,7)self:Text(bX,
[[Do not press Reset my key on the first Main: its Searchers and joined Mains would lose the room.]]
,bP.Muted)self.MultiFeedback=self:Text(bX,'',bP.Muted)end function bO:
CondenserDropdown(bW)local bX={}for bY,bZ in ipairs(n.CondenseNectars)do table.
insert(bX,bZ:sub(1,1):upper()..bZ:sub(2))end self:Dropdown(bW,'Nectar Condenser'
,bX,function(bY)return x.Config.condenser and x.Config['cond'..bY:lower()]end,
function(bY,bZ)local b_=x.Config local b0=false for b1,b2 in ipairs(n.
CondenseNectars)do local b3='cond'..b2 if b2==bY:lower()then b_[b3]=bZ elseif
not b_.condenser then b_[b3]=false end b0=b0 or b_[b3]==true end b_.condenser=b0
x.NextCondense=nil end,true,true)end function bO:BuildSettingsPage()local bW=
self:Page('settings','Settings','SETUP')self:BuildRoomCard(bW)self:
BuildMultiMainCard(bW)local bX=self:Card(bW,'Discord reports')local bY=self:
Collapsible(bX,function()return'Webhook  ('..(x.Config.hook==''and'not set'or
'set')..')'end,'webhook')self:WebhookEditor(bY)self:Toggle(bY,
'Searchers post only finds I hunt','hookfilter')self:Input(bY,
'Discord user ID (for pings)',nil,function()return x.Config.uid end,function(bZ)
self:Set('uid',bZ)end)self:WideButton(bY,'Send now','accent',function()task.
spawn(function()x:Report(false)end)end,{Size=UDim2.new(1,0,0,26)})local bZ=self:
Card(bW,'Interface')self:Toggle(bZ,'Action Pop-ups','popups')local b_=self:
Button(self:Row(bZ,'Hide key'),'',nil,function()self.CapturingKey=true self:
UpdateControls()end,{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0
),Size=UDim2.fromOffset(96,22)})self:Bind(function()b_.Text=self.CapturingKey
and'Press a key...'or x.Config.hidekey end)self:BuildConfigCard(bW)local b0=self
:Card(bW,'Community')self:WideButton(b0,'Join Discord',nil,function()if
setclipboard then setclipboard('https://discord.gg/ybCcve5h26')x:Notify(
'Discord invite copied')end end,{BackgroundColor3=bP.Discord,TextColor3=bP.White
,TextSize=16,Size=UDim2.new(1,0,0,40),Radius=8})end function bO:
RefreshConfigExport()if self.ExportConfigBox and not self.ExportConfigBox:
IsFocused()then local bW,bX=pcall(x.ExportConfig,x)if bW then self.
ExportConfigBox.Text=bX end end if x.ConfigSaved==false or x.RoomKeySaved==false
then self:Feedback('Could not save settings.',false)end end function bO:
BuildMinimized(bW)self.ToggleButton=self:Create('TextButton',{Name=
'BubbleHopMinimized',Text='',AutoButtonColor=false,BackgroundColor3=bP.Window,
Size=UDim2.fromOffset(300,46),Position=self.Window.Position,Visible=false},self.
Gui)self:Corner(self.ToggleButton,21)self:Stroke(self.ToggleButton)self.
ToggleImage=self:Icon(self.ToggleButton,bW or'',{Name='Logo',AnchorPoint=Vector2
.zero,Position=UDim2.fromOffset(7,7),Size=UDim2.fromOffset(28,28)})self.
MiniTitle=self:Label(self.ToggleButton,'',{FontFace=font('Bold'),TextSize=14,
Position=UDim2.fromOffset(43,5),Size=UDim2.new(1,-55,0,17)})self.MiniSubtitle=
self:Label(self.ToggleButton,'',{TextSize=12,TextColor3=bP.Muted,Position=UDim2.
fromOffset(43,21),Size=UDim2.new(1,-55,0,15)})x:Connect(self.ToggleButton.
InputBegan,function(bX)if isPress(bX)then self.MiniDrag={input=bX,start=bX.
Position,position=self.ToggleButton.Position,moved=false}end end)end function bO
:UpdateMinimized()if not self.MiniTitle then return end self.MiniTitle.Text=x:
ModeLabel()..' \u{b7} '..(x.Running and'running'or'stopped')self.MiniSubtitle.
Text=(x.CurrentField or'')..' \u{b7} '..#d.Players:GetPlayers()..'/6'end
function bO:MoveMinimized(bW)local bX=self.MiniDrag if not bX or not(bW==bX.
input or bW.UserInputType==Enum.UserInputType.MouseMovement)then return end
local bY=bW.Position-bX.start if bY.Magnitude>6 then bX.moved=true end if not bX
.moved then return end local bZ=UDim2.fromOffset(bX.position.X.Offset+bY.X,bX.
position.Y.Offset+bY.Y)self.ToggleButton.Position=self:ClampPosition(bZ,self:
Viewport(),self.ToggleButton.Size.X.Offset,46)self.Window.Position=self.
ToggleButton.Position end function bO:EndMinimized(bW)local bX=self.MiniDrag if
not bX or not(bW==bX.input or bW.UserInputType==Enum.UserInputType.MouseButton1)
then return end self.MiniDrag=nil if bX.moved then self:SavePosition()else self:
Show(true)end end function bO:Show(bW)if not bW and self.Window.Visible then
self.ToggleButton.Position=self:ClampPosition(self.Window.Position,self:
Viewport(),self.ToggleButton.Size.X.Offset,46)end if bW then self:Layout()end
self.Window.Visible=bW self.ToggleButton.Visible=not bW self:UpdateMinimized()if
not bW then self:CloseDropdown()end end function bO:BuildLogo()local bW local bX
=getcustomasset or getsynasset if writefile and bX then local bY,bZ=pcall(
function()local bY=x.Folder..'/logo.png'x:Write(bY,decodeBase64(bS),true)return
bX(bY)end)if bY then bW=bZ else x:Log('Logo unavailable: '..tostring(bZ))end end
if bW then self.Brand.Image,self.HeaderImage.Image=bW,bW self.Brand.Parent.
BackgroundTransparency=1 self.BadgeGradient.Enabled=false end return bW end
function bO:UpdateControls()for bW,bX in ipairs(self.Controls)do bX()end self:
UpdateMinimized()if self.ActiveTab=='settings'then self:RefreshConfigExport()end
end function bO:Update()self:UpdateControls()end function x:RefreshControls()if
bO.Window then bO:Update()end end function x:UpdateUI()if bO.Window then bO:
Update()end end function bO:Viewport()local bW=self.Gui.AbsoluteSize if bW.X>16
and bW.Y>16 then return bW end return workspace.CurrentCamera and workspace.
CurrentCamera.ViewportSize or Vector2.new(1280,720)end function bO:ClampPosition
(bW,bX,bY,bZ)return UDim2.fromOffset(math.clamp(bW.X.Offset,8,math.max(8,bX.X-bY
-8)),math.clamp(bW.Y.Offset,8,math.max(8,bX.Y-bZ-8)))end function bO:Layout()
local bW=self:Viewport()local bX=self:Preferences()local bY=self.HeaderHeight+
self.FooterHeight local bZ,b_=math.max(1,bW.X-16),math.max(1,bW.Y-16)local b0=
math.min(bZ/self.Width,b_/(self.MinHeight+bY))local b1=n.number(bX.scale,0.85,
self.MinScale,self.MaxScale)local b2=math.min(b1,b0)local b3=math.max(self.
MinHeight,b_/b2-bY)local b4=math.clamp(n.number(bX.h,560),self.MinHeight,b3)+bY
self.Scale=b2 self.WindowScale.Scale=b2 self.Window.Size=UDim2.fromOffset(self.
Width,b4)self.Window.Position=self:ClampPosition(self.Window.Position,bW,self.
Width*b2,b4*b2)if self.ToggleButton then local W=math.min(300,bZ)self.
ToggleButton.Size=UDim2.fromOffset(W,46)self.ToggleButton.Position=self:
ClampPosition(self.ToggleButton.Position,bW,W,46)end end function bO:
ResetWindowSize()local bW=self:Preferences()bW.scale,bW.h=nil,nil self.
WindowDrag=nil self:Layout()self:SavePosition()end function bO:SavePosition()
local bW=self:Preferences()bW.xs,bW.ys=0,0 bW.xo,bW.yo=self.Window.Position.X.
Offset,self.Window.Position.Y.Offset x:Save()end function bO:MountGui(bW)bW.
Parent=assert(e:WaitForChild('PlayerGui',15),'PlayerGui is unavailable')end
function bO:Build()self.Gui=self:Create('ScreenGui',{Name='BubbleHop',
ResetOnSpawn=false,IgnoreGuiInset=false,DisplayOrder=3,ZIndexBehavior=Enum.
ZIndexBehavior.Sibling})self:MountGui(self.Gui)x.UIStage='window'self:
BuildWindow()local bW=self:Preferences()self.Window.Position=UDim2.fromOffset(bW
.xo or 190,bW.yo or 100)x.UIStage='pages'self:BuildMainPage()self:
BuildLevelPage('vicious','Vicious','Vicious Bee','HUNTING','vic')self:
BuildSproutsPage()self:BuildWindyPage()self:BuildBossesPage()self:
BuildPlantersPage()self:BuildUtilityPage()self:BuildSettingsPage()x.UIStage=
'logo'self:BuildMinimized(self:BuildLogo())self:BindInput()self:Layout()self:
Select('main')end function bO:BindInput()local function begin(bW,bX)if isPress(
bW)then self.WindowDrag={input=bW,mode=bX,start=bW.Position,position=self.Window
.Position,scale=self.Scale,height=self.Window.Size.Y.Offset-self.HeaderHeight-
self.FooterHeight}end end x:Connect(self.Header.InputBegan,function(bW)begin(bW,
'move')end)x:Connect(self.ResizeHandle.InputBegan,function(bW)begin(bW,'height')
end)x:Connect(self.CornerGrip.InputBegan,function(bW)begin(bW,'corner')end)x:
Connect(d.UserInputService.InputChanged,function(bW)self:MoveMinimized(bW)local
bX=self.SliderDrag if bX and(bW==bX.input or bW.UserInputType==Enum.
UserInputType.MouseMovement)then bX.update(bW)end local bY=self.WindowDrag if bY
and(bW==bY.input or bW.UserInputType==Enum.UserInputType.MouseMovement)then
local bZ=bW.Position-bY.start local b_=self:Preferences()local b0=self.
HeaderHeight+self.FooterHeight if bY.mode=='height'then b_.h=math.max(self.
MinHeight,bY.height+bZ.Y/self.Scale)elseif bY.mode=='corner'then local b1=math.
clamp((self.Width*bY.scale+bZ.X)/self.Width,self.MinScale,self.MaxScale)local b2
=(bY.height+b0)*bY.scale+bZ.Y b_.scale=b1 b_.h=math.max(self.MinHeight,b2/b1-b0)
else self.Window.Position=UDim2.fromOffset(bY.position.X.Offset+bZ.X,bY.position
.Y.Offset+bZ.Y)end self:Layout()end end)x:Connect(d.UserInputService.InputEnded,
function(bW)self:EndMinimized(bW)if not isPress(bW)then return end if self.
SliderDrag and(bW==self.SliderDrag.input or bW.UserInputType==Enum.UserInputType
.MouseButton1)then self.SliderDrag=nil x:Save()end if self.WindowDrag and(bW==
self.WindowDrag.input or bW.UserInputType==Enum.UserInputType.MouseButton1)then
self.WindowDrag=nil self:SavePosition()end end)x:Connect(d.UserInputService.
InputBegan,function(bW,bX)if self.CapturingKey and bW.UserInputType==Enum.
UserInputType.Keyboard then self.CapturingKey=false if bW.KeyCode~=Enum.KeyCode.
Unknown then x:SetOption('hidekey',bW.KeyCode.Name)end self:UpdateControls()
return end if not bX and bW.KeyCode.Name==x.Config.hidekey then self:Show(not
self.Window.Visible)end if bW.KeyCode==Enum.KeyCode.Escape then self:
CloseDropdown()end end)x:Connect(self.Gui:GetPropertyChangedSignal(
'AbsoluteSize'),function()self:Layout()end)end function x:LeaveSlowSprout(bW)if
os.clock()<(bW.leaveCheck or 0)then return false end bW.leaveCheck=os.clock()+5
local bX=self:TrackSproutPollen(bW)if not bX or bX<n.SPROUT_SLOW_SECONDS then
return false end local bY=bW.pollenAt and bW.pollenSeen and bW.pollenSeen-bW.
pollenAt or 0 local bZ=bY>=60 and bX>q-(os.clock()-bW.started)local b_=not bZ
and self.Config.room~=''and a0:NextEvent()or nil if not bZ and not(b_ and n.
leaveSprout(bW.kind,bX,b_,n.sproutRate(self.Stats),os.time(),self.Stats))then
return false end if bW.pollenAt and bW.pollen then n.learnSproutRate(self.Stats,
bW.pollen0-bW.pollen,bY)end self.Completed[bW.object]=true self.ActiveSprout,
self.DiggingSprout=nil,nil local b0=bZ and'sproutsGaveUp'or'sproutsLeft'self.
Stats.s[b0]=n.number(self.Stats.s[b0],0,0)+1 local b1=bX==math.huge and
'no progress'or('about %d min left'):format(math.ceil(bX/60))if bZ then self:
Log(([[Gave up on a %s sprout at %s early (%s, past the %d min limit)]]):format(
bW.kind,bW.field.Name,b1,q/60))return true end local b2=workspace:
FindFirstChild('Sprouts')local b3=n.reportRank(b_)for b4,W in ipairs(b2 and b2:
GetChildren()or{})do local X=W.Name=='Sprout'and self:SproutType(W)if X and n.
reportRank({kind='spr',rarity=X})<=b3 then self.Completed[W]=true end end self:
Log(('Left a slow %s sprout at %s (%s) for a %s report'):format(bW.kind,bW.field
.Name,b1,b_.kind=='spr'and tostring(b_.rarity)..' sprout'or b_.kind))return true
end function x:CheckHuntFilters()local bW,bX=self.ActiveSprout,self.ActiveTarget
local bY=bW and not self.PendingSproutLoot and not n.huntEnabled(self.Config,
'spr',bW.kind)if bY then self.ActiveSprout,self.DiggingSprout=nil,nil end if
self.TaskKind=='sprout'and bY or self.TaskKind=='fight'and bX and not n.
huntEnabled(self.Config,bX.kind,bX.rarity)and not self.PendingSproutLoot and not
self.PendingEventLoot then self:CancelTask(self.TaskKind)end end function x:
FindTarget()self:CheckHuntFilters()if self.ActiveSprout then local bW=self.
ActiveSprout return{kind='spr',object=bW.object,field=bW.field,rarity=bW.kind,
level=0}end for bW,bX in ipairs(self:EnabledModes())do if bX=='mondo'then local
bY=self:FindMonster('Mondo Chick',true)local bZ=workspace:FindFirstChild(
'FlowerZones')local b_=bZ and bZ:FindFirstChild('Mountain Top Field')if bY and
not self.Completed[bY]and self:FieldAllowed(b_)then return{kind='mon',object=bY,
field=b_,level=self:MonsterLevel(bY)}end elseif bX=='vichop'then local bY,bZ,b_,
b0,b1=self:FindVicious()if bY or b1 then return{kind='vic',object=bY,field=bZ,
level=b_,gifted=b0,thorn=b1}end elseif bX=='sprouts'then local bY,bZ,b_=self:
FindSprout()if bY then return{kind='spr',object=bY,field=bZ,level=0,rarity=b_}
end elseif bX=='fireflies'then local bY,bZ=self:FindFireflies()if bY then return
{kind='fly',object=bY,field=bZ,level=0}end elseif bX=='windy'then local bY,bZ,b_
=self:FindWindy()if bY then return{kind='wnd',object=bY,field=bZ,level=b_}end
end end return nil end function x:ScanFinds()local bW,bX={},{}local function add
(bY,bZ,b_)local b0=self:Position(bZ)local b1=b0 and self:Field(b0,bY~='spr')if
b1 and not bX[bY..':'..b1.Name]then bX[bY..':'..b1.Name]=true local b2=b_ or{}b2
.t,b2.field=bY,b1.Name bW[#bW+1]=b2 end end local bY=workspace:FindFirstChild(
'Monsters')for bZ,b_ in ipairs(bY and bY:GetChildren()or{})do local b0=b_:
FindFirstChildOfClass('Humanoid')if not b0 or b0.Health>0 then local b1=self:
MonsterLevel(b_)if b_.Name:find('Vicious Bee',1,true)and b0 then add('vic',b_,{
lvl=b1,gifted=b_.Name:find('Gifted',1,true)~=nil})elseif b_.Name:find(
'Windy Bee',1,true)then add('wnd',b_,{lvl=b1})elseif b_.Name:find('Mondo Chick',
1,true)and b0 then add('mon',b_,{lvl=b1})end end end local bZ=workspace:
FindFirstChild('Particles')local b_=bZ and bZ:FindFirstChild('WTs')for b0,b1 in
ipairs(b_ and b_:GetChildren()or{})do if b1.Name=='WaitingThorn'and b1:IsA(
'BasePart')then add('vic',b1,{lvl=0,gifted=false})end end local b0=workspace:
FindFirstChild('NPCBees')for b1,b2 in ipairs(b0 and b0:GetChildren()or{})do if
b2.Name:find('Windy',1,true)then add('wnd',b2,{lvl=self:MonsterLevel(b2)})end
end local b1=workspace:FindFirstChild('Sprouts')for b2,b3 in ipairs(b1 and b1:
GetChildren()or{})do local b4=self:SproutType(b3)if b4 then add('spr',b3,{rarity
=b4})end end return bW end local bW=10 function x:ShareSkipped()if self.Config.
nobackend or self.Config.room==''or self.Hopping or os.clock()<(self.
NextShareScan or 0)then return end self.NextShareScan=os.clock()+bW local bX=d.
Players if#bX:GetPlayers()>=bX.MaxPlayers then return end if not self.
SharedFinds or self.SharedFinds.job~=self.Job then self.SharedFinds={job=self.
Job}end local bY for bZ,b_ in ipairs(self:ScanFinds())do local b0=b_.t..':'..b_.
field bY=bY or a0:Wants()if not self.SharedFinds[b0]and not n.wantsFind(bY,b_)
then self.SharedFinds[b0]=true b_.job,b_.by,b_.rid,b_.skip=self.Job,e.Name,h:
GenerateGUID(false),true b_.players=#bX:GetPlayers()self.Stats.s.shared=n.
number(self.Stats.s.shared,0,0)+1 task.spawn(function()pcall(a0.Publish,a0,b_,3)
end)end end end function x:EnabledModes()local bX={}if self.Config.mondo and
self:BeeCount()>=25 then bX[#bX+1]='mondo'end for bY,bZ in ipairs({'vichop',
'sprouts','windy'})do if n.modeEnabled(self.Config,({vichop='vic',sprouts='spr',
windy='wnd'})[bZ])then bX[#bX+1]=bZ end end if self.Config.hopfireflies then bX[
#bX+1]='fireflies'end return bX end function x:SoloQuickScan()if self.Config.
donthop and not self.Config.nobackend then return false end local bX=self:
EnabledModes()return#bX==1 and(bX[1]=='vichop'or(bX[1]=='sprouts'and not self:
OwnHive()and not self:BlessingDue()))end function x:ModeLabel()local bX={}for bY
,bZ in ipairs({{'vic','Vic'},{'spr','Sprouts'},{'wnd','Windy'},{'mon','Mondo'},{
'fly','Fireflies'}})do if n.modeEnabled(self.Config,bZ[1])then bX[#bX+1]=bZ[2]
end end return#bX>0 and table.concat(bX,' + ')or'No hop targets'end function x:
EffectiveMode()return self:EnabledModes()[1]or self.Config.mode end function x:
AnnounceTarget(bX)if bX.kind~='wnd'then return end local bY,bZ=self.Stats.s,os.
time()local b_=bY.windySeen if type(b_)~='table'or b_.job~=self.Job or bZ-b_.at>
300 then bY.windyFound=(tonumber(bY.windyFound)or 0)+1 end bY.windySeen={job=
self.Job,at=bZ}end local bX=600 function x:RunMaintenance(bY,bZ)self.Stats.
lastRoutineCheck=os.time()local b_=bZ and function()return self.Config.room~=''
and a0:NextEvent()~=nil end or nil if not self:DonateWindShrine(bY,b_)or not
self:UseDispensers(bY,b_)or not self:CondenseNectar(bY,b_)then return false end
self.ActiveTask='planters'local b0=self:ManagePlanters(bY,b_)self.ActiveTask=nil
if b0==false then self:SetStatus('Collecting planter loot')return false end if
not self:OwnHive()then local b1=self.ConversionPending or self:PollenFull()or
self:BlessingDue()local b2=self.ConversionRetry and os.clock()<self.
ConversionRetry.at and not self:BlessingDue()if not b1 or b2 or(b_ and b_())or
not self:ClaimHive(bY)then return self:IsRunning(bY)end end if not self:
RefreshBalloonBlessing(bY,b_)then return false end self.ActiveTask='conversion'
local b1=self:Convert(bY,b_)self.ActiveTask=nil return not b1 end local bY={fly=
'fireflies',vic='kills',spr='sprouts',wnd='windy',mon='mondo'}local bZ=20 local
b_=280 local b0=10 local b1={fly='Fireflies',vic='Vicious Bee',spr='sprout',wnd=
'Windy Bee',mon='Mondo Chick'}function x:NoteTake(b2)local b3=type(self.Stats.s.
takes)=='table'and self.Stats.s.takes or{}b3[b2]=n.number(b3[b2],0,0)+1 local b4
=self.Take if b4 and b4.age and(b2=='kill'or b2=='gone')then b3[b2..'age']=n.
number(b3[b2..'age'],0,0)+b4.age end if b4 and b4.age and b4.kind=='vic'then
local W=n.ageBand(b4.age)local X=type(b3.ab)=='table'and b3.ab or{}local Z=type(
X[b2])=='table'and X[b2]or{}Z[W]=n.number(Z[W],0,0)+1 X[b2],b3.ab=Z,X end if b4
and b4.kind=='vic'and b4.age and not b4.gifted and(b2=='kill'or b2=='gone'or b2
=='lost')then self.Stats.vicages=n.noteVicAge(type(self.Stats.vicages)=='table'
and self.Stats.vicages or{},b4.age,b2=='kill')end if b4 and b4.kind=='vic'and b4
.lvl and(b2=='kill'or b2=='lost'or b2=='died'or b2=='timeout')then self.Stats.
vicodds=n.noteVicOdds(type(self.Stats.vicodds)=='table'and self.Stats.vicodds or
{},b4.lvl,b4.gifted,b2=='kill')end self.Stats.s.takes=b3 self.Take=nil end
function x:ArriveTake()local b2=self.Stats.take self.Stats.take=nil if type(b2)
~='table'or type(b2.job)~='string'or(b2.room and b2.room~=self.Config.room)then
return end if b2.job~=self.Job then self:NoteTake('joinfail')return end local b3
=tonumber(b2.reported)and math.clamp(os.time()-b2.reported,0,3600)or nil self.
Take={kind=b2.kind,arrived=os.clock(),age=b3,lvl=tonumber(b2.lvl),gifted=b2.
gifted==true}if tonumber(b2.sent)then local b4=type(self.Stats.s.takes)=='table'
and self.Stats.s.takes or{}b4.hopsum=n.number(b4.hopsum,0,0)+math.clamp(os.time(
)-b2.sent,0,300)b4.hops=n.number(b4.hops,0,0)+1 local W,X=tonumber(b2.sentms),
tonumber(b2.tpms)local Z=W and X and tonumber(workspace.DistributedGameTime)if Z
and X>=W then local _,b5=DateTime.now().UnixTimestampMillis,math.floor(Z*1000)
local function add(b6,b7)b4[b6]=n.number(b4[b6],0,0)+math.clamp(math.floor(b7),0
,300000)end add('claimms',X-W)add('tpms',_-X-b5)add('loadms',b5)add('splits',1)
end self.Stats.s.takes=b4 end end function x:TakeFight(b2)local b3=self.Take if
not b3 or not b2 or b2.kind~=b3.kind then return function()end end local b4=bY[
b3.kind]local b5=n.number(self.Stats.s[b4],0,0)local b6,b7=self:Character()local
W=os.clock()return function()if self.Take==b3 then local X,Z=self:Character()
local _=n.number(self.Stats.s[b4],0,0)>b5 local b8=(self.ResetToHiveAt or-math.
huge)>=W local b9=_ and'kill'or(b7 and Z~=b7 and not b8)and'died'or os.clock()-W
>=b_ and'timeout'or'lost'local ca=self.ViciousStages if b9=='kill'and b3.kind==
'vic'and ca and ca.at>=W then local cb=type(self.Stats.s.takes)=='table'and self
.Stats.s.takes or{}local function add(cc,cd)cb[cc]=n.number(cb[cc],0,0)+math.
floor(math.max(0,cd)+0.5)end add('readysum',W-b3.arrived)add('walksum',ca.walk)
add('fightsum',ca.fight)add('rewardsum',ca.reward)cb.staged=n.number(cb.staged,0
,0)+1 self.Stats.s.takes=cb end self:NoteTake(b9)end end end function x:
CheckTakeGone()local b2=self.Take if b2 and os.clock()-b2.arrived>=bZ and self.
ActiveTask==nil then self:NoteTake('gone')end end function x:PendingWorkPause(b2
)self:CheckHuntFilters()if self.Hopping then return 0.25 end local b3=self.
PendingEventLoot or self.PendingSproutLoot or self.PendingBossLoot or self.
PendingPlanterLoot if b3 and self.SubTask==nil then self.SubTask='loot'elseif
not b3 and self.SubTask=='loot'then self.SubTask=nil end if self.
BlessingOwnChallenge and not self:RefreshBalloonBlessing(b2)then return 0.5 end
if self.PendingEventLoot and not self:FinishEventLoot(b2)then return 0.5 end if
self.PendingSproutLoot and not self:FinishSproutLoot(b2)then return 0.5 end if
self.ActiveSprout then local b4=self.ActiveSprout self:TrackMode('sprouts')self:
FarmSprout(b4.object,b4.field,b4.kind,b2)return 0.1 end if self.PendingBossLoot
then self:TrackMode('bosses')if not self:FinishBossLoot(b2)then return 0.5 end
end if self.PendingPlanterLoot and not self:FinishPlanterLoot(b2)then return 0.5
end return nil end function x:FightTarget(b2,b3)if not n.huntEnabled(self.Config
,b2.kind,b2.rarity)then return end self:TrackMode(({fly='fireflies',vic='vichop'
,spr='sprouts',wnd='windy',mon='mondo'})[b2.kind])self.CurrentField=b2.field.
Name self:AnnounceTarget(b2)self.ActiveTask=b2.kind local b4=self:TakeFight(b2)
self.ActiveTarget=b2 if b2.kind=='fly'then self:FarmFireflies(b2.field,b3)elseif
b2.kind=='vic'then self:FightVicious(b2.object,b2.field,b2.level,b2.gifted,b3,b2
.thorn)elseif b2.kind=='spr'then self:FarmSprout(b2.object,b2.field,b2.rarity,b3
)elseif b2.kind=='wnd'then self:FightWindy(b2.object,b2.field,b2.level,b3)else
self:FightMondo(b2.object,b2.field,b3)end self.ActiveTask,self.ActiveTarget=nil,
nil b4()end function x:TakeReport(b2,b3)if not n.huntEnabled(self.Config,b2.kind
,b2.rarity)then return end self.HopHold=b2.hold==true self.Stats.take={job=b2.
job,kind=b2.kind,field=b2.field,reported=b2.last,sent=os.time(),room=self.Config
.room,lvl=b2.lvl,gifted=b2.gifted or nil,sentms=DateTime.now().
UnixTimestampMillis}if self.ReportWaitingSince then local b4=type(self.Stats.s.
takes)=='table'and self.Stats.s.takes or{}b4.waitsum=n.number(b4.waitsum,0,0)+
math.floor(os.clock()-self.ReportWaitingSince+0.5)b4.waits=n.number(b4.waits,0,0
)+1 self.Stats.s.takes=b4 self.ReportWaitingSince=nil end self:Hop(b3,b2.job)
self.Stats.take=nil self.HopHold=nil end local b2=4 function x:RoomCaughtUp()if
self.Config.nobackend or self.Config.room==''then return true end return(self.
Room.polledAt or-math.huge)>=self.ServerArrived or os.clock()-self.ServerArrived
>=b2 end function x:WaitOrHopAlone(b3)if self.Config.hopfireflies and self:
FireflyNight()and os.clock()<math.max(self.ServerArrived+6,self.FireflyWaitUntil
or 0)then self:SetStatus('Waiting for Fireflies to land')return end local b4=
self.Config.donthop and not self.Config.nobackend if b4 and(a0:SearchersActive()
or os.clock()-self.ServerArrived<15)then self:SetStatus(
'Waiting for searcher reports')elseif#self:EnabledModes()>0 and os.clock()-self.
ServerArrived>=2 and self:RoomCaughtUp()then self:SetStatus(b4 and
[[No Searchers reporting (check their room_key matches this Main's). Hopping myself]]
or'No matching target. Looking in another server')if b4 and os.time()-(self.
RoomHintAt or 0)>=600 then self.RoomHintAt=os.time()self:Log(
[[No Searcher has reported in this room for 2 minutes. If they are running, copy this Main's room key ]]
..
[[(Settings, Room) into each Searcher's room_key. The dashboard counts Searchers left on an old key.]]
)end if not b4 and not self.Config.nobackend then task.spawn(function()pcall(a0.
Publish,a0,{t='seen',job=self.Job,by=e.Name})end)end self:Hop(b3,nil,b4)else
self:SetStatus('Waiting for '..self:ModeLabel())end end function x:ArriveRun(b3)
if not self:WaitGameData(b3)then return false end self:ArriveTake()if self.
RepeatArrival then self.RepeatArrival=false self:BounceRepeat(b3)end return true
end local b3={loot=true,sprout=true,fight=true,conversion=true,chores=true,
bosses=true,report=true}local b4=600 function x:CountRunTime()local b5=os.clock(
)local b6=math.min(b5-(self.RunClockAt or b5),5)self.RunClockAt=b5 if b6<=0 then
return end local b7=self.Status=='Waiting for searcher reports'self.RunCarry=(
self.RunCarry or 0)+b6 self.IdleCarry=(self.IdleCarry or 0)+(b7 and b6 or 0)if
self.RunCarry>=1 then local b8=type(self.Stats.s.takes)=='table'and self.Stats.s
.takes or{}local b9,ca=math.floor(self.RunCarry),math.floor(self.IdleCarry)b8.
runsum=n.number(b8.runsum,0,0)+b9 b8.idlesum=n.number(b8.idlesum,0,0)+ca self.
RunCarry,self.IdleCarry=self.RunCarry-b9,self.IdleCarry-ca self.Stats.s.takes=b8
end end function x:SchedulerState(b5)self:CountRunTime()if self.Stats.
stingerLateUntil and os.clock()>=(self.NextStingerCheck or 0)then self.
NextStingerCheck=os.clock()+5 self:ReconcileStingers()end if os.clock()>=(self.
NextClientCheck or 0)then self.NextClientCheck=os.clock()+60 pcall(self.
CheckGameClient,self)end pcall(self.ShareSkipped,self)local b6=not self.Hopping
and self:FindTarget()or nil if b6 and b6.kind=='fly'then local b7=self.Config.
room~=''and a0:NextEvent()if(b7 and b7.kind~='fly')or self.MemoryHigh or(self.
Take and self.Take.kind~='fly'and os.clock()-self.Take.arrived<b0)then b6=nil
end end if b6 and b6.kind~='fly'and not self.Take and self.Config.room~=''then
local b7=a0:NextEvent()if b7 and n.reportBeats(b7,b6,os.time(),self.Stats)then
b6=nil end end local b7=not b6 and self.Config.room~=''and a0:NextEvent()or nil
if b7 and not self.ReportWaitingSince then self.ReportWaitingSince=os.clock()
elseif not b7 and not b6 then self.ReportWaitingSince=nil end local b8=os.time()
local b9=n.number(self.Stats.lastRoutineCheck,b8,0,b8)self.Stats.
lastRoutineCheck=b9 local ca=b8-b9>=bX local cb=b5.chores~=nil and not b5.bosses
local cc=self.PendingEventLoot or self.PendingSproutLoot or self.PendingBossLoot
or self.PendingPlanterLoot if not cc and self.SubTask=='loot'then self.SubTask=
nil end local cd=self.BlessingOwnChallenge or cc return{hopping=self.Hopping,
loot=cd~=nil and cd~=false,sprout=self.ActiveSprout~=nil,memoryDue=self.Config.
memoryhop~=false and self.MemoryHigh and b8>=(tonumber(self.Stats.memoryRejoinAt
)or 0)+60,conversionDue=(self.ConversionPending or self:PollenFull())and os.
clock()>=(self.ConversionRetry and self.ConversionRetry.at or 0),target=b6 and
b6.kind,ownHive=b6~=nil and self:OwnHive(),looking=self.Take~=nil and os.clock()
-self.Take.arrived<b0,event=b7 and b7.kind,routineDue=ca,scanOnly=not ca and not
cb and self:SoloQuickScan(),choresRan=b5.chores,bossesRan=b5.bosses,targetInfo=
b6,eventInfo=b7}end function x:RunPicked(b5,b6,b7,b8)if not self.Hopping and
self:InVoid()then self:RunTask('void',b7,function()self:RecoverFromVoid(b7)end)
return 0.25 end if b5=='wait'then return 0.25 elseif b5=='look'then self:
SetStatus('Looking for the reported '..(b1[self.Take.kind]or'target'))return 0.5
end local b9=0.5 self:RunTask(b5,b7,function()if b5=='loot'or b5=='sprout'then
b9=self:PendingWorkPause(b7)or 0 elseif b5=='claim'then local ca=b6.targetInfo
and b6.targetInfo.field if self:ClaimHive(b7,ca and ca.Position)then b9=0 elseif
self:IsRunning(b7)then self:SetStatus('Found a target but no hive is available')
self:Hop(b7,nil,nil,true)b9=2 end elseif b5=='memory'then self.Stats.
memoryRejoinAt=os.time()self:SetStatus(
'Roblox memory is high; joining a fresh server')self:Hop(b7,nil,true)elseif b5==
'conversion'then if self:OwnHive()or self:ClaimHive(b7)then self.ActiveTask=
'conversion'local ca=self:Convert(b7)self.ActiveTask=nil if not ca and(self.
ConversionPending or self:PollenFull())and self:IsRunning(b7)and os.clock()>=(
self.ConversionRetry and self.ConversionRetry.at or 0)then self.ConversionRetry=
{at=os.clock()+10,reason='waiting to convert'}end b9=0 elseif self:IsRunning(b7)
then self.ConversionRetry={at=os.clock()+10,reason='no free hive'}self:
SetStatus('Bag full: no free hive')b9=0 end elseif b5=='chores'then b8.chores=
self:RunMaintenance(b7,b6.event==nil)==true b9=b8.chores and 0 or 0.5 elseif b5
=='bosses'then self.ActiveTask='bosses'self:TrackMode('bosses')b8.bosses=self:
ManageBosses(b7,function()return self.Config.room~=''and a0:NextEvent()~=nil end
)~=false or nil self.ActiveTask=nil self:TrackMode(self:EffectiveMode())b9=b8.
bosses and 0 or 0.5 elseif b5=='fight'then self:FightTarget(b6.targetInfo,b7)
elseif b5=='report'then self:TakeReport(b6.eventInfo,b7)elseif self.ClientBroken
and not self.Hopping then self:CheckTakeGone()self:SetStatus(
"Bee Swarm's client is broken here; joining a fresh server")if self:Hop(b7,nil,
true)==true then self.ClientBroken=nil end else self:CheckTakeGone()self:
WaitOrHopAlone(b7)end end)if b5=='fight'or b5=='report'or b5=='idle'then b8.
chores,b8.bosses=nil,nil end return b9 end function x:RunTask(b5,b6,b7)local b8=
b3[b5]and{kind=b5,job=self.Job,at=os.time()}or nil if b8 then self.Stats.task=b8
end local b9,ca=false,nil local cb=task.spawn(function()self.TaskThread,self.
TaskKind=coroutine.running(),b5 local cb,cc=xpcall(b7,debug.traceback)ca,b9=not
cb and cc or nil,true end)while not b9 and self.TaskThread==cb and self:
IsRunning(b6)do task.wait(0.1)end if self.TaskThread==cb then self.TaskThread,
self.TaskKind=nil,nil end if not b9 then pcall(task.cancel,cb)end if b8 and self
.Stats.task==b8 then self.Stats.task=nil end if ca then error(ca,0)end end
function x:CancelTask(b5)local b6=self.TaskThread self.TaskThread,self.TaskKind=
nil,nil if b6 and b6~=coroutine.running()then pcall(task.cancel,b6)end self.
ActiveTask,self.ActiveTarget,self.SubTask,self.DiggingSprout=nil,nil,nil,nil
self.BlessingBusy=false self:CancelMovement()self:DestroyPlatform()self:
ClearBossResources()if self.Converting then self:StopConversion()end local b7,b8
=self:Character()self:ApplyWalkSpeed(b8)if b5=='hop'or self.Hopping then self.
Hopping,self.HopHold=false,nil self.Stats.take=nil pcall(d.TeleportService.
TeleportCancel,d.TeleportService)end self.Stats.task=nil end function x:
ResumeTaskRecord()local b5=self.Stats.task self.Stats.task=nil if type(b5)==
'table'and b5.job==self.Job and type(b5.at)=='number'and os.time()-b5.at>=0 and
os.time()-b5.at<b4 then self:Log((
'Reloaded during %s; picking up where it left off'):format(tostring(b5.kind)))
end end function x:RunScheduled(b5)if not self:ArriveRun(b5)then return end self
:ResumeTaskRecord()local b6={}while self:IsRunning(b5)do self:ApplyPendingRoom()
self:TrackMode(self:EffectiveMode())local b7=self:SchedulerState(b6)local b8=
self:RunPicked(n.pickTask(b7),b7,b5,b6)if b8>0 then task.wait(b8)end end end
function x:ResumeSavedRun(b5)if b5 and b5>0 then if not self.Config.autoresume
then self:Log('Saved run paused because auto-resume is disabled')elseif os.time(
)-b5>=900 then self:Log('Saved run paused because its resume marker expired')
else return self:Start()end self.ResumeTimestamp=nil self:Write(self.Prefix..
'.run',0,true)else local b6=self.Stats.lastStop if type(b6)=='table'and type(b6.
at)=='number'and type(b6.cause)=='string'then local b7=os.time()-b6.at if b7>=0
and b7<900 then self:Log(('Last stop (%ds ago): %s'):format(b7,b6.cause:sub(1,
160)))end end end return false end function x:Start()if self.Running or not self
:OwnsClient()then return false end self:CheckHuntFilters()self:EnsureSession()
self.Running,self.Hopping=true,false self.Generation+=1 self.ActiveClock,self.
ServerArrived=os.clock(),os.clock()self.ActiveMode=self:EffectiveMode()local b5=
self.Generation self:SetStatus('Starting '..self:ModeLabel())self:Save()self:
RefreshControls()self.FarmWorker=task.spawn(function()while self:IsRunning(b5)do
local b6,b7=xpcall(self.RunScheduled,debug.traceback,self,b5)if not self:
IsRunning(b5)then break end self:CancelMovement()self:DestroyPlatform()if not b6
then self.ActiveTask,self.DiggingSprout=nil,nil local b8=tostring(b7):match(
'^[^\n]*'):gsub('^.-:%d+: ',''):sub(1,90)self:SetStatus(
'Recovering from an error: '..b8)self:Log(b7)self:Write(self.Prefix..
'.error.txt',self:DiagnosticText(b7),true)end task.wait(5)end end)task.spawn(
function()self:Watchdog(b5)end)self.ResumeTimestamp=nil return true end local b5
={vic=600,wnd=900,mon=600,spr=q+120,bosses=900,planters=300,conversion=600}local
b6={loot=300,babylove=150}function x:NoteIssue(b7)self:Log(b7)local b8={}for b9=
1,math.min(12,#(self.Logs or{}))do b8[b9]=self.Logs[b9]:sub(1,200)end self.Stats
.issue={at=os.time(),text=self:DiagnosticText(b7):sub(1,200),log=b8}end function
x:CancelStuckTask(b7,b8,b9)self.Stats.s.cancels=n.number(self.Stats.s.cancels,0,
0)+1 self:NoteIssue(('Gave up on %s after %d s (%s)'):format(b7,math.floor(b8),
b9 or'over its time limit'))local ca=self.ActiveTarget if ca and ca.object then
self.Completed[ca.object]=true end if b7=='spr'then local cb=self.ActiveSprout
local cc=cb and cb.object if cc and(cc.Parent or cb.returning)and os.clock()-cb.
started<q then if ca and ca.object==cc then self.Completed[cc]=nil end else if
cc then self.Completed[cc]=true end self.ActiveSprout,self.PendingSproutLoot=nil
,nil end elseif b7=='wnd'or b7=='mon'then self.PendingEventLoot=nil elseif b7==
'bosses'then self.PendingBossLoot=nil self:BackoffFail('bosses')elseif b7==
'planters'then self.PendingPlanterLoot=nil self:BackoffFail('planters')elseif b7
=='conversion'then self:BackoffFail('conversion')elseif b7=='loot'then local cb=
self.PendingSproutLoot if cb and cb.object then self.Completed[cb.object]=true
end self.PendingSproutLoot,self.PendingEventLoot,self.PendingBossLoot,self.
PendingPlanterLoot=nil,nil,nil,nil elseif b7=='babylove'then self:BackoffFail(
'bosses')end if self.Take and b7~='hop'then self:NoteTake('timeout')end self.
ActiveTarget,self.SubTask=nil,nil self:CancelTask(b7)end local b7={vic=90,wnd=
180,mon=90,spr=120,planters=60,conversion=90}function x:ProgressSignature()local
b8,b9,ca=self:Character()local cb=ca and ca.Position local cc=e:FindFirstChild(
'CoreStats')local cd=cc and cc:FindFirstChild('Pollen')local W=cc and cc:
FindFirstChild('Honey')local X=self.ActiveTarget or self.ActiveSprout local Z=
type(X)=='table'and X.object local _=typeof(Z)=='Instance'and Z:
FindFirstChildOfClass('Humanoid')return('%s|%s|%s|%s|%s|%s'):format(cb and math.
floor(cb.X/5)or'-',cb and math.floor(cb.Y/5)or'-',cb and math.floor(cb.Z/5)or'-'
,cd and cd.Value or'-',W and W.Value or'-',_ and math.floor(_.Health)or'-')end
local b9=300 function x:Watchdog(ca)local cb,cc,cd=nil,nil,os.clock()local W=nil
local X={taskSince=os.clock(),movedAt=os.clock(),subSince=os.clock(),hopSince=os
.clock()}while self:IsRunning(ca)do task.wait(10)if not self:IsRunning(ca)then
break end local Z=os.clock()if self.ActiveTask~=X.task then X.task,X.taskSince,X
.movedAt=self.ActiveTask,Z,Z end if self.SubTask~=X.sub then X.sub,X.subSince=
self.SubTask,Z end if(self.Hopping==true)~=(X.hopping==true)then X.hopping,X.
hopSince=self.Hopping==true,Z end local _=self:ProgressSignature()if _~=W or
self.Hopping then W,X.movedAt=_,Z end local ce,cf,cg=self:OverLimit(X,Z)if not
ce and X.task and X.task~='void'and not self.Hopping and self:InVoid()then ce,cf
,cg=X.task,Z-X.taskSince,'under the map'end if ce then self:CancelStuckTask(ce,
cf,cg)X.task,X.sub,X.hopping=nil,nil,nil end local ch=self.Stats and self.Stats.
s or{}local ci=(ch.kills or 0)+(ch.sprouts or 0)+(ch.tokens or 0)+(ch.windy or 0
)+(ch.mondo or 0)+(ch.planters or 0)local cj=('%s|%s|%s'):format(tostring(self.
Status),tostring(self.ActiveTask),tostring(self.Job))Z=os.clock()local ck=self.
ActiveTask==nil and self.Status=='Waiting for searcher reports'if ck or cj~=cb
or ci~=cc then cb,cc,cd,self.Stuck=cj,ci,Z,nil elseif Z-cd>=b9 then local cl=
math.floor((Z-cd)/60)if self.Stuck~=cl then self.Stuck=cl local cm=(
'Stuck in "%s" (task %s) for %d min'):format(tostring(self.Status),tostring(self
.ActiveTask),cl)if cl==math.floor(b9/60)then self:NoteIssue(cm)else self:Log(cm)
end end end end if self.Generation==ca or not self.Running then self.Stuck=nil
end end function x:OverLimit(ca,cb)if ca.hopping then local cc=type(self.Stats.s
.takes)=='table'and self.Stats.s.takes or{}local cd=n.hopLimit(cc.hopsum,cc.hops
)if cb-ca.hopSince>cd then return'hop',cb-ca.hopSince,('hop over its %d s limit'
):format(cd)end return nil end local cc=ca.task and b5[ca.task]if cc and cb-ca.
taskSince>cc then return ca.task,cb-ca.taskSince end local cd=ca.task and b7[ca.
task]if cd and cb-ca.movedAt>cd then return ca.task,cb-ca.taskSince,(
'no progress for %d s'):format(cd)end local ce=ca.sub and b6[ca.sub]if ce and cb
-ca.subSince>ce then return ca.sub,cb-ca.subSince end return nil end function x:
Stop(ca,cb)self.ResumeTimestamp=cb and(self.Running and os.time()or self.
ResumeTimestamp)or nil if not self.Config then return end if self.Running then
local cc=self:DiagnosticText(ca or'stop requested without a reason'):sub(1,160)
self.Stats.lastStop={at=os.time(),cause=cc}self:Log('Stopping: '..cc)end self:
Save()self.Running,self.Hopping,self.Stuck=false,false,nil self.DiggingSprout=
nil self.Generation+=1 self:CancelMovement()self:DestroyPlatform()self:
ClearBossResources()local cc,cd=self:Character()self:ApplyWalkSpeed(cd)if self.
Converting then self:StopConversion()end if self.FarmWorker and self.FarmWorker
~=coroutine.running()then pcall(task.cancel,self.FarmWorker)end if self.
TaskThread and self.TaskThread~=coroutine.running()then pcall(task.cancel,self.
TaskThread)end self.FarmWorker,self.TaskThread,self.TaskKind,self.SubTask=nil,
nil,nil,nil self.ActiveTask,self.ActiveTarget,self.BlessingBusy=nil,nil,false
pcall(d.TeleportService.TeleportCancel,d.TeleportService)self:Save()self:
SetStatus('Stopped')self:RefreshControls()end function x:Unload(ca,cb)if not
self.Alive then return end local cc,cd=pcall(self.Stop,self,ca or
'instance unloaded',cb)self.Running,self.Hopping,self.Alive=false,false,false
self.Generation+=1 if not cc then pcall(self.Log,self,'Unload cleanup: '..
tostring(cd))end for ce,cf in pairs(self.Connections)do pcall(cf.Disconnect,cf)
end table.clear(self.Connections)if self.FarmWorker and self.FarmWorker~=
coroutine.running()then pcall(task.cancel,self.FarmWorker)end if self.TaskThread
and self.TaskThread~=coroutine.running()then pcall(task.cancel,self.TaskThread)
end self.FarmWorker,self.TaskThread,self.ActiveTarget=nil,nil,nil for ce,cf in
ipairs(self.Workers)do if cf~=coroutine.running()then pcall(task.cancel,cf)end
end table.clear(self.Workers)if self.PartAdded then pcall(self.PartAdded.
Disconnect,self.PartAdded)end if self.PartRemoved then pcall(self.PartRemoved.
Disconnect,self.PartRemoved)end pcall(self.CancelMovement,self)pcall(self.
RestoreFieldObstacles,self)pcall(self.DestroyPlatform,self)pcall(self.
ClearBossResources,self)pcall(self.RestorePerformance,self)pcall(self.
RestoreWalkMass,self)self.PartAdded,self.PartRemoved,self.PartCharacter,self.
Parts=nil,nil,nil,nil local ce,cf=self:Character()pcall(self.ApplyWalkSpeed,self
,cf)if self.UI and self.UI.Gui then pcall(self.UI.Gui.Destroy,self.UI.Gui)end if
b.BubbleHop==self then b.BubbleHop=nil b._bhkill,b._bhrescue=nil,nil end end
function x:Inspect()local ca,cb,cc=self:Character()local cd,ce=self:
OwnedPlanters()return{version=self.Version,running=self.Running,generation=self.
Generation,status=self.Status,job=self.Job,bees=self:BeeCount(),hive=self:
OwnHive()~=nil,position=cc and tostring(cc.Position),health=cb and cb.Health,
stingers=self:Inventory().Stinger,kills=self.Stats.s.kills,gained=self.Stats.s.
stingers,bootReady=self.BootReady,queue=j~=nil,planters=#cd,planterSupport=ce,
backendRole=a0:Role(),dashboardEnabled=self.Config.dashboard,relayEnabled=self.
Config.room~=''}end function x:CharacterParts(ca)if self.PartCharacter~=ca then
self:RestoreWalkMass()if self.PartAdded then self.PartAdded:Disconnect()end if
self.PartRemoved then self.PartRemoved:Disconnect()end local cb={}self.
PartCharacter,self.Parts=ca,cb local function add(cc)if cc:IsA('BasePart')then
cb[cc]=true self.NextMassCheck=nil end end for cc,cd in ipairs(ca:
GetDescendants())do add(cd)end self.PartAdded=ca.DescendantAdded:Connect(add)
self.PartRemoved=ca.DescendantRemoving:Connect(function(cc)self:RestoreWalkMass(
cc)cb[cc]=nil if self.Collision[cc]~=nil then cc.CanCollide=self.Collision[cc]
self.Collision[cc]=nil end end)end return self.Parts end function x:
RestoreWalkMass(ca)if not self.WalkMassChanges then return end if ca and not
self.WalkMassChanges[ca]then return end if not ca then self.NextMassCheck=nil
end for cb,cc in pairs(self.WalkMassChanges)do if not ca or ca==cb then pcall(
function()if cb.CustomPhysicalProperties==cc.applied then cb.
CustomPhysicalProperties=cc.original end end)self.WalkMassChanges[cb]=nil end
end end function x:ApplyWalkMass(ca,cb)if not cb or not ca then self:
RestoreWalkMass()return end local cc=os.clock()if self.PartCharacter==ca and
self.NextMassCheck and cc<self.NextMassCheck then return end local cd=self:
CharacterParts(ca)self.NextMassCheck=cc+0.25 self.WalkMassChanges=self.
WalkMassChanges or{}for ce in pairs(cd)do if ce.Parent then local cf=self.
WalkMassChanges[ce]local cg=ce.CustomPhysicalProperties if not cf or cg~=cf.
applied or(cf.original==nil and ce.Material~=cf.material)then if cf and cg==cf.
applied then ce.CustomPhysicalProperties=cf.original cg=cf.original end local ch
=ce.CurrentPhysicalProperties local ci=PhysicalProperties.new(math.clamp(ch.
Density*3,0.01,100),ch.Friction,ch.Elasticity,ch.FrictionWeight,ch.
ElasticityWeight)ce.CustomPhysicalProperties=ci self.WalkMassChanges[ce]={
original=cg,applied=ci,material=ce.Material}end end end end function x:
ApplyWalkSpeed(ca)if not ca then self:RestoreWalkMass()return end local cb=self.
Running and(self.Config.walkspeedon or self.Config.walkdynamic)self:
ApplyWalkMass(ca.Parent,cb)if cb then if self.SpeedHumanoid~=ca then self.
SpeedHumanoid,self.BaseWalkSpeed,self.AppliedWalkSpeed=ca,ca.WalkSpeed,nil
elseif self.AppliedWalkSpeed and math.abs(ca.WalkSpeed-self.AppliedWalkSpeed)>
0.01 then self.BaseWalkSpeed=ca.WalkSpeed end self.AppliedWalkSpeed=n.walkSpeed(
self.BaseWalkSpeed,self.Config)if ca.WalkSpeed~=self.AppliedWalkSpeed then ca.
WalkSpeed=self.AppliedWalkSpeed end elseif self.SpeedHumanoid==ca then if self.
BaseWalkSpeed and(not self.AppliedWalkSpeed or math.abs(ca.WalkSpeed-self.
AppliedWalkSpeed)<=0.01)then ca.WalkSpeed=self.BaseWalkSpeed end self.
SpeedHumanoid,self.BaseWalkSpeed,self.AppliedWalkSpeed=nil,nil,nil end end local
ca=30 function x:Disconnected(cb)if self.Rejoining then return end self.
Rejoining=true self.Stats.alive=nil pcall(self.Save,self)self:Log(
'Disconnected ('..tostring(cb):sub(1,80)..'); rejoining')if not self.Hopping
then task.spawn(function()self:Hop(self.Generation,nil,true)end)end task.spawn(
function()while true do task.wait(ca)if not self.Alive or game.JobId~=self.Job
then return end self:Log('Still disconnected; rejoining the game')self:Rejoin(
false)end end)end local cb,cc=120,800 function x:MemoryUsage()local cd,ce=pcall(
function()return game:GetService('Stats'):GetTotalMemoryUsageMb()end)return cd
and tonumber(ce)or nil end function x:CheckMemory()local cd=self:MemoryUsage()if
not cd or not(cd>0 and cd<math.huge)then return end self.MemoryMb=cd self.
MemoryStarted=self.MemoryStarted or os.clock()if os.clock()-self.MemoryStarted<
cb then return end self.MemoryBase=math.min(self.MemoryBase or cd,cd)local ce=
self.Config.memoryhop~=false and cd-self.MemoryBase>=cc if ce and not self.
MemoryHigh then self:Log((
[[Memory %d MB (%d MB above this server's start); rejoining after current work]]
):format(cd,cd-self.MemoryBase))end self.MemoryHigh=ce end function x:
CheckGameClient()if not self:GameListenersBroken()then self.ClientBrokenSeen=nil
return false end if not self.ClientBrokenSeen then self.ClientBrokenSeen=true
return false end if not self.ClientBroken then self:Log(
[[Bee Swarm's item listener is missing (its client set-up stopped); joining a fresh server when idle]]
)self.Stats.brokenClients=n.number(self.Stats.brokenClients,0,0)+1 end self.
ClientBroken=true return true end function x:CheckLastSession()local cd=self.
Stats.alive self.Stats.alive=nil if not n.unexpectedEnd(cd,self.Job,os.time())
then return false end local ce=cd.task and tostring(cd.task)or(cd.status~=''and
tostring(cd.status))or'unknown'local cf=type(cd.v)=='string'and(' on Main '..cd.
v)or''local cg=tonumber(cd.mem)local ch=tonumber(cd.memBase)local ci=cg and(
', Roblox memory '..cg..' MB')or''if cg and ch then ci..=(
' (%+d MB since baseline)'):format(math.round(cg-ch))end self:Log((
[[Last session ended unexpectedly (crash, kick or closed) at %s%s while %s%s]]):
format(os.date('%H:%M',cd.at),cf,ce,ci))self.Stats.crashes=n.number(self.Stats.
crashes,0,0)+1 return true end function x:StartWorkers()table.insert(self.
Workers,task.spawn(function()while self:OwnsClient()do if self.Running and not
self.Hopping and not self.Converting and self.DiggingSprout then local cd,ce=
pcall(self.Dig,self)if not cd then self:Log('Collector failed '..tostring(ce))
end end task.wait(self.DiggingSprout and self.Config.clickrate or 0.15)end end))
table.insert(self.Workers,task.spawn(function()while self:OwnsClient()do if os.
clock()>=(self.NextPerformancePrune or 0)then self.NextPerformancePrune=os.
clock()+60 pcall(self.PrunePerformance,self)pcall(self.PruneObjectMaps,self)end
if os.clock()>=(self.NextMemorySample or 0)then self.NextMemorySample=os.clock()
+15 pcall(self.CheckMemory,self)end local cd,ce=pcall(function()self:UpdateUI()
if os.clock()-self.LastSave>=10 then self:Save()end end)if not cd then self:Log(
'UI update failed '..tostring(ce))end task.wait(1)end end))table.insert(self.
Workers,task.spawn(function()while self:OwnsClient()do local cd,ce=pcall(a0.
PollRoom,a0)if not cd then self:Log('Room adapter failed '..tostring(ce))end
task.wait(0.25)end end))table.insert(self.Workers,task.spawn(a0.HeartbeatLoop,a0
))table.insert(self.Workers,task.spawn(function()while self:OwnsClient()do local
cd,ce=pcall(function()a0:PollDashboard()if self.Running then self:Report(true)
end end)if not cd then self:Log('Dashboard adapter failed '..tostring(ce))end
task.wait(1)end end))end function x:UpdateCharacterPhysics()if not self.Moving
and not self.SpeedHumanoid and not(self.Running and(self.Config.walkspeedon or
self.Config.walkdynamic))then return end local cd,ce=self:Character()if not cd
then return end if self.Moving then for cf in pairs(self:CharacterParts(cd))do
if cf.Parent then if self.Collision[cf]==nil then self.Collision[cf]=cf.
CanCollide end if cf.CanCollide then cf.CanCollide=false end end end end self:
ApplyWalkSpeed(ce)end function x:Maintenance()self:Connect(d.RunService.
PreSimulation,function()self:UpdateCharacterPhysics()end)self:Connect(e.
CharacterAdded,function(cd)self:ClearBossResources()self.SprinklerField=nil self
.SpeedHumanoid,self.BaseWalkSpeed,self.AppliedWalkSpeed=nil,nil,nil self:
CharacterParts(cd)end)self:Connect(e.Idled,function()pcall(function()d.
VirtualUser:CaptureController()d.VirtualUser:ClickButton2(Vector2.zero)end)end)
self:Connect(e.OnTeleport,function(cd,ce)if not self.Hopping or ce~=a then
return end if cd==Enum.TeleportState.InProgress then self.TeleportInProgress=
true elseif cd==Enum.TeleportState.Failed then self.TeleportFailed=true end end)
self:Connect(d.TeleportService.TeleportInitFailed,function(cd,ce,cf)if cd==e and
self.Hopping then self.TeleportFailed=true self.TeleportFull=self.TeleportFull
or n.serverFull(ce,cf)self:Log('Teleport failed '..tostring(cf))end end)pcall(
function()local cd=game:FindService('NetworkClient')if cd then self:Connect(cd.
ChildRemoved,function()if self.Running and not self.Hopping and not self.
TeleportInProgress then self:Disconnected('connection lost')end end)end end)
pcall(function()self:Connect(d.GuiService.ErrorMessageChanged,function(cd)if
self.Running and cd and cd~=''and not n.serverFull(nil,cd)then self:
Disconnected(cd)end end)end)local cd=e:FindFirstChild('PlayerGui')if cd then
self:Connect(cd.ChildAdded,function(ce)if self.Config.hidegameui and ce.Name==
'ScreenGui'then task.defer(function()if self:OwnsClient()and self.Config.
hidegameui and ce.Parent==cd then self:SetVisual(ce,'Enabled',false,true)end end
)end end)end self:StartWorkers()end local cd=b.BubbleHop x.StartupReady=false x.
ResumeTimestamp=x:ReadResumeTimestamp(cd)if cd and type(cd.Unload)=='function'
then pcall(cd.Unload,cd,'instance replaced',true)elseif type(b._bhkill)==
'function'then pcall(b._bhkill)end if b.BubbleHopSearcher and type(b.
BubbleHopSearcher.Stop)=='function'then pcall(b.BubbleHopSearcher.Stop,b.
BubbleHopSearcher)end b.BubbleHop=x b._bhpremium=true b._bhjob=game.JobId b.
_bhkill=function()x:Unload()end b._bhrescue=function()if not x.Running then
return false end task.spawn(function()x:Hop(x.Generation,nil,true)end)return
true end if b.queue==nil then b.queue=true end local ce,cf=xpcall(function()x.
StartupStage='settings'x:Load()x:CheckReplaced()pcall(x.CheckLastSession,x)x.
StartupStage='game data'if not x:WaitGameStarted()then x:Log(
[[The game did not finish loading in 2 minutes; starting anyway]])end x:
CheckReplaced()local ce=g:WaitForChild('ClientStatCache',30)assert(ce,
'ClientStatCache is unavailable')x.StatCache=require(ce)pcall(function()x.
LocalPlanters=require(g.LocalPlanters)x.EggTypes=require(g.EggTypes).GetTypes()x
.PlanterTypes=require(g.PlanterTypes).GetTypes()end)x.StartupStage=
'capabilities'x.MissingCapabilities=n.missingCapabilities({writefile=writefile,
readfile=readfile,isfile=isfile,request=i,queueteleport=j,getupvalues=debug.
getupvalues})for cf,cg in ipairs(x.MissingCapabilities)do x:Log(
'Your executor has no '..cg.name..': '..cg.effect)end x.StartupStage=
'reload loader'x.BootReady,x.BootError=x:EnsureBoot()if x.BootError then x:Log(x
.BootError)end x.StartupStage='interface'x:CheckReplaced()bO:Build()x.
StartupStage='maintenance'x:CheckReplaced()x:Maintenance()x.StartupStage=
'performance'local cf,cg=pcall(x.ApplyPerformance,x)if not cf then x:Log(
'Performance settings skipped: '..tostring(cg))end x:CheckReplaced()x.
StartupReady=true x.StartupStage='ready'b._bhStartupError=nil x:Log('BubbleHop '
..x.Version..' ready')x:ResumeSavedRun(x.ResumeTimestamp)end,debug.traceback)if
not ce and x.Replaced then if x.UI and x.UI.Gui then pcall(x.UI.Gui.Destroy,x.UI
.Gui)end elseif not ce then if x.StartupStage=='interface'and x.UIStage then x.
StartupStage..=' ('..x.UIStage..')'end b._bhStartupError={stage=x.StartupStage,
message=tostring(cf)}x:Write(x.Prefix..'.startup-error.txt',x.StartupStage..'\n'
..tostring(cf),true)warn('[BubbleHop] startup failed at '..x.StartupStage..': '
..tostring(cf))x:Notify('Startup failed. See executor console.')local cg=x.
Config and x.Config.autoresume and x.ResumeTimestamp pcall(x.Unload,x,
'startup failed')if cg and cg>0 and os.time()-cg<900 then x:Write(x.Prefix..
'.run',cg,true)if x.StartupStage=='game data'then pcall(x.RejoinFailedStartup,x)
end end end return x