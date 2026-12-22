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

	test = false
end

function _update()
	inicio_x = 0
	fin_x = 35
	incio_y = 0
	fin_y = 35

	--click ? 1 : 0 --
	local b = stat(34)
	
	--localiza mouse--
	if b > 0 then 
		--print("click en ".. stat(32)..", "..stat(33))
		
		--cuadrante 1, 4, 7--
		local cx, cy = fila1()
		--cuadrantes 2, 5, 8--
		if not cx then 
			cx, cy = fila2() 
		end
		--cuadrantes 3, 6, 9
		if not cx then 
			cx, cy = fila3()
			cx += 2*space
		end

		--pasa la var local a global
		if cx then
			x, y = cx, cy
		end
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

function _draw()
	cls()
	
	--mapa--
	map()
	
	if test then
		print("cuadrante: ".. cuadrante[q], 50, 50, 7)
	end

	--circulo--
	if x and y then
		circle(x, y+1)
	end
	
		--dibuja mouse--
	spr(0, stat(32), stat(33))
end