function _init()
    poke(0x5f2d, 1)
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
    disp = 50
    cords = {}
    vy = 3
    life = 2
    timer = 1
    shake = false
    death = false

    --x, y, sprite--
    arrows = {}
    arrow = false
    
    --finders--
    find(disp)
end

function _update()
    local dx, dy = 0, 0
    moving = false
    player()
    frame = animation()

    for d in all(cords) do
        dx = d.tx * 8
        dy = d.ty * 8
        if mx >= (dx - 8) and mx <= (dx + 8) then
            createarrow(dx, dy)
        end
    end

    for d in all(arrows) do
        if arrow then
            d.y -= vy
            
            if (mx >= (d.x - 8) and mx <= (d.x + 8)) and (my >= (d.y - 5) and my <= (d.y + 5))  then
                life -= 1
                arrow = false
                del(arrows, d)
                shake = true
                frame = 8
                if life <= 0 then
                    timer -= 1
                end
            end

            if solid(d.x, d.y) then
                arrow = false
                del(arrows, d)
            end
        end
    end

    if timer <= 0 then
        death = true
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

    spr(satoru[frame], mx, my, 1, 1, flipx, false)

    for d in all(cords) do
        print(d.tx..","..d.ty, d.tx*8, d.ty*8 - 6, 11)
    end

    --arrow--
    if arrow then
        spr(8, arrows[1].x, arrows[1].y)
    end

    --reset ui--
    camera()

    if life == 2 then
        spr(10, 1, 1)
        spr(10, 10, 1)
    elseif life == 1 then
        spr(10, 1, 1)
        spr(11, 10, 1)
    else
        spr(11, 1, 1)
        spr(11, 10, 1)
    end
end