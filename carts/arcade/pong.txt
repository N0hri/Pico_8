function _init()
	positiony = 50
	position_ballx = 50
	position_bally = 50
	velocity = 0.5
	velocity2 = -0.5
	position2y = 50
	tick = 0
	puntos = {[0] = 16, [1] = 17, [2] = 18, [3] = 19, [4] = 20, [5] = 21, [6] = 22, [7] = 23, [8] = 24, [9] = 25}
	i = 0
	ip = 0
	j = 0
	jp = 0
	boost = 0
	cond = false
	fin_timer = 0
	
	test = ""
end

function _update()
	--detener el juego--
	if cond then
		fin_timer += 1
		if fin_timer >= 150 then
			stopper()
		end
		return
	end
	
	tick += 0.01
	boost = tick / 10
	local vx = velocity2

-- llama funciion movement -- 
	movement()

	
	--bordes del mapa--
	positiony = borders(positiony)
	position2y = borders(position2y)
	
	--movimiento de la bola--
	if vx > 0 then
		vx += boost
	elseif vx < 0 then
		vx -= boost
	end
	position_ballx += vx
	position_bally += velocity

	
	
	--borde piso--
	if position_bally >= 80 then
		position_bally = 80
		velocity = -abs(velocity)
		sfx(1)
	end
	
	--borde techo--
	if position_bally <= 0 then
		position_bally = 0
		velocity = abs(velocity)
		sfx(1)
	end
	
	--llama a la funcion choque--
	velocity2 = choque(positiony, position_bally, position_ballx, velocity2)

	--choque con player 2--
	if (position_ballx + 8) >= 128 and position_ballx <= 128 and (position_bally + 8) >= position2y and position_bally <= (position2y + 8) and velocity2 > 0 then
		velocity2 = -abs(velocity2)
		sfx(0)
	end

	--puntos--
	if position_ballx < -8 then
		j += 1
		position_ballx = 50
		sfx(2)
	end
	if position_ballx > 128 then
		i += 1
		position_ballx = 50
		velocity2 = abs(velocity2)
		sfx(2)
	end
	
	--llegar a decenas--
	if i > 9 then
		i = 0
		ip += 1
	end
	if j > 9 then
		j = 0
		jp += 1
	end
	
	if (ip > 9 or jp > 9) and not cond then
		sfx(3, 0)
		cond = true
	end
end

--choque con el player--
function choque(y, yb, xb, v)
	if (xb <= 0 and (xb + 8) >= 0) and ((yb +8) >= y and yb <= (y + 8)) then
		v = abs(v)
		sfx(0)
	end

	return v
end

--bordes--
function borders(y)
	if y <= 0 then
		y += 2
	end 
	if y >= 80 then
		y -= 2
	end
	
	return y
end

-- movimiento del sprite --
function movement()
	--player 1--
	if	btn(2, 0) then
		positiony -= 2
	end
	if	btn(3, 0) then
		positiony += 2
	end

	--player 2--
	if	btn(2, 1) then
		position2y -= 2
	end
	if	btn(3, 1) then
		position2y += 2
	end
end

--detener juego--
function stopper()
	return stop()
end

--dibuja en pantalla--
function _draw()
	cls()
	map(0, 0, 0, 0, 128, 32)
	-- #sprite, x, y --
	
	--player--
	spr(0,0,positiony)
	
	--player 2--
	spr(2, 120, position2y)
	
	--ball--
	spr(1, position_ballx, position_bally)
		
	print("time:"..tick)
	
	--puntaje player 1--
	spr(puntos[ip],0, 100)
	spr(puntos[i],9, 100)

	--puntaje player 2--
	spr(puntos[jp],111, 100)
	spr(puntos[j],120, 100)

	--win--
	if ip > 9 then
		spr(32, 40, 30)
		spr(33, 48, 30)
		spr(34, 56, 30)
		spr(35, 65, 30)
		spr(36, 73, 30)
	end
	
	if jp > 9 then
		spr(48, 40, 30)
		spr(49, 48, 30)
		spr(50, 56, 30)
		spr(51, 65, 30)
		spr(52, 74, 30)
	end

	--controles player 1--
	spr(10, 0, 110)	
	spr(17, 8, 110)
	spr(11, 17, 110)
	spr(12, 24, 110)

	--controles player 2--
	spr(10, 93, 110)
	spr(18, 102, 110)
	spr(27, 111, 110)
	spr(28, 120,110)
end