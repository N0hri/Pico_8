function _init()
	poke(0x5f2d, 1)
	mx = 50
	my = 50
	satoru = {0, 1, 2, 3, 4, 5, 6}
	f = 1
	q = 1
	r = 1
	frame = 0
	movingx = false
	anim_t = 0
	flipx = false
end

function _update()
	moving = false
	frame = move()
end

function solid(px, py)
	return fget(mget(flr(px/8), flr(py/8)), 0)
end

function walls()
	if btn(➡️) and (solid(mx + 8, my) or solid(mx + 8, my + 8)) then
		mx -= 1.2
	end
	if btn(⬅️) and (solid(mx, my) or solid(mx, my + 8)) then
		mx += 1.2
	end
	if btn(⬆️) and (solid(mx, my) or solid(mx + 8, my)) then
		my += 1.2
	end
	if btn(⬇️) and (solid(mx, my + 8) or solid(mx + 8, my + 8)) then
		my -= 1.2
	end
end

function move()
	if btn(⬆️) then
		my -= 1.2
		moving = true
	end
	if btn(⬇️) then
		my += 1.2
		moving = true
	end
	if btn(➡️) then
		mx += 1.2
		moving = true
		flipx = false
	end
	if btn(⬅️) then
		mx -= 1.2
		moving = true
		flipx = true
	end
	
	--look for walls--
	walls()
	
	--animations--
	if moving and (btn(⬅️) or btn(➡️)) then
		anim_t += 0.25
		f = (flr(anim_t) % 2) + 2
		return f
	elseif moving and btn(⬆️) then
		anim_t += 0.25
		q = (flr(anim_t) % 2) + 4
		return q
	elseif moving and btn(⬇️) then
		anim_t += 0.25
		r = (flr(anim_t) % 2) + 6
		return r
	else
		anim_t = 0
		f = 0
		return f
	end		
end

function _draw()
	--calculates camera position on player within map bounds--
	local cx = mid(0, mx - 64, 1024 - 128)
    local cy = mid(0, my - 64, 1024 - 128)
	cls()
	
	--camera--
	camera(cx, cy)       
	
	map(0, 0, 0, 0, 128, 128)
	
	spr(satoru[frame], mx, my, 1, 1, flipx, false)
	
	--reset ui--
	camera()
end