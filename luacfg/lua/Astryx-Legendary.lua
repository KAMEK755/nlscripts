local result

do
	local ok

	ok, result = pcall(require, "neverlose/gradient")

	if not ok then
		print_raw("gradient load failed: " .. tostring(result))
		result = nil
	end
end

local base64, pui, clipboard, t1, n1, n2, u11, s1, n3, n5, n6, n7, v18, v21, t6, v27, t7, s3, n9, n10, u37, v41, v43, t10, v46, n11, n12, t11, n13, n14, u53, n15, n16, v58, v60, v64, t15, n22, v69, v70, v71, u73, v75, t18, v79, u80, u81, v82, v83, n23, v87, v90, v91, v93, u94, v95, v97, u120, v123, v124, v125, v127, v128, v130, v131, v134, v138, v139, v140, v141, v142, v143, v144, v145, n24, u147, v152, t29, v156, u157, t30, v159, v160, v161, v162, v163, v164, v165, v166, v167, v168, v169, v170

do
	local n4, t3, t4, v38, v39, t9, v42, v56, v59, v61, v72, v76, v84, v88, v89, t19, v96, v98, t20, t21, v101, t22, v103, v116, v117, v118, v119, v121, v122

	do
		local t2, t8, n8

		do
			local v7

			do
				local function v3(p1, p2, p3)
					-- upvalues: result (ref)
					if result and result.text_animate then
						local ok, result2 = pcall(function()
							-- upvalues: result (ref), p1 (copy), p2 (copy), p3 (copy)
							return result.text_animate(p1, p2, p3)
						end)

						if not ok then
							print_raw("gradient anim failed: " .. tostring(result2))
						end

						return result2
					end

					return nil
				end

				require("neverlose/anti_aim")
				base64 = require("neverlose/base64")
				pui = require("neverlose/pui")
				clipboard = require("neverlose/clipboard")
				require("neverlose/bomb")
				ffi.cdef(
				" \ntypedef struct { \n    char pad_0000[20];\n    int m_nOrder;\n    int m_nSequence; \n    float m_flPrevCycle; \n    float m_flWeight; \n    float m_flWeightDeltaRate; \n    float m_flPlaybackRate; \n    float m_flCycle; \n    void *m_pOwner; \n    char pad_0038[4];\n    } animstate_layer_t;\n")
				ffi.typeof("uintptr_t**")
				v7 = utils.get_vfunc("client.dll", "VClientEntityList003", 3, "void*(__thiscall*)(void*, int)")
				t1 = {
					min_damage = {
						global = ui.find("Aimbot", "Ragebot", "Selection", "Global", "Min. Damage"),
						pistols = ui.find("Aimbot", "Ragebot", "Selection", "Pistols", "Min. Damage"),
						autosnipers = ui.find("Aimbot", "Ragebot", "Selection", "AutoSnipers", "Min. Damage"),
						awpnaxyi = ui.find("Aimbot", "Ragebot", "Selection", "AWP", "Min. Damage"),
						scout = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Min. Damage"),
						deagle = ui.find("Aimbot", "Ragebot", "Selection", "Desert Eagle", "Min. Damage"),
						revik = ui.find("Aimbot", "Ragebot", "Selection", "R8 Revolver", "Min. Damage"),
						taser = ui.find("Aimbot", "Ragebot", "Selection", "Taser", "Min. Damage"),
						prsnipers = ui.find("Aimbot", "Ragebot", "Selection", "Snipers", "Min. Damage"),
						rifles = ui.find("Aimbot", "Ragebot", "Selection", "Rifles", "Min. Damage"),
						smgs = ui.find("Aimbot", "Ragebot", "Selection", "SMGs", "Min. Damage"),
						shotguns = ui.find("Aimbot", "Ragebot", "Selection", "Shotguns", "Min. Damage"),
						machiguns = ui.find("Aimbot", "Ragebot", "Selection", "Machineguns", "Min. Damage"),
						vityaAK47 = ui.find("Aimbot", "Ragebot", "Selection", "AK-47", "Min. Damage"),
						m4ma1 = ui.find("Aimbot", "Ragebot", "Selection", "M4A1/M4A4", "Min. Damage"),
						AUG = ui.find("Aimbot", "Ragebot", "Selection", "AUG/SG 553", "Min. Damage")
					},
					hitchance = {
						global = ui.find("Aimbot", "Ragebot", "Selection", "Global", "Hit Chance"),
						pistols = ui.find("Aimbot", "Ragebot", "Selection", "Pistols", "Hit Chance"),
						autosnipers = ui.find("Aimbot", "Ragebot", "Selection", "AutoSnipers", "Hit Chance"),
						awp = ui.find("Aimbot", "Ragebot", "Selection", "AWP", "Hit Chance"),
						scout = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Hit Chance"),
						deagle = ui.find("Aimbot", "Ragebot", "Selection", "Desert Eagle", "Hit Chance"),
						revolver = ui.find("Aimbot", "Ragebot", "Selection", "R8 Revolver", "Hit Chance"),
						rifles = ui.find("Aimbot", "Ragebot", "Selection", "Rifles", "Hit Chance"),
						smgs = ui.find("Aimbot", "Ragebot", "Selection", "SMGs", "Hit Chance"),
						shotguns = ui.find("Aimbot", "Ragebot", "Selection", "Shotguns", "Hit Chance"),
						machineguns = ui.find("Aimbot", "Ragebot", "Selection", "Machineguns", "Hit Chance")
					},
					multipoints = {
						global = ui.find("Aimbot", "Ragebot", "Selection", "Global", "Multipoint"),
						pistols = ui.find("Aimbot", "Ragebot", "Selection", "Pistols", "Multipoint"),
						autosnipers = ui.find("Aimbot", "Ragebot", "Selection", "AutoSnipers", "Multipoint"),
						awpblya = ui.find("Aimbot", "Ragebot", "Selection", "AWP", "Multipoint"),
						scout = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Multipoint"),
						deagle = ui.find("Aimbot", "Ragebot", "Selection", "Desert Eagle", "Multipoint"),
						revik = ui.find("Aimbot", "Ragebot", "Selection", "R8 Revolver", "Multipoint"),
						taser = ui.find("Aimbot", "Ragebot", "Selection", "Taser", "Multipoint"),
						prsnipers = ui.find("Aimbot", "Ragebot", "Selection", "Snipers", "Multipoint"),
						rifles = ui.find("Aimbot", "Ragebot", "Selection", "Rifles", "Multipoint"),
						smgs = ui.find("Aimbot", "Ragebot", "Selection", "SMGs", "Multipoint"),
						shotguns = ui.find("Aimbot", "Ragebot", "Selection", "Shotguns", "Multipoint"),
						machiguns = ui.find("Aimbot", "Ragebot", "Selection", "Machineguns", "Multipoint"),
						vityaAK47 = ui.find("Aimbot", "Ragebot", "Selection", "AK-47", "Multipoint"),
						m4ma1 = ui.find("Aimbot", "Ragebot", "Selection", "M4A1/M4A4", "Multipoint"),
						AUG = ui.find("Aimbot", "Ragebot", "Selection", "AUG/SG 553", "Multipoint")
					},
					hitboxes = {
						global = ui.find("Aimbot", "Ragebot", "Selection", "Global", "Hitboxes"),
						pistols = ui.find("Aimbot", "Ragebot", "Selection", "Pistols", "Hitboxes"),
						autosnipers = ui.find("Aimbot", "Ragebot", "Selection", "AutoSnipers", "Hitboxes"),
						awpblya = ui.find("Aimbot", "Ragebot", "Selection", "AWP", "Hitboxes"),
						scout = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Hitboxes"),
						deagle = ui.find("Aimbot", "Ragebot", "Selection", "Desert Eagle", "Hitboxes"),
						revik = ui.find("Aimbot", "Ragebot", "Selection", "R8 Revolver", "Hitboxes"),
						taser = ui.find("Aimbot", "Ragebot", "Selection", "Taser", "Hitboxes"),
						prsnipers = ui.find("Aimbot", "Ragebot", "Selection", "Snipers", "Hitboxes"),
						rifles = ui.find("Aimbot", "Ragebot", "Selection", "Rifles", "Hitboxes"),
						smgs = ui.find("Aimbot", "Ragebot", "Selection", "SMGs", "Hitboxes"),
						shotguns = ui.find("Aimbot", "Ragebot", "Selection", "Shotguns", "Hitboxes"),
						machiguns = ui.find("Aimbot", "Ragebot", "Selection", "Machineguns", "Hitboxes"),
						vityaAK47 = ui.find("Aimbot", "Ragebot", "Selection", "AK-47", "Hitboxes"),
						m4ma1 = ui.find("Aimbot", "Ragebot", "Selection", "M4A1/M4A4", "Hitboxes"),
						AUG = ui.find("Aimbot", "Ragebot", "Selection", "AUG/SG 553", "Hitboxes")
					},
					body_aim = {
						global = ui.find("Aimbot", "Ragebot", "Safety", "Global", "Body Aim"),
						pistols = ui.find("Aimbot", "Ragebot", "Safety", "Pistols", "Body Aim"),
						autosnipers = ui.find("Aimbot", "Ragebot", "Safety", "AutoSnipers", "Body Aim"),
						awpblya = ui.find("Aimbot", "Ragebot", "Safety", "AWP", "Body Aim"),
						scout = ui.find("Aimbot", "Ragebot", "Safety", "SSG-08", "Body Aim"),
						deagle = ui.find("Aimbot", "Ragebot", "Safety", "Desert Eagle", "Body Aim"),
						revik = ui.find("Aimbot", "Ragebot", "Safety", "R8 Revolver", "Body Aim"),
						taser = ui.find("Aimbot", "Ragebot", "Safety", "Taser", "Body Aim"),
						prsnipers = ui.find("Aimbot", "Ragebot", "Safety", "Snipers", "Body Aim"),
						rifles = ui.find("Aimbot", "Ragebot", "Safety", "Rifles", "Body Aim"),
						smgs = ui.find("Aimbot", "Ragebot", "Safety", "SMGs", "Body Aim"),
						shotguns = ui.find("Aimbot", "Ragebot", "Safety", "Shotguns", "Body Aim"),
						machiguns = ui.find("Aimbot", "Ragebot", "Safety", "Machineguns", "Body Aim"),
						vityaAK47 = ui.find("Aimbot", "Ragebot", "Safety", "AK-47", "Body Aim"),
						m4ma1 = ui.find("Aimbot", "Ragebot", "Safety", "M4A1/M4A4", "Body Aim"),
						AUG = ui.find("Aimbot", "Ragebot", "Safety", "AUG/SG 553", "Body Aim")
					},
					force_safe_point = {
						global = ui.find("Aimbot", "Ragebot", "Safety", "Global", "Safe Points"),
						pistols = ui.find("Aimbot", "Ragebot", "Safety", "Pistols", "Safe Points"),
						autosnipers = ui.find("Aimbot", "Ragebot", "Safety", "AutoSnipers", "Safe Points"),
						awpblya = ui.find("Aimbot", "Ragebot", "Safety", "AWP", "Safe Points"),
						scout = ui.find("Aimbot", "Ragebot", "Safety", "SSG-08", "Safe Points"),
						deagle = ui.find("Aimbot", "Ragebot", "Safety", "Desert Eagle", "Safe Points"),
						revik = ui.find("Aimbot", "Ragebot", "Safety", "R8 Revolver", "Safe Points"),
						taser = ui.find("Aimbot", "Ragebot", "Safety", "Taser", "Safe Points"),
						prsnipers = ui.find("Aimbot", "Ragebot", "Safety", "Snipers", "Safe Points"),
						rifles = ui.find("Aimbot", "Ragebot", "Safety", "Rifles", "Safe Points"),
						smgs = ui.find("Aimbot", "Ragebot", "Safety", "SMGs", "Safe Points"),
						shotguns = ui.find("Aimbot", "Ragebot", "Safety", "Shotguns", "Safe Points"),
						machiguns = ui.find("Aimbot", "Ragebot", "Safety", "Machineguns", "Safe Points"),
						vityaAK47 = ui.find("Aimbot", "Ragebot", "Safety", "AK-47", "Safe Points"),
						m4ma1 = ui.find("Aimbot", "Ragebot", "Safety", "M4A1/M4A4", "Safe Points"),
						AUG = ui.find("Aimbot", "Ragebot", "Safety", "AUG/SG 553", "Safe Points")
					},
					dormant = ui.find("Aimbot", "Ragebot", "Main", "Enabled", "Dormant Aimbot"),
					hideshots = ui.find("Aimbot", "Ragebot", "Main", "Hide Shots"),
					unlock_hidden = ui.find("Miscellaneous", "Main", "Other", "Unlock Hidden Cvars"),
					scope_overlay = ui.find("Visuals", "World", "Main", "Override Zoom", "Scope Overlay"),
					aa_enable = ui.find("Aimbot", "Anti Aim", "Angles", "Enabled"),
					aa_pitch = ui.find("Aimbot", "Anti Aim", "Angles", "Pitch"),
					aa_yaw = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw"),
					aa_yaw_base = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Base"),
					aa_manual = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Offset"),
					aa_manual2 = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Offset"),
					aa_yaw_offset = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw Modifier", "Offset"),
					aa_backstab = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Avoid Backstab"),
					aa_modifier = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw Modifier"),
					aa_modifier_offset = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw Modifier", "Offset"),
					aa_hidden = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Hidden"),
					aa_bodyyaw = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw"),
					doubletapfin = ui.find("Aimbot", "Ragebot", "Main", "Double Tap"),
					fakedick = ui.find("Aimbot", "Anti Aim", "Misc", "Fake Duck"),
					fakexyetensi = ui.find("Miscellaneous", "Main", "Other", "Fake Latency"),
					aa_slowwalk = ui.find("Aimbot", "Anti Aim", "Misc", "Slow Walk"),
					leg_movement = ui.find("Aimbot", "Anti Aim", "Misc", "Leg Movement"),
					body_right = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Right Limit"),
					body_left = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Left Limit"),
					body_options = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Options"),
					pitch_select = ui.find("Aimbot", "Anti Aim", "Angles", "Pitch"),
					strafe = ui.find("Miscellaneous", "Main", "Movement", "Air Strafe"),
					strafe_smooth = ui.find("Miscellaneous", "Main", "Movement", "Air Strafe", "Smoothing"),
					freestand = ui.find("Aimbot", "Anti Aim", "Angles", "Freestanding"),
					dt = ui.find("Aimbot", "Ragebot", "Main", "Double Tap"),
					dt_options = ui.find("Aimbot", "Ragebot", "Main", "Double Tap", "Lag Options"),
					dt_lag = ui.find("Aimbot", "Ragebot", "Main", "Double Tap", "Lag Options")
				}
				n1 = 0
				n2 = 0
				u11 = nil
				s1 = "Standing"
				n3 = 0
				n4 = 6
				n5 = 0
				n6 = 0
				n7 = 0
				v18 = ui.find("Visuals", "World", "Main", "Override Zoom", "Scope Overlay")
				t2 = {
					active = false,
					values = {}
				}

				do
					local _ = {
						counter = 0,
						state = "fast"
					}
				end

				v21 = v3("Astryx Legendary", -2.2, {
					ui.get_style("Link Active"),
					color(0, 0, 0, 255)
				})
				t3 = {
					home = {
						main = pui.create(ui.get_icon("female"), "\nHome", 1),
						cfg = pui.create(ui.get_icon("window-maximize"), "Config System", 1),
						info = pui.create(ui.get_icon("window-maximize"), "Info", 2)
					},
					antiaim = {
						main = pui.create(ui.get_icon("female"), "\nAnti Aim", 2),
						conditions = pui.create(ui.get_icon("users"), "Conditions", 1),
						manuals = pui.create(ui.get_icon("users"), "Helpers", 1),
						extension = pui.create(ui.get_icon("users"), "Other", 1),
						global = pui.create(ui.get_icon("users"), "Global", 2),
						baseys = pui.create(ui.get_icon("users"), "Yaw Base", 2),
						builder = pui.create(ui.get_icon("users"), "Builder", 2)
					},
					other = {
						main = pui.create(ui.get_icon("area-chart"), "\nOther", 3),
						misc = pui.create(ui.get_icon("cubes"), "Misc", 1),
						visual = pui.create(ui.get_icon("cubes"), "Visual", 2),
						rage = pui.create(ui.get_icon("cubes"), "Rage", 1),
						helpers = pui.create(ui.get_icon("cubes"), "Helpers", 2)
					}
				}
				t4 = {
					[1] = "Standing",
					[2] = "Moving",
					[3] = "Walking",
					[4] = "Slow Walk",
					[5] = "Crouching",
					[6] = "Crouch Moving",
					[7] = "Air",
					[8] = "Air Duck"
				}
				t3.home.info:label(ui.get_icon("paw") .. " Welcome back: " .. tostring(common.get_username() or "user"))
				t3.home.info:label(ui.get_icon("database") .. " Builder: Legendary")
				t3.home.info:label(ui.get_icon("moon") .. "Last Update: 12.03.2026")

				do
					local t5 = {
						owner_cfg = "https://discord.gg/KEqpze2XMT",
						owner_youtube = "https://discord.gg/KEqpze2XMT",
						codder_youtube = "https://discord.gg/KEqpze2XMT",
						codder_cfg = "https://discord.gg/KEqpze2XMT",
						rickroll = "https://discord.gg/KEqpze2XMT"
					}

					local function v25(p4)
						if p4 and p4 ~= "" then
							panorama.SteamOverlayAPI.OpenExternalBrowserURL(p4)
						end
					end

					t3.home.info:button(" "):set_callback(function()
						-- upvalues: v25 (copy), t5 (copy)
						v25(t5.rickroll)
					end)
					t3.home.info:button("Codder Cfg"):set_callback(function()
						-- upvalues: v25 (copy), t5 (copy)
						v25(t5.codder_cfg)
					end)
					t3.home.info:button("Codder YouTube"):set_callback(function()
						-- upvalues: v25 (copy), t5 (copy)
						v25(t5.codder_youtube)
					end)
					t3.home.info:button("Owner Cfg"):set_callback(function()
						-- upvalues: v25 (copy), t5 (copy)
						v25(t5.owner_cfg)
					end)
					t3.home.info:button("Owner YouTube"):set_callback(function()
						-- upvalues: v25 (copy), t5 (copy)
						v25(t5.owner_youtube)
					end)
				end

				t6 = {
					list = t3.home.cfg:list("Configs", {
						[1] = "Default"
					}),
					name = t3.home.cfg:input("Name"),
					save = t3.home.cfg:button(ui.get_icon("floppy-disk") .. " Save"),
					load = t3.home.cfg:button(ui.get_icon("upload") .. " Load"),
					delete = t3.home.cfg:button(ui.get_icon("trash") .. " Delete"),
					export = t3.home.cfg:button(ui.get_icon("share-nodes") .. " Export"),
					import = t3.home.cfg:button(ui.get_icon("file-import") .. " Import")
				}
				v27 = db.astryx_configs or {}
				db.astryx_configs = v27
				t7 = {}

				if t1.unlock_hidden then
					t1.unlock_hidden:set(true)
				end

				local s2 = "@Astryx"

				s3 = ""
				t8 = {}
				n8 = 0.5
				n9 = 0

				for i = 1, #s2 do
					t8[#t8 + 1] = s2:sub(1, i)
				end

				for i = #s2 - 1, 1, -1 do
					t8[#t8 + 1] = s2:sub(1, i)
				end

				n10 = 1
				u37 = nil
				v38 = t3.other.misc:switch("\f<avocado> Clan Tag", false)
				v39 = t3.other.visual:switch("\f<lightbulb> Aspect Ratio", false, nil, function(p5)
					-- upvalues: u37 (ref)
					u37 = p5:slider("Aspect", 0, 300, 177)

					return {
						b32 = p5:button("3:2"),
						b43 = p5:button("4:3"),
						b54 = p5:button("5:4"),
						b169 = p5:button("16:9"),
						b1610 = p5:button("16:10")
					}
				end)
				t9 = {
					choked_commands = 0,
					command_number = 0,
					ticks_processed = 0,
					tickbase_difference = 0,
					max_process_ticks = cvar.sv_maxusrcmdprocessticks:int() - 1,
					reset = function(p6)
						p6.ticks_processed = 0
						p6.tickbase_difference = 0
						p6.choked_commands = 0
						p6.command_number = 0
					end,
					is_active = function(_)
						-- upvalues: t1 (copy)
						return t1.doubletapfin:get()
					end
				}

				function v41(p8, p9, p10)
					return p8 + (p9 - p8) * p10
				end

				menu = menu or {}
				menu.render = menu.render or {}
				menu.render.viewmodel = {}
				v42 = t3.other.visual:switch("\f<camera> Viewmodel", false, nil, function(p11)
					menu.render.viewmodel.enable = p11:switch("Enable", true)
					menu.render.viewmodel.default = p11:switch("Use default", false)
					menu.render.viewmodel.fov = p11:slider("FOV", 0, 1400, 600)
					menu.render.viewmodel.x = p11:slider("Offset X", -200, 200, 10)
					menu.render.viewmodel.y = p11:slider("Offset Y", -200, 200, 10)
					menu.render.viewmodel.z = p11:slider("Offset Z", -200, 200, -10)
					menu.render.viewmodel.opposite_knife = p11:switch("Knife left hand", false)
				end)

				function menu.render.viewmodel.get()
					-- upvalues: v42 (copy)
					return v42:get()
				end

				v43 = v3("Astryx", -6, {
					color(255, 255, 255),
					color(255, 255, 255)
				})
				t10 = {}

				local v45 = render.load_font("Verdana", 13, "abc")

				function v46()
					-- upvalues: t1 (copy)
					if rage and (rage.exploit and rage.exploit.get) then
						local ok, result3 = pcall(function()
							return rage.exploit:get()
						end)

						if ok then
							if type(result3) == "number" then
								return math.clamp(result3, 0, 1)
							end

							if type(result3) == "boolean" then
								return result3 and 1 or 0
							end
						end
					end

					return t1.doubletapfin:get() and 1 or 0
				end

				n11 = 0
				n12 = 0

				local function v49(p12, p13)
					if type(p12) == "table" then
						for _, v in ipairs(p12) do
							if v == p13 then
								return true
							end
						end

						return false
					end

					return p12 == p13
				end

				t11 = {
					wm_font = render.load_font("Verdana", 14, "ab"),
					skeet_font = render.load_font("Calibri Bold", 24, "ad"),
					modern_font = render.load_font("Verdana", 20, "ab")
				}
				n13 = 20
				n14 = 20
				u53 = false
				n15 = 0
				n16 = 0
				v56 = t3.other.visual:switch("\f<bookmark> Watermark", false, nil, function(p14)
					-- upvalues: t10 (copy), v49 (copy)
					local v223 = t10

					v223.type = p14:selectable("Type", {
						[1] = "Indicator",
						[2] = "Watermark",
						[3] = "Crosshair"
					}, true)
					v223.text = p14:list("Text", {
						[1] = "Astryx",
						[2] = "Moon",
						[3] = "luck 100%"
					})
					v223.mode = p14:list("Mode", {
						[1] = "Static",
						[2] = "Gradient"
					})
					v223.elements = p14:selectable("Elements", {
						[1] = "FPS",
						[2] = "Ping",
						[3] = "Session time",
						[4] = "Username"
					}, true)
					v223.cr1 = p14:color_picker("Color 1", color(255, 255, 255))
					v223.cr2 = p14:color_picker("Color 2", color(20, 20, 20, 200))
					v223.spd = p14:slider("Gradient Speed", 1, 10, 4)

					local function v224()
						-- upvalues: v223 (copy), v49 (copy)
						local v733 = v223.type:get()
						local v734 = v49(v733, "Indicator")
						local v735 = v49(v733, "Watermark")

						v49(v733, "Crosshair")
						v223.text:visibility(v734)
						v223.mode:visibility(v734)
						v223.elements:visibility(v735)
					end

					v223.type:set_callback(v224)
					v224()

					return v223
				end)

				local v57 = v3("Astryx", -6, {
					color(255, 255, 255),
					color(255, 255, 255)
				})

				function v58()
					-- upvalues: v56 (copy), t10 (copy), v49 (copy), v57 (copy), v43 (copy), t11 (copy), n13 (ref), n14 (ref), u53 (ref), n15 (ref), n16 (ref), n11 (ref), v46 (copy), t1 (copy), n12 (ref), n1 (ref), v45 (copy)
					if v56:get() then
						local v225 = render.screen_size()
						local n17 = 1
						local v227 = t10.cr1:get()
						local v228 = t10.cr2:get()
						local v229 = t10.type:get()

						if v49(v229, "Indicator") then
							local v230 = ({
								[1] = "Astryx Legendary",
								[2] = "Moon",
								[3] = "luck 100%"
							})[t10.text:get()] or "Astryx Legendary"

							v57:set_text(v230)
							v57:set_colors({
								v227,
								color(255, 255, 255)
							})
							v57:set_speed(-t10.spd:get())
							v57:animate()

							local v231 = v57:get_animated_text()
							local v232 = render.measure_text(n17, v231)
							local v233 = vector(v225.x / 2 - v232.x / 2 - 15, v225.y - 18)

							if t10.mode:get() ~= 1 then
								v43:set_text(v230)
								v43:set_colors({
									[1] = v227,
									[2] = v228
								})
								v43:set_speed(-t10.spd:get() * 0.5)
								v43:animate()
								render.text(n17, v233, color(255, 255, 255), nil, v43:get_animated_text())
							else
								render.text(n17, v233, v227, nil, v230)
							end
						end

						if v49(v229, "Watermark") then
							local v234 = t10.elements:get() or {}
							local t12 = {}

							for _, v in ipairs(v234) do
								if v == "FPS" then
									local v238 = math.floor(1 / globals.frametime)

									table.insert(t12, ui.get_icon("gauge") .. " " .. string.format("%03d", v238))
								end

								if v == "Ping" then
									local n18 = 0
									local v240 = utils.net_channel()

									if v240 then
										local v241 = (v240.avg_latency[0] or 0) + (v240.avg_latency[1] or 0)
										local v242 = (v240.latency[0] - v240.avg_latency[0]) * 0.5

										n18 = math.floor((v241 + v242) * 1000 + 0.5)
									end

									table.insert(t12, ui.get_icon("wifi") .. " " .. n18)
								end

								if v == "Session time" then
									local v243 = math.floor(globals.realtime)
									local v244 = math.floor(v243 / 3600)
									local v245 = math.floor(v243 % 3600 / 60)
									local v246 = v243 % 60

									table.insert(t12,
										ui.get_icon("clock") .. " " .. string.format("%02d:%02d:%02d", v244, v245, v246))
								end

								if v == "Username" then
									table.insert(t12,
										ui.get_icon("user") .. " " .. tostring(common.get_username() or "user"))
								end
							end

							local s4 = "Astryx"

							for _, v in ipairs(v234) do
								if v == "FPS" then
									s4:gsub(ui.get_icon("gauge") .. " %d+", ui.get_icon("gauge") .. " 999")

									break
								end
							end

							if #t12 > 0 then
								s4 = s4 .. "   |   " .. table.concat(t12, "    ")
							end

							local v250 = t11.wm_font or 1
							local v251 = render.measure_text(v250, nil, s4)
							local v252 = math.max(v251.x + 20 * 2, 320)
							local v253 = math.max(v251.y + 9 * 2, 32)
							local v254 = n13
							local v255 = n14
							local v256 = ui.get_mouse_position and ui.get_mouse_position() or nil
							local v257 = common.is_button_down and common.is_button_down(1) or false

							if v256 then
								local v258 = v254 <= v256.x and
								(v256.x <= v254 + v252 and (v255 <= v256.y and not (v256.y > v255 + v253)))

								if ui.get_alpha() > 0.1 and v258 and v257 and not u53 then
									u53 = true
									n15 = v256.x - v254
									n16 = v256.y - v255
								end

								if not v257 then
									u53 = false
								end

								if u53 then
									n13 = math.floor(v256.x - n15)
									n14 = math.floor(v256.y - n16)
									v254 = n13
									v255 = n14
								end
							end

							local v259 = t10.cr1:get()
							local v260 = t10.cr2:get()
							local v261 = v254 + v252
							local v262 = v255 + v253
							local v263 = v253 / 2
							local n19 = 3

							render.rect(vector(v254 - n19, v255 - n19), vector(v261 + n19, v262 + n19),
								color(v259.r, v259.g, v259.b, 38), v263 + n19)
							render.rect(vector(v254, v255), vector(v261, v262),
								color(v260.r, v260.g, v260.b, math.min(v260.a, 220)), v263)

							local v265 = v254 + v252 / 2 - v251.x / 2
							local v266 = v255 + v253 / 2 - v251.y / 2 - 1

							v57:set_text(s4)
							v57:set_colors({
								v259,
								color(255, 255, 255)
							})
							v57:set_speed(-t10.spd:get())
							v57:animate()
							render.text(v250, vector(v265, v266), color(255, 255, 255, 255), nil, v57:get_animated_text())
						end

						if v49(v229, "Crosshair") then
							local s5 = "Astryx"
							local v268 = entity.get_local_player()

							if not v268 or not v268:is_alive() then
								return
							end

							local v269 = v268 and (v268:is_alive() and v268.m_bIsScoped) and 30 or 0

							n11 = n11 or 0
							n11 = n11 + (v269 - n11) * 0.35

							local v270 = math.clamp(v46(), 0, 1)
							local v271 = t1.dt and t1.dt:get() and 1 or 0

							n12 = n12 or 0
							n1 = n1 or 0
							n12 = n12 + (v270 - n12) * 0.18
							n1 = n1 + (v271 - n1) * 0.18

							local v272 = t10.cr1:get()
							local v273 = t10.cr2:get()
							local v274 = v45 or 1
							local v275 = s5

							if v43 and pcall(function()
									-- upvalues: v43 (copy), s5 (copy), v272 (copy), v273 (copy), t10 (copy)
									v43:set_text(s5)
									v43:set_colors({
										[1] = v272,
										[2] = v273
									})
									v43:set_speed(-t10.spd:get() * 0.5)
									v43:animate()
								end) then
								v275 = v43:get_animated_text()
							end

							local v276 = render.measure_text(v274, v275)
							local v277 = vector(v225.x / 2 - v276.x / 2 - 20 + n11, v225.y / 2 + 15)

							render.text(v274, v277, color(255, 255, 255, 255), nil, v275)
							render.text(v274, vector(v277.x + 1, v277.y), color(255, 255, 255, 220), nil, v275)

							if n1 > 0.01 then
								local v278 = math.floor(255 * n1)
								local v279 = vector(v277.x + v276.x + 50, v277.y + v276.y / 2 + 8)
								local n20 = 5.5
								local n21 = 2
								local v282 = color(v273.r, v273.g, v273.b, math.floor(75 * n1))
								local v283 = color(v272.r, v272.g, v272.b, v278)

								render.circle_outline(v279, v282, n20, 0, 1, n21)

								local v284 = math.clamp(n12, 0, 1)

								if v284 > 0.001 then
									render.circle_outline(v279, v283, n20, -90, v284, n21)
								end
							end
						end

						return
					end
				end
			end

			v59 = t3.other.visual:switch("\f<leaf> Damage Indicator", false, nil, function(p15)
				return {
					color = p15:color_picker(ui.get_icon("droplet") .. " Color", color(255, 255, 255)),
					offset = p15:slider(ui.get_icon("pencil") .. " Offset", 0, 100, 30)
				}
			end)

			function v60()
				-- upvalues: v59 (copy), t1 (copy)
				if v59:get() then
					local v286 = entity.get_local_player()

					if v286 and v286:is_alive() then
						local v287 = v286:get_player_weapon()

						if v287 then
							local v288 = v287:get_classname() or ""
							local min_damage = t1.min_damage
							local v290

							if not v288:find("AWP") then
								if not v288:find("SSG08") then
									if not v288:find("Deagle") then
										if not v288:find("Revolver") then
											if not v288:find("Taser") then
												if not v288:find("Glock") and not v288:find("P250") and not v288:find("USP") and not v288:find("HKP2000") and not v288:find("FiveSeven") and not v288:find("Tec9") and not v288:find("CZ75") then
													if not v288:find("AK47") then
														if not v288:find("M4A1") and not v288:find("M4A4") then
															if not v288:find("AUG") and not v288:find("SG556") then
																if not v288:find("SCAR20") and not v288:find("G3SG1") then
																	if not v288:find("MP") and not v288:find("MAC10") and not v288:find("Bizon") and not v288:find("P90") and not v288:find("UMP") then
																		if not v288:find("Nova") and not v288:find("XM1014") and not v288:find("MAG7") and not v288:find("SawedOff") then
																			if not v288:find("M249") and not v288:find("Negev") then
																				v290 = min_damage.global:get()
																			else
																				v290 = min_damage.machiguns:get()
																			end
																		else
																			v290 = min_damage.shotguns:get()
																		end
																	else
																		v290 = min_damage.smgs:get()
																	end
																else
																	v290 = min_damage.autosnipers:get()
																end
															else
																v290 = min_damage.AUG:get()
															end
														else
															v290 = min_damage.m4ma1:get()
														end
													else
														v290 = min_damage.vityaAK47:get()
													end
												else
													v290 = min_damage.pistols:get()
												end
											else
												v290 = min_damage.taser:get()
											end
										else
											v290 = min_damage.revik:get()
										end
									else
										v290 = min_damage.deagle:get()
									end
								else
									v290 = min_damage.scout:get()
								end
							else
								v290 = min_damage.awpnaxyi:get()
							end

							local v291 = render.screen_size()
							local v292 = v291.x / 2
							local v293 = v291.y / 2
							local v294 = v59.offset:get()
							local v295 = vector(v292 + 5, v293 - 15 - v294)
							local v296 = v59.color:get()

							render.text(1, v295, v296, "b", tostring(v290))

							return
						end

						return
					end

					return
				end
			end

			v61 = t3.other.misc:switch("\f<comments> Trash Talk", false, nil, function(p16)
				return {
					mode = p16:selectable(ui.get_icon("comment") .. " Mode", {
						[1] = ui.get_icon("skull") .. " Trash Talk",
						[2] = ui.get_icon("ghost") .. " On Death"
					}, true),
					delay = p16:slider(ui.get_icon("clock") .. " Delay", 0, 15, 1)
				}
			end)

			local t13 = {
				[1] = {
					[1] = "Межгалактическое возмездие в 992 году",
					[2] = {
						[1] = 0.8,
						[2] = "Тогда была битва за Astryx...."
					},
					[3] = {
						[1] = 0.8,
						[2] = "Щас можешь купить его без последствий"
					}
				},
				[2] = {
					[1] = "Я слышал хруст....",
					[2] = {
						[1] = 0.8,
						[2] = "Твоя голова была разломана"
					}
				},
				[3] = {
					[1] = "1",
					[2] = {
						[1] = 0.8,
						[2] = "Сорри я случайно написал"
					}
				},
				[4] = {
					[1] = "Хз иди купи кфг у Mentanol",
					[2] = {
						[1] = 0.8,
						[2] = "Ибо ты дохнишь как муха"
					}
				},
				[5] = {
					[1] = "Я твою мать ногами пинал",
					[2] = {
						[1] = 0.7,
						[2] = "Давай без агресии пожалуйста"
					}
				},
				[6] = {
					[1] = "3 I ATLAS БЫЛ НАЕБОМ",
					[2] = {
						[1] = 0.9,
						[2] = "А ТЫ ПОВЕРИЛ ХАХАХАХАХ"
					}
				},
				[7] = {
					[1] = "Сам зевс мне дал эти анти аимы",
					[2] = {
						[1] = 1.2,
						[2] = "Теперь мне нет равных с Astryx"
					}
				},
				[8] = {
					[1] = "._. OWNED BY ASTRYX ._."
				},
				[9] = {
					[1] = "Летай как ракета",
					[2] = {
						[1] = 0.9,
						[2] = "Жалко что твоя мать сдохла"
					}
				},
				[10] = {
					[1] = "А вот если бы у тебя был Astryx",
					[2] = {
						[1] = 0.7,
						[2] = "Ты бы не сидел щас в спеках"
					}
				},
				[11] = {
					[1] = "Скочад чаты бисплатна можна у Astryx",
					[2] = {
						[1] = 0.8,
						[2] = "И купить луа)"
					}
				},
				[12] = {
					[1] = "Бабушки смотрят на мой swag",
					[2] = {
						[1] = 0.8,
						[2] = "Ведь я играю с Astryx lua"
					}
				},
				[13] = {
					[1] = "ASTRYX LOADED....",
					[2] = {
						[1] = 0.8,
						[2] = "GODMODE ACTIVE"
					}
				},
				[14] = {
					[1] = "Mentanol create number one lua...",
					[2] = {
						[1] = 0.8,
						[2] = "I'm play wich astryx"
					}
				},
				[15] = {
					[1] = "Вор в законе снова на свободе",
					[2] = {
						[1] = 0.8,
						[2] = "Крути ногу делай ветер"
					}
				}
			}
			local t14 = {
				[1] = {
					[1] = "МЕНЯ ОПЯТЬ УБИВАЕТ ОНО",
					[2] = {
						[1] = 1.1,
						[2] = "Везучий сын шлюхи"
					},
					[3] = {
						[1] = 1.3,
						[2] = "))))"
					}
				},
				[2] = {
					[1] = "ДА ДА ДА Я ТЕБЕ ПОВЕРЮ",
					[2] = {
						[1] = 0.6,
						[2] = "И ЧИТ НЕ МИСНЕТ И У ТЕБЯ МАТЬ ЖИВА"
					}
				},
				[3] = {
					[1] = "в первые в жизни ты выиграл...",
					[2] = {
						[1] = 1.2,
						[2] = "ты выиграл езду тебе по губам"
					}
				},
				[4] = {
					[1] = "Зевс проклял меня за мои грехи...",
					[2] = {
						[1] = 0.8,
						[2] = "Знал бы он что мне похуй"
					},
					[3] = {
						[1] = 1.2,
						[2] = "Ведь я с Astryx"
					}
				},
				[5] = {
					[1] = "Че в хуй?",
					[2] = {
						[1] = 0.9,
						[2] = "Скажи отцу на хуй с дика на дике ты ему?"
					},
					[3] = {
						[1] = 1.4,
						[2] = "Соври"
					}
				},
				[6] = {
					[1] = "ПРОСТИТЕ МЕНЯ ЗА МОЮ ИГРУ",
					[2] = {
						[1] = 0.8,
						[2] = "ТАМ ПРОСТО ТАКОЙ ХАЧ ИГРАЕТ"
					}
				}
			}

			function v64(p17)
				utils.console_exec("say " .. p17)
			end

			t15 = {}
			n22 = 0

			local function v67(p18)
				-- upvalues: n22 (ref), v61 (copy), t15 (copy)
				local v300 = math.max(globals.curtime, n22) + v61.delay:get()

				table.insert(t15, {
					time = v300,
					text = p18[1]
				})

				local v301 = v300 + 0.1

				for i = 2, #p18 do
					local v303 = p18[i][1]
					local v304 = p18[i][2]

					v301 = v301 + v303
					table.insert(t15, {
						time = v301,
						text = v304
					})
				end

				n22 = v301
			end

			events.player_death(function(p19)
				-- upvalues: v61 (copy), t13 (copy), v67 (copy), t14 (copy)
				if v61:get() then
					local v306 = entity.get_local_player()

					if v306 then
						local v307 = entity.get(p19.attacker, true)
						local v308 = entity.get(p19.userid, true)

						if v307 and v308 then
							if v307 == v306 then
								local v309 = t13[math.random(#t13)]

								v67(v309)
							end

							if v308 == v306 then
								local v310 = t14[math.random(#t14)]

								v67(v310)
							end

							return
						end

						return
					end

					return
				end
			end)

			local t16 = {
				render = {
					current_values = {
						x = 1,
						y = 1,
						fov = 38,
						z = -1
					}
				}
			}

			function v69()
				-- upvalues: v42 (copy), t16 (copy), v41 (copy)
				if v42:get() then
					local v311 = menu.render.viewmodel.default:get()
					local t17 = {
						fov = v311 and 38 or menu.render.viewmodel.fov:get() / 10,
						x = v311 and 1 or menu.render.viewmodel.x:get() / 10,
						y = v311 and 1 or menu.render.viewmodel.y:get() / 10,
						z = v311 and -1 or menu.render.viewmodel.z:get() / 10
					}
					local current_values = t16.render.current_values

					current_values.fov = v41(current_values.fov, t17.fov, 0.05)
					current_values.x = v41(current_values.x, t17.x, 0.05)
					current_values.y = v41(current_values.y, t17.y, 0.05)
					current_values.z = v41(current_values.z, t17.z, 0.05)
					cvar.viewmodel_fov:float(current_values.fov, true)
					cvar.viewmodel_offset_x:float(current_values.x, true)
					cvar.viewmodel_offset_y:float(current_values.y, true)
					cvar.viewmodel_offset_z:float(current_values.z, true)

					local v314 = entity.get_local_player()

					if v314 then
						local v315 = v314:get_player_weapon()

						if v315 then
							local v316 = v315:get_classname()
							local v317 = menu.render.viewmodel.opposite_knife:get()

							cvar.cl_righthand:int(v316 == "CKnife" and v317 and 0 or 1)

							return
						end

						return
					end

					return
				end
			end

			v70 = t3.other.visual:switch("\f<crosshairs-simple> Hit Marker", false, nil, function(p20)
				return {
					color = p20:color_picker("\f<sparkles> Marker Color", color(255, 255, 255, 255)),
					size = p20:slider("Size", 6, 20, 10),
					gap = p20:slider("Gap", 2, 12, 5),
					wait = p20:slider("Wait time", 0, 100, 25),
					fade = p20:slider("Fade time", 5, 100, 25)
				}
			end)
			menu = menu or {}
			menu.misc = menu.misc or {}
			menu.misc.scope = {}
			v71 = t3.other.visual:switch("\f<eye> Custom Scope", false, nil, function(p21)
				return {
					color = p21:color_picker("Color", color(255, 255, 255, 255)),
					length = p21:slider("Length", 1, 200, 60),
					gap = p21:slider("Gap", 0, 50, 8),
					tshape = p21:switch("T-Style", false)
				}
			end)

			function menu.misc.scope.get()
				-- upvalues: v71 (copy)
				return v71:get()
			end

			v72 = t3.other.visual:switch("\f<person-cane> Custom Animations", false, nil, function(p22)
				return {
					air = p22:list("Air animation", {
						[1] = "Disabled",
						[2] = "Moonwalk",
						[3] = "Static legs"
					}),
					ground = p22:list("Ground animation", {
						[1] = "Disabled",
						[2] = "Moonwalk",
						[3] = "Static legs"
					})
				}
			end)
			u73 = nil

			local function v74(p23)
				-- upvalues: u73 (ref), t1 (copy)
				if p23 ~= u73 then
					u73 = p23
					t1.leg_movement:override(p23)

					return
				end
			end

			function v75()
				-- upvalues: v72 (copy), t1 (copy), v7 (copy), v74 (copy)
				if v72:get() then
					local v322 = entity.get_local_player()

					if v322 and v322:is_alive() then
						local v323 = v7(v322:get_index())

						if v323 then
							if v322:get_anim_state() then
								local m_vecVelocity = v322.m_vecVelocity
								local v325 = not (math.sqrt(m_vecVelocity.x ^ 2 + m_vecVelocity.y ^ 2) <= 5)
								local v326 = bit.band(v322.m_fFlags, 1) == 0
								local v327 = v72.air:get()
								local v328 = v72.ground:get()
								local v329 = ffi.cast("animstate_layer_t**", ffi.cast("uintptr_t", v323) + 10640)[0]

								if not v326 then
									v322.m_flPoseParameter[6] = 0
								elseif v327 ~= 2 then
									if v327 ~= 3 then
										v322.m_flPoseParameter[6] = 0
									else
										v322.m_flPoseParameter[6] = 1
									end
								elseif v329 and v329[6] and v325 then
									v329[6].m_flWeight = 1
								end

								if v326 then
									v74(nil)
								elseif v328 ~= 1 then
									if v328 ~= 2 then
										if v328 == 3 then
											v74("Sliding")
										end
									else
										v74("Walking")
									end
								else
									v74(nil)
								end

								return
							end

							return
						end

						return
					end

					return
				end

				t1.leg_movement:override()
			end

			v76 = t3.other.visual:switch("\f<palette> Console Modulation", false, nil, function(p24)
				return {
					color = p24:color_picker("Color", color(255, 255, 255, 255))
				}
			end)
			t18 = {}

			local v78 = utils.get_vfunc("engine.dll", "VEngineClient014", 11, "bool(__thiscall*)(void*)");

			(function()
				-- upvalues: t18 (ref)
				t18 = {
					materials.get_materials("vgui_white")[1],
					materials.get("vgui/hud/800corner1"),
					materials.get("vgui/hud/800corner2"),
					materials.get("vgui/hud/800corner3"),
					materials.get("vgui/hud/800corner4")
				}
			end)()

			function v79(p25)
				-- upvalues: t18 (ref)
				for i = 1, #t18 do
					local v333 = t18[i]

					if v333 then
						v333:alpha_modulate(p25.a / 255)
						v333:color_modulate(p25)
					end
				end
			end

			u80 = nil
			u81 = false

			function v82()
				-- upvalues: v76 (copy), v78 (copy), u81 (ref), u80 (ref), v79 (copy)
				local v334 = v76:get()

				if v78 and v78() then
					local v335 = v76.color:get()

					if v334 ~= u81 or v335 ~= u80 then
						u81 = v334
						u80 = v335

						if not v334 then
							v79(color(255, 255, 255, 255))
						else
							v79(v335)
						end

						return
					end

					return
				end
			end
		end

		v83 = t3.other.misc:switch(ui.get_icon("bug") .. " Combat Logs", false, nil, function(p26)
			return {
				output = p26:selectable(ui.get_icon("snowflake") .. " Output", {
					[1] = ui.get_icon("sliders") .. " Console",
					[2] = ui.get_icon("print") .. " Screen"
				}, true),
				hit_line = p26:color_picker(ui.get_icon("check") .. " Hit line", color(120, 255, 120, 255)),
				miss_line = p26:color_picker(ui.get_icon("xmark") .. " Miss line", color(255, 120, 120, 255))
			}
		end)
		v84 = t3.other.misc:switch("\f<volume-high> Unmute Players", false, nil)

		local GameStateAPI = panorama.open.GameStateAPI

		n23 = 0

		function v87()
			-- upvalues: v84 (copy), n23 (ref), GameStateAPI (copy)
			if v84:get() then
				if not (globals.curtime < n23) then
					n23 = globals.curtime + 2

					for i = 1, globals.max_players do
						local v338 = GameStateAPI.GetPlayerXuidStringFromEntIndex(i)

						if GameStateAPI.IsXuidValid(v338) and GameStateAPI.IsSelectedPlayerMuted(v338) then
							GameStateAPI.ToggleMute(v338)
						end
					end

					return
				end

				return
			end
		end

		v88 = t3.other.misc:switch("\f<face-frown> No fall damage", false)
		v89 = t3.other.misc:switch("\f<paper-plane> Strafe Extension", false, nil, function(p27)
			return {
				velocity = p27:switch("Velocity Strafe", false),
				disable_standalone = p27:switch("Disable Standalone", false)
			}
		end)
		v90 = t3.other.misc:switch("\f<rss> Ping Spike", false, nil, function(p28)
			return {
				amount = p28:slider("Amount", 0, 200, 0)
			}
		end)
		v91 = t3.other.misc:switch(ui.get_icon("list-dropdown") .. " Gamesense Indicators", false, function(p29)
			return {
				style = p29:combo("Style", {
					[1] = "Skeet",
					[2] = "Modern"
				}),
				select = p29:selectable("Select", {
					[1] = "Double Tap",
					[2] = "Hide Shots",
					[3] = "Fake Latency",
					[4] = "Min. Damage Override",
					[5] = "Body Aim",
					[6] = "Fake Duck",
					[7] = "Force Safe Point",
					[8] = "Freestanding",
					[9] = "Dormant Aimbot",
					[10] = "Bomb Information",
					[11] = "Hit/Miss Rate"
				}),
				color = p29:color_picker("Main Color", color(255, 255, 255)),
				bg = p29:switch("Enable background"),
				bg_color = p29:color_picker("Background Color", color(0, 0, 0, 100)),
				animated = p29:switch("Animated")
			}
		end)
		t19 = {}
		v93 = t3.other.helpers:switch("\f<bomb> Super Toss", false, nil, function(p30)
			-- upvalues: t19 (copy)
			t19.fix_move = p30:switch(ui.get_icon("person-running") .. " Fix movement", true)
			t19.predict = p30:switch(ui.get_icon("wand-magic-sparkles") .. " Predict velocity", true)

			return t19
		end)
		u94 = false

		function v95(p31, p32, p33, p34)
			local v347 = vector():angles(p31)
			local v348 = p34 * 1.25
			local v349 = math.clamp(p32 * 0.9, 15, 750) * (math.clamp(p33, 0, 1) * 0.7 + 0.3)
			local v350 = v348 - v347 * v347:dot(v348)
			local v351 = v350:lengthsqr()

			if not (v351 < v349 * v349) then
				return (v347 * 0.001 - v350):normalized():lerp(v347, 1 - v349 * v349 / v351):normalized():angles()
			end

			return (v347 * math.sqrt(v349 * v349 - v351) - v350):normalized():angles()
		end

		v96 = t3.other.helpers:switch("\f<align-center> Fast ladder", false)
		v97 = t3.other.rage:switch("\f<snowflake> Dormant Aimbot", false, nil, function(p35)
			return {
				gunselect = p35:selectable("Select weapon", {
					[1] = "Ssg8",
					[2] = "Awp",
					[3] = "AutoSnipers",
					[4] = "R8"
				}),
				dormantMinDamage = p35:slider("Min Damage", 0, 100, 0),
				Dormanthitchance = p35:slider("Hit Chance", 0, 100, 0)
			}
		end)
		v98 = t3.other.rage:switch("\f<key> Magic Key", false)
		t20 = {}
		t21 = {}
		v101 = t3.other.rage:switch("\f<wind> Hitchance In Air", false, nil, function(p36)
			-- upvalues: t20 (copy)
			t20.weapons = p36:selectable(ui.get_icon("crosshairs") .. " Weapons", {
				[1] = "Global",
				[2] = "AWP",
				[3] = "SSG-08",
				[4] = "AutoSnipers",
				[5] = "Rifles",
				[6] = "Pistols"
			}, true)
			t20.value = p36:slider(ui.get_icon("rocket") .. " Hitchance", 0, 100, 60)

			local function v354()
				-- upvalues: t20 (copy)
				local v736 = t20.weapons:get()

				t20.value:visibility(v736 and not (#v736 <= 0))
			end

			t20.weapons:set_callback(v354)
			v354()
		end)
		t22 = {}
		v103 = t3.other.rage:switch("\f<ban> Hitchance In NoScope", false, nil, function(p37)
			-- upvalues: t22 (copy)
			t22.weapons = p37:selectable(ui.get_icon("gun") .. " Weapons", {
				[1] = "Global",
				[2] = "AWP",
				[3] = "SSG-08",
				[4] = "AutoSnipers"
			}, true)
			t22.value = p37:slider(ui.get_icon("percent") .. " Hitchance", 0, 100, 50)

			local function v356()
				-- upvalues: t22 (copy)
				local v737 = t22.weapons:get()

				t22.value:visibility(v737 and not (#v737 <= 0))
			end

			t22.weapons:set_callback(v356)
			v356()
		end)

		local t23 = {}

		if v103:get() then
			local v105, v109

			do
				v105 = t22.weapons:get()

				local v106 = entity.get_local_player()

				if not v106 then
					return
				end

				local v107 = v106:get_player_weapon()

				if not v107 then
					return
				end

				local v108 = v107:get_classname() or ""

				v109 = (v108:find("AWP") or (v108:find("SSG08") or (v108:find("SCAR20") or v108:find("G3SG1")))) and
				not v106.m_bIsScoped
			end

			if v105 and #v105 > 0 then
				local v112

				do
					local v110 = t22.value:get()

					local function v111(p38)
						-- upvalues: v105 (copy)
						for _, v in ipairs(v105) do
							if v == p38 then
								return true
							end
						end

						return false
					end

					function v112(p39, p40)
						-- upvalues: v109 (copy), v111 (copy), t23 (copy), v110 (copy)
						if p39 then
							if not v109 or not v111(p40) and not v111("Global") then
								if t23[p40] ~= nil then
									p39:override(t23[p40])
									t23[p40] = nil
								end
							else
								if t23[p40] == nil then
									t23[p40] = p39:get()
								end

								p39:override(v110)
							end

							return
						end
					end
				end

				local hitchance = t1.hitchance

				v112(hitchance.global, "Global")
				v112(hitchance.awp, "AWP")
				v112(hitchance.scout, "SSG-08")
				v112(hitchance.autosnipers, "AutoSnipers")
			end
		end

		local function v114()
			local v357 = entity.get_local_player()

			if v357 then
				local v358 = v357:get_player_weapon()

				if v358 then
					local v359 = v358:get_classname() or ""

					if not v359:find("SSG08") then
						if not v359:find("AWP") then
							if not v359:find("SCAR20") and not v359:find("G3SG1") then
								if not v359:find("AK47") and not v359:find("M4") and not v359:find("AUG") then
									if not v359:find("Glock") and not v359:find("P250") and not v359:find("Deagle") then
										return "Global"
									end

									return "Pistols"
								end

								return "Rifles"
							end

							return "AutoSnipers"
						end

						return "AWP"
					end

					return "SSG-08"
				end

				return "Global"
			end

			return "Global"
		end

		local t24 = {
			initialized = false,
			hitboxes = {},
			multipoints = {}
		}

		function v116()
			-- upvalues: t24 (copy), t1 (copy)
			if not t24.initialized then
				for k, v in pairs(t1.hitboxes) do
					t24.hitboxes[k] = v:get()
				end

				for k, v in pairs(t1.multipoints) do
					t24.multipoints[k] = v:get()
				end

				t24.initialized = true

				return
			end
		end

		function v117()
			-- upvalues: t1 (copy)
			for _, v in pairs(t1.hitboxes) do
				v:override("Head")
			end

			for _, v in pairs(t1.multipoints) do
				v:override("Head")
			end
		end

		function v118()
			-- upvalues: t24 (copy), t1 (copy)
			if t24.initialized then
				for k, v in pairs(t1.hitboxes) do
					if t24.hitboxes[k] == nil then
						v:override(nil)
					else
						v:override(t24.hitboxes[k])
					end
				end

				for k, v in pairs(t1.multipoints) do
					if t24.multipoints[k] == nil then
						v:override(nil)
					else
						v:override(t24.multipoints[k])
					end
				end

				return
			end
		end

		function v119()
			-- upvalues: v97 (copy), v114 (copy), t1 (copy), t2 (copy)
			local v372 = v97:get()
			local v373 = v114()
			local v374 = v97.gunselect:get() or {}
			local v375 = false

			for _, v in ipairs(v374) do
				if v == v373 then
					v375 = true

					break
				end
			end

			if not v372 then
				t1.dormant:set(false)

				if not t2.active then
					return
				end

				local t25 = {
					Ssg8 = t1.min_damage.scout,
					Awp = t1.min_damage.awpnaxyi,
					AutoSnipers = t1.min_damage.autosnipers,
					R8 = t1.min_damage.revik
				}
				local t26 = {
					Ssg8 = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Hit Chance"),
					Awp = ui.find("Aimbot", "Ragebot", "Selection", "AWP", "Hit Chance"),
					AutoSnipers = ui.find("Aimbot", "Ragebot", "Selection", "AutoSnipers", "Hit Chance"),
					R8 = ui.find("Aimbot", "Ragebot", "Selection", "R8 Revolver", "Hit Chance")
				}

				for k, v in pairs(t2.values) do
					if t25[k] and v then
						t25[k]:set(v.dmg)
						t26[k]:set(v.hc)
					end
				end

				t2.active = false
				t2.values = {}
			else
				t1.dormant:set(true)

				if not v375 then
					return
				end

				if t2.active then
					return
				end

				t2.active = true
				t2.values = {}

				local v382 = v97.Dormanthitchance:get()
				local v383 = v97.dormantMinDamage:get()
				local t27 = {
					Ssg8 = t1.min_damage.scout,
					Awp = t1.min_damage.awpnaxyi,
					AutoSnipers = t1.min_damage.autosnipers,
					R8 = t1.min_damage.revik
				}
				local t28 = {
					Ssg8 = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Hit Chance"),
					Awp = ui.find("Aimbot", "Ragebot", "Selection", "AWP", "Hit Chance"),
					AutoSnipers = ui.find("Aimbot", "Ragebot", "Selection", "AutoSnipers", "Hit Chance"),
					R8 = ui.find("Aimbot", "Ragebot", "Selection", "R8 Revolver", "Hit Chance")
				}

				for k, v in pairs(t27) do
					t2.values[k] = {
						dmg = v:get(),
						hc = t28[k]:get()
					}
					v:set(v383)
					t28[k]:set(v382)
				end
			end
		end

		u120 = false

		function v121()
			-- upvalues: v90 (copy), u120 (ref), t1 (copy)
			local v388 = v90:get()

			if v388 ~= u120 then
				u120 = v388

				if not v388 then
					cvar.sv_maxunlag:float(0.2)
					t1.fakexyetensi:override()
					t1.fakexyetensi:disabled(false)
				else
					cvar.sv_maxunlag:float(0.4)
					t1.fakexyetensi:override(v90.amount:get())
					t1.fakexyetensi:disabled(true)
				end

				return
			end
		end

		function v122(p41)
			-- upvalues: v88 (copy)
			if v88:get() then
				local v390 = entity.get_local_player()

				if v390 and v390:is_alive() then
					if not (v390.m_vecVelocity.z > -500) then
						local v391 = v390:get_origin()
						local v392 = utils.trace_line(v391, vector(v391.x, v391.y, v391.z - 100)).fraction * 100

						if not (v392 < 20) then
							if v392 < 40 then
								p41.in_duck = 1
							end
						else
							p41.in_duck = 1
							p41.in_jump = 1
						end

						return
					end

					return
				end

				return
			end
		end

		v123 = t3.antiaim.conditions:combo("\f<person> Condition", {
			[1] = "\f<person> Standing",
			[2] = "\f<person-running> Moving",
			[3] = "\f<person-walking> Walking",
			[4] = "\f<person-hiking> Slow Walk",
			[5] = "\f<person-breastfeeding> Crouching",
			[6] = "\f<person-rays> Crouch Moving",
			[7] = "\f<person-falling> Air",
			[8] = "\f<person-digging> Air Duck"
		})

		function v124(p42)
			print_raw("\affd700FFAstryx \aFFFFFFF" .. p42)
		end

		function v125()
			-- upvalues: s3 (ref), n10 (ref), n9 (ref), v38 (copy), t8 (copy), n8 (copy)
			if entity.get_local_player() then
				local curtime = globals.curtime

				if curtime then
					if v38:get() then
						if curtime >= n9 then
							local v395 = t8[n10] or ""

							if v395 ~= s3 then
								common.set_clan_tag(v395)
								s3 = v395
							end

							n10 = n10 + 1

							if n10 > #t8 then
								n10 = 1
							end

							n9 = curtime + n8
						end

						return
					end

					if s3 ~= "" then
						common.set_clan_tag("")
						s3 = ""
						n10 = 1
						n9 = curtime
					end

					return
				end

				return
			end

			s3 = ""
			n10 = 1
			n9 = 0
		end

		local function v126()
			-- upvalues: u37 (ref), v39 (copy)
			if u37 then
				if not v39:get() then
					utils.console_exec("r_aspectratio 0")
				else
					utils.console_exec("r_aspectratio " .. u37:get() / 100)
				end

				return
			end
		end

		v39.b32:set_callback(function()
			-- upvalues: u37 (ref)
			u37:set(150)
		end)
		v39.b43:set_callback(function()
			-- upvalues: u37 (ref)
			u37:set(133)
		end)
		v39.b54:set_callback(function()
			-- upvalues: u37 (ref)
			u37:set(125)
		end)
		v39.b169:set_callback(function()
			-- upvalues: u37 (ref)
			u37:set(177)
		end)
		v39.b1610:set_callback(function()
			-- upvalues: u37 (ref)
			u37:set(160)
		end)
		v39:set_callback(v126)

		if u37 then
			u37:set_callback(v126)
		end
	end

	v127 = t3.antiaim.global:switch(ui.get_icon("mars") .. " Pitch mode", false, nil, function(p43)
		return {
			modes = p43:combo("Mode", {
				[1] = "Off",
				[2] = "Down",
				[3] = "Zero",
				[4] = "Minimal"
			}),
			customsld = p43:slider("Custom Value", -89, 89, 0)
		}
	end)

	function v128()
		-- upvalues: v127 (copy)
		local v397 = v127:get()
		local v398 = v127.modes:get()

		v127.modes:visibility(v397)
		v127.customsld:visibility(v397 and v398 == "Custom")
	end

	v127:set_callback(v128)
	v127.modes:set_callback(v128)
	v128()

	local v129 = t3.antiaim.global:switch(ui.get_icon("rotate") .. " Yaw Settings", false, nil, function(p44)
		return {
			yaw_amount = p44:slider(ui.get_icon("rotate") .. " Yaw Amount", -180, 180, 0)
		}
	end)

	v130 = t3.antiaim.global:switch(ui.get_icon("sliders") .. " Jitter Settings", false, nil, function(p45)
		return {
			mode = p45:combo(ui.get_icon("Sliders") .. "Mode", {
				[1] = "Disabled",
				[2] = "Center",
				[3] = "Offset",
				[4] = "Random",
				[5] = "3-Way",
				[6] = "5-Way"
			}),
			jittersettings = p45:combo("Jitter Settings", {
				[1] = "Default",
				[2] = "Custom"
			}),
			jittersliderL = p45:slider("Jitter Amount[L]", -180, 180, 0),
			jittersliderR = p45:slider("Jitter Amount[R]", -180, 180, 0),
			jitterdelay = p45:combo("Delay Mode", {
				[1] = "Default",
				[2] = "Normal",
				[3] = "Medium",
				[4] = "High",
				[5] = "Fluctate",
				[6] = "Random"
			}),
			delay_min = p45:slider("Delay Min", 1, 15, 1),
			delay_max = p45:slider("Delay Max", 1, 15, 15),
			fluctuate_time = p45:slider("Fluctuate Time (sec)", 1, 5, 2),
			offset = p45:slider("Offset", -180, 180, 0)
		}
	end)

	function v131()
		-- upvalues: v130 (copy)
		local v401 = v130.jittersettings:get()
		local v402 = v130.mode:get()
		local v403 = v401 == "Custom"
		local v404 = v401 == "Default"

		if v402 == "Offset" then
		end

		local v405 = v402 ~= "Disabled"

		v130.offset:visibility(v404)
		v130.jittersliderL:visibility(v405 and v403)
		v130.jittersliderR:visibility(v405 and v403)
		v130.jitterdelay:visibility(v405 and v403)

		local v406 = v130.jitterdelay:get()

		v130.delay_min:visibility(v405 and (v403 and (v406 == "Random" or v406 == "Fluctate")))
		v130.delay_max:visibility(v405 and (v403 and (v406 == "Random" or v406 == "Fluctate")))
		v130.fluctuate_time:visibility(v405 and (v403 and v406 == "Fluctate"))
	end

	v130:set_callback(v131)
	v130.mode:set_callback(v131)
	v130.jittersettings:set_callback(v131)
	v130.jitterdelay:set_callback(v131)

	local v132 = t3.antiaim.manuals:switch(ui.get_icon("child-reaching") .. " Safe Head", false, nil, function(p46)
		return {
			targets = p46:selectable(ui.get_icon("crosshairs") .. " Targers", {
				[1] = ui.get_icon("knife") .. " Safe Knife",
				[2] = ui.get_icon("bolt") .. " Safe Taser"
			}, true)
		}
	end)
	local v133 = t3.antiaim.baseys:combo("\f<satellite-dish> Yaw Base", {
		[1] = "\f<street-view> Local View",
		[2] = "\f<crosshairs> At Target"
	})

	v134 = t3.antiaim.manuals:switch(ui.get_icon("shield-halved") .. " Freestand", false, nil, function(p47)
		return {
			cond = p47:selectable(ui.get_icon("list-check") .. " Enable", {
				[1] = ui.get_icon("person") .. " Standing",
				[2] = ui.get_icon("person-running") .. " Moving",
				[3] = ui.get_icon("person-walking") .. " Slow Walk",
				[4] = ui.get_icon("person-breastfeeding") .. " Crouching",
				[5] = ui.get_icon("person-rays") .. " Crouch Moving",
				[6] = ui.get_icon("person-falling") .. " Air",
				[7] = ui.get_icon("person-digging") .. " Air Duck"
			}, true)
		}
	end)

	local v135 = t3.antiaim.manuals:combo("\f<compass> Manual Yaw", {
		[1] = "Off",
		[2] = "\f<arrow-left> Left",
		[3] = "\f<arrow-right> Right",
		[4] = "\f<arrow-down> Backward",
		[5] = "\f<arrow-up> Forward"
	})
	local v136 = t3.antiaim.manuals:switch("\f<arrows-spin> Avoid Backstab", false)

	local function v137(p48)
		-- upvalues: v134 (copy)
		if v134:get() then
			local v410 = v134.cond:get()

			if v410 then
				for _, v in ipairs(v410) do
					if p48 == v:gsub("^.-%s", "") then
						return true
					end
				end

				return false
			end

			return false
		end

		return false
	end

	v138 = t3.antiaim.builder:switch(ui.get_icon("person-burst") .. " Desync Mode", false, nil, function(p49)
		return {
			mode = p49:list(ui.get_icon("sliders") .. " Type", {
				[1] = "Static",
				[2] = "Jitter",
				[3] = "Random",
				[4] = "Sway"
			}),
			left = p49:slider("[L] Left Limit", 0, 60, 0),
			right = p49:slider("[R] Right Limit", 0, 60, 0),
			speed = p49:slider("Sway Speed", 1, 20, 5),
			options = p49:selectable(ui.get_icon("settings") .. "Options", {
				[1] = ui.get_icon("shuffle") .. " Jitter",
				[2] = ui.get_icon("refresh-cw") .. " Randomize Jitter",
				[3] = ui.get_icon("activity") .. " Anti Bruteforce"
			}, true)
		}
	end)
	v139 = t3.antiaim.builder:switch(ui.get_icon("shield") .. " Force Defensive", false, nil, function(p50)
		return {
			mode = p50:combo(ui.get_icon("bolt") .. " Mode", {
				[1] = "On Peek",
				[2] = "Always On",
				[3] = "Disabled"
			}),
			pitch = p50:combo(ui.get_icon("arrow-up") .. " Pitch", {
				[1] = "Static",
				[2] = "Switch",
				[3] = "Random",
				[4] = "Jitter",
				[5] = "Sway",
				[6] = "Slide"
			}),
			pitch_val = p50:slider("Pitch [MIN]", -89, 89, 0),
			pitch_val2 = p50:slider("Pitch [MAX]", -89, 89, 0),
			yaw = p50:combo(ui.get_icon("rotate") .. " Yaw", {
				[1] = "Sideways",
				[2] = "Side-based",
				[3] = "Spin",
				[4] = "Random",
				[5] = "Jitter",
				[6] = "Sway"
			}),
			yaw_val = p50:slider("Yaw [L]", -180, 180, 0),
			yaw_val2 = p50:slider("Yaw [R]", -180, 180, 0),
			yaw_side = p50:slider("Yaw Side-Based", -180, 180, 0),
			yaw_jitter = p50:slider("Yaw Jitter Range", -180, 180, 0),
			spin = p50:slider("Spin speed", 1, 20, 5)
		}
	end)
	v140 = t3.antiaim.builder:switch(ui.get_icon("clock") .. " Override Fake lag")
	v141 = t3.antiaim.builder:combo(ui.get_icon("align-justify") .. " Mode", {
		[1] = "Default",
		[2] = "Adaptive",
		[3] = "Fluctate",
		[4] = "Velocity",
		[5] = "Random"
	})
	v142 = t3.antiaim.builder:slider("Lag amount[MIN]", 0, 15, 15)
	v143 = t3.antiaim.builder:slider("Lag amount[MAX]", 0, 15, 15)
	v144 = t3.antiaim.builder:slider("Fluctate lag time", 1, 5, 1)
	v145 = t3.antiaim.builder:slider(ui.get_icon("exchange") .. "Amount", 0, 15, 15)
	n24 = 0
	u147 = false

	local function v148()
		-- upvalues: v140 (copy), v141 (copy), v145 (copy), v142 (copy), v143 (copy), v144 (copy)
		if v140:get() then
			v141:visibility(true)

			local v415 = v141:get()

			v145:visibility(v415 == "Default" or v415 == "Adaptive")
			v142:visibility(v415 == "Fluctate" or v415 == "Random")
			v143:visibility(v415 == "Fluctate" or v415 == "Random")
			v144:visibility(v415 == "Fluctate")

			return
		end

		v141:visibility(false)
		v145:visibility(false)
		v142:visibility(false)
		v143:visibility(false)
		v144:visibility(false)
	end

	v140:set_callback(v148)
	v141:set_callback(v148)
	v148()

	local v149 = t3.antiaim.extension:switch("\f<bomb> Air Lag", false, nil)

	t3.antiaim.extension:switch("\f<gauge> Slow Walk", false, nil)

	local function v150()
		-- upvalues: v139 (copy)
		v139.mode:get()

		local v416 = v139.pitch:get()
		local v417 = v139.yaw:get()
		local v418 = v416 == "Static"

		v139.pitch_val:visibility(true)
		v139.pitch_val2:visibility(not v418)

		local v419 = v417 == "Spin"
		local v420 = v417 == "Side-based"
		local v421 = v417 == "Jitter"

		v139.yaw_val:visibility(not v419 and (not v420 and not v421))
		v139.yaw_val2:visibility(not v419 and (not v420 and not v421))
		v139.yaw_side:visibility(v420)
		v139.yaw_jitter:visibility(v421)
		v139.spin:visibility(v419)
	end

	v139.pitch:set_callback(v150)
	v139.yaw:set_callback(v150)
	v150()

	local function v151()
		-- upvalues: v130 (copy)
		local v422 = v130.mode:get()

		v130.offset:visibility(v422 ~= "Disabled")
	end

	v130.mode:set_callback(v151)
	v151()

	function v152(p51)
		-- upvalues: v152 (copy)
		local v424

		if type(p51) ~= "table" then
			v424 = p51
		else
			v424 = {}

			for k, v in pairs(p51) do
				v424[v152(k)] = v152(v)
			end
		end

		return v424
	end

	t29 = {}

	for _, v in ipairs(t4) do
		t29[v] = {
			fakelag_amount = 15,
			pitch_mode = "Off",
			fakelag_mode = "Default",
			fakelag_timer = 1,
			fakelag_max = 15,
			fakelag_min = 1,
			fakelag_enable = false,
			desync_speed = 5,
			desync_right = 0,
			desync_left = 0,
			desync_mode = 1,
			desync_enable = false,
			yaw_fluctuate_time = 2,
			yaw_delay_max = 15,
			yaw_delay_min = 1,
			yaw_delay = "Default",
			yaw_right = 0,
			yaw_left = 0,
			yaw_settings = "Default",
			yaw_offset = 0,
			yaw_mode = "Disabled",
			yaw_enable = false,
			yaw_set_amount = 0,
			yaw_set_enable = false,
			pitch_custom = 0,
			pitch_enable = false,
			def_spin = 5,
			def_yaw_jitter = 0,
			def_yaw_side = 0,
			def_yaw_val2 = 0,
			def_yaw_val = 0,
			def_yaw = "Sideways",
			def_pitch_val2 = 0,
			def_pitch_val = 0,
			def_pitch = "Static",
			def_mode = "Disabled",
			def_enable = false,
			desync_options = {},
			HelpersAndexploits = {
				safe_knife = false,
				safe_taser = false,
				safe_head = false,
				air_lag = false,
				avoid_backstab = false,
				manual_yaw = 1,
				freestand_enable = false,
				freestand_cond = {}
			},
			misc = {
				gs_indicators_bg = false,
				gs_indicators_animated = false,
				gs_indicators_style = "Skeet",
				gs_indicators_enable = false,
				ping_spike_amount = 0,
				ping_spike_enable = false,
				strafe_disable_standalone = false,
				strafe_velocity = false,
				strafe_enable = false,
				unmute_enable = false,
				logs_enable = false,
				trashtalk_delay = 1,
				trashtalk_enable = false,
				clantag_enable = false,
				no_fall_damage = false,
				trashtalk_mode = {},
				logs_output = {},
				gs_indicators_select = {}
			},
			visual = {
				vm_enable = false,
				anim_ground = 1,
				anim_air = 1,
				anim_enable = false,
				scope_tshape = false,
				scope_gap = 8,
				scope_length = 60,
				hitmarker_wait = 0.3,
				scope_enable = false,
				dmg_offset = 30,
				vm_y = 10,
				dmg_enable = false,
				watermark_speed = 4,
				console_enable = false,
				watermark_mode = 1,
				watermark_text = 1,
				watermark_type = 1,
				watermark_enable = false,
				hitmarker_size = 12,
				hitmarker_gap = 6,
				hitmarker_fade = 0.25,
				aspect_enable = false,
				hitmarker_enable = false,
				vm_knife_left = false,
				vm_z = -10,
				aspect_value = 177,
				vm_x = 10,
				vm_fov = 38,
				vm_default = false,
				watermark_elements = {}
			},
			rage = {
				hc_ns_value = 50,
				hc_ns_enable = false,
				hc_air_value = 60,
				hc_air_enable = false,
				magic_key = false,
				dormant_min_damage = 0,
				dormant_hitchance = 0,
				dormant_enable = false,
				dormant_weapons = {},
				hc_air_weapons = {},
				hc_ns_weapons = {}
			},
			helpers = {
				fast_ladder = false,
				super_toss_predict = false,
				super_toss_fix_move = false,
				super_toss_enable = false
			}
		}
	end

	function v156(p52)
		return p52:gsub("^.-%s", "")
	end

	u157 = v156(v123:get())
	t30 = {
		visual = {},
		misc = {},
		rage = {},
		helpers = {},
		HelpersAndexploits = {}
	}

	function v159()
		-- upvalues: t30 (ref), v132 (copy), t1 (copy), v134 (copy), v135 (copy), v136 (copy), v149 (copy)
		t30 = t30 or {}
		t30.HelpersAndexploits = t30.HelpersAndexploits or {}

		local HelpersAndexploits = t30.HelpersAndexploits

		HelpersAndexploits.safe_head = v132:get()
		HelpersAndexploits.safe_taser = v132.targets:get()
		HelpersAndexploits.safe_knife = v132.targets:get()
		HelpersAndexploits.freestand_enable = t1.freestand:get()
		HelpersAndexploits.freestand_cond = v134.cond:get()
		HelpersAndexploits.manual_yaw = v135:get()
		HelpersAndexploits.avoid_backstab = v136:get()
		HelpersAndexploits.air_lag = v149:get()
	end

	function v160()
		-- upvalues: t30 (ref), v39 (copy), u37 (ref), v42 (copy), v56 (copy), t10 (copy), v70 (copy), v59 (copy), v71 (copy), v72 (copy), v76 (copy)
		t30 = t30 or {}
		t30.visual = t30.visual or {}

		local visual = t30.visual

		visual.aspect_enable = v39:get()
		visual.aspect_value = u37 and u37:get() or 177
		visual.vm_enable = v42:get()
		visual.vm_default = menu.render.viewmodel.default:get()
		visual.vm_fov = menu.render.viewmodel.fov:get()
		visual.vm_x = menu.render.viewmodel.x:get()
		visual.vm_y = menu.render.viewmodel.y:get()
		visual.vm_z = menu.render.viewmodel.z:get()
		visual.vm_knife_left = menu.render.viewmodel.opposite_knife:get()
		visual.watermark_enable = v56:get()
		visual.watermark_type = t10.type:get()
		visual.watermark_text = t10.text:get()
		visual.watermark_mode = t10.mode:get()
		visual.watermark_elements = t10.elements:get()
		visual.watermark_color1 = t10.cr1:get()
		visual.watermark_color2 = t10.cr2:get()
		visual.watermark_speed = t10.spd:get()

		local v430 = t10.cr1:get()
		local v431 = t10.cr2:get()

		visual.watermark_color1 = {
			[1] = v430.r,
			[2] = v430.g,
			[3] = v430.b,
			[4] = v430.a
		}
		visual.watermark_color2 = {
			[1] = v431.r,
			[2] = v431.g,
			[3] = v431.b,
			[4] = v431.a
		}
		visual.hitmarker_enable = v70:get()
		visual.hitmarker_wait = v70.wait:get()
		visual.hitmarker_fade = v70.fade:get()
		visual.hitmarker_gap = v70.gap:get()
		visual.hitmarker_size = v70.size:get()
		visual.hitmarker_color = v70.color:get()

		local v432 = v70.color:get()

		visual.hitmarker_color = {
			[1] = v432.r,
			[2] = v432.g,
			[3] = v432.b,
			[4] = v432.a
		}
		visual.dmg_enable = v59:get()
		visual.dmg_color = v59.color:get()
		visual.dmg_offset = v59.offset:get()
		visual.scope_enable = v71:get()
		visual.scope_color = v71.color:get()
		visual.scope_length = v71.length:get()
		visual.scope_gap = v71.gap:get()
		visual.scope_tshape = v71.tshape:get()
		visual.anim_enable = v72:get()
		visual.anim_air = v72.air:get()
		visual.anim_ground = v72.ground:get()
		visual.console_enable = v76:get()
		visual.console_color = v76.color:get()
	end

	function v161()
		-- upvalues: t30 (ref), v38 (copy), v61 (copy), v83 (copy), v84 (copy), v88 (copy), v89 (copy), v90 (copy), v91 (copy)
		t30 = t30 or {}
		t30.misc = t30.misc or {}

		local misc = t30.misc

		misc.clantag_enable = v38:get()
		misc.trashtalk_enable = v61:get()
		misc.trashtalk_delay = v61.delay:get()
		misc.trashtalk_mode = v61.mode:get()
		misc.logs_enable = v83:get()
		misc.logs_output = v83.output:get()
		misc.unmute_enable = v84:get()
		misc.no_fall_damage = v88:get()
		misc.strafe_enable = v89:get()
		misc.strafe_velocity = v89.velocity:get()
		misc.strafe_disable_standalone = v89.disable_standalone:get()
		misc.ping_spike_enable = v90:get()
		misc.ping_spike_amount = v90.amount:get()
		misc.gs_indicators_enable = v91:get()
		misc.gs_indicators_style = v91.style:get()
		misc.gs_indicators_select = v91.select:get()
		misc.gs_indicators_animated = v91.animated:get()
		misc.gs_indicators_color = v91.color:get()
		misc.gs_indicators_bg = v91.bg:get()
		misc.gs_indicators_bg_color = v91.bg_color:get()
	end

	function v162()
		-- upvalues: t30 (ref), v97 (copy), v98 (copy), v101 (copy), t20 (copy), v103 (copy), t22 (copy)
		t30 = t30 or {}
		t30.rage = t30.rage or {}

		local rage2 = t30.rage

		rage2.dormant_enable = v97:get()
		rage2.dormant_weapons = v97.gunselect:get()
		rage2.dormant_hitchance = v97.Dormanthitchance:get()
		rage2.dormant_min_damage = v97.dormantMinDamage:get()
		rage2.magic_key = v98:get()
		rage2.hc_air_enable = v101:get()
		rage2.hc_air_weapons = t20.weapons:get()
		rage2.hc_air_value = t20.value:get()
		rage2.hc_ns_enable = v103:get()
		rage2.hc_ns_weapons = t22.weapons:get()
		rage2.hc_ns_value = t22.value:get()
	end

	function v163()
		-- upvalues: t30 (ref), v93 (copy), t19 (copy), v96 (copy)
		t30 = t30 or {}
		t30.helpers = t30.helpers or {}

		local helpers = t30.helpers

		helpers.super_toss_enable = v93:get()
		helpers.super_toss_fix_move = t19.fix_move:get()
		helpers.super_toss_predict = t19.predict:get()
		helpers.fast_ladder = v96:get()
	end

	function v164(p53)
		-- upvalues: t29 (ref), v139 (copy), v127 (copy), v129 (copy), v130 (copy), v138 (copy), v140 (copy), v141 (copy), v145 (copy), v142 (copy), v143 (copy), v144 (copy)
		local v437 = t29[p53]

		if v437 then
			v437.def_enable = v139:get()
			v437.def_mode = v139.mode:get()
			v437.def_pitch = v139.pitch:get()
			v437.def_pitch_val = v139.pitch_val:get()
			v437.def_pitch_val2 = v139.pitch_val2:get()
			v437.def_yaw = v139.yaw:get()
			v437.def_yaw_val = v139.yaw_val:get()
			v437.def_yaw_val2 = v139.yaw_val2:get()
			v437.def_yaw_side = v139.yaw_side:get()
			v437.def_yaw_jitter = v139.yaw_jitter:get()
			v437.def_spin = v139.spin:get()
			v437.pitch_enable = v127:get()
			v437.pitch_mode = v127.modes:get()
			v437.pitch_custom = v127.customsld:get()
			v437.yaw_set_enable = v129:get()
			v437.yaw_set_amount = v129.yaw_amount:get()
			v437.yaw_enable = v130:get()
			v437.yaw_mode = v130.mode:get()
			v437.yaw_settings = v130.jittersettings:get()
			v437.yaw_offset = v130.offset:get()
			v437.yaw_left = v130.jittersliderL:get()
			v437.yaw_right = v130.jittersliderR:get()
			v437.yaw_delay = v130.jitterdelay:get()
			v437.yaw_delay_min = v130.delay_min:get()
			v437.yaw_delay_max = v130.delay_max:get()
			v437.yaw_fluctuate_time = v130.fluctuate_time:get()
			v437.desync_enable = v138:get()
			v437.desync_mode = v138.mode:get()
			v437.desync_left = v138.left:get()
			v437.desync_right = v138.right:get()
			v437.desync_speed = v138.speed:get()
			v437.desync_options = v138.options:get()
			v437.fakelag_enable = v140:get()
			v437.fakelag_mode = v141:get()
			v437.fakelag_amount = v145:get()
			v437.fakelag_min = v142:get()
			v437.fakelag_max = v143:get()
			v437.fakelag_timer = v144:get()

			return
		end
	end

	function v165(p54)
		-- upvalues: t29 (ref), v129 (copy), v127 (copy), v128 (copy), v130 (copy), v138 (copy), v139 (copy), v140 (copy), v141 (copy), v145 (copy), v142 (copy), v143 (copy), v144 (copy)
		local v439 = t29[p54]

		if v439 then
			if v439.yaw_set_enable ~= nil then
				v129:set(v439.yaw_set_enable)
			end

			if v439.yaw_set_amount ~= nil then
				v129.yaw_amount:set(v439.yaw_set_amount)
			end

			if v439.pitch_enable ~= nil then
				v127:set(v439.pitch_enable)
			end

			if v439.pitch_mode ~= nil then
				v127.modes:set(v439.pitch_mode)
			end

			if v439.pitch_custom ~= nil then
				v127.customsld:set(v439.pitch_custom)
			end

			v128()
			v130:set(v439.yaw_enable)
			v130.mode:set(v439.yaw_mode)
			v130.jittersettings:set(v439.yaw_settings)
			v130.offset:set(v439.yaw_offset)
			v130.jittersliderL:set(v439.yaw_left)
			v130.jittersliderR:set(v439.yaw_right)
			v130.jitterdelay:set(v439.yaw_delay)
			v130.delay_min:set(v439.yaw_delay_min)
			v130.delay_max:set(v439.yaw_delay_max)
			v130.fluctuate_time:set(v439.yaw_fluctuate_time)
			v138:set(v439.desync_enable)
			v138.mode:set(v439.desync_mode)
			v138.left:set(v439.desync_left)
			v138.right:set(v439.desync_right)
			v138.speed:set(v439.desync_speed)

			if v439.desync_options ~= nil then
				v138.options:set(v439.desync_options)
			end

			v139:set(v439.def_enable)
			v139.mode:set(v439.def_mode)
			v139.pitch:set(v439.def_pitch)
			v139.pitch_val:set(v439.def_pitch_val)
			v139.pitch_val2:set(v439.def_pitch_val2)
			v139.yaw:set(v439.def_yaw)
			v139.yaw_val:set(v439.def_yaw_val)
			v139.yaw_val2:set(v439.def_yaw_val2)
			v139.yaw_side:set(v439.def_yaw_side or 0)
			v139.yaw_jitter:set(v439.def_yaw_jitter)
			v139.spin:set(v439.def_spin)

			if v439.fakelag_enable ~= nil then
				v140:set(v439.fakelag_enable)
			end

			if v439.fakelag_mode ~= nil then
				v141:set(v439.fakelag_mode)
			end

			if v439.fakelag_amount ~= nil then
				v145:set(v439.fakelag_amount)
			end

			if v439.fakelag_min ~= nil then
				v142:set(v439.fakelag_min)
			end

			if v439.fakelag_max ~= nil then
				v143:set(v439.fakelag_max)
			end

			if v439.fakelag_timer ~= nil then
				v144:set(v439.fakelag_timer)
			end

			return
		end
	end

	function v166()
		-- upvalues: t30 (ref), v132 (copy), t1 (copy), v135 (copy), v136 (copy), v149 (copy)
		t30 = t30 or {}
		t30.HelpersAndexploits = t30.HelpersAndexploits or {}

		local HelpersAndexploits = t30.HelpersAndexploits

		if HelpersAndexploits then
			v132:set(HelpersAndexploits.safe_head)
			v132.targets:set(HelpersAndexploits.safe_taser and HelpersAndexploits.safe_knife)
			t1.freestand:set(HelpersAndexploits.freestand_enable)
			v135:set(HelpersAndexploits.manual_yaw)
			v136:set(HelpersAndexploits.avoid_backstab)
			v149:set(HelpersAndexploits.air_lag)

			return
		end
	end

	function v167()
		-- upvalues: t30 (ref), v39 (copy), u37 (ref), v42 (copy), v70 (copy), v56 (copy), t10 (copy), v59 (copy), v71 (copy), v72 (copy), v76 (copy)
		local visual = t30.visual

		if visual then
			v39:set(visual.aspect_enable)

			if u37 then
				u37:set(visual.aspect_value)
			end

			v42:set(visual.vm_enable)
			menu.render.viewmodel.default:set(visual.vm_default)
			menu.render.viewmodel.fov:set(visual.vm_fov)
			menu.render.viewmodel.x:set(visual.vm_x)
			menu.render.viewmodel.y:set(visual.vm_y)
			menu.render.viewmodel.z:set(visual.vm_z)
			menu.render.viewmodel.opposite_knife:set(visual.vm_knife_left)

			if visual.hitmarker_enable ~= nil then
				v70:set(visual.hitmarker_enable)
			end

			if visual.hitmarker_wait ~= nil then
				v70.wait:set(visual.hitmarker_wait)
			end

			if visual.hitmarker_fade ~= nil then
				v70.fade:set(visual.hitmarker_fade)
			end

			if visual.hitmarker_gap ~= nil then
				v70.gap:set(visual.hitmarker_gap)
			end

			if visual.hitmarker_size ~= nil then
				v70.size:set(visual.hitmarker_size)
			end

			if visual.hitmarker_color then
				v70.color:set(color(visual.hitmarker_color[1], visual.hitmarker_color[2], visual.hitmarker_color[3],
					visual.hitmarker_color[4]))
			end

			local hitmarker_color = visual.hitmarker_color

			if hitmarker_color then
				v70.color:set(color(hitmarker_color[1], hitmarker_color[2], hitmarker_color[3], hitmarker_color[4]))
			end

			v56:set(visual.watermark_enable)
			t10.type:set(visual.watermark_type)
			t10.text:set(visual.watermark_text)
			t10.mode:set(visual.watermark_mode)
			t10.elements:set(visual.watermark_elements)
			t10.cr1:set(visual.watermark_color1)
			t10.cr2:set(visual.watermark_color2)
			t10.spd:set(visual.watermark_speed)

			if visual.watermark_color1 then
				t10.cr1:set(color(visual.watermark_color1[1], visual.watermark_color1[2], visual.watermark_color1[3],
					visual.watermark_color1[4]))
			end

			if visual.watermark_color2 then
				t10.cr2:set(color(visual.watermark_color2[1], visual.watermark_color2[2], visual.watermark_color2[3],
					visual.watermark_color2[4]))
			end

			v59:set(visual.dmg_enable)
			v59.color:set(visual.dmg_color)
			v59.offset:set(visual.dmg_offset)
			v71:set(visual.scope_enable)
			v71.color:set(visual.scope_color)
			v71.length:set(visual.scope_length)
			v71.gap:set(visual.scope_gap)
			v71.tshape:set(visual.scope_tshape)
			v72:set(visual.anim_enable)
			v72.air:set(visual.anim_air)
			v72.ground:set(visual.anim_ground)
			v76:set(visual.console_enable)
			v76.color:set(visual.console_color)

			return
		end
	end

	function v168()
		-- upvalues: t30 (ref), v38 (copy), v61 (copy), v83 (copy), v84 (copy), v88 (copy), v89 (copy), v90 (copy), v91 (copy)
		local misc = t30.misc

		if misc then
			v38:set(misc.clantag_enable)
			v61:set(misc.trashtalk_enable)
			v61.delay:set(misc.trashtalk_delay)
			v61.mode:set(misc.trashtalk_mode)
			v83:set(misc.logs_enable)
			v83.output:set(misc.logs_output)
			v84:set(misc.unmute_enable)
			v88:set(misc.no_fall_damage)

			if misc.strafe_enable ~= nil then
				v89:set(misc.strafe_enable)
			end

			v89.velocity:set(misc.strafe_velocity)
			v89.disable_standalone:set(misc.strafe_disable_standalone)
			v90:set(misc.ping_spike_enable)
			v90.amount:set(misc.ping_spike_amount)

			if misc.gs_indicators_enable ~= nil then
				v91:set(misc.gs_indicators_enable)
			end

			if misc.gs_indicators_style then
				v91.style:set(misc.gs_indicators_style)
			end

			if misc.gs_indicators_select then
				v91.select:set(misc.gs_indicators_select)
			end

			if misc.gs_indicators_animated ~= nil then
				v91.animated:set(misc.gs_indicators_animated)
			end

			if misc.gs_indicators_color then
				v91.color:set(misc.gs_indicators_color)
			end

			if misc.gs_indicators_bg ~= nil then
				v91.bg:set(misc.gs_indicators_bg)
			end

			if misc.gs_indicators_bg_color then
				v91.bg_color:set(misc.gs_indicators_bg_color)
			end

			return
		end
	end

	function v169()
		-- upvalues: t30 (ref), v97 (copy), v98 (copy), v101 (copy), t20 (copy), v103 (copy), t22 (copy)
		local rage3 = t30.rage

		if rage3 then
			v97:set(rage3.dormant_enable)
			v97.gunselect:set(rage3.dormant_weapons)
			v97.Dormanthitchance:set(rage3.dormant_hitchance)
			v97.dormantMinDamage:set(rage3.dormant_min_damage)
			v98:set(rage3.magic_key)
			v101:set(rage3.hc_air_enable)
			t20.weapons:set(rage3.hc_air_weapons)
			t20.value:set(rage3.hc_air_value)
			v103:set(rage3.hc_ns_enable)
			t22.weapons:set(rage3.hc_ns_weapons)
			t22.value:set(rage3.hc_ns_value)

			return
		end
	end

	function v170()
		-- upvalues: t30 (ref), v93 (copy), t19 (copy), v96 (copy)
		local helpers = t30.helpers

		if helpers then
			v93:set(helpers.super_toss_enable)
			t19.fix_move:set(helpers.super_toss_fix_move)
			t19.predict:set(helpers.super_toss_predict)

			if helpers.fast_ladder ~= nil then
				v96:set(helpers.fast_ladder)
			end

			return
		end
	end

	local function v171()
		-- upvalues: s1 (ref), t1 (copy), n3 (ref), n4 (copy)
		local v446 = entity.get_local_player()

		if v446 then
			local m_vecVelocity = v446.m_vecVelocity

			if m_vecVelocity then
				local v448 = math.sqrt((m_vecVelocity.x or 0) ^ 2 + (m_vecVelocity.y or 0) ^ 2)
				local v449 = v446.m_fFlags or 0
				local v450 = v446.m_flDuckAmount or 0
				local v451 = bit.band(v449, 1) == 1
				local s6 = "Standing"

				if not t1.aa_slowwalk or not t1.aa_slowwalk:get() then
					if v451 then
						if not (v450 > 0.7) then
							if not (v448 > 20) or not (v448 < 110) then
								if v448 >= 110 then
									s6 = "Moving"
								end
							else
								s6 = "Walking"
							end
						else
							s6 = v448 > 15 and "Crouch Moving" or "Crouching"
						end
					else
						s6 = v450 > 0.7 and "Air Duck" or "Air"
					end
				else
					s6 = "Slow Walk"
				end

				if s6 == s1 then
					n3 = 0
				else
					n3 = n3 + 1

					if n3 >= n4 then
						s1 = s6
						n3 = 0
					end
				end

				return s1
			end

			return s1
		end

		return s1
	end
	local function v172(p55)
		-- upvalues: v96 (copy)
		if v96:get() then
			local v454 = entity.get_local_player()

			if v454 then
				if v454.m_MoveType == 9 then
					p55.view_angles.y = math.floor(p55.view_angles.y + 0.5)

					if not (p55.forwardmove > 0) then
						if p55.forwardmove < 0 then
							p55.view_angles.x = 89
							p55.in_moveleft = 1
							p55.in_moveright = 0
							p55.in_forward = 1
							p55.in_back = 0

							if p55.sidemove ~= 0 then
								if not (p55.sidemove < 0) then
									if p55.sidemove < 0 then
										p55.view_angles.y = p55.view_angles.y + 30
									end
								else
									p55.view_angles.y = p55.view_angles.y + 150
								end
							else
								p55.view_angles.y = p55.view_angles.y + 90
							end
						end
					elseif p55.view_angles.x < 45 then
						p55.view_angles.x = 89
						p55.in_moveright = 1
						p55.in_moveleft = 0
						p55.in_forward = 0
						p55.in_back = 1

						if p55.sidemove ~= 0 then
							if not (p55.sidemove < 0) then
								if p55.sidemove > 0 then
									p55.view_angles.y = p55.view_angles.y + 30
								end
							else
								p55.view_angles.y = p55.view_angles.y + 150
							end
						else
							p55.view_angles.y = p55.view_angles.y + 90
						end
					end
				end

				return
			end

			return
		end
	end

	v123:set_callback(function()
		-- upvalues: v156 (copy), v123 (copy), v164 (copy), u157 (ref), v165 (copy)
		local v455 = v156(v123:get())

		v164(u157)
		v165(v455)
		u157 = v455
	end)

	local function v173(p56)
		local v457 = p56 % 360

		if not (v457 > 180) then
			if v457 < -180 then
				v457 = v457 + 360
			end
		else
			v457 = v457 - 360
		end

		return v457
	end
	local function v174(p57)
		local tickcount = globals.tickcount

		p57._lr_state = p57._lr_state or {
			next_switch = 0,
			side = 0,
			next_stage_switch = 0,
			stage = 1
		}

		local _lr_state = p57._lr_state
		local v461 = p57.yaw_delay or "Default"
		local n25

		if v461 ~= "Normal" then
			if v461 ~= "Medium" then
				if v461 ~= "High" then
					if v461 ~= "Fluctate" then
						if v461 ~= "Random" then
							n25 = 1
						else
							n25 = math.random(p57.yaw_delay_min or 1, p57.yaw_delay_max or 15)
						end
					else
						if not _lr_state.fluct then
							_lr_state.fluct = false
						end

						_lr_state.fluct = not _lr_state.fluct

						if not _lr_state.fluct then
							n25 = p57.yaw_delay_max or 15
						else
							n25 = p57.yaw_delay_min or 1
						end
					end
				else
					n25 = 20
				end
			else
				n25 = 8
			end
		else
			n25 = 4
		end

		local v463 = math.max(1, n25 * 2)

		if tickcount >= _lr_state.next_switch then
			_lr_state.side = _lr_state.side == 0 and 1 or 0
			_lr_state.next_switch = tickcount + v463
		end

		local v464 = false

		if p57.yaw_randomization and p57.yaw_randomization > 0 then
			v464 = not (math.random(0, 100) >= p57.yaw_randomization)
		end

		local side = _lr_state.side

		if v464 then
			side = math.random(0, 1) == 0 and 0 or 1
		end

		if p57.yaw_settings ~= "Custom" then
			local v466 = p57.yaw_offset or 0

			return side == 1 and v466 or -v466
		end

		if side ~= 1 then
			return p57.yaw_left or 0
		end

		return p57.yaw_right or 0
	end

	events.createmove:set(function(p58)
		-- upvalues: v116 (copy), v121 (copy), v119 (copy), v122 (copy), v172 (copy), v98 (copy), v117 (copy), v118 (copy), v171 (copy), v101 (copy), t20 (copy), t21 (copy), t1 (copy), t29 (ref), t9 (copy), v132 (copy), v149 (copy), v137 (copy), v174 (copy), v133 (copy), u11 (ref), v136 (copy), v135 (copy), v129 (copy), v89 (copy), v130 (copy), v173 (copy), n2 (ref), v93 (copy), u94 (ref), t19 (copy), v95 (copy), v140 (copy), v141 (copy), v145 (copy), v143 (copy), v142 (copy), n24 (ref), v144 (copy), u147 (ref), n7 (ref), n6 (ref)
		v116()
		v121()
		v119()
		v122(p58)
		v172(p58)

		if not v98:get() then
			v118()
		else
			v117()
		end

		local v468 = entity.get_local_player()

		if v468 then
			local v469 = v171()

			if v101:get() then
				local v470 = t20.weapons:get()
				local v471 = v469 == "Air" or v469 == "Air Duck"

				if v470 and #v470 > 0 then
					local v472 = t20.value:get()

					local function v473(p59)
						-- upvalues: v470 (copy)
						for _, v in ipairs(v470) do
							if v == p59 then
								return true
							end
						end

						return false
					end
					local function v474(p60, p61)
						-- upvalues: v471 (copy), v473 (copy), t21 (copy), v472 (copy)
						if p60 then
							if not v471 or not v473(p61) and not v473("Global") then
								if t21[p61] ~= nil then
									p60:override(t21[p61])
									t21[p61] = nil
								end
							else
								if t21[p61] == nil then
									t21[p61] = p60:get()
								end

								p60:override(v472)
							end

							return
						end
					end

					local hitchance = t1.hitchance

					v474(hitchance.global, "Global")
					v474(hitchance.awp, "AWP")
					v474(hitchance.scout, "SSG-08")
					v474(hitchance.autosnipers, "AutoSnipers")
					v474(hitchance.rifles, "Rifles")
					v474(hitchance.pistols, "Pistols")
				end
			end

			local v476 = t29[v469]

			if v476 then
				if not v476.pitch_enable then
					t1.aa_pitch:override()
					rage.antiaim:override_hidden_pitch(0)
				else
					local pitch_mode = v476.pitch_mode

					if pitch_mode ~= "Off" then
						if pitch_mode ~= "Down" then
							if pitch_mode ~= "Zero" then
								if pitch_mode == "Minimal" then
									t1.aa_pitch:override("Down")
								end
							else
								t1.aa_pitch:override("Disabled")
								rage.antiaim:override_hidden_pitch(0)
							end
						else
							t1.aa_pitch:override("Down")
						end
					else
						t1.aa_pitch:override("Disabled")
					end
				end

				t9.command_number = p58.command_number
				t9.choked_commands = p58.choked_commands

				local v478 = v468.m_nTickBase or 0

				if t9.command_number ~= 0 then
					t9.ticks_processed = math.clamp(math.abs(v478 - t9.tickbase_difference), 0,
						t9.max_process_ticks - t9.choked_commands)
					t9.tickbase_difference = math.max(v478, t9.tickbase_difference)
					t9.command_number = 0
				end

				if v132:get() and not v149:get() then
					local v479 = v132.targets:get()

					if not v479 or #v479 == 0 then
						return
					end

					local v480 = false
					local v481 = false

					for _, v in ipairs(v479) do
						local v484 = v:gsub("^.-%s", "")

						if v484 ~= "Safe Knife" then
							if v484 == "Safe Taser" then
								v481 = true
							end
						else
							v480 = true
						end
					end

					local v485 = v468:get_player_weapon()

					if v485 then
						local v486 = v485:get_classname()
						local v487 = v486 and v486:find("Knife")
						local v488 = v486 == "CWeaponTaser"

						if (v469 == "Air" or v469 == "Air Duck") and (v480 and v487 or v481 and v488) then
							t1.aa_yaw_offset:override(0)
							t1.aa_modifier:override("Disabled")
							t1.aa_modifier_offset:override(0)
							t1.body_left:override(0)
							t1.body_right:override(0)
							rage.antiaim:override_hidden_pitch(0)
							rage.antiaim:override_hidden_yaw_offset(0)
							t1.aa_hidden:override(false)

							return
						end
					end
				end

				local v489 = v137(v469)

				if t1.freestand then
					if v489 then
						t1.aa_hidden:override(false)
						t1.aa_modifier:override("Disabled")
					end

					t1.freestand:override(v489)
				end

				local n26 = 0

				if not v476.yaw_enable then
					if not v489 then
						t1.aa_modifier:override("Disabled")
						t1.aa_modifier_offset:override(0)
					end
				else
					if v476.yaw_delay ~= "Default" then
					end

					v174(v476)

					local v491 = v476._lr_state.side == 1 and 1 or -1

					if v476.yaw_enable and v476.yaw_delay ~= "Default" then
						n26 = v174(v476)
					end

					local yaw_mode = v476.yaw_mode

					if not v476.yaw_enable or v476.yaw_delay == "Default" then
						if yaw_mode ~= "Disabled" then
							if yaw_mode ~= "Center" then
								if yaw_mode ~= "Offset" then
									if yaw_mode ~= "Random" then
										if yaw_mode ~= "3-Way" then
											if yaw_mode == "5-Way" then
												if v476.yaw_settings ~= "Custom" then
													t1.aa_modifier:override("Offset")

													local v493 = v476.yaw_offset or 0
													local t31 = {
														[1] = nil,
														[2] = nil,
														[3] = 0,
														[1] = -v493,
														[2] = -v493 / 2,
														[4] = v493 / 2,
														[5] = v493
													}

													t1.aa_modifier_offset:override(t31[globals.tickcount % 5 + 1])
												else
													t1.aa_modifier:override("Center")

													local v495 = v476.yaw_left or 0
													local v496 = v476.yaw_right or 0
													local t32 = {
														[1] = nil,
														[2] = nil,
														[3] = 0,
														[1] = v495,
														[2] = v495 / 2,
														[4] = v496 / 2,
														[5] = v496
													}

													t1.aa_modifier_offset:override(t32[globals.tickcount % 5 + 1])
												end
											end
										elseif v476.yaw_settings ~= "Custom" then
											t1.aa_modifier:override("Offset")

											local v498 = v476.yaw_offset or 0
											local t33 = {
												[1] = nil,
												[2] = 0,
												[1] = -v498,
												[3] = v498
											}

											t1.aa_modifier_offset:override(t33[globals.tickcount % 3 + 1])
										else
											t1.aa_modifier:override("Center")

											local v500 = v476.yaw_left or 0
											local v501 = v476.yaw_right or 0
											local t34 = {
												[1] = nil,
												[2] = 0,
												[1] = v500,
												[3] = v501
											}

											t1.aa_modifier_offset:override(t34[globals.tickcount % 3 + 1])
										end
									elseif v476.yaw_settings ~= "Custom" then
										t1.aa_modifier:override("Offset")

										local v503 = v476.yaw_offset or 0

										t1.aa_modifier_offset:override(math.random(-v503, v503))
									else
										t1.aa_modifier:override("Center")

										local v504 = v476.yaw_left or 0
										local v505 = v476.yaw_right or 0

										t1.aa_modifier_offset:override(math.random(math.min(v504, v505),
											math.max(v504, v505)))
									end
								elseif v476.yaw_settings ~= "Custom" then
									t1.aa_modifier:override("Offset")

									local v506 = v476.yaw_offset or 0
									local v507 = v476._lr_state.side == 1 and v506 or -v506

									t1.aa_modifier_offset:override(v507)
								else
									t1.aa_modifier:override("Center")

									if not v476.yaw_left then
									end

									if not v476.yaw_right then
									end

									local v508

									if v476._lr_state.side ~= 1 then
										v508 = v476.yaw_left or 0
									else
										v508 = v476.yaw_right or 0
									end

									t1.aa_modifier_offset:override(v508)
								end
							else
								t1.aa_modifier:override("Center")

								if v476.yaw_settings ~= "Custom" then
									t1.aa_modifier_offset:override(0)
								else
									local v509 = v476.yaw_right or 0
									local v510 = v476.yaw_left or 0
									local v511 = v491 == 1 and v509 or -v510

									t1.aa_modifier_offset:override(v511)
								end
							end
						else
							t1.aa_modifier:override("Disabled")
							t1.aa_modifier_offset:override(0)
						end
					else
						t1.aa_modifier:override("Disabled")
						t1.aa_modifier_offset:override(0)
					end
				end

				local v512 = v133:get():gsub("^.-%s", "")

				if v512 ~= u11 then
					if v512 ~= "Local View" then
						if v512 == "At Target" then
							t1.aa_yaw_base:override("At Target")
						end
					else
						t1.aa_yaw_base:override("Local view")
					end

					u11 = v512
				end

				local v513 = false
				local v514 = entity.get_local_player()

				if v136:get() and v514 then
					local v515 = entity.get_players(true)

					for _, v in ipairs(v515) do
						if v and v:is_alive() then
							local v518 = v:get_player_weapon()

							if v518 then
								local v519 = v518:get_classname()

								if v519 then
									local v520 = v519:find("Knife")
									local v521 = v519 == "CWeaponTaser"
									local v522 = v519 == "CWeaponGlock"

									if (v520 or v521 or v522) and (v514:get_origin() - v:get_origin()):length() < 150 then
										v513 = true

										break
									end
								end
							end
						end
					end
				end

				local v523 = v135:get():gsub("^.-%s", "")

				t1.aa_yaw:override("Backward")

				local n27 = 0
				local n28 = 0

				if v476.yaw_set_enable then
					n27 = v129.yaw_amount:get()
				end

				if v523 ~= "Left" then
					if v523 ~= "Right" then
						if v523 ~= "Forward" then
							if v523 == "Backward" or v523 == "Off" then
								n28 = 0
							end
						else
							n28 = 180
						end
					else
						n28 = 90
					end
				else
					n28 = -90
				end

				local v526 = v514.m_vecVelocity:length2d()

				if not v89.velocity:get() then
					t1.strafe_smooth:override()
				else
					v476.lerp_velocity = v476.lerp_velocity or 0
					v476.lerp_velocity = v476.lerp_velocity + ((v526 > 5 and v526 / 20 or 0) - v476.lerp_velocity) * 0.33

					if v476.lerp_velocity ~= 0 then
						t1.strafe_smooth:override(math.clamp(35 / (0.08 * v476.lerp_velocity), 17.5, 100))
					end
				end

				if not v89.disable_standalone:get() then
					t1.strafe:override()
				else
					t1.strafe:override(not (v526 <= 5))
				end

				if v149:get() then
					local v527 = v514.m_fFlags or 0

					if bit.band(v527, 1) == 1 then
						t1.dt_lag:override()
					elseif not ((p58.choked_commands or 0) < 17) then
						t1.dt_lag:override()
					else
						t1.dt_lag:override("Adaptive")
						rage.exploit:force_teleport()
						rage.exploit:force_charge()
					end
				end

				if not v513 then
					if not v130:get() then
						t1.aa_manual:override(n27 + n28)
					else
						t1.aa_manual:override(n27 + n28 + n26)
					end
				else
					t1.aa_manual:override(180)
				end

				local v528 = false

				if v476 and v476.def_enable then
					if v476.def_mode ~= "Always On" then
						if v476.def_mode == "On Peek" then
							v528 = rage.exploit:get()
						end
					else
						v528 = true
					end
				end

				if not v476.def_enable or v476.def_mode ~= "Always On" then
					t1.dt_lag:override()
				else
					t1.dt_lag:override("Always on")
				end

				if not v476.desync_enable and not v528 then
					t1.aa_bodyyaw:override()
				else
					t1.aa_bodyyaw:override(true)
				end

				v476._desync_random_next = v476._desync_random_next or 0
				v476._desync_random_l = v476._desync_random_l or 0
				v476._desync_random_r = v476._desync_random_r or 0

				if not v476.desync_enable or v528 then
					if not v528 then
						t1.body_left:override()
						t1.body_right:override()
						t1.body_options:override()
					end
				else
					local v529 = math.floor(v476.desync_left or 0)
					local v530 = math.floor(v476.desync_right or 0)
					local v531 = v476.desync_mode or 1
					local v532 = v529

					if v531 ~= 1 then
						if v531 ~= 2 then
							if v531 ~= 3 then
								if v531 == 4 then
									local v533 = v476.desync_speed or 5
									local v534 = math.abs(math.sin(globals.curtime * v533))

									v532 = math.floor(v534 * v529)
									v530 = math.floor(v534 * v530)
								end
							else
								if globals.curtime >= v476._desync_random_next then
									v476._desync_random_l = math.random(0, v529)
									v476._desync_random_r = math.random(0, v530)
									v476._desync_random_next = globals.curtime + 0.15
								end

								v532 = v476._desync_random_l
								v530 = v476._desync_random_r
							end
						else
							if globals.tickcount % 2 == 0 then
								v476._desync_jitter = not v476._desync_jitter
							end

							if not v476._desync_jitter then
								v532 = v530
								v530 = v529
							else
								v532 = v529
							end
						end
					else
						v532 = v529
					end

					local desync_options = v476.desync_options
					local t35 = {}

					if desync_options and #desync_options > 0 then
						for _, v in ipairs(desync_options) do
							local v539 = v:gsub("^.-%s", "")

							if v539 ~= "Jitter" then
								if v539 ~= "Randomize Jitter" then
									if v539 == "Anti Bruteforce" then
										table.insert(t35, "Anti Bruteforce")
									end
								else
									table.insert(t35, "Randomize Jitter")
								end
							else
								table.insert(t35, "Jitter")
							end
						end
					end

					if not (#t35 > 0) then
						t1.body_options:override()
					else
						t1.body_options:override(t35)
					end

					local v540 = math.clamp(v532, 0, 60)
					local v541 = math.clamp(v530, 0, 60)

					t1.body_left:override(v540)
					t1.body_right:override(v541)
				end

				if v476 and v476.def_enable then
					if v476.def_mode == "Always On" or v476.def_mode == "On Peek" and rage.exploit:get() then
						t1.aa_hidden:override(true)

						if globals.tickcount % 2 == 0 then
						end

						local def_yaw_val = v476.def_yaw_val
						local def_yaw_val2 = v476.def_yaw_val2
						local def_yaw_side = v476.def_yaw_side
						local def_pitch_val = v476.def_pitch_val
						local def_pitch_val2 = v476.def_pitch_val2

						if def_pitch_val2 < def_pitch_val then
							local v547 = def_pitch_val

							def_pitch_val = def_pitch_val2
							def_pitch_val2 = v547
						end

						if v476.def_pitch ~= "Static" then
							if v476.def_pitch ~= "Switch" then
								if v476.def_pitch ~= "Jitter" then
									if v476.def_pitch ~= "Random" then
										if v476.def_pitch ~= "Sway" then
											if v476.def_pitch == "Slide" then
												v476._slide = v476._slide or def_pitch_val
												v476._slide = v476._slide + 0.5

												if def_pitch_val2 < v476._slide then
													v476._slide = def_pitch_val
												end

												rage.antiaim:override_hidden_pitch(v476._slide)
											end
										else
											local v548 = (def_pitch_val2 - def_pitch_val) / 2
											local v549 = (def_pitch_val2 + def_pitch_val) / 2
											local v550 = math.sin(globals.curtime * 2) * v548

											rage.antiaim:override_hidden_pitch(v549 + v550)
										end
									else
										rage.antiaim:override_hidden_pitch(math.random(def_pitch_val, def_pitch_val2))
									end
								else
									if globals.tickcount % 4 == 0 then
										v476._pitch_jitter = not v476._pitch_jitter
									end

									local v551 = v476._pitch_jitter and def_pitch_val or def_pitch_val2

									rage.antiaim:override_hidden_pitch(v551)
								end
							else
								if globals.tickcount % 6 == 0 then
									v476._pitch_switch = not v476._pitch_switch
								end

								rage.antiaim:override_hidden_pitch(v476._pitch_switch and def_pitch_val or def_pitch_val2)
							end
						else
							rage.antiaim:override_hidden_pitch(v476.def_pitch_val)
						end

						if v476.def_yaw ~= "Sideways" then
							if v476.def_yaw ~= "Side-based" then
								if v476.def_yaw ~= "Spin" then
									if v476.def_yaw ~= "Random" then
										if v476.def_yaw ~= "Jitter" then
											if v476.def_yaw == "Sway" then
												local v552 = math.min(def_yaw_val, def_yaw_val2)
												local v553 = math.max(def_yaw_val, def_yaw_val2)
												local v554 = (v553 - v552) / 2
												local v555 = (v553 + v552) / 2
												local v556 = math.sin(globals.curtime * 3) * v554

												rage.antiaim:override_hidden_yaw_offset(v173(v555 + v556))
											end
										else
											v476._yaw_jitter = v476._yaw_jitter or false

											if globals.tickcount % 2 == 0 then
												v476._yaw_jitter = not v476._yaw_jitter
											end

											local v557 = v476.def_yaw_jitter or 0
											local v558 = v476._yaw_jitter and v557 or -v557

											rage.antiaim:override_hidden_yaw_offset(v173(v558))
										end
									else
										local v559 = math.min(def_yaw_val, def_yaw_val2)
										local v560 = math.max(def_yaw_val, def_yaw_val2)
										local v561 = utils.random_int(v559, v560)

										rage.antiaim:override_hidden_yaw_offset(v173(v561))
									end
								else
									n2 = (n2 + v476.def_spin * 4) % 360
									rage.antiaim:override_hidden_yaw_offset(n2 - 180)
								end
							else
								rage.antiaim:override_hidden_yaw_offset(def_yaw_side)
							end
						else
							v476._side = v476._side or false

							if globals.tickcount % 2 == 0 then
								v476._side = not v476._side
							end

							local v562 = v476._side and def_yaw_val or def_yaw_val2

							rage.antiaim:override_hidden_yaw_offset(v173(v562))
						end
					else
						t1.aa_hidden:override(false)
					end
				else
					t1.aa_hidden:override(false)
				end

				if v93:get() then
					if u94 then
						t1.strafe:override()
						t1.strafe_smooth:override()
						u94 = false
					end

					if p58.jitter_move then
						local v563 = entity.get_local_player()

						if v563 and v563:is_alive() then
							local v564 = v563:get_player_weapon()

							if v564 then
								local v565 = v564:get_weapon_info()

								if v565 and v565.weapn_type == 9 then
									local v566 = v564.mfThrowTime or 0
									local v567 = 0.1 * rage.exploit:get()

									if v566 > 0 and v566 - v567 <= globals.curtime then
										if t19.fix_move:get() then
											t1.strafe:override(false)
											t1.strafe_smooth:override(0)
											u94 = true
										end

										local m_vecVelocity = v563.m_vecVelocity

										if t19.predict:get() then
											local v569 = v563:simulate_movement()

											v569:think(1)
											m_vecVelocity = v569.velocity
										end

										if v563.m_MoveType == 9 then
											p58.in_moveleft = 0
											p58.inmoveright = 0
											p58.in_forward = 0
											p58.in_back = 0
											m_vecVelocity = vector(0, 0, 0)
										end

										p58.view_angles = v95(p58.view_angles, v565.throw_velocity,
											v564.m_flThrowStrength, m_vecVelocity)
									end
								end
							end
						end
					end
				end

				if not v140:get() then
					p58.send_packet = true
				else
					local v570 = entity.get_local_player()

					if not v570 or not v570:is_alive() then
						return
					end

					local v571 = v141:get()
					local v572 = p58.choked_commands or 0
					local v573 = v145:get()

					if v571 ~= 1 then
						if v571 ~= 2 then
							if v571 ~= 3 then
								if v571 ~= 4 then
									if v571 == 5 then
										n7 = n7 + 1

										if n7 > 10 then
											n6 = math.random(v142:get(), v143:get())
											n7 = 0
										end

										v573 = n6
									end
								else
									local v574 = v570.m_vecVelocity:length2d()

									v573 = math.clamp(math.floor(v574 / 20), v142:get(), v143:get())
								end
							else
								n24 = n24 + 1

								if n24 > v144:get() * 10 then
									u147 = not u147
									n24 = 0
								end

								if not u147 then
									v573 = v142:get()
								else
									v573 = v143:get()
								end
							end
						else
							local v575 = v570.m_vecVelocity:length2d()

							if not (v575 < 20) then
								if not (v575 < 120) then
									v573 = v142:get()
								else
									v573 = math.floor((v142:get() + v143:get()) / 2)
								end
							else
								v573 = v143:get()
							end
						end
					else
						v573 = v145:get()
					end

					if not (v572 < v573) then
						p58.send_packet = true
					else
						p58.send_packet = false
					end
				end

				return
			end

			return
		end
	end)
end

v164(u157)

local function v175()
	-- upvalues: v156 (copy), v123 (copy), t29 (ref), v139 (copy)
	local v576 = t29[v156(v123:get())]

	if v576 then
		v576.def_enable = v139:get()
		v576.def_mode = v139.mode:get()
		v576.def_pitch = v139.pitch:get()
		v576.def_pitch_val = v139.pitch_val:get()
		v576.def_pitch_val2 = v139.pitch_val2:get()
		v576.def_yaw = v139.yaw:get()
		v576.def_yaw_val = v139.yaw_val:get()
		v576.def_yaw_val2 = v139.yaw_val2:get()
		v576.def_yaw_side = v139.yaw_side:get()
		v576.def_yaw_jitter = v139.yaw_jitter:get()
		v576.def_spin = v139.spin:get()

		return
	end
end

v139.pitch:set_callback(v175)
v139.pitch_val:set_callback(v175)
v139.yaw:set_callback(v175)
v139.yaw_val:set_callback(v175)
v139.pitch_val2:set_callback(v175)
v139.yaw_val2:set_callback(v175)
v139.spin:set_callback(v175)
v139.mode:set_callback(v175)
v139.yaw_side:set_callback(v175)
v139.yaw_jitter:set_callback(v175)
v139:set_callback(v175)

local function v176()
	-- upvalues: v156 (copy), v123 (copy), t29 (ref), v127 (copy), v128 (copy)
	local v577 = t29[v156(v123:get())]

	if v577 then
		v577.pitch_enable = v127:get()
		v577.pitch_mode = v127.modes:get()
		v577.pitch_custom = v127.customsld:get()
		v128()

		return
	end
end

v127:set_callback(v176)
v127.modes:set_callback(v176)
v127.customsld:set_callback(v176)
v128()

local function v177()
	-- upvalues: v138 (copy)
	v138.speed:visibility(v138.mode:get() == 4)
end

v138.mode:set_callback(v177)
v177()

local function v178()
	-- upvalues: v156 (copy), v123 (copy), t29 (ref), v130 (copy)
	local v578 = t29[v156(v123:get())]

	if v578 then
		v578.yaw_enable = v130:get()
		v578.yaw_mode = v130.mode:get()
		v578.yaw_offset = v130.offset:get()
		v578.yaw_enable = v130:get()
		v578.yaw_mode = v130.mode:get()
		v578.yaw_settings = v130.jittersettings:get()
		v578.yaw_offset = v130.offset:get()
		v578.yaw_left = v130.jittersliderL:get()
		v578.yaw_right = v130.jittersliderR:get()
		v578.yaw_delay = v130.jitterdelay:get()
		v578.yaw_delay_min = v130.delay_min:get()
		v578.yaw_delay_max = v130.delay_max:get()
		v578.yaw_fluctuate_time = v130.fluctuate_time:get()

		return
	end
end

v130:set_callback(v178)
v130.mode:set_callback(v178)
v130.offset:set_callback(v178)
v130.jittersettings:set_callback(v178)
v130.jittersliderL:set_callback(v178)
v130.jittersliderR:set_callback(v178)
v130.jitterdelay:set_callback(v178)
v130.delay_min:set_callback(v178)
v130.delay_max:set_callback(v178)
v130.fluctuate_time:set_callback(v178)

local function v179()
	-- upvalues: v156 (copy), v123 (copy), t29 (ref), v138 (copy)
	local v579 = t29[v156(v123:get())]

	if v579 then
		v579.desync_enable = v138:get()
		v579.desync_mode = v138.mode:get()
		v579.desync_left = v138.left:get()
		v579.desync_right = v138.right:get()
		v579.desync_speed = v138.speed:get()

		return
	end
end

v138:set_callback(v179)
v138.mode:set_callback(v179)
v138.left:set_callback(v179)
v138.right:set_callback(v179)
v138.speed:set_callback(v179)

local function v180()
	-- upvalues: v156 (copy), v123 (copy), t29 (ref), v140 (copy), v141 (copy), v145 (copy), v142 (copy), v143 (copy), v144 (copy)
	local v580 = t29[v156(v123:get())]

	if v580 then
		v580.fakelag_enable = v140:get()
		v580.fakelag_mode = v141:get()
		v580.fakelag_amount = v145:get()
		v580.fakelag_min = v142:get()
		v580.fakelag_max = v143:get()
		v580.fakelag_timer = v144:get()

		return
	end
end

v140:set_callback(v180)
v141:set_callback(v180)
v145:set_callback(v180)
v142:set_callback(v180)
v143:set_callback(v180)
v144:set_callback(v180)

local n29 = 0
local t36 = {
	wait = 0,
	alpha = 0,
	active = false,
	fade = 0.25
}

local function v183()
	-- upvalues: t36 (copy)
	t36.active = false
	t36.alpha = 0
	t36.wait = 0
	t36.fade = 0.25
end
local function v184()
	-- upvalues: v70 (copy), t36 (copy)
	if v70:get() then
		t36.active = true
		t36.alpha = 1
		t36.wait = v70.wait:get() / 100
		t36.fade = v70.fade:get() / 100

		return
	end
end
local function v185()
	-- upvalues: v70 (copy), t36 (copy), v183 (copy)
	if v70:get() then
		if t36.active then
			if globals.is_in_game then
				local v581 = render.screen_size()
				local v582 = v581.x / 2
				local v583 = v581.y / 2

				t36.wait = t36.wait - globals.frametime

				if t36.wait <= 0 then
					t36.alpha = t36.alpha - 1 / t36.fade * globals.frametime
				end

				if not (t36.alpha <= 0) then
					local v584 = v70.gap:get()
					local v585 = v70.size:get()
					local v586 = v70.color:get()
					local v587 = color(v586.r, v586.g, v586.b, math.floor(v586.a * t36.alpha))

					render.line(vector(v582 + v584, v583 + v584), vector(v582 + v585, v583 + v585), v587)
					render.line(vector(v582 - v584, v583 + v584), vector(v582 - v585, v583 + v585), v587)
					render.line(vector(v582 - v584, v583 - v584), vector(v582 - v585, v583 - v585), v587)
					render.line(vector(v582 + v584, v583 - v584), vector(v582 + v585, v583 - v585), v587)

					return
				end

				v183()

				return
			end

			return
		end

		return
	end
end
local function v186()
	-- upvalues: t15 (copy), v64 (copy)
	if #t15 ~= 0 then
		local curtime = globals.curtime

		for i = #t15, 1, -1 do
			local v590 = t15[i]

			if curtime >= v590.time then
				v64(v590.text)
				table.remove(t15, i)
			end
		end

		return
	end
end

events.render:set(function()
	-- upvalues: v186 (copy), n23 (ref), v87 (copy), v71 (copy), v18 (copy), n5 (ref), n29 (ref)
	local _ = globals.curtime

	v186()

	if globals.curtime >= n23 then
		n23 = globals.curtime + 2
		v87()
	end

	if v71:get() then
		if v18 then
			v18:set("Remove all")
		end

		local v592 = entity.get_local_player()

		if v592 and v592:is_alive() then
			local n30 = 0
			local v594 = v592:get_player_weapon()

			if v594 then
				local v595 = v594:get_classname() or ""

				if not v595:find("AWP") and (not v595:find("SSG08") and (not v595:find("SCAR20") and not v595:find("G3SG1"))) then
					n5 = 0
				else
					if v592.m_bIsScoped then
						n5 = globals.curtime + 0.01
					end

					if globals.curtime < n5 then
						n30 = 1
					end
				end
			end

			n29 = n29 or 0
			n29 = n29 + (n30 - n29) * 0.15

			if not (n29 < 0.01) then
				local v596 = v71.color:get()
				local v597 = math.floor(v596.a * n29)
				local v598 = color(v596.r, v596.g, v596.b, v597)
				local v599 = color(v596.r, v596.g, v596.b, 0)
				local v600 = v71.length:get() * n29
				local v601 = v71.gap:get()
				local v602 = v71.tshape:get()
				local v603 = render.screen_size()
				local v604 = v603.x / 2 + 0.5
				local v605 = v603.y / 2 + 0.5
				local n31 = 0.5

				if not v602 then
					render.gradient(vector(v604 - n31, v605 - v601 - 0.5), vector(v604 + n31, v605 - v601 - v600 - 0.5),
						v598, v598, v599, v599)
				end

				render.gradient(vector(v604 - n31, v605 + v601 + 0.5), vector(v604 + n31, v605 + v601 + v600 + 0.5), v598,
					v598, v599, v599)
				render.gradient(vector(v604 - v601, v605 - n31), vector(v604 - v601 - v600, v605 + n31), v598, v599, v598,
					v599)
				render.gradient(vector(v604 + v601, v605 - n31), vector(v604 + v601 + v600, v605 + n31), v598, v599, v598,
					v599)

				return
			end

			return
		end

		return
	end
end)

local v187 = render.load_font("Verdana", 11, "a")
local t37 = {
	anim = 0,
	list = {}
}
local t38 = {
	[0] = "generic",
	[1] = "head",
	[2] = "chest",
	[3] = "stomach",
	[4] = "left arm",
	[5] = "right arm",
	[6] = "left leg",
	[7] = "right leg",
	[8] = "neck"
}

local function v190(p62)
	-- upvalues: v83 (copy)
	local v608 = v83.output:get()

	if type(v608) == "table" then
		for _, v in ipairs(v608) do
			if tostring(v):find(p62) then
				return true
			end
		end

		return false
	end

	return false
end
local function v191(p63)
	if p63 then
		local ok, result4 = pcall(function()
			-- upvalues: p63 (copy)
			return p63:get_name()
		end)

		return ok and result4 or "unknown"
	end

	return "unknown"
end
local function v192(p64, p65)
	-- upvalues: t37 (copy)
	table.insert(t37.list, 1, {
		alpha = 1,
		time = 5,
		draw_alpha = 0,
		text = p64,
		state = p65 or "info"
	})

	if #t37.list > 6 then
		table.remove(t37.list)
	end
end
local function v193(p66)
	print_raw("\aFFD700FFAstryx \aFFFFFFFF· " .. p66)
end

local t39 = {
	miss = 0,
	hits = 0
}

events.aim_ack:set(function(p67)
	-- upvalues: v83 (copy), v191 (copy), t39 (copy), t38 (copy), v190 (copy), v193 (copy), v192 (copy)
	if v83:get() then
		if p67.target then
			local v618 = entity.get(p67.target)

			if v618 then
				local v619 = v191(v618)
				local v620 = (p67.damage or 0) > 0 and p67.state == nil

				if not v620 then
					t39.miss = t39.miss + 1
				else
					t39.hits = t39.hits + 1
				end

				if not v620 then
					local v621 = t38[p67.wanted_hitgroup or p67.hitgroup] or "unknown"
					local v622 = p67.wanted_damage or (p67.damage or 0)
					local v623 = p67.hitchance or 0
					local v624 = p67.backtrack or 0
					local v625 = p67.state or (p67.reason or (p67.miss_reason or "resolver/spread"))
					local v626 = ("%s | Missed %s | %s | %d dmg | %s | hc: %d%% | bt: %dt"):format(ui.get_icon("xmark"),
						v619, v621, v622, tostring(v625), v623, v624)

					if v190("Console") then
						v193(v626)
					end

					if v190("Screen") then
						v192(v626, "miss")
					end
				else
					local v627 = t38[p67.hitgroup] or "unknown"
					local v628 = p67.damage or 0
					local v629 = p67.hitchance or 0
					local v630 = p67.backtrack or 0
					local v631 = ("%s | Hit %s | %s | %d dmg | hc: %d%% | bt: %dt"):format(ui.get_icon("check"), v619,
						v627, v628, v629, v630)

					if v190("Console") then
						v193(v631)
					end

					if v190("Screen") then
						v192(v631, "hit")
					end
				end

				return
			end

			return
		end

		return
	end
end)

local function v195()
	-- upvalues: v83 (copy), v190 (copy), t37 (copy), v41 (copy), v187 (copy)
	if v83:get() then
		if v190("Screen") then
			local v632 = render.screen_size()
			local v633 = not (#t37.list <= 0)

			t37.anim = v41(t37.anim, v633 and 1 or 0, 0.12)

			if not (t37.anim < 0.01) then
				for i = #t37.list, 1, -1 do
					local v635 = t37.list[i]

					v635.time = v635.time - globals.frametime

					local v636 = v635.time > 0 and 1 or 0

					v635.draw_alpha = v41(v635.draw_alpha or 0, v636, 0.13)

					if v635.time <= 0 then
						v635.alpha = v635.alpha - globals.frametime * 2.4
					end

					if v635.alpha <= 0.01 and v635.draw_alpha <= 0.01 then
						table.remove(t37.list, i)
					end
				end

				local v637 = v632.y / 2 + 110

				for i, v in ipairs(t37.list) do
					local v640 = math.clamp((v.draw_alpha or 0) * v.alpha * t37.anim, 0, 1)

					if v640 > 0.01 then
						local text2 = v.text
						local v642 = render.measure_text(v187, nil, text2)
						local v643 = v632.x / 2 - v642.x / 2
						local v644 = v637 + (i - 1) * 22
						local v645 = vector(v643 - 8, v644 - 4)
						local v646 = vector(v643 + v642.x + 8, v644 + v642.y + 5)
						local v647 = v.state == "hit" and v83.hit_line:get() or v83.miss_line:get()

						render.rect(v645, v646, color(15, 15, 15, math.floor(130 * v640)), 4)
						render.text(v187, vector(v643, v644), color(255, 255, 255, math.floor(255 * v640)), nil, text2)
						render.rect(vector(v645.x, v646.y - 2), vector(v645.x + (v646.x - v645.x) * v.alpha, v646.y),
							color(v647.r, v647.g, v647.b, math.floor(v647.a * v640)), 2)
					end
				end

				return
			end

			return
		end

		return
	end
end
local function v196()
	-- upvalues: v91 (copy), v46 (copy), t11 (copy), t1 (copy), v97 (copy), v134 (copy), v90 (copy), t39 (copy)
	if v91:get() then
		if entity.get_local_player() then
			local v648 = v91.style:get()
			local v649 = v91.select:get()
			local v650 = v91.color:get()
			local v651 = v91.animated:get()
			local n32 = 20
			local v653 = render.screen_size().y / 2 + 10
			local n33 = 0

			local function v655(p68)
				-- upvalues: v649 (copy)
				if type(v649) == "table" then
					for _, v in ipairs(v649) do
						if v == p68 then
							return true
						end
					end

					return false
				end

				return p68 == v649
			end
			local function v656(p69)
				-- upvalues: v648 (copy), v651 (copy)
				if v648 == "Modern" then
					if v651 then
						local v747 = globals.realtime * 2
						local v748 = (math.sin(v747) + 1) * 0.5

						return color(p69.r + (255 - p69.r) * v748, p69.g + (255 - p69.g) * v748,
							p69.b + (255 - p69.b) * v748, 255)
					end

					return p69
				end

				return p69
			end
			local function v657()
				-- upvalues: v46 (copy)
				local v749 = math.clamp(v46() or 0, 0, 1)

				if not (v749 < 0.5) then
					local v750 = (v749 - 0.5) * 2

					return color(255 - 75 * v750, 255, 255 * (1 - v750), 255)
				end

				local v751 = v749 * 2

				return color(255, 255 * v751, 255 * v751, 255)
			end

			local v658 = (function()
				local v752 = entity.get_local_player()

				if v752 then
					local v753 = v752:get_player_weapon()

					if v753 then
						local v754 = (v753:get_classname() or ""):upper()

						if not v754:find("GLOCK") and not v754:find("P250") and not v754:find("TEC9") and not v754:find("HKP2000") and not v754:find("USP") and not v754:find("FIVESEVEN") and not v754:find("ELITE") then
							if not v754:find("SCAR20") and not v754:find("G3SG1") then
								if not v754:find("AWP") then
									if not v754:find("SSG08") then
										if not v754:find("DEAGLE") then
											if not v754:find("REVOLVER") then
												if not v754:find("NEGEV") and not v754:find("M249") then
													if not v754:find("NOVA") and not v754:find("XM1014") and not v754:find("MAG7") and not v754:find("SAWEDOFF") then
														if not v754:find("MP9") and not v754:find("MAC10") and not v754:find("MP7") and not v754:find("UMP45") and not v754:find("P90") and not v754:find("BIZON") then
															if not v754:find("AK47") then
																if not v754:find("M4A1") and not v754:find("M4A4") then
																	if not v754:find("AUG") and not v754:find("SG556") then
																		if not v754:find("GALIL") and not v754:find("FAMAS") then
																			if not v754:find("TASER") then
																				return "global"
																			end

																			return "taser"
																		end

																		return "rifles"
																	end

																	return "AUG"
																end

																return "m4ma1"
															end

															return "vityaAK47"
														end

														return "smgs"
													end

													return "shotguns"
												end

												return "machiguns"
											end

											return "revik"
										end

										return "deagle"
									end

									return "scout"
								end

								return "awpnaxyi"
							end

							return "autosnipers"
						end

						return "pistols"
					end

					return "global"
				end

				return "global"
			end)()

			local function v659(p70)
				-- upvalues: v658 (copy)
				return (p70[v658] or p70.global):get()
			end
			local function v660(p71, p72, p73, p74, p75)
				-- upvalues: v655 (copy), v648 (copy), v650 (copy), v657 (copy), v656 (copy), t11 (copy), n32 (copy), v653 (copy), n33 (ref), v91 (copy)
				if v655(p71) and p73 then
					local v761

					if v648 ~= "Skeet" then
						v761 = p74 or v650
					else
						v761 = p74 or color(255, 255, 255, 255)
					end

					if p71 == "Double Tap" then
						v761 = v657()
					end

					if v648 == "Modern" and p71 ~= "Double Tap" then
						v761 = v656(v761)
					end

					if v648 ~= "Skeet" then
						if v648 == "Modern" then
							local v762 = ({
								["Double Tap"] = ui.get_icon("clock"),
								["Hide Shots"] = ui.get_icon("eye-slash"),
								["Min. Damage Override"] = ui.get_icon("crosshairs"),
								["Body Aim"] = ui.get_icon("person"),
								["Force Safe Point"] = ui.get_icon("shield"),
								Freestanding = ui.get_icon("shield-halved"),
								["Fake Latency"] = ui.get_icon("wifi"),
								["Dormant Aimbot"] = ui.get_icon("snowflake"),
								["Fake Duck"] = ui.get_icon("person-swimming"),
								["Hit/Miss Rate"] = ui.get_icon("window-restore")
							})[p71] or ""

							if v91.bg and v91.bg:get() then
								local n34 = 140

								if p71 == "Hit/Miss Rate" then
									n34 = n34 * 1.25
								end

								render.rect(vector(n32 - 6, v653 + n33 - 2), vector(n32 - 6 + n34, v653 + n33 + 20),
									v91.bg_color:get(), 4)
							end

							render.text(t11.modern_font, vector(n32, v653 + n33), v761, nil, "|")

							local v764 = p75 and p72 or v762 .. " " .. p72

							render.text(t11.modern_font, vector(n32 + 10, v653 + n33), v761, nil, v764)
							n33 = n33 + 30
						end

						return
					end

					render.text(t11.skeet_font, vector(n32, v653 + n33), v761, nil, p72)
					n33 = n33 + 32

					return
				end
			end

			local v661 = t1.dt:get()
			local v662 = t1.hideshots:get()
			local v663 = t1.fakedick:get()
			local v664 = v659(t1.force_safe_point)
			local v665 = v659(t1.body_aim)
			local v666 = v659(t1.min_damage)
			local v667 = v97:get()
			local v668 = false

			if v134:get() and v134.cond then
				local v669 = v134.cond:get()

				v668 = type(v669) == "table" and not (#v669 <= 0)
			end

			local v670 = v90:get() and not (v90.amount:get() <= 25)

			v660("Dormant Aimbot", "DA", v667, v648 == "Skeet" and color(180, 255, 60, 255) or v650)
			v660("Double Tap", "DT", v661)
			v660("Hide Shots", "HS", v662)
			v660("Fake Latency", "PING", v670, v648 == "Skeet" and color(180, 255, 60, 255) or v650)
			v660("Freestanding", "FS", v668, v648 == "Skeet" and color(255, 255, 255, 255) or v650)
			v660("Min. Damage Override", "MD", v666 > 0 and not (v666 >= 13))
			v660("Force Safe Point", "SAFE", v664 == "Force")
			v660("Body Aim", "BAIM", v665 == "Force")
			v660("Fake Duck", "FD", v663)

			if v655("Hit/Miss Rate") then
				local v671 = t39 and t39.hits or 0
				local v672 = v671 + (t39 and t39.miss or 0)

				if v672 > 0 then
					v660("Hit/Miss Rate", v671 .. "/" .. v672 .. " (" .. math.floor(v671 / v672 * 100) .. "%)", true)
				end
			end

			return
		end

		return
	end
end
local function v197()
	-- upvalues: v91 (copy)
	if v91 then
		local v673 = v91.style:get() == "Modern"

		v91.color:visibility(v673)
		v91.bg:visibility(v673)
		v91.animated:visibility(v673)
		v91.bg_color:visibility(v673 and v91.bg:get())

		return
	end
end

v91.style:set_callback(v197)
v91.bg:set_callback(v197)
v197()
events.game_end:set(function()
	-- upvalues: t39 (copy)
	t39.hits = 0
	t39.miss = 0
end)

local function v198(p76)
	-- upvalues: t7 (ref), v27 (copy), t6 (copy)
	t7 = {
		[1] = "Default"
	}

	for k, _ in pairs(v27) do
		if k ~= "Default" then
			table.insert(t7, k)
		end
	end

	t6.list:update(t7)

	if p76 then
		for i, v in ipairs(t7) do
			if v == p76 then
				t6.list:set(i)
				t6.name:set(v)
			end
		end
	end
end

t6.save:set_callback(function()
	-- upvalues: t6 (copy), t7 (ref), v124 (copy), v164 (copy), u157 (ref), v160 (copy), v161 (copy), v162 (copy), v163 (copy), v159 (copy), v152 (copy), t29 (ref), t30 (ref), v27 (copy), v198 (copy)
	local v679 = t6.name:get()
	local v680 = t7[t6.list:get()]
	local v681 = v679 and (v679 ~= "" and v679) or v680

	if v681 and v681 ~= "" then
		v164(u157)
		v160()
		v161()
		v162()
		v163()
		v159()
		v27[v681] = {
			aa_cfg = v152(t29),
			global = v152(t30)
		}
		db.astryx_configs = v27
		v198(v681)
		v124("Cconfig " .. v681 .. " saved")

		return
	end

	v124("Config name empty")
end)
t6.load:set_callback(function()
	-- upvalues: t6 (copy), t7 (ref), v27 (copy), v124 (copy), t29 (ref), t30 (ref), v152 (copy), v165 (copy), u157 (ref), v167 (copy), v168 (copy), v169 (copy), v170 (copy), v166 (copy)
	local v682 = t7[t6.list:get()]

	if v682 then
		local v683 = v27[v682]

		if v683 then
			if type(v683) == "table" and type(v683.aa_cfg) == "table" then
				t29 = v152(v683.aa_cfg)
				t30 = v152(v683.global or {})
			else
				v124("broken cfg data, resetting")
				t29 = {}
				t30 = {}
			end

			v165(u157)
			v167()
			v168()
			v169()
			v170()
			v166()
			v124("Cconfig " .. v682 .. " loaded")

			return
		end

		return
	end
end)
t6.delete:set_callback(function()
	-- upvalues: t6 (copy), t7 (ref), v124 (copy), v27 (copy), v198 (copy)
	local v684 = t7[t6.list:get()]

	if v684 ~= "Default" then
		v27[v684] = nil
		db.astryx_configs = v27
		v198()
		v124("Cconfig " .. v684 .. " deleted")

		return
	end

	v124("Ccannot delete default")
end)

local function v199(p77)
	-- upvalues: v199 (copy)
	local t40 = {}

	for k, v in pairs(p77) do
		local v689 = type(v)

		if v689 ~= "table" then
			if v689 == "number" or v689 == "boolean" or v689 == "string" then
				t40[k] = v
			end
		else
			t40[k] = v199(v)
		end
	end

	return t40
end
local function v200(p78)
	-- upvalues: v200 (copy)
	if type(p78) == "table" then
		local v691 = true
		local n35 = 0

		for k in pairs(p78) do
			if type(k) ~= "number" then
				v691 = false

				break
			end

			if n35 < k then
				n35 = k
			end
		end

		local t41 = {}

		if not v691 then
			for k, v in pairs(p78) do
				t41[tostring(k)] = v200(v)
			end
		else
			for i = 1, n35 do
				t41[i] = v200(p78[i])
			end
		end

		return t41
	end

	return p78
end

t6.export:set_callback(function()
	-- upvalues: t6 (copy), t7 (ref), v124 (copy), v27 (copy), v160 (copy), v161 (copy), v162 (copy), v163 (copy), v159 (copy), v152 (copy), t29 (ref), t30 (ref), v200 (copy), v199 (copy), base64 (copy), clipboard (copy)
	local v698 = t7[t6.list:get()]

	if v698 then
		if v27[v698] then
			v160()
			v161()
			v162()
			v163()
			v159()

			local t42 = {
				aa_cfg = v152(t29),
				global = v152(t30)
			}
			local v700 = v200(t42)
			local v701 = v199(v700)
			local v702 = base64.encode(json.stringify(v701))

			clipboard.set(v702)
			v124("Cconfig exported")

			return
		end

		v124("Cconfig not found")

		return
	end

	v124("Nno config selected")
end)

local function v201(p79)
	-- upvalues: v201 (copy)
	if type(p79) == "table" then
		local t43 = {}

		for k, v in pairs(p79) do
			t43[tonumber(k) or k] = v201(v)
		end

		return t43
	end

	return p79
end

t6.import:set_callback(function()
	-- upvalues: clipboard (copy), v124 (copy), base64 (copy), v201 (copy), t6 (copy), t7 (ref), v27 (copy), v152 (copy), t29 (ref), t30 (ref), v165 (copy), v156 (copy), v123 (copy), v167 (copy), v168 (copy), v169 (copy), v170 (copy), v166 (copy)
	local v707 = clipboard.get()

	if v707 and v707 ~= "" then
		local v708 = base64.decode(v707)

		if v708 then
			local ok, result5 = pcall(function()
				-- upvalues: v708 (copy)
				return json.parse(v708)
			end)

			if ok and result5 then
				local v711 = v201(result5)
				local v712 = t7[t6.list:get()]

				if v712 then
					v27[v712] = {
						aa_cfg = v152(v711.aa_cfg or {}),
						global = v152(v711.global or {})
					}
					db.astryx_configs = v27

					local v713 = v711.aa_cfg or {}

					for k, v in pairs(v713) do
						if not t29[k] then
							t29[k] = v
						else
							for k2, v2 in pairs(v) do
								t29[k][k2] = v2
							end
						end
					end

					t30 = v152(v711.global or {})
					v165(v156(v123:get()))
					v167()
					v168()
					v169()
					v170()
					v166()
					v124("Cconfig imported")

					return
				end

				v124("Nno config selected")

				return
			end

			v124("Iimport parse error")

			return
		end

		v124("Ddecode failed")

		return
	end

	v124("Cclipboard empty")
end)
v198()

local function v202(p80)
	-- upvalues: v93 (copy), v95 (copy)
	if v93:get() then
		local v719 = entity.get_local_player()

		if v719 and v719:is_alive() then
			local v720 = v719:get_player_weapon()

			if v720 then
				local v721 = v720:get_weapon_info()

				if v721 then
					p80.angles = v95(p80.angles, v721.throw_velocity, v720.m_flThrowStrength, p80.velocity)

					return
				end

				return
			end

			return
		end

		return
	end
end

v93:set_callback(function(p81)
	-- upvalues: v202 (copy)
	local v723 = p81:get()

	events.grenade_override_view(v202, v723)
end, true)
events.player_hurt:set(function(p82)
	-- upvalues: v184 (copy)
	local v725 = entity.get_local_player()

	if v725 then
		if v725 == entity.get(p82.attacker, true) then
			v184()
		end

		return
	end
end)
events.player_spawned:set(function(p83)
	-- upvalues: v183 (copy)
	local v727 = entity.get_local_player()

	if v727 then
		if v727 == entity.get(p83.userid, true) then
			v183()
		end

		return
	end
end)
events.round_start:set(function()
	-- upvalues: v183 (copy)
	v183()
end)
events.pre_render(function()
	-- upvalues: v82 (copy)
	v82()
end)
events.render(function()
	-- upvalues: v131 (copy), v195 (copy), v125 (copy), v69 (copy), v87 (copy), v60 (copy), v196 (copy), v185 (copy), v43 (copy), t10 (copy), v58 (copy), v21 (copy), pui (copy)
	v131()
	v195()
	v125()
	v69()
	v87()
	v60()
	v196()
	v185()

	if not v43 then
		render.text(font, pos, cr1, nil, text)
	else
		v43:set_colors({
			[1] = cr1,
			[2] = cr2
		})
		v43:set_speed(-t10.spd:get() * 0.5)
		v43:animate()
		render.text(font, pos, color(255, 255, 255), nil, v43:get_animated_text())
	end

	v58()

	if v21 and ui.get_alpha() > 0.1 then
		v21:set_colors({
			ui.get_style("Link Active"),
			color(0, 0, 0, 255)
		})
		v21:set_speed(-2.2)
		v21:animate()
		pui.sidebar(v21:get_animated_text(), ui.get_icon("star"))
	end
end)
events.shutdown(function()
	-- upvalues: v79 (copy)
	v79(color(255, 255, 255, 255))
end)
events.post_update_clientside_animation:set(function()
	-- upvalues: v75 (copy)
	v75()
end)
pui.setup({})
