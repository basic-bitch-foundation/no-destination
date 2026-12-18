local car = {
    img = love.graphics.newImage("car.png"),
    x = 400,
    y = 300,
    sx = 1.5,
    sy = 1.5,
    speed = 250,
    wheel_toll = 5,
    rot = 1,
    toll_x = 0.5


    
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
    if not car.ground() then 
        if love.keyboard.isDown("d") then

            car.body:setAngularVelocity(car.rot)

        elseif love.keyboard.isDown("a") then
            car.body:setAngularVelocity(-car.rot)
        else
            car.body:setAngularVelocity(0)
        end
        

        
        return 
    end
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
    local bottom=car.img:getHeight()*car.sy/2
    local side= car.img:getWidth()*car.sx/2*car.toll_x

    for i, contact in ipairs(car.body:getContacts()) do
        if contact:isTouching() then
            
            
            
            
            
            
            
            
            local points = {contact:getPositions()}
            for j =1,  #points, 2 do 
                local x,y =    car.body:getLocalPoint(points[j], points[j+1] )



                if y >= bottom-car.wheel_toll and math.abs(x) <= side then
                    return true
                end

            end
        end
    end
    return false

end














function car.keypressed(key)
    if key == "w"  and car.ground() then
        car.body:applyLinearImpulse(0,-200)
    end
end












return car


