local seed = 2404
local frq = 0.004
local apm = 40
local step = 16
local height = 0.8

local sky_col = {226/255,134/255,183/255}
local ground_col = {88/255,122/255,24/255}

local meshes = {}
local ground = {}


local body
local world
local last
local gap =320


local gap_frq = 1600


function ground.load(world,pos)
    local w, h = love.graphics.getDimensions()
    
    love.graphics.setBackgroundColor(sky_col)

    pos = math.floor(pos/step)*step
    if pos == last then 
        return 
    end
    last  = pos
    



    meshes = {}
    


    if body then 
        body:destroy()
    end



    body = love.physics.newBody(world,  0,0,"static")


   



    


    



    local start= math.floor((pos-w)/gap_frq)* gap_frq

    for i = start,pos+w, gap_frq do 
        local points = {}
        local vertices = {}

        for x =i, i+gap_frq-gap,step do
            

            local y = h * height + (love.math.noise(x*frq,seed)- 0.5)* apm
            

            table.insert(points,x)
            table.insert(points,y)
            table.insert(vertices,{x,y})
            table.insert(vertices,{x,h})

        end


    table.insert(meshes,love.graphics.newMesh(vertices,"strip","static"))
    local shape = love.physics.newChainShape(false,points)


    
    

    love.physics.newFixture(body,shape)
    end
end








function ground.draw()
    love.graphics.setColor(ground_col)
    for i, mesh in ipairs(meshes) do
        love.graphics.draw(mesh)
    end


    love.graphics.setColor(1,1,1)
end
return ground 





