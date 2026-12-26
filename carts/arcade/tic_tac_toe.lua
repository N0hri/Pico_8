function _init()
	--actica el seguimiento del mouse--
	poke(0x5f2d, 1)

	--espacio es de 3 entre cuadrantes-- 
	space = 3
	
	cuadrante = {1, 2, 3, 4, 5, 6, 7, 8, 9}
	q = 1
	inicio_x = 0
	fin_x = 35
	incio_y = 0
	fin_y = 35
	x, y = nil
	start = false
	isx = false
	game = {-1, -1, -1, -1, -1, -1, -1, -1, -1}
	yei = false
	cond = false
	wins = {{1,2,3}, {4,5,6}, {7,8,9}, 
			{1,4,7}, {2,5,8}, {3,6,9}, 
			{7,5,3}, {1,5,9}
		}
	timer = 0
	g = nil

	test = false
end

function _update()
	if not cond and not yei then
		local lg = win()
		g = lg
	end

	inicio_x = 0
	fin_x = 35
	incio_y = 0
	fin_y = 35

	if	btn(2, 0) then
		start = true
	end

	--click ? 1 : 0 --
	local b = stat(34)
	
	--localiza mouse--
	if b > 0 and (stat(33) > 0 or stat(33) <= 113)  then 		
		--print("click en ".. stat(32)..", "..stat(33))
		
		getlocation()
		if game[q] == -1 then 
			isx = not isx
			--0 para o--
			if not isx then 
				game[q] = 0 
				sfx(0)
			end
			--1 para x--
			if isx then 
				game[q] = 1 
				sfx(1)
			end
		end
	end

	if  yei  and  cond then
		--yei, cond = false
		timer += 1
		if timer >= 133 then
			stopper()
		end
		return
	end
end

function win()
	--recorremos la lista desde el primer al ultimo elemento--
	-- i regresa elementos--
	for i in all(wins) do 
		--a tiene el primer elemento. b el segundo. c el tercero--
		local a, b, c = i[1], i[2], i[3] 

		--revisa si el tablero no esta vacio. revisa que el primer elemento sea igual al segundo igual al tercero (ooo/xxx)--
		if game[a] != -1 and game[a] == game[b] and game[b] == game[c] then
			yei = true
			if game[a] == 1 then
				sfx(3)
			elseif game[a] == 0 then
				sfx(2)
			end

			cond = true

			return game[a]
		end
	end

	return nil
end

function getlocation()
--cuadrante 1, 4, 7--
		local cx, cy = fila1()

		--cuadrantes 2, 5, 8--
		if not cx then 
			cx, cy = fila2() 
			if cx then 
				cx += 1
			end
		end

		--cuadrantes 3, 6, 9--
		if not cx then 
			cx, cy = fila3()
			if cx then 
				cx += 2*space
			end
		end

		--pasa la var local a global--
		if cx then
			x, y = cx, cy
		end
end

function fila1()
	if (stat(32) > inicio_x and stat(32) < fin_x) then
		if (stat(33) > incio_y and stat(33) < fin_y) then
			q = 1
			test = true
			return inicio_x, incio_y
		end

		if (stat(33) > (incio_y + 33 + space) and stat(33) < (2*fin_y + space + 2)) then 
			q = 4
			test = true
			return inicio_x, incio_y + 33 + space
		end

		if(stat(33) > (incio_y + 70 + 2*space) and stat(33) < (3*fin_y + 2*space)) then
			q = 7
			test = true
			return inicio_x, incio_y + 70 + 2*space
		end
	end
end

function fila2()
	if (stat(32) > (inicio_x + space + 33) and stat(32) < (fin_x + 37 + space)) then
		if (stat(33) > incio_y and stat(33) < fin_y) then
			q = 2
			test = true
			return inicio_x + space + 33, incio_y
		end

		if (stat(33) > (incio_y + 33 + space) and stat(33) < (2*fin_y + space + 2)) then
			q = 5
			test = true
			return inicio_x + space + 33, incio_y + 33 + space
		end

		if(stat(33) > (incio_y + 70 + 2*space) and stat(33) < (3*fin_y + 2*space)) then
			q = 8
			test = true
			return inicio_x + space + 33, incio_y + 70 + 2*space
		end
	end
end

function fila3()
	if (stat(32) > (inicio_x + 2*space + 66) and stat(32) < (fin_x + 74 + 2*space)) then
		if (stat(33) > incio_y and stat(33) < fin_y) then
			q = 3
			test = true
			return inicio_x + 2*space + 66, incio_y 
		end

		if (stat(33) > (incio_y + 33 + space) and stat(33) < (2*fin_y + space + 2)) then
			q = 6
			test = true
			return inicio_x + 2*space + 66, incio_y + 33 + space
		end

		if(stat(33) > (incio_y + 70 + 2*space) and stat(33) < (3*fin_y + 2*space)) then
			q = 9
			test = true
			return inicio_x + 2*space + 66, incio_y + 70 + 2*space
		end
	end
end

function circle(x, y)
	spr(8, x, y)
	spr(9, x+8, y)
	spr(10, x+16, y)
	spr(11, x+24, y)

	spr(24, x, y+8)
	spr(25, x+8, y+8)
	spr(26, x+16, y+8)
	spr(27, x+24, y+8)

	spr(40, x, y+16)
	spr(41, x+8, y+16)
	spr(42, x+16, y+16)
	spr(43, x+24, y+16)

	spr(56, x, y+24)
	spr(57, x+8, y+24)
	spr(58, x+16, y+24)
	spr(59, x+24, y+24)
end

function cruz(x, y)
	spr(4, x, y)
	spr(5, x+8, y)
	spr(6, x+16, y)
	spr(7, x+24, y)

	spr(20, x, y+8)
	spr(21, x+8, y+8)
	spr(22, x+16, y+8)
	spr(23, x+24, y+8)

	spr(36, x, y+16)
	spr(37, x+8, y+16)
	spr(38, x+16, y+16)
	spr(39, x+24, y+16)

	spr(52, x, y+24)
	spr(53, x+8, y+24)
	spr(54, x+16, y+24)
	spr(55, x+24, y+24)
end

function mapeo(i)
	local mx, my
	if i == 1 or i == 4 or i == 7 then
		mx = 1
	end

	if i == 2 or i == 5 or i == 8 then
		mx = space + 35
	end

	if i == 3 or i == 6 or i == 9 then
		mx = 2*space + 66 + 6
	end

	if i == 1 or i == 2 or i == 3 then
		my = 1
	end

	if i == 4 or i == 5 or i == 6 then
		my =  34 + space
	end

	if i == 7 or i == 8 or i == 9 then
		my = 71 + 2*space
	end

	return mx, my
end

function stopper()
	stop()
end

function _draw()
	if not start then
		cls()
		print("presiona ⬆️ para empzar (o)")
	end
	
	if start then
		cls()
		
		--mapa--
		map()
		
		if test then
			--print("numero: ".. game[q], 50, 50, 7)
		end

		for i = 1, 9 do
			--print(game[i], 2 + (i-1)*10, 120, 7)
			local mx, my = mapeo(i)
			
			if mx then
				if game[i] == 0 then 
					circle(mx, my + 1)
				elseif game[i] == 1 then
					cruz(mx, my + 1)
				end
			end
		end		
		
		--dibuja mouse--
		spr(0, stat(32), stat(33))

		if cond then
			cls()
			if g == 1 then
				print("gano x", 8)
			elseif g == 0 then
				print("gano o", 12)
			end
		end
	end
end