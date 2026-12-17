local camera ={ x = 0}



function camera.update(x) 
    camera.x = x - love.graphics.getWidth()/2
end



function camera.attach()
    love.graphics.push()
    love.graphics.translate(-camera.x,0)
end


function camera.detach()
    love.graphics.pop()
end


return camera

    

