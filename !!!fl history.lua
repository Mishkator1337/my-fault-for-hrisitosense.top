--#note : i just ported the chimera's (nl lua) fl history indicator for sk33to cheeto
--#region variables 
local choked_0 = 0
local choked_1 = 0
local choked_2 = 0
local choked_3 = 0
local choked_4 = 0
local choked_string = "0-0-0-0-0"

--#region events
client.set_event_callback("setup_command", function(cmd)
    if cmd.chokedcommands <= choked_0 then
        choked_4 = choked_3
        choked_3 = choked_2
        choked_2 = choked_1
        choked_1 = choked_0
        choked_string = string.format("%d-%d-%d-%d-%d", choked_0, choked_1, choked_2, choked_3, choked_4)
    end
    choked_0 = cmd.chokedcommands
end)

client.set_event_callback("paint", function()
    local lp = entity.get_local_player()
    if not lp or not entity.is_alive(lp) then return end
    
    renderer.indicator(255, 255, 255, 200, choked_string)
end)