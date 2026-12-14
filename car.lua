local car = {
    img = love.graphics.newImage("car.png"),
    x = 400,
    y = 300,
    sx = 1.5,
    sy = 1.5


    
}


function car.load(world) 
    car.body = love.physics.newBody(world,car.x,car.y,"dynamic")
    car.shape = love.physics.newRectangleShape(car.img:getWidth()*car.sx,car.img:getHeight()*car.sy)
    love.physics.newFixture(car.body,car.shape)
end


function car.draw()
    love.graphics.draw(car.img,car.body:getX(),car.body:getY(),0,car.sx,car.sy,car.img:getWidth()/2, car.img:getHeight()/2)
end


function car.update(dt)
    
    if love.keyboard.isDown("d") then
        car.body:applyForce(400,0)
    elseif love.keyboard.isDown("a") then
        car.body:applyForce(-400,0)
    end



end




return car



