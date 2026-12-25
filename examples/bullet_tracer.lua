local tracer = ui.new_checkbox("VISUALS", "Effects", "Bullet tracers redux")
local color = ui.new_color_picker("VISUALS", "Effects", "Color", 255, 255, 255, 255)

local tracers = {}

client.set_event_callback("bullet_impact", function(e)
    if not ui.get(tracer) then
        return
    end
    if client.userid_to_entindex(e.userid) ~= entity.get_local_player() then
        return
    end

    local lx, ly, lz = client.eye_position()
    tracers[#tracers + 1] = {lx, ly, lz, e.x, e.y, e.z, globals.curtime() + 2}
end)

client.set_event_callback("paint", function()
    if not ui.get(tracer) or #tracers == 0 then
        return
    end

    local now = globals.curtime()
    local r, g, b, a = ui.get(color)

    for i = #tracers, 1, -1 do
        local t = tracers[i]
        if now > t[7] then
            tracers[i] = tracers[#tracers]
            tracers[#tracers] = nil
        else
            local x1, y1 = renderer.world_to_screen(t[1], t[2], t[3])
            local x2, y2 = renderer.world_to_screen(t[4], t[5], t[6])
            if x1 and y1 and x2 and y2 then
                renderer.line(x1, y1, x2, y2, r, g, b, a)
            end
        end
    end
end)

client.set_event_callback("round_prestart", function()
    tracers = {}
end)