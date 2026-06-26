-- ## Research Zone: showTypingStatus ##
-- --------------------------------------------

require("data")
local cooldown = 0
local MAX_COOLDOWN = 200
local NAMEPLATE = { bold = true, text = 'Nameplate Initializing...', color = '#ffcc00ff'}

-- Initialize content
--nameplate.ALL:setText(toJson(NAMEPLATE))
nameplate.CHAT:setText(toJson(data.NAMEPLATE_Main))

-- Deepseek Generated
-- #################################################
local listText = {}
for _, v in ipairs(data.NAMEPLATE_Prefix) do table.insert(listText, v) end
for _, v in ipairs(data.NAMEPLATE_Main) do table.insert(listText, v) end
--log("ListText:",toJson(listText))                                                -- Debug
nameplate.LIST:setText(toJson(listText))
-- #################################################
--nameplate.LIST:setText(toJson(data.NAMEPLATE_Prefix,data.NAMEPLATE_Main))

nameplate.ENTITY:setText(toJson(data.NAMEPLATE))

-- Simple content defination
function pings.IsTyping()
-- ##################################################
    local typing = {}
    for _, v in ipairs(data.NAMEPLATE_Typing) do table.insert(typing, v) end
    for _, v in ipairs(data.NAMEPLATE_Main) do table.insert(typing, v) end
    nameplate.LIST:setText(toJson(typing))
-- #################################################
    -- NAMEPLATE = {data.NAMEPLATE_Typing,data.NAMEPLATE_Main}
    --log("IsTyping",toJson(NAMEPLATE))                                          -- Debug
    --nameplate.LIST:setText(toJson(NAMEPLATE))
end

function pings.EndsTyping()
-- ##################################################
    local normal = {}
    for _, v in ipairs(data.NAMEPLATE_Prefix) do table.insert(normal, v) end
    for _, v in ipairs(data.NAMEPLATE_Main) do table.insert(normal, v) end
    nameplate.LIST:setText(toJson(normal))
-- ##################################################
    --NAMEPLATE = {data.NAMEPLATE_Prefix,data.NAMEPLATE_Main}
    --log("EndsTyping",toJson(NAMEPLATE))                                         -- Debug
    --nameplate.LIST:setText(toJson(NAMEPLATE))
end

-- Main function
function events.CHAR_TYPED()
    if (not host:isChatOpen()) then return end

    if (cooldown < MAX_COOLDOWN / 4) then
        pings.IsTyping()
        cooldown = MAX_COOLDOWN
    end
end

function events.TICK()
    if (cooldown == 0) then return end

    cooldown = cooldown - 1

    if (cooldown == 1) then
        pings.EndsTyping()
    end

    if (not host:isChatOpen()) then
        pings.EndsTyping()
        cooldown = 0
    end
end
