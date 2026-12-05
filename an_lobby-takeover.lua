A_LOBBY_TAKEOVER = register_amomaly("chat spam")
local timer = 0
local time_until_next_popup = 20*20

local function generate_fake_user()
    return generate_username_hex_code() .. generate_random_username(math.random(2, 4)*2) .. "\\#dcdcdc\\"
end

local character = {
    char = ""
}

local function generate_new_character()
    character.char = generate_fake_user()
end

-- list of messages that can be spammed, including pre-built ones for more silent lobbies. 
local message_list = {
    -- standard stuff a real player might say (specifically in this mod)
    "{char}: what is this mod?",
    "{char}: hello",
    "{char}: hola",
    "{char}: oh this is pretty cool",
    "{char}: WHAT IS THAT",
    "{char}: help",
    "{char}: i'm scared",
    "{char}: i'm stuck",
    "{char}: this is not ok",

    -- more random stuff
    "{char}: twitter stinks, i'm leaving", -- to quote Wario on Twitter (formerly known as Twitter). 
    "{char}: tf you mean I'm an anomaly?", -- hint hint
    "{char}: Susie Gaster Deltarune", -- deltarune shitpost
    "{char}: djui_chat_message_create", -- djui_chat_message_create
    "\\#f7df8f\\Flowery\\#dcdcdc\\: I'm cracking your dad", -- deltarune shitpost

    -- the rest of these are from an #out-of-context Discord channel, lol
    "{char}: little does she know that I'm an multi-dimensional being", -- quote from my brother
    "{char}: man I want to be a furry", -- quote from me (little known secret, I am a furry)
    "{char}: The Engineer is Engiqueer!", -- quote from me
    "{char}: i am the roblox roleplay griefer", -- quote from my brother
}

local function update()
    if(gMarioStates[0].area.localAreaTimer <= 1) then
        return
    end
    timer = timer + 1
    if(time_until_next_popup > 0) then
        time_until_next_popup = time_until_next_popup - 1
    end
    if(timer < 500) then
        if(time_until_next_popup <= 0) then
            djui_popup_create(generate_fake_user() .. " connected", 1)
            time_until_next_popup = math.random(-5, 10)
            if(time_until_next_popup <= 0) then
                djui_popup_create(generate_fake_user() .. " connected", 1)
                djui_popup_create(generate_fake_user() .. " connected", 1)
                djui_popup_create(generate_fake_user() .. " connected", 1)
            end
        end
    else
        if(time_until_next_popup <= 0) then
            generate_new_character()
            djui_chat_message_create((string.gsub(message_list[math.random(1, #message_list)], "{(.-)}", character)))
            play_sound(SOUND_MENU_MESSAGE_APPEAR, gGlobalSoundSource);
            time_until_next_popup = math.random(0, 10)
        end
    end
end

anomaly_hook_event(A_LOBBY_TAKEOVER, HOOK_UPDATE, update)

hook_event(HOOK_ON_CHAT_MESSAGE, function (m, message)
    table.insert(message_list, "{char}: ".. message)
end)

anomaly_hook_event(A_LOBBY_TAKEOVER, HOOK_ON_WARP, function ()
    timer = 0
    time_until_next_popup = 20*20
end)