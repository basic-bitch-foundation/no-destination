local seed = 2404
local frq = 0.004
local apm = 40
local step = 16
local height = 0.8

local sky_col = {226/255,134/255,183,255}
local ground_col = {88/255,122/255,24/255}

local mesh
local ground = {}

function ground.load(world)
    local w, h = love.graphics.getDimensions()
    local points = {}
    local vertices = {}
    love.graphics.setBackgroundColor(sky_col)
    



    for x =0 , math.ceil(w/step)* step, step  do 
        local y = h* height +  (love.math.noise(x*frq,seed) - 0.5)* apm
        table.insert(points,x)
        table.insert(points,y)

        table.insert(vertices, {x,y})
        table.insert(vertices,{x, h})
    end

    mesh = love.graphics.newMesh(vertices,"strip", "static")
    local body = love.physics.newBody(world,0,0,"static")

    local shape = love.physics.newChainShape(false,points)
    

    love.physics.newFixture(body,shape)
end








function ground.draw()
    love.graphics.setColor(ground_col)
    love.graphics.draw(mesh)


    love.graphics.setColor(1,1,1)
end
return ground





