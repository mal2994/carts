palt(0,false)
health = 100
function _draw()
	cls()
	-- background to play area
	fillp(64)
	rectfill(32,0,96,127,7*16)
	fillp()
--	rect(0,0,127,127,6) --outside
--	line(63,0,63,127,6) -- center
--	rect(0,0,8*3+3,127)
--	rect(0,127,128-8*3-5,0)
	map(0,0,8*3+4)
	fillp(…) -- ∧
	-- sides
	color(5)
	rectfill(0,0,8*3+3,127)
	rectfill(128,127,128-8*3-5,0)
	-- bottom clouds
--	rectfill(0,64,127,127)
--	print("♥ 100",0,1,5)
	fillp()
--	print("\#f♥ 100 ",0)
--	print("\#0◆ 100 ",7)
--	print("\#f✽ 100 ",0)
	print("\#f♥ "..health.." ",0,120*sin(t()/4),0)
	print("\#f♥ "..health.." ",100,128-127*sin(t()/4),0)
	-- todo spawn 1 more marquee on every damage
	-- every 10 seconds spawn ⧗010
	-- start of every level should be some symbol #
do return end
	-- dialog screen
	cls()
	fillp(t()%16) fillp(15)
	rectfill(0,0,127,127,1)
	print([[this is dialog
whats up
❎]],8,8,7)
	y=peek(0x5f27)
	fillp(웃) --∧●…
	rectfill(8,y+1,120,y+8)
end
