local delay = 2.5 -- unpaused game seconds
local radius = 1800 -- game units
local maxDamage = 4096
local fullRadius = 900
local alertRadius = 14000
mod.setting("wide_alert",true,{label="Explosion hearing covers full view distance"})
local fleeKeys={}
local function register(id,label)
    local key="flee_"..id
    fleeKeys[id]=key
    mod.setting(key,true,{label="Force flee - "..label})
end
register("allosaurus","Allosaurus")
register("amargasaurus","Amargasaurus")
register("ankylosaurus","Ankylosaurus")
register("brachiosaurus","Brachiosaurus")
register("carnotaurus","Carnotaurus")
register("ceratosaurus","Ceratosaurus")
register("chasmosaurus","Chasmosaurus")
register("coelophysis","Coelophysis")
register("dilophosaurus","Dilophosaurus")
register("dimetrodon","Dimetrodon")
register("dimorphodon","Dimorphodon")
register("gallimimus","Gallimimus")
register("gigantoraptor","Gigantoraptor")
register("iguanodon","Iguanodon")
register("moschops","Moschops")
register("oviraptor","Oviraptor")
register("pachycephalosaurus","Pachycephalosaurus")
register("parasaurolophus","Parasaurolophus")
register("pteranodon","Pteranodon")
register("spinosaurus","Spinosaurus")
register("stegosaurus","Stegosaurus")
register("troodon","Troodon")
register("trex","T-Rex")
register("utahraptor","Utahraptor")
register("velociraptor","Velociraptor")

local active = {}
local pending = {}
local function selected(n)
    if not n or n < 0 then return false end
    local s = player.slot(n)
    return s and s.id == "arc_grenade"
end

local tag = "arc_orb"
local fxTag = "arc_plume"
local lifetime = 1.5
-- Only the detonation frame can affect the hunter. Use the existing FX
-- handle because player.setHealth only accepts positive health.
local function checkHunter(p,c)
    if not player.exists() or not player.alive() or world.god() then return end
    local x,y,z=player.eye()
    local _,feet=player.pos()
    local height=math.max(feet,math.min(y,p.y))
    if (p.x-x)^2+(p.y-height)^2+(p.z-z)^2 > fullRadius^2 then return end
    c.tame=false
    c.canKillHunter=true
    c:attackHunter(true)
    if c.valid then
        c.canKillHunter=false
        c.tame=true
        c.ai=false
        c.anim=0
        c.animTime=0
    end
end
local function startFX(p)
    local c=world.spawn(fxTag,p.x,p.z,0)
    if not c then print("Arc: no free slot for plume"); return end
    p.body=c
    c.ai=false
    c.tame=true
    c.canKillHunter=false
    c.armor=0
    c.sight,c.smell,c.hearing=0,0,0
    c.scale=1
    c.x,c.y,c.z=p.x,p.y,p.z
    c.anim=0
    c.animTime=0
    checkHunter(p,c)
end
local function release(p)
    local c=p.body
    if c and c.valid then c:remove() end
    p.body=nil
end
local function reset()
    for _,p in ipairs(active) do release(p) end
    active={}
    pending={}
end
on("hunt_start", reset)
on("hunt_end", reset)
on("unload", reset)
local function sync(p)
    local c=p.body
    if c and c.valid then
        c.x,c.y,c.z=p.x,p.y,p.z
        c.animTime=((p.spin or 0)/(2*math.pi)%1)*c.animLength
    end
end
-- Noise events have no slot field. Check the equipped item at emission.
on("noise", function(e)
    if selected(player.weapon()) then e.cancelled = true end
end)
on("hit", function(e)
    if selected(e.weapon) then e.cancelled = true end
end)
on("shot", function(e)
    if selected(e.weapon) then
        sound.play("arcthrow.wav",0.9)
        pending[#pending+1]=22/30
    end
end)
local function throw()
    if not player.exists() or not player.alive() then return end
    local x,y,z = player.eye()
    local dx,dz = player.forward()
    local pitch = math.rad(player.pitch())
    local speed = 3600 * math.cos(pitch)
    local body=world.spawn(tag,x,z,0)
    if not body then
        print("Arc: creature spawn failed; throw skipped")
        return
    end
    body.ai=false
    body.tame=true
    body.canKillHunter=false
    body.armor=0
    body.sight,body.smell,body.hearing=0,0,0
    body.scale=1
    body.anim=0
    active[#active+1] = {body=body,x=x,y=y-18,z=z,vx=dx*speed,vy=420+1800*math.sin(pitch),
                         vz=dz*speed,t=delay}
    sync(active[#active])
end

local R = 10
local function submerged(x,y,z)
    local surface = world.water(x,z)
    return surface and y < surface or false
end

-- Sweep the centre and side edges. The tracer supplies a contact but no normal.
local function sweep(p,dx,dy,dz)
    local len = math.sqrt(dx*dx+dy*dy+dz*dz)
    if len < .001 then return end
    local horizontal = math.sqrt(dx*dx+dz*dz)
    local sx,sz = R,0
    if horizontal > .001 then sx,sz = -R*dz/horizontal,R*dx/horizontal end
    local k = 1+R/len
    local best,kind
    local function ray(a,b,c)
        local x,y,z = p.x+a,p.y+b,p.z+c
        local hit,u,v,w,other = world.trace(x,y,z,x+dx*k,y+dy*k,z+dz*k)
        if other and (other.species==tag or other.species==fxTag) then return end
        if hit=="object" or hit=="creature" then
            local dist = math.sqrt((u-x)^2+(v-y)^2+(w-z)^2)
            if not best or dist < best then best,kind = dist,hit end
        end
    end
    ray(0,0,0)
    ray(sx,0,sz)
    ray(-sx,0,-sz)
    ray(0,R*.8,0)
    if best then return kind,math.max(0,math.min(1,(best-R-.1)/len)) end
end

local function move(p,h)
    local wet = submerged(p.x,p.y,p.z)
    if wet then
        local drag = math.exp(-5*h)
        p.vx,p.vz = p.vx*drag,p.vz*drag
        p.vy = (p.vy+160)*drag-160
    else
        p.vy = p.vy-1550*h
    end
    local dx,dy,dz = p.vx*h,p.vy*h,p.vz*h
    local hit,f = sweep(p,dx,dy,dz)
    f = f or 1
    local x,z = p.x+dx*f,p.z+dz*f
    local floor = world.ground(x,z)+R
    if floor > p.y+R and floor > p.y+dy*f then
        x,z,hit = p.x,p.z,"object"
        floor = world.ground(x,z)+R
    end
    p.x,p.y,p.z = x,p.y+dy*f,z
    if hit then
        if math.abs(dy)>math.sqrt(dx*dx+dz*dz) then
            p.vy = -p.vy*.24
            p.vx,p.vz = p.vx*.48,p.vz*.48
        else
            p.vx,p.vz = -p.vx*.25,-p.vz*.25
            p.vy = p.vy*.55
        end
    end
    if p.y <= floor then
        p.y = floor
        if not p.landed then
            p.landed=true
            if not submerged(p.x,p.y,p.z) then
                sound.playAt("arcland.wav",p.x,p.y,p.z,0.82,11000)
            end
        end
        p.vy = not wet and p.vy < -90 and -p.vy*.36 or 0
        local k = p.vy > 0 and .53 or math.exp(-5*h)
        p.vx,p.vz = p.vx*k,p.vz*k
    end
    p.spin = (p.spin or 0)+h*math.min(12,math.sqrt(p.vx^2+p.vz^2)/R)
end

local function burst(p)
    local wide=mod.settings.wide_alert
    local reach=8000
    if wide then
        local x,y,z=player.eye()
        local offset=math.sqrt((x-p.x)^2+(y-p.y)^2+(z-p.z)^2)
        local view=world.weather and world.weather.viewDistance or 19456
        reach=math.max(alertRadius,view+offset)
    end
    sound.playAt("burst.wav",p.x,p.y,p.z,1,reach)
    for _,c in ipairs(world.creatures()) do
        if c.species~=tag and c.species~=fxTag then
            local x,y,z = c:pos()
            local d = math.sqrt((x-p.x)^2+(y-p.y)^2+(z-p.z)^2)
            if d < radius then
                local scale = math.min(1,(radius-d)/(radius-fullRadius))
                c:hurt(math.max(1,math.floor(maxDamage*scale)),{byHunter=true})
            end
            if c.valid and c.alive and (d<=reach or (wide and c.visible)) then
                local key=fleeKeys[c.species]
                if key and mod.settings[key] and c.ai and not c.tame and not c.possessed then
                    c.mood="flee"
                    c.afraid=math.max(c.afraid,20)
                    c:fleeFrom(p.x,p.z,4096)
                elseif d>=radius then
                    c:alert()
                end
            end
        end
    end
end

on("frame", function(e)
    if not game.inHunt() or game.paused() then return end
    for j=#pending,1,-1 do
        pending[j]=pending[j]-e.dt
        if pending[j]<=0 then
            local elapsed=-pending[j]
            table.remove(pending,j)
            local n=#active
            throw()
            if #active>n then active[#active].dt=elapsed end
        end
    end
    for i=#active,1,-1 do
        local p = active[i]
        local dt=p.dt or e.dt
        p.dt=nil
        local left = math.min(p.t,dt)
        while left > 0 do
            local h = math.min(left,1/90)
            move(p,h)
            left = left-h
        end
        local prev = p.t
        p.t = p.t-dt
        if prev > 0 and p.t <= 0 then
            release(p)
            burst(p)
            startFX(p)
        elseif p.t>0 then
            sync(p)
        end
        if p.t <= -lifetime then
            release(p)
            table.remove(active,i)
        elseif p.t<=0 and p.body and p.body.valid then
            p.body.animTime=math.min(-p.t,p.body.animLength*.999)
        end
    end
end)

on("draw",function(e)
    if not game.inHunt() or not player.exists() then return end
    if selected(player.weapon()) then
        draw.text(24,e.height-60,"ARC GRENADE   "..delay.." s","#ffcf76",18)
    end
end)
