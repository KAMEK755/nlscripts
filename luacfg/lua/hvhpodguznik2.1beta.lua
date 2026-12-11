local l_ffi_0 = require("ffi");
local l_pui_0 = require("neverlose/pui");
local l_clipboard_0 = require("neverlose/clipboard");
local l_base64_0 = require("neverlose/base64");
local l_smoothy_0 = require("neverlose/smoothy");
local l_system_0 = require("neverlose/drag_system");
local _ = require("neverlose/gradient");
local v7 = cvar.viewmodel_fov:int();
local v8 = cvar.viewmodel_offset_x:float();
local v9 = cvar.viewmodel_offset_y:float();
local v10 = cvar.viewmodel_offset_z:float();
local v11 = {};
local v12 = {};
local v13 = {};
l_ffi_0.cdef(" \n    typedef void*(__thiscall* get_client_entity_t)(void*, int);\n\n    typedef struct {\n        char  pad_0000[20];\n        int m_nOrder; //0x0014\n        int m_nSequence; //0x0018\n        float m_flPrevCycle; //0x001C\n        float m_flWeight; //0x0020\n        float m_flWeightDeltaRate; //0x0024\n        float m_flPlaybackRate; //0x0028\n        float m_flCycle; //0x002C\n        void *m_pOwner; //0x0030\n        char  pad_0038[4]; //0x0034\n    } c_animlayers;\n");
local function v16(v14, v15)
    -- upvalues: l_ffi_0 (ref)
    if not v15 then
        v15 = 1;
    end;
    v14 = l_ffi_0.cast(l_ffi_0.typeof("void***"), v14);
    return l_ffi_0.cast("c_animlayers**", l_ffi_0.cast("char*", v14) + 10640)[0][v15];
end;
local function v19(v17, v18)
    return function(...)
        -- upvalues: v17 (ref), v18 (ref)
        return v17(v18, ...);
    end;
end;
local v20 = l_ffi_0.cast(l_ffi_0.typeof("uintptr_t**"), utils.create_interface("client.dll", "VClientEntityList003"));
local v21 = v19(l_ffi_0.cast("get_client_entity_t", v20[0][3]), v20);
local v22 = {
    dormant_aimbot = ui.find("Aimbot", "Ragebot", "Main", "Enabled", "Dormant Aimbot"), 
    double_tap = ui.find("Aimbot", "Ragebot", "Main", "Double Tap"), 
    lag_options = ui.find("Aimbot", "Ragebot", "Main", "Double Tap", "Lag Options"), 
    hide_shots = ui.find("Aimbot", "Ragebot", "Main", "Hide Shots"), 
    hide_options = ui.find("Aimbot", "Ragebot", "Main", "Hide Shots", "Options"), 
    autoscope = ui.find("Aimbot", "Ragebot", "Accuracy", "Auto Scope"), 
    hitchance = ui.find("Aimbot", "Ragebot", "Selection", "Hit Chance"), 
    mindamage = ui.find("Aimbot", "Ragebot", "Selection", "Min. Damage"), 
    legmovement = ui.find("Aimbot", "Anti Aim", "Misc", "Leg Movement"), 
    safe_points = ui.find("Aimbot", "Ragebot", "Safety", "Safe Points"), 
    body_aim = ui.find("Aimbot", "Ragebot", "Safety", "Body Aim"), 
    fakeduck = ui.find("Aimbot", "Anti Aim", "Misc", "Fake Duck"), 
    daim = ui.find("Aimbot", "Ragebot", "Main", "Enabled", "Dormant Aimbot"), 
    slowwalk = ui.find("Aimbot", "Anti Aim", "Misc", "Slow Walk"), 
    fakelag = ui.find("Aimbot", "Anti Aim", "Fake Lag", "Enabled"), 
    fakelag = ui.find("Aimbot", "Anti Aim", "Fake Lag", "Enabled"), 
    fakelag_lim = ui.find("Aimbot", "Anti Aim", "Fake Lag", "Limit"), 
    auto_peek = ui.find("Aimbot", "Ragebot", "Main", "Peek Assist"), 
    pitch = ui.find("Aimbot", "Anti Aim", "Angles", "Pitch"), 
    yaw = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw"), 
    yaw_hidden = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Hidden"), 
    yaw_base = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Base"), 
    yaw_offset = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Offset"), 
    avoid_backstab = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Avoid Backstab"), 
    yaw_mod = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw Modifier"), 
    yaw_mod_offset = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw Modifier", "Offset"), 
    body_yaw = {
        enabled = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw"), 
        inverter = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Inverter"), 
        left = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Left Limit"), 
        right = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Right Limit"), 
        options = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Options"), 
        freestand = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Freestanding")
    }, 
    extended_angles = {
        enabled = ui.find("Aimbot", "Anti Aim", "Angles", "Extended Angles"), 
        pitch = ui.find("Aimbot", "Anti Aim", "Angles", "Extended Angles", "Extended Pitch"), 
        roll = ui.find("Aimbot", "Anti Aim", "Angles", "Extended Angles", "Extended Roll")
    }, 
    freestanding = {
        enabled = ui.find("Aimbot", "Anti Aim", "Angles", "Freestanding"), 
        static = ui.find("Aimbot", "Anti Aim", "Angles", "Freestanding", "Disable Yaw Modifiers"), 
        body = ui.find("Aimbot", "Anti Aim", "Angles", "Freestanding", "Body Freestanding")
    }, 
    thirdperson = ui.find("Visuals", "World", "Main", "Force Thirdperson"), 
    remove_scope = ui.find("Visuals", "World", "Main", "Override Zoom", "Scope Overlay"), 
    latency = ui.find("Miscellaneous", "Main", "Other", "Fake Latency"), 
    clantag = ui.find("Miscellaneous", "Main", "In-Game", "Clan Tag")
};
local v23 = 0;
local v50 = {
    build = "Beta", 
    link_color = "\aFFFFFFFF", 
    version = "30.09", 
    conds = {
        [1] = "Default", 
        [2] = "Stand", 
        [3] = "Move", 
        [4] = "Slow Walk", 
        [5] = "Crouch", 
        [6] = "Moving Crouch", 
        [7] = "Air", 
        [8] = "Air+Crouch"
    }, 
    binds = {
        damage = function()
            -- upvalues: v22 (ref)
            local v24 = ui.get_binds();
            for v25 = 1, #v24 do
                if v24[v25].name == "Min. Damage" and v24[v25].active then
                    value = true;
                    c = v24[v25].value;
                end;
            end;
            if c ~= v22.mindamage:get() then
                value = false;
            end;
            return value;
        end, 
        safepoints = function()
            -- upvalues: v22 (ref)
            local v26 = ui.get_binds();
            for v27 = 1, #v26 do
                if v26[v27].name == "Safe Points" and v26[v27].active then
                    value = true;
                    c = v26[v27].value;
                end;
            end;
            if c ~= v22.safe_points:get() then
                value = false;
            end;
            return value;
        end, 
        bodyaim = function()
            -- upvalues: v22 (ref)
            local v28 = ui.get_binds();
            for v29 = 1, #v28 do
                if v28[v29].name == "Body Aim" and v28[v29].active then
                    value = true;
                    c = v28[v29].value;
                end;
            end;
            if c ~= v22.body_aim:get() then
                value = false;
            end;
            return value;
        end
    }, 
    defensive = {
        random_pitch = function()
            local v30 = globals.tickcount % 3;
            return ({
                [0] = -89, 
                [1] = 0, 
                [2] = 89
            })[v30];
        end, 
        sideways = function()
            local v31 = globals.tickcount % 5;
            return ({
                [0] = -90, 
                [1] = -180, 
                [2] = -160, 
                [3] = 90, 
                [4] = -180
            })[v31];
        end, 
        spinbot = function(v32)
            local v33 = globals.curtime * v32;
            return (math.normalize_yaw(v33));
        end, 
        threeway = function()
            local v34 = globals.tickcount % 3;
            return ({
                [0] = -90, 
                [1] = 90, 
                [2] = 180
            })[v34];
        end, 
        fiveway = function()
            local v35 = globals.tickcount % 5;
            return ({
                [0] = -90, 
                [1] = -45, 
                [2] = 180, 
                [3] = 45, 
                [4] = 90
            })[v35];
        end
    }, 
    state = {
        ground = function(v36, v37)
            -- upvalues: v23 (ref)
            if not v37.in_jump == false then
                return;
            else
                if bit.band(v36.m_fFlags, 1) == 1 then
                    v23 = v23 + 1;
                else
                    v23 = 0;
                end;
                return v23 > 1;
            end;
        end, 
        move = function(v38)
            local l_m_vecVelocity_0 = v38.m_vecVelocity;
            return math.sqrt(l_m_vecVelocity_0.x * l_m_vecVelocity_0.x + l_m_vecVelocity_0.y * l_m_vecVelocity_0.y) > 3, l_m_vecVelocity_0;
        end, 
        duck = function(v40)
            return v40.m_flDuckAmount > 0.95;
        end
    }, 
    is_opened = function()
        return ui.get_alpha() > 0.1;
    end, 
    clamp = function(v41, v42, v43)
        if v41 < v42 then
            return math.max(v41, math.min(v42, v43));
        else
            return math.max(v42, math.min(v41, v43));
        end;
    end, 
    lerp = function(v44, v45, v46)
        return v44 + (v45 - v44) * v46;
    end, 
    lerp_priv = function(v47, v48, v49)
        return v48 * (1 - v47) + v49 * v47;
    end
};
local v51 = l_pui_0.create("Home", "Information", 1);
local v52 = l_pui_0.create("Home", "Links", 2);
local v53 = l_pui_0.create("Home", "Startup", 2);
local v54 = l_pui_0.create("Anti-Aim", "general", 1);
local v55 = l_pui_0.create("Anti-Aim", "builder", 2);
local v56 = l_pui_0.create("Other", "Visuals", 1);
local v57 = l_pui_0.create("Other", "Misc", 2);
local v76 = {
    velocityind_x = v51:slider("Velocity x pos. ", 0, render.screen_size().x, render.screen_size().x / 2 - 100), 
    velocityind_y = v51:slider("Velocity y pos. ", 0, render.screen_size().y, render.screen_size().y / 2 - 300), 
    home = {
        welcome_msg = v51:label(""), 
        discord = v51:button("", function()
            panorama.SteamOverlayAPI.OpenExternalBrowserURL("https://discord.gg/jPKvMxSQVa");
        end, true), 
        neverlose_config = v52:button("", function()
            panorama.SteamOverlayAPI.OpenExternalBrowserURL("https://en.neverlose.cc/market/item?id=lIVtn7");
        end, true), 
        youtube = v52:button("", function()
            panorama.SteamOverlayAPI.OpenExternalBrowserURL("https://www.youtube.com/@MAU4hvh");
        end, true), 
        date = v53:label(""), 
        import = v53:button("Import", function()
            -- upvalues: v11 (ref)
            v11.import();
        end, true), 
        export = v53:button("Export", function()
            -- upvalues: v11 (ref)
            v11.export();
        end, true), 
        default = v53:button("Default", function()
            -- upvalues: v11 (ref)
            v11.default();
        end, true)
    }, 
    aa = {
        manual_aa = v54:combo("Manual Anti-Aim", {
            [1] = "Disabled", 
            [2] = "Left", 
            [3] = "Right", 
            [4] = "Forward"
        }), 
        break_lagcomp = v54:selectable("Force Defensive", {
            [1] = "Stand", 
            [2] = "Move", 
            [3] = "Crouch", 
            [4] = "Air", 
            [5] = "Air+Crouch", 
            [6] = "Safe Head"
        }), 
        legit_aa = v54:switch("Allow Anti-aim on Use", false, nil, function(v58)
            return {
                jitter = v58:switch("Jitter Anti-Aim", false), 
                target = v58:switch("At Target", false)
            };
        end), 
        safehead = v54:switch("Safe Head", false, nil, function(v59)
            return {
                conditions = v59:selectable("Conditions", {
                    [1] = "Stand", 
                    [2] = "Crouch", 
                    [3] = "Air+Crouch", 
                    [4] = "Air Knife", 
                    [5] = "Air Taser"
                }), 
                defensive = v59:switch("Disable Defensive", true)
            };
        end), 
        avoid_backstab = v54:switch("Avoid Backstab", false), 
        extended_angles = v54:switch("Extended Angles", false, nil, function(v60)
            return {
                pitch = v60:slider("Extended Pitch", -180, 180, 90, 1), 
                roll = v60:slider("Extended Roll", 0, 90, 45, 1)
            };
        end), 
        leg_fucker = v54:switch("Leg Fucker", false), 
        fluctuate_fakelag = v54:switch("Fluctuate Fakelag", false, nil, function(v61)
            return {
                fakeduck = v61:switch("Ignore Fakeduck")
            };
        end), 
        animations = v54:selectable("Animation Breakers", {
            [1] = "Force Falling", 
            [2] = "Landing Pitch", 
            [3] = "Sliding Walk", 
            [4] = "Ground Allah", 
            [5] = "Air Allah (Haram)", 
            [6] = "Force Move Lean"
        }), 
        ml_amt = v54:slider("Move Lean Amount", 1, 100, 50, 1, "%"), 
        condition = v55:combo("Current Condition", v50.conds), 
        builder = {}
    }, 
    settings = {
        centered = v56:switch("Centered Indicators", false, nil, function(v62)
            return {
                damage = v62:switch("Damage Indicator", false), 
                color = v62:color_picker("Main Color", color(215, 163, 111, 255)), 
                kb_color = v62:color_picker("Keybids Color", color(215, 163, 111, 255))
            };
        end), 
        solus = v56:switch("Solus Elements", false, nil, function(v63)
            return {
                elements = v63:selectable("Windows", {
                    [1] = "Watermark", 
                    [2] = "Keybinds", 
                    [3] = "Spectators", 
                    [4] = "Slowdown"
                }), 
                color = v63:color_picker("Color", color(255, 11, 11, 255)), 
                username = v63:input("Username")
            };
        end), 
        gamesense = v56:label("500$ Indicators", function(v64)
            return {
                elements = v64:listable("", {
                    [1] = "Double Tap", 
                    [2] = "Bomb Info", 
                    [3] = "Dormant Aimbot", 
                    [4] = "Safe Points", 
                    [5] = "Force Body", 
                    [6] = "Fake Latency", 
                    [7] = "Min. Damage", 
                    [8] = "Freestanding", 
                    [9] = "Fake Lag", 
                    [10] = "Aimbot Stats"
                })
            };
        end), 
        aa_arrows = v56:switch("Manual Arrows", false, nil, function(v65)
            return {
                color = v65:color_picker("Arrow Color", color(215, 163, 111, 255)), 
                color2 = v65:color_picker("Invert Color", color(215, 163, 111, 255))
            };
        end), 
        scope_overlay = v56:switch("Better Scope Overlay", false, nil, function(v66)
            return {
                size = v66:slider("Size", 1, 250, 50), 
                gap = v66:slider("Gap", 1, 200, 15), 
                exclude = v66:selectable("Exlude Lines", {
                    [1] = "Left", 
                    [2] = "Top", 
                    [3] = "Right", 
                    [4] = "Bottom"
                }), 
                line = v66:color_picker("Line Color", color(255, 255, 255, 255)), 
                fade = v66:color_picker("Fade Color", color(150, 150, 150, 100))
            };
        end), 
        scope_transperancy = v56:switch("Keep Scope Transperancy", false), 
        kibit = v56:switch("Kibit Hitmarker", false), 
        events = v56:switch("Aimbot Events", false, nil, function(v67)
            return {
                elements = v67:selectable("Output", {
                    [1] = "Left-Upper", 
                    [2] = "Console"
                }), 
                prefix = v67:color_picker("Prefix", color(215, 163, 111, 255)), 
                color = v67:color_picker("Color", color(134, 214, 11, 255)), 
                miss = v67:color_picker("Miss Color", color(214, 15, 15, 255))
            };
        end), 
        air_mode = v57:switch("Air Mode", false, nil, function(v68)
            return {
                weapons = v68:selectable("Weapons", {
                    [1] = "Pistol", 
                    [2] = "Auto Snipers", 
                    [3] = "AWP", 
                    [4] = "SSG-08", 
                    [5] = "Desert Eagle", 
                    [6] = "R8 Revolver"
                }), 
                hitchance = v68:slider("Hitchance", 0, 100, 30, 1, "%")
            };
        end), 
        noscope_mode = v57:switch("Noscope Mode", false, nil, function(v69)
            return {
                weapons = v69:selectable("Weapons", {
                    [1] = "Auto Snipers", 
                    [2] = "AWP", 
                    [3] = "SSG-08"
                }), 
                hitchance = v69:slider("Hitchance", 0, 100, 45, 1, "%")
            };
        end), 
        flash_icon = v57:switch("Flash Icon on Round Start", false), 
        aspect_ratio = v57:switch("Aspect Ratio", false, nil, function(v70)
            return {
                ratio = v70:slider("Value", 0, 200, 0, 0.01, function(v71)
                    if v71 == 0 then
                        return "Off";
                    else
                        return;
                    end;
                end), 
                val1 = v70:button("1:1"), 
                val2 = v70:button("4:3"), 
                val3 = v70:button("5:4"), 
                val4 = v70:button("16:9"), 
                val5 = v70:button("16:10")
            };
        end), 
        sanchezj_mode = v57:switch("Trash Talk", false, nil, function(v72)
            return {
                warmup = v72:switch("Disable on Warmup", false)
            };
        end), 
        console_color = v57:switch("Cosnole Color", false, nil, function(v73)
            return {
                color = v73:color_picker("Color", color(66, 66, 66, 150))
            };
        end), 
        viewmodel = v57:switch("Viewmodel", false, nil, function(v74)
            -- upvalues: v7 (ref), v8 (ref), v9 (ref), v10 (ref)
            return {
                fov = v74:slider("FOV", -100, 100, v7, 1), 
                x = v74:slider("X", -300, 300, v8 * 10, 0.1), 
                y = v74:slider("Y", -300, 300, v9 * 10, 0.1), 
                z = v74:slider("Z", -300, 300, v10 * 10, 0.1), 
                load_defs = v74:button("Reset")
            };
        end), 
        clantag = v57:switch("Clan Tag Spammer", false), 
        mute_unmute = v57:switch("Mute/Unmute Players", false, nil, function(v75)
            return {
                selection = v75:combo("Selection", {
                    [1] = "Unmute", 
                    [2] = "Mute"
                }), 
                enemy_only = v75:switch("Enemy Only", false)
            };
        end), 
        fast_ladder = v57:switch("Fast Ladder", false)
    }
};
create_builder = function()
    -- upvalues: v50 (ref), v76 (ref), v55 (ref)
    for v77 = 1, #v50.conds do
        v76.aa.builder[v77] = {
            enabled = v55:switch("Override ", false), 
            pitch = v55:combo("Pitch", {
                [1] = "Disabled", 
                [2] = "Down", 
                [3] = "Fake Down", 
                [4] = "Fake Up"
            }), 
            yaw = v55:combo("Yaw", {
                [1] = "Disabled", 
                [2] = "Backward", 
                [3] = "Static"
            }, nil, function(v78)
                return {
                    base = v78:combo("Base", {
                        [1] = "Local View", 
                        [2] = "At Target"
                    }), 
                    left = v78:slider("Left", -180, 180, 0), 
                    right = v78:slider("Right", -180, 180, 0)
                };
            end), 
            yaw_m = v55:combo("Yaw Modifier", {
                [1] = "Disabled", 
                [2] = "Delay Jitter", 
                [3] = "L/R Center", 
                [4] = "Center", 
                [5] = "Offset", 
                [6] = "Random", 
                [7] = "Spin", 
                [8] = "3-Way", 
                [9] = "5-Way"
            }, nil, function(v79)
                return {
                    offset = v79:slider("Offset", -180, 180, 0), 
                    left = v79:slider("Left", -180, 180, 0), 
                    right = v79:slider("Right", -180, 180, 0), 
                    delay = v79:slider("Delay", 1, 15, 9), 
                    left_c = v79:slider("Left", -180, 180, 0), 
                    right_c = v79:slider("Right", -180, 180, 0)
                };
            end), 
            body = v55:switch("Body Yaw", false, function(v80)
                return {
                    left = v80:slider("Left Limit", 0, 60, 60), 
                    right = v80:slider("Right Limit", 0, 60, 60), 
                    options = v80:selectable("Options", {
                        [1] = "Avoid Overlap", 
                        [2] = "Jitter", 
                        [3] = "Randomize Jitter", 
                        [4] = "Anti Bruteforce"
                    }), 
                    freestanding = v80:combo("Freestanding", {
                        [1] = "Disabled", 
                        [2] = "Peek Fake", 
                        [3] = "Peek Real"
                    })
                };
            end), 
            defensive = v55:switch("Defensive", false, function(v81)
                return {
                    pitch = v81:combo("Pitch", {
                        [1] = "Disabled", 
                        [2] = "Up", 
                        [3] = "Down", 
                        [4] = "Semi Up", 
                        [5] = "Semi Down", 
                        [6] = "Random"
                    }), 
                    yaw = v81:combo("Yaw", {
                        [1] = "Disabled", 
                        [2] = "Sideways", 
                        [3] = "Opposite", 
                        [4] = "Spin", 
                        [5] = "Random", 
                        [6] = "3-Way", 
                        [7] = "5-Way"
                    }), 
                    random = v81:slider("Randomization", 0, 90, 0)
                };
            end)
        };
    end;
end;
create_builder();
l_pui_0.setup({
    [1] = v76.aa, 
    [2] = v76.settings
});
v12.math_breathe = function(v82, v83)
    return math.abs(math.sin(globals.realtime * (v83 or 1) % math.pi + (v82 or 0)));
end;
v12.typing_text = function(v84, v85)
    local v86 = 0;
    length = #v84:gsub("[\128-\191]", "");
    num = v86;
    result = "";
    for v87 in v84:gmatch(".[\128-\191]*") do
        num = num + 1;
        factor = num / length;
        result = string.format("%s\a%s%s", result, v85(num, length, v87, factor):to_hex(), v87);
    end;
    return result;
end;
v12.gradient = function(v88, v89, v90, v91)
    -- upvalues: v12 (ref)
    return v12.typing_text(v88, function(_, _, _, v95)
        -- upvalues: v12 (ref), v91 (ref), v89 (ref), v90 (ref)
        interpolation = v12.math_breathe(v95, v91);
        return v89:lerp(v90, interpolation);
    end);
end;
v12.static_gradient = function(v96, v97, v98)
    -- upvalues: v12 (ref)
    t = 0;
    return v12.gradient(v96, v97, v98, t);
end;
sidebar = function()
    -- upvalues: v50 (ref), l_pui_0 (ref), v12 (ref)
    local v99 = ui.get_style("Link Active");
    local _ = ui.get_style("Link");
    if not v50.is_opened() then
        return;
    else
        v50.link_color = "\a" .. v99:to_hex();
        l_pui_0.sidebar(v12.gradient(string.format("Podguznik %s", v50.build), color(255, 115, 137), v99, 1.25), v12.gradient("\239\134\178", color(255, 115, 137), v99, -1.25));
        return;
    end;
end;
events.render:set(sidebar);
menu_items = function()
    -- upvalues: v76 (ref), v50 (ref), v12 (ref)
    local v101 = ui.get_style("Link Active");
    local v102 = ui.get_style("Link");
    v76.home.discord:name(v50.link_color .. "\239\142\146 " .. v12.static_gradient(" Discord channel", v101, v102));
    v76.home.neverlose_config:name(v50.link_color .. "\239\148\158 " .. v12.static_gradient(" Neverlose config", v101, v102));
    v76.home.youtube:name(v50.link_color .. "\239\133\167 " .. v12.static_gradient(" Our youtube", v101, v102));
    v76.home.welcome_msg:name(string.format("Welcome, %s%s\aDEFAULT!\nCurrent build: %s%s\aDEFAULT\nSupport in discord channel only!", v50.link_color, v12.static_gradient(common.get_username(), v101, v102), v50.link_color, v12.static_gradient(v50.build, v101, v102)));
    v76.home.date:name("Default config last update: " .. v50.link_color .. v50.version);
    v76.home.import:name(v50.link_color .. "\239\149\175 \aDEFAULTImport");
    v76.home.export:name(v50.link_color .. "\239\149\174 \aDEFAULTExport");
    v76.home.default:name(v50.link_color .. "\239\128\140 \aDEFAULTDefault");
    v76.aa.ml_amt:visibility(v76.aa.animations:get("Force Move Lean"));
    for v103 = 1, #v50.conds do
        local v104 = v76.aa.builder[v103];
        v104.yaw_m.offset:visibility(v104.yaw_m:get() ~= "Delay Jitter" and v104.yaw_m:get() ~= "L/R Center");
        v104.yaw_m.left:visibility(v104.yaw_m:get() == "Delay Jitter");
        v104.yaw_m.right:visibility(v104.yaw_m:get() == "Delay Jitter");
        v104.yaw_m.delay:visibility(v104.yaw_m:get() == "Delay Jitter");
        v104.yaw_m.left_c:visibility(v104.yaw_m:get() == "L/R Center");
        v104.yaw_m.right_c:visibility(v104.yaw_m:get() == "L/R Center");
        v104.defensive.random:visibility(v104.defensive.yaw:get() ~= "Disabled");
        v104.defensive.random:disabled(v104.defensive.yaw:get() == "Spin" or v104.defensive.yaw:get() == "Random");
    end;
    v76.settings.solus.username:visibility(v76.settings.solus.elements:get("Watermark"));
end;
events.render:set(menu_items);
local function v108(v105, v106)
    if #v105 > 0 then
        for v107 = 1, #v105 do
            if v105[v107] == v106 then
                return v107;
            end;
        end;
    end;
    return 0;
end;
builder_ui = function()
    -- upvalues: v108 (ref), v50 (ref), v76 (ref)
    local v109 = v108(v50.conds, v76.aa.condition:get());
    for v110 = 1, #v50.conds do
        local v111 = true;
        local v112 = false;
        if v109 == v110 then
            if v109 == 1 then
                v112 = v111;
                v76.aa.builder[v110].enabled:set(v111);
                v76.aa.builder[v110].enabled:visibility(false);
            else
                v112 = v111;
                v76.aa.builder[v110].enabled:visibility(v111);
                if v76.aa.builder[v110].enabled:get() then
                    v112 = v111;
                else
                    v112 = false;
                end;
            end;
        else
            v76.aa.builder[v110].enabled:visibility(false);
        end;
        v76.aa.builder[v110].pitch:visibility(v112);
        v76.aa.builder[v110].yaw:visibility(v112);
        v76.aa.builder[v110].yaw_m:visibility(v112);
        v76.aa.builder[v110].body:visibility(v112);
        v76.aa.builder[v110].defensive:visibility(v112);
    end;
end;
for v113 = 1, #v50.conds do
    v76.aa.builder[v113].enabled:set_callback(builder_ui);
end;
builder_ui();
v76.aa.condition:set_callback(builder_ui);
v11.export = function()
    -- upvalues: l_pui_0 (ref), l_base64_0 (ref), l_clipboard_0 (ref)
    local v114 = l_pui_0.save();
    local v115 = l_base64_0.encode(json.stringify(v114));
    l_clipboard_0.set(v115);
    common.add_notify("hvhpodguznik", "\a89F2CAFFsuccessfully exported your config");
end;
v11.import = function()
    -- upvalues: l_clipboard_0 (ref), l_base64_0 (ref), l_pui_0 (ref)
    local l_status_0, _ = pcall(function()
        -- upvalues: l_clipboard_0 (ref), l_base64_0 (ref), l_pui_0 (ref)
        local v116 = l_clipboard_0.get();
        local v117 = json.parse(l_base64_0.decode(v116));
        l_pui_0.load(v117);
    end);
    if l_status_0 then
        common.add_notify("hvhpodguznik", "\a89F2CAFFsuccessfully loaded your config");
    else
        common.add_notify("hvhpodguznik", "\aE0C152FF\239\129\177  there was an error while loading your config");
    end;
end;
v11.default = function()
    -- upvalues: l_base64_0 (ref), l_pui_0 (ref)
    local l_status_1, _ = pcall(function()
        -- upvalues: l_base64_0 (ref), l_pui_0 (ref)
        local v120 = json.parse(l_base64_0.decode("W3siYW5pbWF0aW9ucyI6WyJGb3JjZSBGYWxsaW5nIiwiTGFuZGluZyBQaXRjaCIsIlNsaWRpbmcgV2FsayIsIn4iXSwiYXZvaWRfYmFja3N0YWIiOnRydWUsImJyZWFrX2xhZ2NvbXAiOlsiQ3JvdWNoIiwiQWlyK0Nyb3VjaCIsIlNhZmUgSGVhZCIsIn4iXSwiYnVpbGRlciI6W3siYm9keSI6ZmFsc2UsImRlZmVuc2l2ZSI6ZmFsc2UsImVuYWJsZWQiOnRydWUsInBpdGNoIjoiRGlzYWJsZWQiLCJ5YXciOiJEaXNhYmxlZCIsInlhd19tIjoiRGlzYWJsZWQiLCJ+Ym9keSI6eyJmcmVlc3RhbmRpbmciOiJEaXNhYmxlZCIsImxlZnQiOjYwLjAsIm9wdGlvbnMiOlsifiJdLCJyaWdodCI6NjAuMH0sIn5kZWZlbnNpdmUiOnsicGl0Y2giOiJEaXNhYmxlZCIsInJhbmRvbSI6MC4wLCJ5YXciOiJEaXNhYmxlZCJ9LCJ+eWF3Ijp7ImJhc2UiOiJMb2NhbCBWaWV3IiwibGVmdCI6MC4wLCJyaWdodCI6MC4wfSwifnlhd19tIjp7ImRlbGF5Ijo5LjAsImxlZnQiOjAuMCwibGVmdF9jIjowLjAsIm9mZnNldCI6MC4wLCJyaWdodCI6MC4wLCJyaWdodF9jIjowLjB9fSx7ImJvZHkiOnRydWUsImRlZmVuc2l2ZSI6ZmFsc2UsImVuYWJsZWQiOnRydWUsInBpdGNoIjoiRG93biIsInlhdyI6IkJhY2t3YXJkIiwieWF3X20iOiJPZmZzZXQiLCJ+Ym9keSI6eyJmcmVlc3RhbmRpbmciOiJEaXNhYmxlZCIsImxlZnQiOjYwLjAsIm9wdGlvbnMiOlsiSml0dGVyIiwifiJdLCJyaWdodCI6NjAuMH0sIn5kZWZlbnNpdmUiOnsicGl0Y2giOiJEaXNhYmxlZCIsInJhbmRvbSI6MC4wLCJ5YXciOiJEaXNhYmxlZCJ9LCJ+eWF3Ijp7ImJhc2UiOiJBdCBUYXJnZXQiLCJsZWZ0IjotNS4wLCJyaWdodCI6MTIuMH0sIn55YXdfbSI6eyJkZWxheSI6OS4wLCJsZWZ0IjowLjAsImxlZnRfYyI6MC4wLCJvZmZzZXQiOi01NS4wLCJyaWdodCI6MC4wLCJyaWdodF9jIjowLjB9fSx7ImJvZHkiOnRydWUsImRlZmVuc2l2ZSI6ZmFsc2UsImVuYWJsZWQiOnRydWUsInBpdGNoIjoiRG93biIsInlhdyI6IkJhY2t3YXJkIiwieWF3X20iOiJDZW50ZXIiLCJ+Ym9keSI6eyJmcmVlc3RhbmRpbmciOiJEaXNhYmxlZCIsImxlZnQiOjYwLjAsIm9wdGlvbnMiOlsiSml0dGVyIiwifiJdLCJyaWdodCI6NjAuMH0sIn5kZWZlbnNpdmUiOnsicGl0Y2giOiJEaXNhYmxlZCIsInJhbmRvbSI6MC4wLCJ5YXciOiJEaXNhYmxlZCJ9LCJ+eWF3Ijp7ImJhc2UiOiJBdCBUYXJnZXQiLCJsZWZ0IjotNC4wLCJyaWdodCI6OS4wfSwifnlhd19tIjp7ImRlbGF5Ijo5LjAsImxlZnQiOjAuMCwibGVmdF9jIjowLjAsIm9mZnNldCI6LTY5LjAsInJpZ2h0IjowLjAsInJpZ2h0X2MiOjAuMH19LHsiYm9keSI6dHJ1ZSwiZGVmZW5zaXZlIjpmYWxzZSwiZW5hYmxlZCI6dHJ1ZSwicGl0Y2giOiJEb3duIiwieWF3IjoiQmFja3dhcmQiLCJ5YXdfbSI6IkRpc2FibGVkIiwifmJvZHkiOnsiZnJlZXN0YW5kaW5nIjoiRGlzYWJsZWQiLCJsZWZ0Ijo2MC4wLCJvcHRpb25zIjpbIkppdHRlciIsIn4iXSwicmlnaHQiOjYwLjB9LCJ+ZGVmZW5zaXZlIjp7InBpdGNoIjoiRGlzYWJsZWQiLCJyYW5kb20iOjAuMCwieWF3IjoiRGlzYWJsZWQifSwifnlhdyI6eyJiYXNlIjoiQXQgVGFyZ2V0IiwibGVmdCI6MC4wLCJyaWdodCI6MC4wfSwifnlhd19tIjp7ImRlbGF5Ijo5LjAsImxlZnQiOjAuMCwibGVmdF9jIjowLjAsIm9mZnNldCI6LTUxLjAsInJpZ2h0IjowLjAsInJpZ2h0X2MiOjAuMH19LHsiYm9keSI6dHJ1ZSwiZGVmZW5zaXZlIjp0cnVlLCJlbmFibGVkIjp0cnVlLCJwaXRjaCI6IkRvd24iLCJ5YXciOiJCYWNrd2FyZCIsInlhd19tIjoiQ2VudGVyIiwifmJvZHkiOnsiZnJlZXN0YW5kaW5nIjoiRGlzYWJsZWQiLCJsZWZ0Ijo2MC4wLCJvcHRpb25zIjpbIkppdHRlciIsIn4iXSwicmlnaHQiOjYwLjB9LCJ+ZGVmZW5zaXZlIjp7InBpdGNoIjoiU2VtaSBVcCIsInJhbmRvbSI6MC4wLCJ5YXciOiI1LVdheSJ9LCJ+eWF3Ijp7ImJhc2UiOiJBdCBUYXJnZXQiLCJsZWZ0IjowLjAsInJpZ2h0IjowLjB9LCJ+eWF3X20iOnsiZGVsYXkiOjkuMCwibGVmdCI6MC4wLCJsZWZ0X2MiOjAuMCwib2Zmc2V0IjotNTkuMCwicmlnaHQiOjAuMCwicmlnaHRfYyI6MC4wfX0seyJib2R5Ijp0cnVlLCJkZWZlbnNpdmUiOnRydWUsImVuYWJsZWQiOnRydWUsInBpdGNoIjoiRG93biIsInlhdyI6IkJhY2t3YXJkIiwieWF3X20iOiJDZW50ZXIiLCJ+Ym9keSI6eyJmcmVlc3RhbmRpbmciOiJEaXNhYmxlZCIsImxlZnQiOjYwLjAsIm9wdGlvbnMiOlsiSml0dGVyIiwifiJdLCJyaWdodCI6NjAuMH0sIn5kZWZlbnNpdmUiOnsicGl0Y2giOiJTZW1pIFVwIiwicmFuZG9tIjowLjAsInlhdyI6IjUtV2F5In0sIn55YXciOnsiYmFzZSI6IkF0IFRhcmdldCIsImxlZnQiOjAuMCwicmlnaHQiOjAuMH0sIn55YXdfbSI6eyJkZWxheSI6OS4wLCJsZWZ0IjowLjAsImxlZnRfYyI6MC4wLCJvZmZzZXQiOi01MS4wLCJyaWdodCI6MC4wLCJyaWdodF9jIjowLjB9fSx7ImJvZHkiOnRydWUsImRlZmVuc2l2ZSI6dHJ1ZSwiZW5hYmxlZCI6dHJ1ZSwicGl0Y2giOiJEb3duIiwieWF3IjoiQmFja3dhcmQiLCJ5YXdfbSI6IkNlbnRlciIsIn5ib2R5Ijp7ImZyZWVzdGFuZGluZyI6IkRpc2FibGVkIiwibGVmdCI6NjAuMCwib3B0aW9ucyI6WyJKaXR0ZXIiLCJ+Il0sInJpZ2h0Ijo2MC4wfSwifmRlZmVuc2l2ZSI6eyJwaXRjaCI6IlNlbWkgVXAiLCJyYW5kb20iOjAuMCwieWF3IjoiNS1XYXkifSwifnlhdyI6eyJiYXNlIjoiQXQgVGFyZ2V0IiwibGVmdCI6MC4wLCJyaWdodCI6MC4wfSwifnlhd19tIjp7ImRlbGF5Ijo5LjAsImxlZnQiOjAuMCwibGVmdF9jIjowLjAsIm9mZnNldCI6LTcxLjAsInJpZ2h0IjowLjAsInJpZ2h0X2MiOjAuMH19LHsiYm9keSI6dHJ1ZSwiZGVmZW5zaXZlIjp0cnVlLCJlbmFibGVkIjp0cnVlLCJwaXRjaCI6IkRvd24iLCJ5YXciOiJCYWNrd2FyZCIsInlhd19tIjoiQ2VudGVyIiwifmJvZHkiOnsiZnJlZXN0YW5kaW5nIjoiRGlzYWJsZWQiLCJsZWZ0Ijo2MC4wLCJvcHRpb25zIjpbIkppdHRlciIsIn4iXSwicmlnaHQiOjYwLjB9LCJ+ZGVmZW5zaXZlIjp7InBpdGNoIjoiU2VtaSBVcCIsInJhbmRvbSI6MC4wLCJ5YXciOiI1LVdheSJ9LCJ+eWF3Ijp7ImJhc2UiOiJBdCBUYXJnZXQiLCJsZWZ0IjowLjAsInJpZ2h0IjowLjB9LCJ+eWF3X20iOnsiZGVsYXkiOjkuMCwibGVmdCI6MC4wLCJsZWZ0X2MiOjAuMCwib2Zmc2V0IjotNjYuMCwicmlnaHQiOjAuMCwicmlnaHRfYyI6MC4wfX1dLCJjb25kaXRpb24iOiJTdGFuZCIsImV4dGVuZGVkX2FuZ2xlcyI6ZmFsc2UsImZsdWN0dWF0ZV9mYWtlbGFnIjpmYWxzZSwibGVnX2Z1Y2tlciI6dHJ1ZSwibGVnaXRfYWEiOnRydWUsIm1hbnVhbF9hYSI6IkRpc2FibGVkIiwibWxfYW10Ijo1MC4wLCJzYWZlaGVhZCI6dHJ1ZSwifmV4dGVuZGVkX2FuZ2xlcyI6eyJwaXRjaCI6OTAuMCwicm9sbCI6NDUuMH0sIn5mbHVjdHVhdGVfZmFrZWxhZyI6eyJmYWtlZHVjayI6ZmFsc2V9LCJ+bGVnaXRfYWEiOnsiaml0dGVyIjp0cnVlLCJ0YXJnZXQiOnRydWV9LCJ+c2FmZWhlYWQiOnsiY29uZGl0aW9ucyI6WyJBaXIgS25pZmUiLCJBaXIgVGFzZXIiLCJ+Il0sImRlZmVuc2l2ZSI6dHJ1ZX19LHsiYWFfYXJyb3dzIjpmYWxzZSwiYWlyX21vZGUiOnRydWUsImFzcGVjdF9yYXRpbyI6dHJ1ZSwiY2VudGVyZWQiOnRydWUsImNsYW50YWciOmZhbHNlLCJjb25zb2xlX2NvbG9yIjpmYWxzZSwiZXZlbnRzIjp0cnVlLCJmYXN0X2xhZGRlciI6dHJ1ZSwiZmxhc2hfaWNvbiI6dHJ1ZSwiZ2FtZXNlbnNlIjp7ImVsZW1lbnRzIjpbMS4wLDIuMCwzLjAsIn4iXX0sImtpYml0IjpmYWxzZSwibXV0ZV91bm11dGUiOnRydWUsIm5vc2NvcGVfbW9kZSI6dHJ1ZSwic2FuY2hlempfbW9kZSI6dHJ1ZSwic2NvcGVfb3ZlcmxheSI6dHJ1ZSwic2NvcGVfdHJhbnNwZXJhbmN5Ijp0cnVlLCJzb2x1cyI6dHJ1ZSwidmlld21vZGVsIjp0cnVlLCJ+YWFfYXJyb3dzIjp7ImNvbG9yIjoiI0Q3QTM2RkZGIiwiY29sb3IyIjoiI0Q3QTM2RkZGIn0sIn5haXJfbW9kZSI6eyJoaXRjaGFuY2UiOjMwLjAsIndlYXBvbnMiOlsiU1NHLTA4IiwiUjggUmV2b2x2ZXIiLCJ+Il19LCJ+YXNwZWN0X3JhdGlvIjp7InJhdGlvIjoxMzMuMH0sIn5jZW50ZXJlZCI6eyJjb2xvciI6IiNEN0EzNkZGRiIsImRhbWFnZSI6dHJ1ZSwia2JfY29sb3IiOiIjRDdBMzZGRkYifSwifmNvbnNvbGVfY29sb3IiOnsiY29sb3IiOiIjNDI0MjQyOTYifSwifmV2ZW50cyI6eyJjb2xvciI6IiNGRkZGRkZGRiIsImVsZW1lbnRzIjpbIkxlZnQtVXBwZXIiLCJDb25zb2xlIiwifiJdLCJtaXNzIjoiI0Q2MEYwRkZGIiwicHJlZml4IjoiI0ZGRkNGOUZGIn0sIn5tdXRlX3VubXV0ZSI6eyJlbmVteV9vbmx5IjpmYWxzZSwic2VsZWN0aW9uIjoiVW5tdXRlIn0sIn5ub3Njb3BlX21vZGUiOnsiaGl0Y2hhbmNlIjo0NS4wLCJ3ZWFwb25zIjpbIkF1dG8gU25pcGVycyIsIkFXUCIsIlNTRy0wOCIsIn4iXX0sIn5zYW5jaGV6al9tb2RlIjp7Indhcm11cCI6dHJ1ZX0sIn5zY29wZV9vdmVybGF5Ijp7ImV4Y2x1ZGUiOlsifiJdLCJmYWRlIjoiIzk2OTY5NjY0IiwiZ2FwIjoxNS4wLCJsaW5lIjoiI0ZGRkZGRkZGIiwic2l6ZSI6NTAuMH0sIn5zb2x1cyI6eyJjb2xvciI6IiNCODRBNEEwMCIsImVsZW1lbnRzIjpbIlNsb3dkb3duIiwifiJdLCJ1c2VybmFtZSI6IiJ9LCJ+dmlld21vZGVsIjp7ImZvdiI6NTUuMCwieCI6MjUuMCwieSI6MC4wLCJ6IjotMTUuMH19XQ=="));
        l_pui_0.load(v120);
    end);
    if l_status_1 then
        common.add_notify("hvhpodguznik", "\a89F2CAFFsuccessfully loaded default settings");
    else
        common.add_notify("hvhpodguznik", "\aE0C152FF\239\129\177  error has been occurred: default config is not set or has invalid data");
    end;
end;
v13.in_jump = false;
v13.in_use = false;
v13.state = 1;
v13.conditions = function(v123)
    -- upvalues: v50 (ref), v22 (ref), v13 (ref), v76 (ref)
    local v124 = entity.get_local_player();
    local v125 = v50.state.duck(v124);
    local v126 = v50.state.move(v124);
    local v127 = v22.slowwalk:get();
    local v128 = not v50.state.ground(v124, v123);
    if v128 then
        v13.state = v125 and 8 or 7;
    elseif v126 then
        if v127 then
            v13.state = 4;
        elseif v125 then
            v13.state = 6;
        elseif not v125 or v127 then
            v13.state = 3;
        end;
    else
        v13.state = v125 and 5 or 2;
    end;
    if not v76.aa.builder[v13.state].enabled:get() then
        v13.state = 1;
    end;
    v13.in_jump = v128;
    v13.in_use = v76.aa.legit_aa:get() and v123.in_use;
end;
local v129 = false;
local v130 = bit.lshift(1, 5);
v13.legit_antiaim = function(v131)
    -- upvalues: v129 (ref), v76 (ref), v130 (ref)
    v129 = false;
    if v76.aa.legit_aa:get() then
        local v132 = bit.band(v131.buttons, v130) > 0.01;
        local v133 = entity.get_local_player();
        local v134 = v133:get_player_weapon();
        if v134 == nil then
            return;
        else
            local v135 = v134:get_weapon_index();
            if v135 == nil then
                return;
            else
                local v136 = v135 == 49;
                local v137 = v133.m_bInBombZone and v136;
                local v138 = entity.get_entities("CPlantedC4");
                local v139 = #v138 > 0;
                local v140 = 100;
                if v139 then
                    local v141 = v138[#v138]:get_origin();
                    v140 = v133:get_origin():dist(v141);
                end;
                if v140 < 62 and v133.m_iTeamNum == 3 then
                    return;
                else
                    local v142 = render.camera_angles();
                    local v143 = v133:get_eye_position();
                    local v144 = v143 + vector():angles(v142) * 8192;
                    local v145 = utils.trace_line(v143, v144, v133, 1174421515);
                    local l_v132_0 = v132;
                    if v145 and v145.fraction < 1 and v145.entity then
                        local v147 = v145.entity:get_classname();
                        l_v132_0 = v147 ~= "CWorld" and v147 ~= "CFuncBrush" and v147 ~= "CCSPlayer";
                    end;
                    if not l_v132_0 and not v137 then
                        v131.buttons = bit.band(v131.buttons, bit.bnot(v130));
                        v129 = true;
                    end;
                end;
            end;
        end;
    end;
end;
v13.leg_fucker = function(v148)
    -- upvalues: v76 (ref), v22 (ref)
    if v76.aa.leg_fucker:get() then
        v22.legmovement:override(v148.command_number % 3 == 0 and "Walking" or "Sliding");
    else
        v22.legmovement:override();
    end;
end;
v13.defensive = function()
    -- upvalues: v76 (ref), v13 (ref), v50 (ref), v22 (ref)
    local v149 = v76.aa.builder[v13.state];
    random_defensive = function()
        -- upvalues: v149 (ref)
        local v150 = v149.defensive.random:get();
        return utils.random_int(-v150, v150);
    end;
    local v151 = {
        Down = 89, 
        Up = -89, 
        ["Semi Down"] = 45, 
        ["Semi Up"] = -45, 
        Disabled = 0, 
        Random = v50.defensive.random_pitch()
    };
    local v152 = {
        Disabled = 0, 
        Sideways = v50.defensive.sideways() + random_defensive(), 
        Opposite = 180 + random_defensive(), 
        Spin = v50.defensive.spinbot(3500), 
        Random = utils.random_int(-180, 180), 
        ["3-Way"] = v50.defensive.threeway() + random_defensive(), 
        ["5-Way"] = v50.defensive.fiveway() + random_defensive()
    };
    rage.antiaim:override_hidden_pitch(v151[v149.defensive.pitch:get()]);
    rage.antiaim:override_hidden_yaw_offset(v152[v149.defensive.yaw:get()]);
    local v153 = entity.get_local_player();
    defensive_conditions = function()
        -- upvalues: v50 (ref), v153 (ref), v13 (ref), v76 (ref)
        local v154 = not v50.state.move(v153);
        local v155 = v50.state.move(v153);
        local v156 = v50.state.duck(v153);
        local l_in_jump_0 = v13.in_jump;
        local v158 = v13.in_jump and v50.state.duck(v153);
        if v13.safehead() then
            return v76.aa.break_lagcomp:get("Safe Head");
        elseif v154 then
            if v156 then
                return v76.aa.break_lagcomp:get("Crouch");
            else
                return v76.aa.break_lagcomp:get("Stand");
            end;
        elseif l_in_jump_0 then
            if v158 then
                return v76.aa.break_lagcomp:get("Air+Crouch");
            else
                return v76.aa.break_lagcomp:get("Air");
            end;
        elseif v155 then
            if v156 then
                return v76.aa.break_lagcomp:get("Crouch");
            else
                return v76.aa.break_lagcomp:get("Move");
            end;
        else
            return;
        end;
    end;
    if v149.defensive:get() or defensive_conditions() then
        v22.lag_options:override("Always On");
        v22.hide_options:override("Break LC");
    else
        v22.lag_options:override();
        v22.hide_options:override();
    end;
end;
local v159 = "should_swap";
local v160 = "swap_jitter";
local v161 = false;
v13[v160] = false;
v13[v159] = v161;
v13.manuals = function()
    -- upvalues: v76 (ref)
    return ({
        Right = 90, 
        Left = -90, 
        Disabled = 0, 
        Forward = 180
    })[v76.aa.manual_aa:get()];
end;
v13.setup = function(v162)
    -- upvalues: v76 (ref), v13 (ref), v22 (ref)
    local v163 = v76.aa.builder[v13.state];
    left_right = function()
        -- upvalues: v163 (ref), v13 (ref), v22 (ref)
        local v164 = v163.yaw_m:get() == "Delay Jitter" and v163.yaw_m.left:get() or v163.yaw.left:get();
        local v165 = v163.yaw_m:get() == "Delay Jitter" and v163.yaw_m.right:get() or v163.yaw.right:get();
        local l_tickcount_0 = globals.tickcount;
        if v163.yaw_m:get() == "Delay Jitter" then
            local v167 = v163.yaw_m.delay:get();
            if v167 == 1 then
                v167 = 2;
            end;
            if l_tickcount_0 % v167 == v167 - 1 then
                v13.should_swap = not v13.should_swap;
            end;
            v22.body_yaw.inverter:override(true);
        else
            if l_tickcount_0 % 2 == 1 then
                v13.should_swap = not v13.should_swap;
            end;
            v22.body_yaw.inverter:override();
        end;
        return v13.should_swap and v164 or v165;
    end;
    left_right_j = function()
        -- upvalues: v163 (ref), v13 (ref), v22 (ref)
        local v168 = v163.yaw_m.left_c:get();
        local v169 = v163.yaw_m.right_c:get();
        if globals.tickcount % 2 == 1 then
            v13.swap_jitter = not v13.swap_jitter;
        end;
        v22.yaw_mod:override("Center");
        return v13.swap_jitter and v168 or v169;
    end;
    if v162.in_use then
        v22.pitch:override("Disabled");
        v22.yaw_base:override(v76.aa.legit_aa.target:get() and "At Target" or "Local View");
        v22.yaw:override("Backward");
        v22.yaw_offset:override(-180);
        v22.yaw_mod:override("Disabled");
        v22.yaw_mod_offset:override(0);
        v22.body_yaw.enabled:override(true);
        v22.body_yaw.left:override(60);
        v22.body_yaw.right:override(60);
        v22.body_yaw.options:override(v76.aa.legit_aa.jitter:get() and {
            [1] = "Jitter"
        } or {
            [1] = ""
        });
        v22.body_yaw.freestand:override("Disabled");
        v22.yaw_hidden:override(false);
    elseif v76.aa.manual_aa:get() ~= "Disabled" then
        v22.pitch:override(v163.pitch:get());
        v22.yaw_base:override("Local View");
        v22.yaw:override("Backward");
        v22.yaw_offset:override(v13.manuals());
        v22.yaw_mod:override("Disabled");
        v22.yaw_mod_offset:override(0);
        v22.body_yaw.enabled:override(v163.body:get());
        v22.body_yaw.left:override(v163.body.left:get());
        v22.body_yaw.right:override(v163.body.right:get());
        v22.body_yaw.options:override({
            [1] = ""
        });
        v22.body_yaw.freestand:override("Disabled");
        v22.yaw_hidden:override(false);
    elseif v76.aa.safehead:get() and v13.safehead() then
        v22.pitch:override(v163.pitch:get());
        v22.yaw_base:override(v163.yaw.base:get());
        v22.yaw:override(v163.yaw:get());
        v22.yaw_offset:override(v13.manuals());
        v22.yaw_mod:override("Disabled");
        v22.yaw_mod_offset:override(0);
        v22.body_yaw.enabled:override(true);
        v22.body_yaw.left:override(0);
        v22.body_yaw.right:override(0);
        v22.body_yaw.options:override({
            [1] = ""
        });
        v22.body_yaw.freestand:override("Disabled");
        v22.yaw_hidden:override(not v76.aa.safehead.defensive:get());
    elseif not v162.in_use then
        v22.pitch:override(v163.pitch:get());
        v22.yaw_base:override(v163.yaw.base:get());
        v22.yaw:override(v163.yaw:get());
        v22.yaw_offset:override(left_right());
        v22.yaw_mod:override(v163.yaw_m:get() == "Delay Jitter" and "Disabled" or v163.yaw_m:get());
        v22.yaw_mod_offset:override(v163.yaw_m:get() == "L/R Center" and left_right_j() or v163.yaw_m.offset:get());
        v22.body_yaw.enabled:override(v163.body:get());
        v22.body_yaw.left:override(v163.body.left:get());
        v22.body_yaw.right:override(v163.body.right:get());
        v22.body_yaw.options:override(v163.yaw_m:get() == "Delay Jitter" and {
            [1] = ""
        } or v163.body.options:get());
        v22.body_yaw.freestand:override(v163.yaw_m:get() == "Delay Jitter" and "Disabled" or v163.body.freestanding:get());
        v22.yaw_hidden:override(v163.defensive:get());
    end;
    v22.avoid_backstab:override(v76.aa.avoid_backstab:get());
    v22.extended_angles.enabled:override(v76.aa.extended_angles:get());
    v22.extended_angles.pitch:override(v76.aa.extended_angles.pitch:get());
    v22.extended_angles.roll:override(v76.aa.extended_angles.roll:get());
    v13.conditions(v162);
    v13.legit_antiaim(v162);
    v13.leg_fucker(v162);
    v13.fakelag(v162);
    v13.defensive();
end;
events.createmove:set(v13.setup);
v13.safehead = function()
    -- upvalues: v76 (ref), v50 (ref), v22 (ref), v13 (ref)
    if not v76.aa.safehead:get() then
        return;
    else
        local _ = entity.get_local_player();
        local v171 = entity.get_threat(false);
        if not v171 then
            return;
        else
            local v172 = entity.get_local_player();
            local v173 = v172:get_player_weapon(false);
            if v173 == nil then
                return;
            else
                local v174 = v172:get_hitbox_position(0);
                local v175 = v171:get_eye_position();
                local v176 = math.floor(v174.z - v175.z);
                pos_difference = function()
                    -- upvalues: v50 (ref), v172 (ref), v176 (ref)
                    local v177 = not v50.state.move(v172) and not v50.state.duck(v172);
                    local v178 = v50.state.duck(v172) or v50.state.move(v172) and v50.state.duck(v172);
                    return v177 and v176 > 45, v178 and v176 > 25;
                end;
                local v179, v180 = pos_difference();
                local v181 = v179 and v76.aa.safehead.conditions:get("Stand") and not v22.fakeduck:get();
                local v182 = v180 and v76.aa.safehead.conditions:get("Crouch") and not v22.fakeduck:get();
                local v183 = v13.in_jump and v50.state.duck(v172) and v76.aa.safehead.conditions:get("Air+Crouch");
                local v184 = v13.in_jump and v173:get_classname() == "CKnife" and v76.aa.safehead.conditions:get("Air Knife");
                local v185 = v13.in_jump and v173:get_classname() == "CWeaponTaser" and v76.aa.safehead.conditions:get("Air Taser");
                return v181 or v182 or v183 or v184 or v185;
            end;
        end;
    end;
end;
v159 = 1;
v13.fakelag = function(v186)
    -- upvalues: v76 (ref), v50 (ref), v22 (ref), v159 (ref)
    if v76.aa.fluctuate_fakelag:get() then
        if v186.choked_commands == 0 then
            local v187 = 14;
            local v188 = v50.clamp(1, v187, v187);
            if not v76.aa.fluctuate_fakelag.fakeduck:get() and v22.fakeduck:get() then
                v159 = v187;
            elseif v159 < v187 then
                v159 = v187;
            else
                v159 = 1;
            end;
            v188 = v159;
            v22.fakelag_lim:override(v50.clamp(1, 14, v188));
        end;
    else
        v22.fakelag_lim:override();
    end;
end;
v13.animations = function()
    -- upvalues: v21 (ref), v76 (ref), v13 (ref), v22 (ref), v16 (ref), v50 (ref)
    local v189 = entity.get_local_player();
    local v190 = v21(v189:get_index());
    if v76.aa.animations:get("Force Falling") then
        v189.m_flPoseParameter[6] = 1;
    end;
    if v76.aa.animations:get("Landing Pitch") and v189:get_anim_state().landing and not v13.in_jump then
        v189.m_flPoseParameter[12] = 0.5;
    end;
    if v76.aa.animations:get("Sliding Walk") and v22.slowwalk:get() then
        v16(v190, 6).m_flWeight = 0;
    end;
    if v76.aa.leg_fucker:get() then
        local v191 = utils.random_int(1, 2);
        if v191 == 1 then
            v189.m_flPoseParameter[0] = 1;
        elseif v191 == 2 then
            v189.m_flPoseParameter[0] = 0.5;
        end;
    end;
    if v76.aa.animations:get("Ground Allah") and not v76.aa.leg_fucker:get() then
        v189.m_flPoseParameter[7] = 0;
        v22.legmovement:override("Walking");
    end;
    if v76.aa.animations:get("Air Allah (Haram)") and v13.in_jump then
        v16(v190, 6).m_flWeight = 1;
    end;
    if v76.aa.animations:get("Force Move Lean") and not v22.slowwalk:get() and v50.state.move(v189) then
        v16(v190, 12).m_flWeight = v76.aa.ml_amt:get() / 100;
    end;
end;
events.post_update_clientside_animation:set(v13.animations);
v160 = {
    y = 0, 
    x = 0, 
    alpha = {
        [""] = 0
    }
};
anti_aim_states = function()
    -- upvalues: v50 (ref), v22 (ref), v13 (ref)
    local v192 = entity.get_local_player();
    if not v192:is_alive() then
        return;
    else
        local v193 = v50.state.duck(v192) or v22.fakeduck:get();
        local v194 = v50.state.move(v192);
        local v195 = v22.slowwalk:get();
        if v13.in_use then
            return "IN USE";
        elseif v13.in_jump then
            return v193 and "AEROBIC+" or "AEROBIC";
        elseif v194 then
            if v195 then
                return "SLOW WALK";
            else
                return v193 and "CROUCHING" or "RUNNING";
            end;
        else
            return v193 and "CROUCHING" or "STANDING";
        end;
    end;
end;
centered_indicators = function()
    -- upvalues: v76 (ref), v50 (ref), v22 (ref), v160 (ref)
    if not v76.settings.centered:get() then
        return;
    elseif not globals.is_in_game then
        return;
    else
        local v196 = entity.get_local_player();
        if not v196:is_alive() then
            return;
        else
            local v197 = render.screen_size().x / 2;
            local v198 = render.screen_size().y / 2;
            if v76.settings.centered.damage:get() and v50.binds.damage() then
                render.text(1, vector(v197 + 20, v198 - 10), color(), "c", v22.mindamage:get());
            end;
            local l_frametime_0 = globals.frametime;
            local v200 = v50.clamp(math.floor(math.sin(globals.realtime * 5) * 126.5 + 127.5) or 255, 35, 255);
            local v201 = v76.settings.centered.color:get();
            local v202 = v76.settings.centered.kb_color:get();
            local v203 = string.sub(color(v201.r, v201.g, v201.b, v201.a * (v200 / 255)):to_hex(), 0, 8);
            local v204 = {
                [1] = {
                    "DT", 
                    v22.double_tap:get()
                }, 
                [2] = {
                    [1] = "HIDE", 
                    [2] = v22.hide_shots:get() and not v22.double_tap:get()
                }, 
                [3] = {
                    "DUCK", 
                    v22.fakeduck:get()
                }, 
                [4] = {
                    "SAFE", 
                    v50.binds.safepoints()
                }, 
                [5] = {
                    "BODY", 
                    v50.binds.bodyaim()
                }, 
                [6] = {
                    "DMG", 
                    v50.binds.damage()
                }
            };
            local v205 = v196.m_bIsScoped and 39 or 0;
            v160.x = v50.lerp(v160.x, v205, l_frametime_0 * 20);
            v205 = math.floor(v160.x);
            local v206 = string.format("HVHPODGUZNIK \a%s%s", v203, string.upper(v50.build));
            render.text(2, vector(v197 + v205, v198 + 25), color(), "c", v206);
            render.text(2, vector(v197 + v205, v198 + 34), v202, "c", anti_aim_states());
            local v207 = 0;
            for _, v209 in pairs(v204) do
                if v160.alpha[v209[1]] == nil then
                    v160.alpha[v209[1]] = 0;
                end;
                v160.alpha[v209[1]] = v50.lerp(v160.alpha[v209[1]], v209[2] and 255 or 0, l_frametime_0 * 15);
                local v210 = math.floor(v160.alpha[v209[1]]);
                local v211 = color();
                if v209[1] == "DT" then
                    v211 = rage.exploit:get() == 1 and color(v202.r, v202.g, v202.b, v202.a * (v210 / 255)) or color(255, 11, 11, v202.a * (v210 / 255));
                else
                    v211 = color(v202.r, v202.g, v202.b, v202.a * (v210 / 255));
                end;
                render.text(2, vector(v197 + v205, v198 + 43 + v207), v211, "c", v209[1]);
                v207 = math.floor(v207 + 9 * v210 / 255);
            end;
            anti_aim_states();
            return;
        end;
    end;
end;
events.render:set(centered_indicators);
drag_element = function(v212, v213, v214)
    -- upvalues: v56 (ref), v50 (ref)
    return (function()
        -- upvalues: v56 (ref), v50 (ref)
        local v215 = {};
        local v216 = nil;
        local v217 = nil;
        local v218 = nil;
        local v219 = nil;
        local v220 = nil;
        local v221 = nil;
        local _ = nil;
        local v223 = nil;
        local v224 = nil;
        local v225 = nil;
        local v226 = nil;
        local v227 = {};
        local v228 = {};
        local v240 = {
            __index = {
                drag = function(v229, ...)
                    -- upvalues: v215 (ref)
                    local v230, v231 = v229:get();
                    local v232, v233 = v215.drag(v230, v231, ...);
                    if v230 ~= v232 or v231 ~= v233 then
                        v229:set(v232, v233);
                    end;
                    return v232, v233;
                end, 
                set = function(v234, v235, v236)
                    local v237 = render.screen_size();
                    v234.x_reference:set(v235 / v237.x * v234.res);
                    v234.y_reference:set(v236 / v237.y * v234.res);
                end, 
                get = function(v238)
                    local v239 = render.screen_size();
                    return v238.x_reference:get() / v238.res * v239.x, v238.y_reference:get() / v238.res * v239.y;
                end
            }
        };
        v215.new = function(v241, v242, v243, v244)
            -- upvalues: v56 (ref), v240 (ref)
            if not v244 then
                v244 = 10000;
            end;
            local v245 = render.screen_size();
            local v246 = v56:slider(v241 .. " x", 0, v244, v242 / v245.x * v244);
            local v247 = v56:slider(v241 .. " y", 0, v244, v243 / v245.y * v244);
            v246:visibility(false);
            v247:visibility(false);
            return setmetatable({
                name = v241, 
                x_reference = v246, 
                y_reference = v247, 
                res = v244
            }, v240);
        end;
        v215.drag = function(v248, v249, v250, v251, _, v253, _)
            -- upvalues: v216 (ref), v217 (ref), v50 (ref), v218 (ref), v219 (ref), v227 (ref), v221 (ref), v220 (ref), v224 (ref), v223 (ref), v226 (ref), v225 (ref), v228 (ref)
            if globals.framecount ~= v216 then
                v217 = v50.is_opened();
                local l_x_0 = v227.x;
                v219 = v227.y;
                v218 = l_x_0;
                v227 = ui.get_mouse_position();
                v221 = v220;
                v220 = common.is_button_down(1) == true;
                v224 = v223;
                v223 = {};
                v226 = v225;
                v225 = false;
                v228 = render.screen_size();
            end;
            if v217 and v221 ~= nil and (not v221 or v226) and v220 and v248 < v218 and v249 < v219 and v218 < v248 + v250 and v219 < v249 + v251 then
                v225 = true;
                local v256 = v248 + v227.x - v218;
                v249 = v249 + v227.y - v219;
                v248 = v256;
                if not v253 then
                    v248 = math.max(0, math.min(v228.x - v250, v248));
                    v249 = math.max(0, math.min(v228.y - v251, v249));
                end;
            end;
            table.insert(v223, {
                [1] = v248, 
                [2] = v249, 
                [3] = v250, 
                [4] = v251
            });
            return v248, v249, v250, v251;
        end;
        return v215;
    end)().new(v212, v213, v214);
end;
v161 = drag_element("keybinds_window", 50, render.screen_size().y / 2);
local v257 = drag_element("spectators_window", 50, render.screen_size().y / 2.3);
local v258 = {
    w = 0, 
    w_alpha = 0, 
    alpha = {
        [""] = 0
    }
};
local v259 = 0;
upper_to_lower = function(v260)
    local v261 = string.sub(v260, 2, #v260);
    return string.sub(v260, 1, 1):upper() .. v261:lower();
end;
get_spectators = function()
    local v262 = {};
    local v263, v264 = entity.get_local_player();
    if v263 ~= nil then
        if v263.m_hObserverTarget then
            v264 = v263.m_hObserverTarget;
        else
            v264 = v263;
        end;
        local v265 = entity.get_players(false, false);
        if v265 ~= nil then
            for _, v267 in pairs(v265) do
                local l_m_hObserverTarget_0 = v267.m_hObserverTarget;
                if l_m_hObserverTarget_0 and l_m_hObserverTarget_0 == v264 then
                    table.insert(v262, v267);
                end;
            end;
        end;
    end;
    return v262;
end;
create_window = function(v269, v270, v271, v272, v273, v274, v275)
    -- upvalues: v76 (ref)
    if not v275 then
        v275 = 255;
    end;
    if not v273 then
        v273 = false;
    end;
    if not v274 then
        v274 = "";
    end;
    local v276 = v76.settings.solus.color:get();
    render.rect(vector(v269, v270), vector(v269 + v271, v270 + v272), color(0, 0, 0, v275 / 4));
    render.rect(vector(v269, v270), vector(v269 + v271, v270 + 2), color(v276.r, v276.g, v276.b, v276.a * v275 / 255));
    if v273 then
        local v277 = render.measure_text(1, nil, v274);
        render.text(1, vector(v269 + 1 + v271 / 2, v270 + v277.y - 4), color(255, 255, 255, v275), "c", v274);
    end;
end;
setup_solus = function()
    -- upvalues: v76 (ref), v161 (ref), v258 (ref), v50 (ref), v257 (ref), v259 (ref)
    if not v76.settings.solus:get() then
        return;
    else
        local l_frametime_1 = globals.frametime;
        if v76.settings.solus.elements:get("Watermark") then
            local v279 = {
                w = 0, 
                h = 0, 
                y = 0, 
                x = 0
            };
            local l_x_1 = render.screen_size().x;
            v279.y = 0;
            v279.x = l_x_1;
            l_x_1 = {
                y = 10, 
                x = 10
            };
            v279.x = v279.x - l_x_1.x;
            v279.y = v279.y + l_x_1.y;
            local v281 = v76.settings.solus.username:get() == "" and common.get_username() or v76.settings.solus.username:get();
            local v282 = "";
            if globals.is_in_game then
                v282 = string.format("| delay: %dms |", math.floor(utils.net_channel().avg_latency[1] * 1000));
            else
                v282 = "|";
            end;
            local v283 = string.format("hvhpodguznik | %s %s %s", v281, v282, common.get_date("%H:%M:%S"));
            local v284 = render.measure_text(1, "", v283);
            v279.x = v279.x - v284.x;
            v279.w = v284.x;
            v279.h = 16;
            create_window(v279.x - 10, v279.y, 20 + v279.w - 5, 20);
            render.text(1, vector(v279.x - 2, 14), color(255, 255, 255, 255), nil, v283);
        end;
        if v76.settings.solus.elements:get("Keybinds") then
            local v285, v286 = v161:get();
            local v287 = ui.get_binds();
            local v288 = 0;
            local v289 = 0;
            local v290 = false;
            for v291 = 1, #v287 do
                local v292 = upper_to_lower(v287[v291].name);
                local v293 = {
                    [1] = "[holding]", 
                    [2] = "[toggled]", 
                    ["nil"] = "[?]"
                };
                local _ = v287[v291].value;
                local l_active_0 = v287[v291].active;
                local v296 = render.measure_text(1, nil, v292).x - 40;
                if l_active_0 then
                    v290 = true;
                    if v289 < v296 and v296 then
                        v289 = v296;
                    end;
                end;
                if v258.alpha[v292] == nil then
                    v258.alpha[v292] = 0;
                end;
                v258.alpha[v292] = math.clamp(v258.alpha[v292] + (l_active_0 and l_frametime_1 * 5 or -l_frametime_1 * 5), 0, 1);
                local v297 = v258.alpha[v292];
                render.text(1, vector(v285 + 3, v286 + 20 + v288), color(255, 255, 255, v297 * 255), nil, v292);
                render.text(1, vector(v285 - 1 + v258.w - render.measure_text(1, nil, v293[v287[v291].mode]).x, v286 + 20 + v288), color(255, 255, 255, v297 * 255), nil, string.format("%s", v293[v287[v291].mode]));
                v288 = v288 + 15 * v297;
            end;
            v258.w = v50.lerp(v258.w, 120 + v289, l_frametime_1 * 15);
            v258.w_alpha = v50.lerp(v258.w_alpha, (not not v50.is_opened() or v290) and 1 or 0, l_frametime_1 * 15);
            create_window(v285, v286, v258.w, 20, true, "keybinds", v258.w_alpha * 255);
            v161:drag(math.floor(v258.w), 20);
        end;
        if v76.settings.solus.elements:get("Spectators") then
            local v298, v299 = v257:get();
            local v300 = 0;
            local v301 = get_spectators();
            v259 = v50.lerp(v259, (not not v50.is_opened() or #v301 > 0) and 1 or 0, l_frametime_1 * 15);
            for v302 = 1, #v301 do
                if not globals.is_in_game then
                    return;
                else
                    local v303 = v301[v302]:get_name();
                    local v304 = string.len(v303) > 19 and string.sub(v303, 0, 19) .. ".." or v303;
                    local v305 = v301[v302]:get_steam_avatar();
                    render.text(1, vector(v298 + 20, v299 + 20 + v300), color(255, 255, 255, v259 * 255), nil, v304);
                    render.texture(v305, vector(v298 + 3, v299 + 20 + v300), vector(12, 12), color(255, 255, 255, v259 * 255), "f", 4);
                    v300 = v300 + 15;
                end;
            end;
            create_window(v298, v299, 120, 20, true, "spectators", v259 * 255);
            v257:drag(120, 20);
        end;
        return;
    end;
end;
events.render:set(setup_solus);
local v306 = 0;
local v307 = 0;
local v308 = 0;
is_bounded = function(v309, v310, v311, v312)
    local v313 = ui.get_mouse_position();
    return v309 <= v313.x and v313.x <= v311 and v310 <= v313.y and v313.y <= v312;
end;
local v314 = l_smoothy_0.new(0);
local v330 = l_system_0.register({
    [1] = v76.velocityind_x, 
    [2] = v76.velocityind_y
}, vector(220, 25), "velocity indicator", function(v315)
    -- upvalues: v76 (ref), v314 (ref), v50 (ref), v306 (ref), v307 (ref), v308 (ref)
    if not v76.settings.solus.elements:get("Slowdown") then
        return;
    else
        local v316 = v76.settings.solus.color:get();
        if not v76.settings.solus:get() then
            return;
        else
            local l_x_2 = v315.position.x;
            local l_y_0 = v315.position.y;
            local v319 = globals.tickcount % 100;
            local v320 = v314(0.025, v319);
            local v321 = globals.is_in_game and entity.get_local_player():is_alive() and entity.get_local_player().m_flVelocityModifier or 1;
            if v50.is_opened() then
                v321 = v320 / 100;
            end;
            local v322 = is_bounded(l_x_2, l_y_0, l_x_2 + 160, l_y_0 + 60);
            local v323 = v322 and common.is_button_down(1);
            local v324 = render.screen_size().x / 2;
            local _ = render.screen_size().y / 2;
            if v322 and common.is_button_down(2) then
                v315.position.x = v324 - 110;
            end;
            v306 = v50.lerp_priv(globals.frametime * 10, v306, v50.is_opened() and 1 or v321 == 1 and 0 or 1);
            local l_lerp_priv_0 = v50.lerp_priv;
            local v327 = globals.frametime * 10;
            local l_v307_0 = v307;
            local v329;
            if v50.is_opened() then
                v329 = v323 and 0.4 or 1;
            else
                v329 = 0;
            end;
            v307 = l_lerp_priv_0(v327, l_v307_0, v329);
            l_lerp_priv_0 = v50.lerp_priv;
            v327 = globals.frametime * 10;
            l_v307_0 = v308;
            if v50.is_opened() then
                v329 = v322 and 1 or 0;
            else
                v329 = 0;
            end;
            v308 = l_lerp_priv_0(v327, l_v307_0, v329);
            l_lerp_priv_0 = math.floor(v306 * 255);
            v327 = math.floor(v307 * 255);
            l_v307_0 = math.floor(v308 * 255);
            render.text(1, vector(l_x_2 + 62, l_y_0 + 5), color(255, 255, 255, v323 and v327 or l_lerp_priv_0), nil, string.format("Slowed down %s%s", 100 - math.floor(v321 * 100), "%"));
            render.rect(vector(l_x_2 + 20, l_y_0 + 20), vector(l_x_2 + 200, l_y_0 + 23), color(11, 11, 11, v323 and v327 - 50 or l_lerp_priv_0 - 150), 4);
            render.rect(vector(l_x_2 + 20, l_y_0 + 20), vector(l_x_2 + (200 - math.floor(v321 * 200)), l_y_0 + 23), color(v316.r, v316.g, v316.b, v323 and v327 or l_lerp_priv_0), 4);
            render.shadow(vector(l_x_2 + 20, l_y_0 + 20), vector(l_x_2 + 200, l_y_0 + 23), color(v316.r, v316.g, v316.b, v323 and v327 or l_lerp_priv_0), 22, 0, 4);
            render.text(1, vector(l_x_2 + 55, l_y_0 + 25), color(255, 255, 255, l_v307_0), nil, "\239\163\140 Press M2 to center.");
            return;
        end;
    end;
end);
handle_slowdown = function()
    -- upvalues: v76 (ref), v330 (ref)
    v76.velocityind_x:visibility(false);
    v76.velocityind_y:visibility(false);
    v330:update();
end;
events.render:set(handle_slowdown);
local v331 = render.load_font("Calibri", vector(24, 24, 0), "ba");
local v332 = render.load_image_from_file("materials/panorama/images/icons/ui/bomb_c4.svg", vector(32, 32));
create_indicator = function(v333, v334, v335, v336, v337, v338, v339, v340, v341)
    -- upvalues: v331 (ref), v332 (ref)
    if not v333 then
        v333 = color(201, 201, 201, 255);
    end;
    if not v334 then
        v334 = "";
    end;
    if not v336 then
        v336 = false;
    end;
    if not v339 then
        v339 = false;
    end;
    if not v340 then
        v340 = color(201, 201, 201, 255);
    end;
    if not v337 then
        v337 = color(255, 255, 255, 255);
    end;
    if not v338 then
        v338 = 1;
    end;
    if not v341 then
        v341 = false;
    end;
    local _ = render.screen_size().x;
    local l_y_1 = render.screen_size().y;
    local l_x_4 = render.measure_text(v331, "", v334).x;
    if v339 then
        local l_x_5 = render.measure_text(v331, "", (v341 and "                    " or "          ") .. v334).x;
        render.gradient(vector(13, l_y_1 - 350 - v335 * 43), vector(13 + l_x_5 / 2, l_y_1 - 345 - v335 * 43 + 28), color(0, 0, 0, 0), color(0, 0, 0, 60), color(0, 0, 0, 0), color(0, 0, 0, 60), 0);
        render.gradient(vector(13 + l_x_5, l_y_1 - 350 - v335 * 43), vector(13 + l_x_5 / 2, l_y_1 - 345 - v335 * 43 + 28), color(0, 0, 0, 0), color(0, 0, 0, 60), color(0, 0, 0, 0), color(0, 0, 0, 60), 0);
        render.text(v331, vector(57, l_y_1 - 343 - v335 * 43), color(0, 0, 0, 150), "", v334);
        render.text(v331, vector(56, l_y_1 - 344 - v335 * 43), v333, "", v334);
    else
        render.gradient(vector(13, l_y_1 - 350 - v335 * 43), vector(13 + l_x_4 / 2, l_y_1 - 345 - v335 * 43 + 28), color(0, 0, 0, 0), color(0, 0, 0, 60), color(0, 0, 0, 0), color(0, 0, 0, 60), 0);
        render.gradient(vector(13 + l_x_4, l_y_1 - 350 - v335 * 43), vector(13 + l_x_4 / 2, l_y_1 - 345 - v335 * 43 + 28), color(0, 0, 0, 0), color(0, 0, 0, 60), color(0, 0, 0, 0), color(0, 0, 0, 60), 0);
        render.text(v331, vector(20, l_y_1 - 343 - v335 * 43), color(0, 0, 0, 150), "", v334);
        render.text(v331, vector(19, l_y_1 - 344 - v335 * 43), v333, "", v334);
    end;
    if v336 then
        render.circle_outline(vector(70 + l_x_4, l_y_1 - 334 - v335 * 43), color(15, 15, 15, 150), 9.5, 0, 1, 5);
        render.circle_outline(vector(70 + l_x_4, l_y_1 - 334 - v335 * 43), v337, 8.5, 0, v338, 3);
    end;
    if v339 then
        render.texture(v332, vector(20, l_y_1 - 350 - v335 * 43), v340, vector(32, 32));
    end;
end;
spike_color = function()
    -- upvalues: v22 (ref)
    if not entity.get_local_player():is_alive() then
        return;
    else
        local l_m_iPing_0 = entity.get_local_player():get_resource().m_iPing;
        local v347 = math.abs(l_m_iPing_0 % 360) / (v22.latency:get() / 4);
        if v347 > 1 then
            v347 = 1;
        end;
        local v348 = {
            r = 132 * v347 + 255 * (1 - v347), 
            g = 196 * v347 + 255 * (1 - v347), 
            b = 20 * v347 + 255 * (1 - v347)
        };
        return v348.r, v348.g, v348.b;
    end;
end;
local v349 = 0;
local v350 = 0;
local v351 = 0;
local v352 = 0;
local v353 = 0;
local v354 = 0;
setup_choked_commands = function(v355)
    -- upvalues: v349 (ref), v354 (ref), v353 (ref), v352 (ref), v351 (ref), v350 (ref)
    if v355.choked_commands < v349 then
        v354 = v353;
        v353 = v352;
        v352 = v351;
        v351 = v350;
        v350 = v349;
    end;
    v349 = v355.choked_commands;
end;
events.createmove:set(setup_choked_commands);
local v356 = false;
local _ = false;
local v358 = 0;
local v359 = 0;
local v360 = "";
local v361 = "";
local v362 = nil;
local _ = 3.125;
local v364 = 0;
local v365 = false;
local _ = 0;
local _ = 0;
local _ = 0;
reset_bomb = function(v369)
    -- upvalues: v359 (ref), v358 (ref), v356 (ref)
    v359 = 0;
    v358 = 0;
    v356 = false;
    if not v369 then
        v369 = false;
    end;
end;
local v370 = 0;
local v371 = 0;
gamesense = function()
    -- upvalues: v371 (ref), v370 (ref), v76 (ref), v350 (ref), v351 (ref), v352 (ref), v353 (ref), v354 (ref), v22 (ref), v50 (ref), v359 (ref), v358 (ref), v356 (ref), v362 (ref), v361 (ref), v364 (ref)
    local v372 = v371 > 0 and v370 > 0 and v371 / v370 * 100 or 0;
    local _ = v370 - v371;
    local _ = render.screen_size().x;
    local l_y_2 = render.screen_size().y;
    local l_elements_0 = v76.settings.gamesense.elements;
    local v377 = 0;
    if not globals.is_in_game then
        return;
    else
        if entity.get_local_player():is_alive() then
            local _ = entity.get_local_player();
            local v379 = {
                [1] = {
                    string.format("%i-%i-%i-%i-%i", v350, v351, v352, v353, v354), 
                    l_elements_0:get("Fake Lag")
                }, 
                [2] = {
                    string.format("%s%s", math.floor(v372), "%"), 
                    l_elements_0:get("Aimbot Stats")
                }, 
                [3] = {
                    [1] = "PING", 
                    [2] = l_elements_0:get("Fake Latency") and v22.latency:get() > 0
                }, 
                [4] = {
                    [1] = "DT", 
                    [2] = l_elements_0:get("Double Tap") and v22.double_tap:get() and not v22.fakeduck:get()
                }, 
                [5] = {
                    [1] = "OSAA", 
                    [2] = l_elements_0:get("Double Tap") and v22.hide_shots:get() and not v22.double_tap:get() and not v22.fakeduck:get()
                }, 
                [6] = {
                    [1] = "DUCK", 
                    [2] = l_elements_0:get("Double Tap") and v22.fakeduck:get()
                }, 
                [7] = {
                    [1] = "SAFE", 
                    [2] = l_elements_0:get("Safe Points") and v50.binds.safepoints()
                }, 
                [8] = {
                    [1] = "BODY", 
                    [2] = l_elements_0:get("Force Body") and v50.binds.bodyaim()
                }, 
                [9] = {
                    [1] = "MD", 
                    [2] = l_elements_0:get("Min. Damage") and v50.binds.damage()
                }, 
                [10] = {
                    [1] = "FS", 
                    [2] = l_elements_0:get("Freestanding") and v22.freestanding.enabled:get() or v22.freestanding.enabled:get_override()
                }, 
                [11] = {
                    [1] = "DA", 
                    [2] = l_elements_0:get("Dormant Aimbot") and v22.dormant_aimbot:get()
                }
            };
            local v380, v381, v382 = spike_color();
            local v383 = color();
            for _, v385 in pairs(v379) do
                if v385[1] == "PING" then
                    v383 = color(v380, v381, v382, 255);
                elseif v385[1] == "DT" then
                    if rage.exploit:get() ~= 1 then
                        v383 = color(255, 0, 50, 255);
                    else
                        v383 = color(201, 201, 201, 255);
                    end;
                else
                    v383 = color(201, 201, 201, 255);
                end;
                if v385[2] then
                    create_indicator(v383, v385[1], v377);
                    v377 = v377 + 1;
                end;
            end;
        end;
        if l_elements_0:get("Bomb Info") then
            local v386 = entity.get_local_player();
            v359 = 3.3 - (3.3 + v358 - globals.curtime);
            if v359 > 3.3 then
                v359 = 3.3;
            end;
            if v356 then
                create_indicator(color(230, 228, 128, 255), v362, v377, true, color(201, 201, 201, 255), v359 / 3.125, true, color(230, 228, 128, 255));
                v377 = v377 + 1;
            end;
            local v387 = nil;
            v387 = entity.get_entities(129, false)[1];
            if v387 then
                v361 = v387.m_nBombSite == 0 and "A - " or "B - ";
                CalculatateBombDist = function(v388, v389)
                    local v390 = {
                        [1] = v388.x - v389.x, 
                        [2] = v388.y - v389.y, 
                        [3] = v388.z - v389.z
                    };
                    return math.sqrt(v390[1] * v390[1] + v390[2] * v390[2] + v390[3] * v390[3]);
                end;
                local l_m_ArmorValue_0 = v386.m_ArmorValue;
                local l_m_iHealth_0 = v386.m_iHealth;
                local l_m_vecOrigin_0 = v387.m_vecOrigin;
                local l_m_vecOrigin_1 = v386.m_vecOrigin;
                local v395 = v387.m_flC4Blow - globals.curtime;
                local l_m_flDefuseLength_0 = v387.m_flDefuseLength;
                local l_m_hBombDefuser_0 = v387.m_hBombDefuser;
                local l_m_bBombDefused_0 = v387.m_bBombDefused;
                v364 = l_m_hBombDefuser_0 and (v387.m_flDefuseCountDown - globals.curtime) / 1 or -1;
                local v399 = (CalculatateBombDist(l_m_vecOrigin_0, l_m_vecOrigin_1) - 75.68) / 789.2;
                local v400 = 450.7 * math.exp(-v399 * v399);
                local v401 = nil;
                local v402 = false;
                if l_m_ArmorValue_0 > 0 then
                    local v403 = v400 * 0.5;
                    local v404 = (v400 - v403) * 0.5;
                    if l_m_ArmorValue_0 < v404 then
                        l_m_ArmorValue_0 = l_m_ArmorValue_0 * 2;
                        v403 = v400 - v404;
                    end;
                    v400 = v403;
                end;
                v401 = math.ceil(v400) - 1;
                if l_m_iHealth_0 <= v401 then
                    v402 = true;
                end;
                local l_v395_0 = v395;
                if l_v395_0 > 0.01 and not l_m_bBombDefused_0 then
                    if v364 >= 0.01 and v364 ~= 0 then
                        if v364 <= l_v395_0 then
                            render.rect(vector(0, 0), vector(15, l_y_2), color(38, 30, 25, 200));
                            render.rect(vector(0, l_y_2 - v364 * l_y_2 / l_m_flDefuseLength_0), vector(15, l_y_2), color(21, 137, 13, 255), 0, true);
                        else
                            render.rect(vector(0, 0), vector(15, l_y_2), color(38, 30, 25, 200));
                            render.rect(vector(0, l_y_2 - v364 * l_y_2 / l_m_flDefuseLength_0), vector(15, l_y_2), color(215, 0, 5, 255), 0, true);
                        end;
                    end;
                    if l_v395_0 >= 0.01 and l_v395_0 ~= 0 then
                        create_indicator(color(201, 201, 201, 255), string.format("%s%2.1fs", v361, l_v395_0), v377, false, color(201, 201, 201, 255), 0, true, color(201, 201, 201, 255));
                        v377 = v377 + 1;
                    end;
                    if v386:is_alive() then
                        if v402 then
                            create_indicator(color(255, 0, 50, 255), "FATAL", v377);
                            v377 = v377 + 1;
                            return "FATAL";
                        elseif v401 > 1 then
                            create_indicator(color(230, 228, 128, 255), string.format("-%i HP", tostring(v401)), v377);
                            v377 = v377 + 1;
                        end;
                    end;
                end;
            end;
        end;
        return;
    end;
end;
events.render:set(gamesense);
events.aim_ack:set(function(v406)
    -- upvalues: v76 (ref), v371 (ref), v370 (ref)
    if v76.settings.gamesense.elements:get("Aimbot Stats") then
        if v406.state == nil then
            v371 = v371 + 1;
        end;
        if v406.state ~= "unregistered shot" or v406.state ~= "player death" or v406.state ~= "death" then
            v370 = v370 + 1;
        end;
    end;
end);
events.bomb_beginplant:set(function(v407)
    -- upvalues: v358 (ref), v362 (ref), v360 (ref), v356 (ref)
    v358 = globals.curtime;
    local v408 = entity.get_player_resource();
    if not v408 then
        return;
    else
        local l_m_bombsiteCenterA_0 = v408.m_bombsiteCenterA;
        local l_m_bombsiteCenterB_0 = v408.m_bombsiteCenterB;
        local v411 = entity.get(v407.site);
        if not v411 then
            return;
        else
            local v412 = v411.m_vecMins:lerp(v411.m_vecMaxs, 0.5);
            v362 = v412:distsqr(l_m_bombsiteCenterA_0) < v412:distsqr(l_m_bombsiteCenterB_0) and "A" or "B";
            v360 = v362;
            v356 = true;
            return;
        end;
    end;
end);
events.bomb_abortplant:set(reset_bomb);
events.round_start:set(function(_)
    -- upvalues: v365 (ref)
    reset_bomb();
    v365 = false;
end);
events.bomb_abortdefuse:set(function(_)
    -- upvalues: v365 (ref)
    v365 = false;
end);
events.bomb_begindefuse:set(function(_)
    -- upvalues: v365 (ref)
    v365 = true;
end);
events.bomb_defused:set(function(_)
    reset_bomb();
end);
events.bomb_planted:set(function(v417)
    -- upvalues: v362 (ref), v360 (ref)
    reset_bomb(true);
    local v418 = entity.get_player_resource();
    if not v418 then
        return;
    else
        local l_m_bombsiteCenterA_1 = v418.m_bombsiteCenterA;
        local l_m_bombsiteCenterB_1 = v418.m_bombsiteCenterB;
        local v421 = entity.get(v417.site);
        if not v421 then
            return;
        else
            local v422 = v421.m_vecMins:lerp(v421.m_vecMaxs, 0.5);
            v362 = v422:distsqr(l_m_bombsiteCenterA_1) < v422:distsqr(l_m_bombsiteCenterB_1) and "A" or "B";
            v360 = v362;
            return;
        end;
    end;
end);
events.bomb_exploded:set(function(_)
    -- upvalues: v365 (ref)
    reset_bomb();
    v365 = false;
end);
antiaim_arrows = function()
    -- upvalues: v76 (ref), v13 (ref)
    if not v76.settings.aa_arrows:get() then
        return;
    elseif not globals.is_in_game then
        return;
    else
        local v424 = entity.get_local_player();
        if not v424:is_alive() then
            return;
        else
            local v425 = v424.m_flPoseParameter[11] * 120 - 60;
            if globals.choked_commands == 0 then
                aainverted = v425 > 0;
            end;
            local v426 = render.screen_size().x / 2;
            local v427 = render.screen_size().y / 2;
            local v428 = v13.manuals() == 90;
            local v429 = v13.manuals() == -90;
            local v430 = v76.settings.aa_arrows.color:get();
            local v431 = v76.settings.aa_arrows.color2:get();
            render.poly(color(v428 and v430.r or 35, v428 and v430.g or 35, v428 and v430.b or 35, v428 and v430.a or 150), vector(v426 + 55, v427 + 2), vector(v426 + 42, v427 - 7), vector(v426 + 42, v427 + 11));
            render.poly(color(v429 and v430.r or 35, v429 and v430.g or 35, v429 and v430.b or 35, v429 and v430.a or 150), vector(v426 - 55, v427 + 2), vector(v426 - 42, v427 - 7), vector(v426 - 42, v427 + 11));
            render.rect(vector(v426 + 38, v427 - 7), vector(v426 + 38, v427 - 7 + 18), color(aainverted and v431.r or 35, aainverted and v431.g or 35, aainverted and v431.b or 35, aainverted and v431.a or 150));
            render.rect(vector(v426 - 40, v427 - 7), vector(v426 - 40, v427 - 7 + 18), color(not aainverted and v431.r or 35, not aainverted and v431.g or 35, not aainverted and v431.b or 35, not aainverted and v431.a or 150));
            return;
        end;
    end;
end;
events.render:set(antiaim_arrows);
local v432 = 0;
local v433 = 0;
local v434 = 0;
local v435 = 0;
local v436 = 0;
better_scope_overlay = function()
    -- upvalues: v76 (ref), v22 (ref), v432 (ref), v50 (ref), v433 (ref), v434 (ref), v435 (ref), v436 (ref)
    if not globals.is_in_game then
        return;
    elseif v76.settings.scope_overlay:get() then
        v22.remove_scope:override("Remove All");
        local v437 = entity.get_local_player();
        if not v437:is_alive() then
            return;
        else
            v432 = v50.lerp(v432, v437.m_bIsScoped and 1 or 0, 15 * globals.frametime);
            local v438 = v76.settings.scope_overlay.gap:get() * v432;
            local v439 = v76.settings.scope_overlay.size:get() * v432;
            local v440 = v76.settings.scope_overlay.line:get();
            local v441 = v76.settings.scope_overlay.fade:get();
            v433 = v50.lerp(v433, v76.settings.scope_overlay.exclude:get("Left") and 0 or 1, 15 * globals.frametime);
            v434 = v50.lerp(v434, v76.settings.scope_overlay.exclude:get("Right") and 0 or 1, 15 * globals.frametime);
            v435 = v50.lerp(v435, v76.settings.scope_overlay.exclude:get("Bottom") and 0 or 1, 15 * globals.frametime);
            v436 = v50.lerp(v436, v76.settings.scope_overlay.exclude:get("Top") and 0 or 1, 15 * globals.frametime);
            local v442 = 1;
            v440.a = v440.a * v432;
            v441.a = v441.a * v432;
            local v443 = render.screen_size().x / 2;
            local v444 = render.screen_size().y / 2;
            local l_r_0 = v440.r;
            local l_g_0 = v440.g;
            local l_b_0 = v440.b;
            local l_a_0 = v440.a;
            local l_r_1 = v441.r;
            local l_g_1 = v441.g;
            local l_b_1 = v441.b;
            local l_a_1 = v441.a;
            render.gradient(vector(v443 - v438, v444), vector(v443 - v439, v444 + v442), color(l_r_0, l_g_0, l_b_0, l_a_0 * v433), color(l_r_1, l_g_1, l_b_1, l_a_1 * v433), color(l_r_0, l_g_0, l_b_0, l_a_0 * v433), color(l_r_1, l_g_1, l_b_1, l_a_1 * v433));
            render.gradient(vector(v443 + v438, v444), vector(v443 + v439, v444 + v442), color(l_r_0, l_g_0, l_b_0, l_a_0 * v434), color(l_r_1, l_g_1, l_b_1, l_a_1 * v434), color(l_r_0, l_g_0, l_b_0, l_a_0 * v434), color(l_r_1, l_g_1, l_b_1, l_a_1 * v434));
            render.gradient(vector(v443, v444 + v438), vector(v443 + v442, v444 + v439), color(l_r_0, l_g_0, l_b_0, l_a_0 * v435), color(l_r_0, l_g_0, l_b_0, l_a_0 * v435), color(l_r_1, l_g_1, l_b_1, l_a_1 * v435), color(l_r_1, l_g_1, l_b_1, l_a_1 * v435));
            render.gradient(vector(v443, v444 - v438), vector(v443 + v442, v444 - v439), color(l_r_0, l_g_0, l_b_0, l_a_0 * v436), color(l_r_0, l_g_0, l_b_0, l_a_0 * v436), color(l_r_1, l_g_1, l_b_1, l_a_1 * v436), color(l_r_1, l_g_1, l_b_1, l_a_1 * v436));
            return;
        end;
    else
        v22.remove_scope:override();
        return;
    end;
end;
events.render:set(better_scope_overlay);
events.localplayer_transparency:set(function(v453)
    -- upvalues: v76 (ref)
    if not v76.settings.scope_transperancy:get() then
        return;
    else
        local v454 = entity.get_local_player();
        if v453 == 59 then
            return;
        elseif v454.m_bResumeZoom then
            return 59;
        else
            return;
        end;
    end;
end);
local v455 = {};
hitmarker_ack = function(v456)
    -- upvalues: v76 (ref), v455 (ref)
    local v457 = entity.get_local_player();
    if not v76.settings.kibit() then
        return;
    else
        if v457:is_alive() and v456.state == nil then
            table.insert(v455, {
                [1] = v456.aim, 
                [2] = globals.realtime + 3
            });
        end;
        return;
    end;
end;
local v458 = render.load_font("Calibri", vector(18, 18, 0), "ba");
hitmarker_render = function()
    -- upvalues: v76 (ref), v455 (ref), v458 (ref)
    if not globals.is_in_game then
        return;
    elseif not v76.settings.kibit() then
        return;
    elseif not entity.get_local_player():is_alive() then
        return;
    else
        for _, v460 in pairs(v455) do
            if globals.realtime > v460[2] then
                table.remove(v455, 1);
            end;
            if v460[1]:to_screen() ~= nil then
                render.text(v458, vector(v460[1]:to_screen().x, v460[1]:to_screen().y), color(21, 237, 13, 255), nil, "+");
            end;
        end;
        return;
    end;
end;
events.aim_ack:set(hitmarker_ack);
events.render:set(hitmarker_render);
events.round_prestart:set(function()
    -- upvalues: v455 (ref)
    v455 = {};
end);
local v461 = {
    [0] = "body", 
    [1] = "head", 
    [2] = "chest", 
    [3] = "stomach", 
    [4] = "left arm", 
    [5] = "right arm", 
    [6] = "left leg", 
    [7] = "right leg", 
    [8] = "neck", 
    [9] = "body", 
    [10] = "gear"
};
raw_print = function(v462)
    -- upvalues: v76 (ref)
    return print_raw(string.format("%shvhpodguznik \aDEFAULT\194\183 %s", "\a" .. v76.settings.events.prefix:get():to_hex(), v462));
end;
aimbot_hitlogs = function(v463)
    -- upvalues: v461 (ref), v76 (ref)
    local v464 = {
        name = v463.target:get_name(), 
        hb = v461[v463.hitgroup], 
        wanted_hb = v461[v463.wanted_hitgroup], 
        dmg = v463.damage, 
        wanted_dmg = v463.wanted_damage, 
        left = math.max(v463.target.m_iHealth, 0), 
        hc = v463.hitchance .. "\aDEFAULT%", 
        bt = v463.backtrack .. "\aDEFAULTt", 
        reason = v463.state, 
        hit = "\a" .. v76.settings.events.color:get():to_hex(), 
        miss = "\a" .. v76.settings.events.miss:get():to_hex()
    };
    if not v76.settings.events:get() then
        return;
    else
        if v76.settings.events.elements:get("Left-Upper") then
            if v464.reason == nil then
                print_dev(string.format("Hit %s%s\aDEFAULT in the %s%s\aDEFAULT for %s%s\aDEFAULT damage (%s%s\aDEFAULT remaining)", v464.hit, v464.name, v464.hit, v464.hb, v464.hit, v464.dmg, v464.hit, v464.left));
            else
                print_dev(string.format("Missed shot due to %s%s\aDEFAULT (hc: %s%s\aDEFAULT | bt: %s%s\aDEFAULT)", v464.miss, v464.reason, v464.miss, v464.hc, v464.miss, v464.bt));
            end;
        end;
        if v76.settings.events.elements:get("Console") then
            if v464.reason == nil then
                raw_print(string.format("Hit at %s%s\aDEFAULT's %s%s\aDEFAULT (%s%s\aDEFAULT) for %s%s\aDEFAULT damage (%s%s\aDEFAULT) (%s%s\aDEFAULT remaining) [hc: %s%s\aDEFAULT | bt : %s%s\aDEFAULT]", v464.hit, v464.name, v464.hit, v464.hb, v464.hit, v464.wanted_hb, v464.hit, v464.dmg, v464.hit, v464.wanted_dmg, v464.hit, v464.left, v464.hit, v464.hc, v464.hit, v464.bt));
            else
                raw_print(string.format("Missed shot at %s%s\aDEFAULT's %s%s\aDEFAULT (%s%s\aDEFAULT) due to %s%s\aDEFAULT [hc: %s%s\aDEFAULT | bt: %s%s\aDEFAULT]", v464.miss, v464.name, v464.miss, v464.wanted_hb, v464.miss, v464.wanted_dmg, v464.miss, v464.reason, v464.miss, v464.hc, v464.miss, v464.bt));
            end;
        end;
        return;
    end;
end;
events.aim_ack:set(aimbot_hitlogs);
wpn_tbl = {
    ["Glock-18"] = "Pistols", 
    ["SSG 08"] = "SSG-08", 
    G3SG1 = "Auto Snipers", 
    ["SCAR-20"] = "Auto Snipers", 
    AWP = "AWP", 
    ["Desert Eagle"] = "Desert Eagle", 
    ["R8 Revolver"] = "R8 Revolver", 
    ["USP-S"] = "Pistols", 
    P2000 = "Pistols", 
    ["Tec-9"] = "Pistols", 
    ["Dual Berettas"] = "Pistols", 
    ["Five-SeveN"] = "Pistols", 
    P250 = "Pistols", 
    ["CZ75-Auto"] = "Pistols"
};
setup_hc_modes = function()
    -- upvalues: v76 (ref), v22 (ref), v13 (ref)
    local v465 = entity.get_local_player();
    if v465 == nil then
        return;
    else
        local v466 = v465:get_player_weapon();
        if v466 == nil then
            return;
        else
            local v467 = v466:get_name();
            local v468 = wpn_tbl[v467] or v467;
            local v469 = v76.settings.noscope_mode.weapons:get(v468);
            local v470 = v76.settings.air_mode.weapons:get(v468);
            if v76.settings.noscope_mode:get() then
                if not v465.m_bIsScoped and v469 then
                    v22.hitchance:override(v76.settings.noscope_mode.hitchance:get());
                    v22.autoscope:override(false);
                else
                    v22.hitchance:override();
                    v22.autoscope:override();
                end;
            else
                v22.hitchance:override();
                v22.autoscope:override();
            end;
            if v76.settings.air_mode:get() and v13.in_jump and v470 then
                v22.hitchance:override(v76.settings.air_mode.hitchance:get());
            end;
            return;
        end;
    end;
end;
events.createmove:set(setup_hc_modes);
local v471 = utils.opcode_scan("engine.dll", "8B 0D ?? ?? ?? ?? 85 C9 74 16 8B 01 8B") or error("Invalid signature #1");
local v472 = utils.opcode_scan("gameoverlayrenderer.dll", "55 8B EC 83 EC 14 8B 45 0C F7") or error("Invalid signature #2");
local v473 = utils.opcode_scan("gameoverlayrenderer.dll", "FF E1") or error("Invalid signature #3");
local v474 = utils.opcode_scan("gameoverlayrenderer.dll", "FF 15 ?? ?? ?? ?? 3B C6 74") or error("Invalid signature #4");
local v475 = l_ffi_0.cast("uintptr_t***", l_ffi_0.cast("uintptr_t", v471) + 2)[0][0] + 2;
local v476 = l_ffi_0.cast("int(__stdcall*)(uintptr_t, int)", v472);
local v477 = l_ffi_0.cast("int(__thiscall*)(uintptr_t)", v473);
local v478 = l_ffi_0.cast("uintptr_t**", l_ffi_0.cast("uintptr_t", v474) + 2)[0][0];
get_csgo_hwnd = function()
    -- upvalues: v475 (ref)
    return v475[0];
end;
get_foreground_hwnd = function()
    -- upvalues: v477 (ref), v478 (ref)
    return v477(v478);
end;
notify_user = function()
    -- upvalues: v76 (ref), v476 (ref)
    if not v76.settings.flash_icon:get() then
        return;
    else
        local v479 = get_csgo_hwnd();
        if get_foreground_hwnd() ~= v479 then
            v476(v479, 1);
            return true;
        else
            return false;
        end;
    end;
end;
events.round_prestart:set(notify_user);
force_aspect_ratio = function()
    -- upvalues: v76 (ref)
    if not v76.settings.aspect_ratio:get() then
        return;
    else
        cvar.r_aspectratio:float(v76.settings.aspect_ratio.ratio:get() / 100, true);
        return;
    end;
end;
v76.settings.aspect_ratio.val1:set_callback(function()
    -- upvalues: v76 (ref)
    v76.settings.aspect_ratio.ratio:set(100);
end);
v76.settings.aspect_ratio.val2:set_callback(function()
    -- upvalues: v76 (ref)
    v76.settings.aspect_ratio.ratio:set(133);
end);
v76.settings.aspect_ratio.val3:set_callback(function()
    -- upvalues: v76 (ref)
    v76.settings.aspect_ratio.ratio:set(125);
end);
v76.settings.aspect_ratio.val4:set_callback(function()
    -- upvalues: v76 (ref)
    v76.settings.aspect_ratio.ratio:set(170);
end);
v76.settings.aspect_ratio.val5:set_callback(function()
    -- upvalues: v76 (ref)
    v76.settings.aspect_ratio.ratio:set(160);
end);
v76.settings.aspect_ratio:set_callback(function()
    -- upvalues: v76 (ref)
    if not v76.settings.aspect_ratio:get() then
        cvar.r_aspectratio:float(0);
    end;
end);
events.render:set(force_aspect_ratio);
killsay_pharases = {
    [1] = {
        [1] = "\226\160\1281", 
        [2] = "nice iq"
    }, 
    [2] = {
        [1] = "cgb gblfhfc", 
        [2] = "\209\129\208\191\208\184 \208\191\208\184\208\180\208\190\209\128\208\176\209\129"
    }, 
    [3] = {
        [1] = "\208\191\208\183\208\180\209\134", 
        [2] = "\208\184\208\179\209\128\208\190\208\186"
    }, 
    [4] = {
        [1] = "1 \208\188\208\190\209\135\208\176", 
        [2] = "\208\184\208\183\208\184"
    }, 
    [5] = {
        [1] = "\208\186\209\131\208\180\208\176 \209\130\209\139", 
        [2] = "\209\129\209\139\208\189\208\190\208\186 \208\181\208\177\208\176\208\189\209\139\208\185"
    }, 
    [6] = {
        [1] = "\208\189\208\176\208\185\209\129 \208\176\208\176 \209\133\209\131\208\181\209\129\208\190\209\129", 
        [2] = "\208\180\208\190\208\187\208\179\208\190 \208\180\208\181\208\187\208\176\208\187?"
    }, 
    [7] = {
        [1] = "\208\181\208\177\208\176\209\130\209\140 \209\135\209\130\208\190", 
        [2] = "\208\186\208\176\208\186 \209\143 \209\131\208\177\208\184\208\187 \208\176\209\133\209\131\208\181\209\130\209\140"
    }, 
    [8] = {
        [1] = "hvhpodguznik over all pidoras"
    }, 
    [9] = {
        [1] = "nice iq", 
        [2] = "churka)"
    }, 
    [10] = {
        [1] = "1 \209\135\208\188\208\190", 
        [2] = "\208\189\208\184\209\137\208\184\208\185 \208\177\208\181\208\183 \209\133\208\178\209\133\208\191\208\190\208\180\208\179\209\131\208\183\208\176"
    }, 
    [11] = {
        [1] = "\208\187\208\190\208\187", 
        [2] = "\208\186\208\176\208\186 \208\182\208\181 \209\143 \209\130\208\181\208\177\209\143 \208\178\209\139\208\181\208\177\208\176\208\187"
    }, 
    [12] = {
        [1] = "\209\135\208\181 \208\183\208\176 \208\187\209\131\208\176\209\136\208\186\209\131 \209\142\208\183\208\176\208\181\209\136\209\140"
    }, 
    [13] = {
        [1] = "\209\135\208\181\208\185 \208\186\209\132\208\179 \209\142\208\183\208\176\208\181\209\136\209\140"
    }, 
    [14] = {
        [1] = "\208\189\208\176\208\185\209\129 \208\176\208\185\208\186\209\140\209\142", 
        [2] = "\209\133\209\131\208\181\209\129\208\190\209\129"
    }, 
    [15] = {
        [1] = "]f]f]f]f]f]f]", 
        [2] = "\209\133\208\176\209\133\208\176\209\133\208\176\209\133\208\176"
    }, 
    [16] = {
        [1] = "jq ,kz", 
        [2] = "\208\190\208\185 \208\177\208\187\209\143", 
        [3] = "\208\189\208\176\208\185\209\129 \208\186\209\132\208\179 \209\131\208\181\208\177\208\184\209\137\208\181"
    }, 
    [17] = {
        [1] = "jq", 
        [2] = "\209\143 \208\178 \208\176\209\132\208\186 \209\135\208\184\209\130 \208\189\208\176\209\129\209\130\209\128\208\176\208\184\208\178\208\176\208\187 \209\133\208\176\209\133\208\176"
    }, 
    [18] = {
        [1] = "\208\186\208\176\208\186\208\190\208\185 \208\182\208\181 \209\131 \209\130\208\181\208\177\209\143 \209\129\208\190\209\135\208\189\209\139\208\185 \208\189\208\184\208\186"
    }, 
    [19] = {
        [1] = "\209\133\209\131\208\185\209\129\208\190\209\129 \208\176\208\189\208\184\208\188\208\181\209\136\208\189\209\139\208\185", 
        [2] = "\208\180\209\131\208\188\208\176\208\187 \208\189\208\181 \209\131\208\177\209\140\209\142 \209\130\208\181\208\177\209\143?)"
    }, 
    [20] = {
        [1] = "\208\188\208\190\209\135\208\176 \208\181\208\177\208\176\208\189\208\176\209\143", 
        [2] = "\208\186\208\190\208\179\208\190 \209\130\209\139 \208\191\209\139\209\130\208\176\208\181\209\136\209\140\209\129\209\143 \209\131\208\177\208\184\209\130\209\140"
    }, 
    [21] = {
        [1] = "mad cuz bad?", 
        [2] = "hhhhhh retardw"
    }, 
    [22] = {
        [1] = "\209\131\209\135\208\184\209\129\209\140 \208\191\208\190\208\186\208\176 \209\143 \208\182\208\184\208\178 \208\180\208\190\208\187\208\177\208\176\208\181\208\177"
    }, 
    [23] = {
        [1] = "\208\181\208\177\208\187\208\176\208\189", 
        [2] = "\208\178\208\186\208\187\209\142\209\135\208\184 \208\188\208\190\208\189\208\184\209\130\208\190\209\128"
    }, 
    [24] = {
        [1] = "1", 
        [2] = "\208\190\208\191\209\143\209\130\209\140 \209\131\208\188\208\181\209\128 \208\188\208\190\209\135\208\176"
    }, 
    [25] = {
        [1] = "egc", 
        [2] = "\209\131\208\191\209\129\209\129\209\129", 
        [3] = "\209\129\208\190\209\128\209\128\208\184"
    }, 
    [26] = {
        [1] = "\209\133\208\176\209\133\208\176\209\133\208\176 \208\181\208\177\208\176\209\130\209\140 \209\143 \209\130\208\181\208\177\209\143 \209\130\209\128\208\176\209\133\208\189\209\131\208\187"
    }, 
    [27] = {
        [1] = "nice iq", 
        [2] = "u sell"
    }, 
    [28] = {
        [1] = "\208\184\208\183\208\184 \209\136\208\187\209\142\209\133\208\176", 
        [2] = "\209\135\208\181 \208\178 \209\133\209\131\208\185?"
    }, 
    [29] = {
        [1] = "\208\191\208\190\208\187\209\131\209\135\208\176\208\185 \209\130\208\178\208\176\209\128\209\140 \208\181\208\177\208\176\208\189\208\176\209\143", 
        [2] = "\209\132\209\131 \208\189\208\176\209\133\209\131\208\185"
    }, 
    [30] = {
        [1] = "]f]f]f]f]f]]f]f", 
        [2] = "\208\186\208\176\208\186 \208\182\208\181 \208\188\208\189\208\181 \208\191\208\190\209\133\209\131\208\185 \208\180\208\190\208\187\208\177\208\176\208\181\208\177"
    }, 
    [31] = {
        [1] = "\208\184\208\183\208\184 \208\188\208\190\209\135\208\176", 
        [2] = "\209\143 \208\190\209\128\209\131 \209\129 \209\130\208\181\208\177\209\143 \208\186\208\176\208\186\208\190\208\185 \208\182\208\181 \209\130\209\139 \209\129\208\190\209\135\208\189\209\139\208\185"
    }, 
    [32] = {
        [1] = "ez owned", 
        [2] = "weak dog + rat"
    }, 
    [33] = {
        [1] = "\208\191\208\184\208\183\208\180\208\181\209\134 \209\130\209\139 \208\187\208\181\208\179\208\186\208\184\208\185 \208\177\208\190\209\130\208\184\208\186"
    }, 
    [34] = {
        [1] = "1", 
        [2] = "\208\189\208\181 \208\190\209\130\208\178\208\181\209\135\208\176\209\142?", 
        [3] = "\208\188\208\189\208\181 \208\191\208\190\209\133\209\131\208\185"
    }, 
    [35] = {
        [1] = "\208\186\208\176\208\186 \208\182\208\181 \208\188\208\189\208\181 \208\191\208\190\209\133\209\131\208\185", 
        [2] = "\208\177\208\190\209\130\208\184\208\186"
    }, 
    [36] = {
        [1] = "what a terrible game you are", 
        [2] = "fucking bot"
    }, 
    [37] = {
        [1] = "\226\153\149 H V H P O D G U Z N I K > A L L \226\153\149"
    }, 
    [38] = {
        [1] = "\209\132\209\131 \208\177\208\187\209\143\208\180\209\140", 
        [2] = "\208\187\208\184\208\178\208\189\208\184 \208\189\208\176\209\133\209\131\208\185 \209\129 \209\129\208\181\209\128\208\178\208\176 \208\186\208\187\208\190\208\191"
    }, 
    [39] = {
        [1] = "1", 
        [2] = "\208\189\208\181 \209\129\209\130\209\139\208\180\208\189\208\190?"
    }, 
    [40] = {
        [1] = "\208\190\209\128\209\131", 
        [2] = "\208\186\209\128\209\143\208\186 \209\129\208\186\208\184\209\130\208\176 \208\189\208\181 \208\191\208\190\208\188\208\190\208\179 \208\165\208\144\208\144\208\165\208\165\208\144\208\165\208\144\208\165"
    }, 
    [41] = {
        [1] = "1 \209\131\208\181\208\177\208\184\209\137\208\181"
    }, 
    [42] = {
        [1] = "AE ,KZNM", 
        [2] = "BPB LJK,FT,", 
        [3] = "\208\186\208\190\209\128\208\190\209\135\208\181 \208\178\209\139\208\181\208\177\208\176\208\189"
    }
};
death_say = {
    [1] = {
        [1] = "\208\191\208\184\208\183\208\180\208\181\209\134 \209\135\208\181 \209\143 \208\183\208\176 \209\133\209\131\208\185\208\189\209\142 \208\186\209\131\208\191\208\184\208\187", 
        [2] = "\208\187\209\131\209\135\209\136\208\181 \208\177\209\139 \209\133\208\178\209\133\208\191\208\190\208\180\208\179\209\131\208\183 \208\186\209\131\208\191\208\184\208\187 \208\177\208\187\209\143"
    }, 
    [2] = {
        [1] = "\208\189\209\131 \209\132\209\131", 
        [2] = "\209\133\209\131\208\181\209\129\208\190\209\129"
    }, 
    [3] = {
        [1] = "\209\135\209\130\208\190 \209\130\209\139 \208\180\208\181\208\187\208\176\208\181\209\136\209\140", 
        [2] = "\208\188\208\190\209\135\208\176 \209\131\208\188\208\176\208\187\208\184\209\136\208\181\208\189\208\189\208\176\209\143"
    }, 
    [4] = {
        [1] = "\208\177\208\187\209\143", 
        [2] = "\209\143 \209\129\209\130\209\128\208\181\208\187\209\143\208\187 \208\178\208\190\208\190\208\177\209\137\208\181 \209\135\208\184 \209\136\208\190?"
    }, 
    [5] = {
        [1] = "\209\135\208\184\209\130 \208\191\208\190\208\180\208\178\208\181\208\187"
    }, 
    [6] = {
        [1] = "\208\145\208\155\208\175\208\175\208\175\208\175\208\175\208\175\208\175\208\175\208\175\208\175\208\175\208\175\208\162\208\172", 
        [2] = "\208\186\208\176\208\186 \208\182\208\181 \209\130\209\139 \208\188\208\181\208\189\209\143 \208\183\208\176\208\181\208\177\208\176\208\187"
    }, 
    [7] = {
        [1] = "\208\189\209\131 \208\184 \208\183\208\176\209\135\208\181\208\188", 
        [2] = "\208\180\208\176\208\187 \208\177\209\139 \208\186\208\187\208\184\208\191", 
        [3] = "\208\191\208\184\208\183\208\180\208\181\209\134 \208\186\208\187\208\190\209\131\208\189"
    }, 
    [8] = {
        [1] = "\208\176\209\133\208\176\209\133\208\176\209\133\208\176\209\133", 
        [2] = "\208\189\209\131 \208\180\208\176", 
        [3] = "\208\190\208\191\209\143\209\130\209\140 \209\129\209\139\208\189 \209\136\208\187\209\142\209\133\208\184 \209\131\208\177\208\184\208\187 \208\177\208\181\209\129\209\130\208\190\208\187\208\186\208\190\208\178\209\139\208\185"
    }, 
    [9] = {
        [1] = "\208\188", 
        [2] = "\208\191\208\190\208\189)", 
        [3] = "\208\189\208\176\208\185\209\129 \209\135\208\184\209\130"
    }, 
    [10] = {
        [1] = "\208\180\208\176 \208\177\208\187\209\143\209\130\209\140", 
        [2] = "\208\186\208\176\208\186\208\190\208\185 \208\180\208\182\208\184\209\130\209\130\208\181\209\128 \208\191\208\190\209\129\209\130\208\176\208\178\208\184\209\130\209\140 \209\129\209\131\208\186\208\176"
    }, 
    [11] = {
        [1] = "\208\189\209\131 \209\132\209\131", 
        [2] = "\209\131\208\177\208\187\209\142\208\180\208\190\208\186", 
        [3] = "\208\181\208\177\208\176\208\189\209\139\208\185"
    }, 
    [12] = {
        [1] = "\208\180\208\176 \209\129\209\131\208\186\208\176", 
        [2] = "\208\179\208\180\208\181 \209\130\208\184\208\188\208\181\208\185\209\130\209\139 \208\177\208\187\209\143\209\130\209\140", 
        [3] = "\208\186\208\176\208\186 \208\182\208\181 \209\129\209\131\208\186\208\176 \208\190\208\189\208\184 \208\188\208\181\208\189\209\143 \208\177\208\181\209\129\209\143\209\130"
    }, 
    [13] = {
        [1] = "lf ,kznm", 
        [2] = "\208\180\208\176 \208\177\208\187\209\143\209\130\209\140", 
        [3] = "\208\190\208\191\209\143\209\130\209\140 \209\143 \208\188\208\184\209\129\209\129\208\189\209\131\208\187"
    }, 
    [14] = {
        [1] = "\208\180\208\176 \208\177\208\187\209\143\209\130\209\140", 
        [2] = "\208\176\208\187\208\190", 
        [3] = "\209\143 \208\178\208\190\208\190\208\177\209\137\208\181 \209\129\209\130\209\128\208\181\208\187\209\143\209\130\209\140 \208\177\209\131\208\180\209\131 \208\189\208\181\209\130"
    }, 
    [15] = {
        [1] = "\209\133\208\181\209\133", 
        [2] = "\209\130\209\139 \209\129\208\176\208\188 \209\130\208\190 \209\133\208\190\209\130\209\140 \208\191\208\190\208\189\209\143\208\187", 
        [3] = "\208\186\208\176\208\186 \208\188\208\181\208\189\209\143 \209\131\208\177\208\184\208\187"
    }, 
    [16] = {
        [1] = "\209\129\209\131\208\186\208\176", 
        [2] = "\208\190\208\191\209\143\209\130\209\140 \208\191\208\190 \208\180\208\181\208\183\209\131 \208\181\208\177\208\176\208\189\208\190\208\188\209\131"
    }, 
    [17] = {
        [1] = "\208\177\208\187\209\143", 
        [2] = "\208\186\208\187\208\184\208\181\208\189\209\130\208\189\209\131\208\187\208\190", 
        [3] = "\208\187\208\176\208\186\208\184"
    }, 
    [18] = {
        [1] = "\208\191\208\190\208\189\209\143\209\130\208\189\208\190", 
        [2] = "\208\184\208\186 \208\176\208\186 \209\130\209\139 \209\130\208\176\208\186 \208\184\208\179\209\128\208\176\208\181\209\136\209\140", 
        [3] = "\208\181\208\177\208\187\208\176\208\189 \208\177\208\181\209\129\209\130\208\190\208\187\208\186\208\190\208\178\209\139\208\185"
    }, 
    [19] = {
        [1] = "\208\189\209\131 \208\177\208\187\209\143\209\130\209\140", 
        [2] = "\208\190\208\189 \208\191\209\128\208\190\209\129\209\130\208\190 \208\191\208\190\209\136\208\181\208\187", 
        [3] = "\208\191\208\184\208\183\208\180\208\181\209\134"
    }, 
    [20] = {
        [1] = "&", 
        [2] = "\208\184 \209\135\208\181 \209\141\209\130\208\190", 
        [3] = "\208\190\209\130\208\186\209\131\208\180\208\176 \209\130\209\139 \208\188\208\181\208\189\209\143 \209\131\208\177\208\184\208\187?"
    }, 
    [21] = {
        [1] = "\209\130\208\178\208\176\209\128\209\140", 
        [2] = "\208\181\208\177\208\176\208\189\208\176\209\143", 
        [3] = "\208\167\208\162\208\158 \208\162\208\171 \208\148\208\149\208\155\208\144\208\149\208\168\208\172"
    }, 
    [22] = {
        [1] = "YE LF", 
        [2] = "\208\189\209\131 \208\180\208\176", 
        [3] = "\209\133\209\131\208\181\209\129\208\190\209\129", 
        [4] = "\208\189\208\190\209\128\208\188 \208\184\208\179\209\128\208\176\208\181\209\136\209\140"
    }, 
    [23] = {
        [1] = "\209\129\208\190\209\135\208\189\208\184\208\186 \208\181\208\177\208\176\208\189\209\139\208\185", 
        [2] = "\208\186\208\176\208\186 \208\182\208\181 \209\130\209\139 \208\188\208\181\208\189\209\143 \208\183\208\176\208\181\208\177\208\176\208\187 \209\131\208\182\208\181", 
        [3] = "\209\135\209\130\208\190 \209\130\209\139 \208\180\208\181\208\187\208\176\208\181\209\136\209\140"
    }, 
    [24] = {
        [1] = "\209\133\209\131\208\181\208\178\209\139\208\185 \208\177\208\181\208\183 \209\129\208\186\208\184\209\130\208\176", 
        [2] = "\208\186\208\176\208\186 \209\130\209\139 \208\188\208\181\208\189\209\143 \209\131\208\177\208\184\208\178\208\176\208\181\209\136\209\140 \209\129 \208\191\208\176\209\129\209\130\208\190\208\185 \209\129\208\178\208\190\208\181\208\185"
    }, 
    [25] = {
        [1] = "\208\191\208\190\208\180\208\191\208\184\208\178\208\176\209\129 \208\181\208\177\208\176\208\189\209\139\208\185", 
        [2] = "\208\186\208\176\208\186 \208\182\208\181 \209\130\209\139 \208\188\208\181\208\189\209\143 \208\191\208\181\209\128\208\181\208\184\208\179\209\128\208\176\208\187"
    }, 
    [26] = {
        [1] = "\208\177\208\187\209\143", 
        [2] = "\208\191\209\128\208\184\208\183\208\189\208\176\209\142, \208\191\208\181\209\128\208\181\208\184\208\179\209\128\208\176\208\187"
    }, 
    [27] = {
        [1] = "\208\186\208\176\208\186 \209\130\209\139 \208\188\208\181\208\189\209\143 \209\131\208\177\208\184\208\178\208\176\208\181\209\136\209\140", 
        [2] = "\208\181\208\177\208\176\208\189\209\139\208\185 owosh"
    }, 
    [28] = {
        [1] = "\208\180\208\181\209\132\208\181\208\186\209\130\209\131\209\129 \209\135\208\181 \209\130\209\139 \208\180\208\181\208\187\208\176\208\181\209\136\209\140", 
        [2] = "\208\191\208\184\208\183\208\180\208\181\209\134"
    }, 
    [29] = {
        [1] = "\209\133\209\131\208\185\209\129\208\190\209\129\208\184\208\186 \208\176\208\189\208\184\208\188\208\181\209\136\208\189\209\139\208\185", 
        [2] = "\208\186\208\176\208\186 \209\130\209\139 \209\131\208\177\208\184\208\178\208\176\208\181\209\136\209\140", 
        [3] = "\209\141\209\130 \208\191\208\183\208\180\209\134"
    }, 
    [30] = {
        [1] = "\208\177\208\187\209\143 \208\189\209\131 \208\177\209\128\208\190", 
        [2] = "\208\191\208\190\209\129\208\188\208\190\209\130\209\128\208\184 \208\189\208\176 \208\188\208\190\209\142 \208\186\208\190\208\188\208\176\208\189\208\180\209\131", 
        [3] = "\209\141\209\130\208\190 \208\191\208\183\208\184\208\184\208\180\208\181\209\134"
    }, 
    [31] = {
        [1] = "\208\188\208\188\208\188", 
        [2] = "\209\133\209\131\208\181\209\129\208\190\209\129\209\139 \208\177\208\181\208\183\208\180\208\176\209\128\208\189\209\139\208\181 \208\178 \208\186\208\190\208\188\208\176\208\189\208\180\208\181"
    }, 
    [32] = {
        [1] = "ik.[f", 
        [2] = "\209\136\208\187\209\142\209\133\208\176 \208\191\208\190\209\136\208\187\208\176 \208\189\208\176\209\133\209\131\208\185"
    }, 
    [33] = {
        [1] = "ndfhm t,fyfz", 
        [2] = "\209\130\208\178\208\176\209\128\209\140 \208\181\208\177\208\176\208\189\208\176\209\143 \208\186\208\176\208\186 \208\182\208\181 \209\130\209\139 \208\188\208\181\208\189\209\143 \208\177\208\181\209\129\208\184\209\136\209\140"
    }, 
    [34] = {
        [1] = "\209\132\209\131 \208\189\208\176\209\133\209\131\208\185", 
        [2] = "\208\190\208\191\209\143\209\130\209\140 \208\178 \208\177\208\181\208\186\209\136\209\131\209\130"
    }, 
    [35] = {
        [1] = "\209\130\208\190\208\187\209\140\208\186\208\190 \209\130\208\176\208\186 \208\184 \209\131\208\188\208\181\208\181\209\136\209\140 \208\180\208\176?", 
        [2] = "\208\177\208\187\209\143\208\180\209\140 \208\181\208\177\208\176\208\189\208\176\209\143"
    }, 
    [36] = {
        [1] = "\208\189\208\176\209\133\209\131\208\185 \209\130\209\139 \208\188\208\181\208\189\209\143 \209\130\209\128\208\181\209\136\208\186\208\176\208\181\209\136\209\140", 
        [2] = "\209\136\208\187\209\142\209\133\208\176 \208\181\208\177\208\176\208\189\208\176\209\143"
    }, 
    [37] = {
        [1] = "\208\189\209\131 \208\191\208\190\208\178\208\181\208\183\208\187\208\190 \209\130\208\181\208\177\208\181", 
        [2] = "\208\180\208\176\208\187\209\140\209\136\208\181 \209\130\208\190 \209\135\209\130\208\190 \209\133\209\131\208\181\209\129\208\190\209\129"
    }, 
    [38] = {
        [1] = "\208\181\208\177\208\176\208\189\208\189\208\176\209\143 \209\130\209\139 \208\188\209\128\208\176\208\183\209\140", 
        [2] = "\208\186\208\190\209\130\208\190\209\128\208\176\209\143 \208\188\208\189\208\181 \208\178\209\129\208\181 \208\191\209\128\208\190\208\181\208\177\208\176\208\187\208\176"
    }, 
    [39] = {
        [1] = "ujcgjlb", 
        [2] = "\208\179\208\190\209\129\208\191\208\190\208\180\208\184", 
        [3] = "\208\188\209\128\208\176\208\183\209\140 \209\131\208\177\208\190\208\179\208\176\209\143"
    }, 
    [40] = {
        [1] = "\209\133\208\176\209\133\208\176\209\133\208\176\209\133", 
        [2] = "\208\189\209\131 \208\177\208\187\209\143 \208\183\208\176\208\181\208\177\208\184\209\129\209\140 \209\132\209\128\208\184\209\129\209\130\208\181\208\189\208\180 \208\178 \209\135\208\184\209\130\208\181)"
    }, 
    [41] = {
        [1] = "\209\132\209\131 \209\130\209\139 \208\183\208\176\208\181\208\177\208\176\208\187 \208\186\208\190\208\189\209\135"
    }, 
    [42] = {
        [1] = ")", 
        [2] = "\209\133\208\190\209\128\208\190\209\136)"
    }, 
    [43] = {
        [1] = "\208\189\208\190\209\128\208\188 \209\130\209\128\208\181\208\186\208\176\208\181\209\136\209\140", 
        [2] = "\209\131\208\177\208\187\209\142\208\180\208\184\208\189\208\176"
    }, 
    [44] = {
        [1] = "\208\176 \209\135\208\181", 
        [2] = "\209\133\208\176\208\185\208\180\209\136\208\190\209\130\209\139 \208\189\208\176 \209\132\208\180 \209\131\208\182\208\181 \208\189\208\181 \209\128\208\176\208\177\208\190\209\130\208\176\209\142\209\130?"
    }, 
    [45] = {
        [1] = "\209\131\209\133 \209\130\209\139\208\182 \208\181\208\177\208\176\209\130\209\140", 
        [2] = "\209\141\209\130\208\190 \209\130\209\139 \208\188\208\181\208\189\209\143 \208\177\208\181\208\186\209\130\209\128\208\181\208\186\208\189\209\131\208\187 \209\137\209\143\209\129?", 
        [3] = "\209\133\209\131\208\181\209\129\208\190\209\129"
    }, 
    [46] = {
        [1] = "\209\132\209\131 \208\177\208\187\209\143\209\130\209\140", 
        [2] = "\209\130\209\139 \208\182\208\181 \209\135\208\188\208\190 \208\181\208\177\208\176\208\189\208\190\208\181", 
        [3] = "\208\186\208\176\208\186 \209\130\209\139 \209\131\208\177\208\184\208\187 \209\129 \209\128\209\131\208\177\208\187\208\181\208\178\209\139\208\188 \208\186\209\132\208\179?"
    }, 
    [47] = {
        [1] = "\208\157\208\149\208\162 \208\157\208\149\208\162 \208\157\208\149\208\162", 
        [2] = "\208\191\208\184\208\183\208\180\208\181\209\134 \209\130\208\181\208\177\208\181"
    }
};
delayed_msg = function(_, v481)
    return utils.execute_after(2.3, function()
        -- upvalues: v481 (ref)
        utils.console_exec("say " .. v481);
    end);
end;
killsay = function(v482)
    -- upvalues: v76 (ref)
    if not v76.settings.sanchezj_mode:get() then
        return;
    else
        local v483 = entity.get_local_player();
        local v484 = entity.get(v482.userid, true);
        local v485 = entity.get(v482.attacker, true);
        local v486 = 0;
        local v487 = 0;
        if not v483:is_alive() then
            return;
        else
            local l_m_bWarmupPeriod_0 = entity.get_game_rules().m_bWarmupPeriod;
            if v76.settings.sanchezj_mode.warmup:get() and l_m_bWarmupPeriod_0 == true then
                return;
            else
                if v484 ~= v485 and v485 == v483 then
                    local v489 = killsay_pharases[math.random(1, #killsay_pharases)];
                    for v490 = 1, #v489 do
                        local v491 = v489[v490];
                        v486 = v486 + #v489[v490] / 24 * 2.3;
                        delayed_msg(v486, v491);
                    end;
                end;
                if v484 == v483 and v485 ~= v483 then
                    local v492 = death_say[math.random(1, #death_say)];
                    for v493 = 1, #v492 do
                        local v494 = v492[v493];
                        v487 = v487 + #v492[v493] / 20 * 2.3;
                        delayed_msg(v487, v494);
                    end;
                end;
                return;
            end;
        end;
    end;
end;
events.player_death:set(killsay);
local v495 = l_ffi_0.cast(l_ffi_0.typeof("void***"), utils.create_interface("engine.dll", "VEngineClient014"));
local v496 = l_ffi_0.cast(l_ffi_0.typeof("bool(__thiscall*)(void*)"), v495[0][11]);
local v497 = {
    [1] = "vgui_white", 
    [2] = "vgui/hud/800corner1", 
    [3] = "vgui/hud/800corner2", 
    [4] = "vgui/hud/800corner3", 
    [5] = "vgui/hud/800corner4"
};
on_console_render = function()
    -- upvalues: v76 (ref), v496 (ref), v495 (ref), v497 (ref)
    if not v76.settings.console_color:get() then
        return;
    else
        local l_get_materials_0 = materials.get_materials;
        local v499 = v76.settings.console_color.color:get();
        if not v496(v495) then
            v499 = color();
        end;
        for v500 = 1, #v497 do
            l_get_materials_0(v497[v500], false, function(v501)
                -- upvalues: v499 (ref)
                v501:alpha_modulate(v499.a / 255);
                v501:color_modulate(v499);
            end);
        end;
        return;
    end;
end;
on_console_reset = function()
    -- upvalues: v497 (ref)
    local l_get_materials_1 = materials.get_materials;
    local v503 = color(255, 255, 255, 255);
    for v504 = 1, #v497 do
        l_get_materials_1(v497[v504], false, function(v505)
            -- upvalues: v503 (ref)
            v505:alpha_modulate(v503.a / 255);
            v505:color_modulate(v503);
        end);
    end;
end;
events.render:set(on_console_render);
v76.settings.console_color:set_callback(function()
    -- upvalues: v76 (ref)
    if not v76.settings.console_color:get() then
        on_console_reset();
    end;
end);
setup_viewmodel = function()
    -- upvalues: v76 (ref)
    if v76.settings.viewmodel:get() then
        cvar.viewmodel_offset_x:int(v76.settings.viewmodel.x:get() / 10, true);
        cvar.viewmodel_offset_y:float(v76.settings.viewmodel.y:get() / 10, true);
        cvar.viewmodel_offset_z:float(v76.settings.viewmodel.z:get() / 10, true);
        cvar.viewmodel_fov:float(v76.settings.viewmodel.fov:get(), true);
    end;
end;
events.render:set(setup_viewmodel);
reset_viewmodel = function()
    -- upvalues: v8 (ref), v9 (ref), v10 (ref), v7 (ref)
    cvar.viewmodel_offset_x:int(v8);
    cvar.viewmodel_offset_y:float(v9);
    cvar.viewmodel_offset_z:float(v10);
    cvar.viewmodel_fov:float(v7);
end;
v76.settings.viewmodel.load_defs:set_callback(function()
    -- upvalues: v76 (ref), v8 (ref), v9 (ref), v10 (ref), v7 (ref)
    v76.settings.viewmodel.x:set(v8 * 10);
    v76.settings.viewmodel.y:set(v9 * 10);
    v76.settings.viewmodel.z:set(v10 * 10);
    v76.settings.viewmodel.fov:set(v7);
end);
v76.settings.viewmodel:set_callback(function()
    -- upvalues: v76 (ref)
    if not v76.settings.viewmodel:get() then
        reset_viewmodel();
    end;
end);
local v506 = nil;
local v507 = l_ffi_0.cast("int(__fastcall*)(const char*, const char*)", utils.opcode_scan("engine.dll", "53 56 57 8B DA 8B F9 FF 15"));
build_clantag = function(v508)
    -- upvalues: v506 (ref), v507 (ref)
    if v508 == v506 then
        return;
    else
        v507(v508, v508);
        v506 = v508;
        return;
    end;
end;
local function v513(v509)
    local v510 = {
        [1] = " "
    };
    for v511 = 1, #v509 do
        table.insert(v510, v509:sub(1, v511));
    end;
    for v512 = #v510 - 1, 1, -1 do
        table.insert(v510, v510[v512]);
    end;
    return v510;
end;
setup_clan_tag = function()
    -- upvalues: v76 (ref), v513 (ref)
    if not v76.settings.clantag:get() then
        return build_clantag("", "");
    else
        tag = v513("hvhpodguznik    ");
        local v514 = utils.net_channel();
        if v514 == nil then
            return;
        else
            local v515 = v514.avg_latency[0] / globals.client_tick;
            local v516 = globals.tickcount + v515;
            local v517 = math.floor(math.fmod(v516 / 30, #tag + 1) + 1);
            build_clantag(tag[v517]);
            return;
        end;
    end;
end;
events.render:set(setup_clan_tag);
unmute_players = function()
    -- upvalues: v76 (ref)
    if not v76.settings.mute_unmute:get() then
        return;
    else
        local v518 = v76.settings.mute_unmute.enemy_only:get();
        entity.get_players(v518, true, function(v519)
            -- upvalues: v76 (ref)
            local v520 = panorama.MatchStatsAPI.GetPlayerXuid(v519:get_index());
            local v521 = panorama.FriendsListAPI.IsSelectedPlayerMuted(v520);
            if v76.settings.mute_unmute.selection:get() == "Mute" and not v521 then
                panorama.FriendsListAPI.ToggleMute(v520);
            elseif v76.settings.mute_unmute.selection:get() == "Unmute" and v521 then
                panorama.FriendsListAPI.ToggleMute(v520);
            end;
        end);
        return;
    end;
end;
v76.settings.mute_unmute:set_callback(unmute_players);
v76.settings.mute_unmute.selection:set_callback(function()
    -- upvalues: v76 (ref)
    if v76.settings.mute_unmute:get() then
        unmute_players();
    end;
end);
events.player_connect_full:set(unmute_players);
events.round_start:set(unmute_players);
events.round_end:set(unmute_players);
fast_ladder = function(v522)
    -- upvalues: v76 (ref)
    if not v76.settings.fast_ladder:get() then
        return;
    else
        local v523 = entity.get_local_player();
        local l_x_7 = render.camera_angles().x;
        local _ = render.camera_angles().y;
        if v523.m_MoveType == 9 then
            v522.view_angles.y = math.floor(v522.view_angles.y + 0.5);
            v522.view_angles.z = 0;
            if v522.forwardmove > 0 and l_x_7 < 45 then
                v522.view_angles.x = 89;
                v522.in_moveright = 1;
                v522.in_moveleft = 0;
                v522.in_forward = 0;
                v522.in_back = 1;
                if v522.sidemove == 0 then
                    v522.view_angles.y = v522.view_angles.y + 90;
                end;
                if v522.sidemove < 0 then
                    v522.view_angles.y = v522.view_angles.y + 150;
                end;
                if v522.sidemove > 0 then
                    v522.view_angles.y = v522.view_angles.y + 30;
                end;
            end;
            if v522.forwardmove < 0 then
                v522.view_angles.x = 89;
                v522.in_moveleft = 1;
                v522.in_moveright = 0;
                v522.in_forward = 1;
                v522.in_back = 0;
                if v522.sidemove == 0 then
                    v522.view_angles.y = v522.view_angles.y + 90;
                end;
                if v522.sidemove > 0 then
                    v522.view_angles.y = v522.view_angles.y + 150;
                end;
                if v522.sidemove < 0 then
                    v522.view_angles.y = v522.view_angles.y + 30;
                end;
            end;
        end;
        return;
    end;
end;
events.createmove:set(fast_ladder);
events.createmove:set(function(v526)
    -- upvalues: v50 (ref)
    if not v50.is_opened() then
        return;
    else
        v526.in_attack = 0;
        v526.in_attack2 = 0;
        return;
    end;
end);
events.shutdown:set(function()
    -- upvalues: v8 (ref), v9 (ref), v10 (ref), v7 (ref), v22 (ref)
    cvar.r_aspectratio:float(0);
    cvar.viewmodel_offset_x:int(v8);
    cvar.viewmodel_offset_y:float(v9);
    cvar.viewmodel_offset_z:float(v10);
    cvar.viewmodel_fov:float(v7);
    v22.hitchance:override();
    v22.autoscope:override();
    v22.pitch:override();
    v22.yaw:override();
    v22.yaw_base:override();
    v22.yaw_offset:override();
    v22.avoid_backstab:override();
    v22.yaw_mod:override();
    v22.yaw_mod_offset:override();
    v22.body_yaw.enabled:override();
    v22.body_yaw.inverter:override();
    v22.body_yaw.left:override();
    v22.body_yaw.right:override();
    v22.body_yaw.options:override();
    v22.body_yaw.freestand:override();
    v22.extended_angles.enabled:override();
    v22.extended_angles.pitch:override();
    v22.extended_angles.roll:override();
    v22.freestanding.enabled:reset();
    v22.freestanding.static:reset();
    v22.freestanding.body:reset();
    v22.fakelag:override();
    v22.legmovement:override();
    v22.lag_options:override();
    v22.hide_options:override();
    v22.clantag:override();
    v22.remove_scope:override();
    v22.yaw_hidden:override();
    on_console_reset();
    build_clantag("", "");
end);