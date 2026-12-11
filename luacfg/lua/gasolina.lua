local l_get_icon_0 = ui.get_icon;
local l_pui_0 = require("neverlose/pui");
local l_base64_0 = require("neverlose/base64");
local l_clipboard_0 = require("neverlose/clipboard");
local _ = require("neverlose/inspect");
local l_easing_0 = require("neverlose/easing");
local l_listener_0 = require("neverlose/voice_listener");
l_listener_0 = l_listener_0 ^ l_listener_0.VOSIGNED;
cvar.cl_use_opens_buy_menu:int(0);
cvar.sv_maxunlag:float(0.4);
local _ = globals.frametime;
local v825 = new_class():struct("globals")({
    timestamp = 1, 
    ZWSP = "\226\128\138", 
    name = "gazolina", 
    space_char = " ", 
    username = common.get_username(), 
    screen_size = render.screen_size(), 
    statements = {
        teams = {
            [1] = "T", 
            [2] = "CT"
        }, 
        states = {
            [1] = "Standing", 
            [2] = "Running", 
            [3] = "Slowing", 
            [4] = "Crouching", 
            [5] = "Sneaking", 
            [6] = "Air", 
            [7] = "Air Crouching", 
            [8] = "Freestanding", 
            [9] = "Manuals", 
            [10] = "Safe Head"
        }
    }, 
    reference = {
        rage = {
            main = {
                dormant_aimbot = l_pui_0.find("Aimbot", "Ragebot", "Main", "Enabled", "Dormant Aimbot"), 
                hide_shots = l_pui_0.find("Aimbot", "Ragebot", "Main", "Hide Shots"), 
                hide_shots_options = l_pui_0.find("Aimbot", "Ragebot", "Main", "Hide Shots", "Options"), 
                double_tap = l_pui_0.find("Aimbot", "Ragebot", "Main", "Double Tap"), 
                double_tap_lag_options = l_pui_0.find("Aimbot", "Ragebot", "Main", "Double Tap", "Lag Options"), 
                peek_assist = {
                    l_pui_0.find("Aimbot", "Ragebot", "Main", "Peek Assist"), 
                    l_pui_0.find("Aimbot", "Ragebot", "Main", "Peek Assist", "Style"), 
                    l_pui_0.find("Aimbot", "Ragebot", "Main", "Peek Assist", "Auto Stop"), 
                    l_pui_0.find("Aimbot", "Ragebot", "Main", "Peek Assist", "Retreat Mode")
                }
            }, 
            selection = {
                hit_chance = l_pui_0.find("Aimbot", "Ragebot", "Selection", "Hit Chance"), 
                minimum_damage = l_pui_0.find("Aimbot", "Ragebot", "Selection", "Min. Damage"), 
                safe_points = l_pui_0.find("Aimbot", "Ragebot", "Safety", "Safe Points"), 
                body_aim = l_pui_0.find("Aimbot", "Ragebot", "Safety", "Body Aim")
            }
        }, 
        antiaim = {
            angles = {
                enabled = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Enabled"), 
                pitch = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Pitch"), 
                yaw = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Yaw"), 
                yaw_base = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Base"), 
                yaw_add = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Offset"), 
                avoid_backstab = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Avoid Backstab"), 
                hidden = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Hidden"), 
                yaw_modifier = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Yaw Modifier"), 
                modifier_offset = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Yaw Modifier", "Offset"), 
                body_yaw = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Body Yaw"), 
                inverter = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Inverter"), 
                left_limit = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Left Limit"), 
                right_limit = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Right Limit"), 
                options = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Options"), 
                freestanding_body_yaw = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Freestanding"), 
                freestanding = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Freestanding"), 
                freestand_peek = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Freestanding"), 
                disable_yaw_modifiers = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Freestanding", "Disable Yaw Modifiers"), 
                body_freestanding = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Freestanding", "Body Freestanding"), 
                extended_angles = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Extended Angles"), 
                extended_pitch = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Extended Angles", "Extended Pitch"), 
                extended_roll = l_pui_0.find("Aimbot", "Anti Aim", "Angles", "Extended Angles", "Extended Roll")
            }, 
            fake_lag = {
                enabled = l_pui_0.find("Aimbot", "Anti Aim", "Fake Lag", "Enabled"), 
                limit = l_pui_0.find("Aimbot", "Anti Aim", "Fake Lag", "Limit")
            }, 
            misc = {
                fake_duck = l_pui_0.find("Aimbot", "Anti Aim", "Misc", "Fake Duck"), 
                slow_walk = l_pui_0.find("Aimbot", "Anti Aim", "Misc", "Slow Walk"), 
                leg_movement = l_pui_0.find("Aimbot", "Anti Aim", "Misc", "Leg Movement")
            }
        }
    }
}):struct("utils")({
    trim = function(_, v9)
        return string.gsub(v9, "[\128-\191]", "");
    end, 
    open_link = function(_, v11)
        panorama.SteamOverlayAPI.OpenExternalBrowserURL(v11);
    end, 
    new_dragging = function(_, v13, v14)
        -- upvalues: l_pui_0 (ref)
        local v15 = tostring(v13);
        local v16 = v14 or vector();
        local v17 = l_pui_0.create("BDSM MACHINE PORNO");
        local v18 = {};
        local v21 = {
            dragging = false, 
            mouse_pos = vector(0, 0), 
            mouse_pos_diff = vector(0, 0), 
            reference = (function()
                -- upvalues: v17 (ref), v15 (ref), v16 (ref)
                local v19 = {
                    v17:slider(("%s:dragging_x"):format(v15), -16384, 16384, v16.x), 
                    v17:slider(("%s:dragging_y"):format(v15), -16384, 16384, v16.y)
                };
                local function v20()
                    -- upvalues: v19 (ref)
                    v19[1]:set_visible(false);
                    v19[2]:set_visible(false);
                end;
                v19[1]:set_callback(v20, true);
                return v19;
            end)()
        };
        v18.intersects = function(_, v23, v24, v25)
            return v23.x >= v24.x and v23.x <= v24.x + v25.x and v23.y >= v24.y and v23.y <= v24.y + v25.y;
        end;
        v18.get_position = function(v26)
            return vector(v26.reference[1]:get(), v26.reference[2]:get());
        end;
        v18.is_dragging = function(v27)
            return v27.dragging;
        end;
        v18.update = function(v28, v29)
            -- upvalues: l_pui_0 (ref)
            local v30 = l_pui_0.get_mouse_position();
            local v31 = l_pui_0.get_position();
            local v32 = l_pui_0.get_size();
            local v33 = l_pui_0.get_alpha() > 0 and common.is_button_down(1);
            local v34 = v28:intersects(v30, v28:get_position(), v29) and not v28:intersects(v30, v31, v32);
            v28.mouse_pos_diff = -(v28.mouse_pos - v30);
            if v33 and v28.intersected == nil then
                v28.intersected = v34;
            end;
            if v33 and v28.intersected then
                v28.dragging = true;
            elseif not v33 then
                v28.dragging = false;
                v28.intersected = nil;
            end;
            if v28.dragging then
                local v35 = render.screen_size();
                local v36 = v29 * 0.5;
                local v37 = vector(v28.reference[1]:get() + v28.mouse_pos_diff.x, v28.reference[2]:get() + v28.mouse_pos_diff.y);
                v28.reference[1]:set(math.max(-v36.x, math.min(v35.x - v36.x, v37.x)));
                v28.reference[2]:set(math.max(-v36.y, math.min(v35.y - v36.y, v37.y)));
            end;
            v28.mouse_pos = v30;
            v28.mi_intersection = v34 or v28.dragging;
            return v28:get_position(), v28.dragging;
        end;
        local v38 = setmetatable(v18, {
            __index = v21
        });
        events.mouse_input:set(function()
            -- upvalues: v38 (ref)
            if v38.mi_intersection then
                return false;
            else
                return;
            end;
        end);
        return v38;
    end
}):struct("string")({
    wave = function(v39, v40, v41, v42)
        local v43 = {};
        local v44 = v39.utils:trim(v40);
        local v45 = #v44;
        if v45 < 2 then
            return v40;
        else
            local v46 = {};
            for _, v48 in ipairs(v42) do
                local v49, v50, v51, v52 = v48:unpack();
                table.insert(v46, {
                    [1] = v49 or 255, 
                    [2] = v50 or 255, 
                    [3] = v51 or 255, 
                    [4] = v52 or 255
                });
            end;
            local function v56(v53, v54, v55)
                return v53 + (v54 - v53) * v55;
            end;
            local function v61(v57, v58)
                -- upvalues: v46 (ref), v56 (ref)
                local v59 = v46[v57];
                local v60 = v46[v57 + 1];
                return {
                    math.floor(v56(v59[1], v60[1], v58)), 
                    math.floor(v56(v59[2], v60[2], v58)), 
                    math.floor(v56(v59[3], v60[3], v58)), 
                    math.floor(v56(v59[4], v60[4], v58))
                };
            end;
            local v62 = #v46 - 1;
            local v63 = 1 / (v45 - 1);
            local v64 = 0;
            for v65 in v44:gmatch(".[\128-\191]*") do
                local v66 = (v41 + v64 * v63) % 2;
                if v66 > 1 then
                    v66 = 2 - v66;
                end;
                local l_v66_0 = v66;
                local v68 = math.floor(l_v66_0 * v62) + 1;
                if #v46 <= v68 then
                    v68 = #v46 - 1;
                end;
                local v69 = l_v66_0 * v62 % 1;
                local v70, v71, v72, v73 = table.unpack(v61(v68, v69));
                v43[#v43 + 1] = "\a" .. color(v70, v71, v72, v73):to_hex();
                v43[#v43 + 1] = v65;
                v64 = v64 + 1;
            end;
            return table.concat(v43);
        end;
    end, 
    calculate_padding = function(_, v75)
        local v76 = 0;
        local v77 = 0;
        while v75 >= 6 do
            v76 = v76 + 1;
            v75 = v75 - 3;
        end;
        while v75 >= 4 do
            v77 = v77 + 1;
            v75 = v75 - 2;
        end;
        if v75 == 3 then
            v76 = v76 + 1;
        elseif v75 == 2 then
            v77 = v77 + 1;
        end;
        return v76, v77;
    end, 
    format = function(v78, v79, v80, v81, v82, v83, v84)
        -- upvalues: l_get_icon_0 (ref)
        if not v81 then
            v81 = 0;
        end;
        if not v82 then
            v82 = 0;
        end;
        if not v83 then
            v83 = 0;
        end;
        local l_ZWSP_0 = v78.globals.ZWSP;
        local l_space_char_0 = v78.globals.space_char;
        local v87 = 0;
        local v88 = 0;
        local v89 = 0;
        local v90 = 0;
        local v91 = 0;
        local v92 = 0;
        if v81 >= 2 then
            local v93, v94 = v78:calculate_padding(v81);
            v88 = v94;
            v87 = v93;
        end;
        if v82 >= 2 then
            local v95, v96 = v78:calculate_padding(v82);
            v90 = v96;
            v89 = v95;
        end;
        if v83 >= 2 then
            local v97, v98 = v78:calculate_padding(v83);
            v92 = v98;
            v91 = v97;
        end;
        local v99 = "" .. string.rep(l_space_char_0, v87) .. string.rep(l_ZWSP_0, v88);
        if v79 then
            local v100 = v84 or "\a{Link Active}";
            local v101 = l_get_icon_0(v79);
            if #v101 == 0 then
                v101 = tostring(v79);
            end;
            v99 = v99 .. string.format("%s%s\aDEFAULT", v100, v101);
        end;
        return ((v99 .. string.rep(l_space_char_0, v89) .. string.rep(l_ZWSP_0, v90)) .. (v80 or "")) .. string.rep(l_space_char_0, v91) .. string.rep(l_ZWSP_0, v92);
    end
}):struct("menu")({
    separator = "\a{Link Active}\226\128\149\226\128\149\226\128\149\226\128\149\226\128\149", 
    elements = {}, 
    database = db.vorona1 or {}, 
    pinned = {
        [1] = {
            name = "Aggressive (xo-yaw)", 
            str = "g6Zjb25maWfaVlRnYWhsYkdWdFpXNTBjNFduZG1semRXRnNjNHl1Y21WdGIzWmxYM05zWldWMlpYUERybjV0WVc1MVlXeGZZWEp5YjNkemdhVmpiMnh2Y3BPaldXRjNxU05CUmtaR01EQkdScUYrcVhacFpYZHRiMlJsYklXemIzQndiM05wZEdWZmEyNXBabVZmYUdGdVpNS2pabTkyelFJa3BtRjRhWE5mZWREUHBtRjRhWE5mZWhHbVlYaHBjMTk0QksxaGJtbHRZWFJsWkY5NmIyOXR3cXBvYVhSZmJXRnlhMlZ5dzdkclpXVndYMjF2WkdWc1gzUnlZVzV6Y0dGeVpXNWplY090YldGdWRXRnNYMkZ5Y205M2M4S3NZWE53WldOMFgzSmhkR2x2Z2FGMnpJV3RjMk52Y0dWZmIzWmxjbXhoZWNPd1pHRnRZV2RsWDJsdVpHbGpZWFJ2Y3NLdWZuTmpiM0JsWDI5MlpYSnNZWG1GcG14bGJtZDBhTXpCcFdOdmJHOXlsS1pFYjNWaWJHV3BJemt3T0VNNFEwWkdxU001TlRrMU9UVXdNS0YrcDI5d2RHbHZibk9Sb1g2bWIyWm1jMlYwQ0taa1pXZHlaV1VBcm41aGJtbHRZWFJsWkY5NmIyOXRnYVZqYkc5amF3V2tiV2x6WTRPbWMyaGhjbVZrZ3FSc2IyZHZ3NjVqYUdWaGRGOXlaWFpsWVd4bGNzT3FZVzVwYldGMGFXOXVjNEtyYkdWblgySnlaV0ZyWlhMQ3FXSnZaSGxmYkdWaGJtU29iVzkyWlcxbGJuU0hyMlZrWjJWZmNYVnBZMnRmYzNSdmNNS3dmbWR5Wlc1aFpHVmZjbVZzWldGelpZR21aR0Z0WVdkbExiVjFibXh2WTJ0ZlptRnJaV1IxWTJ0ZmMzQmxaV1REcTJaaGMzUmZiR0ZrWkdWeXc3Tm1jbVZsZW1WMGFXMWxYMlpoYTJWa2RXTnJ3NjV1YjE5bVlXeHNYMlJoYldGblpjT3ZaM0psYm1Ga1pWOXlaV3hsWVhObHc2WmhibWRzWlhPR3AyaHZkR3RsZVhPRXJHWnlaV1Z6ZEdGdVpHbHVaOEt0Zm1aeVpXVnpkR0Z1WkdsdVo0U3NabkpsWlhOMFlXNWthVzVudzYxd2NtVm1aWEpmYldGdWRXRnN3NmxrYVhOaFlteGxjbk9Sb1g2cGJXOWthV1pwWlhKenc2dCtiV0Z1ZFdGc1gzbGhkNEdvZVdGM1gySmhjMldxVEc5allXd2dWbWxsZDZwdFlXNTFZV3hmZVdGM3FFUnBjMkZpYkdWa3AySjFhV3hrWlhLS3FGTjBZVzVrYVc1bmdxSkRWTjRBTTZseWFXZG9kRjk1WVhja3FHTm9iMnRsTVY4eEFhdGhjSEJzZVY5a1pXeGhlY09vWTJodmEyVXhYek1CcVhsaGQxOXNZV0psYk1Pb1kyaHZhMlV4WHpVQnJHUmxiR0Y1WDIxbGRHaHZaS1pTWVc1a2IyMnNlV0YzWDIxdlpHbG1hV1Z5cUVScGMyRmliR1ZrcjIxdlpHbG1hV1Z5WDI5bVpuTmxkTkgvVEtoaWIyUjVYM2xoZDhPblpHVnNZWGxmTVFHcWJHVm1kRjlzYVcxcGREcXdaR1ZzWVhsZmNtRnVaRzl0WDIxaGVBaXJjbUZ1Wkc5dGFYcGxYekVBcTNKaGJtUnZiV2w2WlY4eUFLdHlZVzVrYjIxcGVtVmZNd0NyY21GdVpHOXRhWHBsWHpRQXEzSmhibVJ2YldsNlpWODFBS3R5WVc1a2IyMXBlbVZmTmdDdWJXOWthV1pwWlhKZmJHRmlaV3pDcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU3RjbUZ1Wkc5dGFYcGxYMjFwYmdDdGNtRnVaRzl0YVhwbFgyMWhlQUM0Y21GdVpHOXRhWHBsWDJOMWMzUnZiVjl6Ykdsa1pYSnpBcXArY21sbmFIUmZlV0YzZ3F4dmNIUnBiMjVoYkY5NVlYY3RxWEpoYm1SdmJXbDZaY09wZm14bFpuUmZlV0YzZ3F4dmNIUnBiMjVoYkY5NVlYZnBxWEpoYm1SdmJXbDZaY09uWkdWc1lYbGZOQUdyWW05a2VWOXFhWFIwWlhMRHIyUmxabVZ1YzJsMlpWOWphRzlyWmFaRGRYTjBiMjJzY21GdVpHOXRYMk5vYjJ0bHdxeGphRzlyWlY5emJHbGtaWElLckdOb2IydGxYMjFsZEdodlpLZEVaV1poZFd4MHFtTm9iMnRsWDJaeWIyMFdxR05vYjJ0bFgzUnZGcTFqYUc5clpWOXpiR2xrWlhKekFxaGphRzlyWlRGZk5nR2plV0YzckV4bFpuUWdMeUJTYVdkb2RLaGphRzlyWlRGZk5BR29ZMmh2YTJVeFh6SUJxM0pwWjJoMFgyeHBiV2wwT3JCa1pXeGhlVjl5WVc1a2IyMWZiV2x1QTYxa1pXeGhlVjlrWldaaGRXeDBBNmhwYm5abGNuUmxjc0tuWkdWc1lYbGZOUUdxZVdGM1gyOW1abk5sZEFDblpHVnNZWGxmTXdHb2JHVm1kRjk1WVhmdHNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzS25aR1ZzWVhsZk1nRzBaR1ZzWVhsZlkzVnpkRzl0WDNOc2FXUmxjbk1DcDJSbGJHRjVYellCb1ZUZUFET3BjbWxuYUhSZmVXRjNKS2hqYUc5clpURmZNUUdyWVhCd2JIbGZaR1ZzWVhuRHFHTm9iMnRsTVY4ekFhbDVZWGRmYkdGaVpXekRxR05vYjJ0bE1WODFBYXhrWld4aGVWOXRaWFJvYjJTbVVtRnVaRzl0ckhsaGQxOXRiMlJwWm1sbGNxaEVhWE5oWW14bFpLOXRiMlJwWm1sbGNsOXZabVp6WlhUUi8weW9ZbTlrZVY5NVlYZkRwMlJsYkdGNVh6RUJxbXhsWm5SZmJHbHRhWFE2c0dSbGJHRjVYM0poYm1SdmJWOXRZWGdJcTNKaGJtUnZiV2w2WlY4eEFLdHlZVzVrYjIxcGVtVmZNZ0NyY21GdVpHOXRhWHBsWHpNQXEzSmhibVJ2YldsNlpWODBBS3R5WVc1a2IyMXBlbVZmTlFDcmNtRnVaRzl0YVhwbFh6WUFybTF2WkdsbWFXVnlYMnhoWW1Wc3dxNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwclhKaGJtUnZiV2w2WlY5dGFXNEFyWEpoYm1SdmJXbDZaVjl0WVhnQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLcWZuSnBaMmgwWDNsaGQ0S3NiM0IwYVc5dVlXeGZlV0YzTGFseVlXNWtiMjFwZW1YRHFYNXNaV1owWDNsaGQ0S3NiM0IwYVc5dVlXeGZlV0YzNmFseVlXNWtiMjFwZW1YRHAyUmxiR0Y1WHpRQnEySnZaSGxmYW1sMGRHVnl3NjlrWldabGJuTnBkbVZmWTJodmEyV21RM1Z6ZEc5dHJISmhibVJ2YlY5amFHOXJaY0tzWTJodmEyVmZjMnhwWkdWeUNxeGphRzlyWlY5dFpYUm9iMlNuUkdWbVlYVnNkS3BqYUc5clpWOW1jbTl0RnFoamFHOXJaVjkwYnhhdFkyaHZhMlZmYzJ4cFpHVnljd0tvWTJodmEyVXhYellCbzNsaGQ2eE1aV1owSUM4Z1VtbG5hSFNvWTJodmEyVXhYelFCcUdOb2IydGxNVjh5QWF0eWFXZG9kRjlzYVcxcGREcXdaR1ZzWVhsZmNtRnVaRzl0WDIxcGJnT3RaR1ZzWVhsZlpHVm1ZWFZzZEFPb2FXNTJaWEowWlhMQ3AyUmxiR0Y1WHpVQnFubGhkMTl2Wm1aelpYUUFwMlJsYkdGNVh6TUJxR3hsWm5SZmVXRjM3Ykp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcDJSbGJHRjVYeklCdEdSbGJHRjVYMk4xYzNSdmJWOXpiR2xrWlhKekFxZGtaV3hoZVY4MkFhZFNkVzV1YVc1bmdxSkRWTjRBTTZseWFXZG9kRjk1WVhja3FHTm9iMnRsTVY4eEFhdGhjSEJzZVY5a1pXeGhlY09vWTJodmEyVXhYek1CcVhsaGQxOXNZV0psYk1Pb1kyaHZhMlV4WHpVQnJHUmxiR0Y1WDIxbGRHaHZaS2RFWldaaGRXeDBySGxoZDE5dGIyUnBabWxsY3FoRWFYTmhZbXhsWks5dGIyUnBabWxsY2w5dlptWnpaWFRSLzB5b1ltOWtlVjk1WVhmRHAyUmxiR0Y1WHpFQnFteGxablJmYkdsdGFYUTZzR1JsYkdGNVgzSmhibVJ2YlY5dFlYZ0JxM0poYm1SdmJXbDZaVjh4QUt0eVlXNWtiMjFwZW1WZk1nQ3JjbUZ1Wkc5dGFYcGxYek1BcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOUUNyY21GdVpHOXRhWHBsWHpZQXJtMXZaR2xtYVdWeVgyeGhZbVZzd3E1eVlXNWtiMjFwZW1WZmJXOWtaYWRFWldaaGRXeDByWEpoYm1SdmJXbDZaVjl0YVc0QXJYSmhibVJ2YldsNlpWOXRZWGdBdUhKaGJtUnZiV2w2WlY5amRYTjBiMjFmYzJ4cFpHVnljd0txZm5KcFoyaDBYM2xoZDRLc2IzQjBhVzl1WVd4ZmVXRjNKNmx5WVc1a2IyMXBlbVhEcVg1c1pXWjBYM2xoZDRLc2IzQjBhVzl1WVd4ZmVXRjM1YWx5WVc1a2IyMXBlbVhEcDJSbGJHRjVYelFCcTJKdlpIbGZhbWwwZEdWeXc2OWtaV1psYm5OcGRtVmZZMmh2YTJXbVEzVnpkRzl0ckhKaGJtUnZiVjlqYUc5clpjS3NZMmh2YTJWZmMyeHBaR1Z5Q3F4amFHOXJaVjl0WlhSb2IyU25SR1ZtWVhWc2RLcGphRzlyWlY5bWNtOXRGcWhqYUc5clpWOTBieGF0WTJodmEyVmZjMnhwWkdWeWN3S29ZMmh2YTJVeFh6WUJvM2xoZDZ4TVpXWjBJQzhnVW1sbmFIU29ZMmh2YTJVeFh6UUJxR05vYjJ0bE1WOHlBYXR5YVdkb2RGOXNhVzFwZERxd1pHVnNZWGxmY21GdVpHOXRYMjFwYmdHdFpHVnNZWGxmWkdWbVlYVnNkQVNvYVc1MlpYSjBaWExDcDJSbGJHRjVYelVCcW5saGQxOXZabVp6WlhRQXAyUmxiR0Y1WHpNQnFHeGxablJmZVdGMzZMSnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTENwMlJsYkdGNVh6SUJ0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QXFka1pXeGhlVjgyQWFGVTNnQXpxWEpwWjJoMFgzbGhkeVNvWTJodmEyVXhYekVCcTJGd2NHeDVYMlJsYkdGNXc2aGphRzlyWlRGZk13R3BlV0YzWDJ4aFltVnN3NmhqYUc5clpURmZOUUdzWkdWc1lYbGZiV1YwYUc5a3AwUmxabUYxYkhTc2VXRjNYMjF2WkdsbWFXVnlxRVJwYzJGaWJHVmtyMjF2WkdsbWFXVnlYMjltWm5ObGROSC9US2hpYjJSNVgzbGhkOE9uWkdWc1lYbGZNUUdxYkdWbWRGOXNhVzFwZERxd1pHVnNZWGxmY21GdVpHOXRYMjFoZUFHcmNtRnVaRzl0YVhwbFh6RUFxM0poYm1SdmJXbDZaVjh5QUt0eVlXNWtiMjFwZW1WZk13Q3JjbUZ1Wkc5dGFYcGxYelFBcTNKaGJtUnZiV2w2WlY4MUFLdHlZVzVrYjIxcGVtVmZOZ0N1Ylc5a2FXWnBaWEpmYkdGaVpXekNybkpoYm1SdmJXbDZaVjl0YjJSbHAwUmxabUYxYkhTdGNtRnVaRzl0YVhwbFgyMXBiZ0N0Y21GdVpHOXRhWHBsWDIxaGVBQzRjbUZ1Wkc5dGFYcGxYMk4xYzNSdmJWOXpiR2xrWlhKekFxcCtjbWxuYUhSZmVXRjNncXh2Y0hScGIyNWhiRjk1WVhjbnFYSmhibVJ2YldsNlpjT3BmbXhsWm5SZmVXRjNncXh2Y0hScGIyNWhiRjk1WVhmbHFYSmhibVJ2YldsNlpjT25aR1ZzWVhsZk5BR3JZbTlrZVY5cWFYUjBaWExEcjJSbFptVnVjMmwyWlY5amFHOXJaYVpEZFhOMGIyMnNjbUZ1Wkc5dFgyTm9iMnRsd3F4amFHOXJaVjl6Ykdsa1pYSUtyR05vYjJ0bFgyMWxkR2h2WktkRVpXWmhkV3gwcW1Ob2IydGxYMlp5YjIwV3FHTm9iMnRsWDNSdkZxMWphRzlyWlY5emJHbGtaWEp6QXFoamFHOXJaVEZmTmdHamVXRjNyRXhsWm5RZ0x5QlNhV2RvZEtoamFHOXJaVEZmTkFHb1kyaHZhMlV4WHpJQnEzSnBaMmgwWDJ4cGJXbDBPckJrWld4aGVWOXlZVzVrYjIxZmJXbHVBYTFrWld4aGVWOWtaV1poZFd4MEJLaHBiblpsY25SbGNzS25aR1ZzWVhsZk5RR3FlV0YzWDI5bVpuTmxkQUNuWkdWc1lYbGZNd0dvYkdWbWRGOTVZWGZvc25KaGJtUnZiV2w2WlY5dGIyUnBabWxsY3NLblpHVnNZWGxmTWdHMFpHVnNZWGxmWTNWemRHOXRYM05zYVdSbGNuTUNwMlJsYkdGNVh6WUJwMU5zYjNkcGJtZUNva05VM2dBenFYSnBaMmgwWDNsaGR5aW9ZMmh2YTJVeFh6RUJxMkZ3Y0d4NVgyUmxiR0Y1dzZoamFHOXJaVEZmTXdHcGVXRjNYMnhoWW1Wc3dxaGphRzlyWlRGZk5RR3NaR1ZzWVhsZmJXVjBhRzlrcGxKaGJtUnZiYXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTdmJXOWthV1pwWlhKZmIyWm1jMlYwME0rb1ltOWtlVjk1WVhmRHAyUmxiR0Y1WHpFQnFteGxablJmYkdsdGFYUTZzR1JsYkdGNVgzSmhibVJ2YlY5dFlYZ0dxM0poYm1SdmJXbDZaVjh4QUt0eVlXNWtiMjFwZW1WZk1nQ3JjbUZ1Wkc5dGFYcGxYek1BcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOUUNyY21GdVpHOXRhWHBsWHpZQXJtMXZaR2xtYVdWeVgyeGhZbVZzd3E1eVlXNWtiMjFwZW1WZmJXOWtaYWRFWldaaGRXeDByWEpoYm1SdmJXbDZaVjl0YVc0QXJYSmhibVJ2YldsNlpWOXRZWGdBdUhKaGJtUnZiV2w2WlY5amRYTjBiMjFmYzJ4cFpHVnljd0txZm5KcFoyaDBYM2xoZDRLc2IzQjBhVzl1WVd4ZmVXRjNBS2x5WVc1a2IyMXBlbVhDcVg1c1pXWjBYM2xoZDRLc2IzQjBhVzl1WVd4ZmVXRjNBS2x5WVc1a2IyMXBlbVhDcDJSbGJHRjVYelFCcTJKdlpIbGZhbWwwZEdWeXc2OWtaV1psYm5OcGRtVmZZMmh2YTJXbVEzVnpkRzl0ckhKaGJtUnZiVjlqYUc5clpjS3NZMmh2YTJWZmMyeHBaR1Z5Q3F4amFHOXJaVjl0WlhSb2IyU25SR1ZtWVhWc2RLcGphRzlyWlY5bWNtOXRGcWhqYUc5clpWOTBieGF0WTJodmEyVmZjMnhwWkdWeWN3S29ZMmh2YTJVeFh6WUJvM2xoZDZ4TVpXWjBJQzhnVW1sbmFIU29ZMmh2YTJVeFh6UUJxR05vYjJ0bE1WOHlBYXR5YVdkb2RGOXNhVzFwZERxd1pHVnNZWGxmY21GdVpHOXRYMjFwYmdPdFpHVnNZWGxmWkdWbVlYVnNkQU9vYVc1MlpYSjBaWExDcDJSbGJHRjVYelVCcW5saGQxOXZabVp6WlhRQXAyUmxiR0Y1WHpNQnFHeGxablJmZVdGMzVySnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTENwMlJsYkdGNVh6SUJ0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QXFka1pXeGhlVjgyQWFGVTNnQXpxWEpwWjJoMFgzbGhkeWlvWTJodmEyVXhYekVCcTJGd2NHeDVYMlJsYkdGNXc2aGphRzlyWlRGZk13R3BlV0YzWDJ4aFltVnN3cWhqYUc5clpURmZOUUdzWkdWc1lYbGZiV1YwYUc5a3BsSmhibVJ2YmF4NVlYZGZiVzlrYVdacFpYS29SR2x6WVdKc1pXU3ZiVzlrYVdacFpYSmZiMlptYzJWMDBNK29ZbTlrZVY5NVlYZkRwMlJsYkdGNVh6RUJxbXhsWm5SZmJHbHRhWFE2c0dSbGJHRjVYM0poYm1SdmJWOXRZWGdHcTNKaGJtUnZiV2w2WlY4eEFLdHlZVzVrYjIxcGVtVmZNZ0NyY21GdVpHOXRhWHBsWHpNQXEzSmhibVJ2YldsNlpWODBBS3R5WVc1a2IyMXBlbVZmTlFDcmNtRnVaRzl0YVhwbFh6WUFybTF2WkdsbWFXVnlYMnhoWW1Wc3dxNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwclhKaGJtUnZiV2w2WlY5dGFXNEFyWEpoYm1SdmJXbDZaVjl0WVhnQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLcWZuSnBaMmgwWDNsaGQ0S3NiM0IwYVc5dVlXeGZlV0YzQUtseVlXNWtiMjFwZW1YQ3FYNXNaV1owWDNsaGQ0S3NiM0IwYVc5dVlXeGZlV0YzQUtseVlXNWtiMjFwZW1YQ3AyUmxiR0Y1WHpRQnEySnZaSGxmYW1sMGRHVnl3NjlrWldabGJuTnBkbVZmWTJodmEyV21RM1Z6ZEc5dHJISmhibVJ2YlY5amFHOXJaY0tzWTJodmEyVmZjMnhwWkdWeUNxeGphRzlyWlY5dFpYUm9iMlNuUkdWbVlYVnNkS3BqYUc5clpWOW1jbTl0RnFoamFHOXJaVjkwYnhhdFkyaHZhMlZmYzJ4cFpHVnljd0tvWTJodmEyVXhYellCbzNsaGQ2eE1aV1owSUM4Z1VtbG5hSFNvWTJodmEyVXhYelFCcUdOb2IydGxNVjh5QWF0eWFXZG9kRjlzYVcxcGREcXdaR1ZzWVhsZmNtRnVaRzl0WDIxcGJnT3RaR1ZzWVhsZlpHVm1ZWFZzZEFPb2FXNTJaWEowWlhMQ3AyUmxiR0Y1WHpVQnFubGhkMTl2Wm1aelpYUUFwMlJsYkdGNVh6TUJxR3hsWm5SZmVXRjM1ckp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcDJSbGJHRjVYeklCdEdSbGJHRjVYMk4xYzNSdmJWOXpiR2xrWlhKekFxZGtaV3hoZVY4MkFhbERjbTkxWTJocGJtZUNva05VM2dBenFYSnBaMmgwWDNsaGR5aW9ZMmh2YTJVeFh6RUdxMkZ3Y0d4NVgyUmxiR0Y1d3FoamFHOXJaVEZmTXhPcGVXRjNYMnhoWW1Wc3dxaGphRzlyWlRGZk5SQ3NaR1ZzWVhsZmJXVjBhRzlrcDBSbFptRjFiSFNzZVdGM1gyMXZaR2xtYVdWeXBUTXRWMkY1cjIxdlpHbG1hV1Z5WDI5bVpuTmxkQStvWW05a2VWOTVZWGZEcDJSbGJHRjVYekVCcW14bFpuUmZiR2x0YVhRNnNHUmxiR0Y1WDNKaGJtUnZiVjl0WVhnQnEzSmhibVJ2YldsNlpWOHhBS3R5WVc1a2IyMXBlbVZmTWdDcmNtRnVaRzl0YVhwbFh6TUFxM0poYm1SdmJXbDZaVjgwQUt0eVlXNWtiMjFwZW1WZk5RQ3JjbUZ1Wkc5dGFYcGxYellBcm0xdlpHbG1hV1Z5WDJ4aFltVnN3cTV5WVc1a2IyMXBlbVZmYlc5a1phZEVaV1poZFd4MHJYSmhibVJ2YldsNlpWOXRhVzRBclhKaGJtUnZiV2w2WlY5dFlYZ0F1SEpoYm1SdmJXbDZaVjlqZFhOMGIyMWZjMnhwWkdWeWN3S3FmbkpwWjJoMFgzbGhkNEtzYjNCMGFXOXVZV3hmZVdGM0xxbHlZVzVrYjIxcGVtWERxWDVzWldaMFgzbGhkNEtzYjNCMGFXOXVZV3hmZVdGMzRxbHlZVzVrYjIxcGVtWERwMlJsYkdGNVh6UUJxMkp2WkhsZmFtbDBkR1Z5dzY5a1pXWmxibk5wZG1WZlkyaHZhMldtUTNWemRHOXRySEpoYm1SdmJWOWphRzlyWmNPc1kyaHZhMlZmYzJ4cFpHVnlDcXhqYUc5clpWOXRaWFJvYjJTbVEzVnpkRzl0cW1Ob2IydGxYMlp5YjIwV3FHTm9iMnRsWDNSdkZxMWphRzlyWlY5emJHbGtaWEp6QnFoamFHOXJaVEZmTmdhamVXRjNyRXhsWm5RZ0x5QlNhV2RvZEtoamFHOXJaVEZmTkF1b1kyaHZhMlV4WHpJV3EzSnBaMmgwWDJ4cGJXbDBPckJrWld4aGVWOXlZVzVrYjIxZmJXbHVBYTFrWld4aGVWOWtaV1poZFd4MEFhaHBiblpsY25SbGNzS25aR1ZzWVhsZk5RR3FlV0YzWDI5bVpuTmxkQUNuWkdWc1lYbGZNd0dvYkdWbWRGOTVZWGZuc25KaGJtUnZiV2w2WlY5dGIyUnBabWxsY3NLblpHVnNZWGxmTWdHMFpHVnNZWGxmWTNWemRHOXRYM05zYVdSbGNuTUNwMlJsYkdGNVh6WUJvVlRlQURPcGNtbG5hSFJmZVdGM0tLaGphRzlyWlRGZk1RYXJZWEJ3YkhsZlpHVnNZWG5DcUdOb2IydGxNVjh6RTZsNVlYZGZiR0ZpWld6Q3FHTm9iMnRsTVY4MUVLeGtaV3hoZVY5dFpYUm9iMlNuUkdWbVlYVnNkS3g1WVhkZmJXOWthV1pwWlhLbE15MVhZWG12Ylc5a2FXWnBaWEpmYjJabWMyVjBENmhpYjJSNVgzbGhkOE9uWkdWc1lYbGZNUUdxYkdWbWRGOXNhVzFwZERxd1pHVnNZWGxmY21GdVpHOXRYMjFoZUFHcmNtRnVaRzl0YVhwbFh6RUFxM0poYm1SdmJXbDZaVjh5QUt0eVlXNWtiMjFwZW1WZk13Q3JjbUZ1Wkc5dGFYcGxYelFBcTNKaGJtUnZiV2w2WlY4MUFLdHlZVzVrYjIxcGVtVmZOZ0N1Ylc5a2FXWnBaWEpmYkdGaVpXekNybkpoYm1SdmJXbDZaVjl0YjJSbHAwUmxabUYxYkhTdGNtRnVaRzl0YVhwbFgyMXBiZ0N0Y21GdVpHOXRhWHBsWDIxaGVBQzRjbUZ1Wkc5dGFYcGxYMk4xYzNSdmJWOXpiR2xrWlhKekFxcCtjbWxuYUhSZmVXRjNncXh2Y0hScGIyNWhiRjk1WVhjdXFYSmhibVJ2YldsNlpjT3BmbXhsWm5SZmVXRjNncXh2Y0hScGIyNWhiRjk1WVhmaXFYSmhibVJ2YldsNlpjT25aR1ZzWVhsZk5BR3JZbTlrZVY5cWFYUjBaWExEcjJSbFptVnVjMmwyWlY5amFHOXJaYVpEZFhOMGIyMnNjbUZ1Wkc5dFgyTm9iMnRsdzZ4amFHOXJaVjl6Ykdsa1pYSUtyR05vYjJ0bFgyMWxkR2h2WktaRGRYTjBiMjJxWTJodmEyVmZabkp2YlJhb1kyaHZhMlZmZEc4V3JXTm9iMnRsWDNOc2FXUmxjbk1HcUdOb2IydGxNVjgyQnFONVlYZXNUR1ZtZENBdklGSnBaMmgwcUdOb2IydGxNVjgwQzZoamFHOXJaVEZmTWhhcmNtbG5hSFJmYkdsdGFYUTZzR1JsYkdGNVgzSmhibVJ2YlY5dGFXNEJyV1JsYkdGNVgyUmxabUYxYkhRQnFHbHVkbVZ5ZEdWeXdxZGtaV3hoZVY4MUFhcDVZWGRmYjJabWMyVjBBS2RrWld4aGVWOHpBYWhzWldaMFgzbGhkK2V5Y21GdVpHOXRhWHBsWDIxdlpHbG1hV1Z5d3Fka1pXeGhlVjh5QWJSa1pXeGhlVjlqZFhOMGIyMWZjMnhwWkdWeWN3S25aR1ZzWVhsZk5nR29VMjVsWVd0cGJtZUNva05VM2dBenFYSnBaMmgwWDNsaGR5V29ZMmh2YTJVeFh6RVdxMkZ3Y0d4NVgyUmxiR0Y1dzZoamFHOXJaVEZmTXc2cGVXRjNYMnhoWW1Wc3c2aGphRzlyWlRGZk5RdXNaR1ZzWVhsZmJXVjBhRzlrcGxKaGJtUnZiYXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTdmJXOWthV1pwWlhKZmIyWm1jMlYwMGY5TXFHSnZaSGxmZVdGM3c2ZGtaV3hoZVY4eEFhcHNaV1owWDJ4cGJXbDBPckJrWld4aGVWOXlZVzVrYjIxZmJXRjREcXR5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUFxM0poYm1SdmJXbDZaVjh6QUt0eVlXNWtiMjFwZW1WZk5BQ3JjbUZ1Wkc5dGFYcGxYelVBcTNKaGJtUnZiV2w2WlY4MkFLNXRiMlJwWm1sbGNsOXNZV0psYk1LdWNtRnVaRzl0YVhwbFgyMXZaR1duUkdWbVlYVnNkSzF5WVc1a2IyMXBlbVZmYldsdUFLMXlZVzVrYjIxcGVtVmZiV0Y0QUxoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1DcW41eWFXZG9kRjk1WVhlQ3JHOXdkR2x2Ym1Gc1gzbGhkeWlwY21GdVpHOXRhWHBsdzZsK2JHVm1kRjk1WVhlQ3JHOXdkR2x2Ym1Gc1gzbGhkK1dwY21GdVpHOXRhWHBsdzZka1pXeGhlVjgwQWF0aWIyUjVYMnBwZEhSbGNzT3ZaR1ZtWlc1emFYWmxYMk5vYjJ0bHBrTjFjM1J2YmF4eVlXNWtiMjFmWTJodmEyWERyR05vYjJ0bFgzTnNhV1JsY2dxc1kyaHZhMlZmYldWMGFHOWtwa04xYzNSdmJhcGphRzlyWlY5bWNtOXRGcWhqYUc5clpWOTBieGF0WTJodmEyVmZjMnhwWkdWeWN3YW9ZMmh2YTJVeFh6WVdvM2xoZDZ4TVpXWjBJQzhnVW1sbmFIU29ZMmh2YTJVeFh6UVNxR05vYjJ0bE1WOHlDNnR5YVdkb2RGOXNhVzFwZERxd1pHVnNZWGxmY21GdVpHOXRYMjFwYmdTdFpHVnNZWGxmWkdWbVlYVnNkQWFvYVc1MlpYSjBaWExDcDJSbGJHRjVYelVCcW5saGQxOXZabVp6WlhRQXAyUmxiR0Y1WHpNQnFHeGxablJmZVdGMzU3SnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTENwMlJsYkdGNVh6SUJ0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QXFka1pXeGhlVjgyQWFGVTNnQXpxWEpwWjJoMFgzbGhkeVdvWTJodmEyVXhYekVXcTJGd2NHeDVYMlJsYkdGNXc2aGphRzlyWlRGZk13NnBlV0YzWDJ4aFltVnN3NmhqYUc5clpURmZOUXVzWkdWc1lYbGZiV1YwYUc5a3BsSmhibVJ2YmF4NVlYZGZiVzlrYVdacFpYS29SR2x6WVdKc1pXU3ZiVzlrYVdacFpYSmZiMlptYzJWMDBmOU1xR0p2WkhsZmVXRjN3NmRrWld4aGVWOHhBYXBzWldaMFgyeHBiV2wwT3JCa1pXeGhlVjl5WVc1a2IyMWZiV0Y0RHF0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBcTNKaGJtUnZiV2w2WlY4ekFLdHlZVzVrYjIxcGVtVmZOQUNyY21GdVpHOXRhWHBsWHpVQXEzSmhibVJ2YldsNlpWODJBSzV0YjJScFptbGxjbDlzWVdKbGJNS3VjbUZ1Wkc5dGFYcGxYMjF2WkdXblJHVm1ZWFZzZEsxeVlXNWtiMjFwZW1WZmJXbHVBSzF5WVc1a2IyMXBlbVZmYldGNEFMaHlZVzVrYjIxcGVtVmZZM1Z6ZEc5dFgzTnNhV1JsY25NQ3FuNXlhV2RvZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHlpcGNtRnVaRzl0YVhwbHc2bCtiR1ZtZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZCtXcGNtRnVaRzl0YVhwbHc2ZGtaV3hoZVY4MEFhdGliMlI1WDJwcGRIUmxjc092WkdWbVpXNXphWFpsWDJOb2IydGxwa04xYzNSdmJheHlZVzVrYjIxZlkyaHZhMlhEckdOb2IydGxYM05zYVdSbGNncXNZMmh2YTJWZmJXVjBhRzlrcGtOMWMzUnZiYXBqYUc5clpWOW1jbTl0RnFoamFHOXJaVjkwYnhhdFkyaHZhMlZmYzJ4cFpHVnljd2FvWTJodmEyVXhYellXbzNsaGQ2eE1aV1owSUM4Z1VtbG5hSFNvWTJodmEyVXhYelFTcUdOb2IydGxNVjh5QzZ0eWFXZG9kRjlzYVcxcGREcXdaR1ZzWVhsZmNtRnVaRzl0WDIxcGJnU3RaR1ZzWVhsZlpHVm1ZWFZzZEFhb2FXNTJaWEowWlhMQ3AyUmxiR0Y1WHpVQnFubGhkMTl2Wm1aelpYUUFwMlJsYkdGNVh6TUJxR3hsWm5SZmVXRjM1N0p5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcDJSbGJHRjVYeklCdEdSbGJHRjVYMk4xYzNSdmJWOXpiR2xrWlhKekFxZGtaV3hoZVY4MkFhTkJhWEtDb2tOVTNnQXpxWEpwWjJoMFgzbGhkeHFvWTJodmEyVXhYekVLcTJGd2NHeDVYMlJsYkdGNXc2aGphRzlyWlRGZk13eXBlV0YzWDJ4aFltVnN3cWhqYUc5clpURmZOUWFzWkdWc1lYbGZiV1YwYUc5a3BsSmhibVJ2YmF4NVlYZGZiVzlrYVdacFpYS29SR2x6WVdKc1pXU3ZiVzlrYVdacFpYSmZiMlptYzJWMDBmOU1xR0p2WkhsZmVXRjN3NmRrWld4aGVWOHhBYXBzWldaMFgyeHBiV2wwT3JCa1pXeGhlVjl5WVc1a2IyMWZiV0Y0QnF0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBcTNKaGJtUnZiV2w2WlY4ekFLdHlZVzVrYjIxcGVtVmZOQUNyY21GdVpHOXRhWHBsWHpVQXEzSmhibVJ2YldsNlpWODJBSzV0YjJScFptbGxjbDlzWVdKbGJNS3VjbUZ1Wkc5dGFYcGxYMjF2WkdXblJHVm1ZWFZzZEsxeVlXNWtiMjFwZW1WZmJXbHVBSzF5WVc1a2IyMXBlbVZmYldGNEFMaHlZVzVrYjIxcGVtVmZZM1Z6ZEc5dFgzTnNhV1JsY25NQ3FuNXlhV2RvZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHg2cGNtRnVaRzl0YVhwbHc2bCtiR1ZtZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZCthcGNtRnVaRzl0YVhwbHc2ZGtaV3hoZVY4MEFhdGliMlI1WDJwcGRIUmxjc092WkdWbVpXNXphWFpsWDJOb2IydGxwa04xYzNSdmJheHlZVzVrYjIxZlkyaHZhMlhEckdOb2IydGxYM05zYVdSbGNncXNZMmh2YTJWZmJXVjBhRzlrcGtOMWMzUnZiYXBqYUc5clpWOW1jbTl0RnFoamFHOXJaVjkwYnhhdFkyaHZhMlZmYzJ4cFpHVnljd2FvWTJodmEyVXhYellSbzNsaGQ2eE1aV1owSUM4Z1VtbG5hSFNvWTJodmEyVXhYelFRcUdOb2IydGxNVjh5RnF0eWFXZG9kRjlzYVcxcGREcXdaR1ZzWVhsZmNtRnVaRzl0WDIxcGJnT3RaR1ZzWVhsZlpHVm1ZWFZzZEFHb2FXNTJaWEowWlhMQ3AyUmxiR0Y1WHpVQnFubGhkMTl2Wm1aelpYUUFwMlJsYkdGNVh6TUJxR3hsWm5SZmVXRjM2TEp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcDJSbGJHRjVYeklCdEdSbGJHRjVYMk4xYzNSdmJWOXpiR2xrWlhKekFxZGtaV3hoZVY4MkFhRlUzZ0F6cVhKcFoyaDBYM2xoZHhxb1kyaHZhMlV4WHpFS3EyRndjR3g1WDJSbGJHRjV3NmhqYUc5clpURmZNd3lwZVdGM1gyeGhZbVZzd3FoamFHOXJaVEZmTlFhc1pHVnNZWGxmYldWMGFHOWtwbEpoYm1SdmJheDVZWGRmYlc5a2FXWnBaWEtvUkdsellXSnNaV1N2Ylc5a2FXWnBaWEpmYjJabWMyVjAwZjlNcUdKdlpIbGZlV0YzdzZka1pXeGhlVjh4QWFwc1pXWjBYMnhwYldsME9yQmtaV3hoZVY5eVlXNWtiMjFmYldGNEJxdHlZVzVrYjIxcGVtVmZNUUNyY21GdVpHOXRhWHBsWHpJQXEzSmhibVJ2YldsNlpWOHpBS3R5WVc1a2IyMXBlbVZmTkFDcmNtRnVaRzl0YVhwbFh6VUFxM0poYm1SdmJXbDZaVjgyQUs1dGIyUnBabWxsY2w5c1lXSmxiTUt1Y21GdVpHOXRhWHBsWDIxdlpHV25SR1ZtWVhWc2RLMXlZVzVrYjIxcGVtVmZiV2x1QUsxeVlXNWtiMjFwZW1WZmJXRjRBTGh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUNxbjV5YVdkb2RGOTVZWGVDckc5d2RHbHZibUZzWDNsaGR4NnBjbUZ1Wkc5dGFYcGx3NmwrYkdWbWRGOTVZWGVDckc5d2RHbHZibUZzWDNsaGQrYXBjbUZ1Wkc5dGFYcGx3NmRrWld4aGVWODBBYXRpYjJSNVgycHBkSFJsY3NPdlpHVm1aVzV6YVhabFgyTm9iMnRscGtOMWMzUnZiYXh5WVc1a2IyMWZZMmh2YTJYRHJHTm9iMnRsWDNOc2FXUmxjZ3FzWTJodmEyVmZiV1YwYUc5a3BrTjFjM1J2YmFwamFHOXJaVjltY205dEZxaGphRzlyWlY5MGJ4YXRZMmh2YTJWZmMyeHBaR1Z5Y3dhb1kyaHZhMlV4WHpZUm8zbGhkNnhNWldaMElDOGdVbWxuYUhTb1kyaHZhMlV4WHpRUXFHTm9iMnRsTVY4eUZxdHlhV2RvZEY5c2FXMXBkRHF3WkdWc1lYbGZjbUZ1Wkc5dFgyMXBiZ090WkdWc1lYbGZaR1ZtWVhWc2RBR29hVzUyWlhKMFpYTENwMlJsYkdGNVh6VUJxbmxoZDE5dlptWnpaWFFBcDJSbGJHRjVYek1CcUd4bFpuUmZlV0YzNkxKeVlXNWtiMjFwZW1WZmJXOWthV1pwWlhMQ3AyUmxiR0Y1WHpJQnRHUmxiR0Y1WDJOMWMzUnZiVjl6Ykdsa1pYSnpBcWRrWld4aGVWODJBYTFCYVhJZ1EzSnZkV05vYVc1bmdxSkRWTjRBTTZseWFXZG9kRjk1WVhjbHFHTm9iMnRsTVY4eENhdGhjSEJzZVY5a1pXeGhlY09vWTJodmEyVXhYek1RcVhsaGQxOXNZV0psYk1Lb1kyaHZhMlV4WHpVTnJHUmxiR0Y1WDIxbGRHaHZaS1pTWVc1a2IyMnNlV0YzWDIxdlpHbG1hV1Z5cUVScGMyRmliR1ZrcjIxdlpHbG1hV1Z5WDI5bVpuTmxkTkgvVEtoaWIyUjVYM2xoZDhPblpHVnNZWGxmTVFHcWJHVm1kRjlzYVcxcGREcXdaR1ZzWVhsZmNtRnVaRzl0WDIxaGVBZXJjbUZ1Wkc5dGFYcGxYekVBcTNKaGJtUnZiV2w2WlY4eUFLdHlZVzVrYjIxcGVtVmZNd0NyY21GdVpHOXRhWHBsWHpRQXEzSmhibVJ2YldsNlpWODFBS3R5WVc1a2IyMXBlbVZmTmdDdWJXOWthV1pwWlhKZmJHRmlaV3pDcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU3RjbUZ1Wkc5dGFYcGxYMjFwYmdDdGNtRnVaRzl0YVhwbFgyMWhlQUM0Y21GdVpHOXRhWHBsWDJOMWMzUnZiVjl6Ykdsa1pYSnpBcXArY21sbmFIUmZlV0YzZ3F4dmNIUnBiMjVoYkY5NVlYY3FxWEpoYm1SdmJXbDZaY09wZm14bFpuUmZlV0YzZ3F4dmNIUnBiMjVoYkY5NVlYZnNxWEpoYm1SdmJXbDZaY09uWkdWc1lYbGZOQUdyWW05a2VWOXFhWFIwWlhMRHIyUmxabVZ1YzJsMlpWOWphRzlyWmFaRGRYTjBiMjJzY21GdVpHOXRYMk5vYjJ0bHc2eGphRzlyWlY5emJHbGtaWElLckdOb2IydGxYMjFsZEdodlpLWkRkWE4wYjIycVkyaHZhMlZmWm5KdmJSYW9ZMmh2YTJWZmRHOFdyV05vYjJ0bFgzTnNhV1JsY25NR3FHTm9iMnRsTVY4MkJhTjVZWGVzVEdWbWRDQXZJRkpwWjJoMHFHTm9iMnRsTVY4MENxaGphRzlyWlRGZk1oYXJjbWxuYUhSZmJHbHRhWFE2c0dSbGJHRjVYM0poYm1SdmJWOXRhVzRDcldSbGJHRjVYMlJsWm1GMWJIUUJxR2x1ZG1WeWRHVnl3cWRrWld4aGVWODFBYXA1WVhkZmIyWm1jMlYwQUtka1pXeGhlVjh6QWFoc1pXWjBYM2xoZCsreWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxZGtaV3hoZVY4eUFiUmtaV3hoZVY5amRYTjBiMjFmYzJ4cFpHVnljd0tuWkdWc1lYbGZOZ0doVk40QU02bHlhV2RvZEY5NVlYY2xxR05vYjJ0bE1WOHhDYXRoY0hCc2VWOWtaV3hoZWNPb1kyaHZhMlV4WHpNUXFYbGhkMTlzWVdKbGJNS29ZMmh2YTJVeFh6VU5yR1JsYkdGNVgyMWxkR2h2WktaU1lXNWtiMjJzZVdGM1gyMXZaR2xtYVdWeXFFUnBjMkZpYkdWa3IyMXZaR2xtYVdWeVgyOW1abk5sZE5IL1RLaGliMlI1WDNsaGQ4T25aR1ZzWVhsZk1RR3FiR1ZtZEY5c2FXMXBkRHF3WkdWc1lYbGZjbUZ1Wkc5dFgyMWhlQWVyY21GdVpHOXRhWHBsWHpFQXEzSmhibVJ2YldsNlpWOHlBS3R5WVc1a2IyMXBlbVZmTXdDcmNtRnVaRzl0YVhwbFh6UUFxM0poYm1SdmJXbDZaVjgxQUt0eVlXNWtiMjFwZW1WZk5nQ3ViVzlrYVdacFpYSmZiR0ZpWld6Q3JuSmhibVJ2YldsNlpWOXRiMlJscDBSbFptRjFiSFN0Y21GdVpHOXRhWHBsWDIxcGJnQ3RjbUZ1Wkc5dGFYcGxYMjFoZUFDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXFwK2NtbG5hSFJmZVdGM2dxeHZjSFJwYjI1aGJGOTVZWGNxcVhKaGJtUnZiV2w2WmNPcGZteGxablJmZVdGM2dxeHZjSFJwYjI1aGJGOTVZWGZzcVhKaGJtUnZiV2w2WmNPblpHVnNZWGxmTkFHclltOWtlVjlxYVhSMFpYTERyMlJsWm1WdWMybDJaVjlqYUc5clphWkRkWE4wYjIyc2NtRnVaRzl0WDJOb2IydGx3NnhqYUc5clpWOXpiR2xrWlhJS3JHTm9iMnRsWDIxbGRHaHZaS1pEZFhOMGIyMnFZMmh2YTJWZlpuSnZiUmFvWTJodmEyVmZkRzhXcldOb2IydGxYM05zYVdSbGNuTUdxR05vYjJ0bE1WODJCYU41WVhlc1RHVm1kQ0F2SUZKcFoyaDBxR05vYjJ0bE1WODBDcWhqYUc5clpURmZNaGFyY21sbmFIUmZiR2x0YVhRNnNHUmxiR0Y1WDNKaGJtUnZiVjl0YVc0Q3JXUmxiR0Y1WDJSbFptRjFiSFFCcUdsdWRtVnlkR1Z5d3Fka1pXeGhlVjgxQWFwNVlYZGZiMlptYzJWMEFLZGtaV3hoZVY4ekFhaHNaV1owWDNsaGQrK3ljbUZ1Wkc5dGFYcGxYMjF2WkdsbWFXVnl3cWRrWld4aGVWOHlBYlJrWld4aGVWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLblpHVnNZWGxmTmdHblRXRnVkV0ZzYzRLaVExVGVBRE9wY21sbmFIUmZlV0YzQUtoamFHOXJaVEZmTVFHcllYQndiSGxmWkdWc1lYbkNxR05vYjJ0bE1WOHpBYWw1WVhkZmJHRmlaV3pDcUdOb2IydGxNVjgxQWF4a1pXeGhlVjl0WlhSb2IyU25SR1ZtWVhWc2RLeDVZWGRmYlc5a2FXWnBaWEtvUkdsellXSnNaV1N2Ylc5a2FXWnBaWEpmYjJabWMyVjAwZjlNcUdKdlpIbGZlV0YzdzZka1pXeGhlVjh4QWFwc1pXWjBYMnhwYldsME9yQmtaV3hoZVY5eVlXNWtiMjFmYldGNEFhdHlZVzVrYjIxcGVtVmZNUUNyY21GdVpHOXRhWHBsWHpJQXEzSmhibVJ2YldsNlpWOHpBS3R5WVc1a2IyMXBlbVZmTkFDcmNtRnVaRzl0YVhwbFh6VUFxM0poYm1SdmJXbDZaVjgyQUs1dGIyUnBabWxsY2w5c1lXSmxiTUt1Y21GdVpHOXRhWHBsWDIxdlpHV25SR1ZtWVhWc2RLMXlZVzVrYjIxcGVtVmZiV2x1QUsxeVlXNWtiMjFwZW1WZmJXRjRBTGh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUNxbjV5YVdkb2RGOTVZWGVDckc5d2RHbHZibUZzWDNsaGR3Q3BjbUZ1Wkc5dGFYcGx3cWwrYkdWbWRGOTVZWGVDckc5d2RHbHZibUZzWDNsaGR3Q3BjbUZ1Wkc5dGFYcGx3cWRrWld4aGVWODBBYXRpYjJSNVgycHBkSFJsY3NLdlpHVm1aVzV6YVhabFgyTm9iMnRscGtOMWMzUnZiYXh5WVc1a2IyMWZZMmh2YTJYQ3JHTm9iMnRsWDNOc2FXUmxjZ3FzWTJodmEyVmZiV1YwYUc5a3AwUmxabUYxYkhTcVkyaHZhMlZmWm5KdmJSYW9ZMmh2YTJWZmRHOFdyV05vYjJ0bFgzTnNhV1JsY25NQ3FHTm9iMnRsTVY4MkFhTjVZWGVrVTI5c2I2aGphRzlyWlRGZk5BR29ZMmh2YTJVeFh6SUJxM0pwWjJoMFgyeHBiV2wwT3JCa1pXeGhlVjl5WVc1a2IyMWZiV2x1QWExa1pXeGhlVjlrWldaaGRXeDBBYWhwYm5abGNuUmxjc09uWkdWc1lYbGZOUUdxZVdGM1gyOW1abk5sZEFDblpHVnNZWGxmTXdHb2JHVm1kRjk1WVhjQXNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzS25aR1ZzWVhsZk1nRzBaR1ZzWVhsZlkzVnpkRzl0WDNOc2FXUmxjbk1DcDJSbGJHRjVYellCb1ZUZUFET3BjbWxuYUhSZmVXRjNBS2hqYUc5clpURmZNUUdyWVhCd2JIbGZaR1ZzWVhuQ3FHTm9iMnRsTVY4ekFhbDVZWGRmYkdGaVpXekNxR05vYjJ0bE1WODFBYXhrWld4aGVWOXRaWFJvYjJTblJHVm1ZWFZzZEt4NVlYZGZiVzlrYVdacFpYS29SR2x6WVdKc1pXU3ZiVzlrYVdacFpYSmZiMlptYzJWMDBmOU1xR0p2WkhsZmVXRjN3NmRrWld4aGVWOHhBYXBzWldaMFgyeHBiV2wwT3JCa1pXeGhlVjl5WVc1a2IyMWZiV0Y0QWF0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBcTNKaGJtUnZiV2w2WlY4ekFLdHlZVzVrYjIxcGVtVmZOQUNyY21GdVpHOXRhWHBsWHpVQXEzSmhibVJ2YldsNlpWODJBSzV0YjJScFptbGxjbDlzWVdKbGJNS3VjbUZ1Wkc5dGFYcGxYMjF2WkdXblJHVm1ZWFZzZEsxeVlXNWtiMjFwZW1WZmJXbHVBSzF5WVc1a2IyMXBlbVZmYldGNEFMaHlZVzVrYjIxcGVtVmZZM1Z6ZEc5dFgzTnNhV1JsY25NQ3FuNXlhV2RvZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxbCtiR1ZtZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxZGtaV3hoZVY4MEFhdGliMlI1WDJwcGRIUmxjc0t2WkdWbVpXNXphWFpsWDJOb2IydGxwa04xYzNSdmJheHlZVzVrYjIxZlkyaHZhMlhDckdOb2IydGxYM05zYVdSbGNncXNZMmh2YTJWZmJXVjBhRzlrcDBSbFptRjFiSFNxWTJodmEyVmZabkp2YlJhb1kyaHZhMlZmZEc4V3JXTm9iMnRsWDNOc2FXUmxjbk1DcUdOb2IydGxNVjgyQWFONVlYZWtVMjlzYjZoamFHOXJaVEZmTkFHb1kyaHZhMlV4WHpJQnEzSnBaMmgwWDJ4cGJXbDBPckJrWld4aGVWOXlZVzVrYjIxZmJXbHVBYTFrWld4aGVWOWtaV1poZFd4MEFhaHBiblpsY25SbGNzT25aR1ZzWVhsZk5RR3FlV0YzWDI5bVpuTmxkQUNuWkdWc1lYbGZNd0dvYkdWbWRGOTVZWGNBc25KaGJtUnZiV2w2WlY5dGIyUnBabWxsY3NLblpHVnNZWGxmTWdHMFpHVnNZWGxmWTNWemRHOXRYM05zYVdSbGNuTUNwMlJsYkdGNVh6WUJxVk5oWm1VZ1NHVmhaSUtpUTFUZUFET3BjbWxuYUhSZmVXRjNBS2hqYUc5clpURmZNUUdyWVhCd2JIbGZaR1ZzWVhuQ3FHTm9iMnRsTVY4ekFhbDVZWGRmYkdGaVpXekNxR05vYjJ0bE1WODFBYXhrWld4aGVWOXRaWFJvYjJTblJHVm1ZWFZzZEt4NVlYZGZiVzlrYVdacFpYS21UMlptYzJWMHIyMXZaR2xtYVdWeVgyOW1abk5sZFB1b1ltOWtlVjk1WVhmRHAyUmxiR0Y1WHpFQnFteGxablJmYkdsdGFYUWxzR1JsYkdGNVgzSmhibVJ2YlY5dFlYZ0JxM0poYm1SdmJXbDZaVjh4QUt0eVlXNWtiMjFwZW1WZk1nQ3JjbUZ1Wkc5dGFYcGxYek1BcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOUUNyY21GdVpHOXRhWHBsWHpZQXJtMXZaR2xtYVdWeVgyeGhZbVZzd3E1eVlXNWtiMjFwZW1WZmJXOWtaYWRFWldaaGRXeDByWEpoYm1SdmJXbDZaVjl0YVc0QXJYSmhibVJ2YldsNlpWOXRZWGdBdUhKaGJtUnZiV2w2WlY5amRYTjBiMjFmYzJ4cFpHVnljd0txZm5KcFoyaDBYM2xoZDRLc2IzQjBhVzl1WVd4ZmVXRjNBS2x5WVc1a2IyMXBlbVhDcVg1c1pXWjBYM2xoZDRLc2IzQjBhVzl1WVd4ZmVXRjNBS2x5WVc1a2IyMXBlbVhDcDJSbGJHRjVYelFCcTJKdlpIbGZhbWwwZEdWeXdxOWtaV1psYm5OcGRtVmZZMmh2YTJXblJHVm1ZWFZzZEt4eVlXNWtiMjFmWTJodmEyWENyR05vYjJ0bFgzTnNhV1JsY2hDc1kyaHZhMlZmYldWMGFHOWtwMFJsWm1GMWJIU3FZMmh2YTJWZlpuSnZiUmFvWTJodmEyVmZkRzhXcldOb2IydGxYM05zYVdSbGNuTUNxR05vYjJ0bE1WODJBYU41WVhla1UyOXNiNmhqYUc5clpURmZOQUdvWTJodmEyVXhYeklCcTNKcFoyaDBYMnhwYldsMEE3QmtaV3hoZVY5eVlXNWtiMjFmYldsdUFhMWtaV3hoZVY5a1pXWmhkV3gwQWFocGJuWmxjblJsY3NPblpHVnNZWGxmTlFHcWVXRjNYMjltWm5ObGRQYW5aR1ZzWVhsZk13R29iR1ZtZEY5NVlYY0FzbkpoYm1SdmJXbDZaVjl0YjJScFptbGxjc0tuWkdWc1lYbGZNZ0cwWkdWc1lYbGZZM1Z6ZEc5dFgzTnNhV1JsY25NQ3AyUmxiR0Y1WHpZQm9WVGVBRE9wY21sbmFIUmZlV0YzQUtoamFHOXJaVEZmTVFHcllYQndiSGxmWkdWc1lYbkNxR05vYjJ0bE1WOHpBYWw1WVhkZmJHRmlaV3pDcUdOb2IydGxNVjgxQWF4a1pXeGhlVjl0WlhSb2IyU25SR1ZtWVhWc2RLeDVZWGRmYlc5a2FXWnBaWEtvUkdsellXSnNaV1N2Ylc5a2FXWnBaWEpmYjJabWMyVjAwZjlNcUdKdlpIbGZlV0YzdzZka1pXeGhlVjh4QWFwc1pXWjBYMnhwYldsMEFiQmtaV3hoZVY5eVlXNWtiMjFmYldGNEFhdHlZVzVrYjIxcGVtVmZNUUNyY21GdVpHOXRhWHBsWHpJQXEzSmhibVJ2YldsNlpWOHpBS3R5WVc1a2IyMXBlbVZmTkFDcmNtRnVaRzl0YVhwbFh6VUFxM0poYm1SdmJXbDZaVjgyQUs1dGIyUnBabWxsY2w5c1lXSmxiTUt1Y21GdVpHOXRhWHBsWDIxdlpHV25SR1ZtWVhWc2RLMXlZVzVrYjIxcGVtVmZiV2x1QUsxeVlXNWtiMjFwZW1WZmJXRjRBTGh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUNxbjV5YVdkb2RGOTVZWGVDckc5d2RHbHZibUZzWDNsaGR3Q3BjbUZ1Wkc5dGFYcGx3cWwrYkdWbWRGOTVZWGVDckc5d2RHbHZibUZzWDNsaGR3Q3BjbUZ1Wkc5dGFYcGx3cWRrWld4aGVWODBBYXRpYjJSNVgycHBkSFJsY3NLdlpHVm1aVzV6YVhabFgyTm9iMnRscDBSbFptRjFiSFNzY21GdVpHOXRYMk5vYjJ0bHdxeGphRzlyWlY5emJHbGtaWElRckdOb2IydGxYMjFsZEdodlpLZEVaV1poZFd4MHFtTm9iMnRsWDJaeWIyMFdxR05vYjJ0bFgzUnZGcTFqYUc5clpWOXpiR2xrWlhKekFxaGphRzlyWlRGZk5nR2plV0YzcEZOdmJHK29ZMmh2YTJVeFh6UUJxR05vYjJ0bE1WOHlBYXR5YVdkb2RGOXNhVzFwZEFHd1pHVnNZWGxmY21GdVpHOXRYMjFwYmdHdFpHVnNZWGxmWkdWbVlYVnNkQUdvYVc1MlpYSjBaWExDcDJSbGJHRjVYelVCcW5saGQxOXZabVp6WlhRQXAyUmxiR0Y1WHpNQnFHeGxablJmZVdGM0FMSnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTENwMlJsYkdGNVh6SUJ0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QXFka1pXeGhlVjgyQWF4R2NtVmxjM1JoYm1ScGJtZUNva05VM2dBenFYSnBaMmgwWDNsaGR3Q29ZMmh2YTJVeFh6RUJxMkZ3Y0d4NVgyUmxiR0Y1d3FoamFHOXJaVEZmTXdHcGVXRjNYMnhoWW1Wc3dxaGphRzlyWlRGZk5RR3NaR1ZzWVhsZmJXVjBhRzlrcDBSbFptRjFiSFNzZVdGM1gyMXZaR2xtYVdWeXFFUnBjMkZpYkdWa3IyMXZaR2xtYVdWeVgyOW1abk5sZE5IL1RLaGliMlI1WDNsaGQ4T25aR1ZzWVhsZk1RR3FiR1ZtZEY5c2FXMXBkRHF3WkdWc1lYbGZjbUZ1Wkc5dFgyMWhlQUdyY21GdVpHOXRhWHBsWHpFQXEzSmhibVJ2YldsNlpWOHlBS3R5WVc1a2IyMXBlbVZmTXdDcmNtRnVaRzl0YVhwbFh6UUFxM0poYm1SdmJXbDZaVjgxQUt0eVlXNWtiMjFwZW1WZk5nQ3ViVzlrYVdacFpYSmZiR0ZpWld6Q3JuSmhibVJ2YldsNlpWOXRiMlJscDBSbFptRjFiSFN0Y21GdVpHOXRhWHBsWDIxcGJnQ3RjbUZ1Wkc5dGFYcGxYMjFoZUFDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXFwK2NtbG5hSFJmZVdGM2dxeHZjSFJwYjI1aGJGOTVZWGNBcVhKaGJtUnZiV2w2WmNLcGZteGxablJmZVdGM2dxeHZjSFJwYjI1aGJGOTVZWGNBcVhKaGJtUnZiV2w2WmNLblpHVnNZWGxmTkFHclltOWtlVjlxYVhSMFpYTERyMlJsWm1WdWMybDJaVjlqYUc5clphWkRkWE4wYjIyc2NtRnVaRzl0WDJOb2IydGx3cXhqYUc5clpWOXpiR2xrWlhJS3JHTm9iMnRsWDIxbGRHaHZaS2RFWldaaGRXeDBxbU5vYjJ0bFgyWnliMjBXcUdOb2IydGxYM1J2RnExamFHOXJaVjl6Ykdsa1pYSnpBcWhqYUc5clpURmZOZ0dqZVdGM3BGTnZiRytvWTJodmEyVXhYelFCcUdOb2IydGxNVjh5QWF0eWFXZG9kRjlzYVcxcGREcXdaR1ZzWVhsZmNtRnVaRzl0WDIxcGJnR3RaR1ZzWVhsZlpHVm1ZWFZzZEFHb2FXNTJaWEowWlhMQ3AyUmxiR0Y1WHpVQnFubGhkMTl2Wm1aelpYUUFwMlJsYkdGNVh6TUJxR3hsWm5SZmVXRjNBTEp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcDJSbGJHRjVYeklCdEdSbGJHRjVYMk4xYzNSdmJWOXpiR2xrWlhKekFxZGtaV3hoZVY4MkFhRlUzZ0F6cVhKcFoyaDBYM2xoZHdDb1kyaHZhMlV4WHpFQnEyRndjR3g1WDJSbGJHRjV3cWhqYUc5clpURmZNd0dwZVdGM1gyeGhZbVZzd3FoamFHOXJaVEZmTlFHc1pHVnNZWGxmYldWMGFHOWtwMFJsWm1GMWJIU3NlV0YzWDIxdlpHbG1hV1Z5cUVScGMyRmliR1ZrcjIxdlpHbG1hV1Z5WDI5bVpuTmxkTkgvVEtoaWIyUjVYM2xoZDhPblpHVnNZWGxmTVFHcWJHVm1kRjlzYVcxcGREcXdaR1ZzWVhsZmNtRnVaRzl0WDIxaGVBR3JjbUZ1Wkc5dGFYcGxYekVBcTNKaGJtUnZiV2w2WlY4eUFLdHlZVzVrYjIxcGVtVmZNd0NyY21GdVpHOXRhWHBsWHpRQXEzSmhibVJ2YldsNlpWODFBS3R5WVc1a2IyMXBlbVZmTmdDdWJXOWthV1pwWlhKZmJHRmlaV3pDcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU3RjbUZ1Wkc5dGFYcGxYMjFwYmdDdGNtRnVaRzl0YVhwbFgyMWhlQUM0Y21GdVpHOXRhWHBsWDJOMWMzUnZiVjl6Ykdsa1pYSnpBcXArY21sbmFIUmZlV0YzZ3F4dmNIUnBiMjVoYkY5NVlYY0FxWEpoYm1SdmJXbDZaY0twZm14bFpuUmZlV0YzZ3F4dmNIUnBiMjVoYkY5NVlYY0FxWEpoYm1SdmJXbDZaY0tuWkdWc1lYbGZOQUdyWW05a2VWOXFhWFIwWlhMRHIyUmxabVZ1YzJsMlpWOWphRzlyWmFaRGRYTjBiMjJzY21GdVpHOXRYMk5vYjJ0bHdxeGphRzlyWlY5emJHbGtaWElLckdOb2IydGxYMjFsZEdodlpLZEVaV1poZFd4MHFtTm9iMnRsWDJaeWIyMFdxR05vYjJ0bFgzUnZGcTFqYUc5clpWOXpiR2xrWlhKekFxaGphRzlyWlRGZk5nR2plV0YzcEZOdmJHK29ZMmh2YTJVeFh6UUJxR05vYjJ0bE1WOHlBYXR5YVdkb2RGOXNhVzFwZERxd1pHVnNZWGxmY21GdVpHOXRYMjFwYmdHdFpHVnNZWGxmWkdWbVlYVnNkQUdvYVc1MlpYSjBaWExDcDJSbGJHRjVYelVCcW5saGQxOXZabVp6WlhRQXAyUmxiR0Y1WHpNQnFHeGxablJmZVdGM0FMSnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTENwMlJsYkdGNVh6SUJ0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QXFka1pXeGhlVjgyQWFWMFpXRnRjd0dvWW5KbFlXdGZiR09DcFhOMFlYUmxtcWhUZEdGdVpHbHVaNmRTZFc1dWFXNW5wMU5zYjNkcGJtZXBRM0p2ZFdOb2FXNW5xRk51WldGcmFXNW5vMEZwY3ExQmFYSWdRM0p2ZFdOb2FXNW5yRVp5WldWemRHRnVaR2x1WjZkTllXNTFZV3h6b1g2cWFHbGtaVjl6YUc5MGM2aENjbVZoYXlCTVE2ZHZjSFJwYjI1emc2cCtjMkZtWlY5b1pXRmtncXBqYjI1a2FYUnBiMjV6azlrbzRvQ0tCM3RNYVc1cklFRmpkR2wyWlgzdmc2Y0hSRVZHUVZWTVZDRGlnSXBVWVhObGN1S0FpdGtvNG9DS0IzdE1hVzVySUVGamRHbDJaWDN2bkp3SFJFVkdRVlZNVkNEaWdJcExibWxtWmVLQWlxRitwbWhsYVdkb2REeXBjMkZtWlY5b1pXRmt3NmwzWVhKdGRYQmZZV0hDcVdOdmJtUnBkR2x2YmdlbVoyeHZZbUZzZzZkamIyNW1hV2R6Z3FSc2FYTjBCYVZwYm5CMWRLTnVaWGVwY0hKdmJXOTBhVzl1Z2F0aFltOTFkRjlqYjIxaWJ3R3BkMkYwWlhKdFlYSnJnYVZzWVdKbGJJYXFkR1Y0ZEY5amIyeHZjcWtqUmtaR1JrWkdSa2FsYVc1d2RYVFpLdEdESU5DODBMWFF2ZEdQSU5DMTBZSFJndEdNSU5HQzBMWFJoZEM5MExqUXV0QzRJR1p2Ym5ROU5LVmpiRzlqYTJTb1ozSmhaR2xsYm5URHJtZHlZV1JwWlc1MFgyTnZiRzl5azZORmJtU3BJMFpHUmtaR1JrWkdvWDZsWTI5c2IzS1RwbEJ5WldacGVLa2pRek00T0RnNFJrYWhmcVZ2ZEdobGNvR3FiRzluWDJWMlpXNTBjNE9zWkdGdFlXZGxYMlJsWVd4MHc2bHdkWEpqYUdGelpYUERwV052Ykc5eWs2Uk5ZV2x1cVNOQk1rRXpRa0ZHUnFGK6ZhdXRob3Knbm9wb2ludKRkYXRlqzA3LzA5IDE3OjQ5"
        }, 
        [2] = {
            name = "Unrivaled (xo-yaw)", 
            str = "g6RkYXRlqzA3LzA4IDE1OjAxpmF1dGhvcqdub3BvaW50pmNvbmZpZ9pJXGdhaGxiR1Z0Wlc1MGM0V21aMnh2WW1Gc2c2bHdjbTl0YjNScGIyNkJxMkZpYjNWMFgyTnZiV0p2QWFkamIyNW1hV2R6Z3FSc2FYTjBCYVZwYm5CMWRLbFZibkpwZG1Gc1pXU3BkMkYwWlhKdFlYSnJnYVZzWVdKbGJJYWxhVzV3ZFhUWkt0R0RJTkM4MExYUXZkR1BJTkMxMFlIUmd0R01JTkdDMExYUmhkQzkwTGpRdXRDNElHWnZiblE5Tks1bmNtRmthV1Z1ZEY5amIyeHZjcE9qUlc1a3FTTkdSa1pHUmtaR1JxRitwV05zYjJOclpLcDBaWGgwWDJOdmJHOXlxU05HUmtaR1JrWkdScVZqYjJ4dmNwT21VSEpsWm1sNHFTTkRNemc0T0RoR1JxRitxR2R5WVdScFpXNTB3NlJ0YVhOamc2aHRiM1psYldWdWRJZXZaV1JuWlY5eGRXbGphMTl6ZEc5d3dyVjFibXh2WTJ0ZlptRnJaV1IxWTJ0ZmMzQmxaV1REcTJaaGMzUmZiR0ZrWkdWeXc3QitaM0psYm1Ga1pWOXlaV3hsWVhObGdhWmtZVzFoWjJVdHMyWnlaV1Y2WlhScGJXVmZabUZyWldSMVkydkRybTV2WDJaaGJHeGZaR0Z0WVdkbHc2OW5jbVZ1WVdSbFgzSmxiR1ZoYzJYRHFtRnVhVzFoZEdsdmJuT0NxMnhsWjE5aWNtVmhhMlZ5d3FsaWIyUjVYMnhsWVc1a3BuTm9ZWEpsWklLa2JHOW5iOE91WTJobFlYUmZjbVYyWldGc1pYTERwbUZ1WjJ4bGM0YW5ZblZwYkdSbGNvcW9VMjVsWVd0cGJtZUNvVlRlQUN1cGNtbG5hSFJmZVdGM0txdGhjSEJzZVY5a1pXeGhlY0tuWkdWc1lYbGZOUUdzZVdGM1gyMXZaR2xtYVdWeXFFUnBjMkZpYkdWa3IyMXZaR2xtYVdWeVgyOW1abk5sZE5IL1RLVnNZV0psYklXdVkzVnpkRzl0WDNOc2FXUmxjbk1DcDJSbFptRjFiSFFCcG0xbGRHaHZaS1pTWVc1a2IyMnFjbUZ1Wkc5dFgyMXBiZ1NxY21GdVpHOXRYMjFoZUE2blpHVnNZWGxmTmdHcWJHVm1kRjlzYVcxcGREcW9ZMmh2YTJVeFh6SUxxM0pwWjJoMFgyeHBiV2wwT3FoamFHOXJaVEZmTkJLb1kyaHZhMlV4WHpVTHFHTm9iMnRsTVY4MkZySnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTENybkpoYm1SdmJXbDZaVjl0YjJSbHAwUmxabUYxYkhTb2FXNTJaWEowWlhMQ3JYSmhibVJ2YldsNlpWOXRZWGdBcTNKaGJtUnZiV2w2WlY4eEFLdHlZVzVrYjIxcGVtVmZNZ0NyY21GdVpHOXRhWHBsWHpNQXEzSmhibVJ2YldsNlpWODBBS3R5WVc1a2IyMXBlbVZmTlFDcmNtRnVaRzl0YVhwbFh6WUFyMlJsWm1WdWMybDJaVjlqYUc5clphWkRkWE4wYjIyc2NtRnVaRzl0WDJOb2IydGx3NnhqYUc5clpWOXpiR2xrWlhJS3JHTm9iMnRsWDIxbGRHaHZaS1pEZFhOMGIyMnFZMmh2YTJWZlpuSnZiUmFuWkdWc1lYbGZNUUd0WTJodmEyVmZjMnhwWkdWeWN3YW5aR1ZzWVhsZk1nR29ZMmh2YTJVeFh6TU9xR05vYjJ0bE1WOHhGcU41WVhlc1RHVm1kQ0F2SUZKcFoyaDBxR05vYjJ0bFgzUnZGcWRrWld4aGVWOHpBYXRpYjJSNVgycHBkSFJsY3NPb1ltOWtlVjk1WVhmRHJYSmhibVJ2YldsNlpWOXRhVzRBcW5saGQxOXZabVp6WlhRQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLb2JHVm1kRjk1WVhmdHAyUmxiR0Y1WHpRQm9rTlUzZ0FycVhKcFoyaDBYM2xoZHlxcllYQndiSGxmWkdWc1lYbkNwMlJsYkdGNVh6VUJySGxoZDE5dGIyUnBabWxsY3FoRWFYTmhZbXhsWks5dGIyUnBabWxsY2w5dlptWnpaWFRSLzB5bGJHRmlaV3lGcm1OMWMzUnZiVjl6Ykdsa1pYSnpBcWRrWldaaGRXeDBBYVp0WlhSb2IyU21VbUZ1Wkc5dHFuSmhibVJ2YlY5dGFXNEVxbkpoYm1SdmJWOXRZWGdPcDJSbGJHRjVYellCcW14bFpuUmZiR2x0YVhRNnFHTm9iMnRsTVY4eUM2dHlhV2RvZEY5c2FXMXBkRHFvWTJodmEyVXhYelFTcUdOb2IydGxNVjgxQzZoamFHOXJaVEZmTmhheWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwcUdsdWRtVnlkR1Z5d3ExeVlXNWtiMjFwZW1WZmJXRjRBS3R5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUFxM0poYm1SdmJXbDZaVjh6QUt0eVlXNWtiMjFwZW1WZk5BQ3JjbUZ1Wkc5dGFYcGxYelVBcTNKaGJtUnZiV2w2WlY4MkFLOWtaV1psYm5OcGRtVmZZMmh2YTJXbVEzVnpkRzl0ckhKaGJtUnZiVjlqYUc5clpjT3NZMmh2YTJWZmMyeHBaR1Z5Q3F4amFHOXJaVjl0WlhSb2IyU21RM1Z6ZEc5dHFtTm9iMnRsWDJaeWIyMFdwMlJsYkdGNVh6RUJyV05vYjJ0bFgzTnNhV1JsY25NR3AyUmxiR0Y1WHpJQnFHTm9iMnRsTVY4ekRxaGphRzlyWlRGZk1SYWplV0YzckV4bFpuUWdMeUJTYVdkb2RLaGphRzlyWlY5MGJ4YW5aR1ZzWVhsZk13R3JZbTlrZVY5cWFYUjBaWExEcUdKdlpIbGZlV0YzdzYxeVlXNWtiMjFwZW1WZmJXbHVBS3A1WVhkZmIyWm1jMlYwQUxoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1DcUd4bFpuUmZlV0YzN2Fka1pXeGhlVjgwQWFOQmFYS0NvVlRlQUN1cGNtbG5hSFJmZVdGM0o2dGhjSEJzZVY5a1pXeGhlY09uWkdWc1lYbGZOUUdzZVdGM1gyMXZaR2xtYVdWeXFFUnBjMkZpYkdWa3IyMXZaR2xtYVdWeVgyOW1abk5sZE5IL1RLVnNZV0psYklXdVkzVnpkRzl0WDNOc2FXUmxjbk1DcDJSbFptRjFiSFFCcG0xbGRHaHZaS1pTWVc1a2IyMnFjbUZ1Wkc5dFgyMXBiZ0dxY21GdVpHOXRYMjFoZUFPblpHVnNZWGxmTmdHcWJHVm1kRjlzYVcxcGREcW9ZMmh2YTJVeFh6SVdxM0pwWjJoMFgyeHBiV2wwT3FoamFHOXJaVEZmTkJDb1kyaHZhMlV4WHpVR3FHTm9iMnRsTVY4MkViSnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTENybkpoYm1SdmJXbDZaVjl0YjJSbHAwUmxabUYxYkhTb2FXNTJaWEowWlhMQ3JYSmhibVJ2YldsNlpWOXRZWGdBcTNKaGJtUnZiV2w2WlY4eEFLdHlZVzVrYjIxcGVtVmZNZ0NyY21GdVpHOXRhWHBsWHpNQXEzSmhibVJ2YldsNlpWODBBS3R5WVc1a2IyMXBlbVZmTlFDcmNtRnVaRzl0YVhwbFh6WUFyMlJsWm1WdWMybDJaVjlqYUc5clphWkRkWE4wYjIyc2NtRnVaRzl0WDJOb2IydGx3NnhqYUc5clpWOXpiR2xrWlhJS3JHTm9iMnRsWDIxbGRHaHZaS1pEZFhOMGIyMnFZMmh2YTJWZlpuSnZiUmFuWkdWc1lYbGZNUUd0WTJodmEyVmZjMnhwWkdWeWN3YW5aR1ZzWVhsZk1nR29ZMmh2YTJVeFh6TU1xR05vYjJ0bE1WOHhDcU41WVhlc1RHVm1kQ0F2SUZKcFoyaDBxR05vYjJ0bFgzUnZGcWRrWld4aGVWOHpBYXRpYjJSNVgycHBkSFJsY3NPb1ltOWtlVjk1WVhmRHJYSmhibVJ2YldsNlpWOXRhVzRBcW5saGQxOXZabVp6WlhRQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLb2JHVm1kRjk1WVhmeXAyUmxiR0Y1WHpRQm9rTlUzZ0FycVhKcFoyaDBYM2xoZHllcllYQndiSGxmWkdWc1lYbkRwMlJsYkdGNVh6VUJySGxoZDE5dGIyUnBabWxsY3FoRWFYTmhZbXhsWks5dGIyUnBabWxsY2w5dlptWnpaWFRSLzB5bGJHRmlaV3lGcm1OMWMzUnZiVjl6Ykdsa1pYSnpBcWRrWldaaGRXeDBBYVp0WlhSb2IyU21VbUZ1Wkc5dHFuSmhibVJ2YlY5dGFXNEJxbkpoYm1SdmJWOXRZWGdEcDJSbGJHRjVYellCcW14bFpuUmZiR2x0YVhRNnFHTm9iMnRsTVY4eUZxdHlhV2RvZEY5c2FXMXBkRHFvWTJodmEyVXhYelFRcUdOb2IydGxNVjgxQnFoamFHOXJaVEZmTmhHeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwcUdsdWRtVnlkR1Z5d3ExeVlXNWtiMjFwZW1WZmJXRjRBS3R5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUFxM0poYm1SdmJXbDZaVjh6QUt0eVlXNWtiMjFwZW1WZk5BQ3JjbUZ1Wkc5dGFYcGxYelVBcTNKaGJtUnZiV2w2WlY4MkFLOWtaV1psYm5OcGRtVmZZMmh2YTJXbVEzVnpkRzl0ckhKaGJtUnZiVjlqYUc5clpjT3NZMmh2YTJWZmMyeHBaR1Z5Q3F4amFHOXJaVjl0WlhSb2IyU21RM1Z6ZEc5dHFtTm9iMnRsWDJaeWIyMFdwMlJsYkdGNVh6RUJyV05vYjJ0bFgzTnNhV1JsY25NR3AyUmxiR0Y1WHpJQnFHTm9iMnRsTVY4ekRLaGphRzlyWlRGZk1RcWplV0YzckV4bFpuUWdMeUJTYVdkb2RLaGphRzlyWlY5MGJ4YW5aR1ZzWVhsZk13R3JZbTlrZVY5cWFYUjBaWExEcUdKdlpIbGZlV0YzdzYxeVlXNWtiMjFwZW1WZmJXbHVBS3A1WVhkZmIyWm1jMlYwQUxoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1DcUd4bFpuUmZlV0YzOHFka1pXeGhlVjgwQWExQmFYSWdRM0p2ZFdOb2FXNW5ncUZVM2dBcnFYSnBaMmgwWDNsaGR5YXJZWEJ3YkhsZlpHVnNZWG5DcDJSbGJHRjVYelVCckhsaGQxOXRiMlJwWm1sbGNxaEVhWE5oWW14bFpLOXRiMlJwWm1sbGNsOXZabVp6WlhUUi8weWxiR0ZpWld5RnJtTjFjM1J2YlY5emJHbGtaWEp6QXFka1pXWmhkV3gwQWFadFpYUm9iMlNtVW1GdVpHOXRxbkpoYm1SdmJWOXRhVzRDcW5KaGJtUnZiVjl0WVhnSHAyUmxiR0Y1WHpZQnFteGxablJmYkdsdGFYUTZxR05vYjJ0bE1WOHlGcXR5YVdkb2RGOXNhVzFwZERxb1kyaHZhMlV4WHpRS3FHTm9iMnRsTVY4MURhaGphRzlyWlRGZk5nV3ljbUZ1Wkc5dGFYcGxYMjF2WkdsbWFXVnl3cTV5WVc1a2IyMXBlbVZmYlc5a1phZEVaV1poZFd4MHFHbHVkbVZ5ZEdWeXdxMXlZVzVrYjIxcGVtVmZiV0Y0QUt0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBcTNKaGJtUnZiV2w2WlY4ekFLdHlZVzVrYjIxcGVtVmZOQUNyY21GdVpHOXRhWHBsWHpVQXEzSmhibVJ2YldsNlpWODJBSzlrWldabGJuTnBkbVZmWTJodmEyV21RM1Z6ZEc5dHJISmhibVJ2YlY5amFHOXJaY09zWTJodmEyVmZjMnhwWkdWeUNxeGphRzlyWlY5dFpYUm9iMlNtUTNWemRHOXRxbU5vYjJ0bFgyWnliMjBXcDJSbGJHRjVYekVCcldOb2IydGxYM05zYVdSbGNuTUdwMlJsYkdGNVh6SUJxR05vYjJ0bE1WOHpFS2hqYUc5clpURmZNUW1qZVdGM3JFeGxablFnTHlCU2FXZG9kS2hqYUc5clpWOTBieGFuWkdWc1lYbGZNd0dyWW05a2VWOXFhWFIwWlhMRHFHSnZaSGxmZVdGM3c2MXlZVzVrYjIxcGVtVmZiV2x1QUtwNVlYZGZiMlptYzJWMEFMaHlZVzVrYjIxcGVtVmZZM1Z6ZEc5dFgzTnNhV1JsY25NQ3FHeGxablJmZVdGMzc2ZGtaV3hoZVY4MEFhSkRWTjRBSzZseWFXZG9kRjk1WVhjbXEyRndjR3g1WDJSbGJHRjV3cWRrWld4aGVWODFBYXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTdmJXOWthV1pwWlhKZmIyWm1jMlYwMGY5TXBXeGhZbVZzaGE1amRYTjBiMjFmYzJ4cFpHVnljd0tuWkdWbVlYVnNkQUdtYldWMGFHOWtwbEpoYm1SdmJhcHlZVzVrYjIxZmJXbHVBcXB5WVc1a2IyMWZiV0Y0QjZka1pXeGhlVjgyQWFwc1pXWjBYMnhwYldsME9xaGphRzlyWlRGZk1oYXJjbWxuYUhSZmJHbHRhWFE2cUdOb2IydGxNVjgwQ3FoamFHOXJaVEZmTlEyb1kyaHZhMlV4WHpZRnNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzS3VjbUZ1Wkc5dGFYcGxYMjF2WkdXblJHVm1ZWFZzZEtocGJuWmxjblJsY3NLdGNtRnVaRzl0YVhwbFgyMWhlQUNyY21GdVpHOXRhWHBsWHpFQXEzSmhibVJ2YldsNlpWOHlBS3R5WVc1a2IyMXBlbVZmTXdDcmNtRnVaRzl0YVhwbFh6UUFxM0poYm1SdmJXbDZaVjgxQUt0eVlXNWtiMjFwZW1WZk5nQ3ZaR1ZtWlc1emFYWmxYMk5vYjJ0bHBrTjFjM1J2YmF4eVlXNWtiMjFmWTJodmEyWERyR05vYjJ0bFgzTnNhV1JsY2dxc1kyaHZhMlZmYldWMGFHOWtwa04xYzNSdmJhcGphRzlyWlY5bWNtOXRGcWRrWld4aGVWOHhBYTFqYUc5clpWOXpiR2xrWlhKekJxZGtaV3hoZVY4eUFhaGphRzlyWlRGZk14Q29ZMmh2YTJVeFh6RUpvM2xoZDZ4TVpXWjBJQzhnVW1sbmFIU29ZMmh2YTJWZmRHOFdwMlJsYkdGNVh6TUJxMkp2WkhsZmFtbDBkR1Z5dzZoaWIyUjVYM2xoZDhPdGNtRnVaRzl0YVhwbFgyMXBiZ0NxZVdGM1gyOW1abk5sZEFDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXFoc1pXWjBYM2xoZCsrblpHVnNZWGxmTkFHblRXRnVkV0ZzYzRLaFZONEFLNmx5YVdkb2RGOTVZWGNBcTJGd2NHeDVYMlJsYkdGNXdxZGtaV3hoZVY4MUFheDVZWGRmYlc5a2FXWnBaWEtvUkdsellXSnNaV1N2Ylc5a2FXWnBaWEpmYjJabWMyVjAwZjlNcFd4aFltVnNoYTVqZFhOMGIyMWZjMnhwWkdWeWN3S25aR1ZtWVhWc2RBR21iV1YwYUc5a3AwUmxabUYxYkhTcWNtRnVaRzl0WDIxcGJnR3FjbUZ1Wkc5dFgyMWhlQUduWkdWc1lYbGZOZ0dxYkdWbWRGOXNhVzFwZERxb1kyaHZhMlV4WHpJQnEzSnBaMmgwWDJ4cGJXbDBPcWhqYUc5clpURmZOQUdvWTJodmEyVXhYelVCcUdOb2IydGxNVjgyQWJKeVlXNWtiMjFwZW1WZmJXOWthV1pwWlhMQ3JuSmhibVJ2YldsNlpWOXRiMlJscDBSbFptRjFiSFNvYVc1MlpYSjBaWExEclhKaGJtUnZiV2w2WlY5dFlYZ0FxM0poYm1SdmJXbDZaVjh4QUt0eVlXNWtiMjFwZW1WZk1nQ3JjbUZ1Wkc5dGFYcGxYek1BcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOUUNyY21GdVpHOXRhWHBsWHpZQXIyUmxabVZ1YzJsMlpWOWphRzlyWmFaRGRYTjBiMjJzY21GdVpHOXRYMk5vYjJ0bHdxeGphRzlyWlY5emJHbGtaWElLckdOb2IydGxYMjFsZEdodlpLZEVaV1poZFd4MHFtTm9iMnRsWDJaeWIyMFdwMlJsYkdGNVh6RUJyV05vYjJ0bFgzTnNhV1JsY25NQ3AyUmxiR0Y1WHpJQnFHTm9iMnRsTVY4ekFhaGphRzlyWlRGZk1RR2plV0YzcEZOdmJHK29ZMmh2YTJWZmRHOFdwMlJsYkdGNVh6TUJxMkp2WkhsZmFtbDBkR1Z5d3FoaWIyUjVYM2xoZDhPdGNtRnVaRzl0YVhwbFgyMXBiZ0NxZVdGM1gyOW1abk5sZEFDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXFoc1pXWjBYM2xoZHdDblpHVnNZWGxmTkFHaVExVGVBQ3VwY21sbmFIUmZlV0YzQUt0aGNIQnNlVjlrWld4aGVjS25aR1ZzWVhsZk5RR3NlV0YzWDIxdlpHbG1hV1Z5cUVScGMyRmliR1ZrcjIxdlpHbG1hV1Z5WDI5bVpuTmxkTkgvVEtWc1lXSmxiSVd1WTNWemRHOXRYM05zYVdSbGNuTUNwMlJsWm1GMWJIUUJwbTFsZEdodlpLZEVaV1poZFd4MHFuSmhibVJ2YlY5dGFXNEJxbkpoYm1SdmJWOXRZWGdCcDJSbGJHRjVYellCcW14bFpuUmZiR2x0YVhRNnFHTm9iMnRsTVY4eUFhdHlhV2RvZEY5c2FXMXBkRHFvWTJodmEyVXhYelFCcUdOb2IydGxNVjgxQWFoamFHOXJaVEZmTmdHeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwcUdsdWRtVnlkR1Z5dzYxeVlXNWtiMjFwZW1WZmJXRjRBS3R5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUFxM0poYm1SdmJXbDZaVjh6QUt0eVlXNWtiMjFwZW1WZk5BQ3JjbUZ1Wkc5dGFYcGxYelVBcTNKaGJtUnZiV2w2WlY4MkFLOWtaV1psYm5OcGRtVmZZMmh2YTJXbVEzVnpkRzl0ckhKaGJtUnZiVjlqYUc5clpjS3NZMmh2YTJWZmMyeHBaR1Z5Q3F4amFHOXJaVjl0WlhSb2IyU25SR1ZtWVhWc2RLcGphRzlyWlY5bWNtOXRGcWRrWld4aGVWOHhBYTFqYUc5clpWOXpiR2xrWlhKekFxZGtaV3hoZVY4eUFhaGphRzlyWlRGZk13R29ZMmh2YTJVeFh6RUJvM2xoZDZSVGIyeHZxR05vYjJ0bFgzUnZGcWRrWld4aGVWOHpBYXRpYjJSNVgycHBkSFJsY3NLb1ltOWtlVjk1WVhmRHJYSmhibVJ2YldsNlpWOXRhVzRBcW5saGQxOXZabVp6WlhRQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLb2JHVm1kRjk1WVhjQXAyUmxiR0Y1WHpRQnFWTmhabVVnU0dWaFpJS2hWTjRBSzZseWFXZG9kRjk1WVhjbXEyRndjR3g1WDJSbGJHRjV3cWRrWld4aGVWODFBYXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTdmJXOWthV1pwWlhKZmIyWm1jMlYwMGY5TXBXeGhZbVZzaGE1amRYTjBiMjFmYzJ4cFpHVnljd0tuWkdWbVlYVnNkQUdtYldWMGFHOWtwMFJsWm1GMWJIU3FjbUZ1Wkc5dFgyMXBiZ0dxY21GdVpHOXRYMjFoZUFHblpHVnNZWGxmTmdHcWJHVm1kRjlzYVcxcGRBR29ZMmh2YTJVeFh6SUJxM0pwWjJoMFgyeHBiV2wwQWFoamFHOXJaVEZmTkFHb1kyaHZhMlV4WHpVQnFHTm9iMnRsTVY4MkFiSnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTENybkpoYm1SdmJXbDZaVjl0YjJSbHAwUmxabUYxYkhTb2FXNTJaWEowWlhMQ3JYSmhibVJ2YldsNlpWOXRZWGdBcTNKaGJtUnZiV2w2WlY4eEFLdHlZVzVrYjIxcGVtVmZNZ0NyY21GdVpHOXRhWHBsWHpNQXEzSmhibVJ2YldsNlpWODBBS3R5WVc1a2IyMXBlbVZmTlFDcmNtRnVaRzl0YVhwbFh6WUFyMlJsWm1WdWMybDJaVjlqYUc5clphZEVaV1poZFd4MHJISmhibVJ2YlY5amFHOXJaY0tzWTJodmEyVmZjMnhwWkdWeUVLeGphRzlyWlY5dFpYUm9iMlNuUkdWbVlYVnNkS3BqYUc5clpWOW1jbTl0RnFka1pXeGhlVjh4QWExamFHOXJaVjl6Ykdsa1pYSnpBcWRrWld4aGVWOHlBYWhqYUc5clpURmZNd0dvWTJodmEyVXhYekVCbzNsaGQ2UlRiMnh2cUdOb2IydGxYM1J2RnFka1pXeGhlVjh6QWF0aWIyUjVYMnBwZEhSbGNzS29ZbTlrZVY5NVlYZkRyWEpoYm1SdmJXbDZaVjl0YVc0QXFubGhkMTl2Wm1aelpYUUF1SEpoYm1SdmJXbDZaVjlqZFhOMGIyMWZjMnhwWkdWeWN3S29iR1ZtZEY5NVlYZnBwMlJsYkdGNVh6UUJva05VM2dBcnFYSnBaMmgwWDNsaGR5YXJZWEJ3YkhsZlpHVnNZWG5DcDJSbGJHRjVYelVCckhsaGQxOXRiMlJwWm1sbGNxWlBabVp6WlhTdmJXOWthV1pwWlhKZmIyWm1jMlYwKzZWc1lXSmxiSVd1WTNWemRHOXRYM05zYVdSbGNuTUNwMlJsWm1GMWJIUUJwbTFsZEdodlpLZEVaV1poZFd4MHFuSmhibVJ2YlY5dGFXNEJxbkpoYm1SdmJWOXRZWGdCcDJSbGJHRjVYellCcW14bFpuUmZiR2x0YVhRbHFHTm9iMnRsTVY4eUFhdHlhV2RvZEY5c2FXMXBkQU9vWTJodmEyVXhYelFCcUdOb2IydGxNVjgxQWFoamFHOXJaVEZmTmdHeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwcUdsdWRtVnlkR1Z5dzYxeVlXNWtiMjFwZW1WZmJXRjRBS3R5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUFxM0poYm1SdmJXbDZaVjh6QUt0eVlXNWtiMjFwZW1WZk5BQ3JjbUZ1Wkc5dGFYcGxYelVBcTNKaGJtUnZiV2w2WlY4MkFLOWtaV1psYm5OcGRtVmZZMmh2YTJXblJHVm1ZWFZzZEt4eVlXNWtiMjFmWTJodmEyWENyR05vYjJ0bFgzTnNhV1JsY2hDc1kyaHZhMlZmYldWMGFHOWtwMFJsWm1GMWJIU3FZMmh2YTJWZlpuSnZiUmFuWkdWc1lYbGZNUUd0WTJodmEyVmZjMnhwWkdWeWN3S25aR1ZzWVhsZk1nR29ZMmh2YTJVeFh6TUJxR05vYjJ0bE1WOHhBYU41WVhla1UyOXNiNmhqYUc5clpWOTBieGFuWkdWc1lYbGZNd0dyWW05a2VWOXFhWFIwWlhMQ3FHSnZaSGxmZVdGM3c2MXlZVzVrYjIxcGVtVmZiV2x1QUtwNVlYZGZiMlptYzJWMDlyaHlZVzVrYjIxcGVtVmZZM1Z6ZEc5dFgzTnNhV1JsY25NQ3FHeGxablJmZVdGMzZhZGtaV3hoZVY4MEFhaFRkR0Z1WkdsdVo0S2hWTjRBSzZseWFXZG9kRjk1WVhjbXEyRndjR3g1WDJSbGJHRjV3cWRrWld4aGVWODFBYXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTdmJXOWthV1pwWlhKZmIyWm1jMlYwMGY5TXBXeGhZbVZzaGE1amRYTjBiMjFmYzJ4cFpHVnljd0tuWkdWbVlYVnNkQUdtYldWMGFHOWtwbEpoYm1SdmJhcHlZVzVrYjIxZmJXbHVBNnB5WVc1a2IyMWZiV0Y0Q0tka1pXeGhlVjgyQWFwc1pXWjBYMnhwYldsME9xaGphRzlyWlRGZk1nR3JjbWxuYUhSZmJHbHRhWFE2cUdOb2IydGxNVjgwQWFoamFHOXJaVEZmTlFHb1kyaHZhMlV4WHpZQnNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzS3VjbUZ1Wkc5dGFYcGxYMjF2WkdXblJHVm1ZWFZzZEtocGJuWmxjblJsY3NLdGNtRnVaRzl0YVhwbFgyMWhlQUNyY21GdVpHOXRhWHBsWHpFQXEzSmhibVJ2YldsNlpWOHlBS3R5WVc1a2IyMXBlbVZmTXdDcmNtRnVaRzl0YVhwbFh6UUFxM0poYm1SdmJXbDZaVjgxQUt0eVlXNWtiMjFwZW1WZk5nQ3ZaR1ZtWlc1emFYWmxYMk5vYjJ0bHBrTjFjM1J2YmF4eVlXNWtiMjFmWTJodmEyWENyR05vYjJ0bFgzTnNhV1JsY2dxc1kyaHZhMlZmYldWMGFHOWtwMFJsWm1GMWJIU3FZMmh2YTJWZlpuSnZiUmFuWkdWc1lYbGZNUUd0WTJodmEyVmZjMnhwWkdWeWN3S25aR1ZzWVhsZk1nR29ZMmh2YTJVeFh6TUJxR05vYjJ0bE1WOHhBYU41WVhlc1RHVm1kQ0F2SUZKcFoyaDBxR05vYjJ0bFgzUnZGcWRrWld4aGVWOHpBYXRpYjJSNVgycHBkSFJsY3NPb1ltOWtlVjk1WVhmRHJYSmhibVJ2YldsNlpWOXRhVzRBcW5saGQxOXZabVp6WlhRQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLb2JHVm1kRjk1WVhmcHAyUmxiR0Y1WHpRQm9rTlUzZ0FycVhKcFoyaDBYM2xoZHlhcllYQndiSGxmWkdWc1lYbkNwMlJsYkdGNVh6VUJySGxoZDE5dGIyUnBabWxsY3FoRWFYTmhZbXhsWks5dGIyUnBabWxsY2w5dlptWnpaWFRSLzB5bGJHRmlaV3lGcm1OMWMzUnZiVjl6Ykdsa1pYSnpBcWRrWldaaGRXeDBBYVp0WlhSb2IyU21VbUZ1Wkc5dHFuSmhibVJ2YlY5dGFXNERxbkpoYm1SdmJWOXRZWGdJcDJSbGJHRjVYellCcW14bFpuUmZiR2x0YVhRNnFHTm9iMnRsTVY4eUFhdHlhV2RvZEY5c2FXMXBkRHFvWTJodmEyVXhYelFCcUdOb2IydGxNVjgxQWFoamFHOXJaVEZmTmdHeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwcUdsdWRtVnlkR1Z5d3ExeVlXNWtiMjFwZW1WZmJXRjRBS3R5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUFxM0poYm1SdmJXbDZaVjh6QUt0eVlXNWtiMjFwZW1WZk5BQ3JjbUZ1Wkc5dGFYcGxYelVBcTNKaGJtUnZiV2w2WlY4MkFLOWtaV1psYm5OcGRtVmZZMmh2YTJXbVEzVnpkRzl0ckhKaGJtUnZiVjlqYUc5clpjS3NZMmh2YTJWZmMyeHBaR1Z5Q3F4amFHOXJaVjl0WlhSb2IyU25SR1ZtWVhWc2RLcGphRzlyWlY5bWNtOXRGcWRrWld4aGVWOHhBYTFqYUc5clpWOXpiR2xrWlhKekFxZGtaV3hoZVY4eUFhaGphRzlyWlRGZk13R29ZMmh2YTJVeFh6RUJvM2xoZDZ4TVpXWjBJQzhnVW1sbmFIU29ZMmh2YTJWZmRHOFdwMlJsYkdGNVh6TUJxMkp2WkhsZmFtbDBkR1Z5dzZoaWIyUjVYM2xoZDhPdGNtRnVaRzl0YVhwbFgyMXBiZ0NxZVdGM1gyOW1abk5sZEFDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXFoc1pXWjBYM2xoZCttblpHVnNZWGxmTkFHc1JuSmxaWE4wWVc1a2FXNW5ncUZVM2dBcnFYSnBaMmgwWDNsaGR3Q3JZWEJ3YkhsZlpHVnNZWG5DcDJSbGJHRjVYelVCckhsaGQxOXRiMlJwWm1sbGNxaEVhWE5oWW14bFpLOXRiMlJwWm1sbGNsOXZabVp6WlhUUi8weWxiR0ZpWld5RnJtTjFjM1J2YlY5emJHbGtaWEp6QXFka1pXWmhkV3gwQWFadFpYUm9iMlNuUkdWbVlYVnNkS3B5WVc1a2IyMWZiV2x1QWFweVlXNWtiMjFmYldGNEFhZGtaV3hoZVY4MkFhcHNaV1owWDJ4cGJXbDBPcWhqYUc5clpURmZNZ0dyY21sbmFIUmZiR2x0YVhRNnFHTm9iMnRsTVY4MEFhaGphRzlyWlRGZk5RR29ZMmh2YTJVeFh6WUJzbkpoYm1SdmJXbDZaVjl0YjJScFptbGxjc0t1Y21GdVpHOXRhWHBsWDIxdlpHV25SR1ZtWVhWc2RLaHBiblpsY25SbGNzS3RjbUZ1Wkc5dGFYcGxYMjFoZUFDcmNtRnVaRzl0YVhwbFh6RUFxM0poYm1SdmJXbDZaVjh5QUt0eVlXNWtiMjFwZW1WZk13Q3JjbUZ1Wkc5dGFYcGxYelFBcTNKaGJtUnZiV2w2WlY4MUFLdHlZVzVrYjIxcGVtVmZOZ0N2WkdWbVpXNXphWFpsWDJOb2IydGxwa04xYzNSdmJheHlZVzVrYjIxZlkyaHZhMlhDckdOb2IydGxYM05zYVdSbGNncXNZMmh2YTJWZmJXVjBhRzlrcDBSbFptRjFiSFNxWTJodmEyVmZabkp2YlJhblpHVnNZWGxmTVFHdFkyaHZhMlZmYzJ4cFpHVnljd0tuWkdWc1lYbGZNZ0dvWTJodmEyVXhYek1CcUdOb2IydGxNVjh4QWFONVlYZWtVMjlzYjZoamFHOXJaVjkwYnhhblpHVnNZWGxmTXdHclltOWtlVjlxYVhSMFpYTERxR0p2WkhsZmVXRjN3NjF5WVc1a2IyMXBlbVZmYldsdUFLcDVZWGRmYjJabWMyVjBBTGh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUNxR3hsWm5SZmVXRjNBS2RrWld4aGVWODBBYUpEVk40QUs2bHlhV2RvZEY5NVlYY0FxMkZ3Y0d4NVgyUmxiR0Y1d3Fka1pXeGhlVjgxQWF4NVlYZGZiVzlrYVdacFpYS29SR2x6WVdKc1pXU3ZiVzlrYVdacFpYSmZiMlptYzJWMDBmOU1wV3hoWW1Wc2hhNWpkWE4wYjIxZmMyeHBaR1Z5Y3dLblpHVm1ZWFZzZEFHbWJXVjBhRzlrcDBSbFptRjFiSFNxY21GdVpHOXRYMjFwYmdHcWNtRnVaRzl0WDIxaGVBR25aR1ZzWVhsZk5nR3FiR1ZtZEY5c2FXMXBkRHFvWTJodmEyVXhYeklCcTNKcFoyaDBYMnhwYldsME9xaGphRzlyWlRGZk5BR29ZMmh2YTJVeFh6VUJxR05vYjJ0bE1WODJBYkp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU29hVzUyWlhKMFpYTENyWEpoYm1SdmJXbDZaVjl0WVhnQXEzSmhibVJ2YldsNlpWOHhBS3R5WVc1a2IyMXBlbVZmTWdDcmNtRnVaRzl0YVhwbFh6TUFxM0poYm1SdmJXbDZaVjgwQUt0eVlXNWtiMjFwZW1WZk5RQ3JjbUZ1Wkc5dGFYcGxYellBcjJSbFptVnVjMmwyWlY5amFHOXJaYVpEZFhOMGIyMnNjbUZ1Wkc5dFgyTm9iMnRsd3F4amFHOXJaVjl6Ykdsa1pYSUtyR05vYjJ0bFgyMWxkR2h2WktkRVpXWmhkV3gwcW1Ob2IydGxYMlp5YjIwV3AyUmxiR0Y1WHpFQnJXTm9iMnRsWDNOc2FXUmxjbk1DcDJSbGJHRjVYeklCcUdOb2IydGxNVjh6QWFoamFHOXJaVEZmTVFHamVXRjNwRk52Ykcrb1kyaHZhMlZmZEc4V3AyUmxiR0Y1WHpNQnEySnZaSGxmYW1sMGRHVnl3NmhpYjJSNVgzbGhkOE90Y21GdVpHOXRhWHBsWDIxcGJnQ3FlV0YzWDI5bVpuTmxkQUM0Y21GdVpHOXRhWHBsWDJOMWMzUnZiVjl6Ykdsa1pYSnpBcWhzWldaMFgzbGhkd0NuWkdWc1lYbGZOQUduVW5WdWJtbHVaNEtoVk40QUs2bHlhV2RvZEY5NVlYY2hxMkZ3Y0d4NVgyUmxiR0Y1d3Fka1pXeGhlVjgxQWF4NVlYZGZiVzlrYVdacFpYS29SR2x6WVdKc1pXU3ZiVzlrYVdacFpYSmZiMlptYzJWMDBmOU1wV3hoWW1Wc2hhNWpkWE4wYjIxZmMyeHBaR1Z5Y3dLblpHVm1ZWFZzZEFTbWJXVjBhRzlrcDBSbFptRjFiSFNxY21GdVpHOXRYMjFwYmdHcWNtRnVaRzl0WDIxaGVBR25aR1ZzWVhsZk5nR3FiR1ZtZEY5c2FXMXBkRHFvWTJodmEyVXhYeklCcTNKcFoyaDBYMnhwYldsME9xaGphRzlyWlRGZk5BR29ZMmh2YTJVeFh6VUJxR05vYjJ0bE1WODJBYkp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU29hVzUyWlhKMFpYTENyWEpoYm1SdmJXbDZaVjl0WVhnQXEzSmhibVJ2YldsNlpWOHhBS3R5WVc1a2IyMXBlbVZmTWdDcmNtRnVaRzl0YVhwbFh6TUFxM0poYm1SdmJXbDZaVjgwQUt0eVlXNWtiMjFwZW1WZk5RQ3JjbUZ1Wkc5dGFYcGxYellBcjJSbFptVnVjMmwyWlY5amFHOXJaYVpEZFhOMGIyMnNjbUZ1Wkc5dFgyTm9iMnRsd3F4amFHOXJaVjl6Ykdsa1pYSUtyR05vYjJ0bFgyMWxkR2h2WktkRVpXWmhkV3gwcW1Ob2IydGxYMlp5YjIwV3AyUmxiR0Y1WHpFQnJXTm9iMnRsWDNOc2FXUmxjbk1DcDJSbGJHRjVYeklCcUdOb2IydGxNVjh6QWFoamFHOXJaVEZmTVFHamVXRjNyRXhsWm5RZ0x5QlNhV2RvZEtoamFHOXJaVjkwYnhhblpHVnNZWGxmTXdHclltOWtlVjlxYVhSMFpYTERxR0p2WkhsZmVXRjN3NjF5WVc1a2IyMXBlbVZmYldsdUFLcDVZWGRmYjJabWMyVjBBTGh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUNxR3hsWm5SZmVXRjM1cWRrWld4aGVWODBBYUpEVk40QUs2bHlhV2RvZEY5NVlYY2hxMkZ3Y0d4NVgyUmxiR0Y1d3Fka1pXeGhlVjgxQWF4NVlYZGZiVzlrYVdacFpYS29SR2x6WVdKc1pXU3ZiVzlrYVdacFpYSmZiMlptYzJWMDBmOU1wV3hoWW1Wc2hhNWpkWE4wYjIxZmMyeHBaR1Z5Y3dLblpHVm1ZWFZzZEFTbWJXVjBhRzlrcDBSbFptRjFiSFNxY21GdVpHOXRYMjFwYmdHcWNtRnVaRzl0WDIxaGVBR25aR1ZzWVhsZk5nR3FiR1ZtZEY5c2FXMXBkRHFvWTJodmEyVXhYeklCcTNKcFoyaDBYMnhwYldsME9xaGphRzlyWlRGZk5BR29ZMmh2YTJVeFh6VUJxR05vYjJ0bE1WODJBYkp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU29hVzUyWlhKMFpYTENyWEpoYm1SdmJXbDZaVjl0WVhnQXEzSmhibVJ2YldsNlpWOHhBS3R5WVc1a2IyMXBlbVZmTWdDcmNtRnVaRzl0YVhwbFh6TUFxM0poYm1SdmJXbDZaVjgwQUt0eVlXNWtiMjFwZW1WZk5RQ3JjbUZ1Wkc5dGFYcGxYellBcjJSbFptVnVjMmwyWlY5amFHOXJaYVpEZFhOMGIyMnNjbUZ1Wkc5dFgyTm9iMnRsd3F4amFHOXJaVjl6Ykdsa1pYSUtyR05vYjJ0bFgyMWxkR2h2WktkRVpXWmhkV3gwcW1Ob2IydGxYMlp5YjIwV3AyUmxiR0Y1WHpFQnJXTm9iMnRsWDNOc2FXUmxjbk1DcDJSbGJHRjVYeklCcUdOb2IydGxNVjh6QWFoamFHOXJaVEZmTVFHamVXRjNyRXhsWm5RZ0x5QlNhV2RvZEtoamFHOXJaVjkwYnhhblpHVnNZWGxmTXdHclltOWtlVjlxYVhSMFpYTERxR0p2WkhsZmVXRjN3NjF5WVc1a2IyMXBlbVZmYldsdUFLcDVZWGRmYjJabWMyVjBBTGh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUNxR3hsWm5SZmVXRjM1cWRrWld4aGVWODBBYWRUYkc5M2FXNW5ncUZVM2dBcnFYSnBaMmgwWDNsaGR5dXJZWEJ3YkhsZlpHVnNZWG5DcDJSbGJHRjVYelVCckhsaGQxOXRiMlJwWm1sbGNxaEVhWE5oWW14bFpLOXRiMlJwWm1sbGNsOXZabVp6WlhUUXo2VnNZV0psYklXdVkzVnpkRzl0WDNOc2FXUmxjbk1DcDJSbFptRjFiSFFCcG0xbGRHaHZaS1pTWVc1a2IyMnFjbUZ1Wkc5dFgyMXBiZ09xY21GdVpHOXRYMjFoZUFhblpHVnNZWGxmTmdHcWJHVm1kRjlzYVcxcGREcW9ZMmh2YTJVeFh6SUJxM0pwWjJoMFgyeHBiV2wwT3FoamFHOXJaVEZmTkFHb1kyaHZhMlV4WHpVQnFHTm9iMnRsTVY4MkFiSnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTENybkpoYm1SdmJXbDZaVjl0YjJSbHAwUmxabUYxYkhTb2FXNTJaWEowWlhMQ3JYSmhibVJ2YldsNlpWOXRZWGdBcTNKaGJtUnZiV2w2WlY4eEFLdHlZVzVrYjIxcGVtVmZNZ0NyY21GdVpHOXRhWHBsWHpNQXEzSmhibVJ2YldsNlpWODBBS3R5WVc1a2IyMXBlbVZmTlFDcmNtRnVaRzl0YVhwbFh6WUFyMlJsWm1WdWMybDJaVjlqYUc5clphWkRkWE4wYjIyc2NtRnVaRzl0WDJOb2IydGx3cXhqYUc5clpWOXpiR2xrWlhJS3JHTm9iMnRsWDIxbGRHaHZaS2RFWldaaGRXeDBxbU5vYjJ0bFgyWnliMjBXcDJSbGJHRjVYekVCcldOb2IydGxYM05zYVdSbGNuTUNwMlJsYkdGNVh6SUJxR05vYjJ0bE1WOHpBYWhqYUc5clpURmZNUUdqZVdGM3JFeGxablFnTHlCU2FXZG9kS2hqYUc5clpWOTBieGFuWkdWc1lYbGZNd0dyWW05a2VWOXFhWFIwWlhMRHFHSnZaSGxmZVdGM3c2MXlZVzVrYjIxcGVtVmZiV2x1QUtwNVlYZGZiMlptYzJWMEFMaHlZVzVrYjIxcGVtVmZZM1Z6ZEc5dFgzTnNhV1JsY25NQ3FHeGxablJmZVdGMzZhZGtaV3hoZVY4MEFhSkRWTjRBSzZseWFXZG9kRjk1WVhjcnEyRndjR3g1WDJSbGJHRjV3cWRrWld4aGVWODFBYXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTdmJXOWthV1pwWlhKZmIyWm1jMlYwME0rbGJHRmlaV3lGcm1OMWMzUnZiVjl6Ykdsa1pYSnpBcWRrWldaaGRXeDBBYVp0WlhSb2IyU21VbUZ1Wkc5dHFuSmhibVJ2YlY5dGFXNERxbkpoYm1SdmJWOXRZWGdHcDJSbGJHRjVYellCcW14bFpuUmZiR2x0YVhRNnFHTm9iMnRsTVY4eUFhdHlhV2RvZEY5c2FXMXBkRHFvWTJodmEyVXhYelFCcUdOb2IydGxNVjgxQWFoamFHOXJaVEZmTmdHeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwcUdsdWRtVnlkR1Z5d3ExeVlXNWtiMjFwZW1WZmJXRjRBS3R5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUFxM0poYm1SdmJXbDZaVjh6QUt0eVlXNWtiMjFwZW1WZk5BQ3JjbUZ1Wkc5dGFYcGxYelVBcTNKaGJtUnZiV2w2WlY4MkFLOWtaV1psYm5OcGRtVmZZMmh2YTJXbVEzVnpkRzl0ckhKaGJtUnZiVjlqYUc5clpjS3NZMmh2YTJWZmMyeHBaR1Z5Q3F4amFHOXJaVjl0WlhSb2IyU25SR1ZtWVhWc2RLcGphRzlyWlY5bWNtOXRGcWRrWld4aGVWOHhBYTFqYUc5clpWOXpiR2xrWlhKekFxZGtaV3hoZVY4eUFhaGphRzlyWlRGZk13R29ZMmh2YTJVeFh6RUJvM2xoZDZ4TVpXWjBJQzhnVW1sbmFIU29ZMmh2YTJWZmRHOFdwMlJsYkdGNVh6TUJxMkp2WkhsZmFtbDBkR1Z5dzZoaWIyUjVYM2xoZDhPdGNtRnVaRzl0YVhwbFgyMXBiZ0NxZVdGM1gyOW1abk5sZEFDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXFoc1pXWjBYM2xoZCttblpHVnNZWGxmTkFHcFEzSnZkV05vYVc1bmdxRlUzZ0FycVhKcFoyaDBYM2xoZHpHcllYQndiSGxmWkdWc1lYbkNwMlJsYkdGNVh6VUJySGxoZDE5dGIyUnBabWxsY3FoRWFYTmhZbXhsWks5dGIyUnBabWxsY2w5dlptWnpaWFFQcFd4aFltVnNoYTVqZFhOMGIyMWZjMnhwWkdWeWN3S25aR1ZtWVhWc2RBR21iV1YwYUc5a3AwUmxabUYxYkhTcWNtRnVaRzl0WDIxcGJnR3FjbUZ1Wkc5dFgyMWhlQUduWkdWc1lYbGZOZ0dxYkdWbWRGOXNhVzFwZERxb1kyaHZhMlV4WHpJV3EzSnBaMmgwWDJ4cGJXbDBPcWhqYUc5clpURmZOQXVvWTJodmEyVXhYelVRcUdOb2IydGxNVjgyQnJKeVlXNWtiMjFwZW1WZmJXOWthV1pwWlhMQ3JuSmhibVJ2YldsNlpWOXRiMlJscDBSbFptRjFiSFNvYVc1MlpYSjBaWExDclhKaGJtUnZiV2w2WlY5dFlYZ0FxM0poYm1SdmJXbDZaVjh4QUt0eVlXNWtiMjFwZW1WZk1nQ3JjbUZ1Wkc5dGFYcGxYek1BcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOUUNyY21GdVpHOXRhWHBsWHpZQXIyUmxabVZ1YzJsMlpWOWphRzlyWmFaRGRYTjBiMjJzY21GdVpHOXRYMk5vYjJ0bHc2eGphRzlyWlY5emJHbGtaWElLckdOb2IydGxYMjFsZEdodlpLWkRkWE4wYjIycVkyaHZhMlZmWm5KdmJSYW5aR1ZzWVhsZk1RR3RZMmh2YTJWZmMyeHBaR1Z5Y3dhblpHVnNZWGxmTWdHb1kyaHZhMlV4WHpNVHFHTm9iMnRsTVY4eEJxTjVZWGVzVEdWbWRDQXZJRkpwWjJoMHFHTm9iMnRsWDNSdkZxZGtaV3hoZVY4ekFhdGliMlI1WDJwcGRIUmxjc09vWW05a2VWOTVZWGZEclhKaGJtUnZiV2w2WlY5dGFXNEFxbmxoZDE5dlptWnpaWFFBdUhKaGJtUnZiV2w2WlY5amRYTjBiMjFmYzJ4cFpHVnljd0tvYkdWbWRGOTVZWGZqcDJSbGJHRjVYelFCb2tOVTNnQXJxWEpwWjJoMFgzbGhkekdyWVhCd2JIbGZaR1ZzWVhuQ3AyUmxiR0Y1WHpVQnJIbGhkMTl0YjJScFptbGxjcWhFYVhOaFlteGxaSzl0YjJScFptbGxjbDl2Wm1aelpYUVBwV3hoWW1Wc2hhNWpkWE4wYjIxZmMyeHBaR1Z5Y3dLblpHVm1ZWFZzZEFHbWJXVjBhRzlrcDBSbFptRjFiSFNxY21GdVpHOXRYMjFwYmdHcWNtRnVaRzl0WDIxaGVBR25aR1ZzWVhsZk5nR3FiR1ZtZEY5c2FXMXBkRHFvWTJodmEyVXhYeklXcTNKcFoyaDBYMnhwYldsME9xaGphRzlyWlRGZk5BdW9ZMmh2YTJVeFh6VVFxR05vYjJ0bE1WODJCckp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU29hVzUyWlhKMFpYTENyWEpoYm1SdmJXbDZaVjl0WVhnQXEzSmhibVJ2YldsNlpWOHhBS3R5WVc1a2IyMXBlbVZmTWdDcmNtRnVaRzl0YVhwbFh6TUFxM0poYm1SdmJXbDZaVjgwQUt0eVlXNWtiMjFwZW1WZk5RQ3JjbUZ1Wkc5dGFYcGxYellBcjJSbFptVnVjMmwyWlY5amFHOXJaYVpEZFhOMGIyMnNjbUZ1Wkc5dFgyTm9iMnRsdzZ4amFHOXJaVjl6Ykdsa1pYSUtyR05vYjJ0bFgyMWxkR2h2WktaRGRYTjBiMjJxWTJodmEyVmZabkp2YlJhblpHVnNZWGxmTVFHdFkyaHZhMlZmYzJ4cFpHVnljd2FuWkdWc1lYbGZNZ0dvWTJodmEyVXhYek1UcUdOb2IydGxNVjh4QnFONVlYZXNUR1ZtZENBdklGSnBaMmgwcUdOb2IydGxYM1J2RnFka1pXeGhlVjh6QWF0aWIyUjVYMnBwZEhSbGNzT29ZbTlrZVY5NVlYZkRyWEpoYm1SdmJXbDZaVjl0YVc0QXFubGhkMTl2Wm1aelpYUUF1SEpoYm1SdmJXbDZaVjlqZFhOMGIyMWZjMnhwWkdWeWN3S29iR1ZtZEY5NVlYZmpwMlJsYkdGNVh6UUJwWFJsWVcxekFhbGpiMjVrYVhScGIyNEhxR0p5WldGclgyeGpncXBvYVdSbFgzTm9iM1J6cUVKeVpXRnJJRXhEcFhOMFlYUmxtcWhUZEdGdVpHbHVaNmRTZFc1dWFXNW5wMU5zYjNkcGJtZXBRM0p2ZFdOb2FXNW5xRk51WldGcmFXNW5vMEZwY3ExQmFYSWdRM0p2ZFdOb2FXNW5yRVp5WldWemRHRnVaR2x1WjZkTllXNTFZV3h6b1g2bmIzQjBhVzl1YzRPcWZuTmhabVZmYUdWaFpJS3FZMjl1WkdsMGFXOXVjNUxaS09LQWlnZDdUR2x1YXlCQlkzUnBkbVY5NzV5Y0IwUkZSa0ZWVEZRZzRvQ0tTMjVwWm1YaWdJcWhmcVpvWldsbmFIUThxWGRoY20xMWNGOWhZY09wYzJGbVpWOW9aV0ZrdzZkb2IzUnJaWGx6aEtwdFlXNTFZV3hmZVdGM3FFUnBjMkZpYkdWa3JYNW1jbVZsYzNSaGJtUnBibWVFclhCeVpXWmxjbDl0WVc1MVlXekRxV1JwYzJGaWJHVnljNUdoZnFsdGIyUnBabWxsY25QRHJHWnlaV1Z6ZEdGdVpHbHVaOE9yZm0xaGJuVmhiRjk1WVhlQnFIbGhkMTlpWVhObHFreHZZMkZzSUZacFpYZXNabkpsWlhOMFlXNWthVzVud3FWdmRHaGxjb0dxYkc5blgyVjJaVzUwYzRPcGNIVnlZMmhoYzJWenc2VmpiMnh2Y3BPa1RXRnBicWtqUVRKQk0wSkJSa2FoZnF4a1lXMWhaMlZmWkdWaGJIVERwM1pwYzNWaGJIT01ybjV0WVc1MVlXeGZZWEp5YjNkemdhVmpiMnh2Y3BPaldXRjNxU05CUmtaR01EQkdScUYrdDJ0bFpYQmZiVzlrWld4ZmRISmhibk53WVhKbGJtTjV3NmwyYVdWM2JXOWtaV3lGczI5d2NHOXphWFJsWDJ0dWFXWmxYMmhoYm1UQ3BtRjRhWE5mZWREUHBtRjRhWE5mZWhHalptOTJ6UUlrcG1GNGFYTmZlQVN0YldGdWRXRnNYMkZ5Y205M2M4S3daR0Z0WVdkbFgybHVaR2xqWVhSdmNzS3NZWE53WldOMFgzSmhkR2x2Z2FGMnpJV3VjbVZ0YjNabFgzTnNaV1YyWlhQRHJuNWhibWx0WVhSbFpGOTZiMjl0Z2FWamJHOWphd1d0YzJOdmNHVmZiM1psY214aGVjT3RZVzVwYldGMFpXUmZlbTl2YmNLcWFHbDBYMjFoY210bGNzT3Vmbk5qYjNCbFgyOTJaWEpzWVhtRnAyOXdkR2x2Ym5PUm9YNm1iMlptYzJWMENLWnNaVzVuZEdqTXdhVmpiMnh2Y3BTbVJHOTFZbXhscVNNNU1EaERPRU5HUnFrak9UVTVOVGsxTURDaGZxWmtaV2R5WldVQQ=="
        }, 
        [3] = {
            name = "sata", 
            str = "g6Zjb25maWfaXaRnYWhsYkdWdFpXNTBjNFduZG1semRXRnNjNHlxYUdsMFgyMWhjbXRsY3NLdWZtMWhiblZoYkY5aGNuSnZkM09Icm1admNuZGhjbVJmYkdWMGRHVnlvK09CZ2F0c1pXWjBYMnhsZEhSbGNxL2d0N1RqamI3amk3L2ppNy9qZ1kyalkyOXNxU00yTmpBMk1EQkdScVZqYjJ4dmNwT2pXV0YzcVNOQlJrWkdNREJHUnFGK3BHMXZaR1dtUTNWemRHOXRwbTltWm5ObGRDT3NjbWxuYUhSZmJHVjBkR1Z5bytPQmpyZHJaV1Z3WDIxdlpHVnNYM1J5WVc1emNHRnlaVzVqZWNLdGJXRnVkV0ZzWDJGeWNtOTNjOE91Y21WdGIzWmxYM05zWldWMlpYUENzR1JoYldGblpWOXBibVJwWTJGMGIzTENyWE5qYjNCbFgyOTJaWEpzWVhuRHJXRnVhVzFoZEdWa1gzcHZiMjNEcm41elkyOXdaVjl2ZG1WeWJHRjVoNmRtWVdSbFgybHV6UVBvcFdOdmJHOXlsS1pFYjNWaWJHV3BJemt3T0VNNFEwWkdxU05HUmtaR1JrWXdNS0YrcDI5d2RHbHZibk9TcUZKdmRHRjBhVzl1b1g2b1ptRmtaVjl2ZFhRQXBteGxibWQwYUJlbWIyWm1jMlYwUmFaa1pXZHlaV1V0ckdGemNHVmpkRjl5WVhScGI0R2hkc3lJcVhacFpYZHRiMlJsYklXbVlYaHBjMTk2THFaaGVHbHpYM2dObzJadmRzMENucVpoZUdselgza0hzMjl3Y0c5emFYUmxYMnR1YVdabFgyaGhibVRDcm41aGJtbHRZWFJsWkY5NmIyOXRnYVZqYkc5amF3V2tiV2x6WTRPb2JXOTJaVzFsYm5TSHMyWnlaV1Y2WlhScGJXVmZabUZyWldSMVkydkNybTV2WDJaaGJHeGZaR0Z0WVdkbHdxOW5jbVZ1WVdSbFgzSmxiR1ZoYzJYQ3IyVmtaMlZmY1hWcFkydGZjM1J2Y01Ld2ZtZHlaVzVoWkdWZmNtVnNaV0Z6WllHbVpHRnRZV2RsTGF0bVlYTjBYMnhoWkdSbGNzTzFkVzVzYjJOclgyWmhhMlZrZFdOclgzTndaV1Zrd3FaemFHRnlaV1NDcm1Ob1pXRjBYM0psZG1WaGJHVnl3cVJzYjJkdndxcGhibWx0WVhScGIyNXpncWxpYjJSNVgyeGxZVzcvcTJ4bFoxOWljbVZoYTJWeXdxVnZkR2hsY29HcWJHOW5YMlYyWlc1MGM0T2xZMjlzYjNLVHBFMWhhVzZwSTBFeVFUTkNRVVpHb1g2cGNIVnlZMmhoYzJWenc2eGtZVzFoWjJWZlpHVmhiSFREcG1kc2IySmhiSU9wZDJGMFpYSnRZWEpyZ2FWc1lXSmxiSWFvWjNKaFpHbGxiblREcFdOdmJHOXlrNmRRYjNOMFptbDRxU001TURBd01EQkdScUYrcm1keVlXUnBaVzUwWDJOdmJHOXlrNk5GYm1TcEkwVXlOREEwTUVaR29YNnFkR1Y0ZEY5amIyeHZjcWtqUmtaR1JrWkdSa2FsYVc1d2RYVFpXSFJsZUhROTBMclFzTkM2MEw3UXVTRFF1dEN3MExzZzBMWFFzZEN3MEwzUmk5QzVJTkN3SU5DOTBMVWcwTHZSZzlDd0lOQ3gwTHZSanlEUXNkQyswTGJRdFNEUXNkQyswTHZSak5HQTBMclFzQ0JtYjI1MFBUS2xZMnh2WTJ2UW5LbHdjbTl0YjNScGIyNkJxMkZpYjNWMFgyTnZiV0p2QWFkamIyNW1hV2R6Z3FSc2FYTjBCS1ZwYm5CMWRLdGhhWElnWTNKamFDQWpNYVpoYm1kc1pYT0dwWFJsWVcxekFhZHZjSFJwYjI1emc2bHpZV1psWDJobFlXVENxWGRoY20xMWNGOWhZY0txZm5OaFptVmZhR1ZoWklLcVkyOXVaR2wwYVc5dWM1TFpLT0tBaWdkN1RHbHVheUJCWTNScGRtVjk3NXljQjBSRlJrRlZURlFnNG9DS1MyNXBabVhpZ0lxaGZxWm9aV2xuYUhROHAyaHZkR3RsZVhPRXEzNXRZVzUxWVd4ZmVXRjNnYWg1WVhkZlltRnpaYXBNYjJOaGJDQldhV1YzckdaeVpXVnpkR0Z1WkdsdVo4S3RmbVp5WldWemRHRnVaR2x1WjRTdGNISmxabVZ5WDIxaGJuVmhiTU9zWm5KbFpYTjBZVzVrYVc1bnc2bGthWE5oWW14bGNuT1ZxRk4wWVc1a2FXNW5xVU55YjNWamFHbHVaNmhUYm1WaGEybHVaNmROWVc1MVlXeHpvWDZwYlc5a2FXWnBaWEp6dzZwdFlXNTFZV3hmZVdGM3FFUnBjMkZpYkdWa3FXTnZibVJwZEdsdmJnZW5ZblZwYkdSbGNvcXRRV2x5SUVOeWIzVmphR2x1WjRLaVExVGVBRGl0WkdWc1lYbGZaR1ZtWVhWc2RBU3daR1ZzWVhsZmNtRnVaRzl0WDIxcGJnS3JjbUZ1Wkc5dGFYcGxYekVBcTNKaGJtUnZiV2w2WlY4eUFMUmtaV3hoZVY5amRYTjBiMjFmYzJ4cFpHVnljd0tyY21GdVpHOXRhWHBsWHpRQXEzSmhibVJ2YldsNlpWODFBS3R5WVc1a2IyMXBlbVZmTnZpb1kyaHZhMlV4WHpRS3NuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzT3VjbUZ1Wkc5dGFYcGxYMjF2WkdXa1YyRjVjNjF5WVc1a2IyMXBlbVZmYldsdTZxMXlZVzVrYjIxcGVtVmZiV0Y0TExoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1HcDJSbGJHRjVYekVCcTJKdlpIbGZhbWwwZEdWeXc2ZGtaV3hoZVY4eUFhaGphRzlyWlRGZk1RS29ZMmh2YTJVeFh6SVdxbTF2WkdWZmRHbGphM01RcTIxdlpHVmZjbUZ1Wkc5dEJLdHlZVzVrYjIxcGVtVmZNd0NxYkdsdGFYUmZiVzlrWmFaVGQybDBZMmlvYVc1MlpYSjBaWExDcUdOb2IydGxNVjgxRGFoamFHOXJaVEZmTmdXc2VXRjNYMjF2WkdsbWFXVnlxRUp2WW5KcGJtaHZxbVp5YjIxZmJHbHRhWFE2cW1Ob2IydGxYMlp5YjIwV3AyUmxiR0Y1WHpRQnFHTm9iMnRsWDNSdkZxTjVZWGVzVEdWbWRDQXZJRkpwWjJoMHFteGxablJmYkdsdGFYUTZyMlJsWm1WdWMybDJaVjlqYUc5clphWkRkWE4wYjIycGNtbG5hSFJmZVdGM0xxZGtaV3hoZVY4MUFheHlZVzVrYjIxZlkyaHZhMlhEckdOb2IydGxYM05zYVdSbGNoQ3NZMmh2YTJWZmJXVjBhRzlrcGtOMWMzUnZiYXA1WVhkZmIyWm1jMlYwQUtoMGIxOXNhVzFwZERDb2JHVm1kRjk1WVhmcXAyUmxiR0Y1WHpZQnIyMXZaR2xtYVdWeVgyOW1abk5sZEJhb1ltOWtlVjk1WVhmRHJXTm9iMnRsWDNOc2FXUmxjbk1DcW41eWFXZG9kRjk1WVhlQ3JHOXdkR2x2Ym1Gc1gzbGhkeXlwY21GdVpHOXRhWHBsd3FsK2JHVm1kRjk1WVhlQ3JHOXdkR2x2Ym1Gc1gzbGhkK3FwY21GdVpHOXRhWHBsd3F0aGNIQnNlVjlrWld4aGVjT3JjbWxuYUhSZmJHbHRhWFE2ckdSbGJHRjVYMjFsZEdodlpLWlNZVzVrYjIyblpHVnNZWGxmTXdHb1kyaHZhMlV4WHpNUXBHMXZaR1dsVkdsamEzT3daR1ZzWVhsZmNtRnVaRzl0WDIxaGVCYXJiR2x0YVhSZmMzQmxaV1FKb1ZUZUFEaXRaR1ZzWVhsZlpHVm1ZWFZzZEFTd1pHVnNZWGxmY21GdVpHOXRYMjFwYmd1cmNtRnVaRzl0YVhwbFh6RUFxM0poYm1SdmJXbDZaVjh5QUxSa1pXeGhlVjlqZFhOMGIyMWZjMnhwWkdWeWN3S3JjbUZ1Wkc5dGFYcGxYelFBcTNKaGJtUnZiV2w2WlY4MStxdHlZVzVrYjIxcGVtVmZOZ2FvWTJodmEyVXhYelFLc25KaGJtUnZiV2w2WlY5dGIyUnBabWxsY3NPdWNtRnVaRzl0YVhwbFgyMXZaR1drVjJGNWM2MXlZVzVrYjIxcGVtVmZiV2x1NnExeVlXNWtiMjFwZW1WZmJXRjRMTGh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUdwMlJsYkdGNVh6RUJxMkp2WkhsZmFtbDBkR1Z5dzZka1pXeGhlVjh5QWFoamFHOXJaVEZmTVJTb1kyaHZhMlV4WHpJUXFtMXZaR1ZmZEdsamEzTVFxMjF2WkdWZmNtRnVaRzl0RUt0eVlXNWtiMjFwZW1WZk13Q3FiR2x0YVhSZmJXOWtaYVpUZDJsMFkyaW9hVzUyWlhKMFpYTENxR05vYjJ0bE1WODFEYWhqYUc5clpURmZOZ1dzZVdGM1gyMXZaR2xtYVdWeXBsSmhibVJ2YmFwbWNtOXRYMnhwYldsME9xcGphRzlyWlY5bWNtOXRGcWRrWld4aGVWODBBYWhqYUc5clpWOTBieGFqZVdGM3JFeGxablFnTHlCU2FXZG9kS3BzWldaMFgyeHBiV2wwT3E5a1pXWmxibk5wZG1WZlkyaHZhMldtUTNWemRHOXRxWEpwWjJoMFgzbGhkeXluWkdWc1lYbGZOUUdzY21GdVpHOXRYMk5vYjJ0bHc2eGphRzlyWlY5emJHbGtaWElRckdOb2IydGxYMjFsZEdodlpLWkRkWE4wYjIycWVXRjNYMjltWm5ObGRBQ29kRzlmYkdsdGFYUXdxR3hsWm5SZmVXRjM2cWRrWld4aGVWODJBYTl0YjJScFptbGxjbDl2Wm1aelpYUVdxR0p2WkhsZmVXRjN3NjFqYUc5clpWOXpiR2xrWlhKekFxcCtjbWxuYUhSZmVXRjNncXh2Y0hScGIyNWhiRjk1WVhjbXFYSmhibVJ2YldsNlpjS3BmbXhsWm5SZmVXRjNncXh2Y0hScGIyNWhiRjk1WVhmcXFYSmhibVJ2YldsNlpjS3JZWEJ3YkhsZlpHVnNZWG5EcTNKcFoyaDBYMnhwYldsME9xeGtaV3hoZVY5dFpYUm9iMlNtVW1GdVpHOXRwMlJsYkdGNVh6TUJxR05vYjJ0bE1WOHpES1J0YjJSbHBsSmhibVJ2YmJCa1pXeGhlVjl5WVc1a2IyMWZiV0Y0RnF0c2FXMXBkRjl6Y0dWbFpCYXNSbkpsWlhOMFlXNWthVzVuZ3FKRFZONEFPSzFrWld4aGVWOWtaV1poZFd4MENiQmtaV3hoZVY5eVlXNWtiMjFmYldsdUE2dHlZVzVrYjIxcGVtVmZNUUNyY21GdVpHOXRhWHBsWHpJQXRHUmxiR0Y1WDJOMWMzUnZiVjl6Ykdsa1pYSnpBcXR5WVc1a2IyMXBlbVZmTkFDcmNtRnVaRzl0YVhwbFh6WDZxM0poYm1SdmJXbDZaVjgyQnFoamFHOXJaVEZmTkFHeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXc2NXlZVzVrYjIxcGVtVmZiVzlrWmFSWFlYbHpyWEpoYm1SdmJXbDZaVjl0YVc0QXJYSmhibVJ2YldsNlpWOXRZWGdBdUhKaGJtUnZiV2w2WlY5amRYTjBiMjFmYzJ4cFpHVnljd2FuWkdWc1lYbGZNUUdyWW05a2VWOXFhWFIwWlhMRHAyUmxiR0Y1WHpJQnFHTm9iMnRsTVY4eEFhaGphRzlyWlRGZk1nR3FiVzlrWlY5MGFXTnJjd1NyYlc5a1pWOXlZVzVrYjIwRXEzSmhibVJ2YldsNlpWOHpBS3BzYVcxcGRGOXRiMlJscDBSbFptRjFiSFNvYVc1MlpYSjBaWExDcUdOb2IydGxNVjgxQWFoamFHOXJaVEZmTmdHc2VXRjNYMjF2WkdsbWFXVnlwbEpoYm1SdmJhcG1jbTl0WDJ4cGJXbDBPcXBqYUc5clpWOW1jbTl0RnFka1pXeGhlVjgwQWFoamFHOXJaVjkwYnhhamVXRjNyRXhsWm5RZ0x5QlNhV2RvZEtwc1pXWjBYMnhwYldsME9xOWtaV1psYm5OcGRtVmZZMmh2YTJXbVEzVnpkRzl0cVhKcFoyaDBYM2xoZHk2blpHVnNZWGxmTlFHc2NtRnVaRzl0WDJOb2IydGx3cXhqYUc5clpWOXpiR2xrWlhJS3JHTm9iMnRsWDIxbGRHaHZaS2RFWldaaGRXeDBxbmxoZDE5dlptWnpaWFFBcUhSdlgyeHBiV2wwT3Foc1pXWjBYM2xoZCtxblpHVnNZWGxmTmdHdmJXOWthV1pwWlhKZmIyWm1jMlYwMGY5TXFHSnZaSGxmZVdGM3c2MWphRzlyWlY5emJHbGtaWEp6QXFwK2NtbG5hSFJmZVdGM2dxeHZjSFJwYjI1aGJGOTVZWGNBcVhKaGJtUnZiV2w2WmNLcGZteGxablJmZVdGM2dxeHZjSFJwYjI1aGJGOTVZWGNBcVhKaGJtUnZiV2w2WmNLcllYQndiSGxmWkdWc1lYbkRxM0pwWjJoMFgyeHBiV2wwT3F4a1pXeGhlVjl0WlhSb2IyU25SR1ZtWVhWc2RLZGtaV3hoZVY4ekFhaGphRzlyWlRGZk13R2tiVzlrWmFaVGRHRjBhV093WkdWc1lYbGZjbUZ1Wkc5dFgyMWhlQUdyYkdsdGFYUmZjM0JsWldRQm9WVGVBRGl0WkdWc1lYbGZaR1ZtWVhWc2RBYXdaR1ZzWVhsZmNtRnVaRzl0WDIxcGJnT3JjbUZ1Wkc5dGFYcGxYekVBcTNKaGJtUnZiV2w2WlY4eUFMUmtaV3hoZVY5amRYTjBiMjFmYzJ4cFpHVnljd0tyY21GdVpHOXRhWHBsWHpRQXEzSmhibVJ2YldsNlpWODFBS3R5WVc1a2IyMXBlbVZmTmdDb1kyaHZhMlV4WHpRQnNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzS3VjbUZ1Wkc5dGFYcGxYMjF2WkdXblJHVm1ZWFZzZEsxeVlXNWtiMjFwZW1WZmJXbHVBSzF5WVc1a2IyMXBlbVZmYldGNEFMaHlZVzVrYjIxcGVtVmZZM1Z6ZEc5dFgzTnNhV1JsY25NQ3AyUmxiR0Y1WHpFQnEySnZaSGxmYW1sMGRHVnl3NmRrWld4aGVWOHlBYWhqYUc5clpURmZNUUdvWTJodmEyVXhYeklCcW0xdlpHVmZkR2xqYTNNRXEyMXZaR1ZmY21GdVpHOXRCS3R5WVc1a2IyMXBlbVZmTXdDcWJHbHRhWFJmYlc5a1phZEVaV1poZFd4MHFHbHVkbVZ5ZEdWeXdxaGphRzlyWlRGZk5RR29ZMmh2YTJVeFh6WUJySGxoZDE5dGIyUnBabWxsY3FoRWFYTmhZbXhsWktwbWNtOXRYMnhwYldsME9xcGphRzlyWlY5bWNtOXRGcWRrWld4aGVWODBBYWhqYUc5clpWOTBieGFqZVdGM3JFeGxablFnTHlCU2FXZG9kS3BzWldaMFgyeHBiV2wwT3E5a1pXWmxibk5wZG1WZlkyaHZhMldtUTNWemRHOXRxWEpwWjJoMFgzbGhkeXluWkdWc1lYbGZOUUdzY21GdVpHOXRYMk5vYjJ0bHdxeGphRzlyWlY5emJHbGtaWElLckdOb2IydGxYMjFsZEdodlpLZEVaV1poZFd4MHFubGhkMTl2Wm1aelpYUUFxSFJ2WDJ4cGJXbDBPcWhzWldaMFgzbGhkK3FuWkdWc1lYbGZOZ0d2Ylc5a2FXWnBaWEpmYjJabWMyVjAwZjlNcUdKdlpIbGZlV0YzdzYxamFHOXJaVjl6Ykdsa1pYSnpBcXArY21sbmFIUmZlV0YzZ3F4dmNIUnBiMjVoYkY5NVlYY0FxWEpoYm1SdmJXbDZaY0twZm14bFpuUmZlV0YzZ3F4dmNIUnBiMjVoYkY5NVlYY0FxWEpoYm1SdmJXbDZaY0tyWVhCd2JIbGZaR1ZzWVhuRHEzSnBaMmgwWDJ4cGJXbDBPcXhrWld4aGVWOXRaWFJvYjJTblJHVm1ZWFZzZEtka1pXeGhlVjh6QWFoamFHOXJaVEZmTXdHa2JXOWtaYVpUZEdGMGFXT3daR1ZzWVhsZmNtRnVaRzl0WDIxaGVBR3JiR2x0YVhSZmMzQmxaV1FCcDAxaGJuVmhiSE9Db2tOVTNnQTRyV1JsYkdGNVgyUmxabUYxYkhRQnNHUmxiR0Y1WDNKaGJtUnZiVjl0YVc0QnEzSmhibVJ2YldsNlpWOHhBS3R5WVc1a2IyMXBlbVZmTWdDMFpHVnNZWGxmWTNWemRHOXRYM05zYVdSbGNuTUNxM0poYm1SdmJXbDZaVjgwQUt0eVlXNWtiMjFwZW1WZk5RQ3JjbUZ1Wkc5dGFYcGxYellBcUdOb2IydGxNVjgwQWJKeVlXNWtiMjFwZW1WZmJXOWthV1pwWlhMQ3JuSmhibVJ2YldsNlpWOXRiMlJscDBSbFptRjFiSFN0Y21GdVpHOXRhWHBsWDIxcGJnQ3RjbUZ1Wkc5dGFYcGxYMjFoZUFDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXFka1pXeGhlVjh4QWF0aWIyUjVYMnBwZEhSbGNzS25aR1ZzWVhsZk1nR29ZMmh2YTJVeFh6RUJxR05vYjJ0bE1WOHlBYXB0YjJSbFgzUnBZMnR6Qkt0dGIyUmxYM0poYm1SdmJRU3JjbUZ1Wkc5dGFYcGxYek1BcW14cGJXbDBYMjF2WkdXblJHVm1ZWFZzZEtocGJuWmxjblJsY3NPb1kyaHZhMlV4WHpVQnFHTm9iMnRsTVY4MkFheDVZWGRmYlc5a2FXWnBaWEtvUkdsellXSnNaV1NxWm5KdmJWOXNhVzFwZERxcVkyaHZhMlZmWm5KdmJSYW5aR1ZzWVhsZk5BR29ZMmh2YTJWZmRHOFdvM2xoZDZSVGIyeHZxbXhsWm5SZmJHbHRhWFE2cjJSbFptVnVjMmwyWlY5amFHOXJaYVpEZFhOMGIyMnBjbWxuYUhSZmVXRjNBS2RrWld4aGVWODFBYXh5WVc1a2IyMWZZMmh2YTJYQ3JHTm9iMnRsWDNOc2FXUmxjZ3FzWTJodmEyVmZiV1YwYUc5a3AwUmxabUYxYkhTcWVXRjNYMjltWm5ObGRBQ29kRzlmYkdsdGFYUTZxR3hsWm5SZmVXRjNBS2RrWld4aGVWODJBYTl0YjJScFptbGxjbDl2Wm1aelpYVFIvMHlvWW05a2VWOTVZWGZEcldOb2IydGxYM05zYVdSbGNuTUNxbjV5YVdkb2RGOTVZWGVDckc5d2RHbHZibUZzWDNsaGR3Q3BjbUZ1Wkc5dGFYcGx3cWwrYkdWbWRGOTVZWGVDckc5d2RHbHZibUZzWDNsaGR3Q3BjbUZ1Wkc5dGFYcGx3cXRoY0hCc2VWOWtaV3hoZWNLcmNtbG5hSFJmYkdsdGFYUTZyR1JsYkdGNVgyMWxkR2h2WktkRVpXWmhkV3gwcDJSbGJHRjVYek1CcUdOb2IydGxNVjh6QWFSdGIyUmxwbE4wWVhScFk3QmtaV3hoZVY5eVlXNWtiMjFmYldGNEFhdHNhVzFwZEY5emNHVmxaQUdoVk40QU9LMWtaV3hoZVY5a1pXWmhkV3gwQWJCa1pXeGhlVjl5WVc1a2IyMWZiV2x1QWF0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBdEdSbGJHRjVYMk4xYzNSdmJWOXpiR2xrWlhKekFxdHlZVzVrYjIxcGVtVmZOQUNyY21GdVpHOXRhWHBsWHpVQXEzSmhibVJ2YldsNlpWODJBS2hqYUc5clpURmZOQUd5Y21GdVpHOXRhWHBsWDIxdlpHbG1hV1Z5d3E1eVlXNWtiMjFwZW1WZmJXOWtaYWRFWldaaGRXeDByWEpoYm1SdmJXbDZaVjl0YVc0QXJYSmhibVJ2YldsNlpWOXRZWGdBdUhKaGJtUnZiV2w2WlY5amRYTjBiMjFmYzJ4cFpHVnljd0tuWkdWc1lYbGZNUUdyWW05a2VWOXFhWFIwWlhMQ3AyUmxiR0Y1WHpJQnFHTm9iMnRsTVY4eEFhaGphRzlyWlRGZk1nR3FiVzlrWlY5MGFXTnJjd1NyYlc5a1pWOXlZVzVrYjIwRXEzSmhibVJ2YldsNlpWOHpBS3BzYVcxcGRGOXRiMlJscDBSbFptRjFiSFNvYVc1MlpYSjBaWExEcUdOb2IydGxNVjgxQWFoamFHOXJaVEZmTmdHc2VXRjNYMjF2WkdsbWFXVnlxRVJwYzJGaWJHVmtxbVp5YjIxZmJHbHRhWFE2cW1Ob2IydGxYMlp5YjIwV3AyUmxiR0Y1WHpRQnFHTm9iMnRsWDNSdkZxTjVZWGVrVTI5c2I2cHNaV1owWDJ4cGJXbDBPcTlrWldabGJuTnBkbVZmWTJodmEyV21RM1Z6ZEc5dHFYSnBaMmgwWDNsaGR3Q25aR1ZzWVhsZk5RR3NjbUZ1Wkc5dFgyTm9iMnRsd3F4amFHOXJaVjl6Ykdsa1pYSUtyR05vYjJ0bFgyMWxkR2h2WktkRVpXWmhkV3gwcW5saGQxOXZabVp6WlhRQXFIUnZYMnhwYldsME9xaHNaV1owWDNsaGR3Q25aR1ZzWVhsZk5nR3ZiVzlrYVdacFpYSmZiMlptYzJWMDBmOU1xR0p2WkhsZmVXRjN3NjFqYUc5clpWOXpiR2xrWlhKekFxcCtjbWxuYUhSZmVXRjNncXh2Y0hScGIyNWhiRjk1WVhjQXFYSmhibVJ2YldsNlpjS3BmbXhsWm5SZmVXRjNncXh2Y0hScGIyNWhiRjk1WVhjQXFYSmhibVJ2YldsNlpjS3JZWEJ3YkhsZlpHVnNZWG5DcTNKcFoyaDBYMnhwYldsME9xeGtaV3hoZVY5dFpYUm9iMlNuUkdWbVlYVnNkS2RrWld4aGVWOHpBYWhqYUc5clpURmZNd0drYlc5a1phWlRkR0YwYVdPd1pHVnNZWGxmY21GdVpHOXRYMjFoZUFHcmJHbHRhWFJmYzNCbFpXUUJxVk5oWm1VZ1NHVmhaSUtpUTFUZUFEaXRaR1ZzWVhsZlpHVm1ZWFZzZEFHd1pHVnNZWGxmY21GdVpHOXRYMjFwYmdHcmNtRnVaRzl0YVhwbFh6RUFxM0poYm1SdmJXbDZaVjh5QUxSa1pXeGhlVjlqZFhOMGIyMWZjMnhwWkdWeWN3S3JjbUZ1Wkc5dGFYcGxYelFBcTNKaGJtUnZiV2w2WlY4MUFLdHlZVzVrYjIxcGVtVmZOZ0NvWTJodmEyVXhYelFCc25KaGJtUnZiV2w2WlY5dGIyUnBabWxsY3NLdWNtRnVaRzl0YVhwbFgyMXZaR1duUkdWbVlYVnNkSzF5WVc1a2IyMXBlbVZmYldsdUFLMXlZVzVrYjIxcGVtVmZiV0Y0QUxoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1DcDJSbGJHRjVYekVCcTJKdlpIbGZhbWwwZEdWeXdxZGtaV3hoZVY4eUFhaGphRzlyWlRGZk1RR29ZMmh2YTJVeFh6SUJxbTF2WkdWZmRHbGphM01FcTIxdlpHVmZjbUZ1Wkc5dEJLdHlZVzVrYjIxcGVtVmZNd0NxYkdsdGFYUmZiVzlrWmFkRVpXWmhkV3gwcUdsdWRtVnlkR1Z5dzZoamFHOXJaVEZmTlFHb1kyaHZhMlV4WHpZQnJIbGhkMTl0YjJScFptbGxjcVpQWm1aelpYU3Fabkp2YlY5c2FXMXBkRHFxWTJodmEyVmZabkp2YlJhblpHVnNZWGxmTkFHb1kyaHZhMlZmZEc4V28zbGhkNlJUYjJ4dnFteGxablJmYkdsdGFYUWxyMlJsWm1WdWMybDJaVjlqYUc5clphZEVaV1poZFd4MHFYSnBaMmgwWDNsaGR5YW5aR1ZzWVhsZk5RR3NjbUZ1Wkc5dFgyTm9iMnRsd3F4amFHOXJaVjl6Ykdsa1pYSVFyR05vYjJ0bFgyMWxkR2h2WktkRVpXWmhkV3gwcW5saGQxOXZabVp6WlhUMnFIUnZYMnhwYldsME9xaHNaV1owWDNsaGQrbW5aR1ZzWVhsZk5nR3ZiVzlrYVdacFpYSmZiMlptYzJWMCs2aGliMlI1WDNsaGQ4T3RZMmh2YTJWZmMyeHBaR1Z5Y3dLcWZuSnBaMmgwWDNsaGQ0S3NiM0IwYVc5dVlXeGZlV0YzQUtseVlXNWtiMjFwZW1YQ3FYNXNaV1owWDNsaGQ0S3NiM0IwYVc5dVlXeGZlV0YzQUtseVlXNWtiMjFwZW1YQ3EyRndjR3g1WDJSbGJHRjV3cXR5YVdkb2RGOXNhVzFwZEFPc1pHVnNZWGxmYldWMGFHOWtwMFJsWm1GMWJIU25aR1ZzWVhsZk13R29ZMmh2YTJVeFh6TUJwRzF2WkdXbVUzUmhkR2xqc0dSbGJHRjVYM0poYm1SdmJWOXRZWGdCcTJ4cGJXbDBYM053WldWa0FhRlUzZ0E0cldSbGJHRjVYMlJsWm1GMWJIUUJzR1JsYkdGNVgzSmhibVJ2YlY5dGFXNEJxM0poYm1SdmJXbDZaVjh4QUt0eVlXNWtiMjFwZW1WZk1nQzBaR1ZzWVhsZlkzVnpkRzl0WDNOc2FXUmxjbk1DcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOUUNyY21GdVpHOXRhWHBsWHpZQXFHTm9iMnRsTVY4MEFiSnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTENybkpoYm1SdmJXbDZaVjl0YjJSbHAwUmxabUYxYkhTdGNtRnVaRzl0YVhwbFgyMXBiZ0N0Y21GdVpHOXRhWHBsWDIxaGVBQzRjbUZ1Wkc5dGFYcGxYMk4xYzNSdmJWOXpiR2xrWlhKekFxZGtaV3hoZVY4eEFhdGliMlI1WDJwcGRIUmxjc0tuWkdWc1lYbGZNZ0dvWTJodmEyVXhYekVCcUdOb2IydGxNVjh5QWFwdGIyUmxYM1JwWTJ0ekJLdHRiMlJsWDNKaGJtUnZiUVNyY21GdVpHOXRhWHBsWHpNQXFteHBiV2wwWDIxdlpHV25SR1ZtWVhWc2RLaHBiblpsY25SbGNzS29ZMmh2YTJVeFh6VUJxR05vYjJ0bE1WODJBYXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTcVpuSnZiVjlzYVcxcGREcXFZMmh2YTJWZlpuSnZiUmFuWkdWc1lYbGZOQUdvWTJodmEyVmZkRzhXbzNsaGQ2UlRiMnh2cW14bFpuUmZiR2x0YVhRQnIyUmxabVZ1YzJsMlpWOWphRzlyWmFkRVpXWmhkV3gwcVhKcFoyaDBYM2xoZHlhblpHVnNZWGxmTlFHc2NtRnVaRzl0WDJOb2IydGx3cXhqYUc5clpWOXpiR2xrWlhJUXJHTm9iMnRsWDIxbGRHaHZaS2RFWldaaGRXeDBxbmxoZDE5dlptWnpaWFFBcUhSdlgyeHBiV2wwT3Foc1pXWjBYM2xoZCttblpHVnNZWGxmTmdHdmJXOWthV1pwWlhKZmIyWm1jMlYwMGY5TXFHSnZaSGxmZVdGM3c2MWphRzlyWlY5emJHbGtaWEp6QXFwK2NtbG5hSFJmZVdGM2dxeHZjSFJwYjI1aGJGOTVZWGNBcVhKaGJtUnZiV2w2WmNLcGZteGxablJmZVdGM2dxeHZjSFJwYjI1aGJGOTVZWGNBcVhKaGJtUnZiV2w2WmNLcllYQndiSGxmWkdWc1lYbkNxM0pwWjJoMFgyeHBiV2wwQWF4a1pXeGhlVjl0WlhSb2IyU25SR1ZtWVhWc2RLZGtaV3hoZVY4ekFhaGphRzlyWlRGZk13R2tiVzlrWmFaVGRHRjBhV093WkdWc1lYbGZjbUZ1Wkc5dFgyMWhlQUdyYkdsdGFYUmZjM0JsWldRQnFGTjBZVzVrYVc1bmdxSkRWTjRBT0sxa1pXeGhlVjlrWldaaGRXeDBDYkJrWld4aGVWOXlZVzVrYjIxZmJXbHVBcXR5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUF0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QXF0eVlXNWtiMjFwZW1WZk5BQ3JjbUZ1Wkc5dGFYcGxYelVBcTNKaGJtUnZiV2w2WlY4MkFLaGphRzlyWlRGZk5BR3ljbUZ1Wkc5dGFYcGxYMjF2WkdsbWFXVnl3NjV5WVc1a2IyMXBlbVZmYlc5a1phZEVaV1poZFd4MHJYSmhibVJ2YldsNlpWOXRhVzd0clhKaGJtUnZiV2w2WlY5dFlYaEp1SEpoYm1SdmJXbDZaVjlqZFhOMGIyMWZjMnhwWkdWeWN3S25aR1ZzWVhsZk1RR3JZbTlrZVY5cWFYUjBaWExEcDJSbGJHRjVYeklCcUdOb2IydGxNVjh4QWFoamFHOXJaVEZmTWdHcWJXOWtaVjkwYVdOcmN3U3JiVzlrWlY5eVlXNWtiMjBFcTNKaGJtUnZiV2w2WlY4ekFLcHNhVzFwZEY5dGIyUmxwMFJsWm1GMWJIU29hVzUyWlhKMFpYTENxR05vYjJ0bE1WODFBYWhqYUc5clpURmZOZ0dzZVdGM1gyMXZaR2xtYVdWeXFFSnZZbkpwYm1odnFtWnliMjFmYkdsdGFYUTZxbU5vYjJ0bFgyWnliMjBDcDJSbGJHRjVYelFCcUdOb2IydGxYM1J2RnFONVlYZXNUR1ZtZENBdklGSnBaMmgwcW14bFpuUmZiR2x0YVhRNnIyUmxabVZ1YzJsMlpWOWphRzlyWmFaRGRYTjBiMjJwY21sbmFIUmZlV0YzSktka1pXeGhlVjgxQWF4eVlXNWtiMjFmWTJodmEyWERyR05vYjJ0bFgzTnNhV1JsY2dxc1kyaHZhMlZmYldWMGFHOWtwMFJsWm1GMWJIU3FlV0YzWDI5bVpuTmxkQUNvZEc5ZmJHbHRhWFE2cUd4bFpuUmZlV0YzME5lblpHVnNZWGxmTmdHdmJXOWthV1pwWlhKZmIyWm1jMlYwT0toaWIyUjVYM2xoZDhPdFkyaHZhMlZmYzJ4cFpHVnljd0txZm5KcFoyaDBYM2xoZDRLc2IzQjBhVzl1WVd4ZmVXRjNBS2x5WVc1a2IyMXBlbVhDcVg1c1pXWjBYM2xoZDRLc2IzQjBhVzl1WVd4ZmVXRjNBS2x5WVc1a2IyMXBlbVhDcTJGd2NHeDVYMlJsYkdGNXc2dHlhV2RvZEY5c2FXMXBkRHFzWkdWc1lYbGZiV1YwYUc5a3BsSmhibVJ2YmFka1pXeGhlVjh6QWFoamFHOXJaVEZmTXdHa2JXOWtaYVpUZEdGMGFXT3daR1ZzWVhsZmNtRnVaRzl0WDIxaGVBdXJiR2x0YVhSZmMzQmxaV1FCb1ZUZUFEaXRaR1ZzWVhsZlpHVm1ZWFZzZEFtd1pHVnNZWGxmY21GdVpHOXRYMjFwYmdLcmNtRnVaRzl0YVhwbFh6RUFxM0poYm1SdmJXbDZaVjh5QUxSa1pXeGhlVjlqZFhOMGIyMWZjMnhwWkdWeWN3S3JjbUZ1Wkc5dGFYcGxYelFBcTNKaGJtUnZiV2w2WlY4MUFLdHlZVzVrYjIxcGVtVmZOZ0NvWTJodmEyVXhYelFCc25KaGJtUnZiV2w2WlY5dGIyUnBabWxsY3NPdWNtRnVaRzl0YVhwbFgyMXZaR1duUkdWbVlYVnNkSzF5WVc1a2IyMXBlbVZmYldsdTdhMXlZVzVrYjIxcGVtVmZiV0Y0U2JoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1DcDJSbGJHRjVYekVCcTJKdlpIbGZhbWwwZEdWeXc2ZGtaV3hoZVY4eUFhaGphRzlyWlRGZk1RR29ZMmh2YTJVeFh6SUJxbTF2WkdWZmRHbGphM01FcTIxdlpHVmZjbUZ1Wkc5dEJLdHlZVzVrYjIxcGVtVmZNd0NxYkdsdGFYUmZiVzlrWmFkRVpXWmhkV3gwcUdsdWRtVnlkR1Z5d3FoamFHOXJaVEZmTlFHb1kyaHZhMlV4WHpZQnJIbGhkMTl0YjJScFptbGxjcWhDYjJKeWFXNW9iNnBtY205dFgyeHBiV2wwT3FwamFHOXJaVjltY205dEFxZGtaV3hoZVY4MEFhaGphRzlyWlY5MGJ4YWplV0YzckV4bFpuUWdMeUJTYVdkb2RLcHNaV1owWDJ4cGJXbDBPcTlrWldabGJuTnBkbVZmWTJodmEyV21RM1Z6ZEc5dHFYSnBaMmgwWDNsaGR5U25aR1ZzWVhsZk5RR3NjbUZ1Wkc5dFgyTm9iMnRsdzZ4amFHOXJaVjl6Ykdsa1pYSUtyR05vYjJ0bFgyMWxkR2h2WktkRVpXWmhkV3gwcW5saGQxOXZabVp6WlhRQXFIUnZYMnhwYldsME9xaHNaV1owWDNsaGQ5RFhwMlJsYkdGNVh6WUJyMjF2WkdsbWFXVnlYMjltWm5ObGREaW9ZbTlrZVY5NVlYZkRyV05vYjJ0bFgzTnNhV1JsY25NQ3FuNXlhV2RvZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxbCtiR1ZtZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxdGhjSEJzZVY5a1pXeGhlY09yY21sbmFIUmZiR2x0YVhRNnJHUmxiR0Y1WDIxbGRHaHZaS1pTWVc1a2IyMm5aR1ZzWVhsZk13R29ZMmh2YTJVeFh6TUJwRzF2WkdXbVUzUmhkR2xqc0dSbGJHRjVYM0poYm1SdmJWOXRZWGdMcTJ4cGJXbDBYM053WldWa0FhZFNkVzV1YVc1bmdxSkRWTjRBT0sxa1pXeGhlVjlrWldaaGRXeDBBYkJrWld4aGVWOXlZVzVrYjIxZmJXbHVBYXR5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUF0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QXF0eVlXNWtiMjFwZW1WZk5BQ3JjbUZ1Wkc5dGFYcGxYelVBcTNKaGJtUnZiV2w2WlY4MkFLaGphRzlyWlRGZk5BR3ljbUZ1Wkc5dGFYcGxYMjF2WkdsbWFXVnl3cTV5WVc1a2IyMXBlbVZmYlc5a1phZEVaV1poZFd4MHJYSmhibVJ2YldsNlpWOXRhVzRBclhKaGJtUnZiV2w2WlY5dFlYZ0F1SEpoYm1SdmJXbDZaVjlqZFhOMGIyMWZjMnhwWkdWeWN3S25aR1ZzWVhsZk1RV3JZbTlrZVY5cWFYUjBaWExEcDJSbGJHRjVYeklKcUdOb2IydGxNVjh4QWFoamFHOXJaVEZmTWdHcWJXOWtaVjkwYVdOcmN3V3JiVzlrWlY5eVlXNWtiMjBFcTNKaGJtUnZiV2w2WlY4ekFLcHNhVzFwZEY5dGIyUmxwbE4zYVhSamFLaHBiblpsY25SbGNzS29ZMmh2YTJVeFh6VUJxR05vYjJ0bE1WODJBYXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTcVpuSnZiVjlzYVcxcGREcXFZMmh2YTJWZlpuSnZiUmFuWkdWc1lYbGZOQUdvWTJodmEyVmZkRzhXbzNsaGQ2eE1aV1owSUM4Z1VtbG5hSFNxYkdWbWRGOXNhVzFwZERxdlpHVm1aVzV6YVhabFgyTm9iMnRscDBSbFptRjFiSFNwY21sbmFIUmZlV0YzS2Fka1pXeGhlVjgxQWF4eVlXNWtiMjFmWTJodmEyWENyR05vYjJ0bFgzTnNhV1JsY2dxc1kyaHZhMlZmYldWMGFHOWtwMFJsWm1GMWJIU3FlV0YzWDI5bVpuTmxkQUNvZEc5ZmJHbHRhWFE2cUd4bFpuUmZlV0YzNnFka1pXeGhlVjgyQWE5dGIyUnBabWxsY2w5dlptWnpaWFRSLzB5b1ltOWtlVjk1WVhmRHJXTm9iMnRsWDNOc2FXUmxjbk1DcW41eWFXZG9kRjk1WVhlQ3JHOXdkR2x2Ym1Gc1gzbGhkd0NwY21GdVpHOXRhWHBsd3FsK2JHVm1kRjk1WVhlQ3JHOXdkR2x2Ym1Gc1gzbGhkd0NwY21GdVpHOXRhWHBsd3F0aGNIQnNlVjlrWld4aGVjT3JjbWxuYUhSZmJHbHRhWFE2ckdSbGJHRjVYMjFsZEdodlpLUlhZWGx6cDJSbGJHRjVYek1CcUdOb2IydGxNVjh6QWFSdGIyUmxwVlJwWTJ0enNHUmxiR0Y1WDNKaGJtUnZiVjl0WVhnQnEyeHBiV2wwWDNOd1pXVmtCcUZVM2dBNHJXUmxiR0Y1WDJSbFptRjFiSFFCc0dSbGJHRjVYM0poYm1SdmJWOXRhVzRCcTNKaGJtUnZiV2w2WlY4eEFLdHlZVzVrYjIxcGVtVmZNZ0MwWkdWc1lYbGZZM1Z6ZEc5dFgzTnNhV1JsY25NQ3EzSmhibVJ2YldsNlpWODBBS3R5WVc1a2IyMXBlbVZmTlFDcmNtRnVaRzl0YVhwbFh6WUFxR05vYjJ0bE1WODBBYkp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU3RjbUZ1Wkc5dGFYcGxYMjFwYmdDdGNtRnVaRzl0YVhwbFgyMWhlQUM0Y21GdVpHOXRhWHBsWDJOMWMzUnZiVjl6Ykdsa1pYSnpBcWRrWld4aGVWOHhCYXRpYjJSNVgycHBkSFJsY3NPblpHVnNZWGxmTWdpb1kyaHZhMlV4WHpFQnFHTm9iMnRsTVY4eUFhcHRiMlJsWDNScFkydHpCS3R0YjJSbFgzSmhibVJ2YlFTcmNtRnVaRzl0YVhwbFh6TUFxbXhwYldsMFgyMXZaR1duUkdWbVlYVnNkS2hwYm5abGNuUmxjc0tvWTJodmEyVXhYelVCcUdOb2IydGxNVjgyQWF4NVlYZGZiVzlrYVdacFpYS29SR2x6WVdKc1pXU3Fabkp2YlY5c2FXMXBkRHFxWTJodmEyVmZabkp2YlJhblpHVnNZWGxmTkFHb1kyaHZhMlZmZEc4V28zbGhkNnhNWldaMElDOGdVbWxuYUhTcWJHVm1kRjlzYVcxcGREcXZaR1ZtWlc1emFYWmxYMk5vYjJ0bHAwUmxabUYxYkhTcGNtbG5hSFJmZVdGM0xLZGtaV3hoZVY4MUFheHlZVzVrYjIxZlkyaHZhMlhDckdOb2IydGxYM05zYVdSbGNncXNZMmh2YTJWZmJXVjBhRzlrcDBSbFptRjFiSFNxZVdGM1gyOW1abk5sZEFDb2RHOWZiR2x0YVhRNnFHeGxablJmZVdGMzZxZGtaV3hoZVY4MkFhOXRiMlJwWm1sbGNsOXZabVp6WlhUUi8weW9ZbTlrZVY5NVlYZkRyV05vYjJ0bFgzTnNhV1JsY25NQ3FuNXlhV2RvZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxbCtiR1ZtZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdtcGNtRnVaRzl0YVhwbHdxdGhjSEJzZVY5a1pXeGhlY09yY21sbmFIUmZiR2x0YVhRNnJHUmxiR0Y1WDIxbGRHaHZaS1JYWVhsenAyUmxiR0Y1WHpNQnFHTm9iMnRsTVY4ekFhUnRiMlJscGxOMFlYUnBZN0JrWld4aGVWOXlZVzVrYjIxZmJXRjRBYXRzYVcxcGRGOXpjR1ZsWkFHblUyeHZkMmx1WjRLaVExVGVBRGl0WkdWc1lYbGZaR1ZtWVhWc2RBR3daR1ZzWVhsZmNtRnVaRzl0WDIxcGJnR3JjbUZ1Wkc5dGFYcGxYekhpcTNKaGJtUnZiV2w2WlY4eUhyUmtaV3hoZVY5amRYTjBiMjFmYzJ4cFpHVnljd2FyY21GdVpHOXRhWHBsWHpUNHEzSmhibVJ2YldsNlpWODFFNnR5WVc1a2IyMXBlbVZmTmhPb1kyaHZhMlV4WHpRQnNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzT3VjbUZ1Wkc5dGFYcGxYMjF2WkdXa1YyRjVjNjF5WVc1a2IyMXBlbVZmYldsdTRxMXlZVzVrYjIxcGVtVmZiV0Y0STdoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1HcDJSbGJHRjVYekVHcTJKdlpIbGZhbWwwZEdWeXc2ZGtaV3hoZVY4eUZxaGphRzlyWlRGZk1RR29ZMmh2YTJVeFh6SUJxbTF2WkdWZmRHbGphM01FcTIxdlpHVmZjbUZ1Wkc5dEJLdHlZVzVrYjIxcGVtVmZNeWlxYkdsdGFYUmZiVzlrWmFkRVpXWmhkV3gwcUdsdWRtVnlkR1Z5d3FoamFHOXJaVEZmTlFHb1kyaHZhMlV4WHpZQnJIbGhkMTl0YjJScFptbGxjcWhDYjJKeWFXNW9iNnBtY205dFgyeHBiV2wwT3FwamFHOXJaVjltY205dEFxZGtaV3hoZVY4MEJxaGphRzlyWlY5MGJ4YWplV0YzckV4bFpuUWdMeUJTYVdkb2RLcHNaV1owWDJ4cGJXbDBPcTlrWldabGJuTnBkbVZmWTJodmEyV21RM1Z6ZEc5dHFYSnBaMmgwWDNsaGQwT25aR1ZzWVhsZk5SYXNjbUZ1Wkc5dFgyTm9iMnRsdzZ4amFHOXJaVjl6Ykdsa1pYSUtyR05vYjJ0bFgyMWxkR2h2WktkRVpXWmhkV3gwcW5saGQxOXZabVp6WlhRQXFIUnZYMnhwYldsME9xaHNaV1owWDNsaGQrYW5aR1ZzWVhsZk5nS3ZiVzlrYVdacFpYSmZiMlptYzJWMDBNK29ZbTlrZVY5NVlYZkRyV05vYjJ0bFgzTnNhV1JsY25NQ3FuNXlhV2RvZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxbCtiR1ZtZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxdGhjSEJzZVY5a1pXeGhlY09yY21sbmFIUmZiR2x0YVhRNnJHUmxiR0Y1WDIxbGRHaHZaS1JYWVhsenAyUmxiR0Y1WHpNSnFHTm9iMnRsTVY4ekFhUnRiMlJscGxOMFlYUnBZN0JrWld4aGVWOXlZVzVrYjIxZmJXRjRBYXRzYVcxcGRGOXpjR1ZsWkFHaFZONEFPSzFrWld4aGVWOWtaV1poZFd4MEFiQmtaV3hoZVY5eVlXNWtiMjFmYldsdUFhdHlZVzVrYjIxcGVtVmZNZUtyY21GdVpHOXRhWHBsWHpJZXRHUmxiR0Y1WDJOMWMzUnZiVjl6Ykdsa1pYSnpCcXR5WVc1a2IyMXBlbVZmTlBpcmNtRnVaRzl0YVhwbFh6VVRxM0poYm1SdmJXbDZaVjgyRTZoamFHOXJaVEZmTkFHeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXc2NXlZVzVrYjIxcGVtVmZiVzlrWmFSWFlYbHpyWEpoYm1SdmJXbDZaVjl0YVc3aXJYSmhibVJ2YldsNlpWOXRZWGdqdUhKaGJtUnZiV2w2WlY5amRYTjBiMjFmYzJ4cFpHVnljd2FuWkdWc1lYbGZNUWFyWW05a2VWOXFhWFIwWlhMRHAyUmxiR0Y1WHpJV3FHTm9iMnRsTVY4eEFhaGphRzlyWlRGZk1nR3FiVzlrWlY5MGFXTnJjd1NyYlc5a1pWOXlZVzVrYjIwRXEzSmhibVJ2YldsNlpWOHpLS3BzYVcxcGRGOXRiMlJscDBSbFptRjFiSFNvYVc1MlpYSjBaWExDcUdOb2IydGxNVjgxQWFoamFHOXJaVEZmTmdHc2VXRjNYMjF2WkdsbWFXVnlxRUp2WW5KcGJtaHZxbVp5YjIxZmJHbHRhWFE2cW1Ob2IydGxYMlp5YjIwQ3AyUmxiR0Y1WHpRR3FHTm9iMnRsWDNSdkZxTjVZWGVzVEdWbWRDQXZJRkpwWjJoMHFteGxablJmYkdsdGFYUTZyMlJsWm1WdWMybDJaVjlqYUc5clphWkRkWE4wYjIycGNtbG5hSFJmZVdGM1E2ZGtaV3hoZVY4MUZxeHlZVzVrYjIxZlkyaHZhMlhEckdOb2IydGxYM05zYVdSbGNncXNZMmh2YTJWZmJXVjBhRzlrcDBSbFptRjFiSFNxZVdGM1gyOW1abk5sZEFDb2RHOWZiR2x0YVhRNnFHeGxablJmZVdGMzVxZGtaV3hoZVY4MkFxOXRiMlJwWm1sbGNsOXZabVp6WlhUUXo2aGliMlI1WDNsaGQ4T3RZMmh2YTJWZmMyeHBaR1Z5Y3dLcWZuSnBaMmgwWDNsaGQ0S3NiM0IwYVc5dVlXeGZlV0YzQUtseVlXNWtiMjFwZW1YQ3FYNXNaV1owWDNsaGQ0S3NiM0IwYVc5dVlXeGZlV0YzQUtseVlXNWtiMjFwZW1YQ3EyRndjR3g1WDJSbGJHRjV3NnR5YVdkb2RGOXNhVzFwZERxc1pHVnNZWGxmYldWMGFHOWtwRmRoZVhPblpHVnNZWGxmTXdtb1kyaHZhMlV4WHpNQnBHMXZaR1dtVTNSaGRHbGpzR1JsYkdGNVgzSmhibVJ2YlY5dFlYZ0JxMnhwYldsMFgzTndaV1ZrQWFsRGNtOTFZMmhwYm1lQ29rTlUzZ0E0cldSbGJHRjVYMlJsWm1GMWJIUUJzR1JsYkdGNVgzSmhibVJ2YlY5dGFXNEJxM0poYm1SdmJXbDZaVjh4QUt0eVlXNWtiMjFwZW1WZk1nQzBaR1ZzWVhsZlkzVnpkRzl0WDNOc2FXUmxjbk1DcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOUUNyY21GdVpHOXRhWHBsWHpZQXFHTm9iMnRsTVY4MEM3SnlZVzVrYjIxcGVtVmZiVzlrYVdacFpYTERybkpoYm1SdmJXbDZaVjl0YjJSbHAwUmxabUYxYkhTdGNtRnVaRzl0YVhwbFgyMXBiZ0N0Y21GdVpHOXRhWHBsWDIxaGVQVzRjbUZ1Wkc5dGFYcGxYMk4xYzNSdmJWOXpiR2xrWlhKekFxZGtaV3hoZVY4eEFhdGliMlI1WDJwcGRIUmxjc09uWkdWc1lYbGZNZ0dvWTJodmEyVXhYekVHcUdOb2IydGxNVjh5RnFwdGIyUmxYM1JwWTJ0ekNxdHRiMlJsWDNKaGJtUnZiUVNyY21GdVpHOXRhWHBsWHpNQXFteHBiV2wwWDIxdlpHV21VM2RwZEdOb3FHbHVkbVZ5ZEdWeXdxaGphRzlyWlRGZk5SQ29ZMmh2YTJVeFh6WUdySGxoZDE5dGIyUnBabWxsY3FoRWFYTmhZbXhsWktwbWNtOXRYMnhwYldsME9xcGphRzlyWlY5bWNtOXRGcWRrWld4aGVWODBBYWhqYUc5clpWOTBieGFqZVdGM3JFeGxablFnTHlCU2FXZG9kS3BzWldaMFgyeHBiV2wwT3E5a1pXWmxibk5wZG1WZlkyaHZhMlduUkdWbVlYVnNkS2x5YVdkb2RGOTVZWGNzcDJSbGJHRjVYelVCckhKaGJtUnZiVjlqYUc5clpjT3NZMmh2YTJWZmMyeHBaR1Z5Q3F4amFHOXJaVjl0WlhSb2IyU21RM1Z6ZEc5dHFubGhkMTl2Wm1aelpYUUFxSFJ2WDJ4cGJXbDBMcWhzWldaMFgzbGhkK09uWkdWc1lYbGZOZ0d2Ylc5a2FXWnBaWEpmYjJabWMyVjBENmhpYjJSNVgzbGhkOE90WTJodmEyVmZjMnhwWkdWeWN3YXFmbkpwWjJoMFgzbGhkNEtzYjNCMGFXOXVZV3hmZVdGM0FLbHlZVzVrYjIxcGVtWENxWDVzWldaMFgzbGhkNEtzYjNCMGFXOXVZV3hmZVdGM0FLbHlZVzVrYjIxcGVtWENxMkZ3Y0d4NVgyUmxiR0Y1dzZ0eWFXZG9kRjlzYVcxcGREcXNaR1ZzWVhsZmJXVjBhRzlrcDBSbFptRjFiSFNuWkdWc1lYbGZNd0dvWTJodmEyVXhYek1UcEcxdlpHV2xWR2xqYTNPd1pHVnNZWGxmY21GdVpHOXRYMjFoZUFHcmJHbHRhWFJmYzNCbFpXUUhvVlRlQURpdFpHVnNZWGxmWkdWbVlYVnNkQUd3WkdWc1lYbGZjbUZ1Wkc5dFgyMXBiZ0dyY21GdVpHOXRhWHBsWHpFQXEzSmhibVJ2YldsNlpWOHlBTFJrWld4aGVWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLcmNtRnVaRzl0YVhwbFh6UUFxM0poYm1SdmJXbDZaVjgxQUt0eVlXNWtiMjFwZW1WZk5nQ29ZMmh2YTJVeFh6UUxzbkpoYm1SdmJXbDZaVjl0YjJScFptbGxjc091Y21GdVpHOXRhWHBsWDIxdlpHV25SR1ZtWVhWc2RLMXlZVzVrYjIxcGVtVmZiV2x1QUsxeVlXNWtiMjFwZW1WZmJXRjQ5Ymh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUNwMlJsYkdGNVh6RUJxMkp2WkhsZmFtbDBkR1Z5dzZka1pXeGhlVjh5QWFoamFHOXJaVEZmTVFhb1kyaHZhMlV4WHpJV3FtMXZaR1ZmZEdsamEzTUtxMjF2WkdWZmNtRnVaRzl0Qkt0eVlXNWtiMjFwZW1WZk13Q3FiR2x0YVhSZmJXOWtaYVpUZDJsMFkyaW9hVzUyWlhKMFpYTENxR05vYjJ0bE1WODFFS2hqYUc5clpURmZOZ2FzZVdGM1gyMXZaR2xtYVdWeXFFUnBjMkZpYkdWa3FtWnliMjFmYkdsdGFYUTZxbU5vYjJ0bFgyWnliMjBXcDJSbGJHRjVYelFCcUdOb2IydGxYM1J2RnFONVlYZXNUR1ZtZENBdklGSnBaMmgwcW14bFpuUmZiR2x0YVhRNnIyUmxabVZ1YzJsMlpWOWphRzlyWmFkRVpXWmhkV3gwcVhKcFoyaDBYM2xoZHl5blpHVnNZWGxmTlFHc2NtRnVaRzl0WDJOb2IydGx3NnhqYUc5clpWOXpiR2xrWlhJS3JHTm9iMnRsWDIxbGRHaHZaS1pEZFhOMGIyMnFlV0YzWDI5bVpuTmxkQUNvZEc5ZmJHbHRhWFF1cUd4bFpuUmZlV0YzNDZka1pXeGhlVjgyQWE5dGIyUnBabWxsY2w5dlptWnpaWFFQcUdKdlpIbGZlV0YzdzYxamFHOXJaVjl6Ykdsa1pYSnpCcXArY21sbmFIUmZlV0YzZ3F4dmNIUnBiMjVoYkY5NVlYY0FxWEpoYm1SdmJXbDZaY0twZm14bFpuUmZlV0YzZ3F4dmNIUnBiMjVoYkY5NVlYY0FxWEpoYm1SdmJXbDZaY0tyWVhCd2JIbGZaR1ZzWVhuRHEzSnBaMmgwWDJ4cGJXbDBPcXhrWld4aGVWOXRaWFJvYjJTblJHVm1ZWFZzZEtka1pXeGhlVjh6QWFoamFHOXJaVEZmTXhPa2JXOWtaYVZVYVdOcmM3QmtaV3hoZVY5eVlXNWtiMjFmYldGNEFhdHNhVzFwZEY5emNHVmxaQWVvVTI1bFlXdHBibWVDb2tOVTNnQTRyV1JsYkdGNVgyUmxabUYxYkhRSnNHUmxiR0Y1WDNKaGJtUnZiVjl0YVc0RXEzSmhibVJ2YldsNlpWOHhBS3R5WVc1a2IyMXBlbVZmTWdDMFpHVnNZWGxmWTNWemRHOXRYM05zYVdSbGNuTUNxM0poYm1SdmJXbDZaVjgwQUt0eVlXNWtiMjFwZW1WZk5RQ3JjbUZ1Wkc5dGFYcGxYemJ6cUdOb2IydGxNVjgwQzdKeVlXNWtiMjFwZW1WZmJXOWthV1pwWlhMRHJuSmhibVJ2YldsNlpWOXRiMlJscEZkaGVYT3RjbUZ1Wkc5dGFYcGxYMjFwYmdDdGNtRnVaRzl0YVhwbFgyMWhlQUM0Y21GdVpHOXRhWHBsWDJOMWMzUnZiVjl6Ykdsa1pYSnpCcWRrWld4aGVWOHhBYXRpYjJSNVgycHBkSFJsY3NPblpHVnNZWGxmTWdHb1kyaHZhMlV4WHpFU3FHTm9iMnRsTVY4eUI2cHRiMlJsWDNScFkydHpDcXR0YjJSbFgzSmhibVJ2YlJDcmNtRnVaRzl0YVhwbFh6TUFxbXhwYldsMFgyMXZaR1dtVTNkcGRHTm9xR2x1ZG1WeWRHVnl3cWhqYUc5clpURmZOUWVvWTJodmEyVXhYellWckhsaGQxOXRiMlJwWm1sbGNxUlRjR2x1cW1aeWIyMWZiR2x0YVhRNnFtTm9iMnRsWDJaeWIyMENwMlJsYkdGNVh6UUJxR05vYjJ0bFgzUnZGcU41WVhlc1RHVm1kQ0F2SUZKcFoyaDBxbXhsWm5SZmJHbHRhWFEycjJSbFptVnVjMmwyWlY5amFHOXJaYVpEZFhOMGIyMnBjbWxuYUhSZmVXRjNLcWRrWld4aGVWODFBYXh5WVc1a2IyMWZZMmh2YTJYRHJHTm9iMnRsWDNOc2FXUmxjZ3FzWTJodmEyVmZiV1YwYUc5a3BrTjFjM1J2YmFwNVlYZGZiMlptYzJWMEFLaDBiMTlzYVcxcGRDNm9iR1ZtZEY5NVlYZnFwMlJsYkdGNVh6WUJyMjF2WkdsbWFXVnlYMjltWm5ObGRBNm9ZbTlrZVY5NVlYZkRyV05vYjJ0bFgzTnNhV1JsY25NR3FuNXlhV2RvZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxbCtiR1ZtZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxdGhjSEJzZVY5a1pXeGhlY09yY21sbmFIUmZiR2x0YVhRMnJHUmxiR0Y1WDIxbGRHaHZaS1pTWVc1a2IyMm5aR1ZzWVhsZk13R29ZMmh2YTJVeFh6TVRwRzF2WkdXbFZHbGphM093WkdWc1lYbGZjbUZ1Wkc5dFgyMWhlQWlyYkdsdGFYUmZjM0JsWldRSG9WVGVBRGl0WkdWc1lYbGZaR1ZtWVhWc2RBbXdaR1ZzWVhsZmNtRnVaRzl0WDIxcGJnU3JjbUZ1Wkc5dGFYcGxYekVBcTNKaGJtUnZiV2w2WlY4eUFMUmtaV3hoZVY5amRYTjBiMjFmYzJ4cFpHVnljd0tyY21GdVpHOXRhWHBsWHpRQXEzSmhibVJ2YldsNlpWODFBS3R5WVc1a2IyMXBlbVZmTnZPb1kyaHZhMlV4WHpRTHNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzT3VjbUZ1Wkc5dGFYcGxYMjF2WkdXa1YyRjVjNjF5WVc1a2IyMXBlbVZmYldsdUFLMXlZVzVrYjIxcGVtVmZiV0Y0QUxoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1HcDJSbGJHRjVYekVCcTJKdlpIbGZhbWwwZEdWeXc2ZGtaV3hoZVY4eUFhaGphRzlyWlRGZk1SS29ZMmh2YTJVeFh6SUhxbTF2WkdWZmRHbGphM01LcTIxdlpHVmZjbUZ1Wkc5dEVLdHlZVzVrYjIxcGVtVmZNd0NxYkdsdGFYUmZiVzlrWmFaVGQybDBZMmlvYVc1MlpYSjBaWExDcUdOb2IydGxNVjgxQjZoamFHOXJaVEZmTmhXc2VXRjNYMjF2WkdsbWFXVnlwRk53YVc2cVpuSnZiVjlzYVcxcGREcXFZMmh2YTJWZlpuSnZiUUtuWkdWc1lYbGZOQUdvWTJodmEyVmZkRzhXbzNsaGQ2eE1aV1owSUM4Z1VtbG5hSFNxYkdWbWRGOXNhVzFwZERhdlpHVm1aVzV6YVhabFgyTm9iMnRscGtOMWMzUnZiYWx5YVdkb2RGOTVZWGNxcDJSbGJHRjVYelVCckhKaGJtUnZiVjlqYUc5clpjT3NZMmh2YTJWZmMyeHBaR1Z5Q3F4amFHOXJaVjl0WlhSb2IyU21RM1Z6ZEc5dHFubGhkMTl2Wm1aelpYUUFxSFJ2WDJ4cGJXbDBMcWhzWldaMFgzbGhkK3FuWkdWc1lYbGZOZ0d2Ylc5a2FXWnBaWEpmYjJabWMyVjBEcWhpYjJSNVgzbGhkOE90WTJodmEyVmZjMnhwWkdWeWN3YXFmbkpwWjJoMFgzbGhkNEtzYjNCMGFXOXVZV3hmZVdGM0FLbHlZVzVrYjIxcGVtWENxWDVzWldaMFgzbGhkNEtzYjNCMGFXOXVZV3hmZVdGM0FLbHlZVzVrYjIxcGVtWENxMkZ3Y0d4NVgyUmxiR0Y1dzZ0eWFXZG9kRjlzYVcxcGREYXNaR1ZzWVhsZmJXVjBhRzlrcGxKaGJtUnZiYWRrWld4aGVWOHpBYWhqYUc5clpURmZNeE9rYlc5a1phVlVhV05yYzdCa1pXeGhlVjl5WVc1a2IyMWZiV0Y0Q0t0c2FXMXBkRjl6Y0dWbFpBZWpRV2x5Z3FKRFZONEFPSzFrWld4aGVWOWtaV1poZFd4MEJyQmtaV3hoZVY5eVlXNWtiMjFmYldsdUFhdHlZVzVrYjIxcGVtVmZNUUNyY21GdVpHOXRhWHBsWHpJQXRHUmxiR0Y1WDJOMWMzUnZiVjl6Ykdsa1pYSnpBcXR5WVc1a2IyMXBlbVZmTkFDcmNtRnVaRzl0YVhwbFh6VUFxM0poYm1SdmJXbDZaVjgyQUtoamFHOXJaVEZmTkJDeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwclhKaGJtUnZiV2w2WlY5dGFXNEFyWEpoYm1SdmJXbDZaVjl0WVhnQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLblpHVnNZWGxmTVFHclltOWtlVjlxYVhSMFpYTERwMlJsYkdGNVh6SUJxR05vYjJ0bE1WOHhDcWhqYUc5clpURmZNaGFxYlc5a1pWOTBhV05yY3dTcmJXOWtaVjl5WVc1a2IyMEVxM0poYm1SdmJXbDZaVjh6QUtwc2FXMXBkRjl0YjJSbHAwUmxabUYxYkhTb2FXNTJaWEowWlhMQ3FHTm9iMnRsTVY4MUJxaGphRzlyWlRGZk5oR3NlV0YzWDIxdlpHbG1hV1Z5cUVScGMyRmliR1ZrcW1aeWIyMWZiR2x0YVhRNnFtTm9iMnRsWDJaeWIyMFdwMlJsYkdGNVh6UUJxR05vYjJ0bFgzUnZGcU41WVhlc1RHVm1kQ0F2SUZKcFoyaDBxbXhsWm5SZmJHbHRhWFE2cjJSbFptVnVjMmwyWlY5amFHOXJaYWRFWldaaGRXeDBxWEpwWjJoMFgzbGhkeXluWkdWc1lYbGZOUUdzY21GdVpHOXRYMk5vYjJ0bHc2eGphRzlyWlY5emJHbGtaWElLckdOb2IydGxYMjFsZEdodlpLWkRkWE4wYjIycWVXRjNYMjltWm5ObGRBQ29kRzlmYkdsdGFYUTZxR3hsWm5SZmVXRjM2cWRrWld4aGVWODJBYTl0YjJScFptbGxjbDl2Wm1aelpYVFIvMHlvWW05a2VWOTVZWGZEcldOb2IydGxYM05zYVdSbGNuTUdxbjV5YVdkb2RGOTVZWGVDckc5d2RHbHZibUZzWDNsaGR3Q3BjbUZ1Wkc5dGFYcGx3cWwrYkdWbWRGOTVZWGVDckc5d2RHbHZibUZzWDNsaGR3Q3BjbUZ1Wkc5dGFYcGx3cXRoY0hCc2VWOWtaV3hoZWNPcmNtbG5hSFJmYkdsdGFYUTZyR1JsYkdGNVgyMWxkR2h2WktkRVpXWmhkV3gwcDJSbGJHRjVYek1CcUdOb2IydGxNVjh6REtSdGIyUmxwbE4wWVhScFk3QmtaV3hoZVY5eVlXNWtiMjFmYldGNEFhdHNhVzFwZEY5emNHVmxaQUdoVk40QU9LMWtaV3hoZVY5a1pXWmhkV3gwQmJCa1pXeGhlVjl5WVc1a2IyMWZiV2x1QWF0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBdEdSbGJHRjVYMk4xYzNSdmJWOXpiR2xrWlhKekFxdHlZVzVrYjIxcGVtVmZOQUNyY21GdVpHOXRhWHBsWHpVQXEzSmhibVJ2YldsNlpWODJBS2hqYUc5clpURmZOQkN5Y21GdVpHOXRhWHBsWDIxdlpHbG1hV1Z5d3E1eVlXNWtiMjFwZW1WZmJXOWtaYWRFWldaaGRXeDByWEpoYm1SdmJXbDZaVjl0YVc0QXJYSmhibVJ2YldsNlpWOXRZWGdBdUhKaGJtUnZiV2w2WlY5amRYTjBiMjFmYzJ4cFpHVnljd0tuWkdWc1lYbGZNUUdyWW05a2VWOXFhWFIwWlhMRHAyUmxiR0Y1WHpJQnFHTm9iMnRsTVY4eENxaGphRzlyWlRGZk1oYXFiVzlrWlY5MGFXTnJjd1NyYlc5a1pWOXlZVzVrYjIwRXEzSmhibVJ2YldsNlpWOHpBS3BzYVcxcGRGOXRiMlJscDBSbFptRjFiSFNvYVc1MlpYSjBaWExDcUdOb2IydGxNVjgxQnFoamFHOXJaVEZmTmhHc2VXRjNYMjF2WkdsbWFXVnlxRVJwYzJGaWJHVmtxbVp5YjIxZmJHbHRhWFE2cW1Ob2IydGxYMlp5YjIwV3AyUmxiR0Y1WHpRQnFHTm9iMnRsWDNSdkZxTjVZWGVzVEdWbWRDQXZJRkpwWjJoMHFteGxablJmYkdsdGFYUTZyMlJsWm1WdWMybDJaVjlqYUc5clphZEVaV1poZFd4MHFYSnBaMmgwWDNsaGR5eW5aR1ZzWVhsZk5RR3NjbUZ1Wkc5dFgyTm9iMnRsdzZ4amFHOXJaVjl6Ykdsa1pYSUtyR05vYjJ0bFgyMWxkR2h2WktaRGRYTjBiMjJxZVdGM1gyOW1abk5sZEFDb2RHOWZiR2x0YVhRNnFHeGxablJmZVdGMzZxZGtaV3hoZVY4MkFhOXRiMlJwWm1sbGNsOXZabVp6WlhUUi8weW9ZbTlrZVY5NVlYZkRyV05vYjJ0bFgzTnNhV1JsY25NR3FuNXlhV2RvZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxbCtiR1ZtZEY5NVlYZUNyRzl3ZEdsdmJtRnNYM2xoZHdDcGNtRnVaRzl0YVhwbHdxdGhjSEJzZVY5a1pXeGhlY09yY21sbmFIUmZiR2x0YVhRNnJHUmxiR0Y1WDIxbGRHaHZaS2RFWldaaGRXeDBwMlJsYkdGNVh6TUJxR05vYjJ0bE1WOHpES1J0YjJSbHBsTjBZWFJwWTdCa1pXeGhlVjl5WVc1a2IyMWZiV0Y0QWF0c2FXMXBkRjl6Y0dWbFpBR29ZbkpsWVd0ZmJHT0RwWE4wWVhSbGxxaFRkR0Z1WkdsdVo2ZFRiRzkzYVc1bnFVTnliM1ZqYUdsdVo2aFRibVZoYTJsdVo2MUJhWElnUTNKdmRXTm9hVzVub1g2dlpHbHpZV0pzWlY5dmJsOXdaV1Zyd3Fwb2FXUmxYM05vYjNSenFFSnlaV0ZySUV4RKRkYXRlqzA3LzI0IDE2OjM5pmF1dGhvcqxyYW16YW43Nzc4ODg="
        }, 
        [4] = {
            name = "Snapper (Nyanza Snapshot)", 
            str = "g6Zjb25maWfabCRnYWhsYkdWdFpXNTBjNFdtWVc1bmJHVnpocWRpZFdsc1pHVnlpcWhUZEdGdVpHbHVaNEtoVk40QVJLZGtaV3hoZVY4eUJhZGtaV3hoZVY4ekFxcHRiMlJsWDNScFkydHpCS3R0YjJSbFgzSmhibVJ2YlFTblpHVnNZWGxmTkFLcWJHbHRhWFJmYlc5a1phWlRkMmwwWTJpcVpuSnZiVjlzYVcxcGREcW9kRzlmYkdsdGFYUThxMnhwYldsMFgzTndaV1ZrQks5a1pXWmxibk5wZG1WZlkyaHZhMlduUkdWbVlYVnNkS3h5WVc1a2IyMWZZMmh2YTJYQ3JHTm9iMnRsWDNOc2FXUmxjZ3FzWTJodmEyVmZiV1YwYUc5a3AwUmxabUYxYkhTcVkyaHZhMlZmWm5KdmJSYW9ZMmh2YTJWZmRHOFdyV05vYjJ0bFgzTnNhV1JsY25NQ3AyUmxiR0Y1WHpjQ3AyUmxiR0Y1WHpnQ3FHTm9iMnRsTVY4eEFhaGphRzlyWlRGZk1nR29ZMmh2YTJVeFh6TUJxR05vYjJ0bE1WODBBYWhqYUc5clpURmZOUUdvWTJodmEyVXhYellCcDJSbGJHRjVYemtDcUdOb2IydGxNVjg0QWFoamFHOXJaVEZmT1FHcFkyaHZhMlV4WHpFd0FhaGtaV3hoZVY4eE1BS3NlV0YzWDIxdlpHbG1hV1Z5cUVScGMyRmliR1ZrcjIxdlpHbG1hV1Z5WDI5bVpuTmxkTkgvVEtoaWIyUjVYM2xoZDhPcWJHVm1kRjlzYVcxcGREcXJjbWxuYUhSZmJHbHRhWFE2cW5saGQxOXZabVp6WlhRQXFHeGxablJmZVdGMzU2bHlhV2RvZEY5NVlYY29xMkZ3Y0d4NVgyUmxiR0Y1dzZ4a1pXeGhlVjl0WlhSb2IyU2tWMkY1YzYxa1pXeGhlVjlrWldaaGRXeDBBYkJrWld4aGVWOXlZVzVrYjIxZmJXbHVBYkJrWld4aGVWOXlZVzVrYjIxZmJXRjRBYlJrWld4aGVWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dXcmNtRnVaRzl0YVhwbFh6RUFxM0poYm1SdmJXbDZaVjh5QUt0eVlXNWtiMjFwZW1WZk13Q3VjbUZ1Wkc5dGFYcGxYMjF2WkdXblJHVm1ZWFZzZEsxeVlXNWtiMjFwZW1WZmJXbHVBS3R5WVc1a2IyMXBlbVZmTmdDdGNtRnVaRzl0YVhwbFgyMWhlQUNyY21GdVpHOXRhWHBsWHpnQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLc2NtRnVaRzl0YVhwbFh6RXdBS3ArY21sbmFIUmZlV0YzZ3FseVlXNWtiMjFwZW1YQ3JHOXdkR2x2Ym1Gc1gzbGhkd0NuWkdWc1lYbGZOUlNyWW05a2VWOXFhWFIwWlhMRHNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzS3JjbUZ1Wkc5dGFYcGxYelFBcTNKaGJtUnZiV2w2WlY4M0FLdHlZVzVrYjIxcGVtVmZPUUNvWTJodmEyVXhYemNCbzNsaGQ2eE1aV1owSUM4Z1VtbG5hSFNyY21GdVpHOXRhWHBsWHpVQXBHMXZaR1dtVTNSaGRHbGpxR2x1ZG1WeWRHVnl3cWRrWld4aGVWODJBcWwrYkdWbWRGOTVZWGVDcVhKaGJtUnZiV2w2WmNLc2IzQjBhVzl1WVd4ZmVXRjNBS2RrWld4aGVWOHhCYUpEVk40QVJLZGtaV3hoZVY4eUJhZGtaV3hoZVY4ekFxcHRiMlJsWDNScFkydHpCS3R0YjJSbFgzSmhibVJ2YlFTblpHVnNZWGxmTkFLcWJHbHRhWFJmYlc5a1phWlRkMmwwWTJpcVpuSnZiVjlzYVcxcGREcW9kRzlmYkdsdGFYUThxMnhwYldsMFgzTndaV1ZrQks5a1pXWmxibk5wZG1WZlkyaHZhMlduUkdWbVlYVnNkS3h5WVc1a2IyMWZZMmh2YTJYQ3JHTm9iMnRsWDNOc2FXUmxjZ3FzWTJodmEyVmZiV1YwYUc5a3AwUmxabUYxYkhTcVkyaHZhMlZmWm5KdmJSYW9ZMmh2YTJWZmRHOFdyV05vYjJ0bFgzTnNhV1JsY25NQ3AyUmxiR0Y1WHpjQ3AyUmxiR0Y1WHpnQ3FHTm9iMnRsTVY4eEFhaGphRzlyWlRGZk1nR29ZMmh2YTJVeFh6TUJxR05vYjJ0bE1WODBBYWhqYUc5clpURmZOUUdvWTJodmEyVXhYellCcDJSbGJHRjVYemtDcUdOb2IydGxNVjg0QWFoamFHOXJaVEZmT1FHcFkyaHZhMlV4WHpFd0FhaGtaV3hoZVY4eE1BS3NlV0YzWDIxdlpHbG1hV1Z5cUVScGMyRmliR1ZrcjIxdlpHbG1hV1Z5WDI5bVpuTmxkTkgvVEtoaWIyUjVYM2xoZDhPcWJHVm1kRjlzYVcxcGREcXJjbWxuYUhSZmJHbHRhWFE2cW5saGQxOXZabVp6WlhRQXFHeGxablJmZVdGMzU2bHlhV2RvZEY5NVlYY29xMkZ3Y0d4NVgyUmxiR0Y1dzZ4a1pXeGhlVjl0WlhSb2IyU2tWMkY1YzYxa1pXeGhlVjlrWldaaGRXeDBBYkJrWld4aGVWOXlZVzVrYjIxZmJXbHVBYkJrWld4aGVWOXlZVzVrYjIxZmJXRjRBYlJrWld4aGVWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dXcmNtRnVaRzl0YVhwbFh6RUFxM0poYm1SdmJXbDZaVjh5QUt0eVlXNWtiMjFwZW1WZk13Q3VjbUZ1Wkc5dGFYcGxYMjF2WkdXblJHVm1ZWFZzZEsxeVlXNWtiMjFwZW1WZmJXbHVBS3R5WVc1a2IyMXBlbVZmTmdDdGNtRnVaRzl0YVhwbFgyMWhlQUNyY21GdVpHOXRhWHBsWHpnQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLc2NtRnVaRzl0YVhwbFh6RXdBS3ArY21sbmFIUmZlV0YzZ3FseVlXNWtiMjFwZW1YQ3JHOXdkR2x2Ym1Gc1gzbGhkd0NuWkdWc1lYbGZOUlNyWW05a2VWOXFhWFIwWlhMRHNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzS3JjbUZ1Wkc5dGFYcGxYelFBcTNKaGJtUnZiV2w2WlY4M0FLdHlZVzVrYjIxcGVtVmZPUUNvWTJodmEyVXhYemNCbzNsaGQ2eE1aV1owSUM4Z1VtbG5hSFNyY21GdVpHOXRhWHBsWHpVQXBHMXZaR1dtVTNSaGRHbGpxR2x1ZG1WeWRHVnl3cWRrWld4aGVWODJBcWwrYkdWbWRGOTVZWGVDcVhKaGJtUnZiV2w2WmNLc2IzQjBhVzl1WVd4ZmVXRjNBS2RrWld4aGVWOHhCYWRTZFc1dWFXNW5ncUZVM2dCRXAyUmxiR0Y1WHpJRnAyUmxiR0Y1WHpNQnFtMXZaR1ZmZEdsamEzTUVxMjF2WkdWZmNtRnVaRzl0Qktka1pXeGhlVjgwQWFwc2FXMXBkRjl0YjJSbHBsTjNhWFJqYUtwbWNtOXRYMnhwYldsME9xaDBiMTlzYVcxcGREeXJiR2x0YVhSZmMzQmxaV1FPcjJSbFptVnVjMmwyWlY5amFHOXJaYWRFWldaaGRXeDBySEpoYm1SdmJWOWphRzlyWmNLc1kyaHZhMlZmYzJ4cFpHVnlDcXhqYUc5clpWOXRaWFJvYjJTblJHVm1ZWFZzZEtwamFHOXJaVjltY205dEZxaGphRzlyWlY5MGJ4YXRZMmh2YTJWZmMyeHBaR1Z5Y3dLblpHVnNZWGxmTndLblpHVnNZWGxmT0FLb1kyaHZhMlV4WHpFQnFHTm9iMnRsTVY4eUFhaGphRzlyWlRGZk13R29ZMmh2YTJVeFh6UUJxR05vYjJ0bE1WODFBYWhqYUc5clpURmZOZ0duWkdWc1lYbGZPUUtvWTJodmEyVXhYemdCcUdOb2IydGxNVjg1QWFsamFHOXJaVEZmTVRBQnFHUmxiR0Y1WHpFd0FxeDVZWGRmYlc5a2FXWnBaWEtvUkdsellXSnNaV1N2Ylc5a2FXWnBaWEpmYjJabWMyVjAwZjlNcUdKdlpIbGZlV0YzdzZwc1pXWjBYMnhwYldsME9xdHlhV2RvZEY5c2FXMXBkRHFxZVdGM1gyOW1abk5sZEFDb2JHVm1kRjk1WVhmbnFYSnBaMmgwWDNsaGR5aXJZWEJ3YkhsZlpHVnNZWG5EckdSbGJHRjVYMjFsZEdodlpLUlhZWGx6cldSbGJHRjVYMlJsWm1GMWJIUUJzR1JsYkdGNVgzSmhibVJ2YlY5dGFXNEJzR1JsYkdGNVgzSmhibVJ2YlY5dFlYZ0J0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QmF0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBcTNKaGJtUnZiV2w2WlY4ekFLNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwclhKaGJtUnZiV2w2WlY5dGFXNEFxM0poYm1SdmJXbDZaVjgyQUsxeVlXNWtiMjFwZW1WZmJXRjRBS3R5WVc1a2IyMXBlbVZmT0FDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXF4eVlXNWtiMjFwZW1WZk1UQUFxbjV5YVdkb2RGOTVZWGVDcVhKaGJtUnZiV2w2WmNLc2IzQjBhVzl1WVd4ZmVXRjNBS2RrWld4aGVWODFDcXRpYjJSNVgycHBkSFJsY3NPeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxdHlZVzVrYjIxcGVtVmZOQUNyY21GdVpHOXRhWHBsWHpjQXEzSmhibVJ2YldsNlpWODVBS2hqYUc5clpURmZOd0dqZVdGM3JFeGxablFnTHlCU2FXZG9kS3R5WVc1a2IyMXBlbVZmTlFDa2JXOWtaYVpUZEdGMGFXT29hVzUyWlhKMFpYTENwMlJsYkdGNVh6WUNxWDVzWldaMFgzbGhkNEtwY21GdVpHOXRhWHBsd3F4dmNIUnBiMjVoYkY5NVlYY0FwMlJsYkdGNVh6RUZva05VM2dCRXAyUmxiR0Y1WHpJRnAyUmxiR0Y1WHpNQnFtMXZaR1ZmZEdsamEzTUVxMjF2WkdWZmNtRnVaRzl0Qktka1pXeGhlVjgwQWFwc2FXMXBkRjl0YjJSbHBsTjNhWFJqYUtwbWNtOXRYMnhwYldsME9xaDBiMTlzYVcxcGREeXJiR2x0YVhSZmMzQmxaV1FPcjJSbFptVnVjMmwyWlY5amFHOXJaYWRFWldaaGRXeDBySEpoYm1SdmJWOWphRzlyWmNLc1kyaHZhMlZmYzJ4cFpHVnlDcXhqYUc5clpWOXRaWFJvYjJTblJHVm1ZWFZzZEtwamFHOXJaVjltY205dEZxaGphRzlyWlY5MGJ4YXRZMmh2YTJWZmMyeHBaR1Z5Y3dLblpHVnNZWGxmTndLblpHVnNZWGxmT0FLb1kyaHZhMlV4WHpFQnFHTm9iMnRsTVY4eUFhaGphRzlyWlRGZk13R29ZMmh2YTJVeFh6UUJxR05vYjJ0bE1WODFBYWhqYUc5clpURmZOZ0duWkdWc1lYbGZPUUtvWTJodmEyVXhYemdCcUdOb2IydGxNVjg1QWFsamFHOXJaVEZmTVRBQnFHUmxiR0Y1WHpFd0FxeDVZWGRmYlc5a2FXWnBaWEtvUkdsellXSnNaV1N2Ylc5a2FXWnBaWEpmYjJabWMyVjAwZjlNcUdKdlpIbGZlV0YzdzZwc1pXWjBYMnhwYldsME9xdHlhV2RvZEY5c2FXMXBkRHFxZVdGM1gyOW1abk5sZEFDb2JHVm1kRjk1WVhmbnFYSnBaMmgwWDNsaGR5aXJZWEJ3YkhsZlpHVnNZWG5EckdSbGJHRjVYMjFsZEdodlpLUlhZWGx6cldSbGJHRjVYMlJsWm1GMWJIUUJzR1JsYkdGNVgzSmhibVJ2YlY5dGFXNEJzR1JsYkdGNVgzSmhibVJ2YlY5dFlYZ0J0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QmF0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBcTNKaGJtUnZiV2w2WlY4ekFLNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwclhKaGJtUnZiV2w2WlY5dGFXNEFxM0poYm1SdmJXbDZaVjgyQUsxeVlXNWtiMjFwZW1WZmJXRjRBS3R5WVc1a2IyMXBlbVZmT0FDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXF4eVlXNWtiMjFwZW1WZk1UQUFxbjV5YVdkb2RGOTVZWGVDcVhKaGJtUnZiV2w2WmNLc2IzQjBhVzl1WVd4ZmVXRjNBS2RrWld4aGVWODFDcXRpYjJSNVgycHBkSFJsY3NPeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxdHlZVzVrYjIxcGVtVmZOQUNyY21GdVpHOXRhWHBsWHpjQXEzSmhibVJ2YldsNlpWODVBS2hqYUc5clpURmZOd0dqZVdGM3JFeGxablFnTHlCU2FXZG9kS3R5WVc1a2IyMXBlbVZmTlFDa2JXOWtaYVpUZEdGMGFXT29hVzUyWlhKMFpYTENwMlJsYkdGNVh6WUNxWDVzWldaMFgzbGhkNEtwY21GdVpHOXRhWHBsd3F4dmNIUnBiMjVoYkY5NVlYY0FwMlJsYkdGNVh6RUZwMU5zYjNkcGJtZUNvVlRlQUVTblpHVnNZWGxmTWdxblpHVnNZWGxmTXdLcWJXOWtaVjkwYVdOcmN3YXJiVzlrWlY5eVlXNWtiMjBFcDJSbGJHRjVYelFDcW14cGJXbDBYMjF2WkdXbVUzZHBkR05vcW1aeWIyMWZiR2x0YVhRNnFIUnZYMnhwYldsMFBLdHNhVzFwZEY5emNHVmxaQW12WkdWbVpXNXphWFpsWDJOb2IydGxwa04xYzNSdmJheHlZVzVrYjIxZlkyaHZhMlhEckdOb2IydGxYM05zYVdSbGNncXNZMmh2YTJWZmJXVjBhRzlrcDBSbFptRjFiSFNxWTJodmEyVmZabkp2YlFLb1kyaHZhMlZmZEc4V3JXTm9iMnRsWDNOc2FXUmxjbk1DcDJSbGJHRjVYemNDcDJSbGJHRjVYemdDcUdOb2IydGxNVjh4QWFoamFHOXJaVEZmTWdHb1kyaHZhMlV4WHpNQnFHTm9iMnRsTVY4MEFhaGphRzlyWlRGZk5RR29ZMmh2YTJVeFh6WUJwMlJsYkdGNVh6a0NxR05vYjJ0bE1WODRBYWhqYUc5clpURmZPUUdwWTJodmEyVXhYekV3QWFoa1pXeGhlVjh4TUFLc2VXRjNYMjF2WkdsbWFXVnlxRVJwYzJGaWJHVmtyMjF2WkdsbWFXVnlYMjltWm5ObGRORFBxR0p2WkhsZmVXRjN3NnBzWldaMFgyeHBiV2wwT3F0eWFXZG9kRjlzYVcxcGREcXFlV0YzWDI5bVpuTmxkQUNvYkdWbWRGOTVZWGZRM2FseWFXZG9kRjk1WVhjeXEyRndjR3g1WDJSbGJHRjV3NnhrWld4aGVWOXRaWFJvYjJTa1YyRjVjNjFrWld4aGVWOWtaV1poZFd4MEFiQmtaV3hoZVY5eVlXNWtiMjFmYldsdUFiQmtaV3hoZVY5eVlXNWtiMjFmYldGNEFiUmtaV3hoZVY5amRYTjBiMjFmYzJ4cFpHVnljd1dyY21GdVpHOXRhWHBsWHpFQXEzSmhibVJ2YldsNlpWOHlBS3R5WVc1a2IyMXBlbVZmTXdDdWNtRnVaRzl0YVhwbFgyMXZaR1duUkdWbVlYVnNkSzF5WVc1a2IyMXBlbVZmYldsdUFLdHlZVzVrYjIxcGVtVmZOZ0N0Y21GdVpHOXRhWHBsWDIxaGVBQ3JjbUZ1Wkc5dGFYcGxYemdBdUhKaGJtUnZiV2w2WlY5amRYTjBiMjFmYzJ4cFpHVnljd0tzY21GdVpHOXRhWHBsWHpFd0FLcCtjbWxuYUhSZmVXRjNncWx5WVc1a2IyMXBlbVhDckc5d2RHbHZibUZzWDNsaGR3Q25aR1ZzWVhsZk5SU3JZbTlrZVY5cWFYUjBaWExEc25KaGJtUnZiV2w2WlY5dGIyUnBabWxsY3NLcmNtRnVaRzl0YVhwbFh6UUFxM0poYm1SdmJXbDZaVjgzQUt0eVlXNWtiMjFwZW1WZk9RQ29ZMmh2YTJVeFh6Y0JvM2xoZDZ4TVpXWjBJQzhnVW1sbmFIU3JjbUZ1Wkc5dGFYcGxYelVBcEcxdlpHV2xWR2xqYTNPb2FXNTJaWEowWlhMQ3AyUmxiR0Y1WHpZQ3FYNXNaV1owWDNsaGQ0S3BjbUZ1Wkc5dGFYcGx3cXh2Y0hScGIyNWhiRjk1WVhjQXAyUmxiR0Y1WHpFS29rTlUzZ0JFcDJSbGJHRjVYeklLcDJSbGJHRjVYek1DcW0xdlpHVmZkR2xqYTNNR3EyMXZaR1ZmY21GdVpHOXRCS2RrWld4aGVWODBBcXBzYVcxcGRGOXRiMlJscGxOM2FYUmphS3BtY205dFgyeHBiV2wwT3FoMGIxOXNhVzFwZER5cmJHbHRhWFJmYzNCbFpXUUpyMlJsWm1WdWMybDJaVjlqYUc5clphWkRkWE4wYjIyc2NtRnVaRzl0WDJOb2IydGx3NnhqYUc5clpWOXpiR2xrWlhJS3JHTm9iMnRsWDIxbGRHaHZaS2RFWldaaGRXeDBxbU5vYjJ0bFgyWnliMjBDcUdOb2IydGxYM1J2RnExamFHOXJaVjl6Ykdsa1pYSnpBcWRrWld4aGVWODNBcWRrWld4aGVWODRBcWhqYUc5clpURmZNUUdvWTJodmEyVXhYeklCcUdOb2IydGxNVjh6QWFoamFHOXJaVEZmTkFHb1kyaHZhMlV4WHpVQnFHTm9iMnRsTVY4MkFhZGtaV3hoZVY4NUFxaGphRzlyWlRGZk9BR29ZMmh2YTJVeFh6a0JxV05vYjJ0bE1WOHhNQUdvWkdWc1lYbGZNVEFDckhsaGQxOXRiMlJwWm1sbGNxaEVhWE5oWW14bFpLOXRiMlJwWm1sbGNsOXZabVp6WlhUUXo2aGliMlI1WDNsaGQ4T3FiR1ZtZEY5c2FXMXBkRHFyY21sbmFIUmZiR2x0YVhRNnFubGhkMTl2Wm1aelpYUUFxR3hsWm5SZmVXRjMwTjJwY21sbmFIUmZlV0YzTXF0aGNIQnNlVjlrWld4aGVjT3NaR1ZzWVhsZmJXVjBhRzlrcEZkaGVYT3RaR1ZzWVhsZlpHVm1ZWFZzZEFHd1pHVnNZWGxmY21GdVpHOXRYMjFwYmdHd1pHVnNZWGxmY21GdVpHOXRYMjFoZUFHMFpHVnNZWGxmWTNWemRHOXRYM05zYVdSbGNuTUZxM0poYm1SdmJXbDZaVjh4QUt0eVlXNWtiMjFwZW1WZk1nQ3JjbUZ1Wkc5dGFYcGxYek1Bcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU3RjbUZ1Wkc5dGFYcGxYMjFwYmdDcmNtRnVaRzl0YVhwbFh6WUFyWEpoYm1SdmJXbDZaVjl0WVhnQXEzSmhibVJ2YldsNlpWODRBTGh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUNySEpoYm1SdmJXbDZaVjh4TUFDcWZuSnBaMmgwWDNsaGQ0S3BjbUZ1Wkc5dGFYcGx3cXh2Y0hScGIyNWhiRjk1WVhjQXAyUmxiR0Y1WHpVVXEySnZaSGxmYW1sMGRHVnl3N0p5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOd0NyY21GdVpHOXRhWHBsWHprQXFHTm9iMnRsTVY4M0FhTjVZWGVzVEdWbWRDQXZJRkpwWjJoMHEzSmhibVJ2YldsNlpWODFBS1J0YjJSbHBWUnBZMnR6cUdsdWRtVnlkR1Z5d3Fka1pXeGhlVjgyQXFsK2JHVm1kRjk1WVhlQ3FYSmhibVJ2YldsNlpjS3NiM0IwYVc5dVlXeGZlV0YzQUtka1pXeGhlVjh4Q3FsRGNtOTFZMmhwYm1lQ29WVGVBRVNuWkdWc1lYbGZNZ1duWkdWc1lYbGZNd0dxYlc5a1pWOTBhV05yY3dTcmJXOWtaVjl5WVc1a2IyMEVwMlJsYkdGNVh6UUJxbXhwYldsMFgyMXZaR1duUkdWbVlYVnNkS3BtY205dFgyeHBiV2wwUEtoMGIxOXNhVzFwZER5cmJHbHRhWFJmYzNCbFpXUUJyMlJsWm1WdWMybDJaVjlqYUc5clphZEVaV1poZFd4MHJISmhibVJ2YlY5amFHOXJaY09zWTJodmEyVmZjMnhwWkdWeUNxeGphRzlyWlY5dFpYUm9iMlNtUTNWemRHOXRxbU5vYjJ0bFgyWnliMjBXcUdOb2IydGxYM1J2RnExamFHOXJaVjl6Ykdsa1pYSnpCcWRrWld4aGVWODNBcWRrWld4aGVWODRBcWhqYUc5clpURmZNUWFvWTJodmEyVXhYeklXcUdOb2IydGxNVjh6RTZoamFHOXJaVEZmTkF1b1kyaHZhMlV4WHpVUXFHTm9iMnRsTVY4MkJxZGtaV3hoZVY4NUFxaGphRzlyWlRGZk9BR29ZMmh2YTJVeFh6a0JxV05vYjJ0bE1WOHhNQUdvWkdWc1lYbGZNVEFDckhsaGQxOXRiMlJwWm1sbGNxaEVhWE5oWW14bFpLOXRiMlJwWm1sbGNsOXZabVp6WlhRUHFHSnZaSGxmZVdGM3c2cHNaV1owWDJ4cGJXbDBPcXR5YVdkb2RGOXNhVzFwZERxcWVXRjNYMjltWm5ObGRBQ29iR1ZtZEY5NVlYZm5xWEpwWjJoMFgzbGhkeWlyWVhCd2JIbGZaR1ZzWVhuRHJHUmxiR0Y1WDIxbGRHaHZaS1JYWVhsenJXUmxiR0Y1WDJSbFptRjFiSFFCc0dSbGJHRjVYM0poYm1SdmJWOXRhVzRCc0dSbGJHRjVYM0poYm1SdmJWOXRZWGdCdEdSbGJHRjVYMk4xYzNSdmJWOXpiR2xrWlhKekJhdHlZVzVrYjIxcGVtVmZNUUNyY21GdVpHOXRhWHBsWHpJQXEzSmhibVJ2YldsNlpWOHpBSzV5WVc1a2IyMXBlbVZmYlc5a1phZEVaV1poZFd4MHJYSmhibVJ2YldsNlpWOXRhVzRBcTNKaGJtUnZiV2w2WlY4MkFLMXlZVzVrYjIxcGVtVmZiV0Y0QUt0eVlXNWtiMjFwZW1WZk9BQzRjbUZ1Wkc5dGFYcGxYMk4xYzNSdmJWOXpiR2xrWlhKekFxeHlZVzVrYjIxcGVtVmZNVEFBcW41eWFXZG9kRjk1WVhlQ3FYSmhibVJ2YldsNlpjS3NiM0IwYVc5dVlXeGZlV0YzQUtka1pXeGhlVjgxRDZ0aWIyUjVYMnBwZEhSbGNzT3ljbUZ1Wkc5dGFYcGxYMjF2WkdsbWFXVnl3cXR5WVc1a2IyMXBlbVZmTkFDcmNtRnVaRzl0YVhwbFh6Y0FxM0poYm1SdmJXbDZaVjg1QUtoamFHOXJaVEZmTndHamVXRjNyRXhsWm5RZ0x5QlNhV2RvZEt0eVlXNWtiMjFwZW1WZk5RQ2tiVzlrWmFaVGRHRjBhV09vYVc1MlpYSjBaWExDcDJSbGJHRjVYellDcVg1c1pXWjBYM2xoZDRLcGNtRnVaRzl0YVhwbHdxeHZjSFJwYjI1aGJGOTVZWGNBcDJSbGJHRjVYekVGb2tOVTNnQkVwMlJsYkdGNVh6SUZwMlJsYkdGNVh6TUJxbTF2WkdWZmRHbGphM01FcTIxdlpHVmZjbUZ1Wkc5dEJLZGtaV3hoZVY4MEFhcHNhVzFwZEY5dGIyUmxwMFJsWm1GMWJIU3Fabkp2YlY5c2FXMXBkRHlvZEc5ZmJHbHRhWFE4cTJ4cGJXbDBYM053WldWa0FhOWtaV1psYm5OcGRtVmZZMmh2YTJXblJHVm1ZWFZzZEt4eVlXNWtiMjFmWTJodmEyWERyR05vYjJ0bFgzTnNhV1JsY2dxc1kyaHZhMlZmYldWMGFHOWtwa04xYzNSdmJhcGphRzlyWlY5bWNtOXRGcWhqYUc5clpWOTBieGF0WTJodmEyVmZjMnhwWkdWeWN3YW5aR1ZzWVhsZk53S25aR1ZzWVhsZk9BS29ZMmh2YTJVeFh6RUdxR05vYjJ0bE1WOHlGcWhqYUc5clpURmZNeE9vWTJodmEyVXhYelFMcUdOb2IydGxNVjgxRUtoamFHOXJaVEZmTmdhblpHVnNZWGxmT1FLb1kyaHZhMlV4WHpnQnFHTm9iMnRsTVY4NUFhbGphRzlyWlRGZk1UQUJxR1JsYkdGNVh6RXdBcXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTdmJXOWthV1pwWlhKZmIyWm1jMlYwRDZoaWIyUjVYM2xoZDhPcWJHVm1kRjlzYVcxcGREcXJjbWxuYUhSZmJHbHRhWFE2cW5saGQxOXZabVp6WlhRQXFHeGxablJmZVdGMzU2bHlhV2RvZEY5NVlYY29xMkZ3Y0d4NVgyUmxiR0Y1dzZ4a1pXeGhlVjl0WlhSb2IyU2tWMkY1YzYxa1pXeGhlVjlrWldaaGRXeDBBYkJrWld4aGVWOXlZVzVrYjIxZmJXbHVBYkJrWld4aGVWOXlZVzVrYjIxZmJXRjRBYlJrWld4aGVWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dXcmNtRnVaRzl0YVhwbFh6RUFxM0poYm1SdmJXbDZaVjh5QUt0eVlXNWtiMjFwZW1WZk13Q3VjbUZ1Wkc5dGFYcGxYMjF2WkdXblJHVm1ZWFZzZEsxeVlXNWtiMjFwZW1WZmJXbHVBS3R5WVc1a2IyMXBlbVZmTmdDdGNtRnVaRzl0YVhwbFgyMWhlQUNyY21GdVpHOXRhWHBsWHpnQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLc2NtRnVaRzl0YVhwbFh6RXdBS3ArY21sbmFIUmZlV0YzZ3FseVlXNWtiMjFwZW1YQ3JHOXdkR2x2Ym1Gc1gzbGhkd0NuWkdWc1lYbGZOUStyWW05a2VWOXFhWFIwWlhMRHNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzS3JjbUZ1Wkc5dGFYcGxYelFBcTNKaGJtUnZiV2w2WlY4M0FLdHlZVzVrYjIxcGVtVmZPUUNvWTJodmEyVXhYemNCbzNsaGQ2eE1aV1owSUM4Z1VtbG5hSFNyY21GdVpHOXRhWHBsWHpVQXBHMXZaR1dtVTNSaGRHbGpxR2x1ZG1WeWRHVnl3cWRrWld4aGVWODJBcWwrYkdWbWRGOTVZWGVDcVhKaGJtUnZiV2w2WmNLc2IzQjBhVzl1WVd4ZmVXRjNBS2RrWld4aGVWOHhCYWhUYm1WaGEybHVaNEtoVk40QVJLZGtaV3hoZVY4eUJhZGtaV3hoZVY4ekFhcHRiMlJsWDNScFkydHpCS3R0YjJSbFgzSmhibVJ2YlFTblpHVnNZWGxmTkFHcWJHbHRhWFJmYlc5a1phWlRkMmwwWTJpcVpuSnZiVjlzYVcxcGREZW9kRzlmYkdsdGFYUThxMnhwYldsMFgzTndaV1ZrQTY5a1pXWmxibk5wZG1WZlkyaHZhMlduUkdWbVlYVnNkS3h5WVc1a2IyMWZZMmh2YTJYRHJHTm9iMnRsWDNOc2FXUmxjZ3FzWTJodmEyVmZiV1YwYUc5a3BrTjFjM1J2YmFwamFHOXJaVjltY205dEZxaGphRzlyWlY5MGJ4YXRZMmh2YTJWZmMyeHBaR1Z5Y3dhblpHVnNZWGxmTndLblpHVnNZWGxmT0FLb1kyaHZhMlV4WHpFV3FHTm9iMnRsTVY4eUM2aGphRzlyWlRGZk13Nm9ZMmh2YTJVeFh6UVNxR05vYjJ0bE1WODFDNmhqYUc5clpURmZOaGFuWkdWc1lYbGZPUUtvWTJodmEyVXhYemdCcUdOb2IydGxNVjg1QWFsamFHOXJaVEZmTVRBQnFHUmxiR0Y1WHpFd0FxeDVZWGRmYlc5a2FXWnBaWEtvUkdsellXSnNaV1N2Ylc5a2FXWnBaWEpmYjJabWMyVjAwZjlNcUdKdlpIbGZlV0YzdzZwc1pXWjBYMnhwYldsME9xdHlhV2RvZEY5c2FXMXBkRHFxZVdGM1gyOW1abk5sZEFDb2JHVm1kRjk1WVhmbnFYSnBaMmgwWDNsaGR5aXJZWEJ3YkhsZlpHVnNZWG5EckdSbGJHRjVYMjFsZEdodlpLUlhZWGx6cldSbGJHRjVYMlJsWm1GMWJIUUJzR1JsYkdGNVgzSmhibVJ2YlY5dGFXNEJzR1JsYkdGNVgzSmhibVJ2YlY5dFlYZ0J0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QmF0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBcTNKaGJtUnZiV2w2WlY4ekFLNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwclhKaGJtUnZiV2w2WlY5dGFXNEFxM0poYm1SdmJXbDZaVjgyQUsxeVlXNWtiMjFwZW1WZmJXRjRBS3R5WVc1a2IyMXBlbVZmT0FDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXF4eVlXNWtiMjFwZW1WZk1UQUFxbjV5YVdkb2RGOTVZWGVDcVhKaGJtUnZiV2w2WmNLc2IzQjBhVzl1WVd4ZmVXRjNBS2RrWld4aGVWODFGS3RpYjJSNVgycHBkSFJsY3NPeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxdHlZVzVrYjIxcGVtVmZOQUNyY21GdVpHOXRhWHBsWHpjQXEzSmhibVJ2YldsNlpWODVBS2hqYUc5clpURmZOd0dqZVdGM3JFeGxablFnTHlCU2FXZG9kS3R5WVc1a2IyMXBlbVZmTlFDa2JXOWtaYVpUZEdGMGFXT29hVzUyWlhKMFpYTENwMlJsYkdGNVh6WUNxWDVzWldaMFgzbGhkNEtwY21GdVpHOXRhWHBsd3F4dmNIUnBiMjVoYkY5NVlYY0FwMlJsYkdGNVh6RUZva05VM2dCRXAyUmxiR0Y1WHpJRnAyUmxiR0Y1WHpNQnFtMXZaR1ZmZEdsamEzTUVxMjF2WkdWZmNtRnVaRzl0Qktka1pXeGhlVjgwQWFwc2FXMXBkRjl0YjJSbHBsTjNhWFJqYUtwbWNtOXRYMnhwYldsME42aDBiMTlzYVcxcGREeXJiR2x0YVhSZmMzQmxaV1FEcjJSbFptVnVjMmwyWlY5amFHOXJaYWRFWldaaGRXeDBySEpoYm1SdmJWOWphRzlyWmNPc1kyaHZhMlZmYzJ4cFpHVnlDcXhqYUc5clpWOXRaWFJvYjJTbVEzVnpkRzl0cW1Ob2IydGxYMlp5YjIwV3FHTm9iMnRsWDNSdkZxMWphRzlyWlY5emJHbGtaWEp6QnFka1pXeGhlVjgzQXFka1pXeGhlVjg0QXFoamFHOXJaVEZmTVJhb1kyaHZhMlV4WHpJTHFHTm9iMnRsTVY4ekRxaGphRzlyWlRGZk5CS29ZMmh2YTJVeFh6VUxxR05vYjJ0bE1WODJGcWRrWld4aGVWODVBcWhqYUc5clpURmZPQUdvWTJodmEyVXhYemtCcVdOb2IydGxNVjh4TUFHb1pHVnNZWGxmTVRBQ3JIbGhkMTl0YjJScFptbGxjcWhFYVhOaFlteGxaSzl0YjJScFptbGxjbDl2Wm1aelpYVFIvMHlvWW05a2VWOTVZWGZEcW14bFpuUmZiR2x0YVhRNnEzSnBaMmgwWDJ4cGJXbDBPcXA1WVhkZmIyWm1jMlYwQUtoc1pXWjBYM2xoZCtlcGNtbG5hSFJmZVdGM0tLdGhjSEJzZVY5a1pXeGhlY09zWkdWc1lYbGZiV1YwYUc5a3BGZGhlWE90WkdWc1lYbGZaR1ZtWVhWc2RBR3daR1ZzWVhsZmNtRnVaRzl0WDIxcGJnR3daR1ZzWVhsZmNtRnVaRzl0WDIxaGVBRzBaR1ZzWVhsZlkzVnpkRzl0WDNOc2FXUmxjbk1GcTNKaGJtUnZiV2w2WlY4eEFLdHlZVzVrYjIxcGVtVmZNZ0NyY21GdVpHOXRhWHBsWHpNQXJuSmhibVJ2YldsNlpWOXRiMlJscDBSbFptRjFiSFN0Y21GdVpHOXRhWHBsWDIxcGJnQ3JjbUZ1Wkc5dGFYcGxYellBclhKaGJtUnZiV2w2WlY5dFlYZ0FxM0poYm1SdmJXbDZaVjg0QUxoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1DckhKaGJtUnZiV2w2WlY4eE1BQ3FmbkpwWjJoMFgzbGhkNEtwY21GdVpHOXRhWHBsd3F4dmNIUnBiMjVoYkY5NVlYY0FwMlJsYkdGNVh6VVVxMkp2WkhsZmFtbDBkR1Z5dzdKeVlXNWtiMjFwZW1WZmJXOWthV1pwWlhMQ3EzSmhibVJ2YldsNlpWODBBS3R5WVc1a2IyMXBlbVZmTndDcmNtRnVaRzl0YVhwbFh6a0FxR05vYjJ0bE1WODNBYU41WVhlc1RHVm1kQ0F2SUZKcFoyaDBxM0poYm1SdmJXbDZaVjgxQUtSdGIyUmxwbE4wWVhScFk2aHBiblpsY25SbGNzS25aR1ZzWVhsZk5nS3BmbXhsWm5SZmVXRjNncWx5WVc1a2IyMXBlbVhDckc5d2RHbHZibUZzWDNsaGR3Q25aR1ZzWVhsZk1RV2pRV2x5Z3FGVTNnQkVwMlJsYkdGNVh6SUNwMlJsYkdGNVh6TUNxbTF2WkdWZmRHbGphM01FcTIxdlpHVmZjbUZ1Wkc5dEJLZGtaV3hoZVY4MEFxcHNhVzFwZEY5dGIyUmxwMFJsWm1GMWJIU3Fabkp2YlY5c2FXMXBkRHlvZEc5ZmJHbHRhWFE4cTJ4cGJXbDBYM053WldWa0FhOWtaV1psYm5OcGRtVmZZMmh2YTJXblJHVm1ZWFZzZEt4eVlXNWtiMjFmWTJodmEyWERyR05vYjJ0bFgzTnNhV1JsY2dxc1kyaHZhMlZmYldWMGFHOWtwa04xYzNSdmJhcGphRzlyWlY5bWNtOXRGcWhqYUc5clpWOTBieGF0WTJodmEyVmZjMnhwWkdWeWN3YW5aR1ZzWVhsZk53S25aR1ZzWVhsZk9BS29ZMmh2YTJVeFh6RUtxR05vYjJ0bE1WOHlGcWhqYUc5clpURmZNd3lvWTJodmEyVXhYelFRcUdOb2IydGxNVjgxQnFoamFHOXJaVEZmTmhHblpHVnNZWGxmT1FLb1kyaHZhMlV4WHpnQnFHTm9iMnRsTVY4NUFhbGphRzlyWlRGZk1UQUJxR1JsYkdGNVh6RXdBcXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTdmJXOWthV1pwWlhKZmIyWm1jMlYwMGY5TXFHSnZaSGxmZVdGM3c2cHNaV1owWDJ4cGJXbDBPcXR5YVdkb2RGOXNhVzFwZERxcWVXRjNYMjltWm5ObGRBQ29iR1ZtZEY5NVlYY0FxWEpwWjJoMFgzbGhkd0NyWVhCd2JIbGZaR1ZzWVhuQ3JHUmxiR0Y1WDIxbGRHaHZaS2RFWldaaGRXeDByV1JsYkdGNVgyUmxabUYxYkhRQnNHUmxiR0Y1WDNKaGJtUnZiVjl0YVc0QnNHUmxiR0Y1WDNKaGJtUnZiVjl0WVhnQnRHUmxiR0Y1WDJOMWMzUnZiVjl6Ykdsa1pYSnpBcXR5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUFxM0poYm1SdmJXbDZaVjh6QUs1eVlXNWtiMjFwZW1WZmJXOWtaYWRFWldaaGRXeDByWEpoYm1SdmJXbDZaVjl0YVc0QXEzSmhibVJ2YldsNlpWODJBSzF5WVc1a2IyMXBlbVZmYldGNEFLdHlZVzVrYjIxcGVtVmZPQUM0Y21GdVpHOXRhWHBsWDJOMWMzUnZiVjl6Ykdsa1pYSnpBcXh5WVc1a2IyMXBlbVZmTVRBQXFuNXlhV2RvZEY5NVlYZUNxWEpoYm1SdmJXbDZaY0tzYjNCMGFXOXVZV3hmZVdGM0FLZGtaV3hoZVY4MUFxdGliMlI1WDJwcGRIUmxjc095Y21GdVpHOXRhWHBsWDIxdlpHbG1hV1Z5d3F0eVlXNWtiMjFwZW1WZk5BQ3JjbUZ1Wkc5dGFYcGxYemNBcTNKaGJtUnZiV2w2WlY4NUFLaGphRzlyWlRGZk53R2plV0YzckV4bFpuUWdMeUJTYVdkb2RLdHlZVzVrYjIxcGVtVmZOUUNrYlc5a1phWlRkR0YwYVdPb2FXNTJaWEowWlhMQ3AyUmxiR0Y1WHpZQ3FYNXNaV1owWDNsaGQ0S3BjbUZ1Wkc5dGFYcGx3cXh2Y0hScGIyNWhiRjk1WVhjQXAyUmxiR0Y1WHpFQ29rTlUzZ0JFcDJSbGJHRjVYeklDcDJSbGJHRjVYek1DcW0xdlpHVmZkR2xqYTNNRXEyMXZaR1ZmY21GdVpHOXRCS2RrWld4aGVWODBBcXBzYVcxcGRGOXRiMlJscDBSbFptRjFiSFNxWm5KdmJWOXNhVzFwZER5b2RHOWZiR2x0YVhROHEyeHBiV2wwWDNOd1pXVmtBYTlrWldabGJuTnBkbVZmWTJodmEyV25SR1ZtWVhWc2RLeHlZVzVrYjIxZlkyaHZhMlhEckdOb2IydGxYM05zYVdSbGNncXNZMmh2YTJWZmJXVjBhRzlrcGtOMWMzUnZiYXBqYUc5clpWOW1jbTl0RnFoamFHOXJaVjkwYnhhdFkyaHZhMlZmYzJ4cFpHVnljd2FuWkdWc1lYbGZOd0tuWkdWc1lYbGZPQUtvWTJodmEyVXhYekVLcUdOb2IydGxNVjh5RnFoamFHOXJaVEZmTXd5b1kyaHZhMlV4WHpRUXFHTm9iMnRsTVY4MUJxaGphRzlyWlRGZk5oR25aR1ZzWVhsZk9RS29ZMmh2YTJVeFh6Z0JxR05vYjJ0bE1WODVBYWxqYUc5clpURmZNVEFCcUdSbGJHRjVYekV3QXF4NVlYZGZiVzlrYVdacFpYS29SR2x6WVdKc1pXU3ZiVzlrYVdacFpYSmZiMlptYzJWMDBmOU1xR0p2WkhsZmVXRjN3NnBzWldaMFgyeHBiV2wwT3F0eWFXZG9kRjlzYVcxcGREcXFlV0YzWDI5bVpuTmxkQUNvYkdWbWRGOTVZWGNBcVhKcFoyaDBYM2xoZHdDcllYQndiSGxmWkdWc1lYbkNyR1JsYkdGNVgyMWxkR2h2WktkRVpXWmhkV3gwcldSbGJHRjVYMlJsWm1GMWJIUUJzR1JsYkdGNVgzSmhibVJ2YlY5dGFXNEJzR1JsYkdGNVgzSmhibVJ2YlY5dFlYZ0J0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QXF0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBcTNKaGJtUnZiV2w2WlY4ekFLNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwclhKaGJtUnZiV2w2WlY5dGFXNEFxM0poYm1SdmJXbDZaVjgyQUsxeVlXNWtiMjFwZW1WZmJXRjRBS3R5WVc1a2IyMXBlbVZmT0FDNGNtRnVaRzl0YVhwbFgyTjFjM1J2YlY5emJHbGtaWEp6QXF4eVlXNWtiMjFwZW1WZk1UQUFxbjV5YVdkb2RGOTVZWGVDcVhKaGJtUnZiV2w2WmNLc2IzQjBhVzl1WVd4ZmVXRjNBS2RrWld4aGVWODFBcXRpYjJSNVgycHBkSFJsY3NPeWNtRnVaRzl0YVhwbFgyMXZaR2xtYVdWeXdxdHlZVzVrYjIxcGVtVmZOQUNyY21GdVpHOXRhWHBsWHpjQXEzSmhibVJ2YldsNlpWODVBS2hqYUc5clpURmZOd0dqZVdGM3JFeGxablFnTHlCU2FXZG9kS3R5WVc1a2IyMXBlbVZmTlFDa2JXOWtaYVpUZEdGMGFXT29hVzUyWlhKMFpYTENwMlJsYkdGNVh6WUNxWDVzWldaMFgzbGhkNEtwY21GdVpHOXRhWHBsd3F4dmNIUnBiMjVoYkY5NVlYY0FwMlJsYkdGNVh6RUNyVUZwY2lCRGNtOTFZMmhwYm1lQ29WVGVBRVNuWkdWc1lYbGZNZ1duWkdWc1lYbGZNd0dxYlc5a1pWOTBhV05yY3dTcmJXOWtaVjl5WVc1a2IyMEVwMlJsYkdGNVh6UUJxbXhwYldsMFgyMXZaR1duUkdWbVlYVnNkS3BtY205dFgyeHBiV2wwUEtoMGIxOXNhVzFwZER5cmJHbHRhWFJmYzNCbFpXUUJyMlJsWm1WdWMybDJaVjlqYUc5clphZEVaV1poZFd4MHJISmhibVJ2YlY5amFHOXJaY09zWTJodmEyVmZjMnhwWkdWeUNxeGphRzlyWlY5dFpYUm9iMlNtUTNWemRHOXRxbU5vYjJ0bFgyWnliMjBXcUdOb2IydGxYM1J2RnExamFHOXJaVjl6Ykdsa1pYSnpCcWRrWld4aGVWODNBcWRrWld4aGVWODRBcWhqYUc5clpURmZNUW1vWTJodmEyVXhYeklXcUdOb2IydGxNVjh6RUtoamFHOXJaVEZmTkFxb1kyaHZhMlV4WHpVTnFHTm9iMnRsTVY4MkJhZGtaV3hoZVY4NUFxaGphRzlyWlRGZk9BR29ZMmh2YTJVeFh6a0JxV05vYjJ0bE1WOHhNQUdvWkdWc1lYbGZNVEFDckhsaGQxOXRiMlJwWm1sbGNxaEVhWE5oWW14bFpLOXRiMlJwWm1sbGNsOXZabVp6WlhUUi8weW9ZbTlrZVY5NVlYZkRxbXhsWm5SZmJHbHRhWFE2cTNKcFoyaDBYMnhwYldsME9xcDVZWGRmYjJabWMyVjBBS2hzWldaMFgzbGhkK2VwY21sbmFIUmZlV0YzS0t0aGNIQnNlVjlrWld4aGVjT3NaR1ZzWVhsZmJXVjBhRzlrcEZkaGVYT3RaR1ZzWVhsZlpHVm1ZWFZzZEFHd1pHVnNZWGxmY21GdVpHOXRYMjFwYmdHd1pHVnNZWGxmY21GdVpHOXRYMjFoZUFHMFpHVnNZWGxmWTNWemRHOXRYM05zYVdSbGNuTUZxM0poYm1SdmJXbDZaVjh4QUt0eVlXNWtiMjFwZW1WZk1nQ3JjbUZ1Wkc5dGFYcGxYek1Bcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU3RjbUZ1Wkc5dGFYcGxYMjFwYmdDcmNtRnVaRzl0YVhwbFh6WUFyWEpoYm1SdmJXbDZaVjl0WVhnQXEzSmhibVJ2YldsNlpWODRBTGh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUNySEpoYm1SdmJXbDZaVjh4TUFDcWZuSnBaMmgwWDNsaGQ0S3BjbUZ1Wkc5dGFYcGx3cXh2Y0hScGIyNWhiRjk1WVhjQXAyUmxiR0Y1WHpVUHEySnZaSGxmYW1sMGRHVnl3N0p5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOd0NyY21GdVpHOXRhWHBsWHprQXFHTm9iMnRsTVY4M0FhTjVZWGVzVEdWbWRDQXZJRkpwWjJoMHEzSmhibVJ2YldsNlpWODFBS1J0YjJSbHBsTjBZWFJwWTZocGJuWmxjblJsY3NLblpHVnNZWGxmTmdLcGZteGxablJmZVdGM2dxbHlZVzVrYjIxcGVtWENyRzl3ZEdsdmJtRnNYM2xoZHdDblpHVnNZWGxmTVFXaVExVGVBRVNuWkdWc1lYbGZNZ1duWkdWc1lYbGZNd0dxYlc5a1pWOTBhV05yY3dTcmJXOWtaVjl5WVc1a2IyMEVwMlJsYkdGNVh6UUJxbXhwYldsMFgyMXZaR1duUkdWbVlYVnNkS3BtY205dFgyeHBiV2wwUEtoMGIxOXNhVzFwZER5cmJHbHRhWFJmYzNCbFpXUUJyMlJsWm1WdWMybDJaVjlqYUc5clphZEVaV1poZFd4MHJISmhibVJ2YlY5amFHOXJaY09zWTJodmEyVmZjMnhwWkdWeUNxeGphRzlyWlY5dFpYUm9iMlNtUTNWemRHOXRxbU5vYjJ0bFgyWnliMjBXcUdOb2IydGxYM1J2RnExamFHOXJaVjl6Ykdsa1pYSnpCcWRrWld4aGVWODNBcWRrWld4aGVWODRBcWhqYUc5clpURmZNUW1vWTJodmEyVXhYeklXcUdOb2IydGxNVjh6RUtoamFHOXJaVEZmTkFxb1kyaHZhMlV4WHpVTnFHTm9iMnRsTVY4MkJhZGtaV3hoZVY4NUFxaGphRzlyWlRGZk9BR29ZMmh2YTJVeFh6a0JxV05vYjJ0bE1WOHhNQUdvWkdWc1lYbGZNVEFDckhsaGQxOXRiMlJwWm1sbGNxaEVhWE5oWW14bFpLOXRiMlJwWm1sbGNsOXZabVp6WlhUUi8weW9ZbTlrZVY5NVlYZkRxbXhsWm5SZmJHbHRhWFE2cTNKcFoyaDBYMnhwYldsME9xcDVZWGRmYjJabWMyVjBBS2hzWldaMFgzbGhkK2VwY21sbmFIUmZlV0YzS0t0aGNIQnNlVjlrWld4aGVjT3NaR1ZzWVhsZmJXVjBhRzlrcEZkaGVYT3RaR1ZzWVhsZlpHVm1ZWFZzZEFHd1pHVnNZWGxmY21GdVpHOXRYMjFwYmdHd1pHVnNZWGxmY21GdVpHOXRYMjFoZUFHMFpHVnNZWGxmWTNWemRHOXRYM05zYVdSbGNuTUZxM0poYm1SdmJXbDZaVjh4QUt0eVlXNWtiMjFwZW1WZk1nQ3JjbUZ1Wkc5dGFYcGxYek1Bcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU3RjbUZ1Wkc5dGFYcGxYMjFwYmdDcmNtRnVaRzl0YVhwbFh6WUFyWEpoYm1SdmJXbDZaVjl0WVhnQXEzSmhibVJ2YldsNlpWODRBTGh5WVc1a2IyMXBlbVZmWTNWemRHOXRYM05zYVdSbGNuTUNySEpoYm1SdmJXbDZaVjh4TUFDcWZuSnBaMmgwWDNsaGQ0S3BjbUZ1Wkc5dGFYcGx3cXh2Y0hScGIyNWhiRjk1WVhjQXAyUmxiR0Y1WHpVUHEySnZaSGxmYW1sMGRHVnl3N0p5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOd0NyY21GdVpHOXRhWHBsWHprQXFHTm9iMnRsTVY4M0FhTjVZWGVzVEdWbWRDQXZJRkpwWjJoMHEzSmhibVJ2YldsNlpWODFBS1J0YjJSbHBsTjBZWFJwWTZocGJuWmxjblJsY3NLblpHVnNZWGxmTmdLcGZteGxablJmZVdGM2dxbHlZVzVrYjIxcGVtWENyRzl3ZEdsdmJtRnNYM2xoZHdDblpHVnNZWGxmTVFXc1JuSmxaWE4wWVc1a2FXNW5ncUZVM2dCRnAyUmxiR0Y1WHpJQ3AyUmxiR0Y1WHpNQ3FtMXZaR1ZmZEdsamEzTUVxMjF2WkdWZmNtRnVaRzl0Qktka1pXeGhlVjgwQXFwc2FXMXBkRjl0YjJSbHAwUmxabUYxYkhTcVpuSnZiVjlzYVcxcGREeW9kRzlmYkdsdGFYUThxMnhwYldsMFgzTndaV1ZrQWE5a1pXWmxibk5wZG1WZlkyaHZhMldtUTNWemRHOXRySEpoYm1SdmJWOWphRzlyWmNLblpHVnNZWGxmTmdLc1kyaHZhMlZmYldWMGFHOWtwMFJsWm1GMWJIU3FZMmh2YTJWZlpuSnZiUmFvWTJodmEyVmZkRzhXcldOb2IydGxYM05zYVdSbGNuTUNwMlJsYkdGNVh6Y0NwMlJsYkdGNVh6Z0NxR05vYjJ0bE1WOHhBYU41WVhla1UyOXNiNmhqYUc5clpURmZNd0dvWTJodmEyVXhYelFCcUdOb2IydGxNVjgxQWFoamFHOXJaVEZmTmdHblpHVnNZWGxmT1FLb1kyaHZhMlV4WHpnQnFHTm9iMnRsTVY4NUFhbGphRzlyWlRGZk1UQUJxR1JsYkdGNVh6RXdBcXg1WVhkZmJXOWthV1pwWlhLb1JHbHpZV0pzWldTdmJXOWthV1pwWlhKZmIyWm1jMlYwMGY5TXFHSnZaSGxmZVdGM3c2cHNaV1owWDJ4cGJXbDBPcXRoYkd4dmQxOXpkR0YwWmNPcmNtbG5hSFJmYkdsdGFYUTZxbmxoZDE5dlptWnpaWFFBcUd4bFpuUmZlV0YzQUtseWFXZG9kRjk1WVhjQXEyRndjR3g1WDJSbGJHRjV3cXhrWld4aGVWOXRaWFJvYjJTblJHVm1ZWFZzZEsxa1pXeGhlVjlrWldaaGRXeDBBYkJrWld4aGVWOXlZVzVrYjIxZmJXbHVBYkJrWld4aGVWOXlZVzVrYjIxZmJXRjRBYlJrWld4aGVWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLcmNtRnVaRzl0YVhwbFh6RUFxM0poYm1SdmJXbDZaVjh5QUxKeVlXNWtiMjFwZW1WZmJXOWthV1pwWlhMQ3EzSmhibVJ2YldsNlpWODBBS3R5WVc1a2IyMXBlbVZmTlFDcmNtRnVaRzl0YVhwbFh6WUFyWEpoYm1SdmJXbDZaVjl0WVhnQXEzSmhibVJ2YldsNlpWODRBS3R5WVc1a2IyMXBlbVZmT1FDc2NtRnVaRzl0YVhwbFh6RXdBS3ArY21sbmFIUmZlV0YzZ3FseVlXNWtiMjFwZW1YQ3JHOXdkR2x2Ym1Gc1gzbGhkd0NuWkdWc1lYbGZOUUtyWW05a2VWOXFhWFIwWlhMRHEzSmhibVJ2YldsNlpWOHpBSzV5WVc1a2IyMXBlbVZmYlc5a1phZEVaV1poZFd4MHJYSmhibVJ2YldsNlpWOXRhVzRBcTNKaGJtUnZiV2w2WlY4M0FMaHlZVzVrYjIxcGVtVmZZM1Z6ZEc5dFgzTnNhV1JsY25NQ3FHTm9iMnRsTVY4M0FhaGphRzlyWlRGZk1nR2tiVzlrWmFaVGRHRjBhV09vYVc1MlpYSjBaWExDckdOb2IydGxYM05zYVdSbGNncXBmbXhsWm5SZmVXRjNncWx5WVc1a2IyMXBlbVhDckc5d2RHbHZibUZzWDNsaGR3Q25aR1ZzWVhsZk1RS2lRMVRlQUVXblpHVnNZWGxmTWdLblpHVnNZWGxmTXdLcWJXOWtaVjkwYVdOcmN3U3JiVzlrWlY5eVlXNWtiMjBFcDJSbGJHRjVYelFDcW14cGJXbDBYMjF2WkdXblJHVm1ZWFZzZEtwbWNtOXRYMnhwYldsMFBLaDBiMTlzYVcxcGREeXJiR2x0YVhSZmMzQmxaV1FCcjJSbFptVnVjMmwyWlY5amFHOXJaYVpEZFhOMGIyMnNjbUZ1Wkc5dFgyTm9iMnRsd3Fka1pXeGhlVjgyQXF4amFHOXJaVjl0WlhSb2IyU25SR1ZtWVhWc2RLcGphRzlyWlY5bWNtOXRGcWhqYUc5clpWOTBieGF0WTJodmEyVmZjMnhwWkdWeWN3S25aR1ZzWVhsZk53S25aR1ZzWVhsZk9BS29ZMmh2YTJVeFh6RUJvM2xoZDZSVGIyeHZxR05vYjJ0bE1WOHpBYWhqYUc5clpURmZOQUdvWTJodmEyVXhYelVCcUdOb2IydGxNVjgyQWFka1pXeGhlVjg1QXFoamFHOXJaVEZmT0FHb1kyaHZhMlV4WHprQnFXTm9iMnRsTVY4eE1BR29aR1ZzWVhsZk1UQUNySGxoZDE5dGIyUnBabWxsY3FoRWFYTmhZbXhsWks5dGIyUnBabWxsY2w5dlptWnpaWFRSLzB5b1ltOWtlVjk1WVhmRHFteGxablJmYkdsdGFYUTZxMkZzYkc5M1gzTjBZWFJsdzZ0eWFXZG9kRjlzYVcxcGREcXFlV0YzWDI5bVpuTmxkQUNvYkdWbWRGOTVZWGNBcVhKcFoyaDBYM2xoZHdDcllYQndiSGxmWkdWc1lYbkNyR1JsYkdGNVgyMWxkR2h2WktkRVpXWmhkV3gwcldSbGJHRjVYMlJsWm1GMWJIUUJzR1JsYkdGNVgzSmhibVJ2YlY5dGFXNEJzR1JsYkdGNVgzSmhibVJ2YlY5dFlYZ0J0R1JsYkdGNVgyTjFjM1J2YlY5emJHbGtaWEp6QXF0eVlXNWtiMjFwZW1WZk1RQ3JjbUZ1Wkc5dGFYcGxYeklBc25KaGJtUnZiV2w2WlY5dGIyUnBabWxsY3NLcmNtRnVaRzl0YVhwbFh6UUFxM0poYm1SdmJXbDZaVjgxQUt0eVlXNWtiMjFwZW1WZk5nQ3RjbUZ1Wkc5dGFYcGxYMjFoZUFDcmNtRnVaRzl0YVhwbFh6Z0FxM0poYm1SdmJXbDZaVjg1QUt4eVlXNWtiMjFwZW1WZk1UQUFxbjV5YVdkb2RGOTVZWGVDcVhKaGJtUnZiV2w2WmNLc2IzQjBhVzl1WVd4ZmVXRjNBS2RrWld4aGVWODFBcXRpYjJSNVgycHBkSFJsY3NPcmNtRnVaRzl0YVhwbFh6TUFybkpoYm1SdmJXbDZaVjl0YjJSbHAwUmxabUYxYkhTdGNtRnVaRzl0YVhwbFgyMXBiZ0NyY21GdVpHOXRhWHBsWHpjQXVISmhibVJ2YldsNlpWOWpkWE4wYjIxZmMyeHBaR1Z5Y3dLb1kyaHZhMlV4WHpjQnFHTm9iMnRsTVY4eUFhUnRiMlJscGxOMFlYUnBZNmhwYm5abGNuUmxjc0tzWTJodmEyVmZjMnhwWkdWeUNxbCtiR1ZtZEY5NVlYZUNxWEpoYm1SdmJXbDZaY0tzYjNCMGFXOXVZV3hmZVdGM0FLZGtaV3hoZVY4eEFxZE5ZVzUxWVd4emdxRlUzZ0JGcDJSbGJHRjVYeklDcDJSbGJHRjVYek1DcW0xdlpHVmZkR2xqYTNNRXEyMXZaR1ZmY21GdVpHOXRCS2RrWld4aGVWODBBcXBzYVcxcGRGOXRiMlJscDBSbFptRjFiSFNxWm5KdmJWOXNhVzFwZER5b2RHOWZiR2x0YVhROHEyeHBiV2wwWDNOd1pXVmtBYTlrWldabGJuTnBkbVZmWTJodmEyV21RM1Z6ZEc5dHJISmhibVJ2YlY5amFHOXJaY0tuWkdWc1lYbGZOZ0tzWTJodmEyVmZiV1YwYUc5a3AwUmxabUYxYkhTcVkyaHZhMlZmWm5KdmJSYW9ZMmh2YTJWZmRHOFdyV05vYjJ0bFgzTnNhV1JsY25NQ3AyUmxiR0Y1WHpjQ3AyUmxiR0Y1WHpnQ3FHTm9iMnRsTVY4eEFhTjVZWGVrVTI5c2I2aGphRzlyWlRGZk13R29ZMmh2YTJVeFh6UUJxR05vYjJ0bE1WODFBYWhqYUc5clpURmZOZ0duWkdWc1lYbGZPUUtvWTJodmEyVXhYemdCcUdOb2IydGxNVjg1QWFsamFHOXJaVEZmTVRBQnFHUmxiR0Y1WHpFd0FxeDVZWGRmYlc5a2FXWnBaWEtvUkdsellXSnNaV1N2Ylc5a2FXWnBaWEpmYjJabWMyVjAwZjlNcUdKdlpIbGZlV0YzdzZwc1pXWjBYMnhwYldsME9xdGhiR3h2ZDE5emRHRjBaY09yY21sbmFIUmZiR2x0YVhRNnFubGhkMTl2Wm1aelpYUUFxR3hsWm5SZmVXRjNBS2x5YVdkb2RGOTVZWGNBcTJGd2NHeDVYMlJsYkdGNXdxeGtaV3hoZVY5dFpYUm9iMlNuUkdWbVlYVnNkSzFrWld4aGVWOWtaV1poZFd4MEFiQmtaV3hoZVY5eVlXNWtiMjFmYldsdUFiQmtaV3hoZVY5eVlXNWtiMjFmYldGNEFiUmtaV3hoZVY5amRYTjBiMjFmYzJ4cFpHVnljd0tyY21GdVpHOXRhWHBsWHpFQXEzSmhibVJ2YldsNlpWOHlBTEp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOUUNyY21GdVpHOXRhWHBsWHpZQXJYSmhibVJ2YldsNlpWOXRZWGdBcTNKaGJtUnZiV2w2WlY4NEFLdHlZVzVrYjIxcGVtVmZPUUNzY21GdVpHOXRhWHBsWHpFd0FLcCtjbWxuYUhSZmVXRjNncWx5WVc1a2IyMXBlbVhDckc5d2RHbHZibUZzWDNsaGR3Q25aR1ZzWVhsZk5RS3JZbTlrZVY5cWFYUjBaWExDcTNKaGJtUnZiV2w2WlY4ekFLNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwclhKaGJtUnZiV2w2WlY5dGFXNEFxM0poYm1SdmJXbDZaVjgzQUxoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1DcUdOb2IydGxNVjgzQWFoamFHOXJaVEZmTWdHa2JXOWtaYVpUZEdGMGFXT29hVzUyWlhKMFpYTERyR05vYjJ0bFgzTnNhV1JsY2dxcGZteGxablJmZVdGM2dxbHlZVzVrYjIxcGVtWENyRzl3ZEdsdmJtRnNYM2xoZHdDblpHVnNZWGxmTVFLaVExVGVBRVduWkdWc1lYbGZNZ0tuWkdWc1lYbGZNd0txYlc5a1pWOTBhV05yY3dTcmJXOWtaVjl5WVc1a2IyMEVwMlJsYkdGNVh6UUNxbXhwYldsMFgyMXZaR1duUkdWbVlYVnNkS3BtY205dFgyeHBiV2wwUEtoMGIxOXNhVzFwZER5cmJHbHRhWFJmYzNCbFpXUUJyMlJsWm1WdWMybDJaVjlqYUc5clphWkRkWE4wYjIyc2NtRnVaRzl0WDJOb2IydGx3cWRrWld4aGVWODJBcXhqYUc5clpWOXRaWFJvYjJTblJHVm1ZWFZzZEtwamFHOXJaVjltY205dEZxaGphRzlyWlY5MGJ4YXRZMmh2YTJWZmMyeHBaR1Z5Y3dLblpHVnNZWGxmTndLblpHVnNZWGxmT0FLb1kyaHZhMlV4WHpFQm8zbGhkNlJUYjJ4dnFHTm9iMnRsTVY4ekFhaGphRzlyWlRGZk5BR29ZMmh2YTJVeFh6VUJxR05vYjJ0bE1WODJBYWRrWld4aGVWODVBcWhqYUc5clpURmZPQUdvWTJodmEyVXhYemtCcVdOb2IydGxNVjh4TUFHb1pHVnNZWGxmTVRBQ3JIbGhkMTl0YjJScFptbGxjcWhFYVhOaFlteGxaSzl0YjJScFptbGxjbDl2Wm1aelpYVFIvMHlvWW05a2VWOTVZWGZEcW14bFpuUmZiR2x0YVhRNnEyRnNiRzkzWDNOMFlYUmx3NnR5YVdkb2RGOXNhVzFwZERxcWVXRjNYMjltWm5ObGRBQ29iR1ZtZEY5NVlYY0FxWEpwWjJoMFgzbGhkd0NyWVhCd2JIbGZaR1ZzWVhuQ3JHUmxiR0Y1WDIxbGRHaHZaS2RFWldaaGRXeDByV1JsYkdGNVgyUmxabUYxYkhRQnNHUmxiR0Y1WDNKaGJtUnZiVjl0YVc0QnNHUmxiR0Y1WDNKaGJtUnZiVjl0WVhnQnRHUmxiR0Y1WDJOMWMzUnZiVjl6Ykdsa1pYSnpBcXR5WVc1a2IyMXBlbVZmTVFDcmNtRnVaRzl0YVhwbFh6SUFzbkpoYm1SdmJXbDZaVjl0YjJScFptbGxjc0tyY21GdVpHOXRhWHBsWHpRQXEzSmhibVJ2YldsNlpWODFBS3R5WVc1a2IyMXBlbVZmTmdDdGNtRnVaRzl0YVhwbFgyMWhlQUNyY21GdVpHOXRhWHBsWHpnQXEzSmhibVJ2YldsNlpWODVBS3h5WVc1a2IyMXBlbVZmTVRBQXFuNXlhV2RvZEY5NVlYZUNxWEpoYm1SdmJXbDZaY0tzYjNCMGFXOXVZV3hmZVdGM0FLZGtaV3hoZVY4MUFxdGliMlI1WDJwcGRIUmxjc0tyY21GdVpHOXRhWHBsWHpNQXJuSmhibVJ2YldsNlpWOXRiMlJscDBSbFptRjFiSFN0Y21GdVpHOXRhWHBsWDIxcGJnQ3JjbUZ1Wkc5dGFYcGxYemNBdUhKaGJtUnZiV2w2WlY5amRYTjBiMjFmYzJ4cFpHVnljd0tvWTJodmEyVXhYemNCcUdOb2IydGxNVjh5QWFSdGIyUmxwbE4wWVhScFk2aHBiblpsY25SbGNzT3NZMmh2YTJWZmMyeHBaR1Z5Q3FsK2JHVm1kRjk1WVhlQ3FYSmhibVJ2YldsNlpjS3NiM0IwYVc5dVlXeGZlV0YzQUtka1pXeGhlVjh4QXFsVFlXWmxJRWhsWVdTQ29WVGVBRVduWkdWc1lYbGZNZ0tuWkdWc1lYbGZNd0txYlc5a1pWOTBhV05yY3dTcmJXOWtaVjl5WVc1a2IyMEVwMlJsYkdGNVh6UUNxbXhwYldsMFgyMXZaR1duUkdWbVlYVnNkS3BtY205dFgyeHBiV2wwUEtoMGIxOXNhVzFwZER5cmJHbHRhWFJmYzNCbFpXUUJyMlJsWm1WdWMybDJaVjlqYUc5clphZEVaV1poZFd4MHJISmhibVJ2YlY5amFHOXJaY0tuWkdWc1lYbGZOZ0tzWTJodmEyVmZiV1YwYUc5a3AwUmxabUYxYkhTcVkyaHZhMlZmWm5KdmJSYW9ZMmh2YTJWZmRHOFdyV05vYjJ0bFgzTnNhV1JsY25NQ3AyUmxiR0Y1WHpjQ3AyUmxiR0Y1WHpnQ3FHTm9iMnRsTVY4eEFhTjVZWGVrVTI5c2I2aGphRzlyWlRGZk13R29ZMmh2YTJVeFh6UUJxR05vYjJ0bE1WODFBYWhqYUc5clpURmZOZ0duWkdWc1lYbGZPUUtvWTJodmEyVXhYemdCcUdOb2IydGxNVjg1QWFsamFHOXJaVEZmTVRBQnFHUmxiR0Y1WHpFd0FxeDVZWGRmYlc5a2FXWnBaWEtvUkdsellXSnNaV1N2Ylc5a2FXWnBaWEpmYjJabWMyVjAwZjlNcUdKdlpIbGZlV0YzdzZwc1pXWjBYMnhwYldsMEFhdGhiR3h2ZDE5emRHRjBaY09yY21sbmFIUmZiR2x0YVhRQnFubGhkMTl2Wm1aelpYUUFxR3hsWm5SZmVXRjM2YWx5YVdkb2RGOTVZWGNtcTJGd2NHeDVYMlJsYkdGNXdxeGtaV3hoZVY5dFpYUm9iMlNuUkdWbVlYVnNkSzFrWld4aGVWOWtaV1poZFd4MEFiQmtaV3hoZVY5eVlXNWtiMjFmYldsdUFiQmtaV3hoZVY5eVlXNWtiMjFmYldGNEFiUmtaV3hoZVY5amRYTjBiMjFmYzJ4cFpHVnljd0tyY21GdVpHOXRhWHBsWHpFQXEzSmhibVJ2YldsNlpWOHlBTEp5WVc1a2IyMXBlbVZmYlc5a2FXWnBaWExDcTNKaGJtUnZiV2w2WlY4MEFLdHlZVzVrYjIxcGVtVmZOUUNyY21GdVpHOXRhWHBsWHpZQXJYSmhibVJ2YldsNlpWOXRZWGdBcTNKaGJtUnZiV2w2WlY4NEFLdHlZVzVrYjIxcGVtVmZPUUNzY21GdVpHOXRhWHBsWHpFd0FLcCtjbWxuYUhSZmVXRjNncWx5WVc1a2IyMXBlbVhDckc5d2RHbHZibUZzWDNsaGR3Q25aR1ZzWVhsZk5RS3JZbTlrZVY5cWFYUjBaWExDcTNKaGJtUnZiV2w2WlY4ekFLNXlZVzVrYjIxcGVtVmZiVzlrWmFkRVpXWmhkV3gwclhKaGJtUnZiV2w2WlY5dGFXNEFxM0poYm1SdmJXbDZaVjgzQUxoeVlXNWtiMjFwZW1WZlkzVnpkRzl0WDNOc2FXUmxjbk1DcUdOb2IydGxNVjgzQWFoamFHOXJaVEZmTWdHa2JXOWtaYVpUZEdGMGFXT29hVzUyWlhKMFpYTENyR05vYjJ0bFgzTnNhV1JsY2hDcGZteGxablJmZVdGM2dxbHlZVzVrYjIxcGVtWENyRzl3ZEdsdmJtRnNYM2xoZHdDblpHVnNZWGxmTVFLaVExVGVBRVduWkdWc1lYbGZNZ0tuWkdWc1lYbGZNd0txYlc5a1pWOTBhV05yY3dTcmJXOWtaVjl5WVc1a2IyMEVwMlJsYkdGNVh6UUNxbXhwYldsMFgyMXZaR1duUkdWbVlYVnNkS3BtY205dFgyeHBiV2wwUEtoMGIxOXNhVzFwZER5cmJHbHRhWFJmYzNCbFpXUUJyMlJsWm1WdWMybDJaVjlqYUc5clphZEVaV1poZFd4MHJISmhibVJ2YlY5amFHOXJaY0tuWkdWc1lYbGZOZ0tzWTJodmEyVmZiV1YwYUc5a3AwUmxabUYxYkhTcVkyaHZhMlZmWm5KdmJSYW9ZMmh2YTJWZmRHOFdyV05vYjJ0bFgzTnNhV1JsY25NQ3AyUmxiR0Y1WHpjQ3AyUmxiR0Y1WHpnQ3FHTm9iMnRsTVY4eEFhTjVZWGVrVTI5c2I2aGphRzlyWlRGZk13R29ZMmh2YTJVeFh6UUJxR05vYjJ0bE1WODFBYWhqYUc5clpURmZOZ0duWkdWc1lYbGZPUUtvWTJodmEyVXhYemdCcUdOb2IydGxNVjg1QWFsamFHOXJaVEZmTVRBQnFHUmxiR0Y1WHpFd0FxeDVZWGRmYlc5a2FXWnBaWEttVDJabWMyVjByMjF2WkdsbWFXVnlYMjltWm5ObGRQdW9ZbTlrZVY5NVlYZkRxbXhsWm5SZmJHbHRhWFFscTJGc2JHOTNYM04wWVhSbHc2dHlhV2RvZEY5c2FXMXBkQU9xZVdGM1gyOW1abk5sZFBhb2JHVm1kRjk1WVhmcHFYSnBaMmgwWDNsaGR5YXJZWEJ3YkhsZlpHVnNZWG5DckdSbGJHRjVYMjFsZEdodlpLZEVaV1poZFd4MHJXUmxiR0Y1WDJSbFptRjFiSFFCc0dSbGJHRjVYM0poYm1SdmJWOXRhVzRCc0dSbGJHRjVYM0poYm1SdmJWOXRZWGdCdEdSbGJHRjVYMk4xYzNSdmJWOXpiR2xrWlhKekFxdHlZVzVrYjIxcGVtVmZNUUNyY21GdVpHOXRhWHBsWHpJQXNuSmhibVJ2YldsNlpWOXRiMlJwWm1sbGNzS3JjbUZ1Wkc5dGFYcGxYelFBcTNKaGJtUnZiV2w2WlY4MUFLdHlZVzVrYjIxcGVtVmZOZ0N0Y21GdVpHOXRhWHBsWDIxaGVBQ3JjbUZ1Wkc5dGFYcGxYemdBcTNKaGJtUnZiV2w2WlY4NUFLeHlZVzVrYjIxcGVtVmZNVEFBcW41eWFXZG9kRjk1WVhlQ3FYSmhibVJ2YldsNlpjS3NiM0IwYVc5dVlXeGZlV0YzQUtka1pXeGhlVjgxQXF0aWIyUjVYMnBwZEhSbGNzS3JjbUZ1Wkc5dGFYcGxYek1Bcm5KaGJtUnZiV2w2WlY5dGIyUmxwMFJsWm1GMWJIU3RjbUZ1Wkc5dGFYcGxYMjFwYmdDcmNtRnVaRzl0YVhwbFh6Y0F1SEpoYm1SdmJXbDZaVjlqZFhOMGIyMWZjMnhwWkdWeWN3S29ZMmh2YTJVeFh6Y0JxR05vYjJ0bE1WOHlBYVJ0YjJSbHBsTjBZWFJwWTZocGJuWmxjblJsY3NPc1kyaHZhMlZmYzJ4cFpHVnlFS2wrYkdWbWRGOTVZWGVDcVhKaGJtUnZiV2w2WmNLc2IzQjBhVzl1WVd4ZmVXRjNBS2RrWld4aGVWOHhBcVYwWldGdGN3S25hRzkwYTJWNWM0U3JmbTFoYm5WaGJGOTVZWGVCcUhsaGQxOWlZWE5scWt4dlkyRnNJRlpwWlhlc1puSmxaWE4wWVc1a2FXNW53cXB0WVc1MVlXeGZlV0YzcUVScGMyRmliR1Zrclg1bWNtVmxjM1JoYm1ScGJtZUVxVzF2WkdsbWFXVnljOE9wWkdsellXSnNaWEp6a2FGK3JHWnlaV1Z6ZEdGdVpHbHVaOE90Y0hKbFptVnlYMjFoYm5WaGJNT25iM0IwYVc5dWM0YXBjMkZtWlY5b1pXRmt3N0IrWVc1MGFWOWljblYwWldadmNtTmxnNlp6ZEdGMFpYT1lxRk4wWVc1a2FXNW5wMUoxYm01cGJtZW5VMnh2ZDJsdVo2bERjbTkxWTJocGJtZW9VMjVsWVd0cGJtZWpRV2x5clVGcGNpQkRjbTkxWTJocGJtZWhmcVJ0YjJSbHBFMWxkR0duZEdsdFpXOTFkQUdxZm5kaGNtMTFjRjloWVlhbGMzQmxaV1JLcVhKcFoyaDBYM2xoZHdDbGNHbDBZMmlvUkdsellXSnNaV1NqZVdGM3BGTndhVzZsY21GdVoyWE5BV2lvYkdWbWRGOTVZWGNBcVhkaGNtMTFjRjloWWNLdllXNTBhVjlpY25WMFpXWnZjbU5sdzZwK2MyRm1aVjlvWldGa2dxWm9aV2xuYUhRa3FtTnZibVJwZEdsdmJuT1QyU2ppZ0lvSGUweHBibXNnUVdOMGFYWmxmZStEcHdkRVJVWkJWVXhVSU9LQWlsUmhjMlZ5NG9DSzJTamlnSW9IZTB4cGJtc2dRV04wYVhabGZlK2NuQWRFUlVaQlZVeFVJT0tBaWt0dWFXWmw0b0NLb1g2b1luSmxZV3RmYkdPRHBYTjBZWFJsbTZoVGRHRnVaR2x1WjZkU2RXNXVhVzVucDFOc2IzZHBibWVwUTNKdmRXTm9hVzVucUZOdVpXRnJhVzVubzBGcGNxMUJhWElnUTNKdmRXTm9hVzVuckVaeVpXVnpkR0Z1WkdsdVo2ZE5ZVzUxWVd4enFWTmhabVVnU0dWaFpLRitxbWhwWkdWZmMyaHZkSE9vUW5KbFlXc2dURU92WkdsellXSnNaVjl2Ymw5d1pXVnJ3cWxqYjI1a2FYUnBiMjRLcEcxcGMyT0Rwbk5vWVhKbFpJR3VZMmhsWVhSZmNtVjJaV0ZzWlhMRHFtRnVhVzFoZEdsdmJuT0NxMnhsWjE5aWNtVmhhMlZ5d3FsaWIyUjVYMnhsWVc1a3FHMXZkbVZ0Wlc1MGhMVjFibXh2WTJ0ZlptRnJaV1IxWTJ0ZmMzQmxaV1REczJaeVpXVjZaWFJwYldWZlptRnJaV1IxWTJ2RHJtNXZYMlpoYkd4ZlpHRnRZV2RsdzZ0bVlYTjBYMnhoWkdSbGNzT21aMnh2WW1Gc2c2bHdjbTl0YjNScGIyNkJxMkZpYjNWMFgyTnZiV0p2QXFsM1lYUmxjbTFoY211R3BIUmxlSFN0UlZoQlNVNVVJRUZKVWt4QlI2ZGxabVpsWTNSenBWQjFiSE5scEdadmJuU2xUR0Z5WjJXb1ozSmhaR2xsYm5URHFYNW5jbUZrYVdWdWRJS2xjM0JsWldRZ3BtRnRiM1Z1ZEFLamNHOXpwa0p2ZEhSdmJhZGpiMjVtYVdkemdxUnNhWE4wQnFWcGJuQjFkS1IwWlhOMHAzWnBjM1ZoYkhPTnJXRnVhVzFoZEdWa1gzcHZiMjNDcldWNGRHVnVaR1ZrWDNCcGJtZkRyWE5qYjNCbFgyOTJaWEpzWVhuRHJuNWhibWx0WVhSbFpGOTZiMjl0Z2FWamJHOWphd1dxYUdsMFgyMWhjbXRsY3NPdWZtMWhiblZoYkY5aGNuSnZkM09Jcm1admNuZGhjbVJmYkdWMGRHVnlvVjZsWTI5c2IzS1RvMWxoZDZralFVWkdSakF3UmthaGZxeHlhV2RvZEY5c1pYUjBaWEtoUHFOamIyeXBJME0zT1RkRE5VWkdwR1p2Ym5TblJHVm1ZWFZzZEtadlptWnpaWFE4cEcxdlpHV21RM1Z6ZEc5dHEyeGxablJmYkdWMGRHVnlvVHlzWVhOd1pXTjBYM0poZEdsdmdhRjJmYmRyWldWd1gyMXZaR1ZzWDNSeVlXNXpjR0Z5Wlc1amVjT3Vmbk5qYjNCbFgyOTJaWEpzWVhtSHAyWmhaR1ZmYVc3TkFsaW1iR1Z1WjNSb3pRRXNxR1poWkdWZmIzVjB6UUpZcFdOdmJHOXlsS1pFYjNWaWJHV3BJMFpHUmtaR1JqaEdxU05HUmtaR1JrWXdNS0YrcG1SbFozSmxaUUNtYjJabWMyVjBDcWR2Y0hScGIyNXprYUYrcVhSeVlYTm9kR0ZzYThPd1pHRnRZV2RsWDJsdVpHbGpZWFJ2Y3NLcGRtbGxkMjF2WkdWc2hhWmhlR2x6WDNvQ3BtRjRhWE5mZU95alptOTJ6UUtVcG1GNGFYTmZlZkN6YjNCd2IzTnBkR1ZmYTI1cFptVmZhR0Z1Wk1LdGJXRnVkV0ZzWDJGeWNtOTNjOE9sYjNSb1pYS0JxbXh2WjE5bGRtVnVkSE9EckdSaGJXRm5aVjlrWldGc2RNT2xZMjlzYjNLVHBsQnlaV1pwZUtralJrWkdSa1pHUmthaGZxbHdkWEpqYUdGelpYUESkZGF0ZaswNy8yOSAyMDowM6ZhdXRob3Knbm9wb2ludA=="
        }
    }, 
    branded_print = function(v102, v103)
        local v104 = "\a" .. v102.menu.elements.other.log_events.color:get("Prefix")[1]:to_hex() .. v102.globals.name .. "\aDEFAULT \194\183";
        print_raw(string.format("%s %s", v104, v103));
        print_dev(string.format("%s", v103));
    end, 
    save_database = function(v105)
        db.vorona1 = v105.database;
    end, 
    is_selected_pinned = function(v106, v107)
        for _, v109 in pairs(v106.pinned) do
            if v109.name == v107 or v107 == v106.separator then
                return true;
            end;
        end;
        return false;
    end, 
    get_configs = function(v110)
        local v111 = {};
        for _, v113 in pairs(v110.pinned) do
            table.insert(v111, v113.name);
            v110.database[v113.name] = v113.str;
        end;
        table.insert(v111, v110.separator);
        for v114, _ in pairs(v110.database) do
            local v116 = false;
            for _, v118 in ipairs(v111) do
                if v118 == v114 then
                    v116 = true;
                    break;
                end;
            end;
            if not v116 then
                table.insert(v111, v114);
            end;
        end;
        return v111;
    end, 
    setup = function(v119)
        -- upvalues: l_pui_0 (ref)
        return l_pui_0.setup(v119.menu, true);
    end, 
    update_config_info = function(v120, v121)
        -- upvalues: l_base64_0 (ref)
        local function v122()
            -- upvalues: v120 (ref)
            v120.elements.global.configs.info:name("");
        end;
        if v121 == nil then
            v122();
            return;
        else
            local v123 = v120.database[v121];
            local l_status_0, l_result_0 = pcall(function()
                -- upvalues: l_base64_0 (ref), v123 (ref)
                return l_base64_0.decode(v123);
            end);
            if not l_status_0 then
                v122();
                return;
            else
                local l_status_1, l_result_1 = pcall(function()
                    -- upvalues: l_result_0 (ref)
                    return msgpack.unpack(l_result_0);
                end);
                if not l_status_1 then
                    v122();
                    return;
                else
                    v120.elements.global.configs.info:name(("\194\183 Author: \a{Link Active}%s\aDEFAULT\n\194\183 Updated: \a{Link Active}%s\aDEFAULT"):format(l_result_1.author, l_result_1.date));
                    return;
                end;
            end;
        end;
    end, 
    create = function(v128, v129)
        -- upvalues: l_base64_0 (ref)
        assert(v129:gsub(" ", "") ~= "", "invalid name");
        assert(v128.database[v129] == nil, "failed to overwrite config");
        assert(v128:is_selected_pinned(v129) == false, "cannot create pinned preset");
        local v130 = v128:setup():save();
        local v131 = {
            author = v128.globals.username, 
            date = common.get_date("%m/%d %H:%M"), 
            config = l_base64_0.encode(msgpack.pack(v130))
        };
        v128.database[v129] = l_base64_0.encode(msgpack.pack(v131));
        v128:save_database();
        local v132 = v128:get_configs();
        v128.elements.global.configs.list:update(v132);
        v128:branded_print("Successfully created config");
        v128:update_config_info(v129);
    end, 
    save = function(v133, v134)
        -- upvalues: l_base64_0 (ref)
        assert(v134:gsub(" ", "") ~= "", "invalid name");
        assert(v133.database[v134] ~= nil, "failed to find config");
        assert(v133:is_selected_pinned(v134) == false, "cannot save pinned preset");
        local v135 = v133:setup():save();
        local v136 = msgpack.unpack(l_base64_0.decode(v133.database[v134]));
        v136.config = l_base64_0.encode(msgpack.pack(v135));
        v136.date = common.get_date("%m/%d %H:%M");
        v133.database[v134] = l_base64_0.encode(msgpack.pack(v136));
        v133:save_database();
        local v137 = v133:get_configs();
        v133.elements.global.configs.list:update(v137);
        v133:branded_print(("Saved %s's config"):format(v136.author));
        v133:update_config_info(v134);
    end, 
    load = function(v138, v139)
        -- upvalues: l_base64_0 (ref)
        assert(v139:gsub(" ", "") ~= "", "invalid name");
        assert(v138.database[v139] ~= nil, "failed to find config");
        local v140 = v138:setup();
        local v141 = msgpack.unpack(l_base64_0.decode(v138.database[v139]));
        v140:load(msgpack.unpack(l_base64_0.decode(v141.config)));
        v138:branded_print(("Loaded %s's config"):format(v141.author));
    end, 
    delete = function(v142, v143)
        assert(v143:gsub(" ", "") ~= "", "invalid name");
        assert(v142.database[v143] ~= nil, "failed to find config");
        assert(v142:is_selected_pinned(v143) == false, "cannot delete pinned preset");
        v142.database[v143] = nil;
        v142:save_database();
        local v144 = v142:get_configs();
        v142.elements.global.configs.list:update(v144);
        v142:branded_print(("Deleted config (%s)"):format(v143));
    end, 
    export = function(v145, v146)
        -- upvalues: l_clipboard_0 (ref)
        assert(l_clipboard_0.get() ~= "");
        assert(v146:gsub(" ", "") ~= "", "invalid name");
        assert(v145.database[v146] ~= nil, "failed to find config");
        assert(v145:is_selected_pinned(v146) == false, "cannot export pinned preset");
        local v147 = v145.database[v146];
        l_clipboard_0.set(v147);
    end, 
    import = function(v148, v149)
        -- upvalues: l_clipboard_0 (ref), l_base64_0 (ref), l_pui_0 (ref)
        assert(l_clipboard_0.get() ~= "");
        assert(v149:gsub(" ", "") ~= "", "invalid name");
        assert(v148.database[v149] == nil, "failed to find config");
        assert(v148:is_selected_pinned(v149) == false, "cannot import pinned preset");
        local v150 = l_clipboard_0.get();
        local v151 = msgpack.unpack(l_base64_0.decode(v150));
        v148.database[v149] = v150;
        v148:save_database();
        l_pui_0.load(msgpack.unpack(l_base64_0.decode(v151.config)));
        local v152 = v148:get_configs();
        v148.elements.global.configs.list:update(v152);
        v148:branded_print(("Successfully imported %s's config (%s)"):format(v151.author, v149));
        v148:update_config_info(v149);
    end, 
    init = function(v153)
        -- upvalues: l_pui_0 (ref), l_base64_0 (ref), l_clipboard_0 (ref)
        local v154 = nil;
        v154 = {};
        local v155 = v153.string:format("user", "", 2, 2, 0);
        local v156 = nil;
        v156 = {};
        local v157 = l_pui_0.create(v155, " ", 1);
        v156.label = v157:label(v153.string:format("triangle-exclamation", "The script is a work in a progress and\nsome features may not work as intended.", 2, 2, 0));
        v156.discord_label = v157:label(v153.string:format("bug", "Report Bugs", 2, 8, nil, ""));
        v156.discord = v157:button(v153.string:format("discord", "Discord Server", 2, 2, 0), function()
            -- upvalues: v153 (ref)
            v153.utils:open_link("discord.gg/gXUk6uYVKe");
        end, true);
        v156.about_combo = l_pui_0.create(v155, " ", 1):list("", {
            v153.string:format("user", "About", 2, 15, 0), 
            v153.string:format("brush", "Watermark", 2, 15)
        });
        v154.promotion = v156;
        v157 = nil;
        v157 = {};
        local v158 = l_pui_0.create(v155, "Watermark", 1);
        local v159 = {
            [1] = nil, 
            [2] = 2, 
            [1] = v156.about_combo
        };
        v157.font = v158:combo(v153.string:format("book-font", "Font", 2, 7), {
            [1] = "Large", 
            [2] = "Small", 
            [3] = "Italic", 
            [4] = "Bold"
        }):depend(v159);
        v157.text = v158:input(""):depend(v159);
        v157.gradient = v158:switch(v153.string:format("fill-drip", "Gradient", 1, 4), false, function(v160, v161)
            -- upvalues: v153 (ref)
            return {
                speed = v160:slider("Speed", 0, 100, 50, 1, "%"):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v161
                }), 
                amount = v160:slider(v153.string:format("\226\164\183", "Amount", 15, 5), 2, 6):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v161
                })
            };
        end):depend(v159);
        v157.custom_color = v157.gradient:color_picker("", color(255)):depend({
            [1] = nil, 
            [2] = false, 
            [1] = v157.gradient
        });
        do
            local l_v157_0, l_v158_0 = v157, v158;
            for v164 = 1, 6 do
                do
                    local l_v164_0 = v164;
                    l_v157_0.gradient["gradient_" .. l_v164_0] = l_v157_0.gradient:create():color_picker(v153.string:format("\194\183", string.format("[%d] Color", l_v164_0), 2, 5), color(255)):depend({
                        [1] = nil, 
                        [2] = true, 
                        [1] = l_v157_0.gradient
                    }, {
                        [1] = l_v157_0.gradient.amount, 
                        [2] = function()
                            -- upvalues: l_v164_0 (ref), l_v157_0 (ref)
                            return l_v164_0 <= l_v157_0.gradient.amount.value;
                        end
                    }, v159);
                end;
            end;
            l_v157_0.effects = l_v158_0:combo(v153.string:format("wand-magic", "Effect", 2, 5), {
                [1] = "Disabled", 
                [2] = "Pulse", 
                [3] = "Encoded"
            }):depend(v159);
            l_v157_0.pos = l_v158_0:combo(v153.string:format("desktop", "Position", 0, 5), {
                [1] = "Left", 
                [2] = "Bottom", 
                [3] = "Right", 
                [4] = "Custom"
            }):depend(v159);
            l_v157_0.exp = l_v158_0:button(v153.string:format("copy", "Copy", 2, 5, 2), nil, true):depend(v159);
            l_v157_0.imp = l_v158_0:button(v153.string:format("paste", "Paste", 2, 5, 2), nil, true):depend(v159);
            l_v157_0.exp:set_callback(function()
                -- upvalues: l_pui_0 (ref), l_v157_0 (ref), l_base64_0 (ref), l_clipboard_0 (ref)
                local v166 = l_pui_0.setup(l_v157_0, true);
                local v167 = msgpack.pack(v166:save());
                local v168 = l_base64_0.encode(v167);
                l_clipboard_0.set(v168);
            end);
            l_v157_0.imp:set_callback(function()
                -- upvalues: l_pui_0 (ref), l_v157_0 (ref), l_base64_0 (ref), l_clipboard_0 (ref)
                local v169 = l_pui_0.setup(l_v157_0, true);
                local v170 = l_base64_0.decode(l_clipboard_0.get());
                v169:load((msgpack.unpack(v170)));
            end);
            v154.watermark = l_v157_0;
            l_v158_0 = nil;
            l_v158_0 = {};
            v159 = l_pui_0.create(v155, "Configs", 2);
            l_v158_0.list = v159:list("", {});
            l_v158_0.list:set_callback(function(v171)
                -- upvalues: v153 (ref)
                v171:update((v153:get_configs()));
            end, true);
            l_v158_0.input = v159:input("Name");
            l_v158_0.list:set_callback(function(v172)
                -- upvalues: l_v158_0 (ref)
                local v173 = v172:list()[v172:get()];
                if v173 ~= nil then
                    l_v158_0.input:set(v173);
                end;
            end, true);
            l_v158_0.create = v159:button(v153.string:format("clone", "Create", 2, 5, 0), function()
                -- upvalues: v153 (ref), l_v158_0 (ref)
                v153:create(l_v158_0.input:get());
            end, true);
            l_v158_0.save = v159:button(v153.string:format("floppy-disk", "Save", 2, 5, 0), function()
                -- upvalues: v153 (ref), l_v158_0 (ref)
                v153:save(l_v158_0.input:get());
            end, true);
            l_v158_0.load = v159:button(v153.string:format("download", "Load", 2, 5, 0), function()
                -- upvalues: v153 (ref), l_v158_0 (ref)
                v153:load(l_v158_0.input:get());
            end, true);
            l_v158_0.delete = v159:button(v153.string:format("trash", "Delete", 2, 5, 0, "\aFF0000FF"), function()
                -- upvalues: v153 (ref), l_v158_0 (ref)
                v153:delete(l_v158_0.input:get());
            end, true);
            l_v158_0.export = v159:button(v153.string:format("copy", "Export", 2, 5, 0), function()
                -- upvalues: v153 (ref), l_v158_0 (ref)
                v153:export(l_v158_0.input:get());
            end, true);
            l_v158_0.import = v159:button(v153.string:format("paste", "Import", 2, 5, 0), function()
                -- upvalues: v153 (ref), l_v158_0 (ref)
                v153:import(l_v158_0.input:get());
            end, true);
            l_v158_0.info = v159:label("Loading...");
            l_v158_0.list:set_callback(function(v174)
                -- upvalues: v153 (ref)
                local v175 = v174:list()[v174:get()];
                v153:update_config_info(v175);
            end);
            v154.configs = l_v158_0;
            v153.elements.global = v154;
        end;
        v155 = nil;
        v155 = {};
        v156 = v153.string:format("paperclip", "", 2, 2, 0);
        v157 = l_pui_0.create(v156, "selection", 1);
        v158 = l_pui_0.create(v156, "state", 2);
        v159 = l_pui_0.create(v156, "Yaw", 2);
        local v176 = l_pui_0.create(v156, "Modifier", 2);
        local v177 = l_pui_0.create(v156, "Body Yaw", 2);
        local v178 = l_pui_0.create(v156, "Tickbase", 2);
        local v179 = l_pui_0.create(v156, "Hotkeys", 2);
        local v180 = l_pui_0.create(v156, "Options", 1);
        v155.teams = v157:list("", {
            v153.string:format("\226\128\162", "T", 2, 15, 0, "\aFF0000FF"), 
            v153.string:format("\226\128\162", "CT", 2, 15, 0)
        });
        v155.condition = v157:list("", v153.globals.statements.states);
        local v181 = nil;
        v181 = {};
        local v182 = nil;
        v182 = {
            state = v178:selectable(v153.string:format("shield", "Break LC", 2, 5, 2, "\a9ca7e1ff"), v153.globals.statements.states)
        };
        local v183 = v182.state:create();
        v182.hide_shots = v183:combo(v153.string:format("champagne-glasses", "Hide Shots", 2, 5, 2), {
            [1] = "Favor Fire Rate", 
            [2] = "Favor Fake Lag", 
            [3] = "Break LC"
        });
        v182.disable_on_peek = v183:switch(v153.string:format("person-running", "Disable On Peek", 4, 9, 2));
        v155.break_lc = v182;
        v183 = v153.globals.statements.states;
        local l_teams_0 = v153.globals.statements.teams;
        do
            local l_v181_0, l_v183_0 = v181, v183;
            do
                local l_v182_0 = v182;
                for v188, v189 in pairs(l_v183_0) do
                    l_v181_0[v189] = l_v181_0[v189] or {};
                    do
                        local l_v188_0, l_v189_0 = v188, v189;
                        for v192, v193 in pairs(l_teams_0) do
                            l_v181_0[l_v189_0][v193] = l_v181_0[l_v189_0][v193] or {};
                            l_v181_0[l_v189_0][v193].allow_state = v158:switch(v153.string:format("toggle-on", "Allow State", 2, 10), true, function(v194, _)
                                -- upvalues: v153 (ref)
                                return {
                                    copy = v194:button(v153.string:format("copy", "Copy", 2, 5, 2), nil, true), 
                                    paste = v194:button(v153.string:format("paste", "Paste", 2, 5, 2), nil, true), 
                                    send_to_opposite = v194:button(v153.string:format("shuffle", "Send to Opposite", 2, 5, 2), nil, true)
                                };
                            end):depend({
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            });
                            l_v181_0[l_v189_0][v193].yaw = v159:combo(v153.string:format("arrow-right-arrow-left", "Yaw", 2, 10, 0), {
                                [1] = "Solo", 
                                [2] = "Left / Right"
                            }):depend({
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            }, {
                                [1] = nil, 
                                [2] = 9, 
                                [3] = true, 
                                [1] = v155.condition
                            });
                            l_v181_0[l_v189_0][v193].yaw_offset = v159:slider("\nsolo", -180, 180, 0):depend({
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            }, {
                                [1] = nil, 
                                [2] = "Solo", 
                                [1] = l_v181_0[l_v189_0][v193].yaw
                            }, {
                                [1] = nil, 
                                [2] = 9, 
                                [3] = true, 
                                [1] = v155.condition
                            });
                            l_v181_0[l_v189_0][v193].left_yaw = v159:slider(v153.string:format("\226\164\183", "Left", 12, 5), -180, 180, 0, 1, nil, function(v196, _)
                                return {
                                    randomize = v196:switch("Randomize", false), 
                                    optional_yaw = v196:slider("", -180, 180, 0)
                                };
                            end):depend({
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            }, {
                                [1] = nil, 
                                [2] = "Left / Right", 
                                [1] = l_v181_0[l_v189_0][v193].yaw
                            }, {
                                [1] = nil, 
                                [2] = 9, 
                                [3] = true, 
                                [1] = v155.condition
                            });
                            l_v181_0[l_v189_0][v193].right_yaw = v159:slider(v153.string:format("\226\164\183", "Right", 12, 5), -180, 180, 0, 1, nil, function(v198, _)
                                return {
                                    randomize = v198:switch("Randomize", false), 
                                    optional_yaw = v198:slider("", -180, 180, 0)
                                };
                            end):depend({
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            }, {
                                [1] = nil, 
                                [2] = "Left / Right", 
                                [1] = l_v181_0[l_v189_0][v193].yaw
                            }, {
                                [1] = nil, 
                                [2] = 9, 
                                [3] = true, 
                                [1] = v155.condition
                            });
                            l_v181_0[l_v189_0][v193].left_yaw.optional_yaw:depend({
                                [1] = nil, 
                                [2] = true, 
                                [1] = l_v181_0[l_v189_0][v193].left_yaw.randomize
                            });
                            l_v181_0[l_v189_0][v193].right_yaw.optional_yaw:depend({
                                [1] = nil, 
                                [2] = true, 
                                [1] = l_v181_0[l_v189_0][v193].right_yaw.randomize
                            });
                            l_v181_0[l_v189_0][v193].apply_delay = v159:switch(v153.string:format("repeat", "Apply Delay", 60, 10)):depend({
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            }, {
                                [1] = nil, 
                                [2] = "Left / Right", 
                                [1] = l_v181_0[l_v189_0][v193].yaw
                            }, {
                                [1] = nil, 
                                [2] = 9, 
                                [3] = true, 
                                [1] = v155.condition
                            });
                            local v200 = l_v181_0[l_v189_0][v193].apply_delay:create();
                            l_v181_0[l_v189_0][v193].delay_method = v200:combo(v153.string:format("merge", "Method", 2, 5, 0), {
                                [1] = "Default", 
                                [2] = "Random", 
                                [3] = "Ways"
                            }):depend({
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            }, {
                                [1] = nil, 
                                [2] = "Left / Right", 
                                [1] = l_v181_0[l_v189_0][v193].yaw
                            }, {
                                [1] = nil, 
                                [2] = true, 
                                [1] = l_v181_0[l_v189_0][v193].apply_delay
                            }, {
                                [1] = nil, 
                                [2] = 9, 
                                [3] = true, 
                                [1] = v155.condition
                            });
                            l_v181_0[l_v189_0][v193].delay_default = v200:slider(v153.string:format("\226\164\183", "Timing", 10, 2, 0), 1, 22):depend({
                                [1] = nil, 
                                [2] = "Default", 
                                [1] = l_v181_0[l_v189_0][v193].delay_method
                            }, {
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            }, {
                                [1] = nil, 
                                [2] = "Left / Right", 
                                [1] = l_v181_0[l_v189_0][v193].yaw
                            }, {
                                [1] = nil, 
                                [2] = true, 
                                [1] = l_v181_0[l_v189_0][v193].apply_delay
                            }, {
                                [1] = nil, 
                                [2] = 9, 
                                [3] = true, 
                                [1] = v155.condition
                            });
                            l_v181_0[l_v189_0][v193].delay_random_min = v200:slider(v153.string:format("\226\164\183", " [1]", 10, 2, 0), 1, 22):depend({
                                [1] = nil, 
                                [2] = "Random", 
                                [1] = l_v181_0[l_v189_0][v193].delay_method
                            }, {
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            }, {
                                [1] = nil, 
                                [2] = "Left / Right", 
                                [1] = l_v181_0[l_v189_0][v193].yaw
                            }, {
                                [1] = nil, 
                                [2] = true, 
                                [1] = l_v181_0[l_v189_0][v193].apply_delay
                            }, {
                                [1] = nil, 
                                [2] = 9, 
                                [3] = true, 
                                [1] = v155.condition
                            });
                            l_v181_0[l_v189_0][v193].delay_random_max = v200:slider(v153.string:format("\226\164\183", " [2]", 10, 2, 0), 1, 22):depend({
                                [1] = nil, 
                                [2] = "Random", 
                                [1] = l_v181_0[l_v189_0][v193].delay_method
                            }, {
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            }, {
                                [1] = nil, 
                                [2] = "Left / Right", 
                                [1] = l_v181_0[l_v189_0][v193].yaw
                            }, {
                                [1] = nil, 
                                [2] = true, 
                                [1] = l_v181_0[l_v189_0][v193].apply_delay
                            }, {
                                [1] = nil, 
                                [2] = 9, 
                                [3] = true, 
                                [1] = v155.condition
                            });
                            l_v181_0[l_v189_0][v193].delay_custom_sliders = v200:slider(v153.string:format("\226\164\183", "Ways", 10, 2, 0), 1, 10, 2):depend({
                                [1] = nil, 
                                [2] = "Ways", 
                                [1] = l_v181_0[l_v189_0][v193].delay_method
                            }, {
                                [1] = v155.condition, 
                                [2] = l_v188_0
                            }, {
                                [1] = v155.teams, 
                                [2] = v192
                            }, {
                                [1] = nil, 
                                [2] = "Left / Right", 
                                [1] = l_v181_0[l_v189_0][v193].yaw
                            }, {
                                [1] = nil, 
                                [2] = true, 
                                [1] = l_v181_0[l_v189_0][v193].apply_delay
                            }, {
                                [1] = nil, 
                                [2] = 9, 
                                [3] = true, 
                                [1] = v155.condition
                            });
                            do
                                local l_v193_0 = v193;
                                for v202 = 1, 10 do
                                    do
                                        local l_v202_0 = v202;
                                        l_v181_0[l_v189_0][l_v193_0]["delay_" .. l_v202_0] = v200:slider(v153.string:format("\226\164\183", l_v202_0, 10 + 5 * l_v202_0, 2, 2), 1, 22, 1):depend({
                                            [1] = v155.condition, 
                                            [2] = l_v188_0
                                        }, {
                                            [1] = v155.teams, 
                                            [2] = v192
                                        }, {
                                            [1] = nil, 
                                            [2] = "Left / Right", 
                                            [1] = l_v181_0[l_v189_0][l_v193_0].yaw
                                        }, {
                                            [1] = nil, 
                                            [2] = true, 
                                            [1] = l_v181_0[l_v189_0][l_v193_0].apply_delay
                                        }, {
                                            [1] = nil, 
                                            [2] = 9, 
                                            [3] = true, 
                                            [1] = v155.condition
                                        }, {
                                            [1] = nil, 
                                            [2] = "Ways", 
                                            [1] = l_v181_0[l_v189_0][l_v193_0].delay_method
                                        }, {
                                            [1] = l_v181_0[l_v189_0][l_v193_0].delay_custom_sliders, 
                                            [2] = function()
                                                -- upvalues: l_v202_0 (ref), l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                                return l_v202_0 <= l_v181_0[l_v189_0][l_v193_0].delay_custom_sliders.value;
                                            end
                                        });
                                    end;
                                end;
                                l_v181_0[l_v189_0][l_v193_0].randomize_delay_btn = v200:button(v153.string:format("shuffle", "Shuffle", 2, 5, 2), function()
                                    -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                    for v204 = 1, l_v181_0[l_v189_0][l_v193_0].delay_custom_sliders:get() do
                                        l_v181_0[l_v189_0][l_v193_0]["delay_" .. v204]:set(math.random(1, 10));
                                    end;
                                end, true):depend({
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                }, {
                                    [1] = nil, 
                                    [2] = "Left / Right", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].yaw
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].apply_delay
                                }, {
                                    [1] = nil, 
                                    [2] = 9, 
                                    [3] = true, 
                                    [1] = v155.condition
                                }, {
                                    [1] = nil, 
                                    [2] = "Ways", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].delay_method
                                });
                                v200 = v153.globals.reference.antiaim.angles.yaw_modifier:list();
                                table.insert(v200, "Bobrinho");
                                l_v181_0[l_v189_0][l_v193_0].yaw_modifier = v176:combo(v153.string:format("sliders", "Yaw Modifier", 2, 10, 0), v200):depend({
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                });
                                l_v181_0[l_v189_0][l_v193_0].modifier_offset = v176:slider("", -180, 180, 0):depend({
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                }, {
                                    [1] = nil, 
                                    [2] = "Disabled", 
                                    [3] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].yaw_modifier
                                });
                                l_v181_0[l_v189_0][l_v193_0].randomize_modifier = v176:switch(v153.string:format("repeat", "Randomize", 60, 10)):depend({
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                }, {
                                    [1] = nil, 
                                    [2] = "Disabled", 
                                    [3] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].yaw_modifier
                                });
                                l_v181_0[l_v189_0][l_v193_0].randomize_modifier:set_callback(function(v205)
                                    -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                    l_v181_0[l_v189_0][l_v193_0].modifier_offset:disabled(v205:get());
                                end, true);
                                local v206 = l_v181_0[l_v189_0][l_v193_0].randomize_modifier:create();
                                l_v181_0[l_v189_0][l_v193_0].randomize_mode = v206:combo(v153.string:format("merge", "Method", 2, 5, 0), {
                                    [1] = "Default", 
                                    [2] = "Ways"
                                }):depend({
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].randomize_modifier
                                }, {
                                    [1] = nil, 
                                    [2] = "Disabled", 
                                    [3] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].yaw_modifier
                                });
                                l_v181_0[l_v189_0][l_v193_0].randomize_min = v206:slider(v153.string:format("\226\164\183", "Min. Offset", 10, 2, 0), -180, 180, 0):depend({
                                    [1] = nil, 
                                    [2] = "Default", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].randomize_mode
                                }, {
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].randomize_modifier
                                }, {
                                    [1] = nil, 
                                    [2] = "Disabled", 
                                    [3] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].yaw_modifier
                                });
                                l_v181_0[l_v189_0][l_v193_0].randomize_max = v206:slider(v153.string:format("\226\164\183", "Max. Offset", 10, 2, 0), -180, 180, 0):depend({
                                    [1] = nil, 
                                    [2] = "Default", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].randomize_mode
                                }, {
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].randomize_modifier
                                }, {
                                    [1] = nil, 
                                    [2] = "Disabled", 
                                    [3] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].yaw_modifier
                                });
                                l_v181_0[l_v189_0][l_v193_0].randomize_custom_sliders = v206:slider(v153.string:format("\226\164\183", "Ways", 10, 2, 0), 2, 10, 2):depend({
                                    [1] = nil, 
                                    [2] = "Ways", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].randomize_mode
                                }, {
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].randomize_modifier
                                }, {
                                    [1] = nil, 
                                    [2] = "Disabled", 
                                    [3] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].yaw_modifier
                                });
                                for v207 = 1, 10 do
                                    do
                                        local l_v207_0 = v207;
                                        l_v181_0[l_v189_0][l_v193_0]["randomize_" .. l_v207_0] = v206:slider(v153.string:format("\226\164\183", l_v207_0, 10 + 5 * l_v207_0, 2, 2), -180, 180, 0):depend({
                                            [1] = v155.condition, 
                                            [2] = l_v188_0
                                        }, {
                                            [1] = v155.teams, 
                                            [2] = v192
                                        }, {
                                            [1] = nil, 
                                            [2] = true, 
                                            [1] = l_v181_0[l_v189_0][l_v193_0].randomize_modifier
                                        }, {
                                            [1] = nil, 
                                            [2] = "Disabled", 
                                            [3] = true, 
                                            [1] = l_v181_0[l_v189_0][l_v193_0].yaw_modifier
                                        }, {
                                            [1] = nil, 
                                            [2] = "Ways", 
                                            [1] = l_v181_0[l_v189_0][l_v193_0].randomize_mode
                                        }, {
                                            [1] = l_v181_0[l_v189_0][l_v193_0].randomize_custom_sliders, 
                                            [2] = function()
                                                -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref), l_v207_0 (ref)
                                                return l_v181_0[l_v189_0][l_v193_0].randomize_custom_sliders.value >= l_v207_0;
                                            end
                                        });
                                    end;
                                end;
                                l_v181_0[l_v189_0][l_v193_0].randomize_mod_btn = v206:button(v153.string:format("shuffle", "Shuffle", 2, 5, 2), function()
                                    -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                    for v209 = 1, l_v181_0[l_v189_0][l_v193_0].randomize_custom_sliders:get() do
                                        l_v181_0[l_v189_0][l_v193_0]["randomize_" .. v209]:set(math.random(-30, 30));
                                    end;
                                end, true):depend({
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].randomize_modifier
                                }, {
                                    [1] = nil, 
                                    [2] = "Disabled", 
                                    [3] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].yaw_modifier
                                }, {
                                    [1] = nil, 
                                    [2] = "Ways", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].randomize_mode
                                });
                                l_v181_0[l_v189_0][l_v193_0].body_yaw = v177:switch(v153.string:format("square-share-nodes", "Body Yaw", 2, 10, 0), false):depend({
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                });
                                v200 = l_v181_0[l_v189_0][l_v193_0].body_yaw:create();
                                l_v181_0[l_v189_0][l_v193_0].body_jitter = v200:switch(v153.string:format("toggle-large-on", "Jitter", 2, 6, 2), true):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                });
                                l_v181_0[l_v189_0][l_v193_0].inverter = v200:switch(v153.string:format("\226\164\183", "Inverter", 15, 5)):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                }, {
                                    [1] = nil, 
                                    [2] = false, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].apply_delay
                                }, {
                                    [1] = nil, 
                                    [2] = false, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_jitter
                                });
                                l_v181_0[l_v189_0][l_v193_0].apply_delay:set_callback(function(v210)
                                    -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                    local v211 = v210:get();
                                    l_v181_0[l_v189_0][l_v193_0].body_jitter:disabled(v211);
                                    l_v181_0[l_v189_0][l_v193_0].inverter:disabled(v211);
                                end, true);
                                l_v181_0[l_v189_0][l_v193_0].mode = v200:combo(v153.string:format("", "Mode", 0, 0, 0), {
                                    [1] = "Static", 
                                    [2] = "Ticks", 
                                    [3] = "Random"
                                }):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                });
                                l_v181_0[l_v189_0][l_v193_0].mode_ticks = v200:slider(v153.string:format("\226\164\183", "Ticks", 10, 2, 2), 4, 16, 4, 1, "t"):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                }, {
                                    [1] = nil, 
                                    [2] = "Ticks", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].mode
                                });
                                l_v181_0[l_v189_0][l_v193_0].mode_random = v200:slider(v153.string:format("\226\164\183", "Random Ticks", 10, 2, 2), 4, 16, 4, 1, "x"):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                }, {
                                    [1] = nil, 
                                    [2] = "Random", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].mode
                                });
                                l_v181_0[l_v189_0][l_v193_0].limit_mode = v200:combo(v153.string:format("\226\164\183", "Limit Mode", 2, 6, 2), {
                                    [1] = "Default", 
                                    [2] = "Switch", 
                                    [3] = "Random"
                                }):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                });
                                l_v181_0[l_v189_0][l_v193_0].left_limit = v200:slider(v153.string:format("left-long-to-line", "Left Limit", 2, 6, 2), 0, 60, 60):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                }, {
                                    [1] = nil, 
                                    [2] = "Default", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].limit_mode
                                }, {
                                    [1] = l_v181_0[l_v189_0][l_v193_0].inverter, 
                                    [2] = function()
                                        -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                        if l_v181_0[l_v189_0][l_v193_0].body_jitter:get() or l_v181_0[l_v189_0][l_v193_0].apply_delay:get() then
                                            return true;
                                        else
                                            return l_v181_0[l_v189_0][l_v193_0].inverter:get();
                                        end;
                                    end
                                }, {
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_jitter, 
                                    [2] = function()
                                        -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                        if l_v181_0[l_v189_0][l_v193_0].body_jitter:get() or l_v181_0[l_v189_0][l_v193_0].apply_delay:get() then
                                            return true;
                                        else
                                            return l_v181_0[l_v189_0][l_v193_0].inverter:get();
                                        end;
                                    end
                                });
                                l_v181_0[l_v189_0][l_v193_0].right_limit = v200:slider(v153.string:format("right-long-to-line", "Right Limit", 2, 6, 2), 0, 60, 60):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                }, {
                                    [1] = nil, 
                                    [2] = "Default", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].limit_mode
                                }, {
                                    [1] = l_v181_0[l_v189_0][l_v193_0].inverter, 
                                    [2] = function()
                                        -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                        if l_v181_0[l_v189_0][l_v193_0].body_jitter:get() or l_v181_0[l_v189_0][l_v193_0].apply_delay:get() then
                                            return true;
                                        else
                                            return not l_v181_0[l_v189_0][l_v193_0].inverter:get();
                                        end;
                                    end
                                }, {
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_jitter, 
                                    [2] = function()
                                        -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                        if l_v181_0[l_v189_0][l_v193_0].body_jitter:get() or l_v181_0[l_v189_0][l_v193_0].apply_delay:get() then
                                            return true;
                                        else
                                            return not l_v181_0[l_v189_0][l_v193_0].inverter:get();
                                        end;
                                    end
                                });
                                l_v181_0[l_v189_0][l_v193_0].from_limit = v200:slider(v153.string:format("left-long-to-line", "From", 2, 6, 2), 0, 60, 60):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                }, {
                                    [1] = nil, 
                                    [2] = "Default", 
                                    [3] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].limit_mode
                                }, {
                                    [1] = l_v181_0[l_v189_0][l_v193_0].inverter, 
                                    [2] = function()
                                        -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                        if l_v181_0[l_v189_0][l_v193_0].body_jitter:get() or l_v181_0[l_v189_0][l_v193_0].apply_delay:get() then
                                            return true;
                                        else
                                            return l_v181_0[l_v189_0][l_v193_0].inverter:get();
                                        end;
                                    end
                                }, {
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_jitter, 
                                    [2] = function()
                                        -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                        if l_v181_0[l_v189_0][l_v193_0].body_jitter:get() or l_v181_0[l_v189_0][l_v193_0].apply_delay:get() then
                                            return true;
                                        else
                                            return l_v181_0[l_v189_0][l_v193_0].inverter:get();
                                        end;
                                    end
                                });
                                l_v181_0[l_v189_0][l_v193_0].to_limit = v200:slider(v153.string:format("right-long-to-line", "To", 2, 6, 2), 0, 60, 60):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                }, {
                                    [1] = nil, 
                                    [2] = "Default", 
                                    [3] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].limit_mode
                                }, {
                                    [1] = l_v181_0[l_v189_0][l_v193_0].inverter, 
                                    [2] = function()
                                        -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                        if l_v181_0[l_v189_0][l_v193_0].body_jitter:get() or l_v181_0[l_v189_0][l_v193_0].apply_delay:get() then
                                            return true;
                                        else
                                            return not l_v181_0[l_v189_0][l_v193_0].inverter:get();
                                        end;
                                    end
                                }, {
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_jitter, 
                                    [2] = function()
                                        -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                        if l_v181_0[l_v189_0][l_v193_0].body_jitter:get() or l_v181_0[l_v189_0][l_v193_0].apply_delay:get() then
                                            return true;
                                        else
                                            return not l_v181_0[l_v189_0][l_v193_0].inverter:get();
                                        end;
                                    end
                                });
                                l_v181_0[l_v189_0][l_v193_0].limit_speed = v200:slider(v153.string:format("clock", "Fallback Delay", 2, 6, 2), 1, 22, 1, nil, function(v212)
                                    if v212 == 1 then
                                        return "Disabled";
                                    else
                                        return v212;
                                    end;
                                end):depend({
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].body_yaw
                                }, {
                                    [1] = nil, 
                                    [2] = "Switch", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].limit_mode
                                });
                                l_v181_0[l_v189_0][l_v193_0].defensive_choke = v178:combo(v153.string:format("\226\164\183", "Choke", 10, 5, 2, "\aFF0000FF"), {
                                    [1] = "Default", 
                                    [2] = "Custom"
                                }):depend({
                                    [1] = v155.condition, 
                                    [2] = l_v188_0
                                }, {
                                    [1] = v155.teams, 
                                    [2] = v192
                                }, {
                                    [1] = l_v182_0.state, 
                                    [2] = function()
                                        -- upvalues: l_v182_0 (ref), l_v188_0 (ref)
                                        return l_v182_0.state:get(l_v188_0);
                                    end
                                });
                                v200 = l_v181_0[l_v189_0][l_v193_0].defensive_choke:create();
                                l_v181_0[l_v189_0][l_v193_0].random_choke = v200:switch("Randomize", false):depend({
                                    [1] = nil, 
                                    [2] = "Custom", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].defensive_choke
                                });
                                l_v181_0[l_v189_0][l_v193_0].choke_slider = v200:slider(v153.string:format("\226\164\183", "Choke", 10, 2, 2), 1, 32, 16, 1):depend({
                                    [1] = nil, 
                                    [2] = "Custom", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].defensive_choke
                                }, {
                                    [1] = nil, 
                                    [2] = false, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].random_choke
                                });
                                l_v181_0[l_v189_0][l_v193_0].choke_method = v200:combo(v153.string:format("", "Method", 2, 2, 2), {
                                    [1] = "Default", 
                                    [2] = "Custom"
                                }):depend({
                                    [1] = nil, 
                                    [2] = "Custom", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].defensive_choke
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].random_choke
                                });
                                l_v181_0[l_v189_0][l_v193_0].choke_from = v200:slider(v153.string:format("\226\164\183", "[1]", 10, 2, 2), 1, 32, 32):depend({
                                    [1] = nil, 
                                    [2] = "Custom", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].defensive_choke
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].random_choke
                                }, {
                                    [1] = nil, 
                                    [2] = "Default", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].choke_method
                                });
                                l_v181_0[l_v189_0][l_v193_0].choke_to = v200:slider(v153.string:format("\226\164\183", "[2]", 10, 2, 2), 1, 32, 32):depend({
                                    [1] = nil, 
                                    [2] = "Custom", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].defensive_choke
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].random_choke
                                }, {
                                    [1] = nil, 
                                    [2] = "Default", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].choke_method
                                });
                                l_v181_0[l_v189_0][l_v193_0].choke_sliders = v200:slider(v153.string:format("", "Sliders", 15, 0, 0), 2, 10, 2):depend({
                                    [1] = nil, 
                                    [2] = "Custom", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].defensive_choke
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].random_choke
                                }, {
                                    [1] = nil, 
                                    [2] = "Custom", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].choke_method
                                });
                                for v213 = 1, 10 do
                                    do
                                        local l_v213_0 = v213;
                                        l_v181_0[l_v189_0][l_v193_0]["choke1_" .. l_v213_0] = v200:slider(v153.string:format("\226\164\183", l_v213_0, 10 + 5 * l_v213_0, 2, 2), 1, 32, 1):depend({
                                            [1] = nil, 
                                            [2] = "Custom", 
                                            [1] = l_v181_0[l_v189_0][l_v193_0].defensive_choke
                                        }, {
                                            [1] = nil, 
                                            [2] = true, 
                                            [1] = l_v181_0[l_v189_0][l_v193_0].random_choke
                                        }, {
                                            [1] = nil, 
                                            [2] = "Custom", 
                                            [1] = l_v181_0[l_v189_0][l_v193_0].choke_method
                                        }, {
                                            [1] = l_v181_0[l_v189_0][l_v193_0].choke_sliders, 
                                            [2] = function()
                                                -- upvalues: l_v213_0 (ref), l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                                return l_v213_0 <= l_v181_0[l_v189_0][l_v193_0].choke_sliders.value;
                                            end
                                        });
                                    end;
                                end;
                                l_v181_0[l_v189_0][l_v193_0].randomize_choke_btn = v200:button(v153.string:format("shuffle", "Shuffle", 2, 5, 2), function()
                                    -- upvalues: l_v181_0 (ref), l_v189_0 (ref), l_v193_0 (ref)
                                    for v215 = 1, l_v181_0[l_v189_0][l_v193_0].choke_sliders:get() do
                                        l_v181_0[l_v189_0][l_v193_0]["choke1_" .. v215]:set(math.random(1, 32));
                                    end;
                                end, true):depend({
                                    [1] = nil, 
                                    [2] = "Custom", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].defensive_choke
                                }, {
                                    [1] = nil, 
                                    [2] = true, 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].random_choke
                                }, {
                                    [1] = nil, 
                                    [2] = "Custom", 
                                    [1] = l_v181_0[l_v189_0][l_v193_0].choke_method
                                });
                                v200 = l_pui_0.setup(l_v181_0[l_v189_0][l_v193_0], true);
                                do
                                    local l_v200_0 = v200;
                                    l_v181_0[l_v189_0][l_v193_0].allow_state.copy:set_callback(function()
                                        -- upvalues: l_v200_0 (ref), l_base64_0 (ref), l_clipboard_0 (ref)
                                        local v217 = msgpack.pack(l_v200_0:save());
                                        local v218 = l_base64_0.encode(v217);
                                        l_clipboard_0.set(v218);
                                    end);
                                    l_v181_0[l_v189_0][l_v193_0].allow_state.paste:set_callback(function()
                                        -- upvalues: l_base64_0 (ref), l_clipboard_0 (ref), l_v200_0 (ref)
                                        local v219 = l_base64_0.decode(l_clipboard_0.get());
                                        local v220 = msgpack.unpack(v219);
                                        l_v200_0:load(v220);
                                    end);
                                    l_v181_0[l_v189_0][l_v193_0].allow_state.send_to_opposite:set_callback(function()
                                        -- upvalues: l_v193_0 (ref), l_v200_0 (ref), l_pui_0 (ref), l_v181_0 (ref), l_v189_0 (ref)
                                        local v221 = l_v193_0 == "CT" and "T" or "CT";
                                        local v222 = l_v200_0:save();
                                        l_pui_0.setup(l_v181_0[l_v189_0][v221], true):load(v222);
                                    end);
                                end;
                            end;
                        end;
                    end;
                end;
                v155.builder = l_v181_0;
            end;
            v182 = nil;
            v155.hotkeys = {
                freestanding = v179:switch(v153.string:format("rotate-exclamation", "Freestanding", 2, 10, 2), false, function(v223)
                    -- upvalues: v153 (ref)
                    local l_states_0 = v153.globals.statements.states;
                    table.remove(l_states_0, 8);
                    return {
                        prefer_manual = v223:switch(v153.string:format("bolt", "Prefer Manual", 2, 5, 2)), 
                        disablers = v223:selectable(v153.string:format("toggle-off", "Disablers", 2, 5, 2), l_states_0), 
                        modifiers = v223:switch("Disable Yaw Modifiers", false), 
                        freestanding = v223:switch("Body Freestanding", false)
                    };
                end), 
                manual_yaw = v179:combo(v153.string:format("rotate", "Manual Yaw", 2, 10, 2), {
                    [1] = "Disabled", 
                    [2] = "Left", 
                    [3] = "Right", 
                    [4] = "Forward"
                }, function(v225)
                    return {
                        yaw_base = v225:combo("Yaw Base", {
                            [1] = "Local View", 
                            [2] = "At Target"
                        })
                    };
                end)
            };
            l_v183_0 = nil;
            l_v183_0 = {
                safe_head = v180:switch(v153.string:format("shield", "Safe Head", 2, 5, 2), false, function(v226, v227)
                    -- upvalues: v153 (ref)
                    return {
                        conditions = v226:selectable(v153.string:format("\226\164\183", "Conditions", 10, 5, 2), {
                            v153.string:format("person-falling-burst", "Air Crouch", 2, 5, 2), 
                            v153.string:format("wheelchair", "Crouching", 2, 5, 2), 
                            v153.string:format("bolt", "Taser", 2, 5, 2), 
                            v153.string:format("sword", "Knife", 2, 5, 2), 
                            v153.string:format("line-height", "Height Advantage", 2, 5, 2)
                        }):depend({
                            [1] = nil, 
                            [2] = true, 
                            [1] = v227
                        }), 
                        height = v226:slider(v153.string:format("\226\164\183", "Difference", 20, 5, 2), -200, 200, 25)
                    };
                end)
            };
            l_v183_0.safe_head.height:depend({
                [1] = l_v183_0.safe_head.conditions, 
                [2] = function()
                    -- upvalues: l_v183_0 (ref)
                    return l_v183_0.safe_head.conditions:get(5);
                end
            }, {
                [1] = nil, 
                [2] = true, 
                [1] = l_v183_0.safe_head
            });
            l_v183_0.warmup_aa = v180:switch(v153.string:format("mug-hot", "Warmup AA", 2, 5, 2), false, function(v228, v229)
                -- upvalues: v153 (ref)
                return {
                    pitch = v228:combo("Pitch", "Disabled", "Down", "Fake Up"):depend({
                        [1] = nil, 
                        [2] = true, 
                        [1] = v229
                    }), 
                    yaw = v228:combo("Yaw", "Spin", "Distortion", "L&R"):depend({
                        [1] = nil, 
                        [2] = true, 
                        [1] = v229
                    }), 
                    range = v228:slider(v153.string:format("\226\164\183", "Range", 12, 5), 0, 360, 360):depend({
                        [1] = nil, 
                        [2] = true, 
                        [1] = v229
                    }), 
                    speed = v228:slider(v153.string:format("\226\164\183", "Speed", 12, 5), 0, 100, 50, 1, "%"):depend({
                        [1] = nil, 
                        [2] = true, 
                        [1] = v229
                    }), 
                    left_yaw = v228:slider(v153.string:format("\226\164\183", "Left", 12, 5), -180, 180, 0):depend({
                        [1] = nil, 
                        [2] = true, 
                        [1] = v229
                    }), 
                    right_yaw = v228:slider(v153.string:format("\226\164\183", "Right", 12, 5), -180, 180, 0):depend({
                        [1] = nil, 
                        [2] = true, 
                        [1] = v229
                    })
                };
            end);
            l_v183_0.warmup_aa.range:depend({
                [1] = nil, 
                [2] = "L&R", 
                [3] = true, 
                [1] = l_v183_0.warmup_aa.yaw
            });
            l_v183_0.warmup_aa.speed:depend({
                [1] = nil, 
                [2] = "L&R", 
                [3] = true, 
                [1] = l_v183_0.warmup_aa.yaw
            });
            l_v183_0.warmup_aa.left_yaw:depend({
                [1] = nil, 
                [2] = "L&R", 
                [1] = l_v183_0.warmup_aa.yaw
            });
            l_v183_0.warmup_aa.right_yaw:depend({
                [1] = nil, 
                [2] = "L&R", 
                [1] = l_v183_0.warmup_aa.yaw
            });
            l_v183_0.anti_bruteforce = v180:switch(v153.string:format("shuffle", "Anti-Bruteforce", 2, 5, 2), false, function(v230, v231)
                -- upvalues: v153 (ref)
                return {
                    states = v230:selectable("Conditions", v153.globals.statements.states):depend({
                        [1] = nil, 
                        [2] = true, 
                        [1] = v231
                    }), 
                    timeout = v230:slider(v153.string:format("\226\164\183", "Timeout", 12, 5), 1, 10, 1, 1, "s"):depend({
                        [1] = nil, 
                        [2] = true, 
                        [1] = v231
                    }), 
                    mode = v230:combo(v153.string:format("\226\164\183", "Anti-Bruteforce", 12, 5), {
                        [1] = "Increase", 
                        [2] = "Decrease", 
                        [3] = "Meta"
                    }):depend({
                        [1] = nil, 
                        [2] = true, 
                        [1] = v231
                    })
                };
            end);
            l_v183_0.anti_bruteforce.timeout:depend({
                [1] = nil, 
                [2] = true, 
                [1] = l_v183_0.anti_bruteforce.states
            });
            l_v183_0.anti_bruteforce.mode:depend({
                [1] = nil, 
                [2] = true, 
                [1] = l_v183_0.anti_bruteforce.states
            });
            v155.options = l_v183_0;
            v153.elements.angles = v155;
        end;
        v156 = v153.string:format("bars", "", 2, 2, 0);
        v157 = nil;
        v157 = {};
        v158 = nil;
        v158 = {};
        v159 = l_pui_0.create(v156, "Anim", 1);
        v158.leg_breaker = v159:switch(v153.string:format("\aDEFAULTG\a7a9809ffS", "Leg Breaker", 2, 5, 2));
        v158.body_lean = v159:slider(v153.string:format("leaf", "Body Lean", 2, 7, 2), -1, 100, 50, 1, function(v232)
            if v232 == -1 then
                return "Disabled";
            else
                return string.format("%s%%", v232);
            end;
        end);
        v157.animations = v158;
        v159 = nil;
        v159 = {};
        v176 = l_pui_0.create(v156, "Movement", 1);
        v159.fast_ladder = v176:switch(v153.string:format("water-ladder", "Fast Ladder", 2, 7, 2));
        v159.no_fall_damage = v176:switch(v153.string:format("\aDEFAULTG\a7a9809ffS", "No Fall Damage", 2, 5, 2));
        v159.fakeduck = v176:switch(v153.string:format("\aDEFAULTG\a7a9809ffS", "Fakeduck Improvements", 2, 5, 2));
        v157.movement = v159;
        v176 = nil;
        v157.shared = {
            cheat_revealer = l_pui_0.create(v156, "Shared Features", 1):switch(v153.string:format("fingerprint", "Cheat Revealer", 2, 14))
        };
        v153.elements.misc = v157;
        v158 = nil;
        v158 = {};
        v159 = l_pui_0.create(v156, "Visuals", 2);
        v158.aspect_ratio = v159:label(v153.string:format("desktop", "Aspect Ratio", 5, 12, 2), function(v233)
            -- upvalues: v153 (ref)
            return {
                v = v233:slider(v153.string:format("\226\164\183", "Value", 2, 2, 2, "\af1abb8ff"), 1, 200, 133, 0.01, function(v234)
                    if v234 == 133 then
                        return "4:3";
                    elseif v234 == 160 then
                        return "16:10";
                    elseif v234 == 150 then
                        return "3:2";
                    elseif v234 == 133 then
                        return "4:3";
                    elseif v234 == 125 then
                        return "5:4";
                    else
                        return nil;
                    end;
                end)
            };
        end);
        v158.viewmodel = v159:label(v153.string:format("hand", "Viewmodel", 5, 12), function(v235)
            -- upvalues: v153 (ref)
            return {
                fov = v235:slider(v153.string:format("\226\164\183", "Field of View", 1, 12), 0, 1000, cvar.viewmodel_fov:float() * 10, 0.1), 
                axis_x = v235:slider(v153.string:format("\226\164\183", "Offset X", 1, 12), -100, 100, cvar.viewmodel_offset_x:float() * 10, 0.1), 
                axis_y = v235:slider(v153.string:format("\226\164\183", "Offset Y", 1, 12), -100, 100, cvar.viewmodel_offset_y:float() * 10, 0.1), 
                axis_z = v235:slider(v153.string:format("\226\164\183", "Offset Z", 1, 12), -100, 100, cvar.viewmodel_offset_z:float() * 10, 0.1), 
                opposite_knife_hand = v235:switch("Opposite Knife Hand")
            };
        end);
        v158.scope_overlay = v159:switch(v153.string:format("stethoscope", "Scope Overlay", 5, 12), false, function(v236, v237)
            -- upvalues: v153 (ref)
            return {
                fade_in = v236:slider("Fade In", 0, 100, 60, 1, function(v238)
                    if v238 == 0 then
                        return "Disabled";
                    else
                        return string.format("%s%%", v238);
                    end;
                end):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v237
                }), 
                fade_out = v236:slider("Fade Out", 0, 100, 60, 1, function(v239)
                    if v239 == 0 then
                        return "Disabled";
                    else
                        return string.format("%s%%", v239);
                    end;
                end):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v237
                }), 
                options = v236:selectable("Options", "Rotation"):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v237
                }), 
                degree = v236:slider(v153.string:format("\226\164\183", "Degree", 15, 5), 0, 360):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v237
                }), 
                color = v236:color_picker(v153.string:format("droplet", "Color", 3, 12), {
                    Simple = {
                        color(255, 255, 255, 155)
                    }, 
                    Double = {
                        color(255, 255, 255, 255), 
                        color(0, 0, 0, 0)
                    }
                }):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v237
                }), 
                length = v236:slider(v153.string:format("ruler", "Length", 0, 12), 5, 300, 180):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v237
                }), 
                offset = v236:slider(v153.string:format("ruler-vertical", "Offset", 5, 14), 1, 100, 5):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v237
                })
            };
        end);
        v158.scope_overlay.degree:depend({
            [1] = nil, 
            [2] = true, 
            [1] = v158.scope_overlay.options
        });
        v158.hit_marker = v159:switch(v153.string:format("bullseye-arrow", "Hit Marker", 6, 12));
        v158.keep_model_transparency = v159:switch(v153.string:format("\aDEFAULTG\a7a9809ffS", "Keep Model Transparency", 4, 12));
        v158.trashtalk = v159:switch(v153.string:format("\240\159\146\169", "Trash Talk", 3, 10));
        v158.manual_arrows = v159:switch(v153.string:format("group-arrows-rotate", "Manual Arrows", 5, 12), false, function(v240, v241)
            -- upvalues: v153 (ref)
            return {
                mode = v240:combo(v153.string:format("\226\164\183", "Type", 5, 12), {
                    [1] = "TS", 
                    [2] = "Custom"
                }):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v241
                }), 
                font = v240:combo(v153.string:format("\226\164\183", "Font", 12, 5), {
                    [1] = "Default", 
                    [2] = "Small", 
                    [3] = "Console", 
                    [4] = "Bold"
                }):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v241
                }), 
                left_letter = v240:input(v153.string:format("\226\164\183", "Left Symbol", 12, 5), "<"):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v241
                }), 
                right_letter = v240:input(v153.string:format("\226\164\183", "Right Symbol", 12, 5), ">"):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v241
                }), 
                forward_letter = v240:input(v153.string:format("\226\164\183", "Forward Symbol", 12, 5), "^"):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v241
                }), 
                offset = v240:slider(v153.string:format("", "Offset", 12, 5), 0, 120, 60):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v241
                }), 
                col = v240:color_picker(v153.string:format("\226\164\183", "Color", 12, 5), color(255)):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v241
                }), 
                color = v240:color_picker(v153.string:format("\226\164\183", "Color", 12, 5), {
                    Yaw = {
                        color(175, 255, 0, 255)
                    }, 
                    Body = {
                        color(0, 200, 255, 255)
                    }
                }):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v241
                })
            };
        end);
        v158.manual_arrows.color:depend({
            [1] = nil, 
            [2] = "TS", 
            [1] = v158.manual_arrows.mode
        });
        v158.manual_arrows.font:depend({
            [1] = nil, 
            [2] = "Custom", 
            [1] = v158.manual_arrows.mode
        });
        v158.manual_arrows.forward_letter:depend({
            [1] = nil, 
            [2] = "Custom", 
            [1] = v158.manual_arrows.mode
        });
        v158.manual_arrows.left_letter:depend({
            [1] = nil, 
            [2] = "Custom", 
            [1] = v158.manual_arrows.mode
        });
        v158.manual_arrows.right_letter:depend({
            [1] = nil, 
            [2] = "Custom", 
            [1] = v158.manual_arrows.mode
        });
        v158.manual_arrows.offset:depend({
            [1] = nil, 
            [2] = "Custom", 
            [1] = v158.manual_arrows.mode
        });
        v158.manual_arrows.col:depend({
            [1] = nil, 
            [2] = "Custom", 
            [1] = v158.manual_arrows.mode
        });
        v158.damage_indicator = v159:switch(v153.string:format("palette", "Damage Indicator", 5, 12));
        v158.animated_zoom = v159:switch(v153.string:format("crosshairs", "Animated Zoom", 6, 12), false, function(v242, v243)
            -- upvalues: v153 (ref)
            return {
                clock = v242:slider(v153.string:format("\226\164\183", "Clock", 2, 5, 2), 0, 100, 50, 1, "%"):depend({
                    [1] = nil, 
                    [2] = true, 
                    [1] = v243
                })
            };
        end);
        v158.extended_ping = v159:switch(v153.string:format("network-wired", "Extended Ping Spike", 4, 9));
        v153.elements.visuals = v158;
        v159 = nil;
        v159 = {
            log_events = l_pui_0.create(v156, "Log Events", 2):label(v153.string:format("calendar-lines-pen", "Log Events", 0, 11), function(v244)
                return {
                    color = v244:color_picker("Color", {
                        Prefix = {
                            color("#DE8989FF")
                        }, 
                        Main = {
                            color("#96B0BAFF")
                        }
                    }), 
                    purchases = v244:switch("Purchases"), 
                    damage_dealt = v244:switch("Damage Dealt")
                };
            end)
        };
        v153.elements.other = v159;
    end
}):struct("context")({
    create = function(v245)
        local v246 = {};
        local l_reference_0 = v245.globals.reference;
        v246.reset = function(v248)
            v248.pitch = nil;
            v248.yaw = nil;
            v248.yaw_offset = nil;
            v248.yaw_base = nil;
            v248.yaw_modifier = nil;
            v248.modifier_offset = nil;
            v248.left_limit = nil;
            v248.right_limit = nil;
            v248.body_yaw = nil;
            v248.body_yaw_options = nil;
            v248.disable_yaw_modifiers = nil;
            v248.body_freestanding = nil;
            v248.freestanding = nil;
            v248.freestand_peek = nil;
            v248.lag_options = nil;
            v248.hs_options = nil;
            v248.avoid_backstab = nil;
            v248.ignore_inverter = false;
        end;
        v246.run = function(v249)
            -- upvalues: l_reference_0 (ref)
            local v250 = v249.pitch or "Disabled";
            l_reference_0.antiaim.angles.pitch:override(v250);
            local v251 = v249.yaw or "Disabled";
            l_reference_0.antiaim.angles.yaw:override(v251);
            local v252 = v249.yaw_offset or 0;
            l_reference_0.antiaim.angles.yaw_add:override(v252);
            local v253 = v249.yaw_base or "Local View";
            l_reference_0.antiaim.angles.yaw_base:override(v253);
            local v254 = v249.yaw_modifier or "Disabled";
            l_reference_0.antiaim.angles.yaw_modifier:override(v254);
            local v255 = v249.modifier_offset or 0;
            l_reference_0.antiaim.angles.modifier_offset:override(v255);
            local v256 = v249.left_limit or 0;
            local v257 = v249.right_limit or 0;
            l_reference_0.antiaim.angles.left_limit:override(v256);
            l_reference_0.antiaim.angles.right_limit:override(v257);
            local v258 = v249.body_yaw or false;
            l_reference_0.antiaim.angles.body_yaw:override(v258);
            local v259 = v249.body_yaw_options or {};
            l_reference_0.antiaim.angles.options:override(v259);
            local v260 = v249.disable_yaw_modifiers or false;
            l_reference_0.antiaim.angles.disable_yaw_modifiers:override(v260);
            local v261 = v249.body_freestanding or false;
            l_reference_0.antiaim.angles.body_freestanding:override(v261);
            local v262 = v249.freestanding or false;
            l_reference_0.antiaim.angles.freestanding:override(v262);
            local v263 = v249.freestand_peek or "Off";
            l_reference_0.antiaim.angles.freestand_peek:override(v263);
            local v264 = v249.lag_options or "On Peek";
            l_reference_0.rage.main.double_tap_lag_options:override(v264);
            local v265 = v249.hs_options or "Favor Fire Rate";
            l_reference_0.rage.main.hide_shots_options:override(v265);
            local v266 = v249.avoid_backstab or true;
            l_reference_0.antiaim.angles.avoid_backstab:override(v266);
        end;
        for _, v268 in pairs(l_reference_0.antiaim.angles) do
            v268:override();
        end;
        return setmetatable({}, {
            __index = v246
        });
    end
}):struct("builder")({
    last_flick = 0, 
    switch_delay = 0, 
    switch = false, 
    current_side = false, 
    current_modifier_slider = 1, 
    current_slider = 1, 
    aqua_bomba = 1, 
    body_ticks = 0, 
    current_body_side = false, 
    last_body_flick = 0, 
    switch_body_delay = 0, 
    init = function(v269)
        local v270 = v269.context:create();
        local function v272(v271)
            -- upvalues: v269 (ref)
            v269.anti_bruteforce:bullet_impact(v271);
        end;
        local function v274(v273)
            -- upvalues: v272 (ref)
            events.bullet_impact(v272, v273:get());
        end;
        v269.menu.elements.angles.options.anti_bruteforce:set_callback(v274, true);
        local function v276(v275)
            -- upvalues: v270 (ref), v269 (ref)
            v270:reset();
            v269:createmove(v275, v270);
            v270:run();
        end;
        events.createmove(v276);
    end, 
    current_state = function(v277, v278, v279)
        if not v279 then
            v279 = false;
        end;
        local v280 = v278:get_anim_state();
        if v280 == nil then
            return;
        else
            local l_m_flDuckAmount_0 = v278.m_flDuckAmount;
            local v282 = v278.m_vecVelocity:length2d();
            local v283 = v280.on_ground and not v280.landed_on_ground_this_frame;
            local v284 = v277.menu.elements.angles.hotkeys.freestanding:get();
            local v285 = v277.manual_yaw:think();
            local v286 = v277.safe_head:think(v283, l_m_flDuckAmount_0);
            local v287 = v278.m_iTeamNum == 2 and "T" or "CT";
            if v285 and v277.menu.elements.angles.builder.Manuals[v287].allow_state:get() then
                return "Manuals";
            elseif v284 and v277.menu.elements.angles.builder.Freestanding[v287].allow_state:get() and not v279 then
                return "Freestanding";
            elseif v286 and v277.menu.elements.angles.builder["Safe Head"][v287].allow_state:get() then
                return "Safe Head";
            else
                if v283 then
                    if v277.globals.reference.antiaim.misc.slow_walk:get() and v277.menu.elements.angles.builder.Slowing[v287].allow_state:get() then
                        return "Slowing";
                    elseif v282 < 5 then
                        if l_m_flDuckAmount_0 > 0 and v277.menu.elements.angles.builder.Crouching[v287].allow_state:get() then
                            return "Sneaking";
                        elseif l_m_flDuckAmount_0 <= 0 and v277.menu.elements.angles.builder.Standing[v287].allow_state:get() then
                            return "Standing";
                        end;
                    elseif l_m_flDuckAmount_0 > 0 and v277.menu.elements.angles.builder.Sneaking[v287].allow_state:get() then
                        return "Sneaking";
                    elseif l_m_flDuckAmount_0 <= 0 and v277.menu.elements.angles.builder.Running[v287].allow_state:get() then
                        return "Running";
                    end;
                end;
                if l_m_flDuckAmount_0 > 0 and v277.menu.elements.angles.builder["Air Crouching"][v287].allow_state:get() then
                    return "Air Crouching";
                elseif l_m_flDuckAmount_0 <= 0 and v277.menu.elements.angles.builder.Air[v287].allow_state:get() then
                    return "Air";
                else
                    return;
                end;
            end;
        end;
    end, 
    flip_side = function(v288, v289)
        if v288.switch_delay - v288.last_flick >= v289 / 1.95 then
            v288.current_side = not v288.current_side;
            v288.last_flick = v288.switch_delay;
        end;
    end, 
    flip_body = function(v290, v291)
        if v291 <= v290.switch_body_delay - v290.last_body_flick then
            v290.current_body_side = not v290.current_body_side;
            v290.last_body_flick = v290.switch_body_delay;
        end;
    end, 
    exploit = function(v292, v293, v294, v295)
        if v293.choked_commands == 0 then
            v292.aqua_bomba = v292.aqua_bomba + 1;
            if v292.aqua_bomba >= 7 then
                v292.aqua_bomba = 1;
            end;
        end;
        return ({
            [1] = -v294, 
            [2] = -v294 / 2, 
            [3] = -v294 / 3, 
            [4] = v294 / 3, 
            [5] = v294 / 2, 
            [6] = v294
        })[v295];
    end, 
    yaw = function(v296, v297, v298, v299, v300)
        local v301 = v299.yaw:get();
        local v302 = v299.yaw_offset:get();
        local v303 = v299.left_yaw:get();
        local v304 = v299.right_yaw:get();
        if v299.left_yaw.randomize:get() then
            v303 = utils.random_int(v299.left_yaw:get(), v299.left_yaw.optional_yaw:get());
        end;
        if v299.right_yaw.randomize:get() then
            v304 = utils.random_int(v299.right_yaw:get(), v299.right_yaw.optional_yaw:get());
        end;
        local v305 = v299.delay_method:get();
        local v306 = v299.delay_default:get();
        local v307 = v299.delay_random_min:get();
        local v308 = v299.delay_random_max:get();
        local v309 = v299.delay_custom_sliders:get();
        local v310 = v299["delay_" .. math.random(1, v309)]:get();
        v310 = math.max(v310, 1);
        if v301 == "Left / Right" then
            if v299.apply_delay:get() then
                if v297.choked_commands == 0 then
                    v296.switch_delay = v296.switch_delay + 1;
                    if v305 == "Default" then
                        v296:flip_side(v306);
                    elseif v305 == "Random" then
                        v296:flip_side((math.random(v307, v308)));
                    elseif v305 == "Ways" then
                        v296:flip_side(v310);
                    end;
                end;
                rage.antiaim:inverter(v296.current_side);
                local v311;
                if not v296.current_side or not v303 then
                    v311 = v304;
                else
                    v311 = v303;
                end;
                v298.yaw_offset = v311;
            else
                local v312;
                if v300.m_flPoseParameter[11] * 120 - 60 <= 0 or not v303 then
                    v312 = v304;
                else
                    v312 = v303;
                end;
                v298.yaw_offset = v312;
            end;
        else
            v298.yaw_offset = v302;
        end;
    end, 
    modifier = function(v313, v314, v315, v316)
        local v317 = v316.yaw_modifier:get();
        local v318 = v316.randomize_mode:get();
        local v319 = v316.randomize_min:get();
        local v320 = v316.randomize_max:get();
        local v321 = v316.randomize_custom_sliders:get();
        v315.yaw_modifier = v317 == "Bobrinho" and "3-Way" or v317;
        if v316.randomize_modifier:get() then
            if v318 == "Ways" then
                local v322 = v313:exploit(v314, v316["randomize_" .. math.random(1, v321)]:get(), v313.aqua_bomba);
                v315.modifier_offset = v317 == "Bobrinho" and v322 or v316["randomize_" .. math.random(1, v321)]:get();
            else
                local v323 = math.random(v319, v320);
                local v324 = v313:exploit(v314, v323, v313.aqua_bomba);
                v315.modifier_offset = v317 == "Bobrinho" and v324 or v323;
            end;
        else
            local v325 = v313:exploit(v314, v316.modifier_offset:get(), v313.aqua_bomba);
            v315.modifier_offset = v317 == "Bobrinho" and v325 or v316.modifier_offset:get();
        end;
    end, 
    body = function(v326, v327, v328, v329)
        local v330 = v329.body_yaw:get();
        local v331 = v329.left_limit:get();
        local v332 = v329.right_limit:get();
        local v333 = v329.limit_mode:get();
        local v334 = v329.mode:get();
        local v335 = v329.mode_ticks:get();
        local v336 = v329.mode_random:get();
        if v334 == "Ticks" and not v326.globals.reference.antiaim.misc.fake_duck:get() then
            if globals.tickcount % v335 == 0 then
                v326.switch = not v326.switch;
                v326.body_ticks = 0;
            end;
            if not v326.switch then
                v326.body_ticks = v326.body_ticks + 1;
            end;
            if v326.body_ticks >= utils.random_int(2, 6) then
                v326.switch = true;
                v326.body_ticks = 0;
            end;
            local v337 = utils.random_int(3, 6);
            v337 = (not (v337 ~= 1) or v337 == 2) and 9 or v337 + 1;
            v330 = v326.switch;
        elseif v334 == "Random" and not v326.globals.reference.antiaim.misc.fake_duck:get() then
            v330 = globals.tickcount % math.random(v336) == 1;
        end;
        v328.body_yaw = v330;
        v328.body_yaw_options = v329.body_jitter:get() and "Jitter" or "";
        if not v329.body_jitter:get() and not v329.apply_delay:get() then
            rage.antiaim:inverter(v329.inverter:get());
        end;
        if v333 == "Switch" then
            if v327.choked_commands == 0 then
                v326.switch_body_delay = v326.switch_body_delay + 1;
                v326:flip_body(v329.limit_speed:get());
            end;
            v331 = v326.current_body_side and v329.from_limit:get() or v329.to_limit:get();
            v332 = v326.current_body_side and v329.from_limit:get() or v329.to_limit:get();
        elseif v333 == "Random" then
            local v338 = math.random(v329.from_limit:get(), v329.to_limit:get());
            v331 = v338;
            v332 = v338;
        end;
        v328.left_limit = v331;
        v328.right_limit = v332;
    end, 
    createmove = function(v339, v340, v341)
        local v342 = entity.get_local_player();
        if v342 == nil or not v342:is_alive() then
            return;
        else
            local l_m_iTeamNum_0 = v342.m_iTeamNum;
            local v344 = v339:current_state(v342);
            if l_m_iTeamNum_0 < 2 then
                return;
            else
                local v345 = v339.menu.elements.angles.builder[v344][l_m_iTeamNum_0 == 2 and "T" or "CT"];
                v341.pitch = "Down";
                v341.yaw = "Backward";
                v341.yaw_base = "At Target";
                if v344 ~= "Manuals" then
                    v339:yaw(v340, v341, v345, v342);
                end;
                v339:modifier(v340, v341, v345);
                v339:body(v340, v341, v345);
                v339.warmup_aa:createmove(v340, v341);
                if not v339.warmup_aa:think() then
                    v339.break_lc:createmove(v342, v340, v341, v345);
                    v339.freestanding:createmove(v341, v342);
                    v339.manual_yaw:createmove(v341);
                    v339.anti_bruteforce:createmove(v340, v341, v342);
                end;
                return;
            end;
        end;
    end
}):struct("anti_bruteforce")({
    stage = 0, 
    offset = 0, 
    time = 0, 
    tickcount = 0, 
    reset = function(v346)
        v346.time = -1;
        v346.offset = 0;
        v346.stage = 0;
    end, 
    think = function(v347, v348)
        if not v347.menu.elements.angles.options.anti_bruteforce:get() then
            return false;
        else
            local v349 = v347.builder:current_state(v348);
            if not v347.menu.elements.angles.options.anti_bruteforce.states:get(v349) then
                return false;
            elseif v347.time - globals.realtime <= 0 then
                return false;
            else
                return true;
            end;
        end;
    end, 
    bullet_impact = function(v350, v351)
        local v352 = entity.get_local_player();
        if v352 == nil or not v352:is_alive() then
            return;
        else
            local v353 = entity.get(v351.userid, true);
            if v353 == nil or not v353:is_alive() or not v353:is_enemy() then
                return;
            else
                local l_tickcount_0 = globals.tickcount;
                if l_tickcount_0 == v350.tickcount then
                    return;
                else
                    local v355 = v352:simulate_movement();
                    local v356 = v353:get_eye_position();
                    if v355.origin:closest_ray_point(v356, vector(v351.x, v351.y, v351.z)):dist(v355.origin) > 45 then
                        return;
                    else
                        v350.tickcount = l_tickcount_0;
                        v350.time = globals.realtime + v350.menu.elements.angles.options.anti_bruteforce.timeout:get();
                        v350.stage = v350.stage >= 10 and 0 or v350.stage + 1;
                        local v357 = v350.menu.elements.angles.options.anti_bruteforce.mode:get();
                        local v358 = v352.m_flPoseParameter[11] * 120 - 60 > 0;
                        local l_stage_0 = v350.stage;
                        if v357 == "Increase" then
                            v350.offset = math.random(5, 15);
                        elseif v357 == "Decrease" then
                            v350.offset = math.random(-15, 5);
                        else
                            v350.offset = l_stage_0 * 2 * (v358 and -1 or 1);
                        end;
                        return;
                    end;
                end;
            end;
        end;
    end, 
    createmove = function(v360, _, v362, v363)
        if not v360:think(v363) then
            return;
        else
            v362.yaw_offset = v362.yaw_offset + v360.offset;
            return;
        end;
    end
}):struct("break_lc")({
    switch_slider = 0, 
    current_slider = 1, 
    think = function(v364, v365)
        local v366 = v365:simulate_movement();
        v366:think(2);
        local v367 = v366.origin + vector(0, 0, v366.view_offset);
        local v368 = false;
        local v369 = entity.get_players(true, true);
        for v370 = 1, #v369 do
            local v371 = v369[v370];
            if v371 ~= nil and v371:is_alive() and not v371:is_dormant() then
                local v372 = v371:get_origin();
                local v373, _ = utils.trace_bullet(v365, v367, v372);
                if v373 > 0 and v373 < 50 then
                    v368 = true;
                    break;
                end;
            end;
        end;
        if v368 and v364.menu.elements.angles.break_lc.disable_on_peek:get() then
            return false;
        else
            local v375 = v364.builder:current_state(v365);
            if not v364.menu.elements.angles.break_lc.state:get(v375) then
                return false;
            else
                local v376 = v365:get_player_weapon();
                if v376 == nil then
                    return false;
                elseif v376:get_weapon_info().weapon_type == 9 then
                    return false;
                else
                    return true;
                end;
            end;
        end;
    end, 
    createmove = function(v377, v378, v379, v380, v381)
        if not v377:think(v378) then
            v380.lag_options = nil;
            v380.hs_options = nil;
            return;
        else
            v380.lag_options = "Always On";
            local v382 = v381.defensive_choke:get();
            local v383 = v381.random_choke:get();
            local v384 = v381.choke_slider:get();
            local v385 = v381.choke_method:get();
            local v386 = v381.choke_from:get();
            local v387 = v381.choke_to:get();
            local v388 = v381.choke_sliders:get();
            local v389 = v381["choke1_" .. v377.current_slider]:get() or 1;
            v389 = math.max(v389, 1);
            if v379.choked_commands == 0 then
                v377.switch_slider = v377.switch_slider + 1;
                if v389 <= v388 then
                    v377.switch_slider = 0;
                    v377.current_slider = v377.current_slider + 1;
                    if v388 < v377.current_slider then
                        v377.current_slider = 1;
                    end;
                end;
            end;
            if v382 == "Custom" then
                if not v383 then
                    v379.force_defensive = v379.command_number % v384 == 0;
                elseif v385 == "Default" then
                    local v390 = math.random(v386, v387);
                    v379.force_defensive = v379.command_number % v390 == 0;
                else
                    v379.force_defensive = v379.command_number % v389 == 0;
                end;
            end;
            v380.hs_options = v377.menu.elements.angles.break_lc.hide_shots:get();
            return;
        end;
    end
}):struct("freestanding")({
    think = function(v391, v392)
        if not v391.menu.elements.angles.hotkeys.freestanding:get() then
            return false;
        else
            local v393 = v391.builder:current_state(v392, true);
            if v391.menu.elements.angles.hotkeys.freestanding.disablers:get(v393) then
                return false;
            else
                return true;
            end;
        end;
    end, 
    createmove = function(v394, v395, v396)
        if v394:think(v396) then
            v395.freestanding = true;
            v395.disable_yaw_modifiers = v394.menu.elements.angles.hotkeys.freestanding.modifiers:get();
            v395.body_freestanding = v394.menu.elements.angles.hotkeys.freestanding.freestanding:get();
        end;
    end
}):struct("manual_yaw")({
    offsets = {
        Left = -90, 
        Right = 90, 
        Forward = 180
    }, 
    think = function(v397)
        local v398 = v397.menu.elements.angles.hotkeys.manual_yaw:get();
        if v398 == "Disabled" then
            return false;
        else
            local v399 = v397.offsets[v398];
            if not v399 then
                return false;
            else
                return true, v399;
            end;
        end;
    end, 
    createmove = function(v400, v401)
        local v402, v403 = v400:think();
        if not v402 then
            return;
        else
            v401.yaw_offset = v403;
            v401.yaw_base = v400.menu.elements.angles.hotkeys.manual_yaw.yaw_base:get();
            local v404 = v400.menu.elements.angles.hotkeys.freestanding.prefer_manual:get();
            if v401.freestanding == true and v404 then
                v401.freestanding = false;
            end;
            return;
        end;
    end
}):struct("safe_head")({
    think = function(v405, v406, v407)
        if not v405.menu.elements.angles.options.safe_head:get() then
            return false;
        else
            local v408 = entity.get_local_player();
            if v408 == nil or not v408:is_alive() then
                return false;
            else
                local v409 = v408:get_player_weapon();
                if v409 == nil then
                    return false;
                else
                    local l_conditions_0 = v405.menu.elements.angles.options.safe_head.conditions;
                    local v411 = entity.get_threat();
                    local v412 = v409:get_classname();
                    local v413 = v412 == "CKnife";
                    local v414 = v412 == "CWeaponTaser";
                    if not v406 and v407 > 0 and l_conditions_0:get(1) then
                        return true;
                    elseif v406 and v407 > 0 and l_conditions_0:get(2) then
                        return true;
                    elseif v414 and l_conditions_0:get(4) then
                        return true;
                    elseif v413 and l_conditions_0:get(4) then
                        return true;
                    else
                        if v411 ~= nil then
                            local v415 = v408:get_origin() - v411:get_origin();
                            if v405.menu.elements.angles.options.safe_head.height:get() <= v415.z and l_conditions_0:get(5) then
                                return true;
                            end;
                        end;
                        return false;
                    end;
                end;
            end;
        end;
    end
}):struct("warmup_aa")({
    offset = 0, 
    think = function(v416)
        if not v416.menu.elements.angles.options.warmup_aa:get() then
            return false;
        else
            local v417 = entity.get_game_rules();
            if not v417 then
                return false;
            else
                local v418 = true;
                for v419 = 1, globals.max_players do
                    local v420 = entity.get(v419);
                    if v420 ~= nil then
                        local v421 = v420:get_resource();
                        if v421.m_bConnected and v421.m_bConnected == true and v420:is_enemy() and v420:is_alive() then
                            v418 = false;
                            break;
                        end;
                    end;
                end;
                if v418 or v417.m_bWarmupPeriod then
                    return true;
                else
                    return false;
                end;
            end;
        end;
    end, 
    createmove = function(v422, v423, v424)
        if not v422:think() then
            return;
        else
            v424.pitch = v422.menu.elements.angles.options.warmup_aa.pitch:get();
            local v425 = v422.menu.elements.angles.options.warmup_aa.yaw:get();
            local v426 = nil;
            local v427 = v422.menu.elements.angles.options.warmup_aa.left_yaw:get();
            local v428 = v422.menu.elements.angles.options.warmup_aa.right_yaw:get();
            local v429 = v422.menu.elements.angles.options.warmup_aa.speed:get();
            local v430 = v422.menu.elements.angles.options.warmup_aa.range:get();
            if v425 == "L&R" then
                v426 = rage.antiaim:inverter() and v427 or v428;
            elseif v425 == "Distortion" then
                v422.offset = v422.offset + globals.frametime * v429;
                v426 = math.sin(v422.offset) * v430;
            elseif v425 == "Spin" then
                if v423.choked_commands == 0 then
                    v422.offset = v422.offset + v429 / 100 * 14;
                end;
                v426 = v422.offset % v430;
            end;
            v424.body_yaw = false;
            v424.yaw_modifier = "Disabled";
            v424.yaw_offset = v426;
            v423.no_choke = true;
            return;
        end;
    end
}):struct("fast_ladder")({
    init = function(v431)
        local function v433(v432)
            -- upvalues: v431 (ref)
            v431:createmove(v432);
        end;
        local function v435(v434)
            -- upvalues: v433 (ref)
            events.createmove(v433, v434:get());
        end;
        v431.menu.elements.misc.movement.fast_ladder:set_callback(v435, true);
    end, 
    createmove = function(_, v437)
        local v438 = entity.get_local_player();
        if v438 == nil or not v438:is_alive() then
            return;
        else
            local v439 = v438:get_player_weapon();
            if v439 == nil then
                return;
            elseif v439:get_weapon_info().weapon_type == 9 and v439.m_fThrowTime ~= nil and v439.m_fThrowTime ~= 0 then
                return;
            elseif v438.m_MoveType ~= 9 then
                return;
            elseif v437.sidemove ~= 0 or v437.forwardmove == 0 then
                return;
            elseif v437.in_use then
                return;
            else
                local l_m_vecLadderNormal_0 = v438.m_vecLadderNormal;
                if l_m_vecLadderNormal_0:normalize() == 0 then
                    return;
                else
                    local l_view_angles_0 = v437.view_angles;
                    local v442 = l_m_vecLadderNormal_0:angles();
                    local v443 = v437.forwardmove > 0;
                    local v444 = math.normalize_yaw(l_view_angles_0.y - v442.y);
                    local v445 = math.abs(v444) <= 45;
                    if v445 then
                        v443 = not v443;
                    end;
                    v437.in_back = v443 and 1 or 0;
                    v437.in_forward = v443 and 0 or 1;
                    local v446;
                    if v445 then
                        v446 = v443 and 1 or 0;
                    else
                        v446 = v443 and 0 or 1;
                    end;
                    v437.in_moveleft = v446;
                    if v445 then
                        v446 = v443 and 0 or 1;
                    else
                        v446 = v443 and 1 or 0;
                    end;
                    v437.in_moveright = v446;
                    v437.view_angles.x = 89;
                    v437.view_angles.y = v442.y + (v445 and 90 or -90);
                    return;
                end;
            end;
        end;
    end
}):struct("no_fall_damage")({
    gravity = cvar.sv_gravity, 
    init = function(v447)
        local function v449(v448)
            -- upvalues: v447 (ref)
            v447:createmove(v448);
        end;
        local function v451(v450)
            -- upvalues: v449 (ref)
            events.createmove(v449, v450:get());
        end;
        v447.menu.elements.misc.movement.no_fall_damage:set_callback(v451, true);
    end, 
    will_hit_ground = function(_, v453, v454, v455)
        local l_m_vecMins_0 = v453.m_vecMins;
        local l_m_vecMaxs_0 = v453.m_vecMaxs;
        l_m_vecMaxs_0.z = 54;
        local v458 = utils.trace_hull(v454, v454 - vector(0, 0, v455), l_m_vecMins_0, l_m_vecMaxs_0, v453, 1);
        if v458.fraction < 1 and not v458.start_solid and not v458.all_solid and v458.plane.normal.z >= 0.7 then
            return true, v458;
        else
            return false;
        end;
    end, 
    is_fatal_fall = function(_, v460, v461)
        local l_tickinterval_0 = globals.tickinterval;
        local v463 = cvar.sv_gravity:float() * l_tickinterval_0 * 0.5;
        local l_v460_0 = v460;
        local l_v461_0 = v461;
        while l_v460_0 > 11 do
            l_v461_0 = l_v461_0 - v463;
            l_v460_0 = l_v460_0 + l_tickinterval_0 * l_v461_0;
        end;
        return l_v461_0 <= -580 and l_v460_0 >= 9;
    end, 
    createmove = function(v466, v467)
        local v468 = entity.get_local_player();
        if v468 == nil or not v468:is_alive() then
            return;
        elseif bit.band(v468.m_fFlags, 1) == 1 then
            return;
        else
            local v469 = v468:get_origin():clone();
            if bit.band(v468.m_fFlags, 2) == 0 then
                v469.z = v469.z + 9;
            end;
            local v470, v471 = v466:will_hit_ground(v468, v469, 1000);
            if v470 then
                local v472 = v471.fraction * 1000;
                local l_m_vecVelocity_0 = v468.m_vecVelocity;
                if l_m_vecVelocity_0.z >= 0 or v472 >= 11 then
                    if v466:is_fatal_fall(v472, l_m_vecVelocity_0.z) then
                        v467.in_duck = 1;
                        v467.in_jump = 0;
                    end;
                elseif l_m_vecVelocity_0.z < -580 and v472 > 9 then
                    v467.in_jump = 1;
                    v467.in_duck = 0;
                end;
            end;
            return;
        end;
    end
}):struct("unlock_fakeduck_speed")({
    init = function(v474)
        local function v476(v475)
            -- upvalues: v474 (ref)
            v474:createmove(v475);
        end;
        local function v478(v477)
            -- upvalues: v476 (ref)
            events.createmove(v476, v477:get());
            events.createmove_run(v476, v477:get());
        end;
        v474.menu.elements.misc.movement.fakeduck:set_callback(v478, true);
    end, 
    createmove = function(v479, v480)
        if not v479.globals.reference.antiaim.misc.fake_duck:get() then
            return;
        else
            local l_forwardmove_0 = v480.forwardmove;
            local l_sidemove_0 = v480.sidemove;
            local v483 = vector(l_forwardmove_0, l_sidemove_0):length2d();
            if v483 > 2 then
                local v484 = 450 / v483;
                v480.forwardmove = l_forwardmove_0 * v484;
                v480.sidemove = l_sidemove_0 * v484;
            end;
            return;
        end;
    end
}):struct("freezetime_fakeduck")({
    init = function(v485)
        local function v487(v486)
            -- upvalues: v485 (ref)
            v485:override_view(v486);
        end;
        local function v489(v488)
            -- upvalues: v485 (ref)
            v485:createmove(v488);
        end;
        local function v491(v490)
            -- upvalues: v487 (ref), v489 (ref)
            events.override_view(v487, v490:get());
            events.createmove(v489, v490:get());
        end;
        v485.menu.elements.misc.movement.fakeduck:set_callback(v491, true);
    end, 
    override_view = function(v492, v493)
        if not v492.globals.reference.antiaim.misc.fake_duck:get() then
            return;
        else
            local v494 = entity.get_local_player();
            if v494 == nil or not v494:is_alive() then
                return;
            else
                local v495 = entity.get_game_rules();
                if v495 == nil then
                    return;
                elseif not v495.m_bFreezePeriod then
                    return;
                else
                    local v496 = v494:get_origin();
                    v493.camera.z = v496.z + 64;
                    return;
                end;
            end;
        end;
    end, 
    createmove = function(v497, v498)
        if not v497.globals.reference.antiaim.misc.fake_duck:get() then
            return;
        else
            local v499 = entity.get_game_rules();
            if v499 == nil then
                return;
            elseif not v499.m_bFreezePeriod then
                return;
            else
                v498.in_duck = v498.choked_commands >= 7;
                v498.send_packet = not v498.choked_commands == 14;
                return;
            end;
        end;
    end
}):struct("aspect_ratio")({
    smoothed = 1.33, 
    r_aspectratio = cvar.r_aspectratio, 
    init = function(v500)
        local function v501()
            -- upvalues: v500 (ref)
            v500:shutdown();
        end;
        events.shutdown(v501);
        local function v503(v502)
            -- upvalues: v500 (ref)
            v500:set(v502);
        end;
        v500.menu.elements.visuals.aspect_ratio.v:set_callback(v503, true);
    end, 
    shutdown = function(v504)
        local v505 = tonumber(v504.r_aspectratio:string());
        v504.r_aspectratio:float(v505);
    end, 
    set = function(v506, v507)
        local v508 = v507:get() * 0.01;
        v506.r_aspectratio:float(v508, true);
    end
}):struct("viewmodel")({
    viewmodel_fov = cvar.viewmodel_fov, 
    viewmodel_offset_x = cvar.viewmodel_offset_x, 
    viewmodel_offset_y = cvar.viewmodel_offset_y, 
    viewmodel_offset_z = cvar.viewmodel_offset_z, 
    cl_right_hand = cvar.cl_righthand, 
    init = function(v509)
        local function v510()
            -- upvalues: v509 (ref)
            v509:shutdown();
        end;
        events.shutdown(v510);
        local function v511()
            -- upvalues: v509 (ref)
            v509:render();
        end;
        events.render(v511);
    end, 
    shutdown = function(v512)
        v512.viewmodel_fov:int(tonumber(v512.viewmodel_fov:string()));
        v512.viewmodel_offset_x:int(tonumber(v512.viewmodel_offset_x:string()));
        v512.viewmodel_offset_y:int(tonumber(v512.viewmodel_offset_y:string()));
        v512.viewmodel_offset_z:int(tonumber(v512.viewmodel_offset_z:string()));
        v512.cl_right_hand:int(tonumber(v512.cl_right_hand:string()));
    end, 
    render = function(v513, _, _, _, _)
        local v518 = entity.get_local_player();
        if v518 == nil or not v518:is_alive() then
            return;
        else
            local v519 = v518:get_player_weapon();
            if v519 == nil then
                return;
            else
                local v520 = v519:get_classname() == "CKnife";
                local v521 = v513.menu.elements.visuals.viewmodel.opposite_knife_hand:get() and v520;
                local v522 = v513.menu.elements.visuals.viewmodel.fov:get() * 0.1;
                local v523 = v513.menu.elements.visuals.viewmodel.axis_x:get() * 0.1;
                local v524 = v513.menu.elements.visuals.viewmodel.axis_y:get() * 0.1;
                local v525 = v513.menu.elements.visuals.viewmodel.axis_z:get() * 0.1;
                v513.viewmodel_fov:float(v522, true);
                v513.viewmodel_offset_x:float(v523, true);
                v513.viewmodel_offset_y:float(v524, true);
                v513.viewmodel_offset_z:float(v525, true);
                local v526 = tonumber(v513.cl_right_hand:string()) or 1;
                v513.cl_right_hand:int(bit.bxor(v526, v521 and 1 or 0), true);
                return;
            end;
        end;
    end
}):struct("scope_overlay")({
    scoped = 0, 
    alpha = 0, 
    reference = l_pui_0.find("Visuals", "World", "Main", "Override Zoom", "Scope Overlay"), 
    init = function(v527)
        local function v528()
            -- upvalues: v527 (ref)
            v527:render();
        end;
        events.render(v528);
        local function v529()
            -- upvalues: v527 (ref)
            v527:shutdown();
        end;
        events.shutdown(v529);
    end, 
    shutdown = function(v530)
        v530.reference:override();
    end, 
    render = function(v531)
        -- upvalues: l_easing_0 (ref)
        local v532 = entity.get_local_player();
        if v532 == nil or not v532:is_alive() then
            return;
        else
            local l_m_bIsScoped_0 = v532.m_bIsScoped;
            local v534 = v531.menu.elements.visuals.scope_overlay.fade_in:get() / 10;
            local v535 = v531.menu.elements.visuals.scope_overlay.fade_out:get() / 10;
            local v536 = globals.frametime * v534;
            local v537 = globals.frametime * v535;
            if v534 == 0 then
                v536 = 1;
            end;
            if v535 == 0 then
                v537 = 1;
            end;
            local v538 = l_easing_0.quad_in_out(v531.alpha, 0, 1, 1);
            local l_clamp_0 = math.clamp;
            local l_alpha_0 = v531.alpha;
            local v541;
            if not v531.menu.elements.visuals.scope_overlay:get() or not v536 then
                v541 = -v537;
            else
                v541 = v536;
            end;
            v531.alpha = l_clamp_0(l_alpha_0 + v541, 0, 1);
            l_clamp_0 = l_easing_0.quad_in_out(v531.scoped, 0, 1, 1);
            l_alpha_0 = math.clamp;
            v541 = v531.scoped;
            local v542;
            if not l_m_bIsScoped_0 or not v536 then
                v542 = -v537;
            else
                v542 = v536;
            end;
            v531.scoped = l_alpha_0(v541 + v542, 0, 1);
            l_alpha_0 = v538 * l_clamp_0;
            if l_alpha_0 < 0.1 then
                return;
            else
                v531.reference:override("Remove All");
                v541 = v531.globals.screen_size;
                v542 = v531.menu.elements.visuals.scope_overlay.options:get(1);
                local v543 = v531.menu.elements.visuals.scope_overlay.degree:get();
                local v544 = v541 * 0.5;
                local v545 = v531.menu.elements.visuals.scope_overlay.offset:get() * v541.y * (1 / v541.y);
                local v546 = v531.menu.elements.visuals.scope_overlay.length:get() * v541.y * (1 / v541.y);
                v545 = math.floor(v545);
                v546 = math.floor(v546);
                local v547 = v546 - v545;
                local v548 = v531.menu.elements.visuals.scope_overlay.color:get();
                local v549 = v531.menu.elements.visuals.scope_overlay.color:get("Simple")[1];
                v549:alpha_modulate(v549.a * l_alpha_0);
                local v550 = v531.menu.elements.visuals.scope_overlay.color:get("Double")[1];
                local v551 = v531.menu.elements.visuals.scope_overlay.color:get("Double")[2];
                v550:alpha_modulate(v550.a * l_alpha_0);
                v551:alpha_modulate(v551.a * l_alpha_0);
                if v548 == "Simple" then
                    v550 = v549;
                    v551 = v549;
                end;
                if v542 then
                    render.push_rotation(math.floor(v543));
                end;
                v546 = v546 * l_alpha_0;
                v547 = v547 * l_alpha_0;
                render.gradient(vector(v544.x, v544.y - v545 + 1), vector(v544.x + 1, v544.y - v546), v550, v550, v551, v551);
                render.gradient(vector(v544.x, v544.y + v545), vector(v544.x + 1, v544.y + v546), v550, v550, v551, v551);
                render.gradient(vector(v544.x - v545 + 1, v544.y), vector(v544.x - v545 - v547 + 1, v544.y + 1), v550, v551, v550, v551);
                render.gradient(vector(v544.x + v545, v544.y), vector(v544.x + v545 + v547 + 1, v544.y + 1), v550, v551, v550, v551);
                if v542 then
                    render.pop_rotation();
                end;
                return;
            end;
        end;
    end
}):struct("keep_model_transparency")({
    value = 0, 
    init = function(v552)
        local function v554(v553)
            -- upvalues: v552 (ref)
            return v552:localplayer_transparency(v553);
        end;
        local function v556(v555)
            -- upvalues: v554 (ref)
            events.localplayer_transparency(v554, v555:get());
        end;
        v552.menu.elements.visuals.keep_model_transparency:set_callback(v556, true);
    end, 
    localplayer_transparency = function(v557, v558)
        local v559 = entity.get_local_player();
        if v559 == nil or not v559:is_alive() then
            return;
        else
            local v560 = v559:get_player_weapon();
            if v560 == nil then
                return;
            else
                local v561 = v560:get_weapon_info();
                local v562 = v559.m_bIsScoped or v559.m_bResumeZoom or v561.weapon_type == 9;
                local v563 = 10;
                local v564 = v562 and 59 or v558;
                if v557.value < v564 then
                    v557.value = math.min(v557.value + v563, v564);
                elseif v564 < v557.value then
                    v557.value = math.max(v557.value - v563, v564);
                end;
                return v557.value;
            end;
        end;
    end
}):struct("trashtalk")({
    last_used_entry = "", 
    is_talking = false, 
    phrases = {
        local_death = {
            [1] = "\209\133\209\131\208\185\208\189\209\143, \209\129\208\190\208\177\208\184\209\128\208\176\208\185 \208\188\208\190\208\189\208\176\209\130\208\186\208\184 \208\184 \209\131\209\145\208\177\209\139\208\178\208\176\208\185", 
            [2] = "\208\180\208\190\208\177\209\128\208\181\208\189\209\140\208\186\208\190 :))))", 
            [3] = "goatzilla W", 
            [4] = "ian een gon lie dis new flo is \240\159\148\165. ban", 
            [5] = "hu-huh bih \208\175 \208\191\208\160\208\184\208\157\208\181\208\161\209\131 \208\159\208\190\208\148\208\176\208\160\208\186\208\152 \240\159\152\171", 
            [6] = "say he aint snap \240\159\146\175", 
            [7] = "bih \208\186\209\128\208\184\209\135\208\184\209\130 \208\188\208\189\208\181 stOp", 
            [8] = "[\209\143 \208\151\208\189\208\144\209\142 \209\130\208\190\209\130 FREAK tryna hit \240\159\152\150\240\159\152\171\240\159\152\169", 
            [9] = "\208\190\209\135\208\181\208\189\209\140 \209\133\208\190\208\187\208\190\208\180\208\189\208\190 \209\129 \209\141\209\130\208\184\208\188, \208\190\209\135\208\181\209\128\208\181\208\180\208\189\208\176\209\143 \240\159\146\175\240\159\146\175\240\159\146\175", 
            [10] = "\208\189\208\181 \208\190\209\128\208\184 \209\129\209\131\208\186\208\176!!!", 
            [11] = "\209\133\208\176 \208\186\208\176\209\128\209\130\209\131\208\189", 
            [12] = "\208\177\208\184\209\135 \209\143 hemi \209\143 fuck it up \209\141\209\130\208\190\209\130 chase", 
            [13] = "ahhaha rip", 
            [14] = "yhh boom boom"
        }, 
        player_death = {
            [1] = "gazolina.lc turned me into your worst f**king nightmare.", 
            [2] = "You're not fighting me. You're fighting gazolina's auto-updates.", 
            [3] = "This isn\226\128\153t aim \226\128\148 it\226\128\153s gazolina doing divine intervention.", 
            [4] = "Your death was brought to you by gazolina.lc \226\128\148 now with extra humiliation.", 
            [5] = "gazolina plays. I just press W.", 
            [6] = "Even my AFK has a better K/D on gazolina.", 
            [7] = "You're not losing to a player, you're losing to a god-tier config.", 
            [8] = "Every shot I take is a line of code from gazolina.", 
            [9] = "gazolina.lc made me forget what 'fair' means.", 
            [10] = "My bullets are scripted, your team is scripted out of existence.", 
            [11] = "gazolina doesn\226\128\153t miss. I just enjoy the execution.", 
            [12] = "I don't toggle \226\128\148 I *exist* on gazolina.", 
            [13] = "Your anti-aim is a joke. gazolina's resolver just laughed.", 
            [14] = "My config is worth more than your entire setup.", 
            [15] = "gazolina.lc \226\128\148 where skill issues get exposed in 4K.", 
            [16] = "You peeked? Congrats, now you're a gazolina killfeed stat.", 
            [17] = "I eat legit players for breakfast. Gazolina does the cooking.", 
            [18] = "Bro, gazolina saw your movement and hit 'delete'.", 
            [19] = "You're fighting 0 ping + 0 mercy + gazolina.", 
            [20] = "I don\226\128\153t play with cheats \226\128\148 I pilot a war machine.", 
            [21] = "I pressed one key and gazolina erased your family tree.", 
            [22] = "You\226\128\153re lagging? Nah, gazolina just slowed down time to humiliate you.", 
            [23] = "Your strat got out-read by Lua and outplayed by violence.", 
            [24] = "Even your death cam ragequit after seeing the gazolina logs."
        }
    }, 
    init = function(v565)
        local function v567(v566)
            -- upvalues: v565 (ref)
            v565:player_death(v566);
        end;
        local function v569(v568)
            -- upvalues: v567 (ref)
            events.player_death(v567, v568:get());
        end;
        v565.menu.elements.visuals.trashtalk:set_callback(v569, true);
    end, 
    split = function(_, v571, v572)
        local v573 = {};
        local v574 = string.format("(.-)%s", v572);
        local v575 = 1;
        local v576, v577, v578 = string.find(v571, v574, v575);
        while v576 do
            if v576 ~= 1 or v578 ~= "" then
                table.insert(v573, v578);
            end;
            v575 = v577 + 1;
            local v579, v580, v581 = string.find(v571, v574, v575);
            v578 = v581;
            v577 = v580;
            v576 = v579;
        end;
        if v575 <= #v571 then
            table.insert(v573, v571:sub(v575));
        end;
        return v573;
    end, 
    get_phrase = function(v582, v583)
        local l_v583_0 = v583;
        if not l_v583_0 or #l_v583_0 == 0 then
            return nil;
        else
            local v585 = nil;
            local v586 = 0;
            while v586 < #l_v583_0 do
                local v587 = l_v583_0[utils.random_int(1, #l_v583_0)];
                if v587 ~= v582.last_used_entry then
                    v582.last_used_entry = v587;
                    v585 = v587;
                    break;
                else
                    v586 = v586 + 1;
                end;
            end;
            if v585 then
                return v582:split(v585, " / ");
            else
                return;
            end;
        end;
    end, 
    estimate_delay = function(_, v589)
        return #v589 / 19 * (math.random(90, 120) / 100) + 0.2;
    end, 
    say_phrase = function(v590, v591)
        v590.is_talking = true;
        local v592 = 0;
        for _, v594 in pairs(v591) do
            v592 = v592 + v590:estimate_delay(v594);
            do
                local l_v594_0 = v594;
                utils.execute_after(v592, function()
                    -- upvalues: l_v594_0 (ref)
                    utils.console_exec("say " .. l_v594_0);
                end);
            end;
        end;
        utils.execute_after(v592, function()
            -- upvalues: v590 (ref)
            v590.is_talking = false;
        end);
    end, 
    player_death = function(v596, v597)
        if v596.is_talking then
            return;
        else
            local v598 = entity.get_local_player();
            local v599 = entity.get_game_rules();
            if v599 == nil or v599.m_bWarmupPeriod then
                return;
            else
                local v600 = entity.get(v597.userid, true);
                local v601 = entity.get(v597.attacker, true);
                if not v600 or not v601 then
                    return;
                else
                    local v602 = nil;
                    if v601 == v598 and v600:is_enemy() then
                        v602 = v596.phrases.player_death;
                    elseif v600 == v598 and v601:is_enemy() then
                        v602 = v596.phrases.local_death;
                    end;
                    if not v602 then
                        return;
                    else
                        local v603 = v596:get_phrase(v602);
                        if not v603 then
                            return;
                        else
                            v596:say_phrase(v603);
                            return;
                        end;
                    end;
                end;
            end;
        end;
    end
}):struct("damage_indicator")({
    alpha = 0, 
    reference = l_pui_0.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Min. Damage"), 
    update_dragging = function(v604)
        local l_screen_size_0 = v604.globals.screen_size;
        local v606 = l_screen_size_0.x / 2 + 10;
        local v607 = l_screen_size_0.y / 2 - 5;
        v604.dragging = v604.utils:new_dragging("Damage", vector(v606, v607));
    end, 
    init = function(v608)
        v608:update_dragging();
        local function v609()
            -- upvalues: v608 (ref)
            v608:render();
        end;
        events.render(v609);
    end, 
    get_damage = function(v610)
        -- upvalues: l_pui_0 (ref)
        local v611 = l_pui_0.get_binds();
        local v612 = v610.reference:get();
        local v613 = false;
        for v614 = 1, #v611 do
            local v615 = v611[v614];
            if v615 and v615.name == "Min. Damage" then
                v613 = v615.active;
                v612 = v615.value;
                break;
            end;
        end;
        return v613, v612;
    end, 
    render = function(v616)
        -- upvalues: l_pui_0 (ref), l_easing_0 (ref)
        local v617 = entity.get_local_player();
        if v617 == nil or not v617:is_alive() then
            return;
        else
            local v618 = l_pui_0.get_alpha() == 1 or v616:get_damage();
            local v619 = v616.menu.elements.visuals.damage_indicator:get() and v618;
            local v620 = l_easing_0.quad_in_out(v616.alpha, 0, 1, 1);
            v616.alpha = math.clamp(v616.alpha + (v619 and globals.frametime * 4 or -globals.frametime * 4), 0, 1);
            if v616.alpha <= 0 then
                return;
            else
                local v621 = v616.dragging:get_position();
                local v622 = select(2, v616:get_damage());
                local v623 = render.measure_text(1, "s", v622);
                render.text(1, v621, color(255, v620 * 255), "", v622);
                v616.dragging:update(v623);
                return;
            end;
        end;
    end
}):struct("manual_arrows")({
    right = 0, 
    left = 0, 
    alpha = 0, 
    active = 0, 
    init = function(v624)
        local function v625()
            -- upvalues: v624 (ref)
            v624:render();
        end;
        local function v627(v626)
            -- upvalues: v625 (ref)
            events.render(v625, v626:get());
        end;
        v624.menu.elements.visuals.manual_arrows:set_callback(v627, true);
    end, 
    render = function(v628)
        -- upvalues: l_easing_0 (ref)
        local v629 = entity.get_local_player();
        if v629 == nil or not v629:is_alive() then
            return;
        else
            local v630 = v628.globals.screen_size / 2;
            v630.y = v630.y - 2;
            local v631 = v628.menu.elements.visuals.manual_arrows.mode:get();
            local _, v633 = v628.manual_yaw:think();
            if v631 == "TS" then
                local v634 = rage.antiaim:inverter();
                local v635 = v628.menu.elements.visuals.manual_arrows.color:get("Yaw")[1];
                local v636 = v628.menu.elements.visuals.manual_arrows.color:get("Body")[1];
                local v637 = color(35, 35, 35, 150);
                local v638 = v628.globals.screen_size / 2;
                v638.y = v638.y - 2;
                local v639 = globals.frametime * 4;
                local v640 = l_easing_0.quad_in_out(v628.alpha, 0, 1, 1);
                v628.alpha = math.clamp(v628.alpha + (not (not v628.menu.elements.visuals.manual_arrows:get() or v629.m_bIsScoped) and v639 or -v639), 0, 1);
                v635.a = v635.a * v640;
                v636.a = v636.a * v640;
                v637.a = v637.a * v640;
                if v640 <= 0 then
                    return;
                else
                    local v641 = l_easing_0.quad_in_out(v628.left, 0, 1, 1);
                    v628.left = math.clamp(v628.left + (v633 == -90 and v639 or -v639), 0, 1);
                    local v642 = l_easing_0.quad_in_out(v628.right, 0, 1, 1);
                    v628.right = math.clamp(v628.right + (v633 == 90 and v639 or -v639), 0, 1);
                    local _ = l_easing_0.quad_in_out(v628.active, 0, 1, 1);
                    v628.active = math.clamp(v628.active + (v634 and globals.frametime * 5 or -globals.frametime * 5), 0, 1);
                    local v644 = v637:lerp(v635, v641);
                    local v645 = v637:lerp(v635, v642);
                    render.poly(v644, vector(v638.x - 55, v638.y + 2), vector(v638.x - 42, v638.y - 7), vector(v638.x - 42, v638.y + 11));
                    render.poly(v645, vector(v638.x + 55, v638.y + 2), vector(v638.x + 42, v638.y - 7), vector(v638.x + 42, v638.y + 11));
                    render.rect(vector(v638.x - 40, v638.y - 7), vector(v638.x - 38, v638.y + 11), v636:lerp(v637, v628.active));
                    render.rect(vector(v638.x + 38, v638.y - 7), vector(v638.x + 40, v638.y + 11), v637:lerp(v636, v628.active));
                end;
            else
                local v646 = v628.menu.elements.visuals.manual_arrows.left_letter:get();
                local v647 = v628.menu.elements.visuals.manual_arrows.right_letter:get();
                local v648 = v628.menu.elements.visuals.manual_arrows.forward_letter:get();
                local v649 = ({
                    Small = 2, 
                    Bold = 4, 
                    Console = 3, 
                    Default = 1
                })[v628.menu.elements.visuals.manual_arrows.font:get()];
                local v650 = v628.menu.elements.visuals.manual_arrows.col:get();
                local v651 = v628.menu.elements.visuals.manual_arrows.offset:get();
                if v633 == -90 then
                    render.text(v649, v630 - vector(v651), v650, "c", v646);
                end;
                if v633 == 90 then
                    render.text(v649, v630 + vector(v651), v650, "c", v647);
                end;
                if v633 == 180 then
                    render.text(v649, v630 - vector(0, v651), v650, "c", v648);
                end;
            end;
            return;
        end;
    end
}):struct("animations")({
    anim_overlay = ffi.typeof("\t\t\tstruct {\n\t\t\t\tchar pad0[0x18];\n\t\t\t\tuint32_t sequence;\n\t\t\t\tfloat prev_cycle;\n\t\t\t\tfloat weight;\n\t\t\t\tfloat weight_delta_rate;\n\t\t\t\tfloat playback_rate;\n\t\t\t\tfloat cycle;\n\t\t\t\tvoid* entity;\n\t\t\t\tchar pad1[0x4];\n\t\t\t}\n\t\t"), 
    init = function(v652)
        local function v654(v653)
            -- upvalues: v652 (ref)
            v652:update(v653);
        end;
        local function v655()
            -- upvalues: v652 (ref)
            v652:shutdown();
        end;
        events.post_update_clientside_animation(v654);
        events.shutdown(v655);
    end, 
    get_anim_overlay = function(v656, v657)
        local v658 = v657[0];
        return (ffi.cast(ffi.typeof("$ **", v656.anim_overlay), ffi.cast("char*", v658) + 10640));
    end, 
    shutdown = function(v659)
        v659.globals.reference.antiaim.misc.leg_movement:override();
    end, 
    update = function(v660, v661)
        local v662 = entity.get_local_player();
        if v662 == nil or not v662:is_alive() then
            return;
        elseif v661 ~= v662 then
            return;
        else
            local v663 = v660:get_anim_overlay(v661);
            if v663 == nil then
                return;
            else
                local v664 = v660.menu.elements.misc.animations.leg_breaker:get();
                local l_m_vecVelocity_1 = v661.m_vecVelocity;
                if (not v664 or bit.band(v661.m_fFlags, 1) ~= 1) and l_m_vecVelocity_1:length2d() > 5 then
                    v663[0][12].weight = v660.menu.elements.misc.animations.body_lean:get() / 100;
                end;
                if not v664 then
                    v660.globals.reference.antiaim.misc.leg_movement:override();
                    return;
                else
                    if l_m_vecVelocity_1:length2d() > 5 and bit.band(v661.m_fFlags, 1) == 1 then
                        v663[0][12].weight = utils.random_float(0, 1);
                        v661.m_flPoseParameter[0] = utils.random_float(0, 1);
                        v660.globals.reference.antiaim.misc.leg_movement:override("Sliding");
                    end;
                    return;
                end;
            end;
        end;
    end
}):struct("log_events")({
    id = 0, 
    data = {}, 
    hitboxes = {
        [0] = "generic", 
        [1] = "head", 
        [2] = "chest", 
        [3] = "stomach", 
        [4] = "left arm", 
        [5] = "right arm", 
        [6] = "left leg", 
        [7] = "right leg", 
        [8] = "neck", 
        [9] = "generic", 
        [10] = "gear"
    }, 
    verbs = {
        knife = "Knifed", 
        hegrenade = "Naded", 
        inferno = "Burned"
    }, 
    init = function(v666)
        local function v668(v667)
            -- upvalues: v666 (ref)
            v666:item_purchase(v667);
        end;
        local function v670(v669)
            -- upvalues: v668 (ref)
            events.item_purchase(v668, v669:get());
        end;
        v666.menu.elements.other.log_events.purchases:set_callback(v670, true);
        local function v672(v671)
            -- upvalues: v666 (ref)
            v666:player_hurt(v671);
        end;
        local function v674(v673)
            -- upvalues: v666 (ref)
            v666:aim_fire(v673);
        end;
        local function v676(v675)
            -- upvalues: v666 (ref)
            v666:aim_ack(v675);
        end;
        local function v679(v677)
            -- upvalues: v672 (ref), v674 (ref), v676 (ref)
            local v678 = v677:get();
            events.player_hurt(v672, v678);
            events.aim_fire(v674, v678);
            events.aim_ack(v676, v678);
        end;
        v666.menu.elements.other.log_events.damage_dealt:set_callback(v679, true);
    end, 
    fmt = function(_, v681, v682)
        if type(v681) ~= "string" then
            v681 = tostring(v681);
        end;
        if type(v682) == "userdata" then
            v682 = v682:to_hex();
        end;
        return "\a" .. v682 .. v681 .. "\aDEFAULT";
    end, 
    item_purchase = function(v683, v684)
        local v685 = entity.get(v684.userid, true);
        if v685 == nil or not v685:is_alive() then
            return;
        elseif v685:is_enemy() == false then
            return;
        elseif v684.weapon == "weapon_unknown" then
            return;
        else
            local v686 = v685:get_name();
            local v687 = v683.menu.elements.other.log_events.color:get("Main")[1];
            v683.menu:branded_print(string.format("\aFF4040FF%s\aDEFAULT bought %s", v686, v683:fmt(v684.weapon, v687)));
            return;
        end;
    end, 
    player_hurt = function(v688, v689)
        local v690 = entity.get(v689.attacker, true);
        local v691 = entity.get(v689.userid, true);
        if v690 ~= entity.get_local_player() then
            return;
        else
            local v692 = v691:get_name();
            local v693 = v688.hitboxes[v689.hitgroup] or "gear";
            local v694 = v688.verbs[v689.weapon];
            local v695 = v688.menu.elements.other.log_events.color:get("Main")[1];
            if v694 ~= nil and v693 == "generic" then
                v688.menu:branded_print(string.format("%s %s for %s damage (%s health remaining)", v694, v688:fmt(v692, v695), v688:fmt(v689.dmg_health, v695), v688:fmt(v689.health, v695)));
            end;
            return;
        end;
    end, 
    aim_fire = function(v696, v697)
        local v698 = entity.get_local_player();
        if v698 == nil or not v698:is_alive() then
            return;
        else
            v696.id = v696.id + 1;
            if v696.id > 100 then
                v696.id = 1;
            end;
            v696.data[v696.id] = {
                id = v697.id, 
                target = v697.target, 
                tick = globals.server_tick
            };
            return;
        end;
    end, 
    aim_ack = function(v699, v700)
        local l_server_tick_0 = globals.server_tick;
        for v702, v703 in pairs(v699.data) do
            if math.abs(to_time(l_server_tick_0 - v703.tick)) > 2 then
                v699.data[v702] = nil;
            end;
        end;
        local v704 = nil;
        local l_id_0 = v700.id;
        for _, v707 in pairs(v699.data) do
            if v707.id == l_id_0 then
                v704 = v707;
                break;
            end;
        end;
        if v704 == nil then
            return;
        else
            local l_target_0 = v700.target;
            if l_target_0 == nil then
                return;
            else
                local v709 = l_target_0:get_name();
                if #v709 > 16 then
                    local v710 = v709:sub(0, 16) .. "...";
                    if v710 then
                        v709 = v710;
                    end;
                end;
                local v711 = math.max(globals.server_tick - v704.tick - 1, 0);
                local v712 = v699.hitboxes[v700.hitgroup];
                local v713 = v699.hitboxes[v700.wanted_hitgroup];
                local v714 = v699.menu.elements.other.log_events.color:get("Main")[1];
                local v715 = math.floor(to_time(v700.backtrack) * 1000);
                if v700.state == nil then
                    local v716 = v700.damage ~= v700.wanted_damage and string.format("(%s)", v700.wanted_damage) or "";
                    local v717 = l_target_0:is_dormant() and "Dormant hit" or "Hit";
                    local v718 = v712 ~= v713 and string.format("(%s)", v713) or "";
                    v699.menu:branded_print(string.format("%s %s in the %s%s for %s%s damage (hc: %s%% \194\183 bt: %st [%sms] \194\183 delay: %st)", v717, v699:fmt(v709, v714), v699:fmt(v712, v714), v718, v699:fmt(v700.damage, v714), v716, v699:fmt(v700.hitchance, v714), v699:fmt(v700.backtrack, v714), v699:fmt(v715, v714), v699:fmt(v711, v714)));
                else
                    v699.menu:branded_print(string.format("Missed %s's %s due to %s for %s damage (hc: %s%% \194\183 bt: %st [%sms] \194\183 delay: %st)", v699:fmt(v709, v714), v699:fmt(v713, v714), v699:fmt(v700.state, v714), v699:fmt(v700.wanted_damage, v714), v699:fmt(v700.hitchance, v714), v699:fmt(v700.backtrack, v714), v699:fmt(v715, v714), v699:fmt(v711, v714)));
                end;
                return;
            end;
        end;
    end
}):struct("watermark")({
    update_dragging = function(v719)
        local l_screen_size_1 = v719.globals.screen_size;
        local v721 = l_screen_size_1.x / 2;
        local v722 = l_screen_size_1.y - 30;
        v719.dragging = v719.utils:new_dragging("Watermark", vector(v721, v722));
    end, 
    init = function(v723)
        v723:update_dragging();
        local function v724()
            -- upvalues: v723 (ref)
            v723:render();
        end;
        events.render(v724);
    end, 
    render = function(v725)
        local l_screen_size_2 = v725.globals.screen_size;
        local l_watermark_0 = v725.menu.elements.global.watermark;
        local v728 = nil;
        v728 = l_watermark_0.text:get();
        if v728:gsub(" ", "") == "" then
            v728 = v725.globals.name;
        end;
        local v729 = l_watermark_0.effects:get();
        local v730 = color(255);
        local v731 = globals.realtime * (10 * (l_watermark_0.gradient.speed:get() / 100)) * (2 / l_watermark_0.gradient.amount:get());
        local v732 = nil;
        v732 = {};
        for v733 = 1, l_watermark_0.gradient.amount:get() do
            table.insert(v732, l_watermark_0.gradient["gradient_" .. v733]:get());
        end;
        local v734 = ({
            Small = 2, 
            Large = 1, 
            Bold = 4, 
            Italic = 3
        })[l_watermark_0.font:get()];
        local v735 = render.measure_text(v734, "", v728);
        local v736 = ({
            Left = vector(28, l_screen_size_2.y / 2), 
            Right = vector(l_screen_size_2.x - 28 - v735.x, l_screen_size_2.y / 2), 
            Bottom = vector(l_screen_size_2.x / 2 - v735.x / 2, l_screen_size_2.y - 28), 
            Custom = v725.dragging:get_position()
        })[l_watermark_0.pos:get()];
        if v729 ~= "Disabled" then
            if v729 == "Pulse" then
                local v737 = globals.realtime * 3;
                local v738 = math.sin(v737) * 0.5 + 0.5;
                v730.a = math.floor(255 * v738);
            elseif v729 == "Encoded" then
                local v739 = {};
                local v740 = 1;
                local l_realtime_0 = globals.realtime;
                local v742 = l_realtime_0 % 3;
                local v743 = {
                    [1] = "!", 
                    [2] = "@", 
                    [3] = "#", 
                    [4] = "$", 
                    [5] = "%", 
                    [6] = "^", 
                    [7] = "&", 
                    [8] = "+", 
                    [9] = "="
                };
                if v742 < 1 then
                    local v744 = math.sin(l_realtime_0 * (math.pi / v740)) * 0.5 + 0.5;
                    for v745 in v728.gmatch(v728, ".[\128-\191]*") do
                        if v745:match("%a") then
                            if math.random() < 0.8 then
                                if math.random() < v744 then
                                    v739[#v739 + 1] = v743[math.random(#v743)];
                                else
                                    v739[#v739 + 1] = v745;
                                end;
                            else
                                v739[#v739 + 1] = v745;
                            end;
                        else
                            v739[#v739 + 1] = v745;
                        end;
                    end;
                else
                    v739[#v739 + 1] = v728;
                end;
                v728 = table.concat(v739);
            end;
        end;
        v728 = l_watermark_0.gradient:get() and v725.string:wave(v728, v731, v732) or string.format("\a%s%s", l_watermark_0.custom_color:get():to_hex(), v728);
        render.text(v734, v736, v730, "", v728);
        v725.dragging:update(v735);
    end
}):struct("sidebar")({
    init = function(v746)
        local function v747()
            -- upvalues: v746 (ref)
            v746:render();
        end;
        events.render(v747);
    end, 
    render = function(v748)
        -- upvalues: l_pui_0 (ref)
        if l_pui_0.get_alpha() <= 0 then
            return;
        else
            local l_name_0 = v748.globals.name;
            local v750 = l_pui_0.get_style()["Link Active"];
            local v751 = color();
            local l_realtime_1 = globals.realtime;
            local v753 = v748.string:wave(l_name_0, l_realtime_1, {
                [1] = v750, 
                [2] = v751
            });
            l_pui_0.sidebar(v753, "code-compare");
            return;
        end;
    end
}):struct("cheat_revealer")({
    players = {}, 
    init = function(v754)
        local function v755()
            -- upvalues: v754 (ref)
            v754:net_update_end();
        end;
        local function v756()
            -- upvalues: v754 (ref)
            v754:shutdown();
        end;
        local function v759(v757)
            -- upvalues: v754 (ref), v755 (ref), v756 (ref)
            local v758 = v757:get();
            if v758 == false then
                v754:shutdown();
            end;
            events.net_update_end(v755, v758);
            events.shutdown(v756, v758);
        end;
        v754.menu.elements.misc.shared.cheat_revealer:set_callback(v759, true);
    end, 
    shutdown = function(v760)
        if entity.get_local_player() == nil then
            return;
        else
            entity.get_players(false, true, function(v761)
                -- upvalues: v760 (ref)
                local v762 = v761:get_xuid();
                if v760.players[v762] then
                    v761:set_icon();
                    v760.players[v762] = nil;
                end;
            end);
            return;
        end;
    end, 
    net_update_end = function(v763)
        -- upvalues: l_listener_0 (ref)
        local v764 = {};
        entity.get_players(false, true, function(v765)
            -- upvalues: l_listener_0 (ref), v764 (ref), v763 (ref)
            local v766 = v765:get_xuid();
            local v767 = l_listener_0.get_software(v765);
            v764[v766] = v765;
            if not v767 and v763.players[v766] then
                v763.players[v766] = nil;
                v765:set_icon();
            end;
            if v767 then
                local v768 = l_listener_0.get_icon(v767.signature);
                if v768 then
                    v763.players[v766] = v767;
                    v765:set_icon(v768);
                end;
            end;
        end);
        for v769 in pairs(v763.players) do
            if v764[v769] == nil then
                v763.players[v769] = nil;
            end;
        end;
    end
}):struct("animated_zoom")({
    fov = 120, 
    lerp = function(_, v771, v772, v773)
        return (v772 - v771) * v773 + v771;
    end, 
    init = function(v774)
        local function v776(v775)
            -- upvalues: v774 (ref)
            v774:override_view(v775);
        end;
        local function v778(v777)
            -- upvalues: v776 (ref)
            events.override_view(v776, v777:get());
        end;
        v774.menu.elements.visuals.animated_zoom:set_callback(v778, true);
    end, 
    override_view = function(v779, v780)
        if entity.get_local_player() == nil then
            return;
        else
            local v781 = v779.menu.elements.visuals.animated_zoom.clock:get();
            local v782 = 0.001;
            local v783 = v782 + (0.1 - v782) * (v781 / 100);
            if v781 == 100 then
                v783 = 1;
            end;
            v779.fov = v779:lerp(v779.fov, v780.fov, v783);
            v780.fov = v779.fov;
            return;
        end;
    end
}):struct("extended_ping")({
    sv_maxunlag = cvar.sv_maxunlag, 
    init = function(v784)
        local _ = function(_)
            -- upvalues: v784 (ref)
            v784:override();
        end;
        local function v788(v787)
            -- upvalues: v784 (ref)
            if v787:get() == false then
                v784.sv_maxunlag:float(0.1);
                return;
            else
                v784.sv_maxunlag:float(1, true);
                return;
            end;
        end;
        v784.menu.elements.visuals.extended_ping:set_callback(v788, true);
    end
}):struct("hit_marker")({
    realtime = 0, 
    init = function(v789)
        local function v791(v790)
            -- upvalues: v789 (ref)
            v789:player_hurt(v790);
        end;
        local function v793(_)
            -- upvalues: v789 (ref)
            v789:render();
        end;
        local function v796(v794)
            -- upvalues: v791 (ref), v793 (ref)
            local v795 = v794:get();
            events.player_hurt(v791, v795);
            events.render_ingame(v793, v795);
        end;
        v789.menu.elements.visuals.hit_marker:set_callback(v796, true);
    end, 
    ease_out_cubic = function(_, v798, v799, v800, v801)
        v798 = v798 / v801 - 1;
        return v800 * (math.pow(v798, 3) + 1) + v799;
    end, 
    player_hurt = function(v802, v803)
        local v804 = entity.get_local_player();
        if v804 == nil or not v804:is_alive() then
            return;
        else
            local v805 = entity.get(v803.userid, true);
            local v806 = entity.get(v803.attacker, true);
            if v806 == v804 and v805 ~= v806 then
                v802.realtime = globals.realtime;
            end;
            return;
        end;
    end, 
    line = function(_, v808, v809, v810)
        local v811 = color(0, v810.a * 0.5);
        local v812 = v809 * 2;
        local v813, v814 = v808:unpack();
        local v815 = v809 * 2;
        local v816 = vector(v813, v814);
        local v817 = vector(v809, v815);
        local v818 = vector(v812, v815);
        render.line(v816 - v818 - 1, v816 - v817 + 1, v811);
        render.line(v816 - v818 - 1 + vector(0, v815 * 2 + 2), v816 - v817 + 1 + vector(0, v809 * 2), v811);
        render.line(v816 + v818 + 1 - vector(v815 * 2 + 2, 0), v816 + v817 + 1 - vector(v809 * 2, 0), v811);
        render.line(v816 + v818 + 1, v816 + v817 + 1, v811);
        render.line(vector(v813 - v815, v814 - v815), vector(v813 - v809, v814 - v809), v810);
        render.line(vector(v813 - v815, v814 + v815), vector(v813 - v809, v814 + v809), v810);
        render.line(vector(v813 + v815, v814 - v815), vector(v813 + v809, v814 - v809), v810);
        render.line(vector(v813 + v815, v814 + v815), vector(v813 + v809, v814 + v809), v810);
    end, 
    render = function(v819)
        local v820 = globals.realtime - v819.realtime;
        if v820 >= 0.4 then
            return;
        else
            local v821 = v819:ease_out_cubic(1 - math.clamp(v820 * 2.5, 0, 1), 0, 1, 1);
            local v822 = v819.globals.screen_size / 2;
            local v823 = 5;
            local v824 = color(255);
            v824.a = v824.a * v821;
            v819:line(v822, v823, v824);
            return;
        end;
    end
});
v825.menu:init();
v825.builder:init();
v825.fast_ladder:init();
v825.no_fall_damage:init();
v825.unlock_fakeduck_speed:init();
v825.freezetime_fakeduck:init();
v825.aspect_ratio:init();
v825.viewmodel:init();
v825.scope_overlay:init();
v825.keep_model_transparency:init();
v825.damage_indicator:init();
v825.trashtalk:init();
v825.manual_arrows:init();
v825.animations:init();
v825.log_events:init();
v825.hit_marker:init();
v825.watermark:init();
v825.sidebar:init();
v825.cheat_revealer:init();
v825.extended_ping:init();
v825.animated_zoom:init();
local function v826()
    -- upvalues: v825 (ref)
    v825.menu:save_database();
end;
events.shutdown(v826);
events.config_state(v826);