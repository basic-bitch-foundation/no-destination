local menu = {
    img = love.graphics.newImage("menu.png"),
    open = true,
    y = 0,
    speed = 1800


}





function menu.update(dt)
    local h  = love.graphics.getHeight()
     
    if menu.open   then
        
        
        menu.y = math.min(0, menu.y+menu.speed*dt)

    else

        menu.y = math.max(-h,menu.y - menu.speed*dt)
    end
    

end








function menu.draw()
    local w,h = love.graphics.getDimensions()

    
    love.graphics.draw(menu.img,0,menu.y,0, w/menu.img:getWidth(), h/menu.img:getHeight())


end


function menu.keypressed(key)
    if key == "escape" then

        menu.open = true 
    elseif key == "a" or key == "d" or  key == "w"  then
        menu.open= false
    end

end


return menu

