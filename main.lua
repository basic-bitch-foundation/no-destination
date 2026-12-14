local ground = require("ground")
local world

 local car  = require("car")


function love.load()
     love.window.setMode(1280,720)
    love.physics.setMeter(64)
    world = love.physics.newWorld(0,9.81*love.physics.getMeter(), true)
    ground.load(world)
    car.load(world)

end
function love.update(dt)
    car.update(dt)
    world:update(dt)

end



function love.draw()
    ground.draw()
    car.draw()
end














function love.keypressed(key)
    car.keypressed(key)




end


    