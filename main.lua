local ground = require("ground")
local world

local car  = require("car")
local camera = require("camera") 

local road = require("road")


function love.load()
    love.window.setMode(1280,720)
    love.physics.setMeter(64)
    world = love.physics.newWorld(0,9.81*love.physics.getMeter(), true)
    
    
    car.load(world)
    ground.load(world,car.body:getX())

end
function love.update(dt)

    car.update(dt)
    
    ground.load(world,car.body:getX())
    
    world:update(dt)
    camera.update(car.body:getX())
    road.update(world,camera.x)

end



function love.draw()
    camera.attach()
    ground.draw()
    car.draw()
    road.draw()
    camera.detach()
end













function love.keypressed(key)
    car.keypressed(key)




end


    