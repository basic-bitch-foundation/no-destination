local ground = require("ground")
local world

local car  = require("car")
local camera = require("camera") 

local road = require("road")



local menu = require("menu")


function love.load()
    love.window.setMode(1280,720)
    love.physics.setMeter(64)
    world = love.physics.newWorld(0,9.81*love.physics.getMeter(), true)
    
    
    car.load(world)
    ground.load(world,car.body:getX())

end
function love.update(dt)
    if love.keyboard.isDown("w") and love.keyboard.isDown("a") and love.keyboard.isDown("d") then 
        love.event.quit("restart")
    end
    menu.update(dt)
    if menu.open then
        return 
    end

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
    menu.draw()
end













function love.keypressed(key)
    menu.keypressed(key)
    if not menu.open then 
        car.keypressed(key)
    end
end







    