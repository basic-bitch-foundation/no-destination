local road = {}
local points = {}




function road.update()
    if love.mouse.isDown(1) then 
        local x,y = love.mouse.getPosition()
        table.insert(points, x)
        table.insert(  points, y)
    end 

end


function road.draw()
    if #points >=4 then 
        love.graphics.setColor(88/255,122/255,24/255)
        love.graphics.setLineWidth(7)



        love.graphics.line(points)
        love.graphics.setColor(1,1,1)


        love.graphics.setLineWidth(1)

    
    
    end




end









return road


        