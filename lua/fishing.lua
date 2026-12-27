local ADDR_STRINGVAR4 = 0x02021FC4
local KEY_A = 1
local cooldown = 0
local hold_frames = 0

callbacksadd(frame, function()
    if cooldown  0 then
        cooldown = cooldown - 1
    end

    if hold_frames  0 then
        hold_frames = hold_frames - 1
        emuaddKeys(KEY_A)
        if hold_frames == 0 then
            emuclearKeys(KEY_A)
        end
        return
    end

    if cooldown == 0 then
        local b1 = emuread8(ADDR_STRINGVAR4)
        local b2 = emuread8(ADDR_STRINGVAR4 + 1)
        local b3 = emuread8(ADDR_STRINGVAR4 + 2)

        if b1 == 0xC9 and b2 == 0xDC and b3 == 0xAB then
            hold_frames = 4
            cooldown = 40
            emuaddKeys(KEY_A)
        end
    end
end)