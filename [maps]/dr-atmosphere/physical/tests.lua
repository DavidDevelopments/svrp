-- Standalone Lua tests. Not loaded by the resource manifest.
local E=LiftEngine
local passed=0
local function test(name,fn)
    fn()
    passed=passed+1
    print('PASS '..name)
end
local function eq(a,b) assert(a==b,tostring(a)..' ~= '..tostring(b)) end
local c={home=1,speed=2,doorMs=1800,dwellMs=5000,settleMs=600,minTravelMs=3000,
    floors={{position={x=0,y=0,z=0}},{position={x=0,y=0,z=10}},{position={x=0,y=0,z=20}}}}
test('FIFO and deduplication',function()
    local s=E.new(c,0)
    E.request(c,s,3,0); E.request(c,s,2,0); E.request(c,s,3,0)
    eq(#s.queue,2); eq(s.queue[1],3); eq(s.queue[2],2)
    assert(not E.request(c,s,10,0))
end)
test('call current floor opens without travel',function()
    local s=E.new(c,0)
    E.request(c,s,1,0); eq(s.phase,'opening')
    E.tick(c,s,1800,false); eq(s.phase,'open')
    E.tick(c,s,6799,false); eq(s.phase,'open')
    E.tick(c,s,6800,false); eq(s.phase,'closing')
    E.tick(c,s,8600,false); eq(s.phase,'closed')
    E.tick(c,s,9200,false); eq(s.phase,'idle')
end)
test('doors close and settle before movement',function()
    local s=E.new(c,0)
    E.request(c,s,1,0); E.request(c,s,2,0)
    E.tick(c,s,1800,false); E.tick(c,s,6800,false)
    E.tick(c,s,8599,false); eq(s.phase,'closing'); eq(E.position(c,s,8599).z,0)
    E.tick(c,s,8600,false); eq(E.door(s,8600),0)
    E.tick(c,s,9199,false); eq(s.phase,'closed')
    E.tick(c,s,9200,false); eq(s.phase,'moving'); eq(s.duration,7500)
end)
test('obstruction holds open and reverses smoothly',function()
    local s=E.new(c,0)
    E.request(c,s,1,0); E.tick(c,s,1800,false)
    E.tick(c,s,6800,true); eq(s.phase,'open')
    E.tick(c,s,7000,false); eq(s.phase,'closing')
    local before=E.door(s,7600)
    E.tick(c,s,7600,true); eq(s.phase,'opening')
    assert(math.abs(E.door(s,7600)-before)<0.000001)
end)
test('travel is continuous with bounded maximum speed and opens on arrival',function()
    local s=E.new(c,0)
    E.request(c,s,2,0); E.tick(c,s,0,false); E.tick(c,s,600,false)
    eq(s.phase,'moving'); eq(E.door(s,3000),0)
    local previous=E.position(c,s,600).z
    for t=610,8100,10 do
        local z=E.position(c,s,t).z
        assert(z>=previous and (z-previous)/0.01<=c.speed+0.001)
        previous=z
    end
    eq(E.position(c,s,4350).z,5)
    E.tick(c,s,8100,false); eq(s.phase,'opening'); eq(s.floor,2); eq(s.destination,nil)
end)
test('busy requests are served after full dwell and close',function()
    local s=E.new(c,0)
    E.request(c,s,3,0); E.tick(c,s,0,false); E.tick(c,s,600,false)
    E.request(c,s,2,700); E.request(c,s,1,700); E.request(c,s,3,700)
    eq(#s.queue,2)
    E.tick(c,s,15600,false); eq(s.floor,3)
    E.tick(c,s,17400,false); eq(s.phase,'open')
    E.tick(c,s,22400,false); E.tick(c,s,24200,false); E.tick(c,s,24800,false)
    eq(s.phase,'moving'); eq(s.destination,2); eq(s.queue[1],1)
end)
test('rotated cabin bounds exclude nearby hallway',function()
    local box={min={x=-1,y=-2,z=0},max={x=1,y=2,z=3}}
    local pos={x=10,y=10,z=20}
    assert(E.inside({x=11.5,y=10,z=21},pos,box,90))
    assert(not E.inside({x=10,y=11.5,z=21},pos,box,90))
    assert(not E.inside({x=10,y=10,z=24},pos,box,90))
end)
test('unverified geometry is rejected',function()
    local ok=pcall(E.validate,c)
    eq(ok,false)
end)
print(('Passed %d state-machine tests'):format(passed))
