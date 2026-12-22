function _init()
	--actica el seguimiento del mouse--
	poke(0x5f2d, 1)
	
	cuadrante = {1, 2, 3, 4, 5, 6, 7, 8, 9}

	test = false
	q = 1
	inicio_x = 0
	fin_x = 35
	incio_y = 0
	fin_y = 35
end

function _update()
	--click ? 1 : 0 --
	local b = stat(34)
	
	--localiza mouse--
	if b > 0 then 
		--print("click en ".. stat(32)..", "..stat(33))
		
		--cuadrante 1, 4, 7--
		fila1()
	end
end

function fila1()
	--espacio es de 3 entre cuadrantes-- 
	local space = 3
	if (stat(32) > inicio_x and stat(32) < fin_x) then
		if (stat(33) > incio_y and stat(33) < fin_y) then
			q = 1
			test = true
			return test
		end
		if (stat(33) > (incio_y + 35 + space) and stat(33) < (2*fin_y + space)) then 
			q = 4
			test = true
			return test
		end
		if(stat(33) > (incio_y + 70 + 2*space) and stat(33) < (3*fin_y + 2*space)) then
			q = 7
			test = true
			return test
		end
	end
end

fila 2()
	
end
--
--function circle()
--    spr(8, )
--	spr(9)
--	spr(10)
--	spr(11)
--	spr(24)
--	spr(25)
--	spr(26)
--	spr(27)
--	spr(40)
--	spr(41)
--	spr(42)
--	spr(43)
--	spr(56)
--	spr(57)
--	spr(58)
--	spr(59)
--end
--
function _draw()
	cls()
		
	--dibuja mouse--
	spr(0, stat(32), stat(33))
	
	if test then
		print("cuadrante: ".. cuadrante[q], 50, 50, 7)
	end

	--mapa--
	map()
end