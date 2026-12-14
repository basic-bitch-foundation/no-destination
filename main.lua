local ground = require("ground")
local world


function love.load()
     love.window.setMode(1280,720)
    love.physics.setMeter(64)
    world = love.physics.newWorld(0,9.81*love.physics.getMeter(), true)
    ground.load(world)

end
function love.update(dt)
    world:update(dt)
end



function love.draw()
    ground.draw()
end


    