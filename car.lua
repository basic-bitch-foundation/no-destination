local car = {
    img = love.graphics.newImage("car.png"),
    x = 400,
    y = 300,
    sx = 1.5,
    sy = 1.5,
    speed = 250


    
}


function car.load(world) 
    car.body = love.physics.newBody(world,car.x,car.y,"dynamic")
    car.shape = love.physics.newRectangleShape(car.img:getWidth()*car.sx,car.img:getHeight()*car.sy)
    love.physics.newFixture(car.body,car.shape)
end


function car.draw()
    love.graphics.draw(car.img,car.body:getX(),car.body:getY(),car.body:getAngle(),car.sx,car.sy,car.img:getWidth()/2, car.img:getHeight()/2)
end


function car.update(dt)
    local vx, vy = car.body:getLinearVelocity()
    
    if love.keyboard.isDown("d") then
        car.body:setLinearVelocity(car.speed,vy)
    elseif love.keyboard.isDown("a") then
        car.body:setLinearVelocity(- car.speed,vy)
    else
        car.body:setLinearVelocity(0,vy)
    end
    



end
function car.ground()
    for i, contact in ipairs(car.body:getContacts()) do
        if contact:isTouching() then
            return true
        end
    end
    return false

end














function car.keypressed(key)
    if key == "w"  and car.ground() then
        car.body:applyLinearImpulse(0,-100)
    end
end












return car


