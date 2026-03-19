--game where animals fall from top player clicks
--before hit the bottom
--game ends when animal hits bottom

function love.load()
chickenFace = love.graphics.newImage("chicken.png")
 backgroundImage = love.graphics.newImage("bg.png")
 PowerUp = love.graphics.newImage("idk1.png")

-- scale chicken to a quarter of its original size
chickenScale = 0.25
chickenW = chickenFace:getWidth() * chickenScale
chickenH = chickenFace:getHeight() * chickenScale
-- same for power up
PowerUpW = PowerUp:getWidth() * chickenScale
PowerUpH = PowerUp:getHeight() * chickenScale
----------------------------------------------------

--math.randomseed(os.time())
--math.random(); math.random(); math.random()
maxX = math.max(0, math.floor(love.graphics.getWidth() - chickenW))
startx = {}
starty = {}

-- trying to make sure chickens don't spawn too close to each other. seems works at spawn but not respawn...
 minSpacing = math.floor(chickenW + 80) 
for i = 1, 10 do
	local tries = 0
	local x
	repeat
		x = math.random(0, maxX)
		tries = tries + 1
		local ok = true
		for j = 1, i - 1 do
			if math.abs(x - startx[j]) < minSpacing then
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
-- if the mouse x and y is within the boundary of a chicken picture (scaled)
if x >= startx[i] and x <= startx[i] + chickenW and y >= starty[i] and y <= starty[i] + chickenH then
--print("in bounds")
math.randomseed(os.time())
math.random(); math.random(); math.random()
--reset its y value (go back to the top)
			starty[i] = -math.random(math.floor(chickenH), math.floor(chickenH * 7))
			startx[i] = math.random(1, maxX) -- also randomize its x value when it respawns
			-- only remove one chicken per click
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
starty[i] = starty[i] + 80 * dt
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

