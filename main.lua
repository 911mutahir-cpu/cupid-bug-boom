function love.load()
  home = {}
  wax = {}
  home.health = 10
  home.x = 400
  home.y = 560
  home.speed = 200
  enemy = {}
end

function love.update(dt)

  if love.keyboard.isDown('up') then
    home.y = home.y - home.speed*dt
  end
  if love.keyboard.isDown('down') then
    home.y = home.y + home.speed*dt
  end
  if love.keyboard.isDown('left') then
    home.x = home.x - home.speed*dt
  end
  if love.keyboard.isDown('right') then
    home.x = home.x + home.speed*dt
  end

  if home.x < 0 then
    home.x = 0
  end
  if home.x > 760 then
    home.x = 760
  end
  if home.y > 560 then
    home.y = 560
  end
  if home.y < 0 then
    home.y = 0
  end

  -- print(home.x,home.y)


end



function love.draw()

  if home.health > 0 then
    love.graphics.rectangle("fill",home.x,home.y,40 ,40);

  end
end
