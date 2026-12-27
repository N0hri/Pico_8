function _init()
    poke(0x5f2d, 1)
    
    --player--
    mx = 50
    my = 50
    satoru = {0, 1, 2, 3, 4, 5, 6, 16}
    f = 1
    q = 1
    r = 1
    frame = 0
    movingx = false
    anim_t = 0
    flipx = false
    life = 2
    timer = 1
    shake = false
    death = false
    shake_cd = 5

    --dispensator--
    disp = 50
    cords = {}
    find(disp)
    
    --arrows--
    vy = 4
    arrows = {}
    arrow = false
    arrowtime = 6
    
    --cookies--
    cookies = {}
    add(cookies, {cx = 23, cy = 44})
    add(cookies, {cx = 23*8, cy = 44*8})
    add(cookies, {cx = 48*8, cy = 09*8})
    add(cookies, {cx = 49*8, cy = 09*8})
    for x = 37, 47 do
        add(cookies, {cx = x*8, cy = 01*8})
        add(cookies, {cx = x*8, cy = 02*8})
    end

    --keys--
    numkeys = 0
    keys = {}
    add(keys, {kx = 38*8, ky = 11 * 8, used = false, picked = false})
    add(keys, {kx = 38*8, ky = 11 * 8, used = false, picked = false})
    
    --test--
    add(keys, {kx = 30, ky = 50, used = false, picked = false})
    add(keys, {kx = 30, ky = 50, used = false, picked = false})
    
    kx, ky = 0, 0

    --doors--
    doors = {} 
    add(doors, {sprite = 33, px = 24 * 8, py = 15 * 8, closed = true})
    add(doors, {sprite = 34, px = 25 * 8, py = 15 * 8, closed = true})
    open = false

end

function _update()
    local dx, dy = 0, 0
    moving = false
    player()
    frame = animation()
    

    --spawns arrows--
    for d in all(cords) do
        dx = d.tx * 8
        dy = d.ty * 8
        if mx >= (dx - 6) and mx <= (dx + 6) and arrowtime >= 3 then
            createarrow(dx, dy)
            arrowtime -= 1
        end
    end
    
    --checks each aorrow´s position and do things--
    for d in all(arrows) do
        if arrow then
            d.y -= vy
            
            if (mx >= (d.x - 6) and mx <= (d.x + 6)) and (my >= (d.y - 5) and my <= (d.y + 5))  then
                life -= 1
                arrow = false
                del(arrows, d)
                arrowtime -= 1/10
                shake = true
                frame = 8
                if life <= 0 then
                    timer -= 1
                end
            end
            
            if solid(d.x, d.y) then
                arrow = false
                del(arrows, d)
                arrowtime -= 1/10
            end 
        end
    end

    --arrow timer for shooting--
    arrowtime -= 1/10
    if arrowtime < 0 then 
        arrowtime = 6
    end

    --time to do things before death--
    if timer <= 0 then
        death = true
    end

    --interacts with cookies--
    for i in all(cookies) do
        if (mx >= (i.cx - 6) and mx <= (i.cx + 6)) and (my >= (i.cy - 5) and my <= (i.cy + 5)) then
            life += 1
        end
    end

    --Interacts with keys--
    for k in all(keys) do
        if (mx >= (k.kx - 6) and mx <= (k.kx + 6)) and (my >= (k.ky - 5) and my <= (k.ky + 5)) then
            if k.picked == false then 
                numkeys += 1
            end

            k.kx = kx + mx 
            k.ky = ky + my 
            k.picked = true
        end
        
    end

    --interacts with doors--
    for p in all(doors) do
        if (mx >= (p.px - 10) and mx <= (p.px + 10)) and (my >= (p.py - 10) and my <= (p.py + 10)) then
            shake_cd -= 1
            if numkeys > 0 then
                local used_key = nil
                
                for k in all(keys) do
                    if k.picked and not k.used then
                        used_key = k
                        break
                    end
                end

                if used_key != nil then
                    mset(flr(p.px / 8), flr(p.py / 8), p.sprite)
                    numkeys -= 1
                    used_key.used = true
                    del(keys, used_key)
                    p.closed = false
                end
            elseif shake_cd <= 0 then
                shake = true
                shake_cd = 60
            end
        end
    end
end

function createarrow(x, y)
    if not arrow then
        add(arrows, {x = x, y = y, 8})
    end
    arrow = true
end

function find(sprite)
    for ty = 0, 127 do
        for tx = 0, 127 do
            if mget(tx, ty) == sprite then
                add(cords, {tx = tx, ty = ty})
            end
        end
    end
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
end

function player()
    move()
    
    if death then
        stop()
    end
    if life > 2 then life = 2 end
end

function animation()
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
    if not shake then
        camera(cx, cy)
    else
        camera(cx + rnd(2) - 3, cy + rnd(2) - 3)
        shake = false
    end

    map(0, 0, 0, 0, 128, 128)

    --cookie--
    for c in all(cookies) do
        spr(26, c.cx, c.cy )
    end

    --doors--
    for p in all(doors) do
        if p.closed then
            spr(32  , p.px, p.py)
        end
    end


    --keys--
    for k in all(keys) do
        spr(27, k.kx, k.ky)
    end

    spr(satoru[frame], mx, my, 1, 1, flipx, false)

    --arrow--
    if arrow then
        spr(8, arrows[1].x, arrows[1].y)
    end

    --reset ui--
    camera()

    print((numkeys / 2), 10, 12)
    
    if life == 2 then
        spr(10, 1, 1)
        spr(10, 10, 1)
    elseif life == 1 then
        spr(10, 1, 1)
        spr(11, 10, 1)
    else
        spr(10, 1, 1)
        spr(10, 10, 1)
    end

    spr(42, 1, 10)
end