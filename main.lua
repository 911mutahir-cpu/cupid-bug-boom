function love.load()
  home = {}
  wax = {}
  home.health = 3
  home.x = 400
  home.y = 560
  home.speed = 200
  Mybulets = {}
  enemy = {}
  time = 0
  gent = 1
  Score = 0

end

function fire()
  Mybulets[#Mybulets +1] = {};
  Mybulets[#Mybulets].x = home.x+20;
  Mybulets[#Mybulets].y = home.y;
  Mybulets[#Mybulets].alive = 1
end
function gen()
  enemy[#enemy + 1] = {};
  enemy[#enemy].x = love.math.random(100,700);
  enemy[#enemy].y = -10;
  enemy[#enemy].alive = 1;
  -- print(gent)
end


function love.update(dt)
  time = time + dt
  for i = 1, #Mybulets do
    Mybulets[i].y = Mybulets[i].y-(500+(Score+1)/50)*dt
  end
  if gent == math.ceil(time) then
    gen()
    gent = gent+1
  end

  for i = 1, #enemy do
    for j = 1, #Mybulets do
      local dx = math.abs(Mybulets[j].x-enemy[i].x)
      local dy = math.abs(Mybulets[j].y-enemy[i].y)
      if enemy[i].alive == 1 and Mybulets[j].alive == 1 and  dx*dx+dy*dy < 22*22 then
        enemy[i].alive = 0
        Mybulets[j].alive = 0
        Score = Score + 1
        print("got1")
      end
      -- Mybulets[i].y = Mybulets[i].y-500*dt
    end
    enemy[i].y = enemy[i].y + (100+(Score+1)/10)*dt
  end
  -- if love.keyboard.isDown('up') then
  --   home.y = home.y - home.speed*dt
  -- end

  -- if love.keyboard.isDown('down') then
  --   home.y = home.y + home.speed*dt
  -- end
  if love.keyboard.isDown('left') then
    home.x = home.x - (home.speed+(Score+1)/10)*dt
  end
  if love.keyboard.isDown('right') then
    home.x = home.x + (home.speed+(Score+1)/10)*dt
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



end
function love.keypressed(key, scancode, isrepeat)
  if key == "space" then
    fire()
  end
end

function love.draw()
  for i = 1, #Mybulets do
    if Mybulets[i].alive == 1 then
      love.graphics.circle("fill",Mybulets[i].x,Mybulets[i].y,4)
    end
  end

  for i = 1, #enemy do
    if enemy[i].alive == 1 then
        love.graphics.circle("fill",enemy[i].x,enemy[i].y,20)
    end
  end
  if home.health > 0 then
    love.graphics.rectangle("fill",home.x,home.y,40 ,40);

  end
end
