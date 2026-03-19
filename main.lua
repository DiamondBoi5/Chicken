--game where animals fall from top player clicks
--before hit the bottom
--game ends when animal hits bottom
function love.load()
chickenFace = love.graphics.newImage("chicken.png")
backgroundImage = love.graphics.newImage("bg.png")
PowerUp = love.graphics.newImage("idk1.png")
--scale the images
chickenScale = 0.25
chickenW = chickenFace:getWidth() * chickenScale
chickenH = chickenFace:getHeight() * chickenScale
PowerScale = 0.75
PowerUpW = PowerUp:getWidth() * PowerScale
PowerUpH = PowerUp:getHeight() * PowerScale
-------------------------------------------------

math.randomseed(os.time())
math.random(); math.random(); math.random()

Xmax = math.max(love.graphics.getWidth() - chickenW, 0)
startx = {}
starty = {}

for i = 1, 10 do
	tries = 0
	repeat
	x = math.random(0, Xmax)
	tries = tries + 1
	ok = true
	for j = 1, i - 1 do
		if math.abs(x - startx[j]) < chickenW then
			ok = false
			break
		end
	end
until ok or tries > 100
startx[i] = x
	starty[i] = -math.random(math.floor(chickenH * 2), math.floor(chickenH * 12))

end

end
-------------------------------------------------
--MOUSE PRESS
--1 = left, 2 = right, 3 = middle wheel
-------------------------------------------------
function love.mousepressed(x, y, button, istouch)
if button == 1 then
--print("left mouse clicked")
for i, v in ipairs(startx) do
--if the mouse x and y is within the boundary of a chicken picture
if x >= startx[i] and x <= startx[i] + chickenW and y >= starty[i] and y <= starty[i] + chickenH then
--print("in bounds")
math.randomseed(os.time())
math.random(); math.random(); math.random()
--reset its y value (go back to the top)
starty[i] = -math.random(math.floor(chickenH * 2), math.floor(chickenH * 10))
break

end
end
end
end

-------------------------------------------------
--UPDATE
-------------------------------------------------
function love.update(dt)
for i, v in ipairs(starty) do
--if chicken hits the bottom of the screen, lua quits (we lose)
if starty[i] + chickenH >= love.graphics.getHeight() then
--print("over the edge")
love.event.quit()
end
--chickens move down
starty[i] = starty[i] + 120 * dt
end
end
-------------------------------------------------
--DRAW
-------------------------------------------------
function love.draw()
love.graphics.draw(backgroundImage, 0, 0)
--draw each chicken at their respective x and y
for i, v in ipairs(startx) do
love.graphics.draw(chickenFace, startx[i], starty[i], 0, chickenScale, chickenScale)
end

end


-------------------------------------------------
---POWERUP
--------------------------------------------------
-- need to spawn powerup at random x and y
-- if player clicks on powerup, it gives them a slower chickens for 5 seconds
-- after 5 seconds, chickens go back to normal speeds
--powerup spawns after 20 chickens have been clicked
--powerup spawns every 20 chickens after that

-- idk how :(
