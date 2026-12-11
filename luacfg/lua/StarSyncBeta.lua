-- by asgard leaks

local var_0_0 = ui.get_icon
local var_0_1 = require("neverlose/pui")
local var_0_2 = math.floor
local var_0_3 = math.random
local var_0_4 = math.max
local var_0_5 = math.min
local var_0_6 = math.sin
local var_0_7 = math.abs
local var_0_8 = math.clamp
local var_0_9 = string.format
local var_0_10 = string.rep
local var_0_11 = table.concat
local var_0_12 = table.insert
local var_0_13 = table.remove
local var_0_14 = ffi.cast
local var_0_15 = ffi.typeof
local var_0_16
local var_0_17 = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ.-:+=^!/*?&<>()[]{}@%$#"
local var_0_18 = {}

for iter_0_0 = 1, #var_0_17 do
	var_0_18[var_0_17:sub(iter_0_0, iter_0_0)] = iter_0_0 - 1
end

local function var_0_19(arg_1_0)
	local var_1_0 = #arg_1_0
	local var_1_1 = (4 - var_1_0 % 4) % 4

	if var_1_1 > 0 then
		arg_1_0 = arg_1_0 .. var_0_10("\x00", var_1_1)
		var_1_0 = var_1_0 + var_1_1
	end

	local var_1_2 = {}
	local var_1_3 = 1

	while var_1_3 <= var_1_0 do
		local var_1_4 = 0

		for iter_1_0 = 0, 3 do
			var_1_4 = var_1_4 * 256 + arg_1_0:byte(var_1_3 + iter_1_0)
		end

		local var_1_5 = {}

		for iter_1_1 = 5, 1, -1 do
			local var_1_6 = var_1_4 % 85

			var_1_4 = var_0_2(var_1_4 / 85)
			var_1_5[iter_1_1] = var_0_17:sub(var_1_6 + 1, var_1_6 + 1)
		end

		var_1_2[#var_1_2 + 1] = var_0_11(var_1_5)
		var_1_3 = var_1_3 + 4
	end

	return var_0_11(var_1_2), var_1_1
end

local function var_0_20(arg_2_0)
	local var_2_0 = {}
	local var_2_1 = #arg_2_0
	local var_2_2 = 1

	while var_2_2 <= var_2_1 do
		local var_2_3 = 0

		for iter_2_0 = 0, 4 do
			local var_2_4 = arg_2_0:sub(var_2_2 + iter_2_0, var_2_2 + iter_2_0)
			local var_2_5 = var_0_18[var_2_4]

			if not var_2_5 then
				error("invalid z85 char: " .. var_2_4)
			end

			var_2_3 = var_2_3 * 85 + var_2_5
		end

		local var_2_6 = {}

		for iter_2_1 = 3, 0, -1 do
			var_2_6[#var_2_6 + 1] = string.char(var_0_2(var_2_3 / 256^iter_2_1) % 256)
		end

		var_2_0[#var_2_0 + 1] = var_0_11(var_2_6)
		var_2_2 = var_2_2 + 5
	end

	return var_0_11(var_2_0)
end

local function var_0_21(arg_3_0)
	local var_3_0, var_3_1 = var_0_19(arg_3_0)

	return var_3_0 .. tostring(var_3_1)
end

local function var_0_22(arg_4_0)
	local var_4_0 = tonumber(arg_4_0:sub(-1))
	local var_4_1 = arg_4_0:sub(1, -2)
	local var_4_2 = var_0_20(var_4_1)

	if var_4_0 > 0 then
		var_4_2 = var_4_2:sub(1, -(var_4_0 + 1))
	end

	return var_4_2
end

local var_0_23 = {
	encode = var_0_21,
	decode = var_0_22
}
local var_0_24
local var_0_25 = utils.get_vfunc("vgui2.dll", "VGUI_System010", 7, "int(__thiscall*)(void*)")
local var_0_26 = utils.get_vfunc("vgui2.dll", "VGUI_System010", 9, "void(__thiscall*)(void*, const char*, int)")
local var_0_27 = utils.get_vfunc("vgui2.dll", "VGUI_System010", 11, "int(__thiscall*)(void*, int, const char*, int)")
local var_0_28 = ffi.typeof("char[?]")

local function var_0_29()
	local var_5_0 = var_0_25()

	if var_5_0 > 0 then
		local var_5_1 = var_0_28(var_5_0)

		var_0_27(0, var_5_1, var_5_0)

		return ffi.string(var_5_1, var_5_0 - 1)
	end
end

local function var_0_30(...)
	local var_6_0 = var_0_11({
		...
	})

	var_0_26(var_6_0, string.len(var_6_0))
end

local var_0_31 = {
	get = var_0_29,
	set = var_0_30
}

ffi.cdef("typedef struct {\n    char pad0[0x14];\n    int m_nOrder;\n    int m_nSequence;\n    float m_flPrevCycle;\n    float m_flWeight;\n    float m_flWeightDeltaRate;\n    float m_flPlaybackRate;\n    float m_flCycle;\n    void* m_pOwner;\n    int m_nInvalidatePhysicsBits;\n} CAnimationLayer;\n")
;(function()
	local var_7_0 = {}
	local var_7_1 = {}
	local var_7_2 = {}

	var_7_0.__metatable = false
	var_7_1.__order = {}

	function var_7_1.struct(arg_8_0, arg_8_1)
		assert(type(arg_8_1) == "string", "invalid class name")
		assert(rawget(arg_8_0, arg_8_1) == nil, "cannot overwrite subclass")
		var_0_12(arg_8_0.__order, arg_8_1)

		return function(arg_9_0)
			assert(type(arg_9_0) == "table", "invalid class data")
			rawset(arg_8_0, arg_8_1, setmetatable(arg_9_0, {
				__metatable = false,
				__index = function(arg_10_0, arg_10_1)
					return rawget(var_7_0, arg_10_1) or rawget(var_7_2, arg_10_1)
				end
			}))

			return var_7_2
		end
	end

	var_7_2 = setmetatable(var_7_1, var_7_0)

	function var_7_2.run(arg_11_0)
		local var_11_0 = var_7_1.__order

		for iter_11_0 = 1, #var_11_0 do
			local var_11_1 = var_11_0[iter_11_0]
			local var_11_2 = var_7_2[var_11_1]

			if var_11_2 and type(var_11_2.init) == "function" then
				var_11_2:init()
			end
		end
	end

	return var_7_2
end)():struct("globals")({
	ZWSP = " ",
	space_char = " ",
	name = "Star$ync",
	logs_name = "StarSync",
	username = common.get_username(),
	statements = {
		teams = {
			[1] = "T",
			[2] = "CT"
		},
		states = {
			"Standing",
			"Running",
			"Slowing",
			"Crouching",
			"Sneaking",
			"Air",
			"Air Crouching",
			"Freestanding",
			"Manuals"
		}
	},
	reference = {
		antiaim = {
			angles = {
				enabled = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Enabled"),
				pitch = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Pitch"),
				yaw = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Yaw"),
				yaw_base = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Base"),
				yaw_add = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Offset"),
				avoid_backstab = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Avoid Backstab"),
				yaw_modifier = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Yaw Modifier"),
				modifier_offset = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Yaw Modifier", "Offset"),
				body_yaw = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Body Yaw"),
				inverter = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Inverter"),
				left_limit = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Left Limit"),
				right_limit = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Right Limit"),
				options = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Options"),
				freestanding_body_yaw = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Freestanding"),
				freestanding = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Freestanding"),
				disable_yaw_modifiers = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Freestanding", "Disable Yaw Modifiers"),
				body_freestanding = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Freestanding", "Body Freestanding"),
				freestand_peek = var_0_1.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Freestanding")
			},
			misc = {
				slow_walk = var_0_1.find("Aimbot", "Anti Aim", "Misc", "Slow Walk"),
				fake_duck = var_0_1.find("Aimbot", "Anti Aim", "Misc", "Fake Duck")
			}
		},
		rage = {
			main = {
				hide_shots_options = var_0_1.find("Aimbot", "Ragebot", "Main", "Hide Shots", "Options"),
				double_tap_lag_options = var_0_1.find("Aimbot", "Ragebot", "Main", "Double Tap", "Lag Options"),
				double_tap = var_0_1.find("Aimbot", "Ragebot", "Main", "Double Tap"),
				hide_shots = var_0_1.find("Aimbot", "Ragebot", "Main", "Hide Shots"),
				peek_assist = var_0_1.find("Aimbot", "Ragebot", "Main", "Peek Assist"),
				ssg_autostop_options = var_0_1.find("Aimbot", "Ragebot", "Accuracy", "SSG-08", "Auto Stop", "Options"),
				ssg_autostop_dt = var_0_1.find("Aimbot", "Ragebot", "Accuracy", "SSG-08", "Auto Stop", "Double Tap")
			},
			selection = {
				hit_chance = var_0_1.find("Aimbot", "Ragebot", "Selection", "Hit Chance")
			}
		},
		misc = {
			main = {
				movement = {
					air_strafe = var_0_1.find("Miscellaneous", "Main", "Movement", "Air Strafe"),
					strafe_assist = var_0_1.find("Miscellaneous", "Main", "Movement", "Strafe Assist"),
					air_duck = var_0_1.find("Miscellaneous", "Main", "Movement", "Air Duck"),
					quick_stop = var_0_1.find("Miscellaneous", "Main", "Movement", "Quick Stop")
				}
			}
		}
	}
}):struct("string")({
	calculate_padding = function(arg_12_0, arg_12_1)
		local var_12_0 = 0
		local var_12_1 = 0

		while arg_12_1 >= 6 do
			var_12_0 = var_12_0 + 1
			arg_12_1 = arg_12_1 - 3
		end

		while arg_12_1 >= 4 do
			var_12_1 = var_12_1 + 1
			arg_12_1 = arg_12_1 - 2
		end

		if arg_12_1 == 3 then
			var_12_0 = var_12_0 + 1
		elseif arg_12_1 == 2 then
			var_12_1 = var_12_1 + 1
		end

		return var_12_0, var_12_1
	end,
	format = function(arg_13_0, arg_13_1, arg_13_2, arg_13_3, arg_13_4, arg_13_5, arg_13_6)
		arg_13_3 = arg_13_3 or 0
		arg_13_4 = arg_13_4 or 0
		arg_13_5 = arg_13_5 or 0

		local var_13_0 = arg_13_0.globals.ZWSP
		local var_13_1 = arg_13_0.globals.space_char
		local var_13_2 = 0
		local var_13_3 = 0
		local var_13_4 = 0
		local var_13_5 = 0
		local var_13_6 = 0
		local var_13_7 = 0

		if arg_13_3 >= 2 then
			var_13_2, var_13_3 = arg_13_0:calculate_padding(arg_13_3)
		end

		if arg_13_4 >= 2 then
			var_13_4, var_13_5 = arg_13_0:calculate_padding(arg_13_4)
		end

		if arg_13_5 >= 2 then
			var_13_6, var_13_7 = arg_13_0:calculate_padding(arg_13_5)
		end

		local var_13_8 = "" .. var_0_10(var_13_1, var_13_2) .. var_0_10(var_13_0, var_13_3)

		if type(arg_13_6) == "userdata" then
			arg_13_6 = "\a" .. arg_13_6:to_hex()
		end

		if arg_13_1 then
			local var_13_9 = arg_13_6 or "\a{Link Active}"
			local var_13_10 = var_0_0(arg_13_1)

			if #var_13_10 == 0 then
				var_13_10 = tostring(arg_13_1)
			end

			var_13_8 = var_13_8 .. var_0_9("%s%s\aDEFAULT", var_13_9, var_13_10)
		end

		return ((var_13_8 .. var_0_10(var_13_1, var_13_4) .. var_0_10(var_13_0, var_13_5)) .. (arg_13_2 or "")) .. var_0_10(var_13_1, var_13_6) .. var_0_10(var_13_0, var_13_7)
	end,
	lerp = function(arg_14_0, arg_14_1, arg_14_2, arg_14_3)
		return arg_14_1[arg_14_2]:lerp(arg_14_1[arg_14_2 + 1], arg_14_3)
	end,
	wave = function(arg_15_0, arg_15_1, arg_15_2, ...)
		local var_15_0 = {}
		local var_15_1 = {
			...
		}
		local var_15_2 = #arg_15_1

		if var_15_2 < 2 or #var_15_1 < 2 then
			return arg_15_1
		end

		local var_15_3 = 1 / (var_15_2 - 1)
		local var_15_4 = #var_15_1 - 1
		local var_15_5 = 0

		for iter_15_0 in arg_15_1:gmatch(".[\x80-\xBF]*") do
			local var_15_6 = (arg_15_2 + var_15_5 * var_15_3) % 2

			if var_15_6 > 1 then
				var_15_6 = 2 - var_15_6
			end

			local var_15_7 = var_0_2(var_15_6 * var_15_4) + 1

			if var_15_7 >= #var_15_1 then
				var_15_7 = #var_15_1 - 1
			end

			local var_15_8 = arg_15_0:lerp(var_15_1, var_15_7, var_15_6 * var_15_4 % 1)

			var_15_0[#var_15_0 + 1] = "\a" .. var_15_8:to_hex()
			var_15_0[#var_15_0 + 1] = iter_15_0
			var_15_5 = var_15_5 + 1
		end

		return var_0_11(var_15_0)
	end
}):struct("menu")({
	separator = "────────────────────────────────────────",
	preset_format = 2,
	preset_build = "starsync_beta",
	database_key = "STARSYNC_BETA_PRESET_DATABASE",
	elements = {},
	database = db.STARSYNC_BETA_PRESET_DATABASE or {},
	system_presets = {
		"\v•  \rStarcy  \v✦",
		"\v•  \rAggresive",
		"\v•  \rDefault"
	},
	system_preset_data = {
		["\v•  \rStarcy  \v✦"] = "IkBZ7BzbPkRFZr:vqX00wmoN>T1VB+gb{yigDEizT72TZvp9I.zF0P}*f]h2f*w3aCtp$3b}}@6qaK31lQUYRvjCh+k}uH@hBqXlh6^z{zbh]^i-EH+Ctx#xicGpAq6{PUvn]7fwM6)eCuVNEb%(orbRKx<urFX4kw:wgocD-uvl[vdn&g-*DsIqBAAW6wC%D7YjWyPfdMfRsCR{:>c#z:oq.6ndt0=y}i9O^8bWC?mbZSY!C2x$<uq$t/tu#LBp<s{ws8o/OmPIJiha8K}fe2TJnP)BDaUWQUvr+7Kfge9hbTcAEp<b#!kq+CDCUAAqdS[=*tqexfB5L[UA.PqvvrL*jj:fy}c@@VWkrposc%*48C%u9>d0!s0gBmlvbZQXUsr}/nlv0/]hbcK]pKkGIohl)HD1gqty/9q?i7w0Iz/xMgm]1tFn[?*wmSzgwCx$-Fu2aXff*)YGupe4hnP^gbg&1vKxjL<Od0NyxhBou0zbb4amSHq7xg+-ZxHaHxt3TcxDpzA>r.lh3B-f-?ohl)HD1gqty/9q?i7w0Iz/xMgm]1tFn[?*wmSzgwD3r1WB$d/cwf>nFqF6JQmSz6@c#0%pvL.*$jwv!8BuanUzez^rD2Dq?wl?VAo&LN/t$E}6fj34+ydSLhwhF6Eyg?6]paguuq8Q:1p&e%DgE=yvAa.^mk{OYwvrM{dfg5&Fiwt+Gwf>nFoLWcADm%H@yi?KBq+f?PqAWi&w]xsZC5RQXo*}#^yiB]nz.B7[AcA#+hfzAeqH6Qgn&R0xs-uMHyfhYVl1869h*wnfB8a93ha?d#pjk@aDlDZbc#peQt1S%ofhV4MnLsk1qy:wjo(Jsrx??MqdLL4Jyf2ytDsZ23fN3.KdKxjrw>KQuh+chsq^%k)q:L+wAX{cQvOH]&uqrgcDlBR-g/MB!t{jC!peAiXc$D7YfI9MMqG>[(CURo+ivDq0A6=xxBYAf$cu&oTb@x{pupuL)BxRfYC5*XRlQtcbx^O9&ze7?GrxJPLCQLX0p^DQdw?=R$w]YZ}z!SueDlCpyu3FLMB1IhNDS<3+qzg)Nq-VMTd%C(vwhex-w(zYadjcrzC5PM5rcR4Yq7:EHCv>rcA6c6UCUoqVe>e(Zx^m{)upu+%d0v4LoI46+Dpz)EpGqsbmTe0yC4KoCCQW5VzZ=@GnQkc2hCN}aDtE+wcse&tj:7<Zf!$7Zj:RoYvQhclgi[aOrEdb9C35]Mbsk{+qb/t>pH=%-n]msxgE=yvAa.^mlO{bCCuYqqoI4][m<SsSj:w&czcn35q-EiwluWu[pj4k5jV(5KzBEz?r6.WybxW0js$1RVDnW(Kko%e]B2NPNp^Eb]co#(ghFE2LpiHYbrD*]CdTjd6hATn^n?zukt%y$xfLz+Qlu^ujojJc=sYdCczcoQ%l[*bJtx.J4dKdn#wL(uHpB^OzBYI1cdr/U)AWVlBfG{%^s3H.dC5/0CgiNUuqc!GTEpB-]o&V9:Ctx.jgiDR{gBdfYsZAO3kS@Qwlu$7WpEowyy+*fhrc7o5hCkuoC5ZUWuuZJBp*e6Ykt2iEd}Hg*lv0/kbZp.OpfIDVDS<3+qzg)Nrw!08fl{8=t3DhCCyrOtaTQAwr=@0$jB6E{t3DhCCTW48zCjbWl]4IVjAAC>CyrBxpI}t3nkSL{CtrxKErPN2do5SWyIU+Hqb?Q3BX+N[c{Y)Cco#(ghFE2LpiZ.bCwZ>?cu&oNsuY2ieHA-efe^JYCtry4dr/RYr:{nGvS>$3cmy2(C5ZUZu3Z6pA:%k(b$JwewL)5fDpqdwhfZMyBr>JADQRH?AAMdADsX*Kv%7:PyCwe4c]9XEibqkACtJPItt)W.kR4aJqcEgFpiHzkr5=HeuuZoIB1*16t0)P&x>H{LC0E/Qt0+eqs-c9tz+&Juzcpo]CS[6mf!>sfm]:+IsZ-!6AAMdADnvufpiXf$pgnoBc0zZvrY8QLDm}9=vToC7bWCNUgd0Bnkuycmk#PasrEckKsAwZJnNTz$r:4g9C$q)6d0/CVi8ryoye^uxhy0u8CS[6kflRwLfD>aMbrWt%pB^OzBX:Rxe<:(1y+*fhrc7oDp?rp9CwQFTjWZ$Ql1%mXqA#:TnkSL{CtrscwkV.WC2iv5c#0YQnJY:uCwO%bz*jD8EnUoasX.aFfFb!dqEgU)p<c>cx((43w<{/!dNc-{x(XtOkx/)NaU[gookwAzi:C/=C5/0Bc3*Z{lqR.Zv%ru1vjC+oCtJPmh:F<3vMeJ}h*Wi3A+)AMk@{OAkZC7wx(e5%h.uUapB^OzBYo!ufl{9njBqrph^GA.eP@D]CwYM+fHP$=l]5}aeI*u(iXqWzDm}f<zfF-#wggwtqA#:TnkSL{Ctrr{g/DLnkR4aJqcEgFpiHR=r5=Hoa:uZRp:yolwklMFm<ZuwC0E/Qt0+eqs$>m>uqJ*#h^e<:C5ZUZu3Z6pA:%k/okwxzi4!coCwYM+fHP$=lVT}}t4{MLu43#PCS[6kj:xm[iX<3Al@v-CaZ[>oD1Y3vx)ixvsych*sX.aFfFdJ^r5=HeuuZoIB1*16t0)J*x(EMLDpqdwhfZMyBr>HzB3-6mpH=gAC%tv>gd3aKDReE3sY5EJwIFjnBYo!ufl{9njBqrph^GAXnMn>Cydp]Fg^+g]dq:o8d<lV<pF%zul[/((h*MS/q8JL]pj2Y3iXqWzDm}f<zfF-#zcZ4Cc3AadAWUTsf>CX/mr-3=C@Z4*e&mrhfEe7)rAR%<ky2^%t3DhCCU0gak4!hIk{Xylt6Jk5vkA4cy=sp-sYXxzDpqdwhfZMyBr>JPb#(^BA-LaMC5ZUZu3Xs[B96S*dMfZ-fEf{.DsZ23fN3.KdKv$LzZF[oA:8:NC5ZUZu3Z6pA:%k*g*qRVwM6)eCuVNEc3rm2odAm!m)ZAUvk.g:l[*briyum=oiVQod<lV<rwl4bC5/#@wh3U^iyw6wktTQhiXqWzDm}c5bx$RJb#F(6sX.aFfE]%PDpqdwhfz[BycTH^i7=.!dNc-{lo5:PgJ#Vwv>Qa#wMHWil[Zq>CS[6kflRwLf&-3AlU5SimospPrXO@2t0$4{w&B{fgjqc9AAMc=DpzvFz*iWpsTXLWzdDZmDtvsLC2qjWkxP{Od>=fstq!92DtvsLC2qjWkxQ0$gKBBTEr/D>vn5)NC5/0TkTG^jy+*fhrc7oDr.b2[DnFk$kx]vJDOoL.y+N2Ai.RE)C5ZUZu3Z6pA:%k(c0zZwk6/aHk}3IagiNUuqc!GVf(*=Drv7/%CucLGv%owcdKdnIm[$EUmp64MCQVpcbZK2Qtq5@ne(M82zAS4{l##K0C}-#mhb[(<uro1edna+dB%Pagzf^&)jt?yGs3Y2ojYlo6lv9A-giMI]B3B!yePu55iXqWzDm}f<zfF-#ll]F)qA#:TnkSL{Ctrs0iA4BRrX5w?CUqm:kR(>lr5!LOj:fUCmp7peuro0rcmQ]CDsX/>fNvqekTnjdd{kh+hZ7v]r5^c2j:xOrwh5l(xi{0vmO$<qxm1}VzfP!uCWiTZyIU+GrxJPLCQK$fyJ<5pdQ()tqG1BokR+#oln}wpA5z.-ha-6yktTQTCTs}DCS[6kflRwLfD>aiAvr8RpB^OzBX^Ahup5%Ny+*fhrc7oDp&ocSCwQFTjWZ$Ql$YvYbR@LDrv@fiC0E(eo)ow-aU[gpwIC=XzcoQ%l[*h+x&nm-C2iv5c#0/Tn]EvBC}83PkXqe>raHh&sX.aFfE]B#CwO%bA=#EKDNTg/zAfZyjU4{@e>]L/bZ8BdoiKUvmP}G?AAMdADsX*Kv>Gh:rXwUEktTQ*Eox(wCtrxQtxUAth:/})eHA-efe^JYCtry4e<&w)zZGTEsY5EJwIFjnBX+O5svdsHy+*fhrc7oDpG6hmlv9A-giMI]B3B!ykZv=zd]o?jlv0b?byi]Qi8rL0ydoW#nkSL{CtrxKErPN5s7Kmim{x8wmp64MCQVpcbXwhKqdI%NeHA-efe^JYCtrr]dogOnjZ7f$w[9=ykR+UVCQN8$vqnqUEp^Xwkt0kDc%G8Ik}3E>j:fWLaU[goco0nqiXqWzDm}f<zfF-#C0G1^e(M82zAS4{l##K0BtdAvjvBy0ErX24c$D7YydJOVAE75Ws2CjKolqC5Eox(wCtrxQtxUAth/%vSfEPH&nMn2qydoB2gKgDmp^wUKr4x[JA-L7ACuWD}El}<fC3o6esY5EJwIFjnBX+jLsA!Q+pcz00ePke#vQ?h)lv0f-g^:[}gdVOeqAvYxDtvsLC2qjWkxQ17gBdfYsS]TSw&1E7CXOEFt%{v(tsqBIe(M82zAS4{l##K0B$^SyA.O]AvT6OMmp64Mh8n&ii6!Zbgeh!bmnVxJk{p1*BYx.>d0N}4hATnLAD(Q)h-jikCtrMkt6s)*qc!GVf(*=Dp=8xfDsZ23fN3.KdKxjrw>KQuh+chsq^?N=qa98*cojB.dOA#&pB^OzBYyaFs9wQLD1nQ4v(V]4dNc-{k@{OAkZC7vcl):-x^DS2zcoQ%l[*b/gi#w}s2Cb2c2bX1xe&HOC}83PkTECCo/3#&DsFP]d}I^rCskjPo)w&XDOoL.y+X$fxim#ik}ukwzG/e>sUs]pkt2iEd}Hg*lv0/kbZp.OpfIDVDS<3+qzg)Nrw!08fl{8=t3DhCCyrOtaTQAwr=@0$jB6E{t3DhCCTW48zCjbWl]4IVdqQn1bY=p8c$Uq5DtvsLC2qjWkxQ0$gKBB8n)jD7j#W*wC5?yMa.AlIra{C{sY5EJwIFjnBYx.>d0N}4hATnNviWHIAAMdADsX*Kv%7=$s$1O}g<@>Tdp1zFlpTKvd0!r*s2CjKolqC9wIuq3r5=HeuuZoIB1*16t0)M?yf9n(DpqdwhfZMyBr(2Qi6q57feU<HC%tv@k0.tfAAUXPyIU+Hqb?Q3BX:Pat%QI6co#(ghFE2LpiF@Hq:12zd%TV.t3DhCC5xrsd>1BGCtrxQtxSm/vK+tpxGXI5piYilDpqdwh83vbhCepbf/Z}lwM7&VqBrVAlpc0ly=$ahyIU+Gr-7T#CwQFCi-fPIA=j@XB3&6mo?[LzCS[6kj:xm[iX<3Am0rlfj.(itq:12zd%TV.t3DhCC64g>ul%+>C5/0Bz.K^Oy/bvvgd$!qh+3}&hfpc4nQh^Ip^wXIhzcXdj#W*wC5?yMa.-Vebo}zdd<lV<p=9P5DsZ2ukVf%lpEmx]yIUREzcoQ%l[*h.xI@d.C2iv5c#0=Sn[HIlC}83PkXUmYhA#yYd<lV<pFkFvq-Xh=q*9gfx^F6GiylXYbZSY!C2x$<uq>nZv<#Q#Dmp^sc$lTACS[6kflRwLfD&.yeHA-efe^JYCuD<Re{y8waU[gtdjW5%np9ECCS[5(rA7L[cnfNXj--qBB6p%!C5/iwo*H/(co#(ghFE2LpiHd@q:12zd%TV.t3DhCC4-*kjYjJ}C$p!otx-?=ABz*ae)PSBo?[IgCQN8$vqnpVjA+)kgd$!qh+3$8Dpqdpk4=/TojJc+sY5EJwIFjnBX+UCzb-FEq^KV=j--qBB6p}LfLKZ8nQ1D*C@f+fh*WYkkux)3luLW[yKddjv>@syg*T)up^Xt>CwQFTjWZ$QCX6&le(M82zAS4{l##K0CRA&Jv[g&luro1edna+dxlXF:k6G!jgD{7Gs2@96BWQNGC5ZUZu3Z6pA:%k>djW5%np9ECCS[5(rz=s!s$TLVo!e4/q.xIoCtx.jgiDw<rA.^AbWAuPa-ZBqCtI4Yo*H/(co#(ghFE2LpiHFWqEgU)p<c>cx(bK@zZ[a#u43#UC5*F:l{@ZOdj4$%ohv=$nkSL{CtrxNDW4.!uvt9=hf&wIk1PfsBYSxrh.X@+v[g&luro1edna+dxFH(lg<i[uh.Yz{sY5EJgaEfMkxFwkmmn*Pt@N7vqZBbwtpRfHq-l*ZC6m*>g=/&6w?v5fmp64MCQVpcbXRssDN9[XizA!7k5>P>DlErahfR>(DReDWvJ^QKs8o/Oe*%^?sA#wXp^xkws:0}me*$l=rAzz9s:1*lybf%LsY5EJv%}&)DuB3HoM%n.aU[gvm[$HSzAS1*DsQL^k2$S?q.rfkc#7L-kuycmk@}RUc3J9Xs12!mDVz#bkR+#oln}FSlW8u>r5]jJB9Ia]fNV(6l[*c6h*n4MEk(y&sY3I(mQ/OuCQM)3d0X3]wlh9zyIU+Hqb?Q3BYo!ufl{8)hzdsxyIU+Hqb?Q3BYI3?DWogID1PAKoNQ/5pHXGKC{T{.gK88xDOoL.y+N1#jZ{YphfA?4uuON?oiKUvmP<H:C4kOzDpqdwhfZMyBr(fzqZBbwtpRfHe>[=ufm35[s2CjKolqC9wM7&VqAvGiwoI#YD1o(aB%X>^zAS4{l##K1gi+iYDRlT=eHA-efe^JYCtrsbc0k4kf[1m-j--qBB6p}nlm(8nD3S$GB#1qaxi{0LkToGACS[6kflRwLfD>7PgF}U9AAMdADsX*Kv%7Q(vo#oDyIU+Hqb?Q3BX:u9u3Z6XkToD)s$?vIn{BonDsZ2ukY{9$papy8j-K!bd)nb-CQL1AfNs)5lq?!Rc{]tak4ea/CS[6kjWIbzo/3#&C6=XBDoudlk}t=zf*Zd$v(FM@gd0Tsc$D7Yydql1w{M9!qGa%GyIU+Hqb?Q3BX<}:tx:{!pcz00eP>P5jYjJ}C$p!otx-?=CvKJSc3AadAWUTwfIj(LqfChWoiKUvmP<:?Br@!oC}83PkXLp+q9odFiylR-fdogmCS]K[olTeZaU[gpwIC=XzcoQ%l[*h+x&nm-C2iv5c#0/Tn]EvBC}83PkXqe>raHh&sX.aFfE]B#CwO%nv%xzdsTXLWzdDH*c#I49k%l.DyC5s=zx%x<gd$!qh+3$8C5ZUZu3Z6pA:{ZJfJG/KdNc-{C70I1kZb$FoiVN/br51RiXqWzDm}f<zfF:1A4THLB6ZwuAAMdADsX*Kv%7NsoJTScyIU+Hqb?Q3BX+}Gdmet@y+*fhrc7oDpE6hNk}t=zf*Zd%cl)?Ff/R%eCXPX$C$p!otx-?!msxw$oJL^.BW]UrDpqdwhfZMyBr>DweM34AiXqWzDm}f<zfF-#xdl&8C0f1}D1HLBC0E/Hfl!)Qpgm)cDvoyHz:c&uCQM=:wi?RUaW73Bd<lV<pD{0-k@{OAkZC7wx(e5?C6lbIi4!coCwYM+fHP$=lV+1@w&@F9u43@.CQN8$vqntTv@V/-uro1edna+dC70I1kZb$FoiVN/br6Z<wItJ7qaT.Ni+?bee&d=5ktTQThEQ[!C5*Rwc3JMYiEKkjhfJeDAAMdADsX*Kv%7Nid{d1jsX.aFfFdiLq^%k)q:L+wAX{d1f)Lu]A-c7rlv9A-giMI]B3B!Fq8oFwzcn2tf>JjZp<u.1CWiY>bQ>3si4!coCwYM+fHP$=lV$d$xl3ZlC4bXIDpqdwh85-loFX$num)NJfi}pgCQNA7zC:[du2RFRrao=?A-L8DDlCpyu3FLMB69Anl{&C6i4!coCwYM+fHP$=lW7j#t5meZzEMM(CtJP}kZcB2iEKkjheL<faZ[>ol[/)kzb:W!fJJvqc$$!/pHXGKC{UgEt6B*^pcz00d]n0Emp64MBYx.UDOw95iyw6wktTQhiXqWzDm}c5bx!8VfFmM^sX.aFfE{7kCS]+DErwH[vj#!ABU$^IvK0DRC$p!otx:aUtrb5cghXsXpcZWkDlDZbgiW1Rl%SbthZS6VzEN@#q-l*ZC6m*>g=/&6nhqVrkR+#oln}wpdTjVArWoLCv%GFCkR+#oln}wqfNue]p^diiElRWGi.RLAC5/#@wk>cRzxTo@qcEgFpiYiQCwY#Ko*Tewy+*fhrc7oDpFb4vk@{OAkZC7wx(e5?CYk9QzEMM(CtHUek0.jYco#(ghFE2LpiZ.bCwO%kvS$QSC3xksc)pr*AAMdADsX*Kv%7=$np9P[b{=0amp64MCQVpcbXOAHmp*TZsY5EJwIFjnBYqNXf*Zgmgb.DUyFuQep<Lugq:12zd%TV.t3DhCC566pi4!coCwYM+fHP$=lWyC2xjB+YkR+#oln}wpzz=MPpD-]ssZ-U4j#W)Af?j@.rcJgZvjDCusY5EJgCZTUCQN8$vrCM@s$1O{kZ3%&mp64Mr5^c2j:xOrwh5l(xi{0vmO$<qydyJKB:dTCCWiTZyIU+GrxJPLCQK$fyJ<5pdQ)c.A.7g[kR+#oln}wpA5z.-ha-6yktTQTCTs}DCS[6kflRwLfD>aiAvr8RpB^OzBX^AHiZOddy+*fhrc7oDp&ocSCwQFTjWZ$Ql$YvYbR@LDrx$?0C5?.ttt!=NC2iv5c#0-Rn[HIlC}83PkXR]cDOoOsd<lV<p<lCkCwQFTjWZ$Qz=XR+m]%[WdNc-{DsZ2ukVf%McuTJIj--i1c#I49k%l.DyC5s=zx%x<gd$!qh+3$8C5ZUZu3Z6pA:{ZJfJG/KdNc-{C70I1kZb$FoiVN/br51RiXqWzDm}f<zfF:1A4THMC$foaAAMdADsX*Kv%7NsoJTScyIU+Hqb?Q3BX+}Gdmet@y+*fhrc7oDpE6hNk}t=zf*Zd%cl)?Ff/R%eCXPX$C$p!otx-?!msxw$oJL^.rW]?bDpqdwhfZMyBr>DweM34AiXqWzDm}f<zfF-#xdl&8C0f1}D1HLBC0E/Hfl!)Qpgm)cDvoyHz:c&uCQM=:wi?RUaW73Bd<lV<pD{0-k@{OAkZC7wx(e5?C6lbIi4!coCwYM+fHP$=lV+1@w&@F9u43@.CQN8$vqntTv@V/-uro1edna+dC70I1kZb$FoiVN/br6Z<wItJOqaT.Ni+Y{-nILGuktTQThEQ[!C5*Rwc3JMYiEKkjhfJeDAAMdADsX*Kv%7Nid{d1jsX.aFfFdiLq^%k)q:L+wAX{cRAB?:=A-a}@lv9A-giMI]B3B!Fq8oFwzcn2tf>JjZp<u.1CWiY>bWkj!i4!coCwYM+fHP$=lV$d$xl3ZlC4bXIDpqdwh85YTCT<CDrao=?A-L8DDlCpyu3FLMB69Anl{&C6i4!coCwYM+fHP$=lW7j#t5meZzEMM(CtJP}kZcB2iEKkjheL<faZ[>ol[/)kzb:W!fJJvqc$$!/pHXGKC{UgEt6B*^pcz00d]n0Emp64MBYx.UDOw95iyw6wktTQhiXqWzDm}c5bx!8VfFmM^sX.aFfE{7kCS]+DErwH[vj#!ABU$^IvK0DRC$p!otx:aUtrb5cghXsXpcZWkDlDZbgiW1Rl%SbthZS6VzEN@#q-l*ZC6m*>g=/&6nhqVrkR+#oln}wpdTjVArWoLCv%GFCkR+#oln}wqfNue]p^diiElRWGi.RLAC5/#@wk>cRzxTo@qcEgFpiYiQCwY#Ko*Tewy+*fhrc7oDpFb4vk@{OAkZC7wx(e5?CYk9QzEMM(CtHUek0.jYco#(ghFE2LpiZ.bCwO%kvS$QSC3xksc)pr*AAMdADsX*Kv%7=$np9P[b{=0amp64MCQVpcbXOAHmp*TZsY5EJwIFjnBYqNXf*Zgmgb.DUyFuQep<Lugq:12zd%TV.t3DhCC566pi4!coCwYM+fHP$=lWyC2xjB+YkR+#oln}wpzz=MPpD-]ssZ-U4j#W)Af?j@.rcJgZvjDCusY5EJgCZTUCQN8$vrCM@s$1O{kZ3%&mp64Mr5^c2j:xOrwh5l(xi{0vmO$<qydyJKB:dTCCWiTZyIU+GrxJPLCQK$fyJ<5pdQ)c.A.7g[kR+#oln}wpA5z.-ha-6yktTQTCTs}DCS[6kflRwLfD>aiAvr8RpB^OzBX^AHiZOddy+*fhrc7oDp&ocSCwQFTjWZ$Ql$YvYbR@LDrx$?0C5?.ttt!=NC2iv5c#0-Rn[HIlC}83PkXR]cDOoOsd<lV<p<lCkCwQFTjWZ$Qz=XR+m]%[WdNc-{DsZ2ukVf%McuTJIj--i1c#I49k%l.DyC5s=zx%x<gd$!qh+3$8C5ZUZu3Z6pA:{ZJfJG/KdNc-{C70I1kZb$FoiVN/br51RiXqWzDm}f<zfF:1A4THMC$foaAAMdADsX*Kv%7NsoJTScyIU+Hqb?Q3BX+}Gdmet@y+*fhrc7oDpE6hNk}t=zf*Zd%cl)?Ff/R%eCXPX$C$p!otx-?!msxw$oJL^.rW]?bDpqdwhfZMyBr>DweM34AiXqWzDm}f<zfF-#xdl&8C0f1}D1HLBC0E/Hfl!)Qpgm)cDvoyHz:c&uCQM=:wi?RUaW73Bd<lV<pD{0-k@{OAkZC7wx(e5?C6lbIi4!coCwYM+fHP$=lV+1@w&@F9u43@.CQN8$vqntTv@V/-uro1edna+dC70I1kZb$FoiVN/br6Z<wItJOqaT.Ni+Y{-nILGuktTQThEQ[!C5*Rwc3JMYiEKkjhfJeDAAMdADsX*Kv%7Nid{d1jsX.aFfFdiLq^%k)q:L+wAX{cQbTs>yA-a}@lv9A-giMI]B3B!Fq8oFwzcn2tf>JjZp<u.1CWiY>bWiYpi4!coCwYM+fHP$=lV$d$xl3ZlC4bXIDpqdwh85-*rCcIKgjqc9AAMc=DpzsqEqz&dtx>3wgB2gMC4beCCwZ>?cu&oMe]=a:urFX4kw:}gk@{OAkZC7wx(e5?C5@7iCsDl}CS{Bijv822eHtQDkta0<xEd**Cw/Ysv%h(}qA/qwsX.aFfE]a!Cpu/EbslrWqbRQld<lV<r.2[lCwYM:d0/CUj$oMlkxo[IAWUVTC5ZUZu3Z1ev>6&urC%HlpB^OzBYIu}bZj9dumHa-j.3YyC}hP-lv9A-giMI]B3APHz8aO8p<L#0ln}Fkj:FnWv>@mle<@#iix5o}CwZ(pt#JTBB-}}ElnQ-EBX1nqC0E/Qt0+eqsT[U<g/+>VC4k!CC0E/Qt0+eqs$>m>uqJ*Ll47$pqAvGiwoI#YD1o(apI}t3nkSL{CtrxKErPN2do5SWyIU+Hqb?Q3BX+RrbTBEyco#(ghFE2LpiZ.bCwZ>?cu&oNrxJMdeHA-efe^JYCtry4dr/RYr:{nGvS>$3cmy2(C5ZUZu3Z6pA:%k(b$Jwpx(EMLDpqdwhfZMyBr>JADQRH?AAMdADsX*Kv%7:PyCwe4c]9XEibqkACtJPItt)W.kR4aJqcEgFpiHzjr5=HeuuZoIB1*16t0)P&x>H{LC0E/Qt0+eqs-c9tz+&Juzcpo]CS[6mf!(f)CVn)7sZ-!6AAMdADnvufpiXf$pgnoBc0zZvrx$?0C5?.ttu0NEh9DjQABZ+Fk4!hIf?b1]qFFY!jAU)-by0GXDtvsLBYyK<tx?LAmR^iNe?gsBm@?duC0E/Qt0+eqs-ulub@FntdNc-{xlV:lbZqHiDOoL.y+N2CsAb-mCtx.jgiDxvj##2RyIU+Hqb?Q3BX(%MDV%sfpcz00eKTkGko@3!Cu3[NmS@/{x<jFwc3AadAWUTyfIk}CBA]u2p^w.Ggj7V#pB^OzBX)o)j:g:Cpcz00ePjYAn>h%bC}83PkZE0ukTnmak6q3(A6=xxCxt@Ys3[/is-nHXlSEtSDtvsLC2qjWkxQ0%papy8j--qBB1n{?CwQFTjWZ$Ohg6S)cs5/4DtvsLfLK6@nQr*is2CjKolqC9wmOX8r5=HeuuZoIB1*16t0)r:x>H{LC0E/Qt0+eqs.]%rz:dMKkR+#oln}wpz-8VZkrTmaby0Htkux)3lt{c/d0N{mDOoL.y+N1#jZ{YpBX+}Gt%QI6co#(ghFE2LpiHhofLLGom%WQgs2CjKolqB(hzE:dCtzZ8k0<Nhy+*ckjvim%c[4M9C2I&[hfz[#A3W?@fgY.Nul%+>C5/0BA4<)Yy!e>vuro1edna+dxJv@lfM}Csqc!GVf(*=DpCb:MC%udXgiDOVlr!W.jAT*[iXqWzDm}f<zfF:0Eop!scs5/4DtvsLfLA^#lv7{<szh>#i:DGAzcoQ%l[*ikv]DYBg9}6zw>KQuh+chsr5=HeuuZoIB1*16t0)A^xGQDVC}83PkXqO>ycM]rv(3qpfEe7[qa=gNc[]u+o&=B5gd$!qh+3$9C%tv@k0.tfBxQ%Xp?zBGD1I7NlU[FUi^bHCqc!GVf(*=DpKLCVl[/((h:GFRco#(ggdK/OzBEz?r6.WybxW0js$1RVDnW(KcujoMln{+]u3x4(cr+OjsY5EJwIFjnBX<]0fm4hdb}%KEd>h&/r+s#Oln}z3tt[@*s5zvtd<^nzmK?5nCtx.jgiDOJe)0jpm0Sq%ojG$HC}83PkTvB.co#(gh6%L)c$%#8CwQFTjWZ$Op+)t=uro1brv8xBf>SErno(WHp^vubyFuQep<MR8k}uIFgJ#k.c@1}Ih*Wi3A+)EhAa-oHs3Xuxr=ia.vP+scz:c<1k}uH@hBqXlh6^z{zbanJbZSY!C2x$<ur5<!Cq1kjqcEgFpiRa*DlBRtEo7G5aV$3vqcEgFpiYiQCwZ8QEmb?=Bsz2Km<Jdxe*$r*lv9A-giMI]B3B!FnhCQsg!H}oCS[6kflRwLfD>3UC#OE2AAMdADsX*Kv%7=$s$1RVDnW(Kc$atPC5ZUZu3Z6pA:%k(c0zZvrY2kmCpu/Ebsj)<pagASuro1edna+dDsX=]fh%[-q^KV=j--qBB6p}RfLTVDrc*#ts2CjKolqC5b@!27Dm}crhf?z/k%vN$qGk(bDtvsLC2qjWkxP:NzcYB*eHA-efe^JYCtrrFbVu<7kR4aJqcEgFpiHInq.6m%d%B:koiVN8gH.?kia$DrCtrxKuv24Ds2zVUdMf[BwIDh0DsZ2ukVf%lpEmx]yIVd2DtvsLBYIu}bZj9djVVCOh/-?ps-V})CUH}ghH4zADP=Tss2@96BWQy^k%o0bq=t?SkR4aJqcEgFpiH.*qEgU)p<c>cx(tW$nnIdDkR+#oln}wpAw.?:ha-6yktTQUgD3<tCS[6kflRwLfD>c+qx)AgpB^OzBX<]ysBaKSkTnjmktKQjDtvsHCwQFTjWZ$Qm}+!bc3AadAWUTzfIk}CBA]u2p^w-nBV8EdpB^OzBX+UCzC@P4s5To.c$%#NaVR>*y:svhn{j8=qc)gfdQ%]Kp<KMHk}3hKh*vIBDOoL.y+N1#iXqWzDm}f<zfGbweIqlyd<lV<r4fsJC$roADW4.kt#:&QB%X>^zAS4{l##K1giNW<uqiZDeHA-efe^JYCtrr(c@SobkR4aJqcEgFpiHqfq:12zd%TV.t3DhCC5Z}&i4!FWCUH}fbZp.Fpgk[:zGE{.kR+#oln}wqfNue]p^eIJt1-vGAAMdADsX*Kv%7NuyI^3ge(M82zAS4{l##K0B1?rix?rIOEr^U]j#W*KC%tv>gd3aKqepF3vpI6rxF:4fCtHUeuuZl?pcz00eQg&ai4!coCwYM+fHP$=lWgq0Aaqy:mp64MCQVpcbXIvyloYP?v(3q]kux)3lt[..dT2/mqc!GVf(*=Dr4fsJC$roADW4.kt#:-[r9y[?mOLx&lSkP^zfF=aaU[goqDl)*fEf{.DlErahfR>(DRD^!eHA-efe^JYCtrr#t#B#PC2iv5c#0JLn]DgDCu]SxiD/Bvt0$+jbQ>3tsXzKPC$p!otx-?!npbOBxi{0Lb@G%KCS[YcgJ==nh-AB8Aaqy:mp64MCQVpcbXO}VrwX(trYqZQAAMdADnl%twoI@@x*u}<d}{>Sq*IU)zzK6[k%]*8x/QxPvPjW#p^M^OCQM)3d0X3]wk>&QeHA-efe^JYCtrs5En$FXxEXl<DnW(Ki.y$ICu)Baiwta)C0Zy>ktbHfA-(g2CwQFTjWZ$Oi9QOQt}d6=z!h^zCtx.jgiDR/papy8j-R@%wIup$rAzz9s:1*lybf%LsY5EJv%}&plRQN0e{y8waU[gvq8oFwzcpf{C0Fi2ksfSCo?^%2yIU+Hqb?Q3q*JpomT4WPq8{%4nL}S%aZ[>oCu(*?t%ZLgcs?srvTzxVhA(nbC5P=8i^kZqgaEDjgd$!qh+3}1CUH1}bSf:PC{)&3gd$!qh+3$8Dpqdpk0?L-kx6HYoGuTbAZUg-r4Q)-a:DQQt3DhCCTW48zB(oRlv9A-giMI]B3B!yn)@#hiXqWzDm}f<zfF:1A4c0GvPjW#p^XkBk@{OAkZC7wx(e5?CYk9Qz7X<#CtzW>tx}LzaU!dWsY5EJwIFjnBYx.UDOxeMv[g&luro1edna+dxD}<)wP&5@qc!GVf(*=Dr9Kb)lv74nhBoxso/3#&DoURjjYjJ}C$p!otx-?=yDboMe(M82zAS4{l##K0Dn65Cv]dtlgd$!qh+3}/hfA?kj:g:Cvj3j.h*)znm[[kcCwQF>dT2/mqc!G7gChBEc$D7YBYx.>d0FVRC$8%$B.L5Vi6Yt:C$q{=fNb=]uvsK$q7$).m)GgVCXOEFt%-<My+*ckjvim%c[4M2Cu(*JvROzNno5/rgd$!qh+3}?hfpc4nQh^Ip^wVrlp-wDj#W*wC5?yMa.T$$c)T1jd<lV<pKLz/lv9A-giMI]B3B!zzC++8zcoQ%l[*hXxhH(sgGX<3kZt?xA=(82qEgU)p<c>cx(+$2w<{/!dNc-{x!Rq?flZhxaU[gpCvS<XzcoQ%l[*ihs1)lps9F{tktTQ>wM7&Vq-l*ZC6m*>g=/&5jzv>:g^+z:CtHUbts9TKy+*fhrc7oDr.2[lCwYM+fHP$jfE7^UsX.aFfE]2cDlBRvk0<Nhy+^XUnn?7Cmp64MCQVpcbZK0irx<Cxe(M82zAS4{l##K0AXIiuv]dtlgd$!qh+3}^hfA?4uuON?oiKUvmP<T!B:cblCXOEFu3OUoiX<3Al])?.j#W*wC5?yMaWFn2k@:0.q!Gx4iXqWzDm}f<zfF-#wKwd=Aaqy:mp64MCQVpcbXG1&nl{Bnv(3qnDtvsLBYyK<tx?LAmSJVJvJ^QKrA9]-lu$jPxhS4ZC2iv5c#0SOn(oy}DpqdwhfZMyBr>K2p*kR%AAMdADsX*Kv%7N1sxY#mze7?GrxJPLCQK$fk%WK-co#(ghFE2LpiRa*DlBRvk0<Nhy+^XTlu$[zk$+r[C5/SHyiKI$pcz00ePLu1us+(rBYJ9EdND6:lr^zGe(M82zAS4{l##K0BUEF>C5}{UktTQSeG[<[CtzZ8k147Idj4?-DV7q^x^#?TC0E/Qt0+eqs$$p!s3Y2ojYlx9k}t=zf*Zd$AX{d1f&{zVAAMdADsX*Kv%7N}kp]nSbWAt{iXqWzDm}3zmSJxnq9[kFa.@rBrv7/%CS{Bijv7rlCY=tiha?d#pjjD)C5ZUZu3Z6pA:%k*g*qRVwM6)eCuVNEc3rm2odAm!m)ZAUvk.g:l[*briyuntmjABRd<lV<rwl4bC5/#@wh3U^iyw6wktTQhiXqWzDm}c5bx$RJb#F(6sX.aFfE]%PDpqdwhfz[BycTH^i7=.!dNc-{lo5:PgJ#Vwv>Qa#wMHWil@bj9CS[6kflRwLf&&maswS6+d{Vg[CunlRe{zj#n)K.kwHYP8D3zg(CQNA7t5kEht1S%ofhV4QhcUnTC$p!otx-?^Eop!scr>[0B.h^VC$p!otx-?!msxw$oJMTggeq{uy:qH@B3.Gcw&8&2yIU+Hqb?Q3BYI3?DWmIvt0El}h*Wi3A+)AMw?edaxM!w#qc!GVf(*=Drv7/%CS{Bijv7x7bqBvYsY5EJwIFjnBYx.>d0FYGEpEEIt}d6=m[lr5DpqdwhfZMyBr(fzfG}c?i4!coCwYM+fHP$=lWpw2s2A%6mp64MCQVpcbZ7E[jz/x$h9r:wkuycmk%na=t0^KJy+*fhrc7oDpC3A?k@{OAkZC7wx(e5?C0WDMjYjJ}C$p!otx-?=zAgSCc@}<xpiYAoC0E&)dPwxvjW10:CTU}+mp64MfEwncn{U56iwt+<q:rPClQavklv9A-jWKEgy+*clq8oFwzco1.qe4$fz=G}YlP/P/peJ]]j#W*KC%tv>gd3aKC4:f8yAVRPjYjJ}C$p!otx-?=ByFcOc3AadAWUTufIj(LqfChWoiKUvmP<Z*Br@!oC}83PkXI@ie??Jlh*Wi3A+)AMx!-Hgbx({laU[gpg<@FLwM7&VqBrVAlpc0ly+x{GsX.aFfFb!dqEgU)p<c>cx((43w<{/!dNc-{x(XtOkx/)NaU[gookwAzi:C/=C5/0Bc3*Z{lr4+DDS<3+qzg)Nq^?d=dr!Qmdk%KvvQ.ovj#W*wC5?yMaWFdvco#(ghFE2LsVm]+Ctx.jgiDLBd>=fsDPVU1j#V+Er4Snufl.p%B1*16t0$b?AXpV)k@{OAkZC7wx(e5?C4r11jYjJ}C$p!otx-?=xG5<MqA#:TnkSL{Ctrs3vn]ist{jC!peAiXc$D7YydxQkC6lbaoiKUvmP}G(mp5!Oxe:0!v%h&{qc!GVf(*=DpFkFur5=HeuuZoIB1*16t0)u+x<bjxCu]Sxg<zhyDP=Tss2@96BWP8xDlDZbgi)K&utjQWlS^VszcoQ%l[*iqwMgSwq^KV=j--qBB6p}QfLLGom%WQgs2CjKolqB(CYMhnCtzZ8k6Yv]iX<3Am0?KHAAMdADsX*Kv%7:1d>=fsDPVU1j#V+EqaT.<e]0<Id(oQ(e?7TYpB^OzBX+[nt0$4&t@N6MA-1Yrp!(vik@{OAkZC7wx(e5?C5pI.ul%+>C5/0Bz7[O2dNOz=Er^?@A-c7el[/(nb#[8vpD%a}qcEgFpiYrRCS]+DEl/epD0kCRnNTz$s8o/OfLLGom%WQgs2CjKolqB)g9]{SC5*RxfM}Csqc!G6dOjzxD3zg(CQNA7zC:[du2RFRrao=?A-L8DDlCpyu3FLMB6rxWxjK}+p^Nw{C5ZUZu3Z6pA:%k*g*qRVwM6)eCuVNEc3rm2odAm!m)ZAUvk.g:l[*briyum=oiVQod<lV<rwl4bC5/#@wh3U^iyw6wktTQhiXqWzDm}c5bx$RJb#F(6sX.aFfE]%PDpqdwhfz[BycTNwB8B^0dNc-{lo5:PgJ#Vwv>Qa#wMHWil@bj9CS[6kflRwLf&&maswS6+d{Vg[CunlRe{zj#n)K.kwHYP8D3zg(CQNA7t5kEht1S%ofhV4QhcUnTC$p!otx-?^Eop!scr>[0B.h^VC$p!otx-?!msxw$oJMTggeq{uy:qH@B3.Gcw&8&2yIU+Hqb?Q3BYI3?DWmIvt0El}h*Wi3A+)AMw?edaxM!w#qc!GVf(*=Drv7/%CS{Bijv7xhh8ot{sY5EJwIFjnBYx.>d0FYGEpEEIt}d6=m[lr5DpqdwhfZMyBr(fzfK4<.i4!coCwYM+fHP$=lWpw2s2A%6mp64MCQVpcbZ7E[jz/x$h9r:wkuycmk%na=t0^KJy+*fhrc7oDpC3A?k@{OAkZC7wx(e5?C0WDMjYjJ}C$p!otx-?=zAgSCc@}<xpiYAoC0E&)dPwxvjW10:CTU}+mp64MfEwncn{U56iwt+<q:rPClQavklv9A-jWKEgy+*clq8oFwzco1.qe4$fz=G}YlP/P/peJ]]j#W*KC%tv>gd3aKC4:f8yAVRPjYjJ}C$p!otx-?=ByFcOc3AadAWUTufIj(LqfChWoiKUvmP<Z*Br@!oC}83PkXI@ie??Jlh*Wi3A+)AMx!-Hgbx({laU[gpg<@FLwM7&VqBrVAlpc0ly+x{GsX.aFfFb!dqEgU)p<c>cx((43w<{/!dNc-{x(XtOkx/)NaU[gookwAzi:C/=C5/0Bc3*Z{lq?!(oghK3fe#owDpIamx*N7#nm>[Bw*6oZnkSL{CtrxKuv24Ds2CjKolK&Cs3H.dC5/0Bcu@lwrWq/*s$?vICXoGAC5ZUZu3Z6pA:%k(c2bX1m[(YJDpqdwhfZMyBr>DIszAnej#W*wC5?yMa.J-qmpQNah*Wi3A+)AMxF-:twQ3ygvkA4ajvim%c[4Mdlv9A-giMI]B3B!FnhCQsv{H{6r6-t)a:m/!B1*16t0)sxl3D<BC5ZUZu3Z6pA:%k/qC]2<kw+c<BYIW1d0Xv5djxHNf/R%dh-0c!l[*cigd1oMibHn@g=53PdNc-{xivn{bZafgqc!GVf(*=Dp?g?mk@{OAkZC7wx(e5?C4$kWd)mYGlv0b?byi]Qi8rN1p!@J:zAS4{l##K0tx&>0rWq/*s$?vICXpFNCQNw=wo}=%r.Ds%c3AadAWUTtfIj(4pd6hlz.=Jxkta0<x(EMLDpqdwhfZMyBr>H4r6&S&pB^OzBX+O8s9W2Eybf{ky=spnwgx3slU{gTcu}ZkDOoL.y+N20ibqkACtJPIt#KcJsV}17peLFzA-uTbk@{OAkZC7wx(e5?C5R!bus+(rBYI1cdr/U)Ax^nDCS[SngCZmwlV#{MiD]vIr3(/=lrd]EpA@Z)k{/MCkyb+8s2CjKolqB)B-hQLDlCpyu3FLMAWVkSA-1Yrp!(vfC2I&[hfz#ph-Auqs43eodNc-{CwQGasWB.?whmd^kxo[IAWUVTC5ZUZu3Z1ev{Kz6y:qX#pB^OzBYI1cdr/U)AWVlAwk$(}r9&GPC5/0CgKhh^k%vN}n]=k4peC1uf>CYLqfChWoiKUvnPNmyp^m]tC{WPSvob7gq^8Nyd}Q.:pCNtTC5ZUZcvec<tw[:murFX4kw:}jlv9A-giMI]B3B!DdjW5%nlW#8lv9A-giMI]B3B!FnhCQsv%@Snl19DnzG!(=C3xksc)px>j#W*wC5?yMaWFn2k@Z-Az:dMKkR+#oln}wpyC*oBB1qM9uro1edna+dDsZ23fN3.KdKuX}aU>J[mp64MCQVpcbZK32kTnjdoGuTbAZUg-r4Snufl.p%B1*16t0$b<c#{+dk@{OAkZC7wx(e5?C6Lxozyvk/CwYM+fHP$=lT8(eqDn0*v%@IQCS]+DEl*a-B$E@5h*Wi3A+)AMxl(vhv%h&{qc!GVf(*=Dp<ltOlv9A-giMI]B3B!ycuAEswM7&VBYIW1d0XBfq=XiQq:rP<r.2[lCwYM-uq&vqCWtRydoXAKaVR>!Aw5.ccu}Z.xGZP7h*WXOibqkACtJEfmNzz-A6(]wp?zBGD1HLBC0E/Hfl!)Qpgm)br.)sNfeMNClv9A-giMI]B3B!zhap.[zcoQ%l[*inwk+S?kR4aJqcEgFpiH?>qEgU)p<c>cx(L?0nnIdDkR+#oln}wpAY4}+ha-6yktTQUB:c+CDlCpnqGjurlNE4wvkQY4pB^OzBX(T7eQ85mpcz00eLo.Pul%+>C5/0BBUDBaolCIfktTQSaUuV7CwQFTjWZ$Ol1k4Pe(MXiAAMdADttcAupcLps-nHXlSEtSDtvsLC2qjWkxQ0%papy8j--qBB1n{?CwQFTjWZ$Ohg6S)cs5/4DtvsLfLK6@nQr*is2CjKolqC9wmOW*r5=HeuuZoIB1*16t0)r:x>H{LC0E/Qt0+eqs.]%rz:dMKkR+#oln}wpz-8VZkrTmaby0Htkux)3luLWSm%EiRDOoL.y+N1#jZ{YpBX+}Gt%QI6co#(ghFE2LpiHhofLLGom%WQgs2CjKolqB(hzE:dCtzZ8k0<Nhy+*ckjvim%c[4M9C2I&[hfz[#A3W?@fgY.Nul%+>C5/0BA4<)Yy!e>vuro1edna+dxJv@lfM}Csqc!GVf(*=DpCb:MC%udXgiDOVlr!W.c}lG*iXqWzDm}f<zfF:0Eop!scs5/4DtvsLfLA^#lv7{<szh>#i:DGAzcoQ%l[*ikv]DYBg9}6zw>KQuh+chsr5=HeuuZoIB1*16t0)A^xGQDVC}83PkXqO>ycM]rv(3qpfEh0zqa=gNc[[q7r-:Dfgd$!qh+3$9C%tv@k0.tfBxQ%Xp?zBGD1I7NlVvoCyJ:Y2qc!GVf(*=DpKLCVl[/((h:GFRco#(ggfEH{m]?*2CQNA7zC:[du2RFRrao=?A-L8DDlCpyu3FLMB1IhNDS<3+qzg)Nr5=HeuuZoIB1*16t0)G/x<bsLCwZ>?cu&pjv)Clxl]/VZz-8x4DlDZbgdi/wDU(.=c[[XBAWUS:CtzW>tx}LGsZ32^sX.aFfE]%PDpqdwhfz[Bnp93-v(V]4dNc-{k@{OAkZC7vcl)XOe?6[DzcoQ%l[*b&wQ3yKuvu@}tvxgdA=<k(q^{$6eQo(:t3DhKzBeneg^+zUDm@z>DV&s%aVjyxyi7.Cp!q@&DpqdefNdNXyhc6]ha?d#pjkw<CS[6kflRwLfD>Q/sZBvqmi=tcCS[6kflRwLfD&.BvNh$@r:5mkCucLGv%owcdKdnIm].l^kR+#oln}wqfNue]pKMe8qA#:TnkSL{Ctrr)hDB]CCrQj*j--qBB6p%!DlCpyu3FLMBtM#Ps3OlVzAS4{l##K1gi$97lq}XCm<Jdxe*$r*k@{OAkZC7wx(e5?CYkcUBZ)46C5ZUZu3Z6pA:%k*zzV=ciXqWzDm}f<zfF:0Ei}ovicod.r-7T#CwQFah83vbBY9xFgd$!qh+3}!hfBdds9^qws2CjKolqB[A+)V<CS[6kflRwLfD>6YBYQIFaVR?{lv9A-gc)i$oiuG-iyc$qiXqWzDm}3Fqf+xciX<3EwHPJYz7X+alv0/]iD)kvsV{{[gd0Bnkuycmk#PasrEckXz9-zgnNTz$r:4g9C$q)6d0/CVi8ryoye^uxiCH^3CS[6kflRwLfD>aMbrWt%pB^OzBX:Rxe<:(1y+*fhrc7oDp?rp9CwQFTjWZ$Ql1T4UqA#:TnkSL{CtrscwkV.WC2iv5c#0YQnJY:uCwO%hA6!?{z-J1%k%dU.dNc-{xJwm=a:lZjaU[gpzz%R2zcoQ%l[*h!yeXLVmnXkGc#0Kgk$kGFCtx.jgiDOys$1O}wIE<+h-jikCtrMrpi]Akp?-mwfgYXQB.h^VC$p!otx-?!mp7peuro1edna?{rAzz9s:1*lx^O70g/+(Ar:4g9D3A%>q*9d-qc!GVf(*=Drv8xBfLLGom%WQgs2CjKolqB>eM=+oCS[6kflRwLfD>6/t18}Cj#W*wC5?yMa.SYkdRi&*nNTz$rxJPLCQK$fC0ZH<y+*fhrc7oDr.b2[DsHkqw(I5MeG]sQj--qBB6p}Kw<HSKu3pi<qc!GVf(*=DpF$7vC%udXgiDS3fERiqA49hYwIDeur5VP!r75z<AXY%EDn]:]c]r.TC}83PkXBjXr3VTbsY5EJwIFjnBX(P]jWzaXco#(ghFE2LpiHwRq.71Eryg$xcl)?Ff/R%fbt.e+CwYM+fHP$=lTa!fg/+(Ar:4g9D3A$hm0Ha@hdR2zwl8u3ul%+>C5/0BzzjWNk#6^<vSa2Ct%y$xfLLGom%WQgs2CjKolqB(sYvZGCtx.jgiDw:pGI*aze7?Gs8o/OfLA^5mNH#Dju[6Oh*Wi3A+)AMlo5:PgJ#Vwkv4hQi9wy?o?[L{C5*F:oHgY>co#(ghFE2LpiHP6q^K2<c3rlUpapy8j-I#Gcu}ZAzzK6[k%]*8x/QxPvPjW#p^M^OCQM)3d0X3]wk>&QeHA-efe^JYCtrs5En$FXxEXl<DnW(Ki.y$ICu)Baiwta)C0Zy>ktbHfA-(p7CwQFTjWZ$Oi9QOQt}d6=z!h^zCtx.jgiDR/papy8j-R@%wIup$rAzz9s:1*lybf%LsY5EJv%}&plRQN0e{y8waU[gvq8oFwzcpf{C0Fi2ksfSCo?^%2yIU+Hqb?Q3q*JpomT4WPq8{%4nL}S%aZ[>oCu(*?t%ZLgcs?srvTzxVhA(nbC5P=8i^kZqgaEDjgd$!qh+3}1CUH1}bSf:PC{)&3gd$!qh+3$8Dpqdpk0?L-kx6HYoGuTbAZUg-r4Q)-a:DQQt3DhCCTW48zB(oRlv9A-giMI]B3B!yn)@#hiXqWzDm}f<zfF:1A4c0GvPjW#p^XkBk@{OAkZC7wx(e5?CYk9Qz7X<#CtzW>tx}LzaU!dWsY5EJwIFjnBYx.UDOxeMv[g&luro1edna+dxD}<)wP&5@qc!GVf(*=Dr9Kb)lv74nhBoxso/3#&DoURjjYjJ}C$p!otx-?=yDboMe(M82zAS4{l##K0Dn65Cv]dtlgd$!qh+3}/hfA?kj:g:Cvj3j.h*)znm[[kcCwQF>dT2/mqc!G7gChBEc$D7YBYx.>d0FVRC$8%$B.L5Vi6Yt:C$q{=fNb=]uvsK$q7$).m)GgVCXOEFt%-<My+*ckjvim%c[4M2Cu(*JvROzNno5/rgd$!qh+3}?hfpc4nQh^Ip^wVrlp-wDj#W*wC5?yMa.T$$c)T1jd<lV<pKLz/lv9A-giMI]B3B!zzC++8zcoQ%l[*hXxhH(sgGX<3kZt?xA=(82qEgU)p<c>cx(+$2w<{/!dNc-{x!Rq?flZhxaU[gpCvS<XzcoQ%l[*ihs1)lps9F{tktTQ>wM7&Vq-l*ZC6m*>g=/&5jzv>:g^+z:CtHUbts9TKy+*fhrc7oDr.2[lCwYM+fHP$jfE7^UsX.aFfE]2cDlBRvk0<Nhy+^XUnn?7Cmp64MCQVpcbZK0irx<Cxe(M82zAS4{l##K0AXIiuv]dtlgd$!qh+3}^hfA?4uuON?oiKUvmP<T!B:cblCXOEFu3OUoiX<3Al])?.j#W*wC5?yMaWFn2k@:0.q!Gx4iXqWzDm}f<zfF-#wKwd=Aaqy:mp64MCQVpcbXG1&nl{Bnv(3qnDtvsLBYyK<tx?LAmSJVJvJ^QKrA9]-lu$jPxhS4ZC2iv5c#0SOn(oy}DpqdwhfZMyBr>K2p*kR%AAMdADsX*Kv%7N1sxY#mze7?GrxJPLCQK$fk%WK-co#(ghFE2LpiRa*DlBRvk0<Nhy+^XTlu$[zk$+r[C5/SHyiKI$pcz00ePLu1us+(rBYJ9EdND6:lr^zGe(M82zAS4{l##K0BUEF>C5}{UktTQSeG[<[CtzZ8k147Idj4?-DV7q^x^#?TC0E/Qt0+eqs$$p!s3Y2ojYlx9k}t=zf*Zd$AX{d1f&{zVAAMdADsX*Kv%7N}kp]nSbWAt{iXqWzDm}3zoMqZwCr*y3zba$Cv)smrfGh%uz*3e4hHP({izA!7k5>S}y:svhn{j8=qc)iYe(M82zAS4{l##K0Cq9-my/CQ@vPjW#p<MRpCuWD}El}<fzaw)}vpI5XfEh0Zr9yX7r^5Hix/{PnvS>$3cneI9CwQFTjWZ$Op+)t=uro1brv7g.fIt[olWpdCp^vrceHA-efeU73C5/h:sA!Q+pcz00d]Q27k4!hIBYqNNflRwUh7?*pbp$G)nkSL{CuePFz:MuGs.A4lsX0*Zq^{[cBYAf$cu&oTb@x{pupuL)AuP7iln{+]u3x4(kS%uQh*Wi3A+)AMC70I1kZbTwwiUr5h*Wi3A+)AMk%nWyicwn9phj#Ng<@>Tdp1zFlpTKCfM]YpoiKUvmP}G(mp5=rq:12zd%TV.t3DhCC4ANjBr#b{CwYM+fHP$=l]66iizA!7k5>W3rw^&ydTb+[B1*16t0$b(aVR>/y:qH@B3.Gcw&8!meHA-efe^JYCtry4dTDkEe(W1lsY5EJwIFjnBX(%jEl/[Cco#(ghFE2LpiRaklod2EADLqVgBdfYsS]TRcmTdoC0E/Qt0+eqs-33sCT2nQmp64MCQVpcbX.pnh-2Xxh*Wi3A+)AMxd!sdh*MScl0=)7yIU:(c1P.KDlCpmuo{R7co#(ggegR>kux)3lv0b>hG%0<q/C6GCYbP^gcwY5C0E/Hds1cVk%vOkcsG]2eK12qCS[YcgJ=-4fERiqA49hYwIDeuq9O!{j:Gb6kxRimh*Wi3A+)AMxM+Q-c3JcnaU[goe?O+yDtvsLC2qjWkxP!loi(:UsX.aFfFbO5q:12zd%TV.t3DhCC6WW%ul%+>C5/0BAXH6Epd/.Ee(MZQD3Bl/CqqDDm%MNGp^wX{sT>OspB^OzBX(%mi^kBzpcz00eLP$Uvq!OiC5/0BzdV76xf7ljd<lV<rv7/%CueofxHjTnn)MToEjXium{eV5lu$jPw(:4^aV$3vqcEgFpiYilDpqdwhfZMyC4sPOkxo[IAWUSGCUH1}bZ0c>fERi>xgt*yAAMdADsX*Kv%7=$ycTE!Aaqy:mp64MCQVpcbXwSgyjgs<h*Wi3A+)AMxe:0.v%yf@DOoL.y+N2Cg/=8qCS[YcgJ=XWlr!W.c}nwDDtvsLC2qjWkxQ0$gKBBTt@ld)k@pepCwYM+fHP$=lVM^8CvU05AAMdADsX*Kv%7NBqy^2Sze7?Gr:4g9C$q)6d0/CVi8rHjgCz=@fE}f0lp2]Sz7Wj[gG5GFktTQTsVPIcC5ZUZu3Z6pA:%k*wf:r7iXqWzDm}f<zfF-#yfKQ!j-1a+D1wrEDsX/<pGwYppBQH9j--qBB6p}nCUH1}bZ0c>fERi>xjsnNc#p+KDsQL!ohY7xC2iv5c#0MMn>qlylV#{SgiW1*of1XuAaqy:mp64MCQVpcbXHmVloor^d<lV<pF1t-C%udXgiDVmh-AB7lmLC(y+X4pCS[6kflRwLfD&+xyFuQep<Luiq:-PFj:oW@qdsY?qD=:WiXqWzDm}f<zfF-#Ac>I&wILMOr.2[lCwYM-d]mNqk1xGDgB2gMC4beCCwZ>?cu&oMe]=a:urFX4kw:}gk@{OAkZC7wx(e5?C5@7iCsDl}CS{Bijv822eHtQDkta0<xEd**Cw/Ysv%h(}qA/qwsX.aFfE]a!Cpu/EbslrWqbRQld<lV<r.2[lCwYM:d0/CUj$oMlkxo[IAWUVTC5ZUZu3Z1ev>6&urC%HlpB^OzBYIu}bZj9dumHa-j.3YyC}hP-lv9A-giMI]B3APHz8aO8p<L#0ln}Fkj:FnWv>@mle<@#iix5o}CwZ(pt#JTBB-}}ElnQ-EBX1nqC0E/Qt0+eqsT[U<g/+>VC4k!CC0E/Qt0+eqs$>m>uqJ*Ll47$pqAvGiwoI#YD1o(apI}t3nkSL{CtrxKErPN2do5SWyIU+Hqb?Q3BX+RrbTBEyco#(ghFE2LpiZ.bCwZ>?cu&oNrxJMdeHA-efe^JYCtry4dr/RYr:{nGvS>$3cmy2(C5ZUZu3Z6pA:%k(b$Jwpx(EMLDpqdwhfZMyBr>JADQRH?AAMdADsX*Kv%7:PyCwe4c]9XEibqkACtJPItt)W.kR4aJqcEgFpiHzjr5=HeuuZoIB1*16t0)P&x>H{LC0E/Qt0+eqs-c9tz+&Juzcpo]CS[6mf!(f)CVn)7sZ-!6AAMdADnvufpiXf$pgnoBc0zZvrx$?0C5?.ttu0NEh9DjQABZ+Fk4!hIf?b1]qFFY!jAU)-by0GXDtvsLBYyK<tx?LAmR^iNe?gsBm@?duC0E/Qt0+eqs-ulub@FntdNc-{xlV:lbZqHiDOoL.y+N2CsAb-mCtx.jgiDxvj##2RyIU+Hqb?Q3BX(%MDV%sfpcz00eKTkGko@3!Cu3[NmS@/{x<jFwc3AadAWUTyfIk}CBA]u2p^w.Ggj7V#pB^OzBX)o)j:g:Cpcz00ePjYAn>h%bC}83PkZE0ukTnmak6q3(A6=xxCxt@Ys3[/is-nHXlSEtSDtvsLC2qjWkxQ0%papy8j--qBB1n{?CwQFTjWZ$Ohg6S)cs5/4DtvsLfLK6@nQr*is2CjKolqC9wmOX8r5=HeuuZoIB1*16t0)r:x>H{LC0E/Qt0+eqs.]%rz:dMKkR+#oln}wpz-8VZkrTmaby0Htkux)3luLWSm%EiRDOoL.y+N1#jZ{YpBX+}Gt%QI6co#(ghFE2LpiHhofLLGom%WQgs2CjKolqB(hzE:dCtzZ8k0<Nhy+*ckjvim%c[4M9C2I&[hfz[#A3W?@fgY.Nul%+>C5/0BA4<)Yy!e>vuro1edna+dxJv@lfM}Csqc!GVf(*=DpCb:MC%udXgiDOVlr!W.c}lG*iXqWzDm}f<zfF:0Eop!scs5/4DtvsLfLA^#lv7{<szh>#i:DGAzcoQ%l[*ikv]DYBg9}6zw>KQuh+chsr5=HeuuZoIB1*16t0)A^xGQDVC}83PkXqO>ycM]rv(3qpfEe7[qa=gNc[]u+o&=B5gd$!qh+3$9C%tv@k0.tfBxQ%Xp?zBGD1I7NlU[FUi^bHCqc!GVf(*=DpKLCVl[/((h:GFRco#(ggdL8Qr.+UdC70H*u3HiHjvj7amnVxJk{p1*BYx.>d0N}4hATnLAD(Q)h-jikCtrMkt6s)*qc!GVf(*=Dp=8xfDsZ23fN3.KdKxjrw>KQuh+chsq^?N=qa98*cojB.dOA#&pB^OzBYyaFs9wQLD1nQ4v(V]4dNc-{k@{OAkZC7vcl):-x^DS2zcoQ%l[*b/gi#w}s2Cb2c2bX1xe&HOC}83PkTECCo/3#&DsFP]d}I^rCskjPo)w&XDOoL.y+X}af*/FuDpp[KdPOlKq^8Nyd}Q.:pCNtTC5ZUZcvec<tw[:murFX4kw:}jlv9A-giMI]B3B!DdjW5%nlW#8lv9A-giMI]B3B!FnhCQsv%@Snl19CKm0rP0DQ6]zyIU+Hqb?Q3BYI3?DWmIvt0El}h*Wi3A+)AMw&-plicGpAqc!GVf(*=Drv7/%CS{Bijv7x7bqBvYsY5EJwIFjnBYx.>d0FYGEpEEIt}d6=m[lr5DpqdwhfZMyBr(fzfG}c?i4!coCwYM+fHP$=lWpw2s2A%6mp64MCQVpcbZ7E[jz/x$h9r:wkuycmk%na=t0^KJy+*fhrc7oDpC3Kjk@{OAkZC7wx(e5?C0WDMjYjJ}C$p!otx-?=zz>Azc@}<xpiYAoC0E&)dPwxvjW10:CTU}+mp64MfEwncn{U56iwt+<q:rPClQavklv9A-jWKEgy+*clq8oFwzco1.qe4$fz=G}YlP/P/peJ]]j#W*KC%tv>gd3aKC4:f8yAVRPjYjJ}C$p!otx-?=ByFcOc3AadAWUTufIj(LqfChWoiKUvmP<Z*Br@!oC}83PkXI@ie??Jlh*Wi3A+)AMx!-Hgbx({laU[gpg<@FLwM7&VqBrVAlpc0ly+x{GsX.aFfFb!dqEgU)p<c>cx((43w<{/!dNc-{x(XtOkx/)NaU[gookwAzi:C/=C5/0Bc3*Z{lr4+DDS<3+qzg)Nq^?d=dr!Qmdk%KvvQ.ovj#W*wC5?yMaWFdvco#(ghFE2LsVm]+Ctx.jgiDLBd>=fsDPVU1j#V+Er4Snufl.p%B1*16t0$b?AXpV)k@{OAkZC7wx(e5?C4r11jYjJ}C$p!otx-?=xFSNIqA#:TnkSL{Ctrs3vn]ist{jC!peAiXc$D7YydxQkC6lbaoiKUvmP}G(mp5!Oxe:0!v%h&{qc!GVf(*=DpFkFur5=HeuuZoIB1*16t0)u+x<bjxCu]Sxg<zhyDP=Tss2@96BWP8xDlDZbgi)K&utjQWlS^VszcoQ%l[*iqwMgSwq^KV=j--qBB6p}QfLLGom%WQgs2CjKolqB(CYMhnCtzZ8k6Yv]iX<3Am0?KHAAMdADsX*Kv%7:1d>=fsDPVU1j#V+EqaT.<e]0<Id(oQ(e?7TYpB^OzBX+[nt0$4&t@N6MA-1Yrp!(vik@{OAkZC7wx(e5?C5pI.ul%+>C5/0Bz7[O2dNOz=Er^?@A-c7el[/(nbVN#upD%a}qcEgFpiYrRCS]+DEl/e<mj@*GnNTz$s8o/Od{^o.k6y{Gqc!GVf(*=DpKLCVl[/((h:GFRco#(ggdK/OzBEz?r6.WybxW0js$1RVDnW(KcujoMln{+]u3x4(cr+OjsY5EJwIFjnBX<]0fm4hdb}%KEd>h&/r+s#Oln}z3tt[@*s5zvtd<^nzmK?5nCtx.jgiDOJe)0jpm0Sq%ojG$HC}83PkTvB.co#(gh6%L)c$%#8CwQFTjWZ$Op+)t=uro1brv8xBf>SErno(WHp^vubyFuQep<MR8k}uIFgJ#k.c@1}Ih*Wi3A+)Egy+Xp/ms4y7y:@EtEn:rqfE{-]Ctx#xicGpAq6{PUvQ0+}c%*48C%udRs3?jGy+*fhrc7oDr4fsJC$qc$e<:(1y+*fhrc7oDr.b2[DsIwGxf/%1ksxWnd0[iCDtvsLC2qjWkxQ0$gKBB8n)jD7j#W*wC5?yMa.A=5f/Tt@sY5EJwIFjnBYx.>d0N}4hATnNviWHIAAMdADsX*Kv%7=$s$1O}g<@>Tdp1zFlpTKvd0!r*s2CjKolqC9wIuq3r5=HeuuZoIB1*16t0)M?yf9n(DpqdwhfZMyBr(2Qi6q57feU<HC%tv@k0.tfAAUXPyIU+Hqb?Q3BX:PdDQfXAco#(ghFE2LpiF@Hq:12zd%TV.t3DhCC5xipd>1BGCtrxQtxSm/vK+tpxGXI5piYilDpqdwh83vbhCepbf/Z}lwM7&VqBrVAlpc0ly=$ahyIU+Gr-7T#CwQFCi-fPIA=j@XB3&6mo?[LzCS[6kj:xm[iX<3Am0rlfj.(itq:12zd%TV.t3DhCC64g>ul%+>C5/0Bz.K^Oy/bvvgd$!qh+3}&hfpc4nQh^Ip^wXIhzcXdj#W*wC5?yMa.-Vebo}zdd<lV<p=9P5DsZ2ukVf%lpEmx]yIUREzcoQ%l[*h.xI@d.C2iv5c#0=Sn[HIlC}83PkXUmYhA#yYd<lV<pFkFvq-Xh=q*9gfx^F6GiylXYbZSY!C2x$<uq>nZv<#Q#Dmp^sc$lTACS[6kflRwLfD&.yeHA-efe^JYCuD<Re{y8waU[gtdjW5%np9ECCS[5(rA7L[cnfNXj--qBB6p%!C5/iwo*H/(co#(ghFE2LpiHd@q:12zd%TV.t3DhCC4-WgjYjJ}C$p!otx-?=ABz*ae)PSBo?[IgCQN8$vqnpVjA+)kgd$!qh+3$8Dpqdpk4=/TojJc+sY5EJwIFjnBX+UCzb-FEq^KV=j--qBB6p}LfLKZ8nQ1D*C@f+fh*WYkkux)3luLW[yKddjv>@syg*T)up^Xt>CwQFTjWZ$QCX6&le(M82zAS4{l##K0CRA&Jv[g&luro1edna+dxlXF:k6G!jgD{7Gs2@96BWQNGC5ZUZu3Z6pA:%k>djW5%np9ECCS[5(rz=s!s$TLVo!e4/q.xIoCtx.jgiDw<rA.^AbWAuPa-ZBqCtI4Yo*H/(co#(ghFE2LpiHFWqEgU)p<c>cx(bK@zZ[a#u43#UC5*F:l{@ZOdi}[@ohv=$nkSL{CtrxNDW4.!uvt9=wKOj@k1PfsBYSxrh.eiQk%xEisY5EJwIFjnBX^AIeKRort@L5geHA-efeu3)C0FDiErWeAhE?5co>!Vmr:Ey9Dm@L#hH3S!pJXuFyar7Ei8%9plp2lqx)q4Ipb20[zC$[aqbH1yCS{ariEh&el48p1aXjOqc%/>YfLLeWpi[y0o>FMll#<L9oI)&SCQM($vLzEZwi&NpkXUd7sv)ppl$[bvrEdbPc1Ri{oJ%>poNRd/CQNAEk6y{GqCq71CS!$(mPh#+lp2lqpCi>-aY-IPmTe0yC4KoCCQW5VzZF^%iZWs]bYL.Vph&0UAYk{ACxN{(g=/5?bu4Y*zAR}]vrT<^b%<K@v(Vg=jtx#SoH:ndvrMlNr^l64hG6{GuogCZzZorXzbb4amSHBDlW9Y)lnQ-iCYDnVvrU:qfm3chDM+ZpyDjs$pA@>=wjQuMu3E=ms.hz7BtlxPg^<ubmS-6IwIOr#fIc48dO%8-xFac/Dm%g?B-wN3p!t%.v@sL2sBieolp2]Sz7XK[qZjQ/aZDssfe3D*l$eLch:P8]yC{Gdb#XG3DQPInCYtfvx>G!pdTtU]e{x0)b@!27Dm}crhfIkMAWim^f/.9ThZ8DKDm{{OiyCLKx!<#:wO9@spG*B>x/ybSi-Pr>eN-(%Bx0VPDtvUrBYz7Wcvd7bc3J#<B4!=heKrtXB%Pagzf^&)cr>UkCTr]Et3U(5r4-F$DV@qji+iH=ksd8JmM9e4mnWw.Cs3Q7gb:t9t$57zz*DTNmPA+XbZae$n?-$9ggtt)e>/}cDlBOSyaZ[>A:0TasZAz0yelPWC5?7YhBf-8sVHXdbZ0yrxF:4fCtHOJgi$9:q8JL]p/H[4fjOP{ln}z4m>!T&izT<osZ+GWmp5zue>{godNtN@dLV6Btqnl^fh:nRzb8-DAbwu6jAandggAg^zcppJDpqdehayOEB#atVs$7:^s$>7.DsQLAdS[-:C}a55h+)O6fh<wUmnWx8woQ/]qd$hrxi[+/mSIr<DppnEtsIR0hx$H$y&gFhDpfi7qyTmQDQf/hwQc^]kUsp=t{RamqBLQKl3D9Hq9OJhrBWB]pa[.Gzce5[BA?KBD01&>q..@Kun>b:Cxt&!iD[+PpgWr:oGuTbAZUg-r5[?^hf?z@dk2]&c3r@@lSd!JDsYcThb!S%c]t^offBh<pcpG>rw!V9d%ABFngnQXfI+>}A3Y6WrD}}=u3x71i:N2GDv4CmDtuL{fIkd>C0XhFjVNX8q^ir?c#gX0Dm@8}icwjQAwqSSB.S:VC4>b-k}uH@woQ<Fr5O}}CR&xBnprrGC0E]fr^5H[D16c=A8XStmNeyXC%udUgJ#U?d%<Pmi5kq[kR+UTC5.:[jA+:/hy0w>oNOuRix5o#BYo!]sB9FcAXPgvwn:a/hyrV}Dm@CSx*BdZtu=y%k%V$/g^:#MlsL7uw{LQXlu=lPjz^#xfj[d1C%u9>dmbQSbro{/y+WZ#o(jYfDpJiiyiJA$z76TBxmhgOmo.M4l1s.AxN0fzc0JYHlP3PxpBHx$Ctrydc3Jc]rwMm4C5*]nm%DR2Ctry1c{@eddRR<=j-qGgi7$-eBYqN1jBeUUhfiZ-t4gJSdrOGAzb8-DAbwu6jAaaCcvF<qp<>?VDlCQ=wl0?Gu43&@qfcP1kwRR$DlBOSyd{#)wHhK@vPti.BYo+Czb8-DAbwuji5jJls1=ZXpA@.ICS]+Dt6-UUp^xs}mr&2?o>v*CCX?LeErE>zxez)$w*q.IaTqjSxHcuepIr4dr.=QPr6r99ixhb2BYIsxEl?pmuo0mwwmE(Er98B.CtxCXkvOXlv<(g?ffB2Zq!njalv0/]hfTmACVw%8t$4>sA7RoNDpHK?hd/rBxkIlIlUymmvjC+oCtJPmh*oECv>z{OolLhbCq?iQC5X{0noVH*ngnZhza(JWd%i<4DsQLPgiVMvjw/46uu5zTpCK%/xjL)rCZq2trYBJfrZx+Pr^N!ak}uH[b%%?nt#LPnffBh<pa[!Omj{?KjYjTsAy1!MjXd!DB5=Y#zb8-DAbwYJA7ixozDw/wzczuyA6b{LErOWTpdGIlDqn3Guu!exCxt@njWI8keOxw.xHl=^fdF@6DtCAoiZC[(Cv(1-l$XtxdMIMRlm$@jhb!S%BuBt7dJ}#jpcpG>rc-mRm%v-Np:HoIl$XtxdRRB5k@{O/dr!Mjq9OJhyh^c?o>=arzcq3Vc#gbgniyNis7bo3ssMu%l1s.Hz*C@8v)B^iAZ<FCCs%+Xvr(0Bv%HpFszIt&hHeFmC4t5KBsp9Ji5v:Wx>7{/vrl0!B97&jwPJZbq/lePyIvW0F$+RiKe^qov@2KZB7FYp5uo?^v@2KZB7FYm5Vx!=v@2KZB7IpowoIy0v}xhRBzkl2vQTs?uVGN)wn=s0Ds+0%Bzkl2vQTs?uT)+/yH[6.Bzkl2vQTs?uVH3{zc}ygAaL?Dvr({@Bzkl2vQTs?uVH3{z4JZ?x>7{/vrl0!f:L19x>7{/vrl0!B8kM3wPz?]S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh4S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn9UxjF*yHQZ[wNxE}wnLWe5tr6:S=R@+yHQZ[wNvtbS=R@+yHQZ[wNvk9Sb#--yHQZ[wVd[9C42n#wN@8*x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwU-yoD2{9fx>7{/vrl0!A=bA85uo?^v@2KZB7FYk2^wz+v@2KZB7FZ1y?WA>A=Rt.Bzkl2vQTs?uPnQ%Bzkl2vQTs?uO@y{Bzkl2vQTs?uOS7<Bzkl2vQTs?uPeK@Bzkl2vQTs?uO&s$Bzkl2vQTs?uVH3{zc]4fQD@QmF$+RiKe^qov@2KZB7FYp5uo?^v@2KZB7FYm5u6X+v@2KZB7IsCwP?T9y&sxaVuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z4JZ?x>7{/vrl0!f+yNhx>7{/vrl0!B8kM3wPz?]S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh7S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn9UxjF*yHQZ[wNxE}wnLWe5tr6:S=R@+yHQZ[wNvtbS=R@+yHQZ[wNvk8Sb#--yHQZ[wVnBoC4CYgz/YG}Bzkl2vQTs?uVGN)wn=s0Ds+0%Bzkl2vQTs?uT)+/yH[6.Bzkl2vQTs?uVH3{zc}ygAaL}nwObv[y&(!3x>7{/vrl0!A=bA85uo?^v@2KZB7FYk5u{m<v@2KZB7FZ1y?WA>A=Rt.Bzkl2vQTs?uPnQ%Bzkl2vQTs?uO@y{Bzkl2vQTs?uOSg)Bzkl2vQTs?uPeK@Bzkl2vQTs?uO&s$Bzkl2vQTs?uVH3{zc]4fTWcVwavyf/BZ]90zFaM}lSxbDBzkl2vQTs?uP5E}Bzkl2vQTs?uO-m(Bzkl2vQTs?S6K%qvqYN^wu{q>v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnITMBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7*iVKe^qov@2KZB7FYp5uo?^v@2KZB7FYm5u6X+v@2KZB7IpowoIy0v}xhRBzkl2vQTs?uVGN)wn=s0Ds+0%Bzkl2vQTs?uT)+/yH[6.Bzkl2vQTs?uVH3{zc}ygAaL}nwObv[y&(!3x>7{/vrl0!A=bA83958Yv@2KZB7FYk5u{m<v@2KZB7FZ1y?WA>A=Rt.Bzkl2vQTs?uPnQ%Bzkl2vQTs?uO@y{Bzkl2vQTs?uOSg)Bzkl2vQTs?uPeK@Bzkl2vQTs?uO&s$Bzkl2vQTs?uVH3{zc]4gTvvkwwPI%4zE^E0xm=<Brfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)TBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7ZcUKe^qov@2KZB7FYp5uo?^v@2KZB7FYm5u6X+v@2KZB7IsCwP?T9y&sxaVuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z4JZ?x>7{/vrl0!f+yNhx>7{/vrl0!B8kM3wPz?]S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh7S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn9UxjF*yHQZ[wNxE}wnLWe5t@lhzGPx7BaQbNrfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)TBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7ZcUKe^qov@2KZB7FYp5uo?^v@2KZB7FYm5u6X+v@2KZB7IsCwP?T9y&sxaVuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z4JZ?x>7{/vrl0!f+yNhx>7{/vrl0!B8kM3wPz?]S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh7S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn9UxjF*yHQZ[wNxE}wnLWe5u5JHvqYQ&zFaM}lSxbDBzkl2vQTs?uP5E}Bzkl2vQTs?uO-m(Bzkl2vQTs?Szm2FwPzQ9B7IU0x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwV4}cw)]*#BGGU0v@2KZB7FZ0zE^O}S=R@+yHQZ[wNve6UYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!i1S9ix>7{/vrl0!h4V^fx>7{/vrl0!g7ZEcx>7{/vrl0!hXr0hx>7{/vrl0!g.u<jx>7{/vrl0!A=bA8uOSg^rfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)TBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7ZuYB-88hzFaM}lSxbDBzkl2vQTs?uP5E}Bzkl2vQTs?uO-m(Bzkl2vQTs?Szm2FwPzQ9B7IU0x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwV4}cw)]*#BGGU0v@2KZB7FZ0zE^O}S=R@+yHQZ[wNve6UYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!i1S9ix>7{/vrl0!h4V^fx>7{/vrl0!g7ZEcx>7{/vrl0!hXr0hx>7{/vrl0!g.u<jx>7{/vrl0!A=bA8uOSg^rfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)TBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7ZuZy&sJizFaM}lSxbDBzkl2vQTs?uP5E}Bzkl2vQTs?uO-m(Bzkl2vQTs?Szm2FwPzQ9B7IU0x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwV4}cw)]*#BGGU0v@2KZB7FZ0zE^O}S=R@+yHQZ[wNve6UYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!i1S9ix>7{/vrl0!h4V^fx>7{/vrl0!g7ZEcx>7{/vrl0!hXr0hx>7{/vrl0!g.u<jx>7{/vrl0!A=bA8uOSg^rfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)TBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7ZALA=l8gxLzu%F$+RiKe^qov@2KZB7FYp5uo?^v@2KZB7FYm5Vx!=v@2KZB7IpowoIy0v}xhRBzkl2vQTs?uVGN)wn=s0Ds+0%Bzkl2vQTs?uT)+/yH[6.Bzkl2vQTs?uVH3{zc}ygAaL?Dvr({@Bzkl2vQTs?uVH3{z4JZ?x>7{/vrl0!f:B}8x>7{/vrl0!B8kM3wPz?{S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh3S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn6UxjF*yHQZ[wNxE}wnLWe5tr6:S=R@+yHQZ[wNvtbS=R@+yHQZ[wNvk9Sb#--yHQZ[wVd[9C42n#wN@8*x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwU-yoD2{9fx>7{/vrl0!A=bA85uo?^v@2KZB7FYk2E5q:v@2KZB7FZ1y?WA>A=Rw-Bzkl2vQTs?uPnQ%Bzkl2vQTs?uO@y{Bzkl2vQTs?uOS4&Bzkl2vQTs?uPeK@Bzkl2vQTs?uO&j}Bzkl2vQTs?uVH3{zc]4fUvqAXD0+&9CvbAkvru74IkTu<wNPv*zFaM}lSz[x5U%nZwm.Mox>7}Sx(n99A=+(k.L*{Zwo?KcvrYR?zeS@@uVZ0(yJxVWzeS@@uVGN)wn=q^S+=x^x()Z0z!9BSmSJA:fh#><Bzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNajG@<uxj#x]Bzkl2uU<B[x((Fkw].*bc:vc0wo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^QITZ.jFM+4CS.Zxz-1I7z!ac2yh4^iwPCX*y?mj2uU<B[x((FrA+Pf1Bye&#ze18OP&x>G5U%nZwm.Mox>7}Sx(n99A=+(k.L*{Zwo?KcvrYR?zeS@@uVZ0(yJxVWzeS@@uVGN)wn=q^S+=x^x()Z0z!9BSmSJA:fh#><Bzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNajG@<uxj#x]Bzkl2uU<B[x((Fkw].*bc:vc0wo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^QITZ.jFM+4CS.Zxz-1I7z!ac2yh4^iwPCX*y?mj2uU<B[x((FrA+Pf1Bye&#ze18OQD@QmF$+Ri?t!d-zeS@@RC?OBBzkl-x(n99A=+(k.L*{Zwo?KcvrYR?zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2BuDQAx>Ia3uU<B[x((FhrnEP!Q?$3XwU@yFvrui[Sa*c)wPz)7A(a+:z!ac2D0${mS+(V+wNxK[v@3b*T8h==wNxE^zE^W50&*6Jze190zeS@@RC?OBBzkl=Bzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNajG@<uxj#x]Bzkl2uU<B[x((Fkw].*bjH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^QITZ.jFM+4CS.Zxz->7fz!ac2yh4^iwPCX*y?mj2uU<B[x((FrA+Pf1Bye&#ze18OTWcVwavyf/BZ]90zFaM}lSz[x5U%nZwm.SpByxo9w2K9VC4CYowPCU^vSb!5uWl77.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@vlzE^W5T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9k7jz!ac2w].D]B97&dwnb{]S6>uvvpB4:wts0Qzy}S2vr:&cBz<pxvSb!5uUTp%By/HgS+=lUBye&#ze18OT8.]!xMNP$x(dNajFt:h01(2zz!9BRq/(C&x>a8QzGYPiBy/HfSa6WQD0+&9CF*B$z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SovqYQ]zl4+)v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4RwvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}MMx(kI$zddVIQi7roT730TD0+r2BAz8m.(vJ:w]}x@x(dNajGAHpxj#x]y?W:2BuDS]A+e*6Byx5$x(mNnQc?]p01(2zz!9BRq/(C&x>a8QzGYPiBy/HfSa6WQD0+&9CF*B$z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SpByxo9w2<Y=v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4RwvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}MMx(l5dzddVKQi7roT730TD0+r2BAz8m.(vJ:w]}x@x(dNa0ipcOxj#x]y?W:2Bo[Nt?t!d-zeS@@RC?OBBzkl-x(n99A=+(k.L*{Zwo?KcvrYR?zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2Bo5vZx>Ia3uU<B[x(<SUo<}{ZvqH1pQc?]p01(2zz!9BRq/(C&x>a8QzGYPiBy/HfSa6WQD0+&9CFZv%z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SpByxo9w2<Y=v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4RwvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}MMx(l5dzddVKQi7roT730TD0+r2BAz8m.(vJ:w]}x@x(dNajGAHpxj#x]y?W:2BuDl@?t!d-zeS@@RC?OBBzkl-x(n99A=+(k.L*{Zwo?KcvrYO*zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2BuDQAx>Ia3uU<B[x((Foq/(C=wnb{]F$+Ri?t!d-zeS@@RC?OBBzkl-x(n99A=+(k.L*{Zwo?KcvrYR?zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2BuDQAx>Ia3uU<B[x((FhrnEP!Q?$3XwU@yFvrui[Sa*c)wPz)7A(a+:z!ac2D0${mS+(V+wNxK[v@3b*T8h==wNxE^zE^W50&*6Jze190zeS@@RC?OBBzkl=Bzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNajG@<uxj#x]Bzkl2uU<B[x((Fkw].*bjH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^QITZ.jFM+4CS.Zxz->7fz!ac2yh4^iwPCX*y?mj2uU<B[x((FrA+Pf1Bye&#ze18OR=4UPzFs03F$+Ri?t!d-zeS@@RC?OBBzkl-x(n99A=+(k.L*{Zwo?KcvrYR?zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2BuDQAx>Ia3uU<B[x((FhrnEP!Q?$3XwU@yFvrui[Sa*c)wPz)7A(a+:z!ac2D0${mS+(V+wNxK[v@3b*T8h==wNxE^zE^W50&*6Jze190zeS@@RC?OBBzkl=Bzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNajG@<uxj#x]Bzkl2uU<B[x((Fkw].*bjH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^QITZ.jFM+4CS.Zxz->7fz!ac2yh4^iwPCX*y?mj2uU<B[x((FrA+Pf1Bye&#ze18OR=dzICwg@cF$+Ri?t!d-zeS@@RC?OBBzkl-x(n99A=+(k.L*{Zwo?KcvrYR?zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2BuDQAx>Ia3uU<B[x((FhrnEP!Q?$3XwU@yFvrui[Sa*c)wPz)7A(a+:z!ac2D0${mS+(V+wNxK[v@3b*T8h==wNxE^zE^W50&*6Jze190zeS@@RC?OBBzkl=Bzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNajG@<uxj#x]Bzkl2uU<B[x((Fkw].*bjH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^QITZ.jFM+4CS.Zxz->7fz!ac2yh4^iwPCX*y?mj2uU<B[x((FrA+Pf1Bye&#ze18OSy7YABZ]90zFaM}lSz[x5U%nZwm.SpByxo9w2K9VC4CYowPCU^vSb!5uWl77.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@yFvrui[T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9k7jz!ac2w].D]B97&dwnb{]S6>uvvpB4:wts0QzAKXhvr:]eBz<pxvSb!5uUTp%By/HgS+=lUBye&#ze18OT8.]!xMNP$x(dNajFt:h01(2zz!9BRq/(C&x>a8QzGYPiBy/HfSa6WQD0+&9CF*B$z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SpByxo9w2<Y=v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4RwvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}MMx(l5dzddVKQi7roT730TD0+r2BAz8m.(vJ:w]}x@x(dNajGAHpxj#x]y?W:2BuDKDvru73zddE2F$WCl1n[<r+(OoIw]zZbvrqNEvS=y3wux]{vrcBmzEW3.wPRvTB7n({zd9FC1",
		["\v•  \rDefault"] = "IkBZ7BzbPkRFZr:vqX00wmoN>T1VB+gb{yigDEiAT72TZvp9I.zF0P}*f{7rf*w3aCtp$3b}}@6qaK31lQUYRvjCh+k}uH@hBqXlh6^z{zbh]^i-EH+Ctx#xicGpAq6{PUvn]7fwM6)eCuVNEb%(oitoOkturFX4kw:wgocD-uvl[vdn&g-*DsIqBAAW6wC%D7YjWyPfdMfRsCR{:>c#z:nq.6ndt0=y}i9O^8bWC?mbZSY!C2x$<uq$t/tu#LBp<s{ws8o/OmPIJiha8K}fe2TJnP)BDaUWQUvr+7Kfge9hbTcAEp<b#!kq+CDCUAAqdS[=*tqexfB5L[UA.PqvvrL*jj:fy}c@@VWkrposc%*48C%u9>d0!s0gBmlvbZQXUsr}/nlv0/]hbcK]pKkGIohl)HD1gqty/9q?i7w0Iz/xMgm]1tFn[?*wmSzgtms4A=w)]}ef*)YGupe4hnP^gbg&1vKxjL<Od0NyxhBou0zbb4amSHq7xg+-ZxHaHxt3TcxDpzA>r.lh3B-f-?ohl)HD1gqty/9q?i7w0Iz/xMgm]1tFn[?*wmSzgwD3r1WB$d/cwf>nFqF6JQmSz6@c#0%pvL.*$jwv!8BuanUzez^rD2Dq?wl?VAo&LN/t$E}6fj34+ydSLhwhF6Eyg?6]paguuq8Q:1p&e%DgE=yvAa.^mk{OYwvrM{dfg5&Fiwt+Gwf>nFoLWcADm%H@yi?KBq+f?[sURgCtxB{sCtp$zge*j!b}BgSv}mrufj[c:fj4smxgWj?m(kDszcpB^f)2cxlO}g>jv:x!kZmc.m]1tFn[?*wmSzgzz9*fKC$QRDq.?(guoG-3l@Fksk6YB/t$)UiyH7Kvml$3vgil2vnOYL2p/H<$C6^!syGJ#4Cp!2ObV2{Lf*4*DBv{ahePs/SC0/aLEn>GcDS+UAvOw1>oh6XrCuD>EeQeV)cl(zHd(?l^m]QYYq7r-ao**%ZnM{pTB.L5SnLsk1qy:wjo(Jsrx??MqdLL4Jye!XMDsZ23fN3.KdKxjrw>KQuh+cqViXJxDa:mjuC@Z4*s#YbMvS+pBC70I1kZcrQm>e:EnNTz$rxJPLCQK$1vl#}NsU$tjp<L=Vc%*48C%u9>jWyPfdMfRsCR{:>c#z:oqa=gNc@:qlpEonyj-U4ItpaOVCtHQHa:lZ(gD{7Gs2@96A6[s^CS[YcgJ==nh-AW3qG9$bzEMM(CtHRaDuSNYiEKj:wJ@z9mp5zvCQN.:xg#}<lQTy-ohwMaoH:ndvrMlNr^l64hG73ze)7UXEkT&lA^zLBz6&NLtuMnPksO$6pBGZ4ltF!rv]aQ3bWbwgju3k:oc^v!e*$M-dNuiMkYR0Ds9N?BuohyBC%t?1bUq=JBV:>yp<asmmQY2ty/tT:CY2q[bsaXuvRE&DzEMM(CtHR7iaU/+CvsDge(M82zAS4{l##K0Cq9-my/CQ@vPjW#p<MRpCuWD}El}<fzaw)}vpI5XfEh0Zr9yX7r^5Hix/{PnvS>$3cnc@6CwQFTjWZ$Op+)t=uro1brv7g.fIt[olWpdCp^vrceHA-efeU73C5/h:sA!Q+pcz00d]Q27k4!hIBYqNNflRwUh7})qbp$G)nkSL{CuelUiytRUzx<v2kS8w:aZ[>oCu(*?t%ZLgcs?srvTzxVhA(nbC5P=8i^kZqgaEDjgd$!qh+3}1CUH1}bSf:PC{)&3gd$!qh+3$8Dpqdpk0?L-kx6EMq6OU0w[BWXC0E/Qt0+eqs$>m>uqz[DjYjJ}C$p!otx-?=wfUb%c3IK%zAS4{l##K1gi$97o<J0cADB6rhci3)CwYM+fHP$=l]66iiylUXbU6b3lm%V#g^KeOco#(ghFE2LpiZ.cDr0*Wo)gIVqc!GVf(*=Dp&nark@{OAkZC7wx(e5?Cyp/8ixhb2BYIu}bZj9daVg@2dS[TjkR+#oln}wpz8DDXkuAe1uro1edna+dx(X2GgK88xDOoL.y+N2Be{gkODlCpmup5%Ny+!p5mMJeFaVR?{k@{OAkZC7sp/qN6s2@96D1wA.CwO%kwi&v]aX3GYssNu@j#W*Klo5:PgJ#VsDQZtFjA9UNd]o?jlv0fMh*dCwln9NiwklMFmPJq%Dm}9MA6!>^y+*fhrc7oDp=gWCCwQFTjWZ$QB.T&rqA#:TnkSL{Ctrs9v]uRVC2iv5c#0VThzGIfC0E/Qt0+eqs-Mxwb@FntdNc-{xMWDcds9c$lqRYiga2%#ul%+>C5/0BB1]sndr{a/ktTQVfM*>LCtx.jgiDAqpf&6XsX.aFfFdiAgDvo:mr{vEp^xtrq:rPBfhS@=ls<7sjvp})s-nHXlSEtSDtvsLC2qjWkxQ0%papy8j--qBB1n{?CwQFTjWZ$Ohg6S)cs5/4DtvsLfLK6@nQr*is2CjKolqC9wmOW+r5=HeuuZoIB1*16t0)r:x>H{LC0E/Qt0+eqs.]{tB4FAokR+#oln}wpz-8VZkrTmaby0Htkux)3luEN1lu>WMDOoL.y+N1#jZ{YpBX+}Gt%QI6co#(ghFE2LpiHhofLLGom%WQgs2CjKolqB(hzE:dCtzZ8k0<Nhy+*ckjvim%c[4M9C2I&[hfz[#A3W?@fgY.Nul%+>C5/0BA4%<So?P!3uro1edna+dxJv@lfM}Csqc!GVf(*=DpCb:MC%udXgiDOVlr!W.c#i]<iXqWzDm}f<zfF:0Eop!scs5/4DtvsLfLA^#lv7{<szh>#i:DGAzcoQ%l[*ikyG1LJg9}6zw>KQuh+chsr5=HeuuZoIB1*16t0)A^xGQDVC}83PkXr5zr9KMxv(3qpfEh0Bqa=gNc[[q7r-:Dfgd$!qh+3$9C%tv@k0.tfBxQ%Xp?zBGD1I7NlVDP{A=#C9qc!GVf(*=DpKLCVl[/((h:GFRco#(ggc!=UzBEz?r6.WybxW0js$1RVDnW(Kko%e]B2NPNp^Eb]co#(ghFE2LpiHYbrD*]CdTjd6hATn^n?zukt%y$xfLz+Qlu^ujojJc=sYdCczcoQ%l[*bJtx.J4dKdn#zDx+XpB^OzBYI1cdr/U)AWVlBfG{%^s3H.dC5/0CgiNUuqc!GTEpB-]o&V9:Ctx.jgiDR{gBdfYsZAO3kS@Qwlu$7mr6>[Dy+*fhrc7o5hCkuoC5ZUWuuZJBp*e6Ykt2iEd}Hg*lv0/kbZp.OpfIDVDS<3+qzg)Nrw!08fl{8=t3DhCCyrOtaTQAwr=@0$jB6E{t3DhCCTW48zCjbWl]4IVjAAC>CyrBxpI}t3nkSL{CtrxKErPN2qa%r5yIU+Hqb?Q3BX+N)dm30Dco#(ghFE2LpiZ.bCwZ>?cu&oNsuY2ieHA-efe^JYCtry4dr/RYr:{nGvS>$3cmy2(C5ZUZu3Z6pA:%k(b$Jxfu3wRYDpqdwhfZMyBr>JADQRH?AAMdADsX*Kv%7:PyCwe4c]9XEibqkACtJPItt)W.kR4aJqcEgFpiHzjr5=HeuuZoIB1*16t0)P&x>H{LC0E/Qt0+eqs-c9tz+&Juzcpo]CS[6mf!#c*sYY/:sZ-!6AAMdADnx4OpK1o#pgnoBc0zZvrY8QLDm}9=vToC7bWCNUgd0Bnkuycmk#PasrEclrtxUlPnNTz$r:4g9C$q)6d0/CVi8ryoye^uxh=q!JCS[6kflRwLfD>aMbrWt%pB^OzBX:SraWQG<y+*fhrc7oDp?rp9CwQFTjWZ$Ql2/*^qA#:TnkSL{CtrscwkV.WC2iv5c#0YRmLuh+CwO%bz*jD8EnUoasX.aFfFb!hqEgU)p<c>cx((71vQsn7dNc-{x(^fTbZi3maU[gookwYHi:C/=C5/0Bc3*Z{lqR.Zv%ru1vjC+oCtJPmh:F<3vMeJ}h*Wi3A+)AMk@{OAkZC7wx(e5%h.uUapB^OzBYo!ufl{9njBqrph^GA.eP@D]CwYM+fHP$=l]5}aeO[PRiXqWzDm}f<zfF-#wggwtqA#:TnkSL{Ctrr{g/DLnkR4aJqcEgFpiHR=r5=Hoa:uZRp:yolwklMDdq:cCC0E/Qt0+eqs$>m>uqJ*#h^e<:C5ZUZu3Z6pA:%k/okwxzi4!coCwYM+fHP$=lVT}}t4{MLu43#PCS[6kj:xm[iX<3Al@v-CaZ[>oD1Y3vx)ixvsych*sX.aFfFdJ.r5=HeuuZoIB1*16t0)J*x(EMLDpqdwhfZMyBr>HzB3-6mpH=gAC%tv>gd37^lpk{osY5EJwIFjnBYo!ufl{9njBqrph^GAXnMn>Cydp]Fg^+g]dq:o8d<lV<pF#P]l[/((h*MS/q8JL]pj2Y3iXqWzDm}f<zfF-#zcZ4Cc3AadAWUTsgdk!znQ1D*C@Z4*t0DK=fEe7)rAR%<ky2^%t3DhCCU0gak4!hIk{Xylt6Jk5vkA4cy=sp+q=4l!DpqdwhfZMyBr>JPb#(^BA-LaMC5ZUZu3XtwzddVqssM4wq*IU)zzK6[k%]*8x/QxPvPjW#p^M^OCQM)3d0X3]wk>&QeHA-efe^JYCtrs5En$FXxEXl<DnW(Ki.y$ICu)Baiwta)C0Zy>ktbHfA-(p7CwQFTjWZ$Oi9QOQt}d6=z/eSPCtx.jgiDR/papy8j-R@%wIup$rAzz9s:1*lybf%LsY5EJv%}&plRQN0e{y8waU[gvq8oFwzcpf{C0Fi2ksfSCo?^%2yIU+Hqb?Q3q*JpomT4WPq8{%4nL}S%aZ[>oCu(*?t%ZLgcs?srvTzxVhA(nbC5P=8i^kZqgaEDjgd$!qh+3}1CUH1}bSf:PC{)&3gd$!qh+3$8Dpqdpk0?L-kx6HYoGuTbAZUg-r4Q)-a:DQQt3DhCCTW48zB(oRlv9A-giMI]B3B!yn)@#hiXqWzDm}f<zfF:1A4c0GvPjW#p^XkBk@{OAkZC7wx(e5?CYk9Qz7X<#CtzW>tx}LzaU!dWsY5EJwIFjnBYx.UDOxeMv[g&luro1edna+dxD}<)wP&5@qc!GVf(*=Dr9Kb)lv74nhBoxso/3#&DoURjjYjJ}C$p!otx-?=yDboMe(M82zAS4{l##K0Dn65Cv]dtlgd$!qh+3}/hfA?kj:g:Cvj3j.h*)znm[[kcCwQF>dT2/mqc!G7gChBEc$D7YBYx.>d0FVRC$8%$B.L5Vi6Yt:C$q{=fNb=]uvsK$q7$)YpbDZ7CXOEFt%-<My+*ckjvim%c[4M2Cu(*JvRfT)vQ%TEgd$!qh+3}?hfpc4nQh^Ip^wVrohlZRj#W*wC5?yMa.T$$c)T1jd<lV<pKMB$lv9A-giMI]B3B!zzC++8zcoQ%l[*hXxI*#tgGX<3kZt?xA=(82qEgU)p<c>cx(+%Pm]1hLdNc-{x!T3JdTaVsaU[gpCv$lazcoQ%l[*ihs1>%Ouu*-BktTQ>wM7&Vq-l*ZC6m*>g=/&5jzv>:g^+z:CtHUbts9TKy+*fhrc7oDr.2[lCwYM+fHP$jfE7^UsX.aFfE]2cDlBRvk0<Nhy+^XUnn?7Cmp64MCQVpcbZK0irx<Cxe(M82zAS4{l##K0AXIiuv]dtlgd$!qh+3}^hfA?4uuON?oiKUvmP<T!B:cblCXOEFu3OUoiX<3Al])?.j#W*wC5?yMaWFn2k@:0.q!Gx4iXqWzDm}f<zfF-#wKwd=Aaqy:mp64MCQVpcbXG1&nl{Bnv(3qnDtvsLBYyK<tx?LAmSJVJvJ^QKrA9]-lu$jPxhS4ZC2iv5c#0SOcvo(bDpqdwhfZMyBr>K2p*kR%AAMdADsX*Kv%7N1sxY#mze7?GrxJPLCQK$fk%WK-co#(ghFE2LpiRa*DlBRvk0<Nhy+^XTlu$[zk$+r[C5/SHyiKI$pcz00ePLx2us+(rBYJ9EdND6:lr^zGe(M82zAS4{l##K0BUEF>C5}{UktTQSeN9fvCtzZ8k147Idj4?-DV7q^x^#?TC0E/Qt0+eqs$$p!s3Y2ojYlx9k}t=zf*Zd$AX{d1f&{zVAAMdADsX*Kv%7N}kp]nSbWAt{iXqWzDm}3zmSJxnq9[kFa.@rBrv7/%CS{Bijv7rlCY=tiha?d#pjjD)C5ZUZu3Z6pA:%k*g*qRVwM6)eCuVNEc3rm2odAm!m)ZAUvk.g:l[*briyum=oiVQod<lV<rwl4bC5/#@wh3blx*^j@ktTQhiXqWzDm}c5bx$RJb#F(6sX.aFfE]%PDpqdwhfz[BycTH^i7=.!dNc-{lo5:PgJ#Vwv>Qa#wMHWil@bj9CS[6kflRwLf&&maswS6+d{Vg[CunlRe{zj#n)K.kwHYP8D3zg(CQNA7t5kEht1S%ofhV4QhcUnTC$p!otx-?^Eop!scr>[0B.h^VC$p!otx-?!msxw$oJMTggeq{uy:qH@B3.Gcw&8&2yIU+Hqb?Q3BYI3?DWmIvt0El}h*Wi3A+)AMw?edaxM!w#qc!GVf(*=Drv7/%CS{Bijv7x7bqBvYsY5EJwIFjnBYx.>d0FYGEpEEIt}d6=m[lr5DpqdwhfZMyBr(fzfG}c?i4!coCwYM+fHP$=lWpw2s2A%6mp64MCQVpcbZ7E[jz/x$h9r:wkuycmk%na=t0^KJy+*fhrc7oDpC3A?k@{OAkZC7wx(e5?C0WDMjYjJ}C$p!otx-?=zAgSCc@}<xpiYAoC0E&)dPwxvjW10:CTU}+mp64MfEwncn{U56iwt+<q:rPClQavklv9A-jWKEgy+*clq8oFwzco1.qe4$fz=G}YlP/P/peJ]]j#W*KC%tv>gd3aKC4:f8yAVRPjYjJ}C$p!otx-?=ByFcOc3AadAWUTufEwn(qG+qXoiKUvmP<Z*Br@!oC}83PkXI@=aU!j9h*Wi3A+)AMx!-Hgbx({laU[gpg:DjIwM7&VqBrVAlpc0ly+x{GsX.aFfFb!eqEgU)p<c>cx((3Qm]1hLdNc-{x(VQKcu&loaU[gookwDAi:C/=C5/0Bc3*Z{lr4+DDS<3+qzg)Nq^?d=dr!Qmdk%KvvQ.ovj#W*wC5?yMaWFdvco#(ghFE2LsVm]+Ctx.jgiDLBd>=fsDPVU1j#V+Er4Snufl.p%B1*16t0$b?AXpV)k@{OAkZC7wx(e5?C4r11jYjJ}C$p!otx-?=xG5<MqA#:TnkSL{Ctrs3vn]ist{jC!peAiXc$D7YydxQkC6lbaoiKUvmP}G(mp5!Oxe:0!v%h&{qc!GVf(*=DpFkFur5=HeuuZoIB1*16t0)u+x<bjxCu]Sxg<zhyDP=Tss2@96BWP8xDlDZbgi)K&utjQWlS^VszcoQ%l[*iqw(H-xq^KV=j--qBB6p}QfLLGom%WQgs2CjKolqB(CYMhnCtzZ8k6Yv]iX<3Am0?KHAAMdADsX*Kv%7:1d>=fsDPVU1j#V+EqaT.<e]0<Id(oQ(e?7TYpB^OzBX+[qe<}xst@N6MA-1Yrp!(vik@{OAkZC7wx(e5?C5pI.ul%+>C5/0Bz7)qkDQJ6-Er^?@A-c7el[/(nb#[8vpD%a}qcEgFpiYrRCS]+DEl/epD0kCRnNTz$s8o/OfLLGom%WQgs2CjKolqB)g9]{SC5*RxfM}Csqc!G6dP!SOc@>suk%o3zxlW9@BToH5d]H7CBsGgql[/((h*P4lb}%KEd>h&xfkbb?DqeMauv24Ds2CjKolqB)B-hQLDlCpyu3FLMAWVkSA-1Yrp!(vfC2I&[hfz#ph-Auqs43eodNc-{CwQGasWB.?whvj!kxo[IAWUVTC5ZUZu3Z1ev{Kz6y:qX#pB^OzBYI1cdr/U)AWVlAwk$/]r9&GPC5/0CgKhh^k%vN}n]=k4peC1ugdk!crDZR.oiKUvnPnP(z+kjdC71QGqfC(EaVjyxyi7.Cp!q@&DpqdefNdNXyhc6]ha?d#pjkw<CS[6kflRwLfD>Q/sZBvqmi=tcCS[6kflRwLfD&.BvNh$@r:5mkCucLGv%owcdKdnIm].l^kR+#oln}wqfNue]pBGd8qA#:TnkSL{Ctrr)hDB]CCrQj*j--qBB6p%!DlCpyu3FLMBtW5Qs3OlVzAS4{l##K1gi$97lqR.Zv%ru2eP@D]CwYM+fHP$=l]60nAWsvAiXqWzDm}f<zfF-#DneJtc]3c]zAS4{l##K0ts6]trE5[2ErEw<k4!hIk{WX3kx]vJDOoL.y+N2BDnwAdC5ZUZu3Z6pA:%k*CxMepDtvsLC2qjWkxP:GB6T96q:rP<r:4g9C$JrWr^FsQkToD)m[$HSzAR#Cq.71Quu^>Es$>mCiylR-mn33zDm}lJc3RQjDP:XPyFuQep<dgPlv7+klQrk0w?=R$w[9=ykR+UVCQN8$vqnnjpIa]ag/woVDtvsLC2qjWkxP^Wmo:$MsX.aFfFdAYq:12zd%TV.t3DhCC6vB]ul%+>C5/0BAwo%Ko&Mp3gd$!qh+3}<hfpc4nQh^Ip^wYpfdyaKaVR>!Aw5.ccu}Z.ha@c?d<lV<p?r6ACwQFTjWZ$Qn[}mgc3AadAWUTAfExQ}C6LM4p^wRoeMVIczcoQ%l[*bSvS#Vwo(+z$d0)y/c#I49k%l.DyC5s=zx%x<gd$!qh+3$8C5ZUZu3Z6pA:{ZJfJG/KdNc-{C70I1kZb$FoiVN/btg)1iXqWzDm}f<zfF:1A4THLB6ZwuAAMdADsX*Kv%7NBnMFf7yIU+Hqb?Q3BX+}Gdmet@y+*fhrc7oDpE6hNk}t=zf*Zd%cl)?Ff/R<bCXPX$C$p!otx-?!msxw$oJL^.BW]UrDpqdwhfZMyBr>DwcpfTSiXqWzDm}f<zfF-#xmi^7C0f1}D1HLBC0E/Hfl!)Qpgm)cDvoyHz:c&uCQM=:wi?RUaW73Bd<lV<pBm[.k@{OAkZC7wx(e5?C6lbIi4!coCwYM+fHP$=lV+1edMf+uu43@.CQN8$vp@Cexj#PWuro1edna+dC70I1kZb$FoiVN/btgKMwItJ7qaT.Ni+?bee&d=5ktTQTh-AN5C5*Rwc3JMYiEKkjhfJeDAAMdADsX*Kv%7NiaZ62asX.aFfFdiRq^%k)q:L+wAX{cQlR{9)A-a}@lv9A-giMI]B3B!Fq8oFwzcn2tf>JjZp<u.1CWiY>bWkN]i4!coCwYM+fHP$=lV$ZwxkymeC4bXIDpqdwh8xM7lS2J@rao=?A-L8DDlCpyu3FLMB69Anl{&C6i4!coCwYM+fHP$=lW7j#t5meZzEMM(CtJP}kZcB2iEKkjheL<faZ[>ol[/)kzb:W!fJJvqc$$!/pHXGKC{Uf@e{zenpcz00d]n0Emp64MBYx.UDOw95iyw6wktTQhiXqWzDm}c5bx!8WdoH!hsX.aFfE{7kCS]+DErwH[vj#!ABU#rXvK0DRC$p!otx:aUtrb5cghXsXpcZWkDlDZbgiW1Rl%SbthZS6VzEN@#q-l*ZC6m*>g=/&6nhqVrkR+#oln}wpdTjVArWoLCv%GFCkR+#oln}wqfNue]p^diiElRWGi.RLAC5/#@wk>cRzxTo@qcEgFpiYiQCwY#QpEowyy+*fhrc7oDpFb4vk@{OAkZC7wx(e5?CYk9QzEMM(CtHUek0.jYco#(ghFE2LpiZ.bCwO%bA=#EKDQ6>TeHA-efe^JYCtry4dTCcrd]ZXisY5EJwIFjnBX(%*bsavxco#(ghFE2LpiRaklod2EADLqVgBdfYsS]TUl3E0CC0E/Qt0+eqs-33sCT2nQmp64MCQVpcbX.ozpgnxhh*Wi3A+)AMxd!sdh*MScl0=)7yIU:(c1P.KDlCpmuo{R7co#(ggegR>kux)3lv0b>hG%0<q/u&0sY5EJy=0T>C0E/Hds1cVk%vOkcsG]2eK12qCS[YcgJ=-4fERiqA49hYwIDeuq9O!{j:Gb6kxRimh*Wi3A+)AMxM+Q-c3JcnaU[goe)zTGDtvsLC2qjWkxP!loi(:UsX.aFfFbO8q:12zd%TV.t3DhCC6WW%ul%+>C5/0BAXPjSfIV?ee(MZQD3Bl/CqqDDm%MNGp^wX@i4WytpB^OzBX(%:d%C&kpcz00eLQ1Vvq!OiC5/0BzdV7fz7x*ad<lV<rv7/%Cu3kuz:Vu^t{BU=sX@*0C}RZ2r=@0$jB6E{t3DhCCTU}+mp64MCQVpewk#X}A-)Nac$$2Mo/b(@BYIW1d0Z8kD0UVlsY5EJwIFjnBYx-5kRM[>v[g&luro1edna+dxeJ!1u3FK(DOoL.y+N2Bh^eTWCS[6kflRwLfD>9^rW}W9k1PfsBYyK<tx?LACxl8%yIU+Hqb?Q3BYI3?DWogcg?GYMg+x>{zAS4{l##K0A+l}Ld</BVsY5EJwIFjnBX+)=fl]^0ybf{js$?vInn{1aDsX/<pGfnefJpB]d@)yil3+Ice*@LjqH6-Rp^wU%nmTP3AAMdADsX*Kv%7QUbT1BOeHA-efe^JYCtrr@DS8BTy/J/EwHnTFwIDelrWgBpdr/U)B1*16t0(Iso/b(@BYIW1d0Z8kg/nGCyJJ<dwmO.lqEgU)p<c>cx(kZ)CxWaQC4bwBCu)Baiwte^v[g&luro1edna+dxivn^d%B=taU[gonG*cukw+c<BYSxrh-@lLiC7S{vs6tCj#W*wC5?yMaWOe7o/3#&DoUXll]XsjCUH}gvS(=>hzvATeHA-efe^JYCtrs5t#L6vg9}6zm[$HSzAR$/rcAC2CxV>Pb@x{pupuL)z9p0FA=arylr3k]yA)$4c0zZwk6/aHk{*O@BWw2An)MToEi@cvAAMdADsX*Kv%7Q8tq7qlqZBbwtpRfHBYJ9EdND6:lr^w%hDJ:zfE[FglQ&K#tx-<[aU[gufFlBIAZUg-fG.:qm0QmDp^vrceHA-efeU73CQNnLqfM>Wpcz00d]n0Emp64MBYx-5kRV[hn>sjSktTQiibqkACtJP}ff}a1s2k4*pBF}Zj#W*wC5?yNr=zXNp//}kt#>&!s7kq+Cw/Yrt%P#LdMfRsCR{:>c#zZ.y:svhn{j8=qc)lWtx.-CnkSL{CtrvgsB8bqtyxK{w*6oZnkSL{CtrxKErPN5sa9E(pim}3bU6b3lm%V#g^VI7y+*fhrc7oDr.b2[DnFk$kx]vJDOoL.y+N2Ad%U9cC5ZUZu3Z6pA:%k(c0zZwk6/aHk}3d^f)mLtqc!GVf(*=Drv7/%CucLGv%owcdKdnIm[$EUmp64MCQVpcbZK2Qj$/>{e(M82zAS4{l##K0C}-#mhb[(<uro1edna+dB%Pagzf^&)jt?yGs3Y2ojYlo6lv9A-giMI]B3B!yeP1=ViXqWzDm}f<zfF-#ll]F)qA#:TnkSL{Ctrs0iA4BRrX5w?CUqm:kR(>0r5!LOj:fUCmp7peuro0rcmQ]CDsX/>fNvqekTnjmktKQjDtvsWlv9A-giDR{gBdfYsV[/yx/y6JrATxgjA%N}q8SU.h*WYkkux)3luLXtxHa^%aYzr5qA#:TnkSL{Ctrs6vP3IUC2iv5c#0PNcmTdoC0E/Qt0+eqs-Drvb@FntdNc-{xFTlzf)C(vDOoL.y+N2Df&xkvCtx.jgiDzIbW2C8q:rPClQavklv9A-e{zenpcz00eK%IMul%+>C5/0BBtb4ipiy?iktTQVAZTy:Ctx.jgiDw=yJ0cjt#%%FAWUSFDlCpnrbr?bt1S%ofhV4OvjC+oCtJPmh:F<3vMeJ}h*Wi3A+)AMk@{OAkZC7wx(e5%h.uUapB^OzBYo!ufl{9njBqrph^GA.eP@D]CwYM+fHP$=l]5}ae).mriXqWzDm}f<zfF-#wggwtqA#:TnkSL{Ctrr{h=z>qkR4aJqcEgFpiHR=r5=Hoa:uZRp:yolwklMFm<ZuwC0E/Qt0+eqs$>m>uqJ*#h^e<:C5ZUZu3Z6pA:%k/okwxzi4!coCwYM+fHP$=lVT}}t4{MLu43#PCS[6kj:xm[iX<3Al@v-CaZ[>oD1Y3vx)ixvsych*sX.aFfFdJYr5=HeuuZoIB1*16t0)J*x(EMLDpqdwhfZMyBr>HzB3-6mpH=gAC%tv>gd3aKDReE3sY5EJwIFjnBYo!ufl{9njBqrph^GAXnMn>Cydp]Fg^+g]dq:o8d<lV<pF$pEl[/((h*MS/q8JL]pj2Y3iXqWzDm}f<zfF-#zcZ4Cc3AadAWUTsfExRym0z{+C@Z4*qD=ERfEe7[rAR%<ky2^%t3DhCCU0gak4!hIk{Xylt6Jk5vkA4cy=spbx(EMLDpqdwhfZMyBr>JPb#(^BA-LaMC5ZUZu3XmQzE(4OdMfZ-fEf{.DsZ23fN3.KdKw1Kk6q3(A6=xxCxEHHr^Ehvs2CjKolqB)B-hQLDlCpyu3FLMAWVkSA-1Yrp!(vfC2I&[hfz#ph-Auqs43eodNc-{CwQGasWB.?whvj!kxo[IAWUVTC5ZUZu3Z1ev{Kz6y:qX#pB^OzBYI1cdr/U)AWVlAwk$/]r9&GPC5/0CgKhh^k%vN}n]=k4peC1uf>CYLqfChWoiKUvnPNmyp^m]tC{WPSvob7gq^8Nyd}Q.:pCNtTC5ZUZcvec<tw[:murFX4kw:}jlv9A-giMI]B3B!DdjW5%nlW#8lv9A-giMI]B3B!FnhCQsv%@Snl19DnzG!(=C3xksc)px>j#W*wC5?yMaWFn2k@Z-Az:dMKkR+#oln}wpyC*oBB1qM9uro1edna+dDsZ23fN3.KdKuYwmo}M)mp64MCQVpcbZK32kTnjdoGuTbAZUg-r4Snufl.p%B1*16t0$b<c#133k@{OAkZC7wx(e5?C6Lxozyvk/CwYM+fHP$=lT8(eqDn0*v%@IQCS]+DEl*a-B$E@5h*Wi3A+)AMxl(vhv%h&{qc!GVf(*=Dp<ltOlv9A-giMI]B3B!ycuAEswM7&VBYIW1d0XBfq=XiQq:rP<r.2[lCwYM-uq&vqCWtRydoXAKaVR>!Aw5.ccu}Z.xGZP7h*WXOibqkACtJEfmNzz-A6(]wp?zBGD1HLBC0E/Hfl!)Qpgm)br.)sNfeMNClv9A-giMI]B3B!zhap.[zcoQ%l[*inwM7-&kR4aJqcEgFpiH?>qEgU)p<c>cx(L*NdS[TjkR+#oln}wpAY4}+ha-6yktTQUBW]H%DlCpnqGjurlNE4wvkQY4pB^OzBX(Tai^kBzpcz00eLo+Qul%+>C5/0BBUCdsrcAKpktTQSaUu=bCwQFTjWZ$Ol1k4Pe)hXec%*48C%udRqfTHbixow*d>2f=o<qGXC0E/Qt0+eqs$>btsY5EJwIFjne?5FPe{O{hp^xhLsZBvqpiYAoC6$O]l{S<=co#(ghFE2LpiZ.glRRSdd%t]nqc!GVf(*=DpF1kZlv9A-giMI]B3B!yq!EKCDtvsLC2qjWkxP:!D3}$ep?zBGD1wrEDsX/<pGqTOmK&WOqcEgFpiYiQCwZ8QwI[Q2tuDhuuro1edna+dw*5:6wi&mdco#(ghFE2LpiHn0rD&QHt0^HDv(FM@gd0Tsc$D7YydAO#w{neTn*OZgtsr0/c#6[*Ctx.jgiDwSkpY2XeHA-efe^JYCtrs8kVxY}q^KV=j--qBB6p}MfLLbYm0z{+CTcH4wklMFno!S:DpqdwhfZMyBr(3TsZBvqpiYAoC6$O]BB4HLc}Nocr6&SXmK6JwC}83PkXz#&mL/jdrYhmFtspG1lt[-8t6s)*qc!GVf(*=DpD{viCwQFTjWZ$Qz^#ZPv(44ID1I7NlU[G5eP#ejt2vRjyIU+Hqb?Q3BYIu}bZj9daVg#^gJDrpy9N$el[/(nb#=&Rq^KV=j--qBB6p}OfLLfuo*:8kCRBCjuro0rxElzcDpH!Rh:Q}IvOQ@YmnVxJk{p1*BYx.>d0N}4hATnLAD(Q)h-jikCtrMkt6s)*qc!GVf(*=Dp=8xfDsZ23fN3.KdKxjrw>KQuh+chsq^?N=qa98*cojB.t16(:pB^OzBYyaFs9wQLD1nP>l$]5mdNc-{k@{OAkZC7vcl):-x^DS2zcoQ%l[*b/gi#w}s2Cb2c2bX1xe&HOC}83PkTECCo/3#&DsFP]d}I^rCskjPo)w&XDOoL.y+X$fxim#ik}ukwzG/e>sUs]pkt2iEd}Hg*lv0/kbZp.OpfIDVDS<3+qzg)Nrw!08fl{8=t3DhCCyrOtaTQAwr=@0$jB6E{t3DhCCTW48zCjbWl]4IVdqQn1bY=p8c$Uq5DtvsLC2qjWkxQ0$gKBB8n)jD7j#W*wC5?yMa.AlIra{C{sY5EJwIFjnBYx.>d0N}4hATnNviWHIAAMdADsX*Kv%7=$s$1O}g<@>Tdp1zFlpTKvd0!r*s2CjKolqC9wIuq3r5=HeuuZoIB1*16t0)M?yf9n(DpqdwhfZMyBr(2Qi6q57feU<HC%tv@k0.tfAAUXPyIU+Hqb?Q3BX:Pat%QI6co#(ghFE2LpiF@Hq:12zd%TV.t3DhCC5xrsd>1BGCtrxQtxSm/vK+tpxGXI5piYilDpqdwh83vbhCepbf/Z}lwM7&VqBrVAlpc0ly=$ahyIU+Gr-7T#CwQFCi-fPIA=j@XB3&6mo?[LzCS[6kj:xm[iX<3Am0rlfj.(itq:12zd%TV.t3DhCC64g>ul%+>C5/0Bz.JH/BY9xFgd$!qh+3}&hfpc4nQh^Ip^wXIw*5)Nj#W*wC5?yMa.-Vebo}zdd<lV<p=6C2DsZ2ukVf%lpEmx]yIUREzcoQ%l[*h.x&nm-C2iv5c#0=ScpZ*NC}83PkXUmbv<Vy}d<lV<pFkFwq-Xh=q*9gfx^F6GiylXYbZSY!C2x$<uq>nZv<#Q#Dmp^sc$lTACS[6kflRwLfD&.yeHA-efe^JYCuD<Re{y8waU[gtdjW5%np9ECCS[5(rA7L[cnfNXj--qBB6p%!C5/iwo*H/(co#(ghFE2LpiHd@q:12zd%TV.t3DhCC4-*kjYjJ}C$p!otx-?=ABz*ae)PSBo?[IgCQN8$vqnpVjA+)kgd$!qh+3$8Dpqdpk4=/TojJc+sY5EJwIFjnBX+UCzb-FEq^KV=j--qBB6p}LfLKZ8nQ1D*C@f+fh*WYkkux)3luLW[yKddjv>@syg*T)up^Xt>CwQFTjWZ$QCXf]me(M82zAS4{l##K0CRA&Jv[g&luro1edna+dxlXF:k6G!jgD{7Gs2@96BWQNGC5ZUZu3Z6pA:%k>djW5%np9ECCS[5(rz=s!s$TLVo!e4/q.xIoCtx.jgiDw<ss##}bWAuPa-ZBqCtI4Yo*H/(co#(ghFE2LpiHFWqEgU)p<c>cx(bKJp<UPOu43#UC5*F:l{@ZOdj4$%ohv=$nkSL{CtrxNDW4.!uvt9=hf&wIk1PfsBYSxrh.X@+v[g&luro1edna+dxFH(lg<i[uh.Yz{sY5EJgaEfMkxFwkmmn*Pt@N7vqZBbwtpRfHq-l*ZC6m*>g=/&6w?v5fmp64MCQVpcbXRssDN9[XizA!7k5>P>DlErahfR>(DReDWvJ^QKs8o/Oe>{Iis9VnWp^xkws:0}me*$l^rAzz9s:1*lybf%LsY5EJv%}&)DuB3HoM%n.aU[gvm[$HSzAS1*DsQL^k2$S?q.rfkc#7L-kuycmk@}RUc3J9Xs12!mDVz#bkR+#oln}FSlW8u>r5]jJB9Ia]fNV(6l[*c6h*n4MEk(y&sY3I(mQ/OuCQM)3d0X3]wlh9zyIU+Hqb?Q3BYo!ufl{8)hzdsxyIU+Hqb?Q3BYI3?DWogID1PAKoNQ/5pHXGKC{T{.gK88xDOoL.y+N1#jZ{YphfA?4uuON?oiKUvmP<H:C4kOzDpqdwhfZMyBr(fzqZBbwtpRfHe>[=ufm35[s2CjKolqC9wM7&VqAvGiwoI#YD1o(aB%X>^zAS4{l##K1gi+iYDRlT=eHA-efe^JYCtrsbc0k4kf[1m-j--qBB6p}nlm(8nD3S$GB#1qaxi{0LkToGACS[6kflRwLfD>7PgF}U9AAMdADsX*Kv%7Q(vo#oDyIU+Hqb?Q3BX:u9u3Z6XkToD)s$?vIn{BonDsZ2ukY{9$papy8j-K!bd)nb-CQL1AfNs)5lq?!Rc{]tak4ea/CS[6kjWIbzo/3#&C6=XBDoudlk}t=zf*Zd$v(FM@gd0Tsc$D7Yydql1w{M9!qGa%GyIU+Hqb?Q3BX<}:tx:{!pcz00eP>S6jYjJ}C$p!otx-?=CvKJSc3AadAWUTwfEwn(qG+qXoiKUvmP<:?Br@!oC}83PkXLpgs3y{NiylR-fdogmCS]K[olTeZaU[gpwI=C(zcoQ%l[*h+yeOv:C2iv5c#0/TcqWV+C}83PkXqe>s7MO)sX.aFfE]B#CwO%nv%xzdsTXLWzdDH*c#I49k%l.DyC5s=zx%x<gd$!qh+3$8C5ZUZu3Z6pA:{ZJfJG/KdNc-{C70I1kZb$FoiVN/br51RiXqWzDm}f<zfF:1A4THLB6ZwuAAMdADsX*Kv%7NsoJTScyIU+Hqb?Q3BX+}Gdmet@y+*fhrc7oDpE6hNk}t=zf*Zd%cl)?Ff/R%eCXPX$C$p!otx-?!msxw$oJL^.BW]UrDpqdwhfZMyBr>DweM34AiXqWzDm}f<zfF-#xdl&8C0f1}D1HLBC0E/Hfl!)Qpgm)cDvoyHz:c&uCQM=:wi?RUaW73Bd<lV<pD}5]k@{OAkZC7wx(e5?C6lbIi4!coCwYM+fHP$=lV+1@w&@F9u43@.CQN8$vqntTv@V/-uro1edna+dC70I1kZb$FoiVN/br6Z<wItJ7qaT.Ni+?bee&d=5ktTQThFLYqC5*Rwc3JMYiEKkjhfJeDAAMdADsX*Kv%7Nid{d1jsX.aFfFdiMq^%k)q:L+wAX{d1f)Lu]A-c7rlv9A-giMI]B3B!Fq8oFwzcn2tf>JjZp<u.1CWiY>bQ>3si4!coCwYM+fHP$=lV$d$xl3ZlC4bXIDpqdwh85Yekxp{!sY3I(mQY2ty/tT:CY2q[bsaXuvRE&DzEMM(CtHR7hF2P-CvsDge(M82zAS4{l##K0Cq9-my/CQ@vPjW#p<MRpCuWD}El}<fzaw)}vpI5XfEh0Zr9yX7r^5Hix/{PnvS>$3cnc@6CwQFTjWZ$Op+)t=uro1brv7g.f>JN?mr{vEp^vrceHA-efeU73C5/e)i^kBzpcz00d]Q27k4!hIBYqNNflRwUh7?*pbp$G)nkSL{CuelUiytRUzx<v2kS8w:aZ[>oCu(*?t%ZLgcs?srvTzxVhA(nbC5P=8i^kZqgaEDjgd$!qh+3}1CUH1}bSf:PC{)&3gd$!qh+3$8Dpqdpk0?L-kx6HYoGuTbAZUg-r4Q)-a:DQQt3DhCCTW48zB)/4lv9A-giMI]B3B!yn)@#hiXqWzDm}f<zfF:1A4c0GvPjW#p^XtGk@{OAkZC7wx(e5?CYk9Qz7X<#CtzW>tx}LzaU!dWsY5EJwIFjnBYx.UDWx4xlv9@Duro1edna+dxD}<)wP&5@qc!GVf(*=Dr9Kb)lv74nhBoxso/3#&DoURjjYjJ}C$p!otx-?=yDboMe(M82zAS4{l##K0Dn65Cv]dtlgd$!qh+3}/hfA?kj:g:Cvj3j.h*)znm[[kcCwQF>dT2/mqc!G7y^7Wuc$D7YBYx.>d0FVyAccm*hdv.Nj#W*Klo5:PgJ#VsDQZtFjA9UNd]o?jlv0fMh*dCwln9NiwklMFmPJq%Dm}9MA6!>^y+*fhrc7oDp=gWCCwQFTjWZ$QB.aGmqA#:TnkSL{Ctrs9v]uRVC2iv5c#0VPcmTdoC0E/Qt0+eqs-Mxwb@FntdNc-{xMV*Dk6!wjlq?!(oghK3ff1kfCtx.jgiDA8g=/?$sX.aFfFb[iqEgU)p<c>cx(#9Rp/IQ-dNc-{w*5:cwP}#]pcz00d)WS*z7X+9C5ZUZu3ZoswNm.XlS[tKp^Xk!lv9A-giMI]B3B!Fm[$HSzAS4{l#%>jbx[0cpcz00d(zW1aTQFUlv9A-gb9Akz+kmzuro1edna+dDsQL^bVD-Qq^KV=j--qBB6p}KfLLffp<b8VoiKUvmP<K+B-fGJC0E/Qt0+eqs-lfuCT1uoy9N$eC%tv>gd3aKi.aAUh*Wi3A+)AMk%nWyicw1}xi^!:eHA-efe^JYCtrr)lOJj[v[g&luro1edna+dxeRFnu3x7OgD[cKyIU+GrxJPLCQL:Rg<h/baVjyxrb:cIC}RZ3qEgU)p<c>cx(C:MDV.]amp64MCQVpcbXQjPtqgkusY5EJwIFjnBX:R(t6StHybf{ijvim%c[5>Mk@{OAkZC7wx(e5?CyrOtaTQFUlv9A-gb9xdC%V?5i5M5aAYNGvCwQFTjWZ$QA+59PwILMOr+s#Oln}z3tu0Nmq^KV=j--qBB6p}NfLAN(B9Pl1p^wRAtw${kpH=gAl[/)kt2v[szZWqjv]=VOkR+#oln}wqf)L#+k%vN$qGM8dd]o?jlv0f-g^=mhpi?25sY5EJwIFjnBX^AIeKRort@L5geHA-efeEfxA=arylr3k]yA)$4c0zZwk6/aHk%DR?Duh2PCU*W!eHA-efe^JYCtrs5En$FXxEXl<DnW(Ki.y$ICu)Baiwta)C0Zy>ktbHfA-(p7CwQFTjWZ$Oi9QOQt}d6=z/eSPCtx.jgiDR/papy8j-R@%wIup{rAzz9s:1*lybf%LsY5EJv%}&plR.n)uuYf}aU[gvq8oFwzcpf{C0Fi2ksfSCo?^%2yIU+Hqb?Q3q-mn{ADVt8pf@c!fhL?@z:c<1k}uH@hBqXlh6^z{zbanJbZSY!C2x$<ur5<!Cq1kjqcEgFpiRa*DlBRtEo7G5aV$3vqcEgFpiYiQCwZ8QEmb?=Bsz2Km<Jdxe*$r*lv9A-giMI]B3B!FnhCQsgHs/SCS[6kflRwLfD>3UC#OE2AAMdADsX*Kv%7=$s$1RVDnW(Kc#gW}C5ZUZu3Z6pA:%k(c0zZvrY2kmCpu/Ebsj)<pagASuro1edna+dDsX^me(T!.q^KV=j--qBB6p}RfLTVDrc*#ts2CjKolqC5b@!27Dm}crhf?z/k%vN$qGk(bDtvsLC2qjWkxP:NzcYB*eHA-efe^JYCtrrFbVu<7kR4aJqcEgFpiHInq.6m%d%B:koiVN8gH.?kia$DrCtrxKuv24Ds2zZ5l#L+BwIDh0DsZ2ukV6gOhf9$sDq3ICkR+UPC%tv@k0-9]vo4R9k5APgk1PfsBYIW1d0Xv5djxHNf/R%akwBdXDnW{2h*vIBDOoL.y+N2CB%xc@Ctx.jgiDwBd>K8lyIU+Hqb?Q3BX(Txu3yc*pcz00eKs2FjYjJ}C$p!otx-?=DsP]Wc3AadAWUTxfEyykolUk9q/u&0sY5EJyF!wmC}83PkXKgKdkb)vd<lV<p&oX(CwQFTjWZ$Qo(0Woz:^JDAWUTsw<Gjfd%B=taU[guc0zZvrx$.zDpqdwhb^{kv<#Q#Dmp^sc$lTACS[6kflRwLfD&.yeHA-efe^JYCuD<Re{y8waU[gtdjW5%np9ECCS[5(rA7L[cnfNXj--qBB6p%!C5/fGsWt82co#(ghFE2LpiHd@q:12zd%TV.t3DhCC4-*kjYjJ}C$p!otx-?=ABz*ae)PSBo?[IgCQN8$vqnpVjA+)kgd$!qh+3$8Dpqdpk4=/TojJc+sY5EJwIFjnBX+UCzb-FEq^KV=j--qBB6p}LfLKZ8nQ1D*C@f+fh*WYkkux)3lus?ac3*.yv>@syg*T)up^Xt>CwQFTjWZ$QCXf]me(M82zAS4{l##K0CRA&Jv[g&luro1edna+dxlXF:k6G!jgD{7Gs2@96BxR0#C5ZUZu3Z6pA:%k>djW5%np9ECCS[5(rz=s!s$TqAyJqN9q.xIoCtx.jgiDw<ss##}bWAuPa-ZBqCtI4Yo*H/(co#(ghFE2LpiHFWqEgU)p<c>cx(bKJp<UPOu43#UC5/h&x*:T2di}[@ohv=$nkSL{CtrxNDW4.!uvt9=hf&wIk1PfsBYSxrh!TP?bX8c?uro1edna+dxFH(lg<i[uh.Yz{sY5EJg:TXslm>eRxNicRo){?RDrUSigCZmwlV#{MiD]vIr3(/=ln0n5c%*48C%udRr6-L%co#(ghFE2LpiHYbrD*]CdTjd6hATn^n?zukt%y$xfLz+Qlu^ujojJc=sYdCczcoQ%l[*bJtx.J4dKdn#zDx+XpB^OzBYI1cdr/U)AWVlBfG{%^s3H.dC5/0CgiNUuqc!GTEpB-]o&V9:Ctx.jgiDR{gBdfYsZAO3kS@Qwlu$7Qo*Tewy+*fhrc7o5DtLAbCtJP.iykU@q9xjGvpI6pt}OJJloc$KwoR{2DTfMdk6q3(A6=xxCxDCidT16joiKUvmP?i=o/b(@hfJFPd0v<hoiKUvmP}G(mp5!Olp32:A8F.<iB)qNm0SrxeL*mcC$p!otx-?!msxw$nHWR9DtvsLC2qjWkxP:]vi!c1eHA-efe^JYCtry4dr/Vsr3(/=lSDlmiXqWzDm}f<zfF:1A4c0Fe((C9pHXGKC{T{.f)mLtqc!GVf(*=Drv7g.fLLGom%WQgs2CjKolqB)byq<<C5ZUZu3Z6pA:%k>twC@WDmgKblo5:PgJ#Vwku?5HqA#:TnkSL{Ctrr%i8?<&q^KV=j--qBB6p}SfLLffp<b8VoiKUvmP<Q^B-g5sCwQF>cu}ZkEk9DDo)xSYzcpo%C5ZUZu3Xp.e(3TtwklMQrv7/%Cu3[NmS@/{x<jK@kS7YIno5e]CS]+DEkah*fJ8TQkS<gly9N$elv9A-giDOVlr!W.c}m#@t}NQoydAqnADTP5oiKUvmP<W/Br@!oC}83PkXCsmp9U0Eh*Wi3A+)AMxJPm5bZi3maU[goEoOi*DtvsLC2qjWkxP!uqg0I7sX.aFfFbXaq9MrZsA^+gC$8%$B.L5Tul%+>C5/0BB1!}hpiy?iktTQVfK(^^Ctx.jgiDAqxi]!0sX.aFfFdiAfEwCVCZg=6p^xtrq:rPDhA(nbC5P=8i^kWdx&^UUlS[tKp^Xk!lv9A-giMI]B3B!Fm[$HSzAS4{l#%>jbx[0cpcz00d(zW1aTQFUlv9A-gb9Akz+kmzuro1edna+dDsQL^ku6P{q^KV=j--qBB6p}KfLLffp<b8VoiKUvmP<K+B-fGJC0E/Qt0+eqs-lfuCT1uoy9N$eC%tv>gd3aKi.aAUh*Wi3A+)AMk%nWyicw1}xi^!:eHA-efe^JYCtrr)lOJj[v[g&luro1edna+dxeRFnu3x7OgD[cKyIU+GrxJPLCQK$fA=$w<aVjyxrb:cIC}RZ3qEgU)p<c>cx(C:MDV.]amp64MCQVpcbXQjPtqgkusY5EJwIFjnBX:R(t6StHybf{ijvim%c[4LJk@{OAkZC7wx(e5?CyrOtaTQFUlv9A-gb9xdC%V*yoit>JAYNGvCwQFTjWZ$QA+59PwILMOr+s#Oln}z3tu0Nmq^KV=j--qBB6p}NfLAN(B9Pl1p^wRAtw${kpH=gAl[/(nb#EoYzZWqNdOS@!kR+#oln}wqf)L#+k%vN$qGM8dd]o?jlv0f-g^=7ls2$IAsY5EJwIFjnBX^AIeKRort@L5geHA-efeu3!A=arylr3k]yA)$4c0zZwk6/aHk{*O@BWw2An)MToEi@cvAAMdADsX*Kv%7Q8tq7qlqZBbwtpRfHBYJ9EdND6:lr^w%hDJ:zfE[FglQ&K#tx-<[aU[gufFlBIAZUg-fG.:qm0QmDp^vrceHA-efeU73CQNnLqfM>Wpcz00d]n0Emp64MBYx-5kRV[hn>sjSktTQiibqkACtJP}ff}a1s2k4*pBF}Zj#W*wC5?yNr=zXNp//}kt#>&!s7kq+Cw/Yrt%P#LdMfRsCR{:>c#zZ.y:svhn{j8=qc)lWtx.-CnkSL{CtrvgsB8bqtyxK{w*6oZnkSL{CtrxKErPN5sa9E(pim}3bU6b3lm%V#g^VI7y+*fhrc7oDr.b2[DnFk$kx]vJDOoL.y+N2Ad%U9cC5ZUZu3Z6pA:%k(c0zZwk6/aHk}3d^f)mLtqc!GVf(*=Drv7/%CucLGv%owcdKdnIm[$EUmp64MCQVpcbZK2Qj$/>{e(M82zAS4{l##K0C}-#mhb[(<uro1edna+dB%Pagzf^&)jt?yGs3Y2ojYlo6lv9A-giMI]B3B!yeP1=ViXqWzDm}f<zfF-#ll]F)qA#:TnkSL{Ctrs0iA4BRrX5w?CUqm:kR(>0r5!LOj:fUCmp7peuro0rcmQ]CDsX/>fNvqekTnjmktKQjDtvsWlv9A-giDR{gBdfYsV[/yx/y6JrATxgjA%N}q8SU.h*WYkkux)3luLXtxHa^%aYzr5qA#:TnkSL{Ctrs6vP3IUC2iv5c#0PNcmTdoC0E/Qt0+eqs-Drvb@FntdNc-{xFTlzf)C(vDOoL.y+N2Df&xkvCtx.jgiDzIbW2C8q:rPClQavklv9A-e{zenpcz00eK%IMul%+>C5/0BBtb4ipiy?iktTQVAZTy:Ctx.jgiDw=yJ0cjt#%%FAWUSFDlCpnrbr?bt1S%ofhV4OvjC+oCtJPmh:F<3vMeJ}h*Wi3A+)AMk@{OAkZC7wx(e5%h.uUapB^OzBYo!ufl{9njBqrph^GA.eP@D]CwYM+fHP$=l]5}ae).mriXqWzDm}f<zfF-#wggwtqA#:TnkSL{Ctrr{h=z>qkR4aJqcEgFpiHR=r5=Hoa:uZRp:yolwklMFm<ZuwC0E/Qt0+eqs$>m>uqJ*#h^e<:C5ZUZu3Z6pA:%k/okwxzi4!coCwYM+fHP$=lVT}}t4{MLu43#PCS[6kj:xm[iX<3Al@v-CaZ[>oD1Y3vx)ixvsych*sX.aFfFdJYr5=HeuuZoIB1*16t0)J*x(EMLDpqdwhfZMyBr>HzB3-6mpH=gAC%tv>gd3aKDReE3sY5EJwIFjnBYo!ufl{9njBqrph^GAXnMn>Cydp]Fg^+g]dq:o8d<lV<pF$pEl[/((h*MS/q8JL]pj2Y3iXqWzDm}f<zfF-#zcZ4Cc3AadAWUTsfExRym0z{+C@Z4*qD=ERfEe7[rAR%<ky2^%t3DhCCU0gak4!hIk{Xylt6Jk5vkA4cy=spbx(EMLDpqdwhfZMyBr>JPb#(^BA-LaMC5ZUZu3XmQmRWh}B4Qd)mQY2ty/tT:CY2q[bsaXuvRE&DzEMM(CtHQUAD&)rsTXLWzdDQiiXqWzDm}f<zfF-#Ba45jmRBn@k6/aHk@}Q&c3JSVof1Xtc3zR0z:c)8C5*.YjA>TBpcz00d(Z:Sdp1zFlt{:yq*h1/aU[gvm[$HSzAS1*DsX=]dPGLmA-)Nac#7IXAAMdADsIwkdNM{gz.ulfd<lV<r-7T#CwQF?dT16uv)rq9d[@-8DtvsLC2qjWkt#(BgdDE:DqMW?h+u>fDlDZbgiW1Rl%SbthZS6VzEN@#q-l*ZC6m*>g=/&6nhqVrkR+#oln}wpdTjVArWoLCv%GFCkR+#oln}wqfNue]p^diiElRWGi.RLAC5/#@wk>cRzxTo@qcEgFpiYiQCwY#3r6>[Dy+*fhrc7oDpFb4vk@{OAkZC7wx(e5?CYk9QzEMM(CtHUbjv81Wco#(ghFE2LpiZ.bCwO%kvS$QSC3xksc)pr*AAMdADsX*Kv%7=$np948Aaqy:mp64MCQVpcbXOAHmp*TZsY5EJwIFjnBYqNXf*Zgmgb.DUyFuQep<Lugq:12zd%TV.t3DhCC566pi4!coCwYM+fHP$=lWyC2xjB+YkR+#oln}wpzz=MPpD-]ssZ-U4j#W)Af?j@.rcJgZvjDCusY5EJgCZTUCQN8$vrCM@s$1O{kZt?xA=(82r5^c2j:xOrwh5l(xi{0vmO$<qydyJKB:dTCCWiTZyIU+GrxJPLCQK$fyJ<5pdQ)c.A.7g[kR+#oln}wpA5z.-ha-6yktTQTCUp^RCS[6kflRwLfD>aiAvr8RpB^OzBX^A&d)!L$y+*fhrc7oDp&ocSCwQFTjWZ$Ql$/BZbR@LDrx$?0C5?.ttt!=NC2iv5c#0-RcpZ*NC}83PkXR]ZfE?oxd<lV<p<lLUCwQFTjWZ$Qz=XRtfj5)GdNc-{DsZ2ukVoN8B-}}ElnQ-EBuBnslO}ekz*b2BrA?!oyIU+Hqb?Q3BYI1cdr/U)B1*16d>&h(zcoQ%l[*bGDWl?Zt%pP3yIU:Wx?ielDpqdwhfZMyBr(fywk$&[i4!coCwYM+fHP$=lVK>{xjB+YkR+#oln}wpy=cuNkveH#gd$!qh+3}*hfBddj:pY^CWkOVs2@96BWOnXCS[6kflRwLfD&.BvNh$@pG7[ik@{OAkZC7wx(e5?C4B2{x(EMLDpqdwhfZMyBr>GSf?tO]pH=gAlv9A-giDOVlr!W.c}nl2q^{[cBYzyWb%((gnm$?bc3AadAWUTvfEzc?nQr*is2CjKolqB)r-00OC5ZUZu3Z6pA:%k/e)8q5kw+c<BYyK<tx?LAmNos3eHA-efe^JYCtrvgsB8bqt%pP3yIU:WxHl#hDo>haxM!zSu21O2sX.aFfFdrQq^K2<c3rm2odAm!m)ZAVi4!coCwYM+fHP$=lV>7@jA+^>dNc-{w?vkacu&l}gD[hXbQ>3pn{+F8fLJ1hr^3.-oiKUvmP}J(kuycmk%na/t0TVnw?=R$w]YZ}y+Y0LC5ZUZu3Z6pA:%k/ElPqKfEf{.k@{OAkZC7sm[dJpmnVxJk{p1*BYx.>d0N}4hATnLAD(Q)h-jikCtrMkt6s)*qc!GVf(*=Dp=8xfDsZ23fN3.KdKxjrw>KQuh+chsq^?N=qa98*cojB.t16(:pB^OzBYyaFs9wQLD1nP>l$]5mdNc-{k@{OAkZC7vcl):-x^DS2zcoQ%l[*b/gi#w}s2Cb2c2bX1xe&HOC}83PkTECCo/3#&DsFP]d}I^rCskjPo)w&XDOoL.y+X$fxim#ik}ukwzG/e>sUs]pkt2iEd}Hg*lv0/kbZp.OpfIDVDS<3+qzg)Nrw!08fl{8=t3DhCCyrOtaTQAwr=@0$jB6E{t3DhCCTW48zCjbWl]4IVdqQn1bY=p8c$Uq5DtvsLC2qjWkxQ0$gKBB8n)jD7j#W*wC5?yMa.AlIra{C{sY5EJwIFjnBYx.>d0N}4hATnNviWHIAAMdADsX*Kv%7=$s$1O}g<@>Tdp1zFlpTKvd0!r*s2CjKolqC9wIuq3r5=HeuuZoIB1*16t0)M?yf9n(DpqdwhfZMyBr(2Qi6q57feU<HC%tv@k0.tfAAUXPyIU+Hqb?Q3BX:Pat%QI6co#(ghFE2LpiF@Hq:12zd%TV.t3DhCC5xrsd>1BGCtrxQtxSm/vK+tpxGXI5piYilDpqdwh83vbhCepbf/Z}lwM7&VqBrVAlpc0ly=$ahyIU+Gr-7T#CwQFCi-fPIA=j@XB3&6mo?[LzCS[6kj:xm[iX<3Am0rlfj.(itq:12zd%TV.t3DhCC64g>ul%+>C5/0Bz.JH/BY9xFgd$!qh+3}&hfpc4nQh^Ip^wXIw*5)Nj#W*wC5?yMa.-Vebo}zdd<lV<p=6C2DsZ2ukVf%lpEmx]yIUREzcoQ%l[*h.x&nm-C2iv5c#0=ScpZ*NC}83PkXUmbv<Vy}d<lV<pFkFwq-Xh=q*9gfx^F6GiylXYbZSY!C2x$<uq>nZv<#Q#Dmp^sc$lTACS[6kflRwLfD&.yeHA-efe^JYCuD<Re{y8waU[gtdjW5%np9ECCS[5(rA7L[cnfNXj--qBB6p%!C5/iwo*H/(co#(ghFE2LpiHd@q:12zd%TV.t3DhCC4-*kjYjJ}C$p!otx-?=ABz*ae)PSBo?[IgCQN8$vqnpVjA+)kgd$!qh+3$8Dpqdpk4=/TojJc+sY5EJwIFjnBX+UCzb-FEq^KV=j--qBB6p}LfLKZ8nQ1D*C@f+fh*WYkkux)3luLW[yKddjv>@syg*T)up^Xt>CwQFTjWZ$QCXf]me(M82zAS4{l##K0CRA&Jv[g&luro1edna+dxlXF:k6G!jgD{7Gs2@96BWQNGC5ZUZu3Z6pA:%k>djW5%np9ECCS[5(rz=s!s$TLVo!e4/q.xIoCtx.jgiDw<ss##}bWAuPa-ZBqCtI4Yo*H/(co#(ghFE2LpiHFWqEgU)p<c>cx(bKJp<UPOu43#UC5*F:l{@ZOdj4$%ohv=$nkSL{CtrxNDW4.!uvt9=hf&wIk1PfsBYSxrh.X@+v[g&luro1edna+dxFH(lg<i[uh.Yz{sY5EJgaC%Pk%o3zxlW9@BToH5d]H7CBsGgql[/((h*P4lb}%KEd>h&xfkbb?DqeMauv24Ds2CjKolqB)B-hQLDlCpyu3FLMAWVkSA-1Yrp!(vfC2I&[hfz#ph-Auqs43eodNc-{CwQGasWB.?whvj!kxo[IAWUVTC5ZUZu3Z1ev{Kz6uun$/pB^OzBYI1cdr/U)AWVlAwk%{Rr9&GPC5/0CgKhh^k%vN}n]=k4peC1uf>CYLqfChWoiKUvnPnP(z+kjdC71QGqfC(EaVjyxyi7.Cp!q@&DpqdefNdNXyhc6]ha?d#pjkw<CS[6kflRwLfD>Q/sZBvqmi=tcCS[6kflRwLfD&.BvNh$@r:5mkCu3kuz:VvciC9I1h*Wi3A+)AMk%nWyi5L?%kveH#gd$!qh+3}=gg0:Cr^Ehvs2CjKolqC9wM6)eCuVNEb}ZO?gaEPsuro1edna+dDsZ2ukV6gibs$jlw<[[fmp64MCQVpcbZK2QttOoUe(M82zAS4{l##K0C}}/)aUF7furo1edna+dB%Pagzf^&)jt?yGs3Y2ojYj@%lv9A-giMI]B3B!yePu55iXqWzDm}f<zfF-#mo-XNqA#:TnkSL{Ctrs0vn!W8rX5w?CUqm:kR(>0r5!LOj:fUCmp7peuro0rcmQ]CDsX/>fNvqekTnjms%!xozAS57lv9A-giDR{gBdfYsV[/yx/y6JrATxgjA%N}q8SU.h*WYkkux)3luLXtxHa^%aYzr5qA#:TnkSL{Ctrs6vP3IUC2iv5c#0PNcmTdoC0E/Qt0+eqs-Drvb@FntdNc-{xFTlzf)C(vDOoL.y+N2Df&xkvCtx.jgiDzIbW2C8q:rPClQavklv9A-e{zenpcz00eK%IMul%+>C5/0BBtb4ipiy?iktTQVAZTy:Ctx.jgiDw=yJ0cjt#%%FAWUSFDlCpnqGkb#l@54Yi6[^mm{eV5lu$jPw(:4^aV$3vqcEgFpiYilDpqdwhfZMyC4sPOkxo[IAWUSGCUH1}bZ0c>fERi>xgt*yAAMdADsX*Kv%7=$ycTZ-EoeNTmp64MCQVpcbXF#pvo[awh*Wi3A+)AMxe:^xicWRCDOoL.y+N2Cg/=8qCS[YcgJ=XWlr!W.c}nwDDtvsLC2qjWkxQ0$gKBBTt@ld)k@pepCwYM+fHP$=lVM^8CvU05AAMdADsX*Kv%7NBElI{vze7?Gr:4g9C$q)6d0/CVi8rHjgCz=@fE}f0lp2]Sz7Wj[gG5GFktTQTsV/>jC5ZUZu3Z6pA:%k*wf:r7iXqWzDm}f<zfF-#y9=!ej-1a+D1wrEDsX/<pGwYppBQH9j--qBB6p}nCUH1}bZ0c>fERi>xjsnNc#p+KDsQL!ohY7xC2iv5c#0MMcmRR-lV#{SgiW1*of1XuAaqy:mp64MCQVpcbXO@jB1RVjd<lV<pF1C^C%udXgiDVmh-C5LxhJ$#A-a}@lv9A-giMI]B3B!Fq8oFwzcn2tf>JjZp<u.1CWiY>bWi-qi4!coCwYM+fHP$=lV%+!noES]C4bXIDpqdwh8!-4DP:5wrao=?A-L8DDlCpyu3FLMB69Anl{&C6i4!coCwYM+fHP$=lW7j#t5meZzEMM(CtJP}kZcB2iEKkjheL<faZ[>ol[/)kzb:W!fJJvqc$$!/pHXGKC{Uf@e{zenpcz00d]n0Emp64MBYx.UDOP7-q+hf-ktTQhiXqWzDm}c5bx!8Vw)PW#sX.aFfE{7kCS]+DErwH[vj#!ABU$^IvK0DRC$p!otx:aUtrb5cghXsXpcZWkDlDZbgiW1Rl%SbthZS6VzEN@#q-l*ZC6m*>g=/&6nhqVrkR+#oln}wpdTjVArWoLCv%GFCkR+#oln}wqfNue]p^diiElRWFfhS@=ls%?5bx=scoiKUvmP}G(mp5=rq:12zd%TV.t3DhCC4q>0Br#b{CwYM+fHP$=l]66iizA!7k5>W4rw^&ydTb+[B1*16t0$b(aVR>=B2NPMEn?!wcnfNXj--qBB6p%!CQNPNB3R&sco#(ghFE2LpiH}usz/JwErPM(B1*16t0(HXeMbO]DsIwDgi+#}uvt9=suF6Tj#W*wC5?yMa.Mahs7DF]sY5EJwIFjnBX>IPt0^KJy+*fhrc7oDpBpmiDsZ2ukY{ahfERisCVdT?wM7&VBYI1cdr/U)AB8M]j:ppTc[esNDlCpnqGkb#l@54Yi7>Mxj#W*Klo5:PgJ#VsDQZtFjA9UNd]o?jlv0fMh*dCwln9NiwklMFmPJq%Dm}9MA6!>^y+*fhrc7oDp=gWCCwQFTjWZ$QB.aGmqA#:TnkSL{Ctrs9v]uRVC2iv5c#0VPcmTdoC0E/Qt0+eqs-Mxwb@FntdNc-{xMV*Dk6!wjlq?!Rc{]tak4crwCtx.jgiDA8g=/?$sX.aFfFb[iqEgU)p<c>cx(#9Rp/IQ-dNc-{w*5:cwP}#]pcz00d)WS*z7X+9C5ZUZu3ZoswNm.XlS[tKp^Xk!lv9A-giMI]B3B!Fm[$HSzAS4{l#%>jbx[0cpcz00d(zW1aTQFUlv9A-gb9Akz+kmzuro1edna+dDsQL!vn]isq^KV=j--qBB6p}KkUj6:piF(ToiKUvmP<K:hzGIfC0E/Qt0+eqs-lfuCT1uoy9N$eC%tv>gd3aKi.aAUh*Wi3A+)AMk%nWyicw1}xi^!:eHA-efe^JYCtrr)lOJj[v[g&luro1edna+dxeR2CgiVJ7gD[cKyIU+GrxJPLCQK$fA=$w<aVjyxrb:cIC}RZ3qEgU)p<c>cx(C:MDV.]amp64MCQVpcbXQjPtqgkusY5EJwIFjnBX:RNj:xneybf{ijvim%c[4LJk@{OAkZC7wx(e5?CyrOtaTQFUlv9A-gb9xdC%V*yoit>JAYNGvCwQFTjWZ$QA+59PwILMOr+s#Oln}z3tu0Nmq^KV=j--qBB6p}NkUjQYAD%2#p^wRAtw${kpH=gAl[/)kDoTO!ml9.Kvs6tCj#W*wC5?yMaWOe7o/3#&DoUXll]XsjCUH}gvS(=>z-f)xeHA-efe^JYCtrs5DSalZg9}6zm[$HSzAS1%q:J#pi^kEKwhex-xJGF7c@>suk%o3zxlW9@BTom]a:(p)A+{1PC0Eokf*Zh4rZxR{DT/($kw&qimnWw.Cs3Q7gb:t9t$57zz*DTNmPA+XbZae$n?-$9vNTmvy<69jC0FDdg^Jo%byK>Ybx$FEl1%d>xHcukpe>TSvMeHFsZ+GWmp5zumPAJkgK0Xtdj4z=g/O7ic%G8Ik{phYv%qcBiEKkox*2WDa-ZBqCtIaqv]>ujnI+PPAC4i%h^G#WBYHy}fl{bro^B{XgGL#Jm(z@wq9u*=s.pPACvT05o/Nw:vs7pGCtzZ9rba(Joc[+fCUx?<BYo+Czb8-DAbwujyi$g?nNTzKdL=iODm@bMxf!4bk1OQoyd*fCmN6H=Cpu/Ebsj)>f/hiGqDn0*v%@G9Dm%IYCVlUoz=RfMy:@RiErXBuq/#4/g&k#vjAb7:u1)k-fe2R6Ctpz7rD?hzlmWgTs3]=cpA@.3vSuuuiC7-FxkIlVzDO>+g^+z:Ctpz7pc{)BkXR.%m%v7uyhkyZq::h4aWZDKzE[2/usU:kAY(%6BYQK$n<UD&m@JJJp*eokvnf@TC5/-pv%7<^r77}oDl#-(mrqS:ln*@wy/rVss5<MUhz]L#p?0-^DsQL@kY{6)k0sain[Sf?y9O0QCtQkrADVETlOZAxCW<:1mO4Y8C0EoswoQ)Ho!612h++(uEkT&lA^zLBs9Mc1sTXLWyaZVMA3X{SC%rM?jA%Rfr+(>zDVAjzD3A?0DpyCGsAV}Ols+pqq+X-six6U:y<!ipxMwAnC2@]purFX4kwz/nln}q3cp86jDT{MdAa}NCCsj.EloW>Onjlv1v)kf7oKgvVDtu!#mmn[qojq<rtt]xQm]1tFn[{HHvrL*)fg6XCnptV2rb<VWwlQ])D1Y3vx)ixvrvQpAy?){hrYh9WCS{BNv]UxQn&R5*Bx0VPDtvUrBYqWFmpHmRmSSxwniOtpsZ0?glod2EADLqUt75XBo)]h>v@b{#BYHyzh*vJjqZuQ6DpRWEBYpsJw>kV[e[^pdc{H3IqFOgpmKp#DCy8+gbZI{ldQDO9B1gg7CR@J9zcw-ok%^N>BA8C6x!AOkpf&iJC#DzmdTBPPl$X!{p!--jDtuCtfIj(Rq9()exEOlJc3r@Pc]t%FC5ZU>c3Tf2ga^-mxi[+^c#zw2lte.wf)k/Bv<(T(y:*=TcuBrlvSLKVc#zZjjAbduw&%KFcnl]cCSn[)np1PqpbEe<gC.o.xIpovDm@8}icwh8f*6+nqz&JnaZc&UC%ujxjz^?DjAbdjffBhIdjdkEk%m}4CTu7gbQNXPy!t%#dK)LhCtHUek0%JUnPG2(h9JuMiYYeTDm@-kdTbeJl%Si4e[/0Cwkk3?C5.:[d)^AByb/iJzE>txdp2E)BYya>t6s<hwJ%jrA5xB$aUVRqCpu/^uu[1+k{Z?Cs0RuRl1JIlk@}RUdrYYmw{[]Cqcv3/v>@mRDm%htB9yCFssOOyAZi&Mp^m]plp2Tizf/+(kTn1LqFmZJz*jGPl]5pgjW&KmC@6+pCR9VOpi.7sk@}m]k0?g#ls%hxl$P:(i7$-eBYyL6ts90<g:NuxEmMaWeL49DC5?yNgCg7SkS<v7r8vdGr=x&vCuWj4vPlI]zY}CboEKs(rxKnvCtHUbcu.Txzdd-lkQdX2kTYlwk}j)rb%:4)cm82xAA#HWpa[.Gzb8-FC12LAv%{Z/vRdPAy?C20Dpq3]fHv=VsBbf^CyqS1cuBreqBs2}l3DJ@niZN8rBWB]pa[.GzcfFJADTPRjuN{Wm)H)mzcppgCS[6kkZ4czpBPp*vq5}<pCK$qCw?!OgEuz6r+KfWv(X*XwmNOFBYz7WdTjcopfS2$q-YtJpeB?ACUJ6/hHd?sCp[blDqlFzA:@Qak%np}D2T#=crts^kVf%^g*J1zqBs2}l3DJ@niZN8rBWB]pa[.GzcfFJmLmqgcr&+^wHnY<j-K+azb8-DAbwu6k6xvDgHj{BwM7&VocD-uf)u]HpgWr:oGuTbAZUg-q^@E4kZjXYhE?5bffjevl3+[sr5^Dtfg4%zfedX}c3r@@lR736CQLy&r:{bIv{iXBC0!c7swiWGC5Q4%rEde9yKHHLc3r@@j.cJ3C5QzteQx]Ujt*$JffBh<pa[.Gq/#4/gh7#ny^?#7rAh:>wiqtFlm>uts9!y/v)B^iAZ?]{C4t5Kvr:XQjZ&Ldz:X+Ej:w&cx)ITUy&zZ6BAw{gjubd2Bzkl2vQTs?uVQr$By/JIS8EOBvqxN{xm=<Brfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1Ul1CdEzEWl*Vuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt<s7cw}T-On!yHQZ[wNxE}wnIQLBzkl2vQTs?uOI>>Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl4xsI:v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7ZcUKe^qov@2KZB7FYp5uo?^v@2KZB7FYm5u6X+v@2KZB7IpowoIy0v}xhRBzkl2vQTs?uVGN)wn=s0Ds+0%Bzkl2vQTs?uT)+/yH[6.Bzkl2vQTs?uVH3{zc}ygAaL?Dvr({@Bzkl2vQTs?uVH3{z3Wd-x>7{/vrl0!f:U7ax>7{/vrl0!B8kM3wPz?]S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh4S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn9UxjF*yHQZ[wNxE}wnLWe5tIK9A!p2Mrfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)TBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7ZcUKe^qov@2KZB7FYp5uo?^v@2KZB7FYm5u6X+v@2KZB7IsCwP?T9y&sxaVuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z4JZ?x>7{/vrl0!f+yNhx>7{/vrl0!B8kM3wPz?]S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh7S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn9UxjF*yHQZ[wNxE}wnLWe5uOljAV^.&z/]M6x(mNnQc?[vS=R@+yHQZ[wNvtbS=R@+yHQZ[wNvk8Sb#--yHQZ[wVd[9C42n#wN@8*x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwV4}cw)]*#BGGU0v@2KZB7FZ0zE^O(S=R@+yHQZ[wNve6UYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!i1S9ix>7{/vrl0!h4V^fx>7{/vrl0!g7ZEcx>7{/vrl0!hXr0hx>7{/vrl0!g.u<jx>7{/vrl0!A=bA8uOSg^rfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1Ul1CdEzEWl*Vuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z40v=x>7{/vrl0!f+yNhx>7{/vrl0!B8kM3wPz?]S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh7S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn9UxjF*yHQZ[wNxE}wnLWe5uFuwwO2}8vqYQ&zFaM}lSxbDBzkl2vQTs?uP5E}Bzkl2vQTs?uO-m(Bzkl2vQTs?Szm2FwPzQ9B7IU0x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwV4}cw)]*#BGGU0v@2KZB7FZ0zE^O}S=R@+yHQZ[wNve6UYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!i1S9ix>7{/vrl0!h4V^fx>7{/vrl0!g7ZEcx>7{/vrl0!hXr0hx>7{/vrl0!g.u<jx>7{/vrl0!A=bA8uOSg^rfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)TBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7ZuTvqZi@y&+i5lSxbDBzkl2vQTs?uP5E}Bzkl2vQTs?uO-m(Bzkl2vQTs?Szm2FwPzQ9B7IU0x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwV4}cw)]*#BGGU0v@2KZB7FZ0zE^O}S=R@+yHQZ[wNve6UYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!i1S9ix>7{/vrl0!h4V^fx>7{/vrl0!g7ZEcx>7{/vrl0!hXr0hx>7{/vrl0!g.u<jx>7{/vrl0!A=bA8uOSg^rfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)TBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7Zx.Byx5$x(mNnQc?[vS=R@+yHQZ[wNvtbS=R@+yHQZ[wNvk8Sb#--yHQZ[wVd[9C42n#wN@8*x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwV4}cw)]*#BGGU0v@2KZB7FZ0zE^O<S=R@+yHQZ[wNve6UYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!i1S9ix>7{/vrl0!h4V^fx>7{/vrl0!g7ZEcx>7{/vrl0!hXr0hx>7{/vrl0!g.u<jx>7{/vrl0!A=bA8uOSg^rfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1Ul1CdEzEWl*Vuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z3^j:x>7{/vrl0!f+yNhx>7{/vrl0!B8kM3wPz?]S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh7S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn9UxjF*yHQZ[wNxE}wnLWe5t@AGzF<faxm=<Brfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)TBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7ZcUKe^qov@2KZB7FYp5uo?^v@2KZB7FYm5u6X+v@2KZB7IsCwP?T9y&sxaVuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z4JZ?x>7{/vrl0!f+yNhx>7{/vrl0!B8kM3wPz?]S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh7S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn9UxjF*yHQZ[wNxE}wnLWe5t@Dyz*b]kxm=<Brfa53x>7{/vrl0!hv#)gx>7{/vrl0!gz3Hbx>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)TBzkl2vQTs?uOJa@Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYr5uo?^v@2KZB7FYo5uo?^v@2KZB7FYl5uo?^v@2KZB7FYq5uo?^v@2KZB7FYn5u*g&v@2KZB7FZ0zE^P>g7ZcUKe^qov@2KZB7FYp5uo?^v@2KZB7FYm5u6X+v@2KZB7IsCwP?T9y&sxaVuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z4JZ?x>7{/vrl0!f+yNhx>7{/vrl0!B8kM3wPz?]S=R@+yHQZ[wNvzdS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvh7S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn9UxjF*yHQZ[wNxE}wnLWe5ue3qz/]M6x(mNnQc?[vS=R@+yHQZ[wNvtbS=R@+yHQZ[wNvk9Sb#--yHQZ[wVd[9C42n#wN@8*x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwU-yoD2{9fx>7{/vrl0!A=bA85uo?^v@2KZB7FYk2^wz+v@2KZB7FZ1y?WA>A=Rt.Bzkl2vQTs?uPnQ%Bzkl2vQTs?uO@y{Bzkl2vQTs?uOS4&Bzkl2vQTs?uPeK@Bzkl2vQTs?uO&v#Bzkl2vQTs?uVH3{zc]4fP&v8MBzkl2vQTs?uP5E}Bzkl2vQTs?uO-p)Bzkl2vQTs?S6K%qvqYN^wu{q>v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pQ/Q#IBffK#v@2KZB7FZ0zE^O}S=R@+yHQZ[wNvd$UYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!i1S9ix>7{/vrl0!h4V^fx>7{/vrl0!g7pg8x>7{/vrl0!hXr0hx>7{/vrl0!g.D{kx>7{/vrl0!A=bA8uOSg@vSb!5uWl77uVQr$By/JIS8EOBvqxN{xm=<BrnEP!Q?$3XwU-ptv@52SzGYPiBy/HfSa6WQD0+&9CF*B$z!9A^Bzkl2A%F:.z!9A^A:-&@z/2PRy?W:2Bye)6wm.VdA=k!FrbX*Vx>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2BtZatx>Ia3uU<B[x((qcrnEP!Q?$3XwU-ptv@52SzGYPiBy/HfSa6WQD0+&9CF*B$z!9A^Bzkl2A%F:.z!9A^A:-&@z/2PRy?W:2Bye)6wm.VdA=k!FrbX*Vx>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!DV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}oh(*zawo?J%x([DdA(j[[wOc3>y?W:2BtZatx>Ia3uU<B[x((qel1$v>Qc?]p01(2zz!9BRq/(C&x>a8QzGYPiBy/HfSa6WQD0+&9CF*B$z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SpByxo9w2<Y=v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4ejvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}MMx(l5dzddVKQi7riT730TD0+r2BAz8m.(vJ:w]}x@x(dNajGAHpxj#x]y?W:2BuDl@?t!d-zeS@@RC?OBBzkl-x(n99A=+(k.L*{Zwo?KcvrYR?zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2BuDQAx>Ia3uU<B[x((Ftl1$uZlVN9/v}YN]xm=<BrnEP!Q?$3XwU@yFvrui[Sa*c)wPz)7A(a+:z!ac2D0${mS+(V+wNxK[v@3b*T8h==wNxE^zE^W50&*6Jze190zeS@@RCZ&uwn=s=Bzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNajG@<uxj#x]Bzkl2uU<B[x((Fkw].*bjH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^QITZ.jFM+4CS.Zxz->7fz!ac2yh4^iwPCX*y?mj2uU<B[x((eiA+Pf1Bye&#ze18LP&x>G5U%nZwm.SpByxo9w2K9VC4CYowPCU^vSb!5uWl77.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@vlzE^W5T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9k7jz!ac2w].D]B97&dwnb{]S6>uvvpB4:wts0Qzyzn%vr:]eBz<pxvSb!5uUTp%By/HgS+=lUBye&#ze18FT8.]!xMNP$x(dNaiJLX<wO2}8vqYQ&zFaM}lSz[x5U%nZwm.SpByxo9w2K9VC4CYowPCU^vSb!5uWl77.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@yFvrui[T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9k7jz!ac2w].D]B97&dwnb{]S6>uvvpB4:wts0QzAKXhvr:]eBz<pxvSb!5uUTp%By/HgS+=lUBye&#ze18OT8.]!xMNP$x(dNajFt:h01(2zz!9BRq/(C&x>a8QzGYPiBy/HfSa6WQD0+&9CF*B$z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SpByxo9w2<Y=v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4RwvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}MMx(l5dzddVKQi7roT730TD0+r2BAz8m.(vJ:w]}x@x(dNajGAHpxj#x]y?W:2BuDD}vqZi@y&+i5lSz[x5U%nZwm.SpByxo9w2K9VC4CYowPCU^vSb!5uWl77.M4D>wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@yFvrui[T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9k7jz!ac2w].D]B97&dwnb{]S6>uvvpB4:wts0QzAKXhvr:]eBz<pxvSb!5uUTp%By/HgS+=lUBye&#ze18OT8.]!xMNP$x(dNajFt:h01(2zz!9BRq/(C&x>a8QzGYPiBy/HfSa6WQD0+&9CFZv%z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SpByxo9w2<Y=v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4RwvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}MMx(l5dzddVKQi7roT730TD0+r2BAz8m.(vJ:w]}x@x(dNajGAHpxj#x]y?W:2BuDH2Byx5$x(mNnQc?]p01(2zz!9BRqEKDNz/8B!zGYPiBy/HfSa6WQD0+&9CF*B$z!9A^Bzkl2A%eKXz!9A^A:-&@z/2SSy?W:2Bye)6wm.Mox>7}VBzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNac9RA7xj#x]Bzkl2uU<B[x((Fkw].*bjH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^QITZ.c8kr=CS.Zxz->7fz!ac2yh4^iwPCX*y?mj2uU<B[x((kkA+Pf1Bye&#ze18OP&x>G5U%nZwm.SovqYQ]zk.e^C4CYowPCU^vSb!5uWl77.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z3l>Px(dNauU%Z(wU-ptv@5b!x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18rUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!vV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(lQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2BtZatx>Ia3uU<B[x((FnqGV>{x(mNnQc?]p01(2zz!9BRq/(C&x>a8QzGYPiBy/HfSa6WQD0+&9CF*B$z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SpByxo9w2<Y=v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4RwvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}MMx(l5dzddVKQi7roT730TD0+r2BAz8m.(vJ:w]}x@x(dNajGAHpxj#x]y?W:2BuDl@?t!d-zeS@@RC?OBBzkl-x(n99A=+(k.L*{Zwo?KcvrYR?zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2BuDQAx>Ia3uU<B[x((Fnq/3w@x(mNnQc?]p01(2zz!9BRq/(C&x>a8QzGYPiBy/HfSa6WQD0+&9CFZv%z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SpByxo9w2<Y=v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4RwvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}MMx(l5dzddVKQi7roT730TD0+r2BAz8m.(vJ:w]}x@x(dNajGAHpxj#x]y?W:2BuDl@?t!d-zeS@@RC?OBBzkl-x(n99A=+(k.L*{Zwo?KcvrYO*zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdLze0(IQITB:jFD}ojGz}fwo?J%x([DdA(j[[wOc3>y?W:2BuDQAx>Ia3uU<B[x((FplVN9/v}YN]xm=<BrnEP!Q?$3XwU@yFvrui[Sa*c)wPz)7A(a+:z!ac2D0${mS+(V+wNxK[v@3b*T8h==wNxE^zE^W50&*6Jze190zeS@@RCZ&uwn=s=Bzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNajG@<uxj#x]Bzkl2uU<B[x((Fkw].*bjH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^QITZ.jFM+4CS.Zxz->7fz!ac2yh4^iwPCX*y?mj2uU<B[x((FrA+Pf1Bye&#ze18OP&x>G5U%nZwm.SpByxo9w2K9VC4CYowPCU^vSb!5uWl77.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@vlzE^W5T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9k7jz!ac2w].D]B97&dwnb{]S6>uvvpB4:wts0QzAKXhvr:]eBz<pxvSb!5uUTp%By/HgS+=lUBye&#ze18OT8.]!xMNP$x(dNajGiKkBy/GfvrcdnP)j/:Z[D4#1s*oXz/PY6BonpFB.LV5T-FO)A=VIzv{-XRByz4/v}YB<vfcAe2",
		["\v•  \rAggresive"] = "IksW7x(4sZB97&hB9RUkuT^O*vwX9QxK#3?0&xyGBzbPkRFZr:vqX00wmoN>T1VB+f/6}cgDErJT72TZvp9I.zF0P}*f[bVf*wu4k}uIEDV-sJyDblyBVAxApiYqTDm{:ah/hz}mo8SOuoZOsd}r-^C5?Z:q:JG6ctE:7Awh!/uoG-3x)sMuDU^Uoyh223uohRkEkT&lA^zLBz6&NLtrk85i5>O$mR0/CnM6eBA7j?upaf?4v}4lgq9mMjmSZUeAbxCZpi*+Ix>gHsAzoRNDm@L#hH3S!pKbAHq.?/euoG-3x)sMuDU^Uoyh223uohRkEkT&lA^zLBz6&NLtpU1*dqQzSc#z+9mSzuZhyq-[dl.D<z*cLAAb6c4csg1twnDVLph1V]y<6UxuoIH^CQLdTeLe&Ln{0Kxohl)HD1gqty/9q?i7w0Iz/xMgm]1tFn[?*wmSzd4vNj43e*+($t$)k4c#z+9mSzoZnlf!2rY>LAlnQ-Cr+r*CCX/iigJ).okWEu2gJcirw?(IECUH4HwoQ)ZBXbLvf<v}fm]jB?BYSxrh+3?djt/GHvj%o2h+wfVDlB$Rc$du^xFh.vl##^5d}Hg*lv0/kbZp.Oph<fTjX4LSp!q@&DpqdefNdXysV}6OizA!7k5>TLe*$NGsva@7n)MTqDos#1dlI2>k}uH[t%QIzrW-n:p<s]Ko/bmvDpH!Rh*5hrh-BU[k6q3(A6=xxCxE?GeQ6#CEk(y&sY3I(mQ[UCC0FDiErWeAhE?5cv>-jPfi}pgCQNA7s:z-Cfkt!^w(zl0l$/7(Ctrx>t6s<^z+@/ABv{ahePs/SC6WpEtsiNQn[ysvA9bwGlS2aSq^%k)q:L+wAX{cQvO?q]k1PfsBYSxrh-Sj0DNi(igi=L{bSNn3C5P=8i^1CqB0=9cnHlitmp5zpCYWaYpKjf)v<(dsDS<3+qzg)Nq^%(wsAY9}uo&Zqh=9F0cnvq)BYo!ur6-3UbR@wdy^Y>1k6/aHk{*O@BWw2An)MToEj[isfj)j0lv9AFxHliywKorCj-1a+D1wrEDsX/&dn<.Ov)1{.e?Z^Xc%*48C%udRr6-3hw?=R$wHnTFwIDa)qaTA7ohWn)xh9tfB7[xEwHYxqCXQo2k6*^sb}%KEd>h&/r+s#Oln}z3ttX1tzZXEoxLQ1Zo(sJKC5PM5rcR4Yq7+ssA+M+Amp5zvCQN.:xg$(NCx#.#ohwMaoH:ndvrMlNr^l64hG72&zaP1?EkT&lA^zLBz6&NLtrNdIy+WW(uoJTSwmw?cz8cxYv]W?AnoO9UkQeQaCtRr}AzH7olRqh<A5f$7gJl#0nKCrYgK05FbUQ^6yEYW]q:2yZCwQFaA-j}^aW*SBupuL)z9ovDkxFwklQD9my+*fhrc7oDpG7[gk@{OAkZC7wx(e5?C6lbHjYjJ}C$p!otx-?=yDboMe(M82zAS4{l##K0C}-@Bv]dtlgd$!qh+3}/hfqFJqHgS4szh>#i:DR?iXqWzDm}f<zfF-#ll]A2DV7q^n>r+}C0E/Qt0+eqs-ulvm{x8wmp64MCQVpcbXwhKqdz}syIU+Hqb?Q3BX(TxbT:sit@N7vqZBbwtpRfHqBj/syc)h0m)IxiqZBbwtpRfHBYJ9EdND6:lr^w%hDJ:zfE[FglQ&LDkx/)NaU[gonL-Gmkw+c<BYyK<tx?LAmSH^Bp?zBGD1wrEDsX/<pF$HBC2iv5c#0MMn[HIlC}83PkXCsdC@*dBd<lV<pD{0LC2I&[hfz]lB0=9cnHlitmp5zpCYs)wyc<<pn)MToEox9+pB^OzBX^AHryh0]AccqvsX.aFfFbX9qEgU)p<c>cx(+$2ni{0rC4bwBCu)BaiwtbeC5}{UktTQVfFT}WCtzZ8k147IDS9*Gc3AadAWUTAfIlpApJ!#UoiKUvnPNmyp^m]tC{WPSvodI.aV$3vqcEgFpiYilDpqdwhfZMyC4sPgtx.-CnkSL{CtrvgsB8bqtyxBUz:^JDAWUTsw<F[9bZqHiDOoL.y+N1#jZ{YphfA?PoNe9Lp^xtrq:rPClS$*VCwYM+ksfWiy+*fhrc7oDr-7T#CwQFah8eYhiyn0vktTQ?zcq3+lm%V%gf4yuA-)Nac#7IXAAMdADsIwku3ZTfbUSzTd<lV<r.2[lCwYM:d0/Amrx%O:uq&C0AWUVUC%tv@k0.k4AWt{8p//51w[@?^Cw/Yrc3Q?xl$wOiyfK$&aVR?{lv9A-gc)i$oiuG-iyc$qiXqWzDm}3Fqf+xciX<3EwHPJYz7X+alv0/]iD)kvsV{{[gd0Bnkuycmk#Pa9t6A+LgD[cKyIU+GrxJPLCQK$fC%KFyco#(ghFE2LpiZ.bCwZ>?cu&oNsupUie?gsBm)PWVDpqdwhfZMyBr>DIsAV0lAAMdADsX*Kv%7=$s$1O}g<@>Tdp1zFlpTKvd0!r*s2CjKolqC9wIvs{r4Snufl.p%B1*16t0$b?AXqYok@{OAkZC7wx(e5?C4Smazyvk/CwYM+fHP$=lT8(eqDn0*v%@IQCS]+DEl*a-C}KnWsY5EJwIFjnBX:R(rc&aOkTnjmktKQjDtvsWk@{OAkZC7wx(e5?C5pI=B.h^VC$p!otx-?!msxw$oJMTggeq{uy:qH@B3.Gcw?=R#yIU+Hqb?Q3BX+Rrk0ZX}w?=R$w]YZ}AcL5)CS[6kflRwLfD>9^rW}W7AAMdADsX*Kv%7N}kp]iFyIU+Hqb?Q3BX(%Ngd3q5y+*fhrc7oDr.b2[DsHkqw(Aa/v<#Q#Dmp^sc$aCVC5*RxfM}Csqc!G7mrQtcAAMdADsX*Kv%7:1d>=fsDPVU1j#V+ErATxgjA%N}q8SU.h*WYkkux)3luLW[l3vlJqc!GVf(*=Dp=8xaCwQFTjWZ$Ohg6S)cs5/4DtvsLfLCC<s3H^RhBx/SyIU+Hqb?Q3BX+}Gtr$q4co#(ghFE2LpiH!Cq:12zd%TV.t3DhCC566pi4!coCwYM+fHP$=lWpw1xjB+YkR+#oln}wpzz=Jei8U5*oit>JAYNGzk@{OAkZC7wx(e5?C0WDKn{+F8fIj(LqfChWoiKUvmP<W/BW]UrDpqdwhfZMyBr>DweM31ADtvsLC2qjWkxP!loc=[VbWAuPwM6)eCuVNEb#N6rDUL()fgOoNwM6)eCuVNEc3rm2odAm!m)ZAUvk.g:l[*briyum=B3B>Ad<lV<pF1t+C%udXgiDOVlr!W.c}nkyd]o?jlv0b?byi]Qi8rBUc3AadAWUTtfIk}CBA]u2p^wVrlu$RopB^OzBX+jBdT1:1aVjyxyi7.Cp!q@&DpqdefNdNXyhc6]ha?d#pjlnoCtx.jgiDxvk2<{}jAby^zcoQ%l[*hXxhS4ZC2iv5c#0-Rn>qlylV#{SgiW1*of1XtjA+^>dNc-{x!Rp*u3x7OgD[hXbZSD/ul%+>C5/0BBUDBbizT/-gd$!qh+w6TCtHI6iE8@)CWTS}w*6oZnkSL{CtrxKuv24Ds2CjKolK&ChcUnTC$p!otx-?^Eop!scr>)%vq!OiC5/0BzdV76A3PV(h*Wi3A+)AMk%nWyi5L?%zCks9ktTQ>wM7&VqBsRmB:4Z^B3A0qyIU+Hqb?Q3BYIu}bZj9daVg#^l]^OVdNc-{CwQGasWB.?whmd^kxo[IAWUVTC5ZUZu3Z1ev{Kz6y:qX#pB^OzBYI1cdr/U)AWVlAwk$(}r9&GPC5/0CgKhh^k%vN}n]=k4peC1uf>LhInoX#pn*OZgtsr0/c#8%(DlCpmup5%Ny+!p5wLlcKaVR?{k@{OAkZC7so&lg2s2@96D1wA.CwO%hA6!?{z-J1%jxT*<kR+UPC%tv@k0-9]pfI<qv(3qnDtvsLBYyK<tx?LAmTmoXeHA-efe^JYCtry4dr/Vsr3(/=lS=x[t}NQoydyMXxNi9Ns2CjKolqB>eM^fxC5ZUZu3Z6pA:%k(c0zZvrY2kmCpu/Ebsj)<pagASuro1edna+dDsX^muq@I1cnfNXj--qBB6p%!C5/iZq9^k{co#(ghFE2LpiHn0sz/JwErPM(B1*16t0(HXeMbO]DsIwDgi+#}uvta8kZs#9AAMdADsX*Kv%7N1sx6PTq:rPClQavklv9A-jWzaXco#(ghFE2LpiHFWr=@0$jB6E{t3DhCCTW48zCjbWl]4IVdqQn1bY=p8c$Uh2DtvsLC2qjWkxP:]vlM$cp?zBGD1I7NlVvozy<nc5DOoL.y+N2Cg/=8qC5ZUZu3Z6pA:%k/ElPqIDtvsLC2qjWkxP!uqzHN+yIU+Hqb?Q3BYI3?DWogcg?GV{dQ%]Kp<KMHk}3d*g<i[uh.Yz{sY5EJgEVEuC5ZUZu3Z6pA:%k>djW5%np9ECCS[5(rAigylP/P/peJ]]j#W*KC%tv>gd3aKq9/wBsY5EJwIFjnBX<]0dTb-jpcz00d(zW1aTQFUlv9A-gb9w*e]=hbjz52Dz9ovDkxFwklQD9my+*fhrc7oDpG7[gk@{OAkZC7wx(e5?C6lbHjYjJ}C$p!otx-?=yDboMe(M82zAS4{l##K0C}-@Bv]dtlgd$!qh+3}/hfqFJqHgS4szh>#i:DR?iXqWzDm}f<zfF-#ll]A2DV7q^x>H{LC0E/Qt0+eqs-ulvm{x8wmp64MCQVpcbXwhKqdz}syIU+Hqb?Q3BX(TxbT:sit@N7vqZBbwtpRfHq-l*ZC6m*>g=/&6p:NVozEMM(CtJP}kZcB2iEKkjheL<faZ[>ol[/)kzbKW^C2iv5c#0JLn>gf@Cu]SwkZjX/pgm)ck$C%ty9N$eC%tv>gd3aKmql%wd<lV<pF$g]CwQFTjWZ$QB.1xRc3AadAWUTvfIujxoM$ztn)K.kwHYP8D3zg(CQNA7t5kEht1S%ofhV4Nul%+>C5/0BAwf%-s5iN2bq7=$dNc-{xMXM6uuYf}aU[gpwIDtofEf{.DlErahfR>(DR5A#sX.aFfFb[hq^%k)q:L+wAX{d1f?Ue-pB^OzBX)o)jWKEgy+*fhrc7o5DtLAbCtJP.iykU@rwnUYh*Wi3A+)AMk@{OAkZC7wx(e5%h=.wLj#W*wC5?yMa:eopuo&Z6bQ2^7pB^OzBX+UCzD5h-zxTo@qcEgFpiYiQCwY#3rcJgZpcz00d)WS*z7X$3CQM)3d0X3]wlzlByIU+Hqb?Q3BYIu}bZj9daVg#^l]^OVdNc-{CwQGasWB.?whmd^kxo[IAWUVTC5ZUZu3Z1ev{Kz6y:qX#pB^OzBYI1cdr/U)AWVlAwk$/]r9&GPC5/0CgKhh^k%vN}n]=k4peC1uf>LhInoX#pn*OZgtsr0/c#8%(DlCpmup5%Ny+!p5wLlcKaVR?{k@{OAkZC7so&lg2s2@96D1wA.CwO%hA6!?{z-J1%jxT*<kR+UPC%tv@k0-9]pfI<qv(3qnDtvsLBYyK<tx?LAmTmoXeHA-efe^JYCtry4dr/Vsr3(/=lSCZZt}NQoydyMXxNi9Ns2CjKolqB>eM^fxC5ZUZu3Z6pA:%k(c0zZvrY2kmCpu/Ebsj)<pagASuro1edna+dDsX=]fh%JDcnfNXj--qBB6p%!C5/iwo*H/(co#(ghFE2LpiHn0sz/JwErPM(B1*16t0(HXeMbO]DsIwDgi+#}uvta8kZs#9AAMdADsX*Kv%7N1sx6PTq:rPClQavklv9A-jWzaXco#(ghFE2LpiHFWr=@0$jB6E{t3DhCCTW48zCjbWl]4IVdqQn1bY=p8c$Uh2DtvsLC2qjWkxP:]vlM$cp?zBGD1I7NlU[FRd%KlpDOoL.y+N2Cg/=8qC5ZUZu3Z6pA:%k/ElPqIDtvsLC2qjWkxP!uqzHN+yIU+Hqb?Q3BYI3?DWogcg?GV{dQ%]Kp<KMHk}3d*g<i[uh.Yz{sY5EJgaEY7C5ZUZu3Z6pA:%k>djW5%np9ECCS[5(rAigylP/P/peJ]]j#W*KC%tv>gd3aKq9/wBsY5EJwIFjnBX<]0dTb-jpcz00d(zW1aTQFUlv9A-gb9xYkuy6>dMfTXDtvsLC2qjWkxP+2xiNU.eHA-efe^JYCtrs8kVo*zkR4aJqcEgFpiHzjr5=HeuuZoIB1*16t0)M?x>H{LC0E/Qt0+eqs-c9soe]*}k$+r[C5/SHzB3rnco#(ghFE2LpiF@Hqa=gNc[]vFv]dtlgd$!qh+3}?hfzz[sB9zxs2CjKolqB>aUuM3lv9A-giMI]B3B!zwLjppfEf{.DsZ23fN3.KdKw1Kk6q3(A6=xxCxD.edTb=tr3(/=DsGi:tspG1lt[.#m%Vs!v>{CabZTxaul%+>C5/0Bz7[NLb$i2-ErX24c$D7YydyMXAcMaxCWkOVs2@96BWOVjCtx.jgiDw<rABxYsX.aFfFdATqEgU)p<c>cx(C+0y=Lgkz:c<1k}uH@hBqXlh6^z{zbanJbZSY!C2x$<uq+8QC2iv5c#0VPnMn+!ydoB2gKgDmp^wYpCV[A$pB^OzBX(T7jWZ$Ht@N6MA-1Yrp!(veCwQFTjWZ$Qn[?jkv(44ID1I7NlU[FIolTeZaU[gpCvS<6DtvsLC2qjWkt#(BgdDE:DqMW?h+v16CS[6kflRwLfD&.yeHA-efe^JYCuD>9dr[3nDOoL.y+N2QEox(wCsr=2n{s5YaU[gookwAAeL*mcC$p!otx-?!msxw$nHWR.zcoQ%l[*bSvS#VwsZ#X8urFX4kw:}llv9A-giMI]B3B!Fq8oFwzcn2tf>J*llu$4Bp^xkws:0}me*$l=rAzz9s:1*lybf%LsY5EJv%}&)DuB3HoM%n.aU[gvm[$HSzAS1*DsQL^k2$S?q.rfkc#7L-kuycmk@}RUc3J9Xs12!nyBI!#z:c&uCQM=:wi?RUtu#K#iyc$rDtvsLk{Z8nsB8bJl0=&reHA-efeum0C%tv>gd3m$dk(x!e(MZQD3Bl/Cqqo-j:67ClmEgAs3Y2oqZLmyCtzZ8k0<Nhy+*ckjvim%c[4Mgk@{OAkZC7wx(e5?CYk9QzEMM(CtHUbeQ7FMdQ)c.k$CWnmp64MCQVpcbXwSgB%RrKsY5EJwIFjnBYx.>d0FYGEpEEIt}d6=m[lr5DpqdwhfZMyBr(fzfG}c?eP@D]CwYM+fHP$=l]5}ae).mriXqWzDm}f<zfF-#xdl@2c]3c]zAS4{l##K0ts6]trE5[2ErEw<k4!hIk%NXXe{qkqqc!GVf(*=DpCb:GDsZ2ukVf%lpEmx]yIVd1iXqWzDm}f<zfF-#zcZg+w*6oZnkSL{CtrxKErPN5sa9E(pim}3bU6b3lm%V#f*Zh4y+*fhrc7oDpFb4Vk}t=zf*Zd$AX{d1f&PVFj#W*wC5?yMa.SYkdRi^ysY5EJwIFjnBX^AIeKB=0y+*fhrc7oDp&oe^lv9A-giMI]B3B!FnhCQsv{H{6q^?d=dr!Qmdk%Kvvj0*OA-LaMC5ZUZu3XmQEjYRZsY5EJwIFjnBYo!ufl{9njBqrph^GA-s-V})CUH}ghH4zADP=Tss2@96BWP7)C5ZUZu3Z6pA:%k*g*qCNzcoQ%l[*bGDWl?Zt%pP3yIU:WxEklzDmAxfyJ%XVdPeGMdMfTXDtvsLC2qjWkxP+2xiNU.eHA-efe^JYCtrs8kVo*zkR4aJqcEgFpiHzjr5=HeuuZoIB1*16t0)M?x>H{LC0E/Qt0+eqs-c9soe]*}k$+r[C5/SHzB3rnco#(ghFE2LpiF@Hqa=gNc[]vFv]dtlgd$!qh+3}?hfzz[sB9zxs2CjKolqB>aUuM3lv9A-giMI]B3B!zwLjppfEf{.DsZ23fN3.KdKw1Kk6q3(A6=xxCxD.edTb=tr3(/=DsGi:tspG1lt[.#m%Vs!v>{CabZTxaul%+>C5/0Bz7[NLb$i2-ErX24c$D7YydyMXAcMaxCWkOVs2@96BWOVjCtx.jgiDw<rABxYsX.aFfFdATqEgU)p<c>cx(C+0y=Lgkz:c<1k}uH@hBqXlh6^z{zbanJbZSY!C2x$<uq+8QC2iv5c#0VPnMn+!ydoB2gKgDmp^wYpCV[A$pB^OzBX(T7jWZ$Ht@N6MA-1Yrp!(veCwQFTjWZ$Qn[?jkv(44ID1I7NlU[FIolTeZaU[gpCvS<6DtvsLC2qjWkt#(BgdDE:DqMW?h+v16CS[6kflRwLfD&.yeHA-efe^JYCuD>9dr[3nDOoL.y+N2QEox(wCsr=2n{s5YaU[gookwAAeL*mcC$p!otx-?!msxw$nHWR.zcoQ%l[*bSvS#VwsZ#X8urFX4kw:}llv9A-giMI]B3B!Fq8oFwzcn2tf>J*llu$4Bp^xkws:0}me*$l=rAzz9s:1*lybf%LsY5EJv%}&)DuB3HoM%n.aU[gvm[$HSzAS1*DsQL^k2$S?q.rfkc#7L-kuycmk@}RUc3J9Xs12!nyBI!#z:c&uCQM=:wi?RUtu#K#iyc$rDtvsLk{Z8nsB8bJl0=&reHA-efeum0C%tv>gd3m$dk(x!e(MZQD3Bl/Cqqo-j:67ClmEgAs3Y2oqZLmyCtzZ8k0<Nhy+*ckjvim%c[4Mgk@{OAkZC7wx(e5?CYk9QzEMM(CtHUbeQ7FMdQ)c.k$CWnmp64MCQVpcbXwSgB%RrKsY5EJwIFjnBYx.>d0FYGEpEEIt}d6=m[lr5DpqdwhfZMyBr(fzfG}c?eP@D]CwYM+fHP$=l]5}ae).mriXqWzDm}f<zfF-#xdl@2c]3c]zAS4{l##K0ts6]trE5[2ErEw<k4!hIk%NXXe{qkqqc!GVf(*=DpCb:GDsZ2ukVf%lpEmx]yIVd1iXqWzDm}f<zfF-#zcZg+w*6oZnkSL{CtrxKErPN5sa9E(pim}3bU6b3lm%V#f*Zh4y+*fhrc7oDpFb4Vk}t=zf*Zd$AX{d1f&PVFj#W*wC5?yMa.SYkdRi^ysY5EJwIFjnBX^AIeKB=0y+*fhrc7oDp&oe^lv9A-giMI]B3B!FnhCQsv{H{6q^?d=dr!Qmdk%Kvvj0*OA-LaMC5ZUZu3XmQEjYRZsY5EJwIFjnBYo!ufl{9njBqrph^GA-s-V})CUH}ghH4zADP=Tss2@96BWP7)C5ZUZu3Z6pA:%k*g*qCNzcoQ%l[*bGDWl?Zt%pP3yIU:WxMlmrkxFwklQD9my+*fhrc7oDpG7[gk@{OAkZC7wx(e5?C6lbHjYjJ}C$p!otx-?=yDboMe(M82zAS4{l##K0C}-@Bv]dtlgd$!qh+3}/hfqFJqHgS4szh>#i:DR?iXqWzDm}f<zfF-#ll]A2DV7q^x>H{LC0E/Qt0+eqs-ulvm{x8wmp64MCQVpcbXwhKqdz}syIU+Hqb?Q3BX(TxbT:sit@N7vqZBbwtpRfHq-l*ZC6m*>g=/&6p:NVozEMM(CtJP}kZcB2iEKkjheL<faZ[>ol[/)kzbKW^C2iv5c#0JLn>gf@Cu]SwkZjX/pgm)ck$C%ty9N$eC%tv>gd3aKmql%wd<lV<pF$g]CwQFTjWZ$QB.1xRc3AadAWUTvfIujxoM$ztn)K.kwHYP8D3zg(CQNA7t5kEht1S%ofhV4Nul%+>C5/0BAwf%-s5iN2bq7=$dNc-{xMXM6uuYf}aU[gpwIDtofEf{.DlErahfR>(DR5A#sX.aFfFb[hq^%k)q:L+wAX{d1f?Ue-pB^OzBX)o)jWKEgy+*fhrc7o5DtLAbCtJP.iykU@rwnUYh*Wi3A+)AMk@{OAkZC7wx(e5%h=.wLj#W*wC5?yMa:eopuo&Z6bQ2^7pB^OzBX+UCzD5h-zxTo@qcEgFpiYiQCwY#3rcJgZpcz00d)WS*z7X$3CQM)3d0X3]wlzlByIU+Hqb?Q3BYIu}bZj9daVg#^l]^OVdNc-{CwQGasWB.?whmd^kxo[IAWUVTC5ZUZu3Z1ev{Kz6y:qX#pB^OzBYI1cdr/U)AWVlAwk$/]r9&GPC5/0CgKhh^k%vN}n]=k4peC1uf>LhInoX#pn*OZgtsr0/c#8%(DlCpmup5%Ny+!p5wLlcKaVR?{k@{OAkZC7so&lg2s2@96D1wA.CwO%hA6!?{z-J1%jxT*<kR+UPC%tv@k0-9]pfI<qv(3qnDtvsLBYyK<tx?LAmTmoXeHA-efe^JYCtry4dr/Vsr3(/=lSCZZt}NQoydyMXxNi9Ns2CjKolqB>eM^fxC5ZUZu3Z6pA:%k(c0zZvrY2kmCpu/Ebsj)<pagASuro1edna+dDsX=]fh%JDcnfNXj--qBB6p%!C5/iwo*H/(co#(ghFE2LpiHn0sz/JwErPM(B1*16t0(HXeMbO]DsIwDgi+#}uvta8kZs#9AAMdADsX*Kv%7N1sx6PTq:rPClQavklv9A-jWzaXco#(ghFE2LpiHFWr=@0$jB6E{t3DhCCTW48zCjbWl]4IVdqQn1bY=p8c$Uh2DtvsLC2qjWkxP:]vlM$cp?zBGD1I7NlU[FRd%KlpDOoL.y+N2Cg/=8qC5ZUZu3Z6pA:%k/ElPqIDtvsLC2qjWkxP!uqzHN+yIU+Hqb?Q3BYI3?DWogcg?GV{dQ%]Kp<KMHk}3d*g<i[uh.Yz{sY5EJgaEY7C5ZUZu3Z6pA:%k>djW5%np9ECCS[5(rAigylP/P/peJ]]j#W*KC%tv>gd3aKq9/wBsY5EJwIFjnBX<]0dTb-jpcz00d(zW1aTQFUlv9A-gb9A1ByxFGt$)k4c#zZ%p:QAJm@y7irZH%{gd$!qh+3}^g=w=*q*H(ss2CjKolqB)r.$$mCS[6kflRwLfD>7Pv])h:AAMdADsX*Kv%7Q=g^afKyIU+Hqb?Q3BX:u0a:NYNc}Nocr6&SXm)PWVDpqdwhfZMyBr>NvyD<K%A-a}(lv9A-giMI]B3B!zhan/SiXqWzDm}f<zfF-#wKwd=xjB+YkR+#oln}wpAw.(fwiAq6vRE&DzEMM(CtHR7hF2P-CvsG}mRBn@k6/aHk@}Q&c3JSVof1Xtc3zR0z:c)8C5*.-a:m^apcz00ePke#d)mYGlv0b?byi]Qi6{O7e)PSBo?[IgCQN8$vqd6hnILGuktTQTh!K*bCtx.jgiDwBkq4d%sX.aFfFdJ!rXO@2t0$4{w&B{fgjqc9AAMc=DpzvFz*iWpsTXLWzdDE!zcoQ%l[*hUy/a[9A=1YXc3AadAWUTxfIk}CBA]u2p^wX{s:-kLA-L7ACuWD}El}<fydJLAd<lV<p&nixC%udXgiDVmh-AdhmRjP8dNc-{x(XtPgi+#wDOoL.y+X}af*/FuDpp[KdPQX7aV$3vqcEgFpiYilDpqdwhfZMyC4sPgtx.-CnkSL{CtrvgsB8bqtyxBUz:^JDAWUTsw<F[9bZqHiDOoL.y+N1#jZ{YphfA?PoNe9Lp^xtrq:rPBfhS@=ls@.rgiL]roiKUvmP}J(kuycmk%na&j:g:Cpcz00d(Z:Sdp1zFlt{BjqG>[!aU[gvm[$HSzAS1*DsX=]dPGLmA-)Nac#7IXAAMdADsIwkdNM{gz.ulfd<lV<r-7T#CwQF?dT16uv)rq9d]Pt?q^{[cBYzyWb%((gnm$<Kc@}<xpiYAoC0E&)dPwxvjW10:CTU}+mp64MfEwncn{U56iwt+<q:rPCiXau1Dn^0hvPkrLh9DjQABZ+Fk4!hIf?iD!o)o(>C@f+fh*WYkkux)3luLWUnoO#Qqc!GVf(*=Drv7/%CS{Bijv7xgssVW2yAVeDi4!coCwYM+fHP$=lVK>{qftGSmp64MCQVpcbZK32kTnjdoGuTbAZUg-r4Snufl.p%B1*16t0$b<c#}Bxk@{OAkZC7wx(e5?CYko5pdO8dC5ZUZu3Z6pA:%k/qC]XAiXqWzDm}f<zfF:0Ei}ovicod.r-7T#CwQFah83w7BXc)Furo1edna+dxlXGjfm1^4lqRYiga2$1i4!coCwYM+fHP$=lV>7$gG^?6kR+#oln}wqfNue]p^diiElRWFfhS@=ls&o2kZ2yFoiKUvmP<HZl#:!TCXOEFt%{v(tszENqA#:TnkSL{Ctrs3vn]isq^KV=j--qBB6p}OfLLffp<b8VoiKUvmP<:?BT?2JC0E/Qt0+eqs$>m>uqJ*#h^gCJDpIamx*N7#nm>!bwILMOr.2[lCwYM-kVPaapBQH9j--qBB6p}nCUH1}bZ0c>fERi>xhqMMk1PfsBYIW1d0Xv5djxHNf/R%di4!coCwYM+fHP$=lW7j#dLKhmdNc-{C70I1kZb$FoiVN/br6WWq*IU)zzAXxluUQHoiKUvmP<K:hEQ]gDpqdwhfZMyBr>K2p^cQUj#W*wC5?yMa.Mahs7DF]sY5EJwIFjnBX(%jjWKEgy+*fhrc7oDpBo*1DsX=UnL@5Ulon<Kk$CWnmp64MCQVpcbX.pmkqvt4qAvGrDtvsLC2qjWkxP^Wmi$kXeHA-efe^JYCtrr)lOJj!v]dtlgd$!qh+3}&hfzD2jWTy4x/QxPvPjW#p^O5rwLDiHvo4IvxEXl<DnW(Ki.y$ICu)Baiwta)C0Zy>ktbHfA-(o-CwQFTjWZ$Qz!8=%j-1a+D1wrEDsX/<lr2]%t{jC!peAiXc$D7Yx^N%]f)Llkp^wULxd#C(pB^OzBX:ROe{zenpcz00eQhelfNV(6l[*c6h*n4MEk(y&sY3I(mQ/OuCQM)3d0X3]wkEF!sX.aFfFbObqe4$fzbKW^C2iv5c#0YQn[HIlC}83PkXKh3Ek=s&rYhmFtspG1lt[.@noW&WaU[gpzz%7>kw+c<BYSxrhZ&#ww&B#+ktTQVA=<q@CS[6kflRwLf&-3AlU5SimospPr=@0$jB6E{t3DhCCTU}+mp64MCQVpewk$G>Cq1kjqcEgFpiRa*DlBRtEn:M)mnXkGc#0Kgk$k/sCS[6kflRwLfD&.BvNh$hB-hd>C}83PkZE0ukTng1q6OU0w>avbC0E/Qt0+eqs$$p!s3Y2ojYlF!CwQFTjWZ$Oi9QOQt}d6=z!h^zCtx.jgiDR/papy8j-R@%wIup$rAzz9s:1*lybf%LsY5EJv%}&plRQN0e{y8waU[gvq8oFwzcpf{C0Fi2ksfSCq=m^qvJ^QKrA9]-lu$jPxhZrerX5w?CUqm:kR(>0r5!LOj:fUCmp7peuro0rcmQ]CDsX/>fNvqekTnjdd{kh+hZ7v]r5^c2j:xOrwh5l(xi{0vm<y@bCu]Sxg<zhyDP=Tss2@96BWOt.C5ZUZu3Z6pA:%k(c0zZwk6/aHk}3FId)VslaX2A<e(M82zAS4{l##K0AXIi8BXl%Guro1edna+dDsZ2ukVfTpiB)qNm0SrxeP@D]CwYM+fHP$=l]60nAY=@WiXqWzDm}f<zfF:1A4THMnkgKRAAMdADsX*Kv%7NBqA^xceHA-efe^JYCtrvgcpfZLBA8C7q8oFwzcn2tfEzc?nQr*is2CjKolqB(CYNQMDlCpnp&Z22cr9@7e(M82zAS4{l##K0BUEL^sY/&jgd$!qh+3$8Dpqdpk0?L-kx6EMq6OU0wJU30C0E/Qt0+eqs./=XAv>dmy9N$el[/(<mn(uEkR4aJqcEgFpiHR=r5=HeuuZoIB1*16t0)D!x>H{LC0E/Qt0+eqs-MxxdRy8KkR+#oln}wqfNue]p^eIJt6Iorm{eV5lu$jPw(A2Eg9}6zm[$HSzAR#8rWgBpdr/U)B1*16t0(Iso/b(@BYIW1d0Z5IpGzZ7nNTz$r:4g9C$q)6d0/CVi8rHke(M82zAS4{l##K0Cq9.XfHy4mktTQ*Eox(wCtrxQtxUAth*Gx@y?lB*nP[e?mKh2Dgb7T^he4j#h*Wi3A+)AMxe+9PicGpAqc!GVf(*=Dp?g?4lv9A-giMI]B3B!yePu55iXqWzDm}f<zfF-#C{MxLqA#:TnkSL{Ctrs0iz&vEs$TLVo!e4/q.o^]C5ZUZu3Z6pA:%k*CvsSxfEe7)q:12zd%TV.t3DhCC64g)k@pepCwYM+fHP$=lVM^8Cvt&yj#W*wC5?yMa.T$#hG9+VrYkwLaVSn5CS{a*s.y8Ys8ZL/Aw]!1zEMM(CtJP}kZcB2iEKkjheL<faZ[>ol[/)kzbKW^C2iv5c#0JMw[bByCu]SwkZjX/pgm)ck$C%ty9N$eC%tv>gd3aKmql%wd<lV<pF%zeCwQFTjWZ$QB.1xRc3AadAWUTvgDw=brcJmBn)K.kwHYP8D3zg(CQNA7t5kEht1S%ofhV4Nul%+>C5/0BAwo{WfJ8Q#t5UZidNc-{xMWclflZhxaU[gpwPGm/fEf{.DlErahfR>(DR5A#sX.aFfFb[iq^%k)q:L+wAX{cRnKESApB^OzBX)p0fg6#2y+*fhrc7o5hCkuoC5ZUWuuZKsAxXLhgd$!qh+3$8C5ZUZu3Z6pA:{ZIaVK)[kR+#oln}wpdTjVArWoLBhEYp7dNc-{w*5:9xf{]Wy+*fhrc7oDr.b2[DnFk$rcIa*aU[guc0zZvrv@Gml]6a6x)q*2DOoL.y+N20ibqkACtJPIt#T#QfJJvqc$$!/pHXGKC{UgEt6B*^pcz00d]n0Emp64MBYx.UDOw95iyw6wktTQhiXqWzDm}c5bx!8WdoH!hsX.aFfE{7kCS]+DErwH[vj#!ABU$swh-0c!l[*cigd1oMibHn@C1<xezcpo]CS[6mf!>sfm]:+IsZ-!6AAMdADnvufpiXf$pgnoBc0zZvrY8QLDm}9=vToC7bWCNUgd0Bnkuycmk#Pa9t6A+LgD[cKyIU+GrxJPLCQK$fC%KFyco#(ghFE2LpiZ.bCwZ>?cu&oNsupUie?gswB-Gb&DpqdwhfZMyBr>DIsAV0lAAMdADsX*Kv%7=$s$1O}g<@>Tdp1zFlpTKvd0!r*s2CjKolqC9wIvs{r4Snufl.p%B1*16t0$b?AXg)9k@{OAkZC7wx(e5?C4Smazyvk/CwYM+fHP$=lT8(eqDn0*v%@IQCS]+DEl*a-C}KnWsY5EJwIFjnBX:R(rc&aOkTng1Aw.=Zp<LO(DpqdwhfZMyBr>H4r6Jo=j#W*wC5?yMaWFn2k@:0/t25*Rrv@Gml]69yv%yf@DOoL.y+N2Ai.H$SCS[YcgJ==nh-CkjAB}4JkR+#oln}wpz-8VZkuAe1uro1edna+dxFH(kbx#yhDOoL.y+N2Df&J1dCS[6kflRwLfD&.BvNh$@pG7)&CQNC&iyb!Uc#gCfg:<XrC4bXIDpqdwh8NiDC0gduuro1edna+dC70I1kZb$FoiVN/br5aUd]o?jlv0fMh*dCwln9NiwklMFm)PWVDpqdwhfZMyBr>KxzZu/QpB^OzBYo!ufl{9njBqrph^F7lv)smrfGh@*xM#Z1DOoL.y+N2Bh*Gv4C5ZUZu3Z6pA:%k*wf-V(DtvsLC2qjWkxP:NAc<(ieHA-efe^JYCtrsbb#V%8kR4aJqcEgFpiHInqaT.<e]0<Id(oQ(eI/?sAAMdADsX*Kv%7Q(voC#LbQ>0qjYjJ}C$p!otx-?=ByFing+x>{zAS4{l##K0A+mQYvs9k.h*Wi3A+)AMxJPpkz*3e4hHP({izA!7k5>TDxg1TWA6#Zah-t>$vPjW#p<MRpCuWD}El}<fzaw)}vpI5XfEh0ZqEgU)p<c>cx(bOpv}FkPu43@.CQN8$vqnp#nn@/*by0Htkux)3luLW+x)iu6aU[goqA(:SzcoQ%l[*inwkV.WC2iv5c#0SRiBj%ICw/Yrt%P#LdMfRsCR{:>c#zZ.y:svhn{j8=qc)dbc3AadAWUTwf?b1]qFx/FA3GSTktTQUBX>gNCtx.jgiDA8B0%BgbWAuPa-ZBqCtI4YnQ22Opcz00eLo+RvQ?h)lv0f-g^:]clV)PGd<lV<p<l+flv9A-giMI]B3AOYoc[O3AAM4yCxFmLk6xgDoiKUvmP}G?AAMdADsX*Kv>GeMidk%ngd$!qh+3}1CUH1}bSfZ5vOg[}ktTQSaUuValv9A-giMI]B3B!FnhCQsg!H}JCtx.jgiDOys$1O{eQqn5gj9.HCS[6kflRwLfD&+xyFuQep<Luir9yX7r^5Hix/{PnvS>$3cneI9CwQFTjWZ$Op+)t=uro1brv7g.fIt[olWpdCp^vrceHA-efeU73C5/h:sA!Q+pcz00d]Q27k4!hIBYqNNflRwUh6C{TgCz=@fE}f0lp2]Sz7WkWo^>j5sZ-U4j#W)Af!T}BrD&p.vjDCusY5EJgCZTUCQN8$vrCM@s$1O}h8fb$feNiGDmh&uu3nE*lmEgAs3Y2oqZLmyCtzZ8k0<Nhy+*ckjvim%c[4Mgk@{OAkZC7wx(e5?CYk9QzEMM(CtHUei^j<ZdQ($iAXxd[mp64MCQVpcbXwSgB%RrKsY5EJwIFjnBYx.>d0FYGEpEEIt}d6=m[lr5DpqdwhfZMyBr(fzfK4<.eP@D]CwYM+fHP$=l]5}aeOn9JiXqWzDm}f<zfF-#xdl@2c]3c]zAS4{l##K0ts6]trE5[2ErEw<k4!hIk%NXXe{qkqqc!GVf(*=DpCb:GDsZ2ukV6gOhf9$sDpx@wmp64MCQVpcbXHmVkq):Ih*Wi3A+)AMk%nWyicwn9phj#MeQqn5gj7Y+CS[6kflRwLfD>3?odIYvk1PfsBYSxrh!bc[w&aV@gd$!qh+3}*hfBdds9^qws2CjKolqB)g9])ACS[6kflRwLfD>c+q/uL#j#W*wC5?yMaWFn2k@:0.q!Fpsc#I49k%l.DyC5src)?r8vT6OMmp64Mh8Eajj:GL6s2CjKolqC5Eox(wCtrxQtxUAth+cd:p?zBGD1HLBC0E/Hfl!)Qpgm)ck$CWnmp64MCQVpcbXRssb}9$kd<lV<r4fsJC$roADW4.kt}Y5ykV8w/bVXIjfGh@*xM#Z1DOoL.y+N2Bh^e:YC5ZUZu3Z6pA:%k*wf-V(DtvsLC2qjWkxP:NzcYB*eHA-efe^JYCtrsbb#V%8kR4aJqcEgFpiHInqaT.<e]0<Id(oQ(eI/?sAAMdADsX*Kv%7Q(voC#LbQ>3rjYjJ}C$p!otx-?=ByFing+x>{zAS4{l##K0A+mQYvs9k.h*Wi3A+)AMxJPpkz*3e4hHP({izA!7k5>S}y:svhn{j8=qc)mDmRBn@k6/aHk@}Q&c3JSVof1Xtc3zR0z:c)8C5*.-a:m^apcz00ePk8%d)mYGlv0b?byi]Qi8rHke)PSBo?[IgCQN8$vqnmRe&d=5ktTQThEQLRCtx.jgiDwBe)9smsX.aFfFdJXrXO@2t0$4{w&B{fgjqc9AAMc=DpzvFz*iWpsTXLWzdDE!zcoQ%l[*hUw(in3A=j&Zc3AadAWUTxfIk}CBA]u2p^wX{s:-kLA-L7ACuWD}El}<fydJLAd<lV<p&nixC%udXgiDVmh-AB7jA+^>dNc-{x(XtPgi+#wDOoL.y+X$fxim#ik}ukwzG/e#Dmi@4gd$!qh+3$8C5ZUZu3Z6pA:{ZIaVK)[kR+#oln}wpdTjVArWoLBhEYp7dNc-{w*5:9xf{]Wy+*fhrc7oDr.b2[DnFk$rcIa*aU[guc0zZvr+j10ln{+]u3x4eg9H)ah*Wi3A+)AMlo5:PgJ#Vwkv4k(c[[XBAWUS:CtzW>tx}LGsZ32^sX.aFfE]%PDpqdwhfz[Bnp93-v(V]4dNc-{k@{OAkZC7vcl)XOe?6[DzcoQ%l[*b&wQ3yKuvu@}tvxgdA=<k(r5VP!r75z<AXY%EDn]:]d0wrkCwQF>cu}ZkEk9DDo)xSYzcpo%C5ZUZu3Xp.e(3TtwklMQrv7/%Cu3[NmS@/{x<jK@kS7YIno5e]CS]+DEkakpq+.EwEr^U]j#W*KC%tv>gd3aKjv<TnsY5EJwIFjnBYx.>d0N}4hATnNvnYcLj.(itr5=HeuuZoIB1*16t0)r:x&f1BDpqdwhfZMyBr(fzq:rPCi.RLAC5/#@wk>d7cnfNXj--qBB6p%!CQNoMo*H/(co#(ghFE2LpiZ.glRRSdd%t]nqc!GVf(*=DpF$7Ok@{OAkZC7wx(e5?Cyp/8ixhb2BYIu}bZj9daVg@2DV.]amp64MCQVpcbXIvyya<(RiylR-fdogmCS]LHi^bHCqc!GVf(*=DpD{uVlv9A-giMI]B3B!FnhCQsv%@Snl19DnzG!(=C3xksc%efFj#W*wC5?yMa.AlIB2XzdnNTz$s8o/OfLLffp<b8VoiKUvmP<T!B:cbLDpqdwhfZMyBr>JPb#=alj#W*wC5?yMa.-Vfz/f!-h*Wi3A+)AMk%nWyicw1}xfHL*zAfZyjU4{@e>[eJcpq@=CRBCjuro0ryhu4fDpqdwhfZMyBr(3TsZBvqpiYAoC6$O]m)OU4w?=R$w[9=ykR+UVCQN8$vqnp#nn9rruro1edna+dxMXktd0FDqaU[gtdjW5%np9ECCS[5(rz^l<u2RFRr5Fulj#W*wC5?yMa.J-qnmD:ZsY5EJwIFjnBX(P]d)!L$y+*fhrc7oDpC3A?k@{OAkZC7wx(e5?C6LxjjYjJ}C$p!otx-?=zAgM=r9y[?mOLx&lSkM)mrSVNqc!GVf(*=Dp<ltJl[/(nb#V%8kR4aJqcEgFpiH.*r6-t)a:m/!B1*16t0)sxl3D::CS[6kflRwLfD>aiAYd&VA-L8DDlCpyu3FLMB1IhNDS<3+qzg)NrD*]CdTjd6hATn^n?zukt%y$xfLz+Qlu^ujojJc=sYcz!zcoQ%l[*ihvPa^uy/J/EwHnTFwIDeur5=Hoa:uZRp:yolwklMFmK6JwC}83PkXz#-A4Mofd<lV<pCan4CwQFTjWZ$QCX6]fEn:rqfE{-]Ctx#xicGpAq6{PUvQ0+}c%*48C%udRp<l+Vpcz00eKr#Cx/y6JqEgU)p<c>cx(U[1w<{/!dNc-{xJwn:h*fjxhyiMKl]/VZz-8o2Ctx.jgiDAhh.ferze7?Gs8o/OfLAN(B9Pl1p^w-nBVh72j#W*wC5?yNr=zXNp//}kt#>&!s8rghC0E/Qt0+eqs$>btsY5EJwIFjne*}(5ErE>hoiKUvmP?i=o/b(@hfy/^n{I)Jp^wRoeMuvHDtvsLC2qjWkxQ0$gKBB8n)khrpB^OzBYx.>d0FZ6f>-)jha?d#pcZMTCS[6kflRwLfD&+xyFuQep<Luir9yX7r^5Hix/{PnvS>$3cneI9CwQFTjWZ$Op+)t=uro1brv7g.fIt[olWpdCp^vrceHA-efeU73C5/h:sA!Q+pcz00d]Q27k4!hIBYqNNflRwUh7?&!gCz=@fE}f0lp2]Sz7WkWo^>j5sZ-U4j#W)Af?j@.rcJgZvjDCusY5EJgCZTUCQN8$vrCM@s$1O{kZt?xA=(82r5^c2j:xOrwh5l(xi{0vm<y@bCu]Sxg<zhyDP=Tss2@96BWOt.C5ZUZu3Z6pA:%k(c0zZwk6/aHk}3etiZC]AaYzu1e(M82zAS4{l##K0AXIi8BXl%Guro1edna+dDsZ2ukVfTpiB)qNm0SrxeP@D]CwYM+fHP$=l]60nx)SMuiXqWzDm}f<zfF:1A4THLB6ZwuAAMdADsX*Kv%7NBqA^xceHA-efe^JYCtrvgcpfZLBA8C7q8oFwzcn2tfEzc?nQr*is2CjKolqB(CYNQMDlCpnqGjurlNE4wvq4YBAAMdADsX*Kv%7Nid>i(iyIU+Hqb?Q3BYI3?DWogID1PAKoNQ/5pHXGKC{T}wfNb=uDOoL.y+N2Ad%Vg}CS[YcgJ==nh-AB8xjB+YkR+#oln}wpz-8VZkuAe1uro1edna+dxFH(kbx#yhDOoL.y+N2Df&J1dCS[6kflRwLfD&.BvNh$@pG7)&CQNC&iyb!Uc#gCfg:<XrC4bXIDpqdwh85=YjY3C[uro1edna+dC70I1kZb$FoiVN/br5aUd]o?jlv0fMh*dCwln9NiwklMFm)PWVDpqdwhfZMyBr>KxzZu/QpB^OzBYo!ufl{9njBqrph^GA.s7toPvrM{dfg5&Fiwt+Gvnh8?zBEz?q:12zd%TV.t3DhCC4-*li4!coCwYM+fHP$=lWgpSnnIdDkR+#oln}wpz8DDXkuAe1uro1edna+dx(L!jbx#yhDOoL.y+N2Be{fGmCQNw=wo}=%r.DyKe(M82zAS4{l##K0Dne#Rv[x47voL*sj#W*wC5?yMa.V3zc1?yvsY5EJwIFjnBX+UCzC@X@kR4aJqcEgFpiH?>r6.WybxW0js$1RVDnW(KkpxD8CQNJtk6!wjo<J0cADiENa-ZBqCtI4Yn{jcxaVjyzy=sp9c]r.TC}83PkXqO>A6etuv(3q]kux)3luLW[l3LN+vkA4ajvim%c[4M5CwQFTjWZ$QA:@0Nc3AadAWUTufIk}CBA]u2p^wU@iY]JJaZ[>oCu(*?t%ZLgcs?srvTzxVhA(nbC5P=8i^kV$b$JqhktTQUgD4N7Dm.mcwoQ*1aU[gpg<}02zcoQ%l[*h.xJ5kGg9}6zw>KQuh+chsqEgU)p<c>cx((43zZ[a#u43#UC5*=myJ<R#pcz00eLP$UvK0DRC$p!otx:aUtrb5cghXsXpcZ=*CS[6kflRwLfD&.yeHA-efe^JYCuD>9dr[3nDOoL.y+N2QEox(wCsr=2n{s5YaU[gookwAAeL*mcC$p!otx-?!msxw$nM[]lzcoQ%l[*bSvS#Vwq/u&0sY5EJy![F8C0E/Qt0+eqs$$p!s3Y2ojYlwLCwQFTjWZ$Oi9QOQt}d6=z!h^zCtx.jgiDR/papy8j-R@%wIup$rAzz9s:1*lybf%LsY5EJv%}&plRP:gi^jvIaU[gvq8oFwzcpf{C0Fi2ksfSCo&c1ivJ^QKrA9]-lu$jPxhZrerX5w?CUqm:kR(>0r5!LOj:fUCmp7peuro0rcmQ]CDsX/>fNvqekTnjms%!xozAS57lv9A-giDR{gBdfYsV[/CCxMbMlv0fMh*dCwln9NiwklMFnm<L]DpqdwhfZMyBr(fzqZBbwtpRfHe<rC/d%-<9qGj#-eHA-efe^JYCtrr(t#-:-kQ{$}j--qBB6p%!DlCpnp&!N9CyrBxB%X>^zAS4{l##K1gi+i/dn8@/eHA-efe^JYCtry4e<&xVm<@L2sY5EJwIFjnBX+[nc{Y)Cco#(ghFE2LpiRaklod2EADLqVgBdfYsS]TUk$kJ+DpqdwhfZMyBr>H4lt4D/aVR>!Aw5.ccu}Z.xGyrRsY5EJwIFjnBX+j^cpi2]y+*fhrc7oDr.b2[DsIwGxf/%1EqTm8vS>$3cmz$ICS[6kflRwLfD>3UD2>@&k1PfsBYSxrh!vbCfjx2?gd$!qh+3}*hfBdds9^qws2CjKolqB)g9])ACS[6kflRwLfD>c+q/uL#j#W*wC5?yMaWFn2k@:0.q/C@=c#I49k%l.DyC5src)?r8vT6OMmp64MhGJ>AdTBJ&s2CjKolqC5Eox(wCtrxQtxUAtqc2$kp?zBGD1HLBC0E/Hfl!)Qpgm)ck$CWnmp64MCQVpcbXRsCgBWJzd<lV<r4fsJC$roADW4.kt#::ikv5jZh=IUFCS[6kflRwLfD>6/t1AaCAAMdADsX*Kv%7QVf*d<HyIU+Hqb?Q3BX:Pat%QI6co#(ghFE2LpiF%Jq:12zd%TV.t3DhCC5xrqnMn>Cydp]Fg^+g[gEVFbsY5EJwIFjnBX)o%eKRordi}?PqA#:TnkSL{Ctrs6vPkSIeG]sQj--qBB6p}Kw<F[0ErW}mDOoL.y+N2CsAlrrC5*RwEr)4%o<J0cADtl4fgneSrD*]CdTjd6hATn^n?zukt%y$xfLz+Qlu^ujojJc=sYcz!zcoQ%l[*ihvPa^uy/J/EwHnTFwIDeur5=Hoa:uZRp:yolwklMFmK6JwC}83PkXz#-A4Mofd<lV<pCan4CwQFTjWZ$QCX6]fEn:rqfE{-]Ctx#xicGpAq6{PUvQ0+}c%*48C%udRp<l+Vpcz00eKr#Cx/y6JqEgU)p<c>cx(U[1w<{/!dNc-{xJwn:h*fjxhyiMKl]/VZz-8o2Ctx.jgiDAhh.ferze7?Gs8o/Oj$w&zhf*Vop^w-nBVh72j#W*wC5?yNrCTxSwjp/ks8ou!B.h^VC$p!otx-?!mp7peuro1edna?{rw!08fl{8=t3DhCCyrOtaTQAwq^<PkqfD$dx(dDFmSoR$j#W*wC5?yMaWFn2k@ZULs1M{/dNc-{DsZ2ukVf%McuTJIj--?ODtvsLC2qjWkxQ17gBdfYsS]TSw<!TCC}83PkZd6FC3dc:c$C8ks3H.dC5/0CgiNUuqc!GTEpDMeB.&r%Ctx.jgiDR/papy8j-R@%wmOW?r-Ay7eP#d.ybpc1s3Y2oi.BAsCtp$oc]2sHdm!V3kt0kDc%G8Ik}3FLu3WUOl0=)7yIU:(c1P.KDlCpmuo{R7co#(ggegR>kux)3lv0b>hG%0<q/u&0sY5EJy=0T>C0E/Hds1cVk%vOkcqE-*pH=gAlv9A-giDOVlr!W.c}nFFiXqWzDm}f<zfF:1A4c0GvPjW#p^XtCCu(*JvROz0nn9rruro1edna+dw&.UxfM}Csqc!GVf(*=Drv7/%Cu3kuz:VvciB)qMsY5EJwIFjnBYx.UDQ7hoiy!x:uro1edna+dDsQL^kVxY}q^KV=j--qBB6p}LfIBfirEd8us2CjKolqC5b@!27Dm}crhf?z/k%vN$qCO=diXqWzDm}f<zfF-#z7esDbR@LDrx$?0C5?.ttu0Nmq^KV=j--qBB6p}NfG-xwt6rd^oiKUvmP}G(mp5!Olp32:A8F.<iB)qNm0SrwjYjJ}C$p!otx-?=wJ0EPi9wy?o?[L{C5*M2h9#R8y+*fhrc7oDpE6hNk@{OAkZC7wx(e5?C5R!bjYjJ}C$p!otx-?=DsQ32ydoW#nkSL{CtrxKErPN5s7KpggeY.(g^+z:CtHUbfgmGtt@L5geHA-efeEf^k@{OAkZC7wx(e5?CyrOtaTQFUlv9A-gbQ<+h.65!by0GXDtvsLBYyK<tx?LAmSH^QeHA-efe^JYCtrs5kVH(IA-)Nac$$2Mo/b(@BYIW1d0Z5IlPEB.wHYP8D3zg(CQNA7zCRW8k1xGCdPO(VkR+#oln}wpy=cuWkuAe1uro1edna+dxJv}[f)C(vDOoL.y+N2BDnwAdC5ZUZu3Z6pA:%k*zzTHyDtvsLC2qjWkxP:GB3B$ZfEPH&nMn2qydyMXxNi9Ns2CjKolqB[A+^(]C5*F:og0@uy+*fhrc7oDp=gV/k@{OAkZC7wx(e5?C4B2{x>H{LC0E/Qt0+eqs-DrwnmT>JC4beCCwZ>?cu&oMe]=a:urFX4kw:}kDsZ23fN3.KdKxjrw>KQuh+chsq^?N=qa98*cojB.dSW*#pB^OzBX+O8s:rkGybf{ijvim%c{hSHk}t=zf*Zd%cl)?Ff/HvQul%+>C5/0BzzjW{mrA/8ktTQTCTuWpCtx.jgiDwSaU4UlvJ^QKrCDO4CtH<Sg<RO%mke$aa.>:Uh-jikCtrM?noW&WaU[goElHT$Doud*CwQFTjWZ$Ql$Yz7c3AadAWUTyfIj(4pd6hlz.=Jxkta0<xGQDVC}83PkXR]cc0+Z<v(3qpfEe7[qEgU)p<c>cx(#a4A5*ZqkR+#oln}FSlW8u>r5]jJB9Ia]B.h^VC$p!otx-?!mp7peuro1edna?{rw!08fl{8=t3DhCCyrOtaTQAwq^<PkqfD$dx(dDFmSoR$j#W*wC5?yMaWFn2k@Z-Az/el]dNc-{DsZ2ukVoN8B-}}ElnQ-EBY@u6C0E/Qt0+eqs$$p!s3Y2ojYlwLCwQFTjWZ$Oi9QOQt}d6=z!h^zCtx.jgiDR/papy8j-R@%wIup$rAzz9s:1*lybf%LsY5EJv%}&plRQN0e{y8waU[gvq8oFwzcpf{C0Fi2ksfSCo&c1ivJ^QKrA9]-lu$jPxhZrerX5w?CUqm:kR(>0r5!LOj:fUCmp7peuro0rcmQ]CDsX/>fNvqekTnjmktKQjDtvsWlv9A-giDR{gBdfYsV[/CCxMbMlv0fMh*dCwln9NiwklMFnm<L]DpqdwhfZMyBr(fzqZBbwtpRfHe>*K%i^JCoqGj#-eHA-efe^JYCtrr(c@&cakQ{$}j--qBB6p%!DlCpnq/0ZHbY=p8c$Uq4iXqWzDm}f<zfF:1A4lfRv<a(@AAMdADsX*Kv%7=$ycTE!Aaqy:mp64MCQVpcbXG1&kr9?asY5EJwIFjnBYqNXf*Zgmgb.DUyFuQep<Lugr5=HeuuZoIB1*16t0)x=xIg==CwO%hA6!?{z-J1%jx2mamp64MCQVpcbXHmVkq):Ih*Wi3A+)AMk%nWyicwn9phj#Ng<@>Tdp1zFlpUSOc3zKeoiKUvmP<H:B.j-pCXOEFt%{v(dj4[QqA#:TnkSL{Ctrs3vn]isq^KV=j--qBB6p}OfLLffp<b8VoiKUvmP<:?BT?2JC0E/Qt0+eqs$>m>uqJ*#h^gCJDpIamx*N7#nm>!bwILMOr.2[lCwYM-d])(>pBQH9j--qBB6p}nCUH1}bZ0c>fERi>xhqMMk1PfsBYIW1d0Xv5djxHNf/R%di4!coCwYM+fHP$=lW7j#dLKhmdNc-{C70I1kZb$FoiVN/br6WWq*IU)zzAXxluUQHoiKUvmP<K+B:cbLDpqdwhfZMyBr>K2p^cQUj#W*wC5?yMa.M9SqdB=?sY5EJwIFjnBX(%jjWKEgy+*fhrc7oDpBpcEDsX=UnL@5Ulon<Kk$CWnmp64MCQVpcbX.pmkqvt4qD=ZWDtvsLC2qjWkxP^Wmi$kXeHA-efe^JYCtrr)lOJj!v]dtlgd$!qh+3}&hfzD2jWTy4x/QxPvPjW#p^M^OCQM)3d0X3]wlsd?qZBbwtpRfHBYJ9EdND6:lr^w%hDJ:zfE[FglQ&LDkx/)NaU[gonL-Gmkw+c<BYyK<tx?LUBX$BPp?zBGD1wrEDsX/&bVm}{C2iv5c#0MMn[HIlC}83PkXCsdC@*dBd<lV<pD{0LC2I&[hfz]lB0=9cnHlitmp5zpCYs)wyc<<pn)MToEox9+pB^OzBX^AHryh0]AccqvsX.aFfFbX9qEgU)p<c>cx(+$2ni{0rC4bwBCu)BaiwtbeC5}{UktTQVfFT}WCtzZ8k147Idj4>#c3AadAWUTAfIlpApJ!#UoiKUvnPNmyp^m]tC{WPSvodI.aV$3vqcEgFpiYilDpqdwhfZMyC4sPgtx.-CnkSL{CtrvgsB8bqtyxBUz:^JDAWUTsw<F[9bZqHiDOoL.y+N1#jZ{YphfA?PoNe9Lp^xtrq:rPDhA(nbC5P=8i^kZIwHqN=gd$!qh+3$9C%tv@k0.tfBsRMLsX.aFfE]a!Cpu/EbslrWqbRQld<lV<r.2[lCwYM:d0/CUj$oMlkxo[IAWUVTC5ZUZu3Z1ev>6&urC%HlpB^OzBYIu}bZj9dumHa-j.3YyC}hP=C2I&[hfz[#A3W?@fgY.Od>1BGCtrxQtxSm/vK+tpxGXI5piYilDpqdwh83vbhCepbf/Z}lwM7&VqBrVAlpc0ly=$ahyIU+Gr-7T#CwQFCi-QxEjZ7f$w[9=ykR+UVCQN8$vqntBfMhnauro1edna+dDsZ23fN3.KdKuYvD0SKTfeMNDk@{OAkZC7wx(e5?C4r13hci3)CwYM+fHP$=l]66iiylUXbU6b3lm%V#g^KeOco#(ghFE2LpiZ.cDuAZvr^5E=qc!GVf(*=Drv8xBfLLGom%WQgs2CjKolqB(hzEAQC5ZUZu3Z6pA:%k>twC@WDmgKblo5:PgJ#Vwku?8De(M82zAS4{l##K0Btdx3mm?Yue(MZQD3Bl/CqqoVrEd8us2CjKolqB(sYvQzCS[6kflRwLfD&.BvNh$@r:5mkCucLGv%owcdKdnIw<N!!kR+#oln}wpyC*lDsupXwby0GZfEe7[q:12zd%TV.t3DhCC5Z}&i4!coCwYM+fHP$=lV$d$xjB+YkR+#oln}wpAY4$?xc}^!gd$!qh+3$8Dpqdpk4=/TCQ4J8sX@*0C}RZ2q^K2<c3rlUpapy8j-I#Mbt.e+CwYM+fHP$=lTa!fg/+(Ar:4g9D3A%$r^l/1vkA4bs$?vInn{1aDsX/<pGfqaq^KV=j--qBB6p}PfLJ0<lu$4Bp^xhLsZBvqpiYAoC6$O]CYbY)DS>Pjnhk6Wcu}ZAzzAXxluUQHoiKUvmP<K+B:cbLDpqdwhfZMyBr>K2p^cQUj#W*wC5?yMa.M9SqdB=?sY5EJwIFjnBX(%jjWKEgy+*fhrc7oDpBpcEDsX=UnL@5Ulon<Kk$CWnmp64MCQVpcbX.pmkqvt4qD=ZWDtvsLC2qjWkxP^Wmi$kXeHA-efe^JYCtrr)lOJj!v]dtlgd$!qh+3}&hfzD2jWTy4x/QxPvPjW#p^M^OCQM)3d0X3]wlsd?qZBbwtpRfHBYJ9EdND6:lr^w%hDJ:zfE[FglQ>l@dTaVsaU[gonL-Gmkw+c<BYyK<tx?LAmSH^Bp?zBGD1wrEDsX/<pF$HBC2iv5c#0MMn[HIlC}83PkXCsdC@*dBd<lV<pD{0LC2I&[hfz]lB0=9cnHlitmp5zpCYs)wyc<<pn)MToEox9+pB^OzBX^AHryh0]AccqvsX.aFfFbX9qEgU)p<c>cx(+$2ni{0rC4bwBCu)BaiwtbeC5}{UktTQVfFT}WCtzZ8k147Idj4>#c3AadAWUTAfIlpApJ!#UoiKUvnPNmyp^m]tC{WPSvodI.aV$3vqcEgFpiYilDpqdwhfZMyC4sPgtx.-CnkSL{CtrvgsB8bqtyxBUz:^JDAWUTsw<F[9bZqHiDOoL.y+N1#jZ{YphfA?PoNe9Lp^xtrq:rPDhA(nbC5P=8i^kZIwHqN=gd$!qh+3$9C%tv@k0.tfBsRMLsX.aFfE]a!Cpu/EbslrWqbRQld<lV<r.2[lCwYM:d0/CUj$oMlkxo[IAWUVTC5ZUZu3Z1ev>6&urC%HlpB^OzBYIu}bZj9dumHa-j.3YyC}hP=C2I&[hfz[#A3W?@fgY.Od>1BGCtrxQtxSm/vK+tpxGXI5piYilDpqdwh83vbhCepbf/Z}lwM7&VqBrVAlpc0ly=$ahyIU+Gr-7T#CwQFCi-QxEjZ7f$w[9=ykR+UVCQN8$vqntBfMhnauro1edna+dDsZ23fN3.KdKuYvD0SKTfeMNDk@{OAkZC7wx(e5?C4r13hci3)CwYM+fHP$=l]66iiylUXbU6b3lm%V#g^KeOco#(ghFE2LpiZ.cDuAZvr^5E=qc!GVf(*=Drv8xBfLLGom%WQgs2CjKolqB(hzEAQC5ZUZu3Z6pA:%k>twC@WDmgKblo5:PgJ#Vwku?8De(M82zAS4{l##K0Btdx3mm?Yue(MZQD3Bl/CqqoVrEd8us2CjKolqB(sYvQzCS[6kflRwLfD&.BvNh$@r:5mkCucLGv%owcdKdnIw<N!!kR+#oln}wpyC*lDsupXwby0GZfEe7[q:12zd%TV.t3DhCC5Z}&i4!coCwYM+fHP$=lV$d$xjB+YkR+#oln}wpAY4$?xc}^!gd$!qh+3$8Dpqdpk4=/TCQ4J8sX@*0C}RZ2q^K2<c3rlUpapy8j-I#Mbt.e+CwYM+fHP$=lTa!fg/+(Ar:4g9D3A%$r^l/1vkA4bs$?vInn{1aDsX/<pGfqaq^KV=j--qBB6p}PfLJ0<lu$4Bp^xhLsZBvqpiYAoC6$O]B8j^3tx>3vdPO(VkR+#oln}wpy=cuWkuAe1uro1edna+dxJv}[f)C(vDOoL.y+N2BDnwAdC5ZUZu3Z6pA:%k*zzTHyDtvsLC2qjWkxP:GB3B$ZfEPH&nMn2qydyMXxNi9Ns2CjKolqB[A+^(]C5*F:og0@uy+*fhrc7oDp=gV/k@{OAkZC7wx(e5?C4B2{x>H{LC0E/Qt0+eqs-DrwnmT>JC4beCCwZ>?cu&oMe]=a:urFX4kw:}kDsZ23fN3.KdKxjrw>KQuh+chsq^?N=qa98*cojB.t5t:kpB^OzBX+O8s:rkGybf{ijvim%c[4M9k}t=zf*Zd%cl)?Ff/R%bul%+>C5/0BzzjW{mrA/8ktTQTCTuWpCtx.jgiDwSaU4UlvJ^QKrCDO4CtH<Sg<RO%mke$aa.>:Uh-jikCtrM?noW&WaU[goElHT$Doud*CwQFTjWZ$Ql$Yz7c3AadAWUTyfIj(4pd6hlz.=Jxkta0<xGQDVC}83PkXR]cc0+Z<v(3qpfEe7[qEgU)p<c>cx(#a4A5*ZqkR+#oln}FSlW8u>r5]jJB9Ia]B.h^VC$p!otx-?!mp7peuro1edna?{rw!08fl{8=t3DhCCyrOtaTQAwq^<PkqfD$dx(dDFmSoR$j#W*wC5?yMaWFn2k@Z-Az/el]dNc-{DsZ2ukVoN8B-}}ElnQ-EBY@u6C0E/Qt0+eqs$$p!s3Y2ojYlwLCwQFTjWZ$Oi9QOQt}d6=z!h^zCtx.jgiDR/papy8j-R@%wIup$rAzz9s:1*lybf%LsY5EJv%}&plRQN0e{y8waU[gvq8oFwzcpf{C0Fi2ksfSCo&c1ivJ^QKrA9]-lu$jPxhZrerX5w?CUqm:kR(>0r5!LOj:fUCmp7peuro0rcmQ]CDsX/>fNvqekTnjmktKQjDtvsWlv9A-giDR{gBdfYsV[/CCxMbMlv0fMh*dCwln9NiwklMFnm<L]DpqdwhfZMyBr(fzqZBbwtpRfHe>*K%i^JCoqGj#-eHA-efe^JYCtrr(c@&cakQ{$}j--qBB6p%!DlCpnq/0ZHbY=p8c$Uq4iXqWzDm}f<zfF:1A4lfRv<a(@AAMdADsX*Kv%7=$ycTE!Aaqy:mp64MCQVpcbXG1&kr9?asY5EJwIFjnBYqNXf*Zgmgb.DUyFuQep<Lugr5=HeuuZoIB1*16t0)x=xIg==CwO%hA6!?{z-J1%jx2mamp64MCQVpcbXHmVkq):Ih*Wi3A+)AMk%nWyicwn9phj#Ng<@>Tdp1zFlpUSOc3zKeoiKUvmP<H:B.j-pCXOEFt%{v(dj4[QqA#:TnkSL{Ctrs3vn]isq^KV=j--qBB6p}OfLLffp<b8VoiKUvmP<:?BT?2JC0E/Qt0+eqs$>m>uqJ*#h^gCJDpIamx*N7#nm>!bwILMOr.2[lCwYM-d])(>pBQH9j--qBB6p}nCUH1}bZ0c>fERi>xhqMMk1PfsBYIW1d0Xv5djxHNf/R%di4!coCwYM+fHP$=lW7j#dLKhmdNc-{C70I1kZb$FoiVN/brdFkg?{8&C5Z2ku3X%$b$Qyjy?){hrYh9WCS{BNwk$H8wH?%Nt$uw^rwmiLC5O:skufNgn&R5*Bx0VPDtvUrBYqWFmpHmmvRGExs$j/lk%!T{lod2EADLqUt75XBo)]h>v@b{#BYHyzh*vJjqZuQ6DpRWEBYo>OxHasAi+Q/odnAeVwH.kmp/pmJCtrxtrc.2.g+:8rh6VA[v@b{#BYHyzh*vJjqZuPoza=V-BYrV/y&z#)u1+*kjv?^<qDn0*v%YTRC$ruufM]Ysbp#kxhZSiXr4h3NDpHFCf!MjfjV4BGs41o1l2*EBCtry7kxYpEb%lG:pJ7P8c#yzFlpKH0nm>sYqDd/=i6q57feU<HC0FDobUh&ew?!JUzeS:7Ep+z>lpS?4pI&&WjAbdjzy]o.j.##^lu$jsf&Q8NdO>m-CrO(EErXBuq/#50n[HKWxkIlIm@-<1dna&4fN2D/eQx]&p?-mwfekgUnII}}gds62aWN+UrE5[2DNQK(nprrGC0E&.c{/>gq*SZ(gEVsMqC6-alu$jOk#GvCw(.kSm)/:1xGOsACu)BaiCgl8Cq?&Eu1DozrzdP!CQKZ$gEs3awK5)imqK}Lq.JqZCSX#HdTrvZBWw}@pIJ)dBYru.xHcuepIzWYq7^3jv%IJJCY2#!C%udXgeGRSxJPCaw&zwfm(9Uhzb8-DAbwu6k6/HBp?zBGmRsenCu]I#y<6&dttff=nOpXxm[E2MCtzW>tx}LzdjxvVp^Nr?piZqlCwZ>.t0^J-x(N64bq07=ibp/llO}d>yeNGwniInGv@DD&B-oh]DlB$pcu*[Amp7l?ks3Pwmop:Cr5Wi=d0nG}EjdAxhZrb>drl+1CS{aWh:PDewK7xshCL]JnHWvVCuuaUsA(k#x!?$8fkL8:v)J)EC0Fi2d0*besV6bqdo/+%kvELTz8tJSvrUNaA=DnBfgdGID3A?0DpyCGsAV}Ols+pqq+X-six6U:y<!ipxMwAnC2@]purFX4kwz!]C5O:oky2Esycl-ovode!kZNJNgi[aOrEdb9C35]Mbsk{+qbZgsq8{NfeO]?[ph1V]y<5)8c%*48C%u3@ksdp%mj7ren{+8SC5RdXvrUa9d)=A?yE*&>CvJ*Zk$>MUlv9AMw<]9yuq1ZEqcM$ozavuDz+s+ciBN8mz.BB$lp=JFA8Z*jls:pTe{O^:kWeCeku6Hbl2{%+Dpq3]fNk0=c1wM4p9}CTC49:Ml]5pgfM]YHxez[7iD=Ymd}H4NlP]A{q/bn.jAbdjffTLFsYWQdDpJiiyiJA%Elz<5B9gCWlRhn-CuWj3kvOXlv<(g?ffBh<swiWLC0FDjvr%7ZbpC&/y?NHboh3Tolte.vdTA:Wq/c!Ay:yAOaWPZIr9zC6aWOdZc$dl#jxjv+p^XkmDsZ2ukUAm?y*/QWw&To!g^:5Nk}uH[b%%swpCNb<EmMaWeL49DC5?yNgChv0hD&BkDn]:]o(hKkk}uH@f)cD1f*6+nqyTIupa[.Gzb8-DA8?c>xKb*Tgce-=z*D:^lv9AFxFr4Qk}UCNu2A>&kTYlwk}j)sfNb0RdMIYNy*hj5pa[.Gzb8-FC12LJnh$/&kRM!]zcoUHqBLUgeKzuTwggwtnHt&MC49-[Dm%IZi8Sg^s$J60jzc9unlXzlz8BU9AD&)rravWDqFX{Hc$DQdw&@j6qbY?RhDj#>z8KL6mk4CXCS[YcgGk#Mr^P3!DobOZdNclODpx!JpExs<nPG2(h9JuMiYYeTDm@-ks9W2EgBWL%zb1qmjTI{fCSX#HdTrvZC4<]lDP0u$pa[*?C5?.ug!7FKk{QR[m[CQrh:Z[Olv0b?dr/S9z741+C5HnAjU4:]lrWIHb}.[GrZ7.AsZ+GWmp5zue>O$/tr%=Jcm82xAA#HWpa[.Gzb8-FC112Gb%tc[nPv4utrLIwvSLKVc#zZjjAbdtoMiD(z^+q6C71Qef)cD1f*6+nqz&JnfdogmCS]LAa-f$cjAbdjffBhIdlGB&C5?7YxMWoUf*6+nqz&Jmcr:>VCQW=jg??dWyDu8%lq]WpdjcilDlCpnC#u^YkYI9spd]a}luED!DlCpno*@eliZt#vy&rfVk$L3>k%nmuDuIFwds3j?vM!HrdQ)M{C%rMTm0RvEq8q=kvNs3Xfk>XMln@g4xl(jAluvDadMzJ@yJ8BuDpHLkl3DalC3xksfh$>9UxjF*yHQZ[wNxI2vru74IkTu{vqYQ&zFaM{rfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)YBzkl2vQTs?uVH3{zc]4fUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1R/Krfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)YBzkl2vQTs?uVH3{zc]4fUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1R#=B-88hzFaM{rfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)YBzkl2vQTs?uVH3{zc]4fUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1R/Krfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)YBzkl2vQTs?uVH3{zc]4fUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1R#^y&sJizFaM{rfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)YBzkl2vQTs?uVH3{zc]4fUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1R/Krfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)YBzkl2vQTs?uVH3{zc]4fUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1S5RA=l8gxLzu%F$Ve8S=R@+yHQZ[wNvqaS=R@+yHQZ[wNvk9S=R@+yHQZ[wNvh3Sb#--yHQZ[wVd[9C42n#wN@8*x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwU-yoD2{9fx>7{/vrl0!A=bA85u*g&v@2KZB7FZ0zE^P>g7ZWix>7{/vrl0!B8kM3wPz?{S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn6S=R@+yHQZ[wNvtbS=R@+yHQZ[wNvd%S=R@+yHQZ[wNvzdQc?[vS=R@+yHQZ[wNvqaS=R@+yHQZ[wNvk9S=R@+yHQZ[wNvh3Sb#--yHQZ[wVd[9C42n#wN@8*x>7{/vrl0!A:-&@z/6imwY7V)x>7{/vrl0!v}Y^@wE#d?x>7{/vrl0!A=bA8uVZNjwU-yoD2{9fx>7{/vrl0!A=bA85u*g&v@2KZB7FZ0zE^P>g7ZWix>7{/vrl0!B8kM3wPz?{S=R@+yHQZ[wNvwcS=R@+yHQZ[wNvn6S=R@+yHQZ[wNvtbS=R@+yHQZ[wNvd%S=R@+yHQZ[wNvzdS8EOBvqxN{xm=*RKe^qov@2KZB7FYo5uo?^v@2KZB7FYm5VP}!v@2KZB7FYl4xaw.v@2KZB7IpowoIy0v}xhRBzkl2vQTs?uVGN)wn=s0Ds+0%Bzkl2vQTs?uT)+/yH[6.Bzkl2vQTs?uVH3{zc}ygAaL?Dvr({@Bzkl2vQTs?uVH3{z4J))x>7{/vrl0!A=bA8uOSg%Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYq5uo?^v@2KZB7FYn5uo?^v@2KZB7FYp5uo?^v@2KZB7FYk2=.#Xv@2KZB7FYr5tzJ>Ke^qov@2KZB7FYo5uo?^v@2KZB7FYm5VP}!v@2KZB7FYl4xaw.v@2KZB7IpowoIy0v}xhRBzkl2vQTs?uVGN)wn=s0Ds+0%Bzkl2vQTs?uT)+/yH[6.Bzkl2vQTs?uVH3{zc}ygAaL?Dvr({@Bzkl2vQTs?uVH3{z4J))x>7{/vrl0!A=bA8uOSg%Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYq5uo?^v@2KZB7FYn5uo?^v@2KZB7FYp5uo?^v@2KZB7FYk2=.#Xv@2KZB7FYr5tIK9A!o#:Ke^qov@2KZB7FYo5uo?^v@2KZB7FYm5uo?^v@2KZB7FYl5u6X+v@2KZB7IsCwP?T9y&sxaVuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z4J))x>7{/vrl0!A=bA8uOSg%Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYq5uo?^v@2KZB7FYn5uo?^v@2KZB7FYp5uo?^v@2KZB7FYk5uo?^v@2KZB7FYr5tzJ>Ke^qov@2KZB7FYo5uo?^v@2KZB7FYm5uo?^v@2KZB7FYl5u6X+v@2KZB7IsCwP?T9y&sxaVuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z4J))x>7{/vrl0!A=bA8uOSg%Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYq5uo?^v@2KZB7FYn5uo?^v@2KZB7FYp5uo?^v@2KZB7FYk5uo?^v@2KZB7FYr5uOljAV^.&z/]M6x(mNnP&v8MBzkl2vQTs?uO@y{Bzkl2vQTs?uO-m[Bzkl2vQTs?uOSg>Bzkl2vQTs?S6K%qvqYN^wu{q>v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnIZTBzkl2vQTs?uVH3{zc]4iUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1R/Krfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1Ul1CdEzEWl*Vuf!<yHQZ[wNxE^zE^W5x)KvdU5[w/yHQZ[wNw}Xz!&[}Vuf!<yHQZ[wNxE}wnLW}D2Nt)l$G$sB.(f4Bzkl2vQTs?uVH3{z40K?x>7{/vrl0!A=bA8uOSq0Bzkl2vQTs?uVQ3$wmY!51fcDSv@2KZB7FYq5uo?^v@2KZB7FYn5uo?^v@2KZB7FYp5uo?^v@2KZB7FYk5uo?^v@2KZB7FYr5uFuwwO2}8vqYQ&zFaM{rfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)YBzkl2vQTs?uVH3{zc]4fUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1R/Krfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)YBzkl2vQTs?uVH3{zc]4fUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1R#ZvqZi@y&+i4rfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)YBzkl2vQTs?uVH3{zc]4fUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1R/Krfa53x>7{/vrl0!h4V^fx>7{/vrl0!gz3Ndx>7{/vrl0!g7Zyax>7{/vrl1VpgXPWA+]VnwWlz(v@2KZB7FZ0vqYQ]ze1rc.(!8}v@2KZB7FY*xM4V$5vcy(v@2KZB7FZ0zE^P>BA}?pR:L9dvrDydT-On!yHQZ[wNxE}wnI)YBzkl2vQTs?uVH3{zc]4fUYKO?yHQZ[wNxH{x>g^}A%5B:x>7{/vrl0!hXr0hx>7{/vrl0!g.uWex>7{/vrl0!hv#)gx>7{/vrl0!f+yvbx>7{/vrl0!i1So5z!ac2D0$]7B97&jwPJZbq/(C=wnb{]F$Vf201(ezzGYPiBy/HfS+=lUBye&#ze18OT8.]!xMNP$x(dNajFV?jwm.SpByxo9w20)PzAKXhvr:]tvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}JSz-<$cz!ac2D0${mT730TD0+r2BAz8m.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@yFvrui[T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9jKWrnEP!Sa*c)wPz)7A(a?)wOc3>y?W:2BuDQAx>Ia3uU<B[x((FkzeS@@RC?OBBzklWze0(IQITB:jH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^Qi7roSa6WQD0+&9CF*E<z!ac2yh4^iwPCX*zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SR=4UPzFs03F$Vf201(ezzGYPiBy/HfS+=lUBye&#ze18OT8.]!xMNP$x(dNajFV?jwm.SpByxo9w20)PzAKXhvr:]tvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}JSz-<$cz!ac2D0${mT730TD0+r2BAz8m.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@yFvrui[T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9jKWrnEP!Sa*c)wPz)7A(a?)wOc3>y?W:2BuDQAx>Ia3uU<B[x((FkzeS@@RC?OBBzklWze0(IQITB:jH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^Qi7roSa6WQD0+&9CF*E<z!ac2yh4^iwPCX*zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SR=dzICwg@cF$Vf201(ezzGYPiBy/HfS+=lUBye&#ze18OT8.]!xMNP$x(dNajFV?jwm.SpByxo9w20)PzAKXhvr:]tvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}JSz-<$cz!ac2D0${mT730TD0+r2BAz8m.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@yFvrui[T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9jKWrnEP!Sa*c)wPz)7A(a?)wOc3>y?W:2BuDQAx>Ia3uU<B[x((FkzeS@@RC?OBBzklWze0(IQITB:jH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^Qi7roSa6WQD0+&9CF*E<z!ac2yh4^iwPCX*zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SSy7YABZ]90zFaM{rnEP!Sa*c)wPz)7A(a?)wOc3>y?W:2Bt6Xnx>Ia3uU<B[x((zizeS@@Q/q5ryOL-XzAKXhvr:]tvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}JSz-T?az!ac2D0${mT730TD0+r2BAz8m.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wV51rz/4dbz(W$]v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4e4lSz[x5VxzYC4CYowPCU/y?mj2uU<B[x((2eA+Pf1Bye&#ze18MQ?$3XwU-ptv@4&Rx(l5dzddVKV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdKBz<jsvSb!5uWl77.(El+wo?J%x([DdA(j[]z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.VdA=k!FrbX*Vx>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!FS8EOBvqxN{xm=*R?t!d^x(n99A=+(k.M4A-w]}x@x(dNajGAHpxj#x]y?W:2BuDvoz!9BPrb2&TQITZ.jFM+4CS-luz!ac2w].D]B97&dwnb{]S6>uvvpB4:wtjf:ih*q8wo?KcvrYR&vSb!5uUTp%By/HgS+(V+wNxK[v@3b?T8h==wNxE^zE^W50&*6Jze190zeS@@R:+YBz7!>bT8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z7IzGrnEP!Sa*c)wPz)7A(a?)wOc3>y?W:2BuDQAx>Ia3uU<B[x((FkzeS@@Q/q5ryOL-XzAKXhvr:]tvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}JSz-BX8z!ac2D0${mT730TD0+r2BAz8m.(vM(wmYa&x>7}11/(GUwmYa*vqYQ]z33.Nx(dNauU%Z(wV51rz/4dbz(W$]v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/452l1$v>P&x>G5VxzYC4CYowPCU/y?mj2uU<B[x((FrA+Pf1Bye&#ze18OQ?$3XwU@yFvrui[QITZ.jFM+4CS-luz!ac2w].D]B97&dwnb{]S6>uvvpB4:wtjf:jG8.cwo?KcvrYR&vSb!5uUTp%By/HgS+(V+wNxK[v@3b*T8h==wNxE^zE^W50&*6Jze190zeS@@RC?OBBzkl=Bzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNajG@<uxj#x]Bzkl2uU<B[x((Fkw].*bjFChx?t!d^x(n99A=+(k.M4A-w]}x@x(dNajGAHpxj#x]y?W:2BuDvoz!9BRq/(C&x>9]Px(l5dzddVKV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdKBz<puvSb!5uWl77.(El+wo?J%x([DdA(j[]z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SpByxo9w2<Y=v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4Rsl1$uZlVN9/v}YN]xm=*R?t!d^x(n99A=+(k.M4A-w]}x@x(dNajGAHpxj#x]y?W:2BuDvoz!9BRq/(C&x>9]Px(l5dzddVKV0}SZD0+f7wO2}8vqYQ&zFb[ox(^Y(y?mdKBz<puvSb!5uWl77.(El+wo?J%x([DdA(j[]z!9A^Bzkl2A%eKXz!9A^A:-&@z/2MQy?W:2Bye)6wm.SovqYQ]zl4+)v@2B)y?WA>AS&NZwOc3>Bzkl2uU<B[x((FwA+Pf1Byfc7v@2B/x(dNajFVOfz/4RhlSz[x5VxzYC4CYowPCU/y?mj2uU<B[x((FrA+Pf1Bye&#ze18OQ?$3XwU@yFvrui[QITZ.jFM+4CS-luz!ac2w].D]B97&dwnb{]S6>uvvpB4:wtjf:jG8.cwo?KcvrYR&vSb!5uUTp%By/HgS+(V+wNxK[v@3b*T8h==wNxE^zE^W50&*6Jze190zeS@@RCZ&uwn=s=Bzkl2uVQ3$wmY=:Uwv=ZByfc7v@2B/x(dNajG@<uxj#x]Bzkl2uU<B[x((Fkw].*bjGI1)wO2}8vqYQ&zFaM{rnEP!Sa*c)wPz)7A(a?)wOc3>y?W:2Bo5vZx>Ia3uU<B[x(<SRzeS@@RC?OBBzklWze0(IQITB:jH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^Qi7roSa6WQD0+&9CF*E<z!ac2yh4^iwPCX*zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SQc?]p01(ezzGYPiBy/HfS+=lUBye&#ze17(T8.]!xMNP$x(dNa2=8rQwm.SpByxo9w20)PzAKXhvr:]tvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}JSz-<$cz!ac2D0${mT730TD0+r2BAz8m.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@yFvrui[T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9jZ<vqZi@y&+i4rnEP!Sa*c)wPz)7A(a?)wOc3>y?W:2BuDQAx>Ia3uU<B[x((FkzeS@@RC?OBBzklWze0(IQITB:jH5vlwo?J]A+e*6Byx5$x(mNZl${ZJvR/Q^Qi7roSa6WQD0+&9CFZy&z!ac2yh4^iwPCX*zeS@@uVZ0(yJxSVzeS@@uVGN)wn=q^S+=x^x()Z0z!9BRq/(C&x>ah=x>7{=B8kM3wPv{Sy?mj2uVZ0(yHp)(ze18OUYsC<xMNQ6x>7{=y?W:2BuDvhA=k!SQc?]p01(ezzGYPiBy/HfS+=lUBye&#ze18OT8.]!xMNP$x(dNajFV?jwm.SpByxo9w20)PzAKXhvr:]tvSb!5uUjs&wPI%4zE^E0xq!jjB75J]wN}JSz-<$cz!ac2D0${lT730TD0+r2BAz8m.(vM(wmYa&x>7}11GMxTwmYa*vqYQ]z33.Nx(dNauU%Z(wU@yFvrui[T8@5=yHqd0x>g^}1G#SMw]}y4x>7{=y?W:2BuD^Fx>Ia3uVZ0(yHp)(ze18OQ?jT=z9jXcz/PY6BonB=vru73zddE2F$WCl1jr//+(/^41"
	},
	branded_print = function(arg_16_0, arg_16_1, arg_16_2)
		local var_16_0 = arg_16_0.elements.other and arg_16_0.elements.other.elements and arg_16_0.elements.other.elements.log_events
		local var_16_1

		if var_16_0 ~= nil then
			var_16_1 = var_16_0.new_logs ~= nil and var_16_0.new_logs:get() and var_16_0.new_style_color or var_16_0.console_color
		end

		local var_16_2 = var_16_1 and var_16_1:get("Main")[1] or var_0_1.get_style().Text
		local var_16_3 = "\a" .. var_16_2:to_hex() .. arg_16_1 .. "\aDEFAULT"

		common.add_event(var_16_3, arg_16_2 and "check" or "x")

		if print_raw then
			local var_16_4 = var_16_1 and var_16_1:get("Prefix")[1] or var_0_1.get_style()["Link Active"]
			local var_16_5 = "\a" .. var_16_4:to_hex() .. arg_16_0.globals.logs_name .. "\aDEFAULT ·"

			print_raw(var_0_9("%s %s", var_16_5, arg_16_1))
		end
	end,
	collect_tickbase_states = function(arg_17_0)
		local var_17_0 = {}
		local var_17_1 = arg_17_0.elements.angles

		if var_17_1 == nil or var_17_1.builder == nil then
			return var_17_0
		end

		local var_17_2 = arg_17_0.globals.statements.states
		local var_17_3 = arg_17_0.globals.statements.teams
		local var_17_4 = {
			"tickbase",
			"tickbase_randomize",
			"tickbase_choke",
			"tickbase_rndm_type",
			"tickbase_rndm",
			"tickbase_rndm_2",
			"tickbase_sliders"
		}

		for iter_17_0 = 1, #var_17_2 do
			local var_17_5 = var_17_2[iter_17_0]

			var_17_0[var_17_5] = {}

			for iter_17_1 = 1, #var_17_3 do
				local var_17_6 = var_17_3[iter_17_1]
				local var_17_7 = var_17_1.builder[var_17_5] and var_17_1.builder[var_17_5][var_17_6]
				local var_17_8 = {}

				if var_17_7 ~= nil then
					for iter_17_2 = 1, #var_17_4 do
						local var_17_9 = var_17_4[iter_17_2]
						local var_17_10 = var_17_7[var_17_9]

						if var_17_10 ~= nil and var_17_10.get ~= nil then
							local var_17_11, var_17_12 = pcall(function()
								return var_17_10:get()
							end)

							if var_17_11 then
								var_17_8[var_17_9] = var_17_12
							end
						end
					end

					for iter_17_3 = 1, 8 do
						local var_17_13 = "tickbase_" .. iter_17_3
						local var_17_14 = var_17_7[var_17_13]

						if var_17_14 ~= nil and var_17_14.get ~= nil then
							local var_17_15, var_17_16 = pcall(function()
								return var_17_14:get()
							end)

							if var_17_15 then
								var_17_8[var_17_13] = var_17_16
							end
						end
					end
				end

				var_17_0[var_17_5][var_17_6] = var_17_8
			end
		end

		return var_17_0
	end,
	apply_tickbase_states = function(arg_20_0, arg_20_1)
		if type(arg_20_1) ~= "table" then
			return
		end

		local var_20_0 = arg_20_0.elements.angles

		if var_20_0 == nil or var_20_0.builder == nil then
			return
		end

		local var_20_1 = arg_20_0.globals.statements.states
		local var_20_2 = arg_20_0.globals.statements.teams
		local var_20_3 = {
			"tickbase",
			"tickbase_randomize",
			"tickbase_choke",
			"tickbase_rndm_type",
			"tickbase_rndm",
			"tickbase_rndm_2",
			"tickbase_sliders"
		}

		for iter_20_0 = 1, #var_20_1 do
			local var_20_4 = var_20_1[iter_20_0]
			local var_20_5 = arg_20_1[var_20_4]

			if type(var_20_5) == "table" then
				for iter_20_1 = 1, #var_20_2 do
					local var_20_6 = var_20_2[iter_20_1]
					local var_20_7 = var_20_5[var_20_6]
					local var_20_8 = var_20_0.builder[var_20_4] and var_20_0.builder[var_20_4][var_20_6]

					if type(var_20_7) == "table" and var_20_8 ~= nil then
						for iter_20_2 = 1, #var_20_3 do
							local var_20_9 = var_20_3[iter_20_2]
							local var_20_10 = var_20_7[var_20_9]
							local var_20_11 = var_20_8[var_20_9]

							if var_20_10 ~= nil and var_20_11 ~= nil and var_20_11.set ~= nil then
								pcall(function()
									var_20_11:set(var_20_10)
								end)
							end
						end

						for iter_20_3 = 1, 8 do
							local var_20_12 = "tickbase_" .. iter_20_3
							local var_20_13 = var_20_7[var_20_12]
							local var_20_14 = var_20_8[var_20_12]

							if var_20_13 ~= nil and var_20_14 ~= nil and var_20_14.set ~= nil then
								pcall(function()
									var_20_14:set(var_20_13)
								end)
							end
						end
					end
				end
			end
		end
	end,
	collect_body_yaw_states = function(arg_23_0)
		local var_23_0 = {}
		local var_23_1 = arg_23_0.elements.angles

		if var_23_1 == nil or var_23_1.builder == nil then
			return var_23_0
		end

		local var_23_2 = arg_23_0.globals.statements.states
		local var_23_3 = arg_23_0.globals.statements.teams
		local var_23_4 = {
			"body_yaw",
			"body_jitter",
			"inverter",
			"body_freestanding",
			"mode",
			"mode_ticks",
			"mode_random",
			"limit_mode",
			"left_limit",
			"right_limit",
			"tick_slider",
			"left_tick_limit",
			"right_tick_limit",
			"min",
			"max",
			"from",
			"to"
		}

		for iter_23_0 = 1, #var_23_2 do
			local var_23_5 = var_23_2[iter_23_0]

			var_23_0[var_23_5] = {}

			for iter_23_1 = 1, #var_23_3 do
				local var_23_6 = var_23_3[iter_23_1]
				local var_23_7 = var_23_1.builder[var_23_5] and var_23_1.builder[var_23_5][var_23_6]
				local var_23_8 = {}

				if var_23_7 ~= nil then
					for iter_23_2 = 1, #var_23_4 do
						local var_23_9 = var_23_4[iter_23_2]
						local var_23_10 = var_23_7[var_23_9]

						if var_23_10 ~= nil and var_23_10.get ~= nil then
							local var_23_11, var_23_12 = pcall(function()
								return var_23_10:get()
							end)

							if var_23_11 then
								var_23_8[var_23_9] = var_23_12
							end
						end
					end
				end

				var_23_0[var_23_5][var_23_6] = var_23_8
			end
		end

		return var_23_0
	end,
	apply_body_yaw_states = function(arg_25_0, arg_25_1)
		if type(arg_25_1) ~= "table" then
			return
		end

		local var_25_0 = arg_25_0.elements.angles

		if var_25_0 == nil or var_25_0.builder == nil then
			return
		end

		local var_25_1 = arg_25_0.globals.statements.states
		local var_25_2 = arg_25_0.globals.statements.teams
		local var_25_3 = {
			"body_yaw",
			"body_jitter",
			"inverter",
			"body_freestanding",
			"mode",
			"mode_ticks",
			"mode_random",
			"limit_mode",
			"left_limit",
			"right_limit",
			"tick_slider",
			"left_tick_limit",
			"right_tick_limit",
			"min",
			"max",
			"from",
			"to"
		}

		for iter_25_0 = 1, #var_25_1 do
			local var_25_4 = var_25_1[iter_25_0]
			local var_25_5 = arg_25_1[var_25_4]

			if type(var_25_5) == "table" then
				for iter_25_1 = 1, #var_25_2 do
					local var_25_6 = var_25_2[iter_25_1]
					local var_25_7 = var_25_5[var_25_6]
					local var_25_8 = var_25_0.builder[var_25_4] and var_25_0.builder[var_25_4][var_25_6]

					if type(var_25_7) == "table" and var_25_8 ~= nil then
						for iter_25_2 = 1, #var_25_3 do
							local var_25_9 = var_25_3[iter_25_2]
							local var_25_10 = var_25_7[var_25_9]
							local var_25_11 = var_25_8[var_25_9]

							if var_25_10 ~= nil and var_25_11 ~= nil and var_25_11.set ~= nil then
								pcall(function()
									var_25_11:set(var_25_10)
								end)
							end
						end
					end
				end
			end
		end
	end,
	build_preset_blob = function(arg_27_0)
		local var_27_0 = arg_27_0:setup():save()
		local var_27_1 = db.STARSYNC_WATERMARK_X
		local var_27_2 = db.STARSYNC_WATERMARK_Y
		local var_27_3 = arg_27_0.watermark_runtime

		if var_27_3 ~= nil and var_27_3.position ~= nil then
			local var_27_4 = var_27_3.position

			if var_27_4.x ~= 0 or var_27_4.y ~= 0 then
				var_27_1 = var_27_4.x
				var_27_2 = var_27_4.y
			end
		end

		local var_27_5 = {
			schema = 2,
			build = arg_27_0.preset_build,
			format = arg_27_0.preset_format,
			author = arg_27_0.globals.username,
			date = common.get_date("%m/%d %H:%M"),
			beta_config = var_0_23.encode(msgpack.pack(var_27_0)),
			tickbase_states = arg_27_0:collect_tickbase_states(),
			body_yaw_states = arg_27_0:collect_body_yaw_states(),
			watermark = {
				x = var_27_1,
				y = var_27_2
			}
		}

		return var_0_23.encode(msgpack.pack(var_27_5))
	end,
	seed_system_presets = function(arg_28_0)
		local var_28_0
		local var_28_1 = false

		for iter_28_0 = 1, #arg_28_0.system_presets do
			local var_28_2 = arg_28_0.system_presets[iter_28_0]
			local var_28_3 = arg_28_0.system_preset_data and arg_28_0.system_preset_data[var_28_2]

			if type(var_28_3) == "string" and var_28_3 ~= "" then
				if arg_28_0.database[var_28_2] ~= var_28_3 then
					arg_28_0.database[var_28_2] = var_28_3
					var_28_1 = true
				end
			else
				if var_28_0 == nil then
					var_28_0 = arg_28_0:build_preset_blob()
				end

				if arg_28_0.database[var_28_2] == nil then
					arg_28_0.database[var_28_2] = var_28_0
					var_28_1 = true
				end
			end
		end

		if var_28_1 then
			arg_28_0:save_database()
		end
	end,
	build_legacy_setup = function(arg_29_0)
		local var_29_0 = {}
		local var_29_1 = arg_29_0.elements.angles
		local var_29_2 = arg_29_0.globals.statements.states
		local var_29_3 = arg_29_0.globals.statements.teams
		local var_29_4 = arg_29_0.elements.other

		var_29_0[#var_29_0 + 1] = var_29_1.break_lc.state
		var_29_0[#var_29_0 + 1] = var_29_1.break_lc.hide_shots
		var_29_0[#var_29_0 + 1] = var_29_1.break_lc.disable_on_grenade
		var_29_0[#var_29_0 + 1] = var_29_1.hotkeys
		var_29_0[#var_29_0 + 1] = var_29_1.options

		for iter_29_0 = 1, #var_29_2 do
			local var_29_5 = var_29_2[iter_29_0]

			for iter_29_1 = 1, #var_29_3 do
				local var_29_6 = var_29_3[iter_29_1]

				var_29_0[#var_29_0 + 1] = var_29_1.builder[var_29_5][var_29_6]
			end
		end

		if var_29_4 ~= nil and var_29_4.elements ~= nil then
			var_29_0[#var_29_0 + 1] = var_29_4.elements

			local var_29_7 = var_29_4.elements.log_events

			if var_29_7 ~= nil then
				var_29_0[#var_29_0 + 1] = var_29_7.console_color
				var_29_0[#var_29_0 + 1] = var_29_7.console_purchases
				var_29_0[#var_29_0 + 1] = var_29_7.console_logs
				var_29_0[#var_29_0 + 1] = var_29_7.new_style_color
				var_29_0[#var_29_0 + 1] = var_29_7.new_logs
			end
		end

		local var_29_8 = arg_29_0.elements.global and arg_29_0.elements.global.customization and arg_29_0.elements.global.customization.watermark_gear

		if var_29_8 ~= nil then
			var_29_0[#var_29_0 + 1] = var_29_8
		end

		return var_29_0
	end,
	legacy_setup = function(arg_30_0)
		return var_0_1.setup(arg_30_0:build_legacy_setup(), true)
	end,
	build_aa_setup = function(arg_31_0)
		return {
			arg_31_0.elements.angles
		}
	end,
	apply_schema2_nested_fields = function(arg_32_0, arg_32_1)
		if type(arg_32_1) ~= "table" then
			return
		end

		local var_32_0 = arg_32_1[1]

		if type(var_32_0) == "table" and type(var_32_0.break_lc) == "table" then
			local var_32_1 = var_32_0.break_lc
			local var_32_2 = arg_32_0.elements.angles and arg_32_0.elements.angles.break_lc

			if var_32_2 ~= nil then
				if var_32_1.state ~= nil and var_32_2.state ~= nil and var_32_2.state.set ~= nil then
					pcall(function()
						var_32_2.state:set(var_32_1.state)
					end)
				end

				if var_32_1.hide_shots ~= nil and var_32_2.hide_shots ~= nil and var_32_2.hide_shots.set ~= nil then
					pcall(function()
						var_32_2.hide_shots:set(var_32_1.hide_shots)
					end)
				end

				if var_32_1.disable_on_grenade ~= nil and var_32_2.disable_on_grenade ~= nil and var_32_2.disable_on_grenade.set ~= nil then
					pcall(function()
						var_32_2.disable_on_grenade:set(var_32_1.disable_on_grenade)
					end)
				end
			end
		end

		local var_32_3 = arg_32_1[#arg_32_1]
		local var_32_4 = arg_32_0.elements.global and arg_32_0.elements.global.customization and arg_32_0.elements.global.customization.watermark_gear

		if type(var_32_3) == "table" and var_32_4 ~= nil then
			for iter_32_0, iter_32_1 in pairs(var_32_3) do
				local var_32_5 = var_32_4[iter_32_0]

				if iter_32_1 ~= nil and var_32_5 ~= nil and var_32_5.set ~= nil then
					pcall(function()
						var_32_5:set(iter_32_1)
					end)
				end
			end
		end
	end,
	build_setup = function(arg_37_0)
		local var_37_0 = arg_37_0:build_aa_setup()
		local var_37_1 = arg_37_0.elements.other

		if var_37_1 ~= nil and var_37_1.elements ~= nil then
			var_37_0[#var_37_0 + 1] = var_37_1.elements

			local var_37_2 = var_37_1.elements.log_events

			if var_37_2 ~= nil then
				var_37_0[#var_37_0 + 1] = var_37_2.console_color
				var_37_0[#var_37_0 + 1] = var_37_2.console_purchases
				var_37_0[#var_37_0 + 1] = var_37_2.console_logs
				var_37_0[#var_37_0 + 1] = var_37_2.new_style_color
				var_37_0[#var_37_0 + 1] = var_37_2.new_logs
			end
		end

		local var_37_3 = arg_37_0.elements.global and arg_37_0.elements.global.customization and arg_37_0.elements.global.customization.watermark_gear

		if var_37_3 ~= nil then
			var_37_0[#var_37_0 + 1] = var_37_3
		end

		return var_37_0
	end,
	setup = function(arg_38_0)
		return var_0_1.setup(arg_38_0:build_setup(), true)
	end,
	clean = function(arg_39_0, arg_39_1)
		return string.gsub(string.gsub(arg_39_1, "^%s+", ""), "%s+$", "")
	end,
	empty = function(arg_40_0, arg_40_1)
		return arg_40_0:clean(arg_40_1) == ""
	end,
	decode_preset_blob = function(arg_41_0, arg_41_1)
		local var_41_0 = msgpack.unpack(var_0_23.decode(arg_41_1))

		assert(type(var_41_0) == "table", "not a table")
		assert(var_41_0.build == arg_41_0.preset_build, "wrong build")
		assert(var_41_0.format == arg_41_0.preset_format, "wrong format")
		assert(type(var_41_0.beta_config) == "string", "missing beta config")

		local var_41_1 = msgpack.unpack(var_0_23.decode(var_41_0.beta_config))

		return var_41_0, var_41_1
	end,
	save_database = function(arg_42_0)
		db[arg_42_0.database_key] = arg_42_0.database
	end,
	is_system_preset = function(arg_43_0, arg_43_1)
		for iter_43_0 = 1, #arg_43_0.system_presets do
			if arg_43_0.system_presets[iter_43_0] == arg_43_1 then
				return true
			end
		end

		return false
	end,
	is_separator = function(arg_44_0, arg_44_1)
		return arg_44_1 == arg_44_0.separator
	end,
	get_selected_name = function(arg_45_0)
		local var_45_0 = arg_45_0.elements.global.configs.list

		return var_45_0:list()[var_45_0:get()]
	end,
	get_configs = function(arg_46_0)
		arg_46_0:seed_system_presets()

		local var_46_0 = {}
		local var_46_1 = {}

		for iter_46_0 = 1, #arg_46_0.system_presets do
			var_46_0[#var_46_0 + 1] = arg_46_0.system_presets[iter_46_0]
		end

		for iter_46_1, iter_46_2 in pairs(arg_46_0.database) do
			if not arg_46_0:is_system_preset(iter_46_1) then
				var_46_1[#var_46_1 + 1] = iter_46_1
			end
		end

		table.sort(var_46_1)

		if #var_46_1 > 0 then
			var_46_0[#var_46_0 + 1] = arg_46_0.separator

			for iter_46_3 = 1, #var_46_1 do
				var_46_0[#var_46_0 + 1] = var_46_1[iter_46_3]
			end
		end

		return var_46_0
	end,
	disabler = function(arg_47_0)
		local var_47_0 = arg_47_0:get_selected_name() or ""
		local var_47_1 = arg_47_0:is_system_preset(var_47_0)
		local var_47_2 = arg_47_0:is_separator(var_47_0)
		local var_47_3 = arg_47_0.elements.global.configs

		var_47_3.save:disabled(var_47_1 or var_47_2)
		var_47_3.delete:disabled(var_47_1 or var_47_2)
		var_47_3.import:disabled(var_47_2)
		var_47_3.export:disabled(var_47_1 or var_47_2)
		var_47_3.load:disabled(var_47_2 or var_47_0 == "")
	end,
	update_config_info = function(arg_48_0, arg_48_1)
		local var_48_0 = arg_48_0.elements.global.configs.info

		if var_48_0 ~= nil then
			var_48_0:visibility(false)
		end
	end,
	update_input = function(arg_49_0)
		local var_49_0 = arg_49_0:get_selected_name()

		if var_49_0 ~= nil and not arg_49_0:is_separator(var_49_0) then
			arg_49_0.elements.global.configs.input:set(var_49_0)
		end
	end,
	preset_feedback = function(arg_50_0, arg_50_1, arg_50_2)
		common.add_event(arg_50_1, arg_50_2 and "check" or "ban")

		if arg_50_2 then
			if cvar.playvol ~= nil then
				cvar.playvol:call("ui\\beepclear", 1)
			elseif cvar.play ~= nil then
				cvar.play:call("ui\\beepclear")
			end
		elseif cvar.playvol ~= nil then
			cvar.playvol:call("ui\\weapon_cant_buy", 1)
		elseif cvar.play ~= nil then
			cvar.play:call("ui\\weapon_cant_buy")
		end
	end,
	create = function(arg_51_0, arg_51_1)
		if arg_51_0:empty(arg_51_1) then
			return arg_51_0:preset_feedback("Failed to create preset. (Invalid name)", false)
		end

		if arg_51_0.database[arg_51_1] ~= nil then
			return arg_51_0:preset_feedback("Failed to create preset. (Already exists)", false)
		end

		if arg_51_0:is_system_preset(arg_51_1) then
			return arg_51_0:preset_feedback("Failed to create preset. (Selected is system)", false)
		end

		local var_51_0, var_51_1 = pcall(function()
			return arg_51_0:build_preset_blob()
		end)

		if not var_51_0 then
			return arg_51_0:preset_feedback("Failed to create preset. (Encode failure)", false)
		end

		arg_51_0.database[arg_51_1] = var_51_1

		arg_51_0:save_database()

		local var_51_2 = arg_51_0:get_configs()

		arg_51_0.elements.global.configs.list:update(var_51_2)

		for iter_51_0 = 1, #var_51_2 do
			if var_51_2[iter_51_0] == arg_51_1 then
				arg_51_0.elements.global.configs.list:set(iter_51_0)

				break
			end
		end

		arg_51_0:update_input()
		arg_51_0:disabler()
		arg_51_0:preset_feedback("Preset created successfully", true)
	end,
	save = function(arg_53_0)
		local var_53_0 = arg_53_0:get_selected_name()

		if var_53_0 == nil or var_53_0 == "" then
			return arg_53_0:preset_feedback("Failed to save preset. (Invalid selection)", false)
		end

		if arg_53_0:is_system_preset(var_53_0) or arg_53_0:is_separator(var_53_0) then
			return arg_53_0:preset_feedback("Cannot modify system preset", false)
		end

		local var_53_1, var_53_2 = pcall(function()
			return arg_53_0:build_preset_blob()
		end)

		if not var_53_1 then
			return arg_53_0:preset_feedback("Failed to save preset. (Encode failure)", false)
		end

		arg_53_0.database[var_53_0] = var_53_2

		arg_53_0:save_database()
		arg_53_0.elements.global.configs.list:update(arg_53_0:get_configs())
		arg_53_0:update_input()
		arg_53_0:disabler()
		arg_53_0:preset_feedback("Preset saved successfully", true)
	end,
	load = function(arg_55_0)
		local var_55_0 = arg_55_0:get_selected_name()

		if var_55_0 == nil or var_55_0 == "" or arg_55_0:is_separator(var_55_0) then
			return arg_55_0:preset_feedback("Failed to load preset. (Invalid selection)", false)
		end

		local var_55_1 = arg_55_0.database[var_55_0]

		if arg_55_0:is_system_preset(var_55_0) and arg_55_0.system_preset_data ~= nil and arg_55_0.system_preset_data[var_55_0] ~= nil then
			var_55_1 = arg_55_0.system_preset_data[var_55_0]
			arg_55_0.database[var_55_0] = var_55_1

			arg_55_0:save_database()
		end

		if var_55_1 == nil then
			return arg_55_0:preset_feedback("Failed to load preset. (Doesn't exist)", false)
		end

		local var_55_2, var_55_3, var_55_4 = pcall(function()
			return arg_55_0:decode_preset_blob(var_55_1)
		end)

		if not var_55_2 then
			return arg_55_0:preset_feedback("Failed to initialize preset. (Wrong build)", false)
		end

		if var_55_3.schema == 2 then
			arg_55_0:setup():load(var_55_4)
			arg_55_0:apply_schema2_nested_fields(var_55_4)
		else
			arg_55_0:legacy_setup():load(var_55_4)
		end

		arg_55_0:apply_tickbase_states(var_55_3.tickbase_states)
		arg_55_0:apply_body_yaw_states(var_55_3.body_yaw_states)

		local var_55_5 = var_55_3.watermark

		if type(var_55_5) == "table" and var_55_5.x ~= nil and var_55_5.y ~= nil then
			db.STARSYNC_WATERMARK_X = var_55_5.x
			db.STARSYNC_WATERMARK_Y = var_55_5.y

			if arg_55_0.watermark_runtime ~= nil then
				arg_55_0.watermark_runtime.loaded_x = var_55_5.x
				arg_55_0.watermark_runtime.loaded_y = var_55_5.y
				arg_55_0.watermark_runtime.pos_loaded = true
			end
		end

		arg_55_0:update_input()
		arg_55_0:disabler()
		arg_55_0:preset_feedback("Preset loaded successfully", true)
	end,
	delete = function(arg_57_0)
		local var_57_0 = arg_57_0:get_selected_name()

		if var_57_0 == nil or var_57_0 == "" then
			return arg_57_0:preset_feedback("Failed to delete preset. (Invalid selection)", false)
		end

		if arg_57_0:is_system_preset(var_57_0) or arg_57_0:is_separator(var_57_0) then
			return arg_57_0:preset_feedback("Cannot delete system preset", false)
		end

		if arg_57_0.database[var_57_0] == nil then
			return arg_57_0:preset_feedback("Failed to delete preset. (Doesn't exist)", false)
		end

		arg_57_0.database[var_57_0] = nil

		arg_57_0:save_database()

		local var_57_1 = arg_57_0:get_configs()

		arg_57_0.elements.global.configs.list:update(var_57_1)

		if #var_57_1 > 0 then
			arg_57_0.elements.global.configs.list:set(1)
		end

		arg_57_0:update_input()
		arg_57_0:disabler()
		arg_57_0:preset_feedback("Preset deleted successfully", true)
	end,
	export = function(arg_58_0)
		local var_58_0 = arg_58_0:get_selected_name()

		if var_58_0 == nil or var_58_0 == "" then
			return arg_58_0:preset_feedback("Failed to export preset. (Invalid selection)", false)
		end

		if arg_58_0:is_system_preset(var_58_0) or arg_58_0:is_separator(var_58_0) then
			return arg_58_0:preset_feedback("Cannot export system preset", false)
		end

		local var_58_1 = arg_58_0.database[var_58_0]

		if var_58_1 == nil then
			return arg_58_0:preset_feedback("Failed to export preset. (Doesn't exist)", false)
		end

		var_0_31.set(var_58_1)
		arg_58_0:preset_feedback("Preset exported to clipboard", true)
	end,
	import = function(arg_59_0, arg_59_1)
		if arg_59_0:empty(arg_59_1) then
			return arg_59_0:preset_feedback("Failed to import preset. (Invalid name)", false)
		end

		if arg_59_0.database[arg_59_1] ~= nil then
			return arg_59_0:preset_feedback("Failed to import preset. (Already exists)", false)
		end

		if arg_59_0:is_system_preset(arg_59_1) then
			return arg_59_0:preset_feedback("Type a new cfg name, then click Import", false)
		end

		local var_59_0 = var_0_31.get()

		if not pcall(function()
			arg_59_0:decode_preset_blob(var_59_0)
		end) then
			return arg_59_0:preset_feedback("Failed to import preset. (Wrong build)", false)
		end

		arg_59_0.database[arg_59_1] = var_59_0

		arg_59_0:save_database()

		local var_59_1 = arg_59_0:get_configs()

		arg_59_0.elements.global.configs.list:update(var_59_1)

		for iter_59_0 = 1, #var_59_1 do
			if var_59_1[iter_59_0] == arg_59_1 then
				arg_59_0.elements.global.configs.list:set(iter_59_0)

				break
			end
		end

		arg_59_0:update_input()
		arg_59_0:disabler()
		arg_59_0:preset_feedback("Preset imported successfully", true)
	end,
	init = function(arg_61_0)
		local var_61_0 = "•"
		local var_61_1
		local var_61_2 = {}
		local var_61_3 = arg_61_0.string:format("user", "", 2, 2, 0)
		local var_61_4
		local var_61_5 = {}
		local var_61_6 = var_0_1.create(var_61_3, "Presets", 1)

		var_61_5.warning = var_61_6:label("\a[warn]   \rThe script is a work in progress and some features may not work as intended.")
		var_61_5.list = var_61_6:list("", {})
		var_61_5.input = var_61_6:input("", "my new p fig!")
		var_61_5.info = var_61_6:label("")

		var_61_5.info:visibility(false)

		var_61_5.create = var_61_6:button(arg_61_0.string:format("clone", "", 2, 0, 0), function()
			arg_61_0:create(var_61_5.input:get())
		end, true)
		var_61_5.load = var_61_6:button(arg_61_0.string:format("eye", "", 2, 0, 0), function()
			arg_61_0:load()
		end, true)
		var_61_5.import = var_61_6:button(arg_61_0.string:format("paste", "", 2, 0, 0), function()
			arg_61_0:import(var_61_5.input:get())
		end, true)
		var_61_5.export = var_61_6:button(arg_61_0.string:format("clipboard", "", 2, 0, 0), function()
			arg_61_0:export()
		end, true)
		var_61_5.save = var_61_6:button(arg_61_0.string:format("floppy-disk", "", 2, 0, 0, "\a4CAF50FF"), function()
			arg_61_0:save()
		end, true)
		var_61_5.delete = var_61_6:button(arg_61_0.string:format("trash", "", 2, 0, 0, "\aF44336FF"), function()
			arg_61_0:delete()
		end, true)

		var_61_5.create:tooltip("Create\n\n\a{Small Text}Creates a new preset with the name you enter in the input.")
		var_61_5.load:tooltip("Load\n\n\a{Small Text}Loads the selected preset.")
		var_61_5.import:tooltip("Import\n\n\a{Small Text}Write the cfg name in the input, then click Import.\nDo not click Create for clipboard configs — Create only makes a new local preset.")
		var_61_5.export:tooltip("Export\n\n\a{Small Text}Exports the selected user preset to the clipboard.")
		var_61_5.save:tooltip("Save\n\n\a{Small Text}Saves your current settings into the selected user preset.")
		var_61_5.delete:tooltip("Delete\n\n\a{Small Text}Deletes the selected user preset permanently.")

		local function var_61_7(arg_68_0)
			local var_68_0 = arg_61_0:get_configs()

			arg_68_0:update(var_68_0)

			if #var_68_0 > 0 and arg_68_0:get() == 0 then
				arg_68_0:set(1)
			end

			arg_61_0:update_input()
			arg_61_0:update_config_info(arg_61_0:get_selected_name())
			arg_61_0:disabler()
		end

		var_61_5.list:set_callback(function(arg_69_0)
			local var_69_0 = arg_69_0:list()
			local var_69_1 = var_69_0[arg_69_0:get()]

			if arg_61_0:is_separator(var_69_1 or "") then
				local var_69_2 = arg_69_0:get() + 1

				if var_69_2 > #var_69_0 then
					var_69_2 = arg_69_0:get() - 1
				end

				if var_69_2 >= 1 and var_69_2 <= #var_69_0 then
					arg_69_0:set(var_69_2)

					return
				end
			end

			arg_61_0:update_input()
			arg_61_0:update_config_info(var_69_1)
			arg_61_0:disabler()
		end)
		utils.execute_after(0.2, var_61_7, var_61_5.list)

		var_61_2.configs = var_61_5

		local var_61_8
		local var_61_9 = {}
		local var_61_10 = var_0_1.create(var_61_3, "About user", 2)

		var_61_9.user_info = var_61_10:label(arg_61_0.string:format("user-check", "Welcome back, \v" .. common.get_username() .. "\r !", 0, 10, 2, "\a{Small Text}"))
		var_61_9.version = var_61_10:label(arg_61_0.string:format("send-back", "Build: \a97AFE4FFBeta\aDEFAULT", 0, 10, 2, "\a{Small Text}"))
		var_61_9.project = var_61_10:label(arg_61_0.string:format("stars", "Project: \vS t a r $ y n c \aDEFAULT", 0, 10, 2, "\a{Small Text}"))
		var_61_9.author = var_61_10:label(arg_61_0.string:format("users-rays", "Authors of script: \vExt & Nofan", 2, 10, 0, "\a{Small Text}"))
		var_61_2.information = var_61_9

		local var_61_11
		local var_61_12 = {}
		local var_61_13 = var_0_1.create(var_61_3, "Socials", 2)

		var_61_12.youtube_nofan = var_61_13:button("  Nofan", function()
			panorama.SteamOverlayAPI.OpenExternalBrowserURL("https://www.youtube.com/@nofanking")
		end, true)
		var_61_12.youtube_ext = var_61_13:button("  Ext", function()
			panorama.SteamOverlayAPI.OpenExternalBrowserURL("https://www.youtube.com/@ext1337")
		end, true)
		var_61_12.discord = var_61_13:button("  StarSync", function()
			panorama.SteamOverlayAPI.OpenExternalBrowserURL("https://discord.gg/xjNbg699kP")
		end, true)
		var_61_2.socials = var_61_12

		local var_61_14
		local var_61_15 = {
			watermark = var_0_1.create(var_61_3, "Customization", 2):label(arg_61_0.string:format("layer-plus", "Watermark", 0, 10, 2, "\a{Small Text}"))
		}
		local var_61_16 = var_61_15.watermark:create()

		var_61_15.watermark_gear = {
			font = var_61_16:combo(arg_61_0.string:format("object-subtract", "Font", 0, 10, 2), {
				"Default",
				"Bold",
				"Console",
				"Pixel"
			}),
			mode = var_61_16:selectable(arg_61_0.string:format("layer-plus", "Mods", 0, 10, 2), {
				"Rainbow",
				"Encode",
				"Pulse"
			}),
			position = var_61_16:combo(arg_61_0.string:format("objects-align-top", "Position", 0, 10, 2), {
				"Top",
				"Left",
				"Right",
				"Bottom"
			}),
			input = var_61_16:input(arg_61_0.string:format("wand-magic-sparkles", "Text", 0, 10, 2), "starsync [BETA]"),
			accent_color = var_61_16:color_picker(arg_61_0.string:format("angles-right", "Main Accent", 0, 10, 2), {
				Static = {
					color(255, 255, 255, 255)
				},
				Gradient = {
					color(255, 255, 255, 255),
					color(255, 255, 255, 50)
				}
			}),
			parts_color = var_61_16:color_picker(arg_61_0.string:format("palette", "Prefix / Build", 0, 10, 2), {
				Prefix = {
					color(150, 200, 60, 255)
				},
				Build = {
					color(255, 64, 64, 255)
				}
			})
		}

		var_61_15.watermark_gear.input:tooltip("Supports custom commands inside the watermark text.\n\n\a{Small Text}Available: prefix=, main=, build=\n\nExample: prefix=StarSync main=Private build=[BETA]\nIf no command is used, the full text is treated as main.")

		var_61_2.customization = var_61_15
		arg_61_0.elements.global = var_61_2

		local var_61_17
		local var_61_18 = {}
		local var_61_19 = arg_61_0.string:format("stars", "", 2, 2, 0)
		local var_61_20 = var_0_1.create(var_61_19, "Selection", 1)
		local var_61_21 = var_0_1.create(var_61_19, "Builder", 1)
		local var_61_22 = var_0_1.create(var_61_19, "Tickbase", 1)
		local var_61_23 = var_0_1.create(var_61_19, "Hotkeys", 2)
		local var_61_24 = var_0_1.create(var_61_19, "Options", 2)

		var_61_18.teams = var_61_20:slider(arg_61_0.string:format("users", "Team", 2, 8, 2), 1, 2, 1, 1, function(arg_73_0)
			if arg_73_0 == 1 then
				return " \aFF4040FF   T \aDEFAULT"
			else
				return "\a97AFE4FF CT \aDEFAULT"
			end
		end)

		local var_61_25 = {}

		for iter_61_0, iter_61_1 in ipairs(arg_61_0.globals.statements.states) do
			var_61_25[iter_61_0] = arg_61_0.string:format(var_61_0, iter_61_1, 2, 5, 2, var_0_1.get_style()["Text Preview"])
		end

		var_61_18.condition = var_61_21:combo(arg_61_0.string:format("list", "States", 2, 8, 2), arg_61_0.globals.statements.states)

		local var_61_26
		local var_61_27 = {}
		local var_61_28
		local var_61_29 = {
			state = var_61_22:selectable(arg_61_0.string:format("burst", "Break LC", 2, 5, 2, "\a9ca7e1ff"), var_61_25)
		}
		local var_61_30 = var_61_29.state:create()

		var_61_29.hide_shots = var_61_30:combo(arg_61_0.string:format("champagne-glasses", "Hide Shots", 2, 5, 2), {
			"Favor Fire Rate",
			"Favor Fake Lag",
			"Break LC"
		})
		var_61_29.disable_on_grenade = var_61_30:switch(arg_61_0.string:format("bomb", "Disable on Grenade", 2, 5, 2))

		var_61_29.disable_on_grenade:tooltip("Disables defensive when holding a grenade, so you can throw it without issues.")

		var_61_18.break_lc = var_61_29

		local var_61_31 = arg_61_0.globals.statements.states
		local var_61_32 = arg_61_0.globals.statements.teams

		for iter_61_2 = 1, #var_61_31 do
			local var_61_33 = var_61_31[iter_61_2]

			var_61_27[var_61_33] = {}

			for iter_61_3 = 1, #var_61_32 do
				local var_61_34 = var_61_32[iter_61_3]

				var_61_27[var_61_33][var_61_34] = {}

				local var_61_35 = var_61_27[var_61_33][var_61_34]

				var_61_35.yaw = var_61_21:slider(arg_61_0.string:format("gamepad-modern", "Mode", 1, 8, 2), 0, 1, 0, nil, function(arg_74_0)
					if arg_74_0 == 0 then
						return "1-Way"
					else
						return "2-Way"
					end
				end):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_18.condition,
					"Manuals",
					true
				})
				var_61_35.yaw_offset = var_61_21:slider(arg_61_0.string:format("⤷", "Offset", 12, 5, 0), -180, 180, 0):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					0
				}, {
					var_61_18.condition,
					"Manuals",
					true
				})

				local var_61_36 = var_61_35.yaw:create()

				var_61_35.left_yaw = var_61_36:slider(arg_61_0.string:format("angles-right", "Left Offset", 0, 10, 0), -180, 180, 0, 1, "°"):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					1
				}, {
					var_61_18.condition,
					"Manuals",
					true
				})
				var_61_35.right_yaw = var_61_36:slider(arg_61_0.string:format("angles-right", "Right Offset", 0, 10, 0), -180, 180, 0, 1, "°"):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					1
				}, {
					var_61_18.condition,
					"Manuals",
					true
				})
				var_61_35.yaw_random = var_61_36:slider(arg_61_0.string:format("angle-right", "\a{Small Text}Randomization", 20, 10, 0, "\a{Small Text}"), 0, 100, 0, 1, "%"):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					1
				}, {
					var_61_18.condition,
					"Manuals",
					true
				})
				var_61_35.delay_mode = var_61_36:combo(arg_61_0.string:format("merge", "Method", 2, 5, 0), {
					"Disabled",
					"Default",
					"Random",
					"Ways"
				}):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					1
				}, {
					var_61_18.condition,
					"Manuals",
					true
				})
				var_61_35.delay_default = var_61_36:slider(arg_61_0.string:format("angles-right", "Delay", 0, 10, 0), 1, 20, 1, nil, "t"):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					1
				}, {
					var_61_18.condition,
					"Manuals",
					true
				}, {
					var_61_35.delay_mode,
					function()
						return var_61_35.delay_mode:get() == "Default"
					end
				})
				var_61_35.delay_random_min = var_61_36:slider(arg_61_0.string:format("angles-right", "Delay [1]", 0, 10, 0), 1, 20, 1, nil, "t"):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					1
				}, {
					var_61_18.condition,
					"Manuals",
					true
				}, {
					var_61_35.delay_mode,
					function()
						return var_61_35.delay_mode:get() == "Random"
					end
				})
				var_61_35.delay_random_max = var_61_36:slider(arg_61_0.string:format("angles-right", "Delay [2]", 0, 10, 0), 1, 20, 3, nil, "t"):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					1
				}, {
					var_61_18.condition,
					"Manuals",
					true
				}, {
					var_61_35.delay_mode,
					function()
						return var_61_35.delay_mode:get() == "Random"
					end
				})
				var_61_35.delay_slider_create = var_61_36:slider(arg_61_0.string:format("list", "Delay Sliders", 0, 10, 0), 2, 10, 3):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					1
				}, {
					var_61_18.condition,
					"Manuals",
					true
				}, {
					var_61_35.delay_mode,
					function()
						return var_61_35.delay_mode:get() == "Ways"
					end
				})

				for iter_61_4 = 1, 10 do
					var_61_35["delay_" .. iter_61_4] = var_61_36:slider(arg_61_0.string:format("angles-right", tostring(iter_61_4), 14 + 5 * iter_61_4, 10, 0), 1, 20, 1, nil, "t"):depend({
						var_61_18.condition,
						var_61_33
					}, {
						var_61_18.teams,
						iter_61_3
					}, {
						var_61_35.yaw,
						1
					}, {
						var_61_18.condition,
						"Manuals",
						true
					}, {
						var_61_35.delay_mode,
						function()
							return var_61_35.delay_mode:get() == "Ways"
						end
					}, {
						var_61_35.delay_slider_create,
						function()
							return iter_61_4 <= 2 or var_61_35.delay_slider_create:get() >= iter_61_4
						end
					})
				end

				var_61_35.delay_randomize = var_61_36:button(arg_61_0.string:format("shuffle", "Randomize", 2, 5, 2), function()
					for iter_81_0 = 1, 10 do
						var_61_35["delay_" .. iter_81_0]:set(var_0_3(1, 20))
					end

					var_61_35.delay_slider_create:set(var_0_3(3, 10))
				end, true):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					1
				}, {
					var_61_18.condition,
					"Manuals",
					true
				}, {
					var_61_35.delay_mode,
					function()
						return var_61_35.delay_mode:get() == "Ways"
					end
				})
				var_61_35.delay_choke_tick = var_61_36:slider(arg_61_0.string:format("shuffle", "Choke tick", 2, 5, 0), 0, 100, 0, nil, "%"):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw,
					1
				}, {
					var_61_18.condition,
					"Manuals",
					true
				}, {
					var_61_35.delay_mode,
					function()
						return var_61_35.delay_mode:get() == "Ways"
					end
				})

				local var_61_37 = arg_61_0.globals.reference.antiaim.angles.yaw_modifier:list()

				var_61_35.yaw_modifier = var_61_21:combo(arg_61_0.string:format(var_61_0, "Yaw Modifier", 2, 10, 2), var_61_37):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				})
				var_61_35.modifier_offset = var_61_21:slider(arg_61_0.string:format("⤷", "Offset", 12, 5, 0), -180, 180, 0):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw_modifier,
					"Disabled",
					true
				})
				var_61_35.randomize_modifier = var_61_21:switch(arg_61_0.string:format("⤷", "Randomize", 12, 5, 0)):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.yaw_modifier,
					"Disabled",
					true
				})

				var_61_35.randomize_modifier:set_callback(function(arg_84_0)
					var_61_35.modifier_offset:disabled(arg_84_0:get() == true)
				end, true)

				local var_61_38 = var_61_35.randomize_modifier:create()

				var_61_35.randomize_mode = var_61_38:combo(arg_61_0.string:format("merge", "Method", 2, 5, 0), {
					"Default",
					"Ways"
				}):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.randomize_modifier,
					true
				}, {
					var_61_35.yaw_modifier,
					"Disabled",
					true
				})
				var_61_35.randomize_min = var_61_38:slider(arg_61_0.string:format("⤷", "Min. Offset", 10, 2, 0), -180, 180, 0):depend({
					var_61_35.randomize_mode,
					"Default"
				}, {
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.randomize_modifier,
					true
				}, {
					var_61_35.yaw_modifier,
					"Disabled",
					true
				})
				var_61_35.randomize_max = var_61_38:slider(arg_61_0.string:format("⤷", "Max. Offset", 10, 2, 0), -180, 180, 0):depend({
					var_61_35.randomize_mode,
					"Default"
				}, {
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.randomize_modifier,
					true
				}, {
					var_61_35.yaw_modifier,
					"Disabled",
					true
				})
				var_61_35.randomize_custom_sliders = var_61_38:slider(arg_61_0.string:format("⤷", "Ways", 10, 2, 0), 2, 10, 2):depend({
					var_61_35.randomize_mode,
					"Ways"
				}, {
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.randomize_modifier,
					true
				}, {
					var_61_35.yaw_modifier,
					"Disabled",
					true
				})

				for iter_61_5 = 1, 10 do
					var_61_35["randomize_" .. iter_61_5] = var_61_38:slider(arg_61_0.string:format("⤷", iter_61_5, 10 + 5 * iter_61_5, 2, 2), -180, 180, 0):depend({
						var_61_18.condition,
						var_61_33
					}, {
						var_61_18.teams,
						iter_61_3
					}, {
						var_61_35.randomize_modifier,
						true
					}, {
						var_61_35.yaw_modifier,
						"Disabled",
						true
					}, {
						var_61_35.randomize_mode,
						"Ways"
					}, {
						var_61_35.randomize_custom_sliders,
						function()
							return var_61_35.randomize_custom_sliders.value >= iter_61_5
						end
					})
				end

				var_61_35.randomize_mod_btn = var_61_38:button(arg_61_0.string:format("shuffle", "Shuffle", 2, 5, 2), function()
					local var_86_0 = var_61_35.randomize_custom_sliders:get()

					for iter_86_0 = 1, var_86_0 do
						var_61_35["randomize_" .. iter_86_0]:set(var_0_3(-50, 50))
					end
				end, true):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.randomize_modifier,
					true
				}, {
					var_61_35.yaw_modifier,
					"Disabled",
					true
				}, {
					var_61_35.randomize_mode,
					"Ways"
				})
				var_61_35.randomize_choke_tick = var_61_38:slider(arg_61_0.string:format("shuffle", "Choke tick", 2, 5, 0), 0, 100, 0, nil, "%"):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.randomize_modifier,
					true
				}, {
					var_61_35.yaw_modifier,
					"Disabled",
					true
				}, {
					var_61_35.randomize_mode,
					"Ways"
				})
				var_61_35.randomize_mod_reset = var_61_38:button(arg_61_0.string:format("rotate-left", "Reset", 2, 5, 2), function()
					var_61_35.randomize_custom_sliders:reset()

					for iter_87_0 = 1, 10 do
						var_61_35["randomize_" .. iter_87_0]:reset()
					end
				end, true):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_35.randomize_modifier,
					true
				}, {
					var_61_35.yaw_modifier,
					"Disabled",
					true
				}, {
					var_61_35.randomize_mode,
					"Ways"
				})
				var_61_35.body_yaw = var_61_21:switch(arg_61_0.string:format(var_61_0, "Body Yaw", 2, 9, 2), false):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				})

				local var_61_39 = var_61_35.body_yaw:create()

				var_61_35.body_jitter = var_61_39:switch(arg_61_0.string:format("arrows-retweet", "Jitter", 2, 6, 2), true):depend({
					var_61_35.body_yaw,
					true
				})
				var_61_35.inverter = var_61_39:switch(arg_61_0.string:format("arrow-rotate-right", "Inverter", 2, 6, 2), false):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.delay_mode,
					"Disabled"
				}, {
					var_61_35.body_jitter,
					false
				})
				var_61_35.body_freestanding = var_61_39:combo(arg_61_0.string:format("arrow-right-arrow-left", "Freestanding", 2, 6, 2), {
					"Disabled",
					"Default",
					"Reversed"
				}):depend({
					var_61_35.body_yaw,
					true
				})

				var_61_35.delay_mode:set_callback(function(arg_88_0)
					local var_88_0 = arg_88_0:get()
					local var_88_1 = var_88_0 ~= "Disabled"
					local var_88_2 = var_88_0 ~= "Disabled"

					var_61_35.body_jitter:disabled(var_88_1)
					var_61_35.inverter:disabled(var_88_2)
				end, true)

				var_61_35.mode = var_61_39:combo(arg_61_0.string:format("bring-forward", "Mode Jitter", 2, 6, 2), {
					"Static",
					"Tick",
					"Random"
				}):depend({
					var_61_35.body_yaw,
					true
				})
				var_61_35.mode_ticks = var_61_39:slider(arg_61_0.string:format("clock", "Ticks", 10, 2, 2), 4, 16, 4, 1, "t"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.mode,
					"Tick"
				})
				var_61_35.mode_random = var_61_39:slider(arg_61_0.string:format("shuffle", "Random", 10, 2, 2), 2, 16, 2, 1, "x"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.mode,
					"Random"
				})
				var_61_35.limit_mode = var_61_39:combo(arg_61_0.string:format("angles-right", "Desync Type", 2, 6, 2), {
					"Static",
					"Tick",
					"Random",
					"From/To"
				}):depend({
					var_61_35.body_yaw,
					true
				})
				var_61_35.left_limit = var_61_39:slider(arg_61_0.string:format("left-long-to-line", "Left Limit", 10, 2, 2), 0, 60, 60, 1, "°"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.limit_mode,
					"Static"
				})
				var_61_35.right_limit = var_61_39:slider(arg_61_0.string:format("right-long-to-line", "Right Limit", 10, 2, 2), 0, 60, 60, 1, "°"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.limit_mode,
					"Static"
				})
				var_61_35.tick_slider = var_61_39:slider(arg_61_0.string:format("arrows-spin", "Ticks", 2, 6, 2), 1, 20, 4, 1, "t"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.limit_mode,
					"Tick"
				})
				var_61_35.left_tick_limit = var_61_39:slider(arg_61_0.string:format("left-long-to-line", "[1]", 10, 2, 2), 0, 60, 60, 1, "°"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.limit_mode,
					"Tick"
				})
				var_61_35.right_tick_limit = var_61_39:slider(arg_61_0.string:format("right-long-to-line", "[2]", 10, 2, 2), 0, 60, 60, 1, "°"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.limit_mode,
					"Tick"
				})
				var_61_35.min = var_61_39:slider(arg_61_0.string:format("left-long-to-line", "[1]", 10, 2, 2), 0, 60, 60, 1, "°"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.limit_mode,
					"Random"
				})
				var_61_35.max = var_61_39:slider(arg_61_0.string:format("right-long-to-line", "[2]", 10, 2, 2), 0, 60, 60, 1, "°"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.limit_mode,
					"Random"
				})
				var_61_35.from = var_61_39:slider(arg_61_0.string:format("left-long-to-line", "[1]", 10, 2, 2), 0, 60, 60, 1, "°"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.limit_mode,
					"From/To"
				})
				var_61_35.to = var_61_39:slider(arg_61_0.string:format("right-long-to-line", "[2]", 10, 2, 2), 0, 60, 60, 1, "°"):depend({
					var_61_35.body_yaw,
					true
				}, {
					var_61_35.limit_mode,
					"From/To"
				})
				var_61_35.copy = var_61_21:button(arg_61_0.string:format("copy", "Copy", 2, 5, 2), nil, true):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				})
				var_61_35.paste = var_61_21:button(arg_61_0.string:format("paste", "Paste", 2, 5, 2), nil, true):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				})
				var_61_35.send_to_opposite = var_61_21:button(arg_61_0.string:format("shuffle", "", 2, 0, 2), nil, true):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				})

				var_61_35.copy:tooltip("Copy current state into clipboard.")
				var_61_35.paste:tooltip("Imports data into selected state from clipboard.")
				var_61_35.send_to_opposite:tooltip("Sends current state settings\non another team (CT -> T, T -> CT)")

				var_61_35.tickbase = var_61_22:combo(arg_61_0.string:format("clock", "Tickbase", 2, 5, 2, "\aFF0000FF"), {
					"Neverlose",
					"Advanced"
				}):depend({
					var_61_18.condition,
					var_61_33
				}, {
					var_61_18.teams,
					iter_61_3
				}, {
					var_61_29.state,
					function()
						return var_61_29.state:get(iter_61_2)
					end
				})

				local var_61_40 = var_61_35.tickbase:create()

				var_61_35.tickbase_randomize = var_61_40:switch(arg_61_0.string:format("shuffle", "Randomize", 2, 5, 2), true):depend({
					var_61_35.tickbase,
					"Advanced"
				})
				var_61_35.tickbase_choke = var_61_40:slider(arg_61_0.string:format("angles-right", "Choke", 10, 2, 2), 2, 22, 16, nil, function(arg_90_0)
					return ({
						[2] = "Sharp",
						[22] = "Smooth"
					})[arg_90_0] or arg_90_0 .. "t"
				end):depend({
					var_61_35.tickbase,
					"Advanced"
				}, {
					var_61_35.tickbase_randomize,
					false
				})
				var_61_35.tickbase_rndm_type = var_61_40:combo(arg_61_0.string:format("sliders", "Type", 2, 2, 2), {
					"Default",
					"Ways"
				}):depend({
					var_61_35.tickbase,
					"Advanced"
				}, {
					var_61_35.tickbase_randomize,
					true
				})
				var_61_35.tickbase_rndm = var_61_40:slider(arg_61_0.string:format("angles-right", "[1]", 10, 2, 2), 2, 22, 16, nil, function(arg_91_0)
					return ({
						[2] = "Sharp",
						[22] = "Smooth"
					})[arg_91_0] or arg_91_0 .. "t"
				end):depend({
					var_61_35.tickbase,
					"Advanced"
				}, {
					var_61_35.tickbase_randomize,
					true
				}, {
					var_61_35.tickbase_rndm_type,
					"Default"
				})
				var_61_35.tickbase_rndm_2 = var_61_40:slider(arg_61_0.string:format("angles-right", "[2]", 10, 2, 2), 2, 22, 16, nil, function(arg_92_0)
					return ({
						[2] = "Sharp",
						[22] = "Smooth"
					})[arg_92_0] or arg_92_0 .. "t"
				end):depend({
					var_61_35.tickbase,
					"Advanced"
				}, {
					var_61_35.tickbase_randomize,
					true
				}, {
					var_61_35.tickbase_rndm_type,
					"Default"
				})
				var_61_35.tickbase_sliders = var_61_40:slider(arg_61_0.string:format("list", "Sliders", 2, 2, 2), 2, 8, 3):depend({
					var_61_35.tickbase,
					"Advanced"
				}, {
					var_61_35.tickbase_randomize,
					true
				}, {
					var_61_35.tickbase_rndm_type,
					"Ways"
				})

				for iter_61_6 = 1, 8 do
					var_61_35["tickbase_" .. iter_61_6] = var_61_40:slider(arg_61_0.string:format("angles-right", tostring(iter_61_6), 10 + 5 * iter_61_6, 2, 2), 2, 22, 16, nil, "t"):depend({
						var_61_35.tickbase,
						"Advanced"
					}, {
						var_61_35.tickbase_randomize,
						true
					}, {
						var_61_35.tickbase_rndm_type,
						"Ways"
					}, {
						var_61_35.tickbase_sliders,
						function()
							return iter_61_6 <= var_61_35.tickbase_sliders:get()
						end
					})
				end

				var_61_35.tickbase_reset = var_61_40:button(arg_61_0.string:format("rotate-left", "Reset", 2, 5, 2), function()
					var_61_35.tickbase_sliders:set(3)

					for iter_94_0 = 1, 8 do
						var_61_35["tickbase_" .. iter_94_0]:set(2)
					end
				end, true):depend({
					var_61_35.tickbase,
					"Advanced"
				}, {
					var_61_35.tickbase_randomize,
					true
				}, {
					var_61_35.tickbase_rndm_type,
					"Ways"
				})
				var_61_35.tickbase_randomize_x = var_61_40:button(arg_61_0.string:format("shuffle", "Random", 2, 5, 2), function()
					for iter_95_0 = 1, var_61_35.tickbase_sliders:get() do
						var_61_35["tickbase_" .. iter_95_0]:set(var_0_3(1, 20))
					end
				end, true):depend({
					var_61_35.tickbase,
					"Advanced"
				}, {
					var_61_35.tickbase_randomize,
					true
				}, {
					var_61_35.tickbase_rndm_type,
					"Ways"
				})

				local var_61_41 = var_0_1.setup(var_61_35, true)

				var_61_35.copy:set_callback(function()
					local var_96_0 = msgpack.pack(var_61_41:save())
					local var_96_1 = var_0_23.encode(var_96_0)

					var_0_31.set(var_96_1)
				end)
				var_61_35.paste:set_callback(function()
					local var_97_0 = var_0_31.get()

					if not var_97_0 or var_97_0 == "" then
						return
					end

					local var_97_1 = var_0_23.decode(var_97_0)
					local var_97_2 = msgpack.unpack(var_97_1)

					var_61_41:load(var_97_2)
				end)
				var_61_35.send_to_opposite:set_callback(function()
					local var_98_0 = var_61_34 == "CT" and "T" or "CT"
					local var_98_1 = var_61_41:save()

					var_0_1.setup(var_61_27[var_61_33][var_98_0], true):load(var_98_1)
				end)
			end
		end

		var_61_18.builder = var_61_27

		local var_61_42
		local var_61_43 = {
			freestanding = var_61_23:switch(arg_61_0.string:format("", "Freestanding", 2, 10, 2), false, function(arg_99_0)
				local var_99_0 = {}

				for iter_99_0 = 1, #arg_61_0.globals.statements.states do
					if iter_99_0 ~= 8 then
						var_99_0[#var_99_0 + 1] = arg_61_0.globals.statements.states[iter_99_0]
					end
				end

				return {
					prefer_manual = arg_99_0:switch(arg_61_0.string:format("bolt", "Prefer Manual", 2, 5, 2)),
					disablers = arg_99_0:selectable(arg_61_0.string:format("toggle-off", "Disablers", 2, 5, 2), var_99_0),
					modifiers = arg_99_0:switch("Disable Yaw Modifiers", false),
					freestanding = arg_99_0:switch("Body Freestanding", false)
				}
			end)
		}

		var_61_43.freestanding.prefer_manual:tooltip("• If you have Freestanding and \"Manual AA\" enabled \"Manual AA\" will take priority but Freestanding wont be disabled")

		var_61_43.manual_yaw = var_61_23:combo(arg_61_0.string:format("", "Manual Yaw", 2, 10, 2), {
			"Disabled",
			"Left",
			"Right",
			"Forward"
		}, function(arg_100_0)
			return {
				yaw_base = arg_100_0:combo("Yaw Base", {
					"Local View",
					"At Target"
				})
			}
		end)
		var_61_18.hotkeys = var_61_43

		local var_61_44
		local var_61_45 = {
			safe_head = var_61_24:switch(arg_61_0.string:format("shield", "Safe Head", 2, 5, 2), false, function(arg_101_0, arg_101_1)
				return {
					conditions = arg_101_0:selectable(arg_61_0.string:format("⤷", "Conditions", 10, 5, 2), {
						arg_61_0.string:format("person-falling-burst", "Standing", 2, 5, 2),
						arg_61_0.string:format("wheelchair", "Crouching  +  Sneaking", 2, 5, 2),
						arg_61_0.string:format("bolt", "Taser", 2, 5, 2),
						arg_61_0.string:format("sword", "Knife", 2, 5, 2)
					}):depend({
						arg_101_1,
						true
					})
				}
			end)
		}

		var_61_45.safe_head:tooltip("Nyanza-style Safe Head logic.\n\n\a{Small Text}Standing and Crouching + Sneaking require hittable threat + height advantage. Knife and Taser stay separated in UI and work only in Air Crouching.")

		var_61_45.warmup_aa = var_61_24:switch(arg_61_0.string:format("mug-hot", "Warmup AA", 2, 5, 2), false, function(arg_102_0, arg_102_1)
			return {
				conditions = arg_102_0:selectable(arg_61_0.string:format("⤷", "Conditions", 10, 5, 2), {
					arg_61_0.string:format("mug-hot", "Warmup", 2, 5, 2),
					arg_61_0.string:format("users-slash", "No Enemies", 2, 5, 2)
				}):depend({
					arg_102_1,
					true
				}),
				pitch = arg_102_0:combo("Pitch", {
					"Disabled",
					"Down",
					"Fake Up",
					"Fake Down",
					"Random"
				}):depend({
					arg_102_1,
					true
				}),
				yaw = arg_102_0:combo("Yaw", {
					"Spin",
					"Distortion",
					"L&R",
					"Random Jitter",
					"Center Pulse"
				}):depend({
					arg_102_1,
					true
				}),
				range = arg_102_0:slider(arg_61_0.string:format("⤷", "Range", 12, 5), 1, 180, 120, nil, "°"):depend({
					arg_102_1,
					true
				}),
				speed = arg_102_0:slider(arg_61_0.string:format("⤷", "Speed", 12, 5), 1, 10, 2, nil, "t"):depend({
					arg_102_1,
					true
				}),
				left_yaw = arg_102_0:slider(arg_61_0.string:format("⤷", "Left", 12, 5), -180, 180, -30, nil, "°"):depend({
					arg_102_1,
					true
				}),
				right_yaw = arg_102_0:slider(arg_61_0.string:format("⤷", "Right", 12, 5), -180, 180, 30, nil, "°"):depend({
					arg_102_1,
					true
				}),
				body = arg_102_0:combo("Body", {
					"Disabled",
					"Static",
					"Jitter",
					"Sway"
				}):depend({
					arg_102_1,
					true
				}),
				left_limit = arg_102_0:slider(arg_61_0.string:format("⤷", "Left Limit", 12, 5), 0, 60, 1, nil, "°"):depend({
					arg_102_1,
					true
				}),
				right_limit = arg_102_0:slider(arg_61_0.string:format("⤷", "Right Limit", 12, 5), 0, 60, 1, nil, "°"):depend({
					arg_102_1,
					true
				}),
				modifier = arg_102_0:combo("Modifier", {
					"Disabled",
					"Center",
					"Offset",
					"Random",
					"3-Way"
				}):depend({
					arg_102_1,
					true
				}),
				modifier_offset = arg_102_0:slider(arg_61_0.string:format("⤷", "Modifier Offset", 12, 5), -180, 180, 0, nil, "°"):depend({
					arg_102_1,
					true
				}),
				lag = arg_102_0:combo("Lag", {
					"On Peek",
					"Always On",
					"Off"
				}):depend({
					arg_102_1,
					true
				}),
				no_choke = arg_102_0:switch(arg_61_0.string:format("⤷", "No Choke", 12, 5), true):depend({
					arg_102_1,
					true
				}),
				allow_charge = arg_102_0:switch(arg_61_0.string:format("⤷", "Allow Charge", 12, 5), true):depend({
					arg_102_1,
					true
				}),
				disable_freestanding = arg_102_0:switch(arg_61_0.string:format("⤷", "Disable Freestanding", 12, 5), true):depend({
					arg_102_1,
					true
				})
			}
		end)

		var_61_45.warmup_aa.range:depend({
			var_61_45.warmup_aa,
			true
		}, {
			var_61_45.warmup_aa.yaw,
			"L&R",
			true
		})
		var_61_45.warmup_aa.speed:depend({
			var_61_45.warmup_aa,
			true
		}, {
			var_61_45.warmup_aa.yaw,
			"L&R",
			true
		})
		var_61_45.warmup_aa.left_yaw:depend({
			var_61_45.warmup_aa,
			true
		}, {
			var_61_45.warmup_aa.yaw,
			"L&R"
		})
		var_61_45.warmup_aa.right_yaw:depend({
			var_61_45.warmup_aa,
			true
		}, {
			var_61_45.warmup_aa.yaw,
			"L&R"
		})
		var_61_45.warmup_aa.left_limit:depend({
			var_61_45.warmup_aa,
			true
		}, {
			var_61_45.warmup_aa.body,
			"Disabled",
			true
		})
		var_61_45.warmup_aa.right_limit:depend({
			var_61_45.warmup_aa,
			true
		}, {
			var_61_45.warmup_aa.body,
			"Disabled",
			true
		})
		var_61_45.warmup_aa.modifier_offset:depend({
			var_61_45.warmup_aa,
			true
		}, {
			var_61_45.warmup_aa.modifier,
			"Offset"
		})

		var_61_18.options = var_61_45
		arg_61_0.elements.angles = var_61_18

		local function var_61_46()
			arg_61_0:save_database()
		end

		events.shutdown(var_61_46)
		events.config_state(var_61_46)
	end
}):struct("context")({
	create = function(arg_104_0)
		local var_104_0 = {}
		local var_104_1 = arg_104_0.globals.reference

		function var_104_0.reset(arg_105_0)
			arg_105_0.values = {}
			arg_105_0.sources = {}
			arg_105_0.priorities = {}
		end

		function var_104_0.set(arg_106_0, arg_106_1, arg_106_2, arg_106_3, arg_106_4, arg_106_5)
			local var_106_0 = arg_106_0.priorities[arg_106_1]

			if arg_106_5 or var_106_0 == nil or var_106_0 <= arg_106_4 then
				arg_106_0.values[arg_106_1] = arg_106_2
				arg_106_0.sources[arg_106_1] = arg_106_3
				arg_106_0.priorities[arg_106_1] = arg_106_4
			end
		end

		function var_104_0.get(arg_107_0, arg_107_1, arg_107_2)
			local var_107_0 = arg_107_0.values[arg_107_1]

			if var_107_0 == nil then
				return arg_107_2
			end

			return var_107_0
		end

		function var_104_0.source(arg_108_0, arg_108_1)
			return arg_108_0.sources[arg_108_1]
		end

		function var_104_0.run(arg_109_0)
			var_104_1.antiaim.angles.enabled:override(arg_109_0:get("enabled", true))
			var_104_1.antiaim.angles.pitch:override(arg_109_0:get("pitch", "Down"))
			var_104_1.antiaim.angles.yaw:override(arg_109_0:get("yaw", "Backward"))
			var_104_1.antiaim.angles.yaw_add:override(arg_109_0:get("yaw_offset", 0))
			var_104_1.antiaim.angles.yaw_base:override(arg_109_0:get("yaw_base", "At Target"))
			var_104_1.antiaim.angles.yaw_modifier:override(arg_109_0:get("yaw_modifier", "Disabled"))
			var_104_1.antiaim.angles.modifier_offset:override(arg_109_0:get("modifier_offset", 0))
			var_104_1.antiaim.angles.body_yaw:override(arg_109_0:get("body_yaw", false))
			var_104_1.antiaim.angles.left_limit:override(arg_109_0:get("left_limit", 0))
			var_104_1.antiaim.angles.right_limit:override(arg_109_0:get("right_limit", 0))
			var_104_1.antiaim.angles.options:override(arg_109_0:get("body_yaw_options", ""))
			var_104_1.antiaim.angles.freestanding:override(arg_109_0:get("freestanding", false))
			var_104_1.antiaim.angles.freestand_peek:override(arg_109_0:get("freestand_peek", "Off"))
			var_104_1.antiaim.angles.disable_yaw_modifiers:override(arg_109_0:get("disable_yaw_modifiers", false))
			var_104_1.antiaim.angles.body_freestanding:override(arg_109_0:get("body_freestanding", false))
			var_104_1.antiaim.angles.freestanding_body_yaw:override(arg_109_0:get("body_freestanding_mode", "Off"))
			var_104_1.antiaim.angles.avoid_backstab:override(arg_109_0:get("avoid_backstab", true))
			var_104_1.rage.main.hide_shots_options:override(arg_109_0:get("hs_options", "Favor Fire Rate"))
			var_104_1.rage.main.double_tap_lag_options:override(arg_109_0:get("lag_options", "On Peek"))
		end

		local var_104_2 = setmetatable({}, {
			__index = var_104_0
		})

		var_104_2:reset()

		return var_104_2
	end
}):struct("builder")({
	from_to_dir = 1,
	last_flick_at_lim = 0,
	packets = 0,
	modifier_shuffle_pos = 1,
	ways_shuffle_pos = 1,
	modifier_slider_index = 1,
	delay_method_yaw_threshold = 0,
	delay_method_yaw = 0,
	current_side = false,
	last_flick_at = 0,
	flicker = false,
	packets_lim = 0,
	flicker_lim = false,
	delay_method = 1,
	delay_method_lim = 1,
	from_to_value = 0,
	random_val = 0,
	switch_delay = 0,
	current_slider = 1,
	max_angle_variation = 15,
	ways_shuffle_bag = {},
	modifier_shuffle_bag = {},
	init = function(arg_110_0)
		local var_110_0 = arg_110_0.context:create()

		local function var_110_1(arg_111_0)
			var_110_0:reset()
			arg_110_0:createmove(arg_111_0, var_110_0)
			var_110_0:run()
		end

		events.createmove(var_110_1)
		events.round_start(function()
			arg_110_0.packets = 0
			arg_110_0.last_flick_at = 0
			arg_110_0.flicker = false
			arg_110_0.packets_lim = 0
			arg_110_0.last_flick_at_lim = 0
			arg_110_0.flicker_lim = false
			arg_110_0.current_slider = 1
			arg_110_0.switch_delay = 0
			arg_110_0.delay_method_yaw = 0
			arg_110_0.delay_method_yaw_threshold = 0
			arg_110_0.modifier_slider_index = 1
			arg_110_0.ways_shuffle_bag = {}
			arg_110_0.ways_shuffle_pos = 1
			arg_110_0.modifier_shuffle_bag = {}
			arg_110_0.modifier_shuffle_pos = 1
		end)
		events.player_spawned(function(arg_113_0)
			if entity.get_local_player() == entity.get(arg_113_0.userid, true) then
				arg_110_0.packets = 0
				arg_110_0.last_flick_at = 0
				arg_110_0.flicker = false
				arg_110_0.packets_lim = 0
				arg_110_0.last_flick_at_lim = 0
				arg_110_0.flicker_lim = false
				arg_110_0.current_slider = 1
				arg_110_0.switch_delay = 0
				arg_110_0.delay_method_yaw = 0
				arg_110_0.delay_method_yaw_threshold = 0
			end
		end)
	end,
	get_team = function(arg_114_0, arg_114_1)
		local var_114_0 = arg_114_1.m_iTeamNum

		if var_114_0 == 2 then
			return "T"
		elseif var_114_0 == 3 then
			return "CT"
		else
			return "T"
		end
	end,
	current_state = function(arg_115_0, arg_115_1, arg_115_2)
		arg_115_2 = arg_115_2 or false

		local var_115_0 = entity.get_local_player()

		if var_115_0 == nil or not var_115_0:is_alive() then
			return "Standing", 1
		end

		local var_115_1 = var_115_0:get_anim_state()

		if var_115_1 == nil then
			return "Standing", 1
		end

		local var_115_2 = var_115_0.m_flDuckAmount
		local var_115_3 = var_115_0.m_vecVelocity:length2d()
		local var_115_4 = var_115_1.on_ground and not var_115_1.landed_on_ground_this_frame

		if arg_115_0.manual_yaw:think() then
			return "Manuals", 9
		end

		if not arg_115_2 and arg_115_0.freestanding:think(arg_115_1) then
			return "Freestanding", 8
		end

		if var_115_4 then
			if arg_115_0.globals.reference.antiaim.misc.slow_walk:get() then
				return "Slowing", 3
			end

			if var_115_3 < 5 then
				if var_115_2 > 0 then
					return "Crouching", 4
				else
					return "Standing", 1
				end
			elseif var_115_2 > 0 then
				return "Sneaking", 5
			else
				return "Running", 2
			end
		end

		if var_115_2 > 0 then
			return "Air Crouching", 7
		end

		return "Air", 6
	end,
	get_builder = function(arg_116_0, arg_116_1)
		local var_116_0 = entity.get_local_player()

		if var_116_0 == nil or not var_116_0:is_alive() then
			return
		end

		local var_116_1, var_116_2 = arg_116_0:current_state(arg_116_1)
		local var_116_3 = arg_116_0:get_team(var_116_0)

		return arg_116_0.menu.elements.angles.builder[var_116_1][var_116_3], var_116_1, var_116_2, var_116_3, var_116_0
	end,
	add_yaw_randomization = function(arg_117_0, arg_117_1, arg_117_2, arg_117_3, arg_117_4)
		if arg_117_2 <= 0 then
			return arg_117_1
		end

		local var_117_0 = arg_117_1 + (var_0_3() * 2 - 1) * arg_117_0.max_angle_variation * (arg_117_2 / 100)

		if arg_117_3 and arg_117_4 then
			var_117_0 = var_0_5(var_0_4(var_117_0, arg_117_3), arg_117_4)
		end

		return var_117_0
	end,
	get_active_delay_method = function(arg_118_0, arg_118_1)
		return arg_118_1.delay_mode:get()
	end,
	get_delay_signature = function(arg_119_0, arg_119_1, arg_119_2)
		local var_119_0 = arg_119_2 or arg_119_0:get_active_delay_method(arg_119_1)

		if var_119_0 == "Disabled" then
			return "Disabled"
		elseif var_119_0 == "Default" then
			return var_0_9("Default:%s", arg_119_1.delay_default:get())
		elseif var_119_0 == "Random" then
			return var_0_9("Random:%s:%s", arg_119_1.delay_random_min:get(), arg_119_1.delay_random_max:get())
		elseif var_119_0 == "Ways" then
			local var_119_1 = var_0_4(arg_119_1.delay_slider_create:get(), 1)
			local var_119_2 = {
				"Ways",
				tostring(var_119_1)
			}

			for iter_119_0 = 1, var_119_1 do
				var_119_2[#var_119_2 + 1] = tostring(arg_119_1["delay_" .. iter_119_0]:get())
			end

			var_119_2[#var_119_2 + 1] = tostring(arg_119_1.delay_choke_tick and arg_119_1.delay_choke_tick:get() or 0)

			return var_0_11(var_119_2, ":")
		end

		return tostring(var_119_0)
	end,
	build_shuffle_bag = function(arg_120_0, arg_120_1, arg_120_2)
		local var_120_0 = {}

		for iter_120_0 = 1, arg_120_1 do
			var_120_0[#var_120_0 + 1] = iter_120_0
		end

		for iter_120_1 = arg_120_1, 2, -1 do
			local var_120_1 = var_0_3(1, iter_120_1)

			var_120_0[iter_120_1], var_120_0[var_120_1] = var_120_0[var_120_1], var_120_0[iter_120_1]
		end

		if arg_120_1 > 1 and arg_120_2 and var_120_0[1] == arg_120_2 then
			var_120_0[1], var_120_0[arg_120_1] = var_120_0[arg_120_1], var_120_0[1]
		end

		return var_120_0
	end,
	get_choke_tick_index = function(arg_121_0, arg_121_1, arg_121_2, arg_121_3, arg_121_4, arg_121_5)
		if arg_121_2 <= 1 then
			return 1, false
		end

		arg_121_3 = var_0_4(var_0_5(arg_121_3 or 0, 100), 0)

		if arg_121_3 > 0 and arg_121_3 >= var_0_3(1, 100) then
			local var_121_0 = arg_121_0[arg_121_4]
			local var_121_1 = arg_121_0[arg_121_5] or 1

			if type(var_121_0) ~= "table" or #var_121_0 ~= arg_121_2 or var_121_1 > #var_121_0 then
				var_121_0 = arg_121_0:build_shuffle_bag(arg_121_2, arg_121_1)
				var_121_1 = 1
			end

			local var_121_2 = var_121_0[var_121_1]

			arg_121_0[arg_121_5] = var_121_1 + 1

			if arg_121_0[arg_121_5] > #var_121_0 then
				arg_121_0[arg_121_4] = arg_121_0:build_shuffle_bag(arg_121_2, var_121_2)
				arg_121_0[arg_121_5] = 1
			else
				arg_121_0[arg_121_4] = var_121_0
			end

			return var_121_2, true
		end

		local var_121_3 = arg_121_1 + 1

		if arg_121_2 < var_121_3 then
			var_121_3 = 1
		end

		return var_121_3, false
	end,
	is_legacy_delay_choke_disabled = function(arg_122_0, arg_122_1)
		return (arg_122_1.delay_choke_tick and arg_122_1.delay_choke_tick:get() or 0) <= 0
	end,
	is_legacy_modifier_choke_disabled = function(arg_123_0, arg_123_1)
		return (arg_123_1.randomize_choke_tick and arg_123_1.randomize_choke_tick:get() or 0) <= 0
	end,
	read_yaw_delay = function(arg_124_0, arg_124_1, arg_124_2)
		local var_124_0 = arg_124_2 or arg_124_0:get_active_delay_method(arg_124_1)

		if var_124_0 == "Disabled" then
			return 0
		elseif var_124_0 == "Default" then
			return var_0_4(arg_124_1.delay_default:get(), 1)
		elseif var_124_0 == "Random" then
			local var_124_1 = arg_124_1.delay_random_min:get()
			local var_124_2 = arg_124_1.delay_random_max:get()

			return var_0_4(utils.random_int(var_0_5(var_124_1, var_124_2), var_0_4(var_124_1, var_124_2)), 1)
		elseif var_124_0 == "Ways" then
			local var_124_3 = var_0_4(arg_124_1.delay_slider_create:get(), 1)
			local var_124_4 = arg_124_0.current_slider

			if var_124_3 < var_124_4 then
				var_124_4 = 1
				arg_124_0.current_slider = 1
			end

			local var_124_5 = arg_124_1["delay_" .. var_124_4]

			return var_124_5 and var_0_4(var_124_5:get(), 1) or 1
		end

		return 1
	end,
	get_yaw_delay_threshold = function(arg_125_0, arg_125_1, arg_125_2)
		local var_125_0 = arg_125_2 or arg_125_0:get_active_delay_method(arg_125_1)
		local var_125_1 = 1.95

		if var_125_0 == "Disabled" then
			return 0
		end

		return arg_125_0:read_yaw_delay(arg_125_1, var_125_0) / var_125_1
	end,
	read_modifier_value = function(arg_126_0, arg_126_1)
		if not arg_126_1.randomize_modifier:get() then
			return arg_126_1.modifier_offset:get()
		end

		if arg_126_1.randomize_mode:get() == "Ways" then
			local var_126_0 = var_0_4(arg_126_1.randomize_custom_sliders:get(), 1)

			if arg_126_0:is_legacy_modifier_choke_disabled(arg_126_1) then
				local var_126_1 = var_0_3(1, var_0_4(var_126_0, 1))

				return arg_126_1["randomize_" .. var_126_1]:get()
			end

			local var_126_2 = var_0_4(var_0_5(arg_126_0.modifier_slider_index or 1, var_126_0), 1)
			local var_126_3 = arg_126_1["randomize_" .. var_126_2]:get()
			local var_126_4 = arg_126_1.randomize_choke_tick and arg_126_1.randomize_choke_tick:get() or 0
			local var_126_5, var_126_6 = arg_126_0:get_choke_tick_index(var_126_2, var_126_0, var_126_4, "modifier_shuffle_bag", "modifier_shuffle_pos")

			arg_126_0.modifier_slider_index = var_126_5

			return var_126_3
		end

		local var_126_7 = arg_126_1.randomize_min:get()
		local var_126_8 = arg_126_1.randomize_max:get()

		return var_0_3(var_0_5(var_126_7, var_126_8), var_0_4(var_126_7, var_126_8))
	end,
	read_choke_value = function(arg_127_0, arg_127_1)
		if not arg_127_1.random_choke:get() then
			return var_0_4(arg_127_1.choke_slider:get(), 1)
		end

		if arg_127_1.choke_method:get() == "Custom" then
			local var_127_0 = arg_127_1.choke_sliders:get()
			local var_127_1 = var_0_3(1, var_0_4(var_127_0, 1))

			return var_0_4(arg_127_1["choke1_" .. var_127_1]:get(), 1)
		end

		local var_127_2 = arg_127_1.choke_from:get()
		local var_127_3 = arg_127_1.choke_to:get()

		return var_0_3(var_0_5(var_127_2, var_127_3), var_0_4(var_127_2, var_127_3))
	end,
	advance_yaw_delay_slider = function(arg_128_0, arg_128_1, arg_128_2)
		if (arg_128_2 or arg_128_0:get_active_delay_method(arg_128_1)) ~= "Ways" then
			return
		end

		local var_128_0 = var_0_4(arg_128_1.delay_slider_create:get(), 1)

		if arg_128_0:is_legacy_delay_choke_disabled(arg_128_1) then
			arg_128_0.current_slider = arg_128_0.current_slider + 1

			if var_128_0 < arg_128_0.current_slider then
				arg_128_0.current_slider = 1
			end

			return
		end

		local var_128_1 = arg_128_1.delay_choke_tick and arg_128_1.delay_choke_tick:get() or 0
		local var_128_2, var_128_3 = arg_128_0:get_choke_tick_index(arg_128_0.current_slider, var_128_0, var_128_1, "ways_shuffle_bag", "ways_shuffle_pos")

		arg_128_0.current_slider = var_128_2
	end,
	get_next_way_delay_slider = function(arg_129_0, arg_129_1, arg_129_2)
		local var_129_0 = var_0_4(arg_129_1.delay_slider_create:get(), 1)
		local var_129_1 = (arg_129_2 or 1) + 1

		if var_129_0 < var_129_1 then
			var_129_1 = 1
		end

		return var_129_1
	end,
	read_way_delay_at_slider = function(arg_130_0, arg_130_1, arg_130_2)
		local var_130_0 = var_0_4(arg_130_1.delay_slider_create:get(), 1)
		local var_130_1 = var_0_4(var_0_5(arg_130_2 or 1, var_130_0), 1)
		local var_130_2 = arg_130_1["delay_" .. var_130_1]

		return var_130_2 and var_0_4(var_130_2:get(), 1) or 1
	end,
	reset_delay_state = function(arg_131_0)
		arg_131_0.switch_delay = 0
		arg_131_0.delay_method_yaw = 0
		arg_131_0.delay_method_yaw_threshold = 0
		arg_131_0.modifier_slider_index = 1
		arg_131_0.ways_shuffle_bag = {}
		arg_131_0.ways_shuffle_pos = 1
		arg_131_0.modifier_shuffle_bag = {}
		arg_131_0.modifier_shuffle_pos = 1
	end,
	apply_yaw = function(arg_132_0, arg_132_1, arg_132_2, arg_132_3, arg_132_4)
		local var_132_0 = arg_132_3.yaw:get()
		local var_132_1 = arg_132_3.yaw_offset:get()
		local var_132_2 = arg_132_3.left_yaw:get()
		local var_132_3 = arg_132_3.right_yaw:get()

		arg_132_2:set("yaw", "Backward", "yaw", 10)
		arg_132_2:set("yaw_base", "At Target", "yaw", 10)

		if var_132_0 == 1 then
			local var_132_4 = arg_132_3.delay_mode:get()
			local var_132_5

			if var_132_4 ~= "Disabled" then
				if globals.choked_commands == 0 then
					arg_132_0.switch_delay = arg_132_0.switch_delay + 1

					if var_132_4 == "Default" then
						if arg_132_0.switch_delay >= arg_132_0:get_yaw_delay_threshold(arg_132_3, var_132_4) then
							arg_132_0.switch_delay = 0
							arg_132_0.flicker = not arg_132_0.flicker
						end
					elseif var_132_4 == "Random" then
						if arg_132_0.switch_delay >= arg_132_0:get_yaw_delay_threshold(arg_132_3, var_132_4) then
							arg_132_0.switch_delay = 0
							arg_132_0.flicker = not arg_132_0.flicker
						end
					elseif var_132_4 == "Ways" and arg_132_0.switch_delay >= arg_132_0:get_yaw_delay_threshold(arg_132_3, var_132_4) then
						arg_132_0.switch_delay = 0
						arg_132_0.flicker = not arg_132_0.flicker

						arg_132_0:advance_yaw_delay_slider(arg_132_3, var_132_4)
					end
				end

				if rage.antiaim and type(rage.antiaim.inverter) == "function" then
					rage.antiaim:inverter(arg_132_0.flicker)
				end

				var_132_5 = arg_132_0.flicker and var_132_2 or var_132_3
			else
				arg_132_0:reset_delay_state()

				local var_132_6

				if rage.antiaim and type(rage.antiaim.inverter) == "function" then
					var_132_6 = rage.antiaim:inverter()
				else
					var_132_6 = arg_132_4.m_flPoseParameter[11] * 120 - 60 > 0
				end

				var_132_5 = var_132_6 and var_132_2 or var_132_3
			end

			local var_132_7 = arg_132_0:add_yaw_randomization(var_132_5, arg_132_3.yaw_random:get(), -180, 180)

			arg_132_2:set("yaw_offset", var_132_7, "yaw", 10)

			return
		end

		arg_132_0:reset_delay_state()
		arg_132_2:set("yaw_offset", var_132_1, "yaw", 10)
	end,
	apply_modifier = function(arg_133_0, arg_133_1, arg_133_2)
		local var_133_0 = arg_133_2.yaw_modifier:get()

		arg_133_1:set("yaw_modifier", var_133_0, "modifier", 15)

		if var_133_0 == "Disabled" then
			arg_133_1:set("modifier_offset", 0, "modifier", 15)

			return
		end

		arg_133_1:set("modifier_offset", arg_133_0:read_modifier_value(arg_133_2), "modifier", 15)
	end,
	apply_body = function(arg_134_0, arg_134_1, arg_134_2)
		local var_134_0 = arg_134_2.body_yaw:get()
		local var_134_1 = arg_134_2.mode:get()
		local var_134_2 = arg_134_2.mode_ticks:get()
		local var_134_3 = arg_134_2.mode_random:get()
		local var_134_4 = arg_134_2.limit_mode:get()
		local var_134_5 = arg_134_2.left_limit:get()
		local var_134_6 = arg_134_2.right_limit:get()
		local var_134_7 = ({
			Default = "Peek Fake",
			Disabled = "Off",
			Reversed = "Peek Real"
		})[arg_134_2.body_freestanding:get()] or "Off"

		if var_134_0 then
			if var_134_1 == "Tick" and not arg_134_0.globals.reference.antiaim.misc.fake_duck:get() then
				var_134_0 = not (globals.tickcount % var_134_2 <= 1)
			elseif var_134_1 == "Random" and not arg_134_0.globals.reference.antiaim.misc.fake_duck:get() then
				var_134_0 = utils.random_int(0, var_134_3) == var_134_3
			end
		end

		if globals.choked_commands == 0 then
			if var_134_4 == "Tick" then
				arg_134_0.packets_lim = arg_134_0.packets_lim + 1
				arg_134_0.delay_method_lim = arg_134_2.tick_slider:get()

				if arg_134_0.packets_lim - arg_134_0.last_flick_at_lim >= arg_134_0.delay_method_lim then
					arg_134_0.flicker_lim = not arg_134_0.flicker_lim
					arg_134_0.last_flick_at_lim = arg_134_0.packets_lim
				end
			elseif var_134_4 == "Random" then
				arg_134_0.packets_lim = (arg_134_0.packets_lim or 0) + 1

				if arg_134_0.packets_lim - (arg_134_0.last_flick_at_lim or 0) >= arg_134_2.tick_slider:get() then
					arg_134_0.last_flick_at_lim = arg_134_0.packets_lim
					arg_134_0.random_val = math.random(arg_134_2.min:get(), arg_134_2.max:get())
				end
			elseif var_134_4 == "From/To" then
				local var_134_8 = arg_134_2.from:get()
				local var_134_9 = arg_134_2.to:get()

				arg_134_0.from_to_value = math.clamp(arg_134_0.from_to_value or var_134_8, var_134_8, var_134_9)
				arg_134_0.from_to_dir = arg_134_0.from_to_dir or 1
				arg_134_0.from_to_value = arg_134_0.from_to_value + arg_134_0.from_to_dir

				if var_134_9 <= arg_134_0.from_to_value then
					arg_134_0.from_to_value = var_134_9
					arg_134_0.from_to_dir = -1
				elseif var_134_8 >= arg_134_0.from_to_value then
					arg_134_0.from_to_value = var_134_8
					arg_134_0.from_to_dir = 1
				end
			end
		end

		if var_134_4 == "Static" then
			var_134_5 = arg_134_2.left_limit:get()
			var_134_6 = arg_134_2.right_limit:get()
		elseif var_134_4 == "Random" then
			local var_134_10 = arg_134_0.random_val or math.random(arg_134_2.min:get(), arg_134_2.max:get())

			var_134_5 = var_134_10
			var_134_6 = var_134_10
		elseif var_134_4 == "Tick" then
			local var_134_11 = arg_134_0.flicker_lim and arg_134_2.left_tick_limit:get() or arg_134_2.right_tick_limit:get()

			var_134_5 = var_134_11
			var_134_6 = var_134_11
		elseif var_134_4 == "From/To" then
			local var_134_12 = arg_134_0.from_to_value or arg_134_2.from:get()

			var_134_5 = var_134_12
			var_134_6 = var_134_12
		end

		arg_134_1:set("body_yaw", var_134_0, "body", 20)
		arg_134_1:set("left_limit", var_134_5, "body", 20)
		arg_134_1:set("right_limit", var_134_6, "body", 20)
		arg_134_1:set("body_yaw_options", arg_134_2.body_jitter:get() and "Jitter" or "", "body", 20)
		arg_134_1:set("body_freestanding_mode", var_134_7, "body", 20)

		local var_134_13 = rage.antiaim

		if var_134_13 and type(var_134_13.inverter) == "function" and arg_134_2.delay_mode:get() == "Disabled" and not arg_134_2.body_jitter:get() then
			var_134_13:inverter(arg_134_2.inverter:get())
		end
	end,
	apply_break_lc = function(arg_135_0, arg_135_1, arg_135_2, arg_135_3, arg_135_4)
		if arg_135_0.warmup_aa:think() then
			arg_135_2:set("lag_options", "On Peek", "defensive", 30)
			arg_135_2:set("hs_options", "Favor Fire Rate", "defensive", 30)

			arg_135_1.force_defensive = false

			return
		end

		local var_135_0 = entity.get_local_player()
		local var_135_1 = var_135_0 and var_135_0:get_player_weapon()
		local var_135_2 = var_135_1 and var_135_1:get_classname()

		if arg_135_0.menu.elements.angles.break_lc.disable_on_grenade:get() and var_135_2 and var_135_2:find("Grenade") then
			arg_135_2:set("lag_options", "On Peek", "defensive", 30)
			arg_135_2:set("hs_options", "Favor Fire Rate", "defensive", 30)

			arg_135_1.force_defensive = false

			return
		end

		if not arg_135_0.menu.elements.angles.break_lc.state:get(arg_135_4) then
			arg_135_2:set("lag_options", "On Peek", "defensive", 30)
			arg_135_2:set("hs_options", arg_135_0.menu.elements.angles.break_lc.hide_shots:get(), "defensive", 30)

			return
		end

		arg_135_2:set("hs_options", arg_135_0.menu.elements.angles.break_lc.hide_shots:get(), "defensive", 30)

		if arg_135_3.tickbase:get() ~= "Neverlose" then
			arg_135_2:set("lag_options", "On Peek", "defensive", 30)

			if arg_135_3.tickbase_randomize:get() then
				if arg_135_3.tickbase_rndm_type:get() == "Default" then
					local var_135_3 = arg_135_3.tickbase_rndm:get()
					local var_135_4 = arg_135_3.tickbase_rndm_2:get()

					if var_135_3 < var_135_4 then
						arg_135_1.force_defensive = arg_135_1.command_number % math.random(var_135_3, var_135_4) == 0
					end
				else
					local var_135_5 = arg_135_3.tickbase_sliders:get()

					if var_135_5 > 0 then
						local var_135_6 = arg_135_3["tickbase_" .. math.random(1, var_135_5)]

						if var_135_6 then
							arg_135_1.force_defensive = arg_135_1.command_number % var_135_6:get() == 0
						end
					end
				end
			else
				arg_135_1.force_defensive = arg_135_1.command_number % arg_135_3.tickbase_choke:get() == 0
			end
		else
			arg_135_2:set("lag_options", "Always On", "defensive", 30)
		end
	end,
	createmove = function(arg_136_0, arg_136_1, arg_136_2)
		local var_136_0, var_136_1, var_136_2, var_136_3, var_136_4 = arg_136_0:get_builder(arg_136_1)

		if not var_136_0 or not var_136_4 then
			return
		end

		arg_136_2:set("enabled", true, "base", 1)
		arg_136_2:set("pitch", "Down", "base", 1)
		arg_136_2:set("yaw", "Backward", "base", 1)
		arg_136_2:set("yaw_base", "At Target", "base", 1)
		arg_136_2:set("avoid_backstab", true, "base", 1)

		if arg_136_0.warmup_aa:think() then
			arg_136_0.warmup_aa:createmove(arg_136_1, arg_136_2)

			local var_136_5 = arg_136_0.menu.elements.angles.options.warmup_aa

			if var_136_5 == nil or not var_136_5.disable_freestanding:get() then
				arg_136_0.freestanding:createmove(arg_136_1, arg_136_2)
			end

			return
		end

		if var_136_1 ~= "Manuals" then
			arg_136_0:apply_yaw(arg_136_1, arg_136_2, var_136_0, var_136_4)
		end

		arg_136_0:apply_modifier(arg_136_2, var_136_0)
		arg_136_0:apply_body(arg_136_2, var_136_0)
		arg_136_0.safe_head:createmove(arg_136_2)
		arg_136_0:apply_break_lc(arg_136_1, arg_136_2, var_136_0, var_136_2)
		arg_136_0.freestanding:createmove(arg_136_1, arg_136_2)
		arg_136_0.manual_yaw:createmove(arg_136_2)
	end
}):struct("freestanding")({
	think = function(arg_137_0, arg_137_1)
		if not arg_137_0.menu.elements.angles.hotkeys.freestanding:get() then
			return false
		end

		local var_137_0, var_137_1 = arg_137_0.builder:current_state(arg_137_1, true)
		local var_137_2 = arg_137_0.menu.elements.angles.hotkeys.freestanding.disablers
		local var_137_3 = 0

		for iter_137_0 = 1, #arg_137_0.globals.statements.states do
			if iter_137_0 ~= 8 then
				var_137_3 = var_137_3 + 1

				if iter_137_0 == var_137_1 then
					if var_137_2:get(var_137_3) then
						return false
					end

					break
				end
			end
		end

		local var_137_4 = arg_137_0.menu.elements.angles.hotkeys.manual_yaw:get() ~= "Disabled"
		local var_137_5 = arg_137_0.menu.elements.angles.hotkeys.freestanding.prefer_manual:get()

		if var_137_4 and var_137_5 then
			return false
		end

		return true
	end,
	createmove = function(arg_138_0, arg_138_1, arg_138_2)
		if not arg_138_0:think(arg_138_1) then
			return
		end

		arg_138_2:set("freestanding", true, "freestanding", 60)
		arg_138_2:set("freestand_peek", "On Hotkey", "freestanding", 60)
		arg_138_2:set("disable_yaw_modifiers", arg_138_0.menu.elements.angles.hotkeys.freestanding.modifiers:get(), "freestanding", 60)
		arg_138_2:set("body_freestanding", arg_138_0.menu.elements.angles.hotkeys.freestanding.freestanding:get(), "freestanding", 60)
	end
}):struct("manual_yaw")({
	offsets = {
		Left = -90,
		Forward = 180,
		Right = 90
	},
	think = function(arg_139_0)
		local var_139_0 = arg_139_0.menu.elements.angles.hotkeys.manual_yaw:get()

		if var_139_0 == "Disabled" then
			return false
		end

		local var_139_1 = arg_139_0.offsets[var_139_0]

		if not var_139_1 then
			return false
		end

		return true, var_139_1
	end,
	createmove = function(arg_140_0, arg_140_1)
		local var_140_0, var_140_1 = arg_140_0:think()

		if not var_140_0 then
			return
		end

		arg_140_1:set("yaw_base", arg_140_0.menu.elements.angles.hotkeys.manual_yaw.yaw_base:get(), "manual", 50)
		arg_140_1:set("yaw_offset", var_140_1, "manual", 50)

		if arg_140_0.menu.elements.angles.hotkeys.freestanding.prefer_manual:get() then
			arg_140_1:set("freestanding", false, "manual", 70, true)
			arg_140_1:set("disable_yaw_modifiers", false, "manual", 70, true)
			arg_140_1:set("body_freestanding", false, "manual", 70, true)
		end
	end
}):struct("safe_head")({
	height = function(arg_141_0)
		local var_141_0 = entity.get_local_player()
		local var_141_1 = entity.get_threat(false)
		local var_141_2 = var_141_1 ~= nil and var_141_1:get_origin() or vector()

		if var_141_0 == nil then
			return false
		end

		return var_141_0:get_origin().z - 35 > var_141_2.z + 0
	end,
	state = function(arg_142_0)
		local var_142_0 = entity.get_local_player()

		if var_142_0 == nil or not var_142_0:is_alive() then
			return nil
		end

		local var_142_1 = var_142_0:get_anim_state()

		if var_142_1 == nil then
			return nil
		end

		local var_142_2 = var_142_0.m_flDuckAmount or 0
		local var_142_3 = var_142_0.m_vecVelocity:length2d()

		if var_142_1.on_ground and not var_142_1.landed_on_ground_this_frame then
			if arg_142_0.globals.reference.antiaim.misc.slow_walk:get() then
				return 3
			end

			if var_142_3 < 5 then
				return var_142_2 > 0 and 4 or 1
			end

			return var_142_2 > 0 and 5 or 2
		end

		return var_142_2 > 0 and 7 or 6
	end,
	check = function(arg_143_0, arg_143_1)
		local var_143_0 = arg_143_0.menu.elements.angles.options

		if var_143_0 == nil or var_143_0.safe_head == nil or not var_143_0.safe_head:get() then
			return
		end

		if var_143_0.safe_head.conditions == nil then
			return
		end

		if arg_143_0.menu.elements.angles.hotkeys.manual_yaw:get() ~= "Disabled" or arg_143_0.menu.elements.angles.hotkeys.freestanding:get() then
			return
		end

		local var_143_1 = entity.get_local_player()

		if var_143_1 == nil or not var_143_1:is_alive() then
			return
		end

		if entity.get_threat(true) == nil then
			return
		end

		local var_143_2 = var_143_1:get_player_weapon()

		if var_143_2 == nil then
			return
		end

		local var_143_3 = var_143_2:get_classname()
		local var_143_4 = arg_143_0:state()
		local var_143_5 = var_143_0.safe_head.conditions

		if var_143_5:get(1) and arg_143_0:height() and var_143_4 == 1 or var_143_5:get(2) and arg_143_0:height() and (var_143_4 == 4 or var_143_4 == 5) or var_143_5:get(3) and var_143_4 == 7 and var_143_3 == "CWeaponTaser" or var_143_5:get(4) and var_143_4 == 7 and var_143_3 == "CKnife" then
			arg_143_1:set("yaw_offset", 30, "safe_head", 95, true)
			arg_143_1:set("modifier_offset", 0, "safe_head", 95, true)
			arg_143_1:set("body_yaw", true, "safe_head", 95, true)
			arg_143_1:set("left_limit", 60, "safe_head", 95, true)
			arg_143_1:set("right_limit", 60, "safe_head", 95, true)

			if rage.antiaim and type(rage.antiaim.inverter) == "function" then
				rage.antiaim:inverter(false)
			end
		end
	end,
	createmove = function(arg_144_0, arg_144_1)
		arg_144_0:check(arg_144_1)
	end
}):struct("warmup_aa")({
	random_tick = 0,
	pulse_dir = 1,
	offset = 0,
	random_yaw = 0,
	get_enemies_alive = function(arg_145_0)
		local var_145_0 = 0
		local var_145_1 = entity.get_player_resource()

		for iter_145_0 = 1, globals.max_players do
			local var_145_2 = entity.get(iter_145_0)

			if var_145_2 ~= nil and var_145_2:is_enemy() and var_145_2:is_alive() then
				local var_145_3 = true

				if var_145_1 ~= nil and var_145_1.m_bConnected ~= nil then
					var_145_3 = var_145_1.m_bConnected[iter_145_0] == true
				else
					local var_145_4 = var_145_2.get_resource and var_145_2:get_resource() or nil

					var_145_3 = var_145_4 ~= nil and var_145_4.m_bConnected == true
				end

				if var_145_3 then
					var_145_0 = var_145_0 + 1
				end
			end
		end

		return var_145_0
	end,
	think = function(arg_146_0)
		local var_146_0 = arg_146_0.menu.elements.angles.options.warmup_aa

		if var_146_0 == nil or not var_146_0:get() then
			return false
		end

		local var_146_1 = entity.get_game_rules()

		if not var_146_1 then
			return false
		end

		local var_146_2 = var_146_0.conditions
		local var_146_3 = true
		local var_146_4 = true

		if var_146_2 ~= nil and (var_146_2:get(1) or var_146_2:get(2)) then
			var_146_3 = var_146_2:get(1)
			var_146_4 = var_146_2:get(2)
		end

		if var_146_3 and var_146_1.m_bWarmupPeriod then
			return true
		end

		if var_146_4 and arg_146_0:get_enemies_alive() == 0 then
			return true
		end

		return false
	end,
	calculate_yaw_offset = function(arg_147_0, arg_147_1, arg_147_2)
		local var_147_0 = arg_147_2.yaw:get()
		local var_147_1 = var_0_4(arg_147_2.speed:get(), 1)
		local var_147_2 = var_0_4(arg_147_2.range:get(), 1)
		local var_147_3 = arg_147_2.left_yaw:get()
		local var_147_4 = arg_147_2.right_yaw:get()

		if var_147_0 == "L&R" then
			return globals.realtime % 0.2 >= 0.1 and var_147_3 or var_147_4
		end

		if var_147_0 == "Distortion" then
			return var_0_6(globals.curtime * var_147_1) * var_147_2
		end

		if var_147_0 == "Random Jitter" then
			if var_0_4(var_0_2(16 / var_147_1), 1) <= globals.tickcount - (arg_147_0.random_tick or 0) and globals.choked_commands == 0 then
				arg_147_0.random_tick = globals.tickcount
				arg_147_0.random_yaw = var_0_3(-var_147_2, var_147_2)
			end

			return arg_147_0.random_yaw or 0
		end

		if var_147_0 == "Center Pulse" then
			local var_147_5 = var_0_7(var_0_6(globals.curtime * var_147_1)) * var_147_2

			arg_147_0.pulse_dir = arg_147_0.pulse_dir or 1

			if globals.choked_commands == 0 and globals.tickcount % var_0_4(var_0_2(8 / var_147_1), 1) == 0 then
				arg_147_0.pulse_dir = -arg_147_0.pulse_dir
			end

			return var_147_5 * arg_147_0.pulse_dir
		end

		return -math.fmod(globals.curtime * (var_147_1 * 360), var_147_2 * 2) + var_147_2
	end,
	read_body_values = function(arg_148_0, arg_148_1)
		local var_148_0 = arg_148_1.body:get()
		local var_148_1 = false
		local var_148_2 = ""
		local var_148_3 = 0
		local var_148_4 = 0

		if var_148_0 == "Static" then
			var_148_1 = true
			var_148_3 = arg_148_1.left_limit:get()
			var_148_4 = arg_148_1.right_limit:get()
		elseif var_148_0 == "Jitter" then
			var_148_1 = true
			var_148_2 = "Jitter"
			var_148_3 = arg_148_1.left_limit:get()
			var_148_4 = arg_148_1.right_limit:get()
		elseif var_148_0 == "Sway" then
			var_148_1 = true

			local var_148_5 = var_0_7(var_0_6(globals.curtime * var_0_4(arg_148_1.speed:get(), 1)))

			var_148_3 = var_0_2(arg_148_1.left_limit:get() * var_148_5)
			var_148_4 = var_0_2(arg_148_1.right_limit:get() * var_148_5)
		end

		return var_148_1, var_148_3, var_148_4, var_148_2
	end,
	createmove = function(arg_149_0, arg_149_1, arg_149_2)
		if not arg_149_0:think() then
			return
		end

		local var_149_0 = arg_149_0.menu.elements.angles.options.warmup_aa

		arg_149_1.force_defensive = false

		local var_149_1
		local var_149_2 = {
			"Disabled",
			"Down",
			"Fake Up",
			"Fake Down"
		}
		local var_149_3 = var_149_0.pitch:get()

		if var_149_3 == "Random" then
			var_149_1 = var_149_2[var_0_3(#var_149_2)]
		else
			var_149_1 = var_149_3
		end

		local var_149_4 = arg_149_0:calculate_yaw_offset(arg_149_1, var_149_0)
		local var_149_5, var_149_6, var_149_7, var_149_8 = arg_149_0:read_body_values(var_149_0)
		local var_149_9 = var_149_0.modifier:get()
		local var_149_10 = var_149_9 == "Offset" and var_149_0.modifier_offset:get() or 0
		local var_149_11 = var_149_0.lag:get()

		arg_149_2:set("pitch", var_149_1, "warmup", 100, true)
		arg_149_2:set("yaw", "Backward", "warmup", 100, true)
		arg_149_2:set("yaw_base", "At Target", "warmup", 100, true)
		arg_149_2:set("yaw_offset", var_149_4, "warmup", 100, true)
		arg_149_2:set("body_yaw", var_149_5, "warmup", 100, true)
		arg_149_2:set("left_limit", var_149_6, "warmup", 100, true)
		arg_149_2:set("right_limit", var_149_7, "warmup", 100, true)
		arg_149_2:set("body_yaw_options", var_149_8, "warmup", 100, true)
		arg_149_2:set("yaw_modifier", var_149_9, "warmup", 100, true)
		arg_149_2:set("modifier_offset", var_149_10, "warmup", 100, true)
		arg_149_2:set("lag_options", var_149_11 == "Off" and "On Peek" or var_149_11, "warmup", 100, true)
		arg_149_2:set("hs_options", "Favor Fire Rate", "warmup", 100, true)

		if var_149_0.disable_freestanding:get() then
			arg_149_2:set("freestanding", false, "warmup", 100, true)
			arg_149_2:set("freestand_peek", "Off", "warmup", 100, true)
			arg_149_2:set("body_freestanding", false, "warmup", 100, true)
			arg_149_2:set("body_freestanding_mode", "Off", "warmup", 100, true)
			arg_149_2:set("disable_yaw_modifiers", false, "warmup", 100, true)
		end

		if var_149_0.allow_charge:get() and rage.exploit and type(rage.exploit.allow_charge) == "function" then
			rage.exploit:allow_charge(true)
		end

		if var_149_0.no_choke:get() then
			arg_149_1.no_choke = true
		end
	end
}):struct("other")({
	init = function(arg_150_0)
		local var_150_0 = "\v"
		local var_150_1 = "\v  \rVisuals"
		local var_150_2 = "\v  \rMisc"
		local var_150_3 = {
			groups = {
				tabs = var_0_1.create(var_150_0, "  SELECTION", 2),
				animations_movement = var_0_1.create(var_150_0, "\rPlayer Animations", 1),
				movement = var_0_1.create(var_150_0, "\rMovement", 2),
				misc = var_0_1.create(var_150_0, "\rMisc", 1),
				visuals = var_0_1.create(var_150_0, "\rVisuals", 1),
				widgets = var_0_1.create(var_150_0, "\rWidgets", 2),
				extra = var_0_1.create(var_150_0, "\rConsole", 1),
				notify = var_0_1.create(var_150_0, "\rNotifications", 1)
			}
		}
		local var_150_4 = var_150_3.groups.tabs:list("", {
			var_150_1,
			var_150_2
		})

		var_150_3.groups.animations_movement:depend({
			var_150_4,
			2
		})
		var_150_3.groups.movement:depend({
			var_150_4,
			2
		})
		var_150_3.groups.misc:depend({
			var_150_4,
			2
		})
		var_150_3.groups.visuals:depend({
			var_150_4,
			1
		})
		var_150_3.groups.widgets:depend({
			var_150_4,
			1
		})
		var_150_3.groups.extra:depend({
			var_150_4,
			1
		})
		var_150_3.groups.notify:depend({
			var_150_4,
			1
		})

		var_150_3.elements = {
			jitter = var_150_3.groups.animations_movement:switch("\v   \rJitter", false, function(arg_151_0)
				return {
					offset1 = arg_151_0:slider("\v•  \rOffset 1x", 0, 10, 0, 1, function(arg_152_0)
						if arg_152_0 == 0 then
							return "Off"
						elseif arg_152_0 == 5 then
							return "Medium"
						elseif arg_152_0 == 10 then
							return "Max"
						else
							return arg_152_0 .. "x"
						end
					end),
					offset2 = arg_151_0:slider("\v•  \rOffset 2x", 0, 10, 0, 1, function(arg_153_0)
						if arg_153_0 == 0 then
							return "Off"
						elseif arg_153_0 == 5 then
							return "Medium"
						elseif arg_153_0 == 10 then
							return "Max"
						else
							return arg_153_0 .. "x"
						end
					end)
				}
			end),
			interpolating = var_150_3.groups.animations_movement:slider("\v   \rInterpolating", 0, 14, 0, nil, function(arg_154_0)
				if arg_154_0 == 0 then
					return "Default"
				elseif arg_154_0 == 9 then
					return "Medium"
				elseif arg_154_0 == 14 then
					return "High"
				end

				return arg_154_0 .. "t"
			end),
			leaning = var_150_3.groups.animations_movement:slider("\v   \rLeaning", 0, 100, 0, 0.01, function(arg_155_0)
				if arg_155_0 == 0 then
					return "Default"
				elseif arg_155_0 == 35 then
					return "Small"
				elseif arg_155_0 == 50 then
					return "Medium"
				elseif arg_155_0 == 75 then
					return "High"
				elseif arg_155_0 == 100 then
					return "Extreme"
				end

				return arg_155_0 .. "%"
			end),
			earthquake = var_150_3.groups.animations_movement:switch("  \a{Link Active}⤷\aDEFAULT   \rEarthquake"),
			falling = var_150_3.groups.animations_movement:slider("\v    \rFalling ", 0, 10, 0, 0.1, function(arg_156_0)
				if arg_156_0 == 0 then
					return "Default"
				elseif arg_156_0 == 5 then
					return "Force"
				elseif arg_156_0 == 10 then
					return "Maximum"
				end

				return arg_156_0 .. "x"
			end),
			no_fall_damage = var_150_3.groups.movement:switch("\v  \rNo Fall Damage"),
			fast_ladder = var_150_3.groups.movement:switch("\v   \rFast Ladder"),
			freezetime_fakeduck = var_150_3.groups.movement:switch("\v   \rFreezetime Fakeduck"),
			custom_fakeduck = var_150_3.groups.movement:switch("\v   \rCustom Fakeduck Speed", false, function(arg_157_0)
				return {
					scale = arg_157_0:slider("\v⤷  \rScale", 15, 150, 150, nil, function(arg_158_0)
						if arg_158_0 == 15 then
							return "Slow"
						elseif arg_158_0 == 80 then
							return "Default"
						elseif arg_158_0 == 150 then
							return "Fast"
						end
					end)
				}
			end),
			side_indis = var_150_3.groups.widgets:switch("\aA4C54EFFG\aFFFFFFFFS  \rSide Indicators", false, function(arg_159_0)
				return {
					side = arg_159_0:listable("\v  \rIndicators", {
						"Double Tap",
						"Min Damage",
						"H1tchance",
						"Force Body",
						"HideShots",
						"Bomb",
						"Freestanding",
						"Force Safe Points",
						"Fake Duck",
						"Ping Spike",
						"Fake Lag Cycle",
						"Lag Compensation",
						"Dormant Aimbot"
					})
				}
			end),
			unlock_fakelatency = var_150_3.groups.misc:switch("\v    \rUnlock Fake Latency"),
			fps_booster = var_150_3.groups.misc:switch("\v  \rFps Booster"),
			clientside_nickname = var_150_3.groups.misc:switch("\v    \rClient Side Nickname", false, function(arg_160_0)
				return {
					input = arg_160_0:input("\v•  \rEnter Nickname", "6100")
				}
			end, ""),
			aspectratio = var_150_3.groups.visuals:label("\v  \rAspect Ratio", function(arg_161_0)
				local var_161_0 = arg_161_0:slider("\v⤷  \rValue", 50, 200, 140, 0.01, function(arg_162_0)
					if arg_162_0 == 177 then
						return "16:9"
					elseif arg_162_0 == 150 then
						return "3:2"
					elseif arg_162_0 == 133 then
						return "4:3"
					elseif arg_162_0 == 125 then
						return "5:4"
					end

					return var_0_9("%.2f", arg_162_0 * 0.01)
				end)

				arg_161_0:button("  16:9  ", function()
					var_161_0:set(177)
				end)
				arg_161_0:button("  3:2   ", function()
					var_161_0:set(150)
				end)
				arg_161_0:button("  4:3   ", function()
					var_161_0:set(133)
				end)
				arg_161_0:button("  5:4   ", function()
					var_161_0:set(125)
				end)

				return {
					scale = var_161_0
				}
			end),
			viewmodel = var_150_3.groups.visuals:label("\v  \rViewmodel", function(arg_167_0)
				local var_167_0 = arg_167_0:slider("\v•  \rField of View", -100, 100, 68, 1)
				local var_167_1 = arg_167_0:slider("    \v⤷  \rX Axis", -150, 150, 0, 0.1)
				local var_167_2 = arg_167_0:slider("    \v⤷  \rY Axis", -150, 150, 0, 0.1)
				local var_167_3 = arg_167_0:slider("    \v⤷  \rZ Axis", -150, 150, 0, 0.1)
				local var_167_4 = arg_167_0:combo("\v•  \rMain Hand", "Left", "Right")
				local var_167_5 = arg_167_0:switch("\v•  \r1.6 Anims", false)
				local var_167_6 = arg_167_0:switch("\v•  \rShow on Scope", false)

				arg_167_0:button("", function()
					var_167_0:set(68)
					var_167_1:set(0)
					var_167_2:set(0)
					var_167_3:set(0)
					var_167_4:set("Right")
					var_167_5:set(false)
					var_167_6:set(false)
				end)

				return {
					fov = var_167_0,
					axis_x = var_167_1,
					axis_y = var_167_2,
					axis_z = var_167_3,
					main_hand = var_167_4,
					anims_1_6 = var_167_5,
					show_scope = var_167_6
				}
			end),
			custom_scope = var_150_3.groups.widgets:switch("\v  \rCustom Scope Overlay", false, function(arg_169_0)
				return {
					rotated = arg_169_0:switch(" \v•  \rRotated"),
					inverted = arg_169_0:switch(" \v•  \rInverted"),
					size = arg_169_0:slider("    \v⤷  \rSize", 10, 300, 200),
					gap = arg_169_0:slider("    \v⤷  \rGap", 1, 300, 10),
					main_accent = arg_169_0:color_picker("\v•  \rMain Accent", color(255, 255, 255, 160)),
					edge_accent = arg_169_0:color_picker("    \v⤷  \rEdge", color(0, 0, 0, 0))
				}
			end),
			no_sleeves = var_150_3.groups.visuals:switch("\v   \rNo Sleeves"),
			arrows = var_150_3.groups.widgets:switch("\v   \rAnti-Aim Arrows", false, function(arg_170_0)
				return {
					accent = arg_170_0:color_picker("\v  \rAccent", color(255, 255, 255, 255)),
					font = arg_170_0:combo("\v   \rFont", "Default", "Pixel", "Console", "Bold", "Large"),
					forward = arg_170_0:input("\v  \rForward", "^"),
					left = arg_170_0:input("\v  \rLeft", "<"),
					right = arg_170_0:input("\v  \rRight", ">")
				}
			end),
			damage_indicator = var_150_3.groups.widgets:switch("\v  \rDamage Override Indicator"),
			hitmarkers = var_150_3.groups.widgets:selectable("\v  \rHitmarkers", "Screen 2D", "World 3D"),
			extra = var_150_3.groups.visuals:selectable("\v   \rExtra", "\v•  \rDisable Ragdoll Physics", "\v•  \rDisable Use Opens Buy Menu", "\v•  \rNo Foot Shadows"),
			log_events = var_150_3.groups.extra:label("\v   \rLog Events", function(arg_171_0)
				local var_171_0 = {
					mode = arg_171_0:selectable("\v•  \rStyle", {
						"Default",
						"New Style"
					}),
					console_color = arg_171_0:color_picker("⤷  Default Color", {
						Prefix = {
							color("#FFFFFFFF")
						},
						Main = {
							color("#FFFFFFFF")
						}
					}),
					console_logs = arg_171_0:switch("\v•  \rAimbot Logs"),
					console_purchases = arg_171_0:switch("\v•  \rPurchases"),
					new_style_color = arg_171_0:color_picker("⤷ New Style Color", {
						Prefix = {
							color("#FFFFFFFF")
						},
						Main = {
							color("#FFFFFFFF")
						}
					}),
					new_logs = arg_171_0:switch("\v•  \rNew Aimbot Logs"),
					new_purchases = arg_171_0:switch("\v•  \rNew Purchases"),
					remove_prefix = arg_171_0:switch("\v•  \rRemove Prefix")
				}

				local function var_171_1()
					local var_172_0 = var_171_0.mode:get("Default")
					local var_172_1 = var_171_0.mode:get("New Style")

					var_171_0.console_color:visibility(var_172_0)
					var_171_0.console_logs:visibility(var_172_0)
					var_171_0.console_purchases:visibility(var_172_0)
					var_171_0.remove_prefix:visibility(var_172_0)
					var_171_0.new_style_color:visibility(var_172_1)
					var_171_0.new_logs:visibility(var_172_1)
					var_171_0.new_purchases:visibility(var_172_1)

					if not var_172_0 then
						var_171_0.console_logs:set(false)
						var_171_0.console_purchases:set(false)
					end

					if not var_172_1 then
						var_171_0.new_logs:set(false)
						var_171_0.new_purchases:set(false)
					end
				end

				var_171_0.mode:set_callback(function()
					var_171_1()
				end, true)
				var_171_0.remove_prefix:set_callback(function()
					var_171_1()
				end)

				return var_171_0
			end),
			push_notify = var_150_3.groups.notify:switch("\v  \rNotifications"),
			push_notify_bg = var_150_3.groups.notify:color_picker("  \a{Link Active}⤷\aDEFAULT \rBackground Color", color(12, 12, 12, 255)),
			push_notify_glow = var_150_3.groups.notify:color_picker("  \a{Link Active}⤷\aDEFAULT \rGlow Color", color(13, 13, 13, 125)),
			push_notify_info = var_150_3.groups.notify:color_picker("  \a{Link Active}⤷\aDEFAULT  \rInfo Color", color(204, 153, 113, 255)),
			star_clantag = var_150_3.groups.misc:switch("\v   \rClan Tag Spammer"),
			vgui_color = var_150_3.groups.extra:switch("\v   \rVGUI Color", false, function(arg_175_0)
				return {
					col = arg_175_0:color_picker("⤷  Color", color(104, 104, 104, 133))
				}
			end)
		}
		var_150_3.elements.screen_color = var_150_3.elements.hitmarkers:create():color_picker("\v•  \r2D Color", color(255, 255, 255, 255))
		var_150_3.elements.screen_duration = var_150_3.elements.hitmarkers:create():slider("    \v⤷  \rDuration", 1, 20, 1, nil, function(arg_176_0)
			return arg_176_0 * 0.5 .. "s"
		end)
		var_150_3.elements.world_color = var_150_3.elements.hitmarkers:create():color_picker("\v•  \r3D Color", {
			Simple = {
				color(255, 255, 255, 255)
			},
			Double = {
				color(0, 255, 255, 255),
				color(0, 255, 0, 255)
			}
		})
		var_150_3.elements.world_duration = var_150_3.elements.hitmarkers:create():slider("    \v⤷  \rDuration ", 1, 20, 10, nil, function(arg_177_0)
			return arg_177_0 * 0.5 .. "s"
		end)

		var_150_3.elements.jitter.offset1:depend(var_150_3.elements.jitter)
		var_150_3.elements.jitter.offset2:depend(var_150_3.elements.jitter)
		var_150_3.elements.clientside_nickname.input:depend(var_150_3.elements.clientside_nickname)
		var_150_3.elements.side_indis.side:depend(var_150_3.elements.side_indis)
		var_150_3.elements.screen_color:depend({
			var_150_3.elements.hitmarkers,
			"Screen 2D"
		})
		var_150_3.elements.screen_duration:depend({
			var_150_3.elements.hitmarkers,
			"Screen 2D"
		})
		var_150_3.elements.world_color:depend({
			var_150_3.elements.hitmarkers,
			"World 3D"
		})
		var_150_3.elements.world_duration:depend({
			var_150_3.elements.hitmarkers,
			"World 3D"
		})
		var_150_3.elements.custom_scope.rotated:depend(var_150_3.elements.custom_scope)
		var_150_3.elements.custom_scope.inverted:depend(var_150_3.elements.custom_scope)
		var_150_3.elements.custom_scope.size:depend(var_150_3.elements.custom_scope)
		var_150_3.elements.custom_scope.gap:depend(var_150_3.elements.custom_scope)
		var_150_3.elements.custom_scope.main_accent:depend(var_150_3.elements.custom_scope)
		var_150_3.elements.custom_scope.edge_accent:depend(var_150_3.elements.custom_scope)
		var_150_3.elements.vgui_color.col:depend(var_150_3.elements.vgui_color)
		var_150_3.elements.custom_fakeduck.scale:depend(var_150_3.elements.custom_fakeduck)
		var_150_3.elements.push_notify_glow:depend(var_150_3.elements.push_notify)
		var_150_3.elements.push_notify_bg:depend(var_150_3.elements.push_notify)
		var_150_3.elements.push_notify_info:depend(var_150_3.elements.push_notify)
		var_150_3.elements.arrows.accent:depend(var_150_3.elements.arrows)
		var_150_3.elements.arrows.font:depend(var_150_3.elements.arrows)
		var_150_3.elements.arrows.forward:depend(var_150_3.elements.arrows)
		var_150_3.elements.arrows.left:depend(var_150_3.elements.arrows)
		var_150_3.elements.arrows.right:depend(var_150_3.elements.arrows)
		var_150_3.elements.earthquake:depend({
			var_150_3.elements.leaning,
			1,
			100
		})
		var_150_3.elements.unlock_fakelatency:tooltip("Unlocks fake latency up to 200ms.")
		var_150_3.elements.freezetime_fakeduck:tooltip("Allows you to use Fake Duck during the freeze time when rounds start.\n\n\a{Small Text}Can be really helpful on certain maps .")
		var_150_3.elements.custom_fakeduck:tooltip("Lets you adjust Fake Duck Speed.")
		var_150_3.elements.interpolating:tooltip("Smooths local player animations using a GS-style animation logic.")
		var_150_3.elements.leaning:tooltip("Increases the local player's lean angle, making the model tilt more visibly.")
		var_150_3.elements.falling:tooltip("Decreases jump animation visibility.")
		var_150_3.elements.no_fall_damage:tooltip("Prevents Fall Damage by executing a jump last second before you land.\n\n\a{Small Text}Very Important if you dont want to take fall damage .")
		var_150_3.elements.fast_ladder:tooltip("Abuses the ladder climbing mechanic on all type of camera angles.\n\n\a{Small Text}Doubles your vertical speed on the ladder")
		var_150_3.elements.aspectratio:tooltip("Visually changes the screen aspect ratio.\n\n\a{Small Text}Use presets or the slider for a custom value.")
		var_150_3.elements.viewmodel:tooltip("Freely adjust the viewmodel position.")
		var_150_3.elements.viewmodel.main_hand:tooltip("Choose between right-handed or left-handed.")
		var_150_3.elements.custom_scope:tooltip("Replaces default scope lines with custom ones using your accent color, size, and gap.")
		var_150_3.elements.damage_indicator:tooltip("Shows Minimum Damage near the crosshair when overridden.\n\n\a{Small Text}Requires 'Show in Hotkeys' to be on.")
		var_150_3.elements.hitmarkers:tooltip("Shows hit markers on screen (2D) or at the hit location (3D).")
		var_150_3.elements.screen_duration:tooltip("How long the 2D hit marker stays visible.")
		var_150_3.elements.world_duration:tooltip("How long the 3D hit marker stays visible.")
		var_150_3.elements.clientside_nickname:tooltip("Hides your real nickname on your own screen, useful for recording.")
		var_150_3.elements.vgui_color:tooltip("Applys Color Customization And Opacity on the Console")
		var_150_3.elements.arrows:tooltip("Draws left/right arrows showing your current manual anti-aim direction.")
		var_150_3.elements.no_sleeves:tooltip("Hides sleeve models on the local player's viewmodel.")
		var_150_3.elements.star_clantag:tooltip("Animates a 'starsync' clan tag in the scoreboard.")
		var_150_3.elements.extra:tooltip("\a96D67DFFExtra \aDEFAULTStuff That You Can Disable \n\n\a{Small Text}1.Disables Ragdoll Physics. \n\n\a{Small Text}2.Sets cl_use_opens_buy_menu to 0. \n\n\a{Small Text}3.Disables Foot Shadows.")
		var_150_3.elements.fps_booster:tooltip("Disables Useless CVARS.")
		var_150_3.elements.jitter:tooltip("Manipulates the local player animation pose parameters and layer weights each tick to create an jitter leg movement pattern.")
		var_150_3.elements.side_indis:tooltip("Cool Side Indicators.")
		var_150_3.elements.earthquake:tooltip("Adds a Earthquake effect to the lean")

		arg_150_0.menu.elements.other = var_150_3
	end
}):struct("push_notify_runtime")({
	max_count = 5,
	notifications = {},
	cfg = {
		slide_dist = 72,
		pos_speed = 14,
		fade_speed = 9,
		shadow_r = 14,
		rounding = 6,
		spacing = 8,
		min_width = 145,
		fade_out_at = 3.1,
		padding = vector(8, 6)
	},
	hitboxes = {
		[0] = "body",
		"head",
		"chest",
		"stomach",
		"left arm",
		"right arm",
		"left leg",
		"right leg",
		"neck",
		"body",
		"gear"
	},
	lerp = function(arg_178_0, arg_178_1, arg_178_2, arg_178_3)
		return arg_178_1 + (arg_178_2 - arg_178_1) * math.min(math.max(arg_178_3, 0), 1)
	end,
	elem = function(arg_179_0)
		return arg_179_0.menu.elements.other.elements
	end,
	get_col = function(arg_180_0, arg_180_1, arg_180_2)
		local var_180_0 = arg_180_0:elem()

		if not var_180_0[arg_180_1] then
			return arg_180_2
		end

		local var_180_1, var_180_2 = pcall(function()
			return var_180_0[arg_180_1]:get()
		end)

		if not var_180_1 or var_180_2 == nil then
			return arg_180_2
		end

		if type(var_180_2) == "table" then
			return var_180_2[1] or arg_180_2
		end

		return var_180_2
	end,
	plain = function(arg_182_0, arg_182_1)
		local var_182_0 = {}

		for iter_182_0 = 1, #arg_182_1 do
			var_182_0[iter_182_0] = arg_182_1[iter_182_0][1]
		end

		return table.concat(var_182_0)
	end,
	build = function(arg_183_0, arg_183_1, arg_183_2, arg_183_3)
		local var_183_0 = math.floor(arg_183_3)
		local var_183_1 = "\a" .. color(arg_183_2.r, arg_183_2.g, arg_183_2.b, var_183_0):to_hex()
		local var_183_2 = "\a" .. color(185, 185, 185, var_183_0):to_hex()
		local var_183_3 = {}

		for iter_183_0 = 1, #arg_183_1 do
			var_183_3[iter_183_0] = (arg_183_1[iter_183_0][2] and var_183_1 or var_183_2) .. arg_183_1[iter_183_0][1]
		end

		var_183_3[#var_183_3 + 1] = "\aDEFAULT"

		return table.concat(var_183_3)
	end,
	push = function(arg_184_0, arg_184_1, arg_184_2)
		if not globals.is_in_game then
			return
		end

		local var_184_0 = arg_184_0.font or 1
		local var_184_1 = render.screen_size()
		local var_184_2 = render.measure_text(var_184_0, nil, arg_184_0:plain(arg_184_1))
		local var_184_3 = arg_184_0:get_col("push_notify_bg", color(0, 0, 0, 150))
		local var_184_4 = arg_184_0:get_col("push_notify_glow", color(84, 74, 78, 180))
		local var_184_5 = math.min(math.max(var_184_2.x + arg_184_0.cfg.padding.x * 2, arg_184_0.cfg.min_width), var_184_1.x - 40)
		local var_184_6 = var_184_2.y + arg_184_0.cfg.padding.y * 2
		local var_184_7 = 0

		for iter_184_0 = 1, #arg_184_0.notifications do
			if not arg_184_0.notifications[iter_184_0].removing then
				var_184_7 = var_184_7 + 1
			end
		end

		if var_184_7 >= arg_184_0.max_count then
			for iter_184_1 = 1, #arg_184_0.notifications do
				if not arg_184_0.notifications[iter_184_1].removing then
					arg_184_0.notifications[iter_184_1].removing = true

					break
				end
			end
		end

		local var_184_8 = var_184_1.y / 2 + 350

		table.insert(arg_184_0.notifications, {
			removing = false,
			alpha = 0,
			parts = arg_184_1,
			accent = arg_184_2,
			bg_col = var_184_3,
			glow_col = var_184_4,
			width = var_184_5,
			height = var_184_6,
			slide = arg_184_0.cfg.slide_dist,
			y = var_184_8,
			target_y = var_184_8,
			time = globals.curtime
		})
	end,
	on_render = function(arg_185_0)
		if not globals.is_in_game then
			arg_185_0.notifications = {}

			return
		end

		if #arg_185_0.notifications == 0 then
			return
		end

		local var_185_0 = globals.frametime
		local var_185_1 = globals.curtime
		local var_185_2 = render.screen_size()
		local var_185_3 = arg_185_0.font or 1
		local var_185_4 = arg_185_0.cfg.fade_speed
		local var_185_5 = arg_185_0.cfg.pos_speed
		local var_185_6 = arg_185_0.cfg.rounding
		local var_185_7 = var_185_2.y / 2 + 350

		for iter_185_0 = #arg_185_0.notifications, 1, -1 do
			local var_185_8 = arg_185_0.notifications[iter_185_0]

			if not var_185_8.removing then
				if var_185_1 - var_185_8.time >= arg_185_0.cfg.fade_out_at then
					var_185_8.removing = true
				else
					var_185_8.target_y = var_185_7
					var_185_7 = var_185_7 + var_185_8.height + arg_185_0.cfg.spacing
				end
			end
		end

		for iter_185_1 = #arg_185_0.notifications, 1, -1 do
			local var_185_9 = arg_185_0.notifications[iter_185_1]

			if var_185_9.removing then
				var_185_9.slide = arg_185_0:lerp(var_185_9.slide, arg_185_0.cfg.slide_dist + 40, var_185_0 * var_185_4 * 2.2)
				var_185_9.alpha = arg_185_0:lerp(var_185_9.alpha, 0, var_185_0 * var_185_4 * 5)
			else
				var_185_9.alpha = arg_185_0:lerp(var_185_9.alpha, 1, var_185_0 * var_185_4 * 3)
				var_185_9.slide = arg_185_0:lerp(var_185_9.slide, 0, var_185_0 * var_185_4 * 3)

				if var_185_9.target_y then
					var_185_9.y = arg_185_0:lerp(var_185_9.y, var_185_9.target_y, var_185_0 * var_185_5)
				end
			end

			if var_185_9.alpha < 0.01 and var_185_9.removing then
				table.remove(arg_185_0.notifications, iter_185_1)
			elseif var_185_9.alpha > 0.01 then
				local var_185_10 = var_185_9.alpha
				local var_185_11 = var_185_10 * 255
				local var_185_12 = var_185_9.glow_col
				local var_185_13 = var_185_9.width
				local var_185_14 = var_185_9.height
				local var_185_15 = math.floor(var_185_2.x / 2 - var_185_13 / 2 + var_185_9.slide + 0.5)
				local var_185_16 = math.floor(var_185_9.y + 0.5)
				local var_185_17 = vector(var_185_15, var_185_16)
				local var_185_18 = vector(var_185_15 + var_185_13, var_185_16 + var_185_14)
				local var_185_19 = color(0, 0, 0, math.floor(var_185_10 * 90))
				local var_185_20 = color(12, 12, 16, math.floor(220 * var_185_10))
				local var_185_21 = color(var_185_9.bg_col.r, var_185_9.bg_col.g, var_185_9.bg_col.b, math.floor(var_185_9.bg_col.a * var_185_10))
				local var_185_22 = color(185, 185, 185, math.floor(var_185_11))

				render.shadow(var_185_17, var_185_18, var_185_19, arg_185_0.cfg.shadow_r, 0, var_185_6)
				render.shadow(var_185_17, var_185_18, color(var_185_12.r, var_185_12.g, var_185_12.b, math.floor(var_185_12.a * var_185_10 * 0.28)), 26, 0, var_185_6)
				render.shadow(var_185_17, var_185_18, color(var_185_12.r, var_185_12.g, var_185_12.b, math.floor(var_185_12.a * var_185_10 * 0.55)), 16, 0, var_185_6)
				render.shadow(var_185_17, var_185_18, color(var_185_12.r, var_185_12.g, var_185_12.b, math.floor(var_185_12.a * var_185_10 * 0.9)), 8, 0, var_185_6)
				render.rect(var_185_17, var_185_18, var_185_20, var_185_6)
				render.rect(var_185_17, var_185_18, var_185_21, var_185_6)
				render.rect_outline(var_185_17, var_185_18, color(var_185_12.r, var_185_12.g, var_185_12.b, math.floor(var_185_12.a * var_185_10 * 0.55)), 1, var_185_6)

				local var_185_23 = arg_185_0:build(var_185_9.parts, var_185_9.accent, var_185_11)

				render.text(var_185_3, vector(var_185_15 + arg_185_0.cfg.padding.x, var_185_16 + arg_185_0.cfg.padding.y), var_185_22, nil, var_185_23)
			end
		end
	end,
	on_aim_ack = function(arg_186_0, arg_186_1)
		if not arg_186_0:elem().push_notify:get() then
			return
		end

		local var_186_0 = arg_186_1.target

		if not var_186_0 then
			return
		end

		local var_186_1 = var_186_0:get_name()
		local var_186_2 = #var_186_1 > 15 and var_186_1:sub(1, 15) .. "…" or var_186_1
		local var_186_3 = arg_186_0:get_col("push_notify_info", color(204, 113, 141, 255))

		if arg_186_1.state == nil then
			local var_186_4 = arg_186_0.hitboxes[arg_186_1.hitgroup] or "body"
			local var_186_5 = arg_186_1.damage or 0
			local var_186_6 = arg_186_1.wanted_damage or 0
			local var_186_7 = var_186_5 ~= var_186_6 and var_186_6 > 0 and string.format("%d(%d)", var_186_5, var_186_6) or tostring(var_186_5)

			arg_186_0:push({
				{
					" Hit ",
					false
				},
				{
					var_186_2,
					true
				},
				{
					"'s ",
					false
				},
				{
					var_186_4,
					true
				},
				{
					" for ",
					false
				},
				{
					var_186_7,
					true
				},
				{
					" damage",
					false
				}
			}, var_186_3)
		else
			local var_186_8 = arg_186_0.hitboxes[arg_186_1.wanted_hitgroup] or "body"
			local var_186_9 = arg_186_1.state or "?"

			arg_186_0:push({
				{
					" Missed ",
					false
				},
				{
					var_186_2,
					true
				},
				{
					" in ",
					false
				},
				{
					var_186_8,
					true
				},
				{
					" due to ",
					false
				},
				{
					var_186_9,
					true
				}
			}, var_186_3)
		end
	end,
	init = function(arg_187_0)
		arg_187_0.font = render.load_font("Verdana", 13, "a")
		arg_187_0.notifications = {}

		events.render(function()
			arg_187_0:on_render()
		end)

		local function var_187_0(arg_189_0)
			arg_187_0:on_aim_ack(arg_189_0)
		end

		local function var_187_1(arg_190_0)
			local var_190_0 = arg_190_0:get()

			events.aim_ack(var_187_0, var_190_0)

			if not var_190_0 then
				arg_187_0.notifications = {}
			end
		end

		arg_187_0.menu.elements.other.elements.push_notify:set_callback(var_187_1, true)
		events.shutdown(function()
			arg_187_0.notifications = {}
		end)
	end
}):struct("side_indicators_runtime")({
	breaking_lc = false,
	on_ground = true,
	velocity_2d = 0,
	jumping = false,
	local_previous_choke = 0,
	font = render.load_font("Calibri Bold", vector(24.3, 23.5, 0), "da"),
	refs = {
		double_tap = var_0_1.find("Aimbot", "Ragebot", "Main", "Double Tap"),
		hideshots = var_0_1.find("Aimbot", "Ragebot", "Main", "Hide Shots"),
		fake_duck = var_0_1.find("Aimbot", "Anti Aim", "Misc", "Fake Duck"),
		safe_point = var_0_1.find("Aimbot", "Ragebot", "Safety", "Safe Points"),
		body_aim = var_0_1.find("Aimbot", "Ragebot", "Safety", "Body Aim"),
		fakelag = var_0_1.find("Aimbot", "Anti Aim", "Fake Lag", "Enabled"),
		fake_latency = var_0_1.find("Miscellaneous", "Main", "Other", "Fake Latency")
	},
	local_choke_history = {
		"0"
	},
	bomb = {
		was_defused = false,
		was_bombed = false,
		defuse_time = 0,
		defuse_start = 0,
		is_defusing = false,
		plant_site = 0,
		plant_time = 3.2,
		plant_start = 0,
		planting = false
	},
	get_choke_string = function(arg_192_0)
		return table.concat(arg_192_0.local_choke_history, "-")
	end,
	get_bomb_timer = function(arg_193_0, arg_193_1)
		local var_193_0 = arg_193_1.m_flC4Blow - globals.curtime

		return var_193_0 and var_193_0 > 0 and var_193_0 or 0
	end,
	get_bomb_site_label = function(arg_194_0, arg_194_1)
		local var_194_0 = entity.get_player_resource()
		local var_194_1 = var_194_0.m_bombsiteCenterA
		local var_194_2 = var_194_0.m_bombsiteCenterB
		local var_194_3 = entity.get(arg_194_1, false)

		if not var_194_3 then
			return "?"
		end

		local var_194_4 = (var_194_3.m_vecMins + var_194_3.m_vecMaxs) / 2

		return var_194_1:dist(var_194_4) < var_194_2:dist(var_194_4) and "A" or "B"
	end,
	get_bomb_damage = function(arg_195_0, arg_195_1, arg_195_2)
		if not arg_195_2 then
			return nil
		end

		local var_195_0 = arg_195_1:get_origin():dist(arg_195_2:get_origin())
		local var_195_1 = arg_195_1.m_ArmorValue
		local var_195_2 = (var_195_0 - 75.68) / 789.2
		local var_195_3 = 450.7 * math.exp(-var_195_2 * var_195_2)

		if var_195_1 > 0 then
			local var_195_4 = var_195_3 * 0.5

			if var_195_1 < (var_195_3 - var_195_4) * 0.5 then
				var_195_4 = var_195_3 - var_195_1 * 2
			end

			var_195_3 = var_195_4
		end

		return var_195_3
	end,
	is_bind_active = function(arg_196_0, arg_196_1)
		local var_196_0 = var_0_1.get_binds() or {}

		for iter_196_0, iter_196_1 in pairs(var_196_0) do
			if iter_196_1.name == arg_196_1 then
				return true
			end
		end

		return false
	end,
	render_indicator = function(arg_197_0, arg_197_1)
		local var_197_0 = 0
		local var_197_1 = render.screen_size()

		for iter_197_0, iter_197_1 in ipairs(arg_197_1) do
			if iter_197_1.method then
				local var_197_2 = render.measure_text(arg_197_0.font, "da", iter_197_1.text)
				local var_197_3 = var_197_1.y * 0.5 + (var_197_1.y * 0.5 * 0.43 - 1) + var_197_0

				render.gradient(vector(0, var_197_3), vector(31 + var_197_2.x * 0.5, var_197_3 + 33), color(0, 0, 0, 0), color(12, 12, 12, 35), color(0, 0, 0, 0), color(12, 12, 12, 35))
				render.gradient(vector(31 + var_197_2.x * 0.5, var_197_3), vector(31 + var_197_2.x * 0.5 + 29 + var_197_2.x * 0.5, var_197_3 + 33), color(12, 12, 12, 35), color(0, 0, 0, 0), color(12, 12, 12, 35), color(0, 0, 0, 0))
				render.text(arg_197_0.font, vector(29, var_197_3 + 7), color(iter_197_1.color[1], iter_197_1.color[2], iter_197_1.color[3], 235), nil, iter_197_1.text)

				if iter_197_1.bomb and not iter_197_1.kinda_bomb then
					local var_197_4 = 29 + var_197_2.x + 15
					local var_197_5 = var_197_1.y * 0.0125

					render.circle_outline(vector(var_197_4, var_197_3 + var_197_5), color(10, 10, 10, 230), 10, 0, 1, 5)
					render.circle_outline(vector(var_197_4, var_197_3 + var_197_5), color(205, 205, 205, 255), 9, 0, 1 - (iter_197_1.pct or 0), 3)
				end

				var_197_0 = var_197_0 - 41
			end
		end
	end,
	paint = function(arg_198_0)
		local var_198_0 = entity.get_local_player()

		if not var_198_0 or not var_198_0:is_alive() then
			return
		end

		local var_198_1 = arg_198_0.menu.elements.other.elements.side_indis

		if not var_198_1:get() then
			return
		end

		local var_198_2 = var_198_1.side
		local var_198_3 = arg_198_0.refs
		local var_198_4 = {}
		local var_198_5 = render.screen_size()
		local var_198_6 = var_198_3.fake_latency and var_198_3.fake_latency:get() or 0
		local var_198_7 = var_198_3.fakelag and var_198_3.fakelag:get() or false
		local var_198_8 = var_198_3.double_tap and var_198_3.double_tap:get() or false
		local var_198_9 = var_198_3.hideshots and var_198_3.hideshots:get() or false
		local var_198_10 = var_198_3.fake_duck and var_198_3.fake_duck:get() or false
		local var_198_11 = var_198_3.safe_point and var_198_3.safe_point:get() or ""
		local var_198_12 = var_198_3.body_aim and var_198_3.body_aim:get() or ""
		local var_198_13 = arg_198_0.menu.elements.angles.hotkeys.freestanding:get()
		local var_198_14 = arg_198_0.menu.elements.other.elements.dormant_aimbot
		local var_198_15 = var_198_14 and var_198_14:get() or false
		local var_198_16

		if var_198_6 >= 1 and var_198_6 <= 100 then
			var_198_16 = {
				189,
				199,
				118
			}
		elseif var_198_6 >= 101 and var_198_6 <= 200 then
			var_198_16 = {
				169,
				203,
				82
			}
		else
			var_198_16 = {
				230,
				230,
				230
			}
		end

		if var_198_2:get("Lag Compensation") then
			local var_198_17 = (arg_198_0.jumping or not arg_198_0.on_ground) and arg_198_0.velocity_2d > 250

			var_198_4[#var_198_4 + 1] = {
				text = "LC",
				color = arg_198_0.breaking_lc and {
					195,
					205,
					75
				} or {
					255,
					0,
					0
				},
				method = var_198_17
			}
		end

		if var_198_2:get("Fake Lag Cycle") then
			var_198_4[#var_198_4 + 1] = {
				text = arg_198_0:get_choke_string(),
				color = {
					230,
					230,
					230
				},
				method = var_198_7
			}
		elseif #arg_198_0.local_choke_history ~= 0 then
			arg_198_0.local_choke_history = {
				"0"
			}
			arg_198_0.local_previous_choke = 0
		end

		if var_198_2:get("Ping Spike") then
			var_198_4[#var_198_4 + 1] = {
				text = "PING",
				color = var_198_16,
				method = var_198_6 > 0
			}
		end

		if var_198_2:get("Double Tap") then
			local var_198_18 = rage.exploit:get() == 1

			var_198_4[#var_198_4 + 1] = {
				text = "DT",
				color = var_198_18 and {
					200,
					207,
					200
				} or {
					255,
					0,
					50
				},
				method = var_198_8 and not var_198_10
			}
		end

		if var_198_2:get("HideShots") then
			var_198_4[#var_198_4 + 1] = {
				text = "OSAA",
				color = {
					230,
					230,
					230
				},
				method = var_198_9 and not var_198_8 and not var_198_10
			}
		end

		if var_198_2:get("Fake Duck") then
			var_198_4[#var_198_4 + 1] = {
				text = "DUCK",
				color = {
					230,
					230,
					230
				},
				method = var_198_10
			}
		end

		if var_198_2:get("Dormant Aimbot") then
			var_198_4[#var_198_4 + 1] = {
				text = "DA",
				color = {
					230,
					230,
					230
				},
				method = var_198_15
			}
		end

		if var_198_2:get("Force Safe Points") then
			var_198_4[#var_198_4 + 1] = {
				text = "SAFE",
				color = {
					230,
					230,
					230
				},
				method = var_198_11 == "Force"
			}
		end

		if var_198_2:get("Force Body") then
			var_198_4[#var_198_4 + 1] = {
				text = "BODY",
				color = {
					230,
					230,
					230
				},
				method = var_198_12 == "Force"
			}
		end

		if var_198_2:get("Min Damage") then
			var_198_4[#var_198_4 + 1] = {
				text = "MD",
				color = {
					230,
					230,
					230
				},
				method = arg_198_0:is_bind_active("Min. Damage")
			}
		end

		if var_198_2:get("H1tchance") then
			var_198_4[#var_198_4 + 1] = {
				text = "H1TCHANCE",
				color = {
					230,
					230,
					230
				},
				method = arg_198_0:is_bind_active("Hit Chance")
			}
		end

		if var_198_2:get("Freestanding") then
			local var_198_19 = arg_198_0.freestanding:think()
			local var_198_20 = rage.antiaim:get_target(true) ~= nil

			var_198_4[#var_198_4 + 1] = {
				text = "FS",
				color = var_198_20 and {
					255,
					255,
					255
				} or {
					255,
					255,
					255
				},
				method = var_198_19
			}
		end

		if var_198_2:get("Bomb") then
			local var_198_21 = entity.get_entities("CPlantedC4", true)
			local var_198_22 = var_198_21 and var_198_21[1] or nil

			if arg_198_0.bomb.planting then
				local var_198_23 = globals.curtime - arg_198_0.bomb.plant_start
				local var_198_24 = math.max(0, 1 - var_198_23 / arg_198_0.bomb.plant_time)

				var_198_4[#var_198_4 + 1] = {
					method = true,
					bomb = true,
					text = arg_198_0:get_bomb_site_label(arg_198_0.bomb.plant_site),
					color = {
						255,
						255,
						120
					},
					pct = var_198_24
				}
			end

			if arg_198_0.bomb.is_defusing then
				local var_198_25 = globals.curtime - arg_198_0.bomb.defuse_start
				local var_198_26 = math.max(0, 1 - var_198_25 / arg_198_0.bomb.defuse_time)

				render.rect(vector(0, 0), vector(19, var_198_5.y), color(12, 12, 12, 200))
				render.rect(vector(1, var_198_5.y - var_198_5.y * var_198_26), vector(18, var_198_5.y), color(182, 231, 23, 140))
			end

			if var_198_22 and not var_198_22.m_bBombDefused and arg_198_0:get_bomb_timer(var_198_22) > 0 and not arg_198_0.bomb.was_bombed then
				local var_198_27 = var_198_22.m_nBombSite == 0 and "A" or var_198_22.m_nBombSite == 1 and "B" or "?"
				local var_198_28 = string.format("%.1f", arg_198_0:get_bomb_timer(var_198_22)) .. "s"

				if arg_198_0.bomb.is_defusing then
					local var_198_29 = globals.curtime - arg_198_0.bomb.defuse_start
					local var_198_30 = math.max(0, 1 - var_198_29 / arg_198_0.bomb.defuse_time)

					var_198_4[#var_198_4 + 1] = {
						kinda_bomb = false,
						bomb = true,
						method = true,
						text = var_198_27 .. " - " .. var_198_28,
						color = {
							195,
							205,
							75
						},
						pct = var_198_30
					}
				else
					var_198_4[#var_198_4 + 1] = {
						kinda_bomb = true,
						bomb = true,
						method = true,
						text = var_198_27 .. " - " .. var_198_28,
						color = {
							210,
							210,
							210
						}
					}
				end

				local var_198_31 = arg_198_0:get_bomb_damage(var_198_0, var_198_22)

				if var_198_31 and math.floor(var_198_31) > 0 then
					if var_198_0.m_iHealth <= math.floor(var_198_31) then
						var_198_4[#var_198_4 + 1] = {
							kinda_bomb = true,
							bomb = false,
							method = true,
							text = "FATAL",
							color = {
								255,
								0,
								0
							}
						}
					else
						var_198_4[#var_198_4 + 1] = {
							kinda_bomb = true,
							bomb = false,
							method = true,
							text = "-" .. math.floor(var_198_31) .. " HP",
							color = {
								255,
								245,
								104
							}
						}
					end
				end
			end
		end

		arg_198_0:render_indicator(var_198_4)
	end,
	net_update = function(arg_199_0)
		local var_199_0 = entity.get_local_player()

		if not var_199_0 then
			return
		end

		local var_199_1 = globals.choked_commands or 0

		if var_199_1 < arg_199_0.local_previous_choke then
			for iter_199_0 = math.min(#arg_199_0.local_choke_history, 4), 1, -1 do
				arg_199_0.local_choke_history[iter_199_0 + 1] = arg_199_0.local_choke_history[iter_199_0]
			end

			arg_199_0.local_choke_history[1] = tostring(arg_199_0.local_previous_choke)

			if #arg_199_0.local_choke_history > 5 then
				arg_199_0.local_choke_history[6] = nil
			end
		end

		arg_199_0.local_previous_choke = var_199_1

		local var_199_2 = var_199_0:get_origin()

		if arg_199_0.last_origin then
			arg_199_0.breaking_lc = (var_199_2 - arg_199_0.last_origin):lengthsqr() > 4096
		end

		arg_199_0.last_origin = vector(var_199_2.x, var_199_2.y, var_199_2.z)
		arg_199_0.jumping = globals.choked_commands > 0 and arg_199_0.jumping
		arg_199_0.on_ground = bit.band(var_199_0.m_fFlags, bit.lshift(1, 0)) ~= 0
		arg_199_0.velocity_2d = var_199_0.m_vecVelocity:length2d()
		arg_199_0.jumping = not arg_199_0.on_ground
	end,
	reset = function(arg_200_0)
		arg_200_0.local_choke_history = {
			"0"
		}
		arg_200_0.local_previous_choke = 0
		arg_200_0.breaking_lc = false
		arg_200_0.last_origin = nil
		arg_200_0.jumping = false
		arg_200_0.on_ground = true
		arg_200_0.velocity_2d = 0
		arg_200_0.bomb = {
			was_defused = false,
			was_bombed = false,
			defuse_time = 0,
			defuse_start = 0,
			is_defusing = false,
			plant_site = 0,
			plant_time = 3.2,
			plant_start = 0,
			planting = false
		}
	end,
	init = function(arg_201_0)
		local function var_201_0()
			arg_201_0:paint()
		end

		local function var_201_1()
			arg_201_0:net_update()
		end

		local function var_201_2()
			arg_201_0:reset()
		end

		events.render(var_201_0, true)
		events.net_update_end(var_201_1, true)
		events.bomb_beginplant(function(arg_205_0)
			arg_201_0.bomb.planting = true
			arg_201_0.bomb.plant_start = globals.curtime
			arg_201_0.bomb.plant_site = arg_205_0.site
		end, true)
		events.bomb_abortplant(function()
			arg_201_0.bomb.planting = false
		end, true)
		events.bomb_planted(function()
			arg_201_0.bomb.planting = false
		end, true)
		events.bomb_begindefuse(function(arg_208_0)
			if not arg_201_0.bomb.is_defusing then
				arg_201_0.bomb.defuse_start = globals.curtime
			end

			arg_201_0.bomb.is_defusing = true
			arg_201_0.bomb.defuse_time = arg_208_0.haskit and 5 or 10
		end, true)
		events.bomb_abortdefuse(function()
			arg_201_0.bomb.is_defusing = false
		end, true)
		events.bomb_defused(function()
			arg_201_0.bomb.is_defusing = false
			arg_201_0.bomb.was_defused = true
		end, true)
		events.bomb_exploded(function()
			arg_201_0.bomb.was_bombed = true
		end, true)
		events.round_start(var_201_2, true)
		events.round_prestart(function()
			arg_201_0.bomb.planting = false
			arg_201_0.bomb.is_defusing = false
			arg_201_0.bomb.was_bombed = false
			arg_201_0.bomb.was_defused = false
		end, true)
		events.disconnect(var_201_2, true)
		events.shutdown(var_201_2, true)
	end
}):struct("fps_booster_runtime")({
	fps_int_cvars = {
		{
			off = 0,
			cv = cvar.r_drawdetailprops
		},
		{
			off = 2,
			cv = cvar.r_staticproplod
		},
		{
			off = 0,
			cv = cvar.r_decals
		},
		{
			off = 0,
			cv = cvar.r_drawflecks
		},
		{
			off = 0,
			cv = cvar.r_drawropes
		},
		{
			off = 0,
			cv = cvar.r_waterforcereflectentities
		},
		{
			off = 0,
			cv = cvar.r_waterreflectentities
		},
		{
			off = 0,
			cv = cvar.props_break_max_pieces
		},
		{
			off = 0,
			cv = cvar.cl_detail_avoid_radius
		},
		{
			off = 0,
			cv = cvar.cl_detail_avoid_force
		},
		{
			off = 0,
			cv = cvar.cl_detail_avoid_recovery_speed
		},
		{
			off = 0,
			cv = cvar.r_eyes
		},
		{
			off = 0,
			cv = cvar.r_teeth
		},
		{
			off = 0,
			cv = cvar.r_flex
		},
		{
			off = 0,
			cv = cvar.r_clothqualityvsperf
		},
		{
			off = 0,
			cv = cvar.cl_foot_contact_shadows
		},
		{
			off = 0,
			cv = cvar.r_dynamic_lighting
		},
		{
			off = 0,
			cv = cvar.r_shadowrendertotexture
		},
		{
			off = 0,
			cv = cvar.r_shadows
		},
		{
			off = 0,
			cv = cvar.cl_particle_retire_cost
		},
		{
			off = 2,
			cv = cvar.mat_queue_mode
		},
		{
			off = 0,
			cv = cvar.violence_hblood
		},
		{
			off = 0,
			cv = cvar.violence_ablood
		},
		{
			off = 0,
			cv = cvar.violence_hgibs
		},
		{
			off = 0,
			cv = cvar.violence_agibs
		}
	},
	fps_float_cvars = {
		{
			off = 0,
			cv = cvar.r_ambientfraction
		},
		{
			off = 0,
			cv = cvar.r_lod_switch_scale
		},
		{
			off = 0,
			cv = cvar.cl_detail_max_sway
		}
	},
	apply = function(arg_213_0, arg_213_1)
		for iter_213_0, iter_213_1 in ipairs(arg_213_0.fps_int_cvars) do
			if iter_213_1.cv then
				if arg_213_1 then
					if iter_213_1.orig == nil then
						iter_213_1.orig = iter_213_1.cv:int()
					end

					iter_213_1.cv:int(iter_213_1.off)
				elseif iter_213_1.orig ~= nil then
					iter_213_1.cv:int(iter_213_1.orig)

					iter_213_1.orig = nil
				end
			end
		end

		for iter_213_2, iter_213_3 in ipairs(arg_213_0.fps_float_cvars) do
			if iter_213_3.cv then
				if arg_213_1 then
					if iter_213_3.orig == nil then
						iter_213_3.orig = iter_213_3.cv:float()
					end

					iter_213_3.cv:float(iter_213_3.off)
				elseif iter_213_3.orig ~= nil then
					iter_213_3.cv:float(iter_213_3.orig)

					iter_213_3.orig = nil
				end
			end
		end
	end,
	restore = function(arg_214_0)
		for iter_214_0, iter_214_1 in ipairs(arg_214_0.fps_int_cvars) do
			if iter_214_1.cv and iter_214_1.orig ~= nil then
				iter_214_1.cv:int(iter_214_1.orig)

				iter_214_1.orig = nil
			end
		end

		for iter_214_2, iter_214_3 in ipairs(arg_214_0.fps_float_cvars) do
			if iter_214_3.cv and iter_214_3.orig ~= nil then
				iter_214_3.cv:float(iter_214_3.orig)

				iter_214_3.orig = nil
			end
		end
	end,
	init = function(arg_215_0)
		local function var_215_0(arg_216_0)
			arg_215_0:apply(arg_216_0:get())
		end

		arg_215_0.menu.elements.other.elements.fps_booster:set_callback(var_215_0, true)
		events.shutdown(function()
			arg_215_0:restore()
		end)
	end
}):struct("unlock_fakeduck_speed")({
	init = function(arg_218_0)
		local function var_218_0(arg_219_0)
			arg_218_0:createmove(arg_219_0)
		end

		local function var_218_1(arg_220_0)
			events.createmove(var_218_0, arg_220_0:get())
			events.createmove_run(var_218_0, arg_220_0:get())
		end

		arg_218_0.menu.elements.other.elements.custom_fakeduck:set_callback(var_218_1, true)
	end,
	createmove = function(arg_221_0, arg_221_1)
		if not arg_221_0.globals.reference.antiaim.misc.fake_duck:get() then
			return
		end

		if not arg_221_0.menu.elements.other.elements.custom_fakeduck:get() then
			return
		end

		local var_221_0 = arg_221_1.forwardmove
		local var_221_1 = arg_221_1.sidemove
		local var_221_2 = vector(var_221_0, var_221_1):length2d()

		if var_221_2 > 6 then
			local var_221_3 = 450 * (arg_221_0.menu.elements.other.elements.custom_fakeduck.scale:get() / 100) / var_221_2

			arg_221_1.forwardmove = var_221_0 * var_221_3
			arg_221_1.sidemove = var_221_1 * var_221_3
		end
	end
}):struct("freezetime_fakeduck")({
	init = function(arg_222_0)
		local function var_222_0(arg_223_0)
			arg_222_0:override_view(arg_223_0)
		end

		local function var_222_1(arg_224_0)
			arg_222_0:createmove(arg_224_0)
		end

		local function var_222_2(arg_225_0)
			events.override_view(var_222_0, arg_225_0:get())
			events.createmove(var_222_1, arg_225_0:get())
		end

		arg_222_0.menu.elements.other.elements.freezetime_fakeduck:set_callback(var_222_2, true)
	end,
	override_view = function(arg_226_0, arg_226_1)
		if not arg_226_0.globals.reference.antiaim.misc.fake_duck:get() then
			return
		end

		local var_226_0 = entity.get_local_player()

		if var_226_0 == nil or not var_226_0:is_alive() then
			return
		end

		local var_226_1 = entity.get_game_rules()

		if var_226_1 == nil then
			return
		end

		if not var_226_1.m_bFreezePeriod then
			return
		end

		local var_226_2 = var_226_0:get_origin()

		arg_226_1.camera.z = var_226_2.z + 64
	end,
	createmove = function(arg_227_0, arg_227_1)
		if not arg_227_0.globals.reference.antiaim.misc.fake_duck:get() then
			return
		end

		local var_227_0 = entity.get_game_rules()

		if var_227_0 == nil then
			return
		end

		if not var_227_0.m_bFreezePeriod then
			return
		end

		arg_227_1.in_duck = arg_227_1.choked_commands >= 7
		arg_227_1.send_packet = not arg_227_1.choked_commands == 14
	end
}):struct("aspect_ratio")({
	r_aspectratio = cvar.r_aspectratio,
	init = function(arg_228_0)
		arg_228_0.original = tonumber(arg_228_0.r_aspectratio:string()) or 0

		events.shutdown(function()
			arg_228_0:shutdown()
		end)

		local function var_228_0()
			arg_228_0:set()
		end

		arg_228_0.menu.elements.other.elements.aspectratio.scale:set_callback(var_228_0, true)
	end,
	shutdown = function(arg_231_0)
		arg_231_0.r_aspectratio:float(arg_231_0.original)
	end,
	set = function(arg_232_0)
		local var_232_0 = arg_232_0.menu.elements.other.elements.aspectratio.scale:get() * 0.01

		arg_232_0.r_aspectratio:float(var_232_0, true)
	end
}):struct("viewmodel_changer")({
	bob_forced = false,
	scoped_flag_forced = false,
	scope_forced = false,
	viewmodel_fov = cvar.viewmodel_fov,
	viewmodel_offset_x = cvar.viewmodel_offset_x,
	viewmodel_offset_y = cvar.viewmodel_offset_y,
	viewmodel_offset_z = cvar.viewmodel_offset_z,
	cl_righthand = cvar.cl_righthand,
	cl_bobamt_lat = cvar.cl_bobamt_lat,
	cl_bobamt_vert = cvar.cl_bobamt_vert,
	cl_bobcycle = cvar.cl_bobcycle,
	r_drawviewmodel = cvar.r_drawviewmodel,
	init = function(arg_233_0)
		arg_233_0.original_fov = tonumber(arg_233_0.viewmodel_fov:string()) or 68
		arg_233_0.original_x = tonumber(arg_233_0.viewmodel_offset_x:string()) or 0
		arg_233_0.original_y = tonumber(arg_233_0.viewmodel_offset_y:string()) or 0
		arg_233_0.original_z = tonumber(arg_233_0.viewmodel_offset_z:string()) or 0
		arg_233_0.original_hand = tonumber(arg_233_0.cl_righthand:string()) or 1
		arg_233_0.original_bob_lat = arg_233_0.cl_bobamt_lat and (tonumber(arg_233_0.cl_bobamt_lat:string()) or 0.4) or 0.4
		arg_233_0.original_bob_vert = arg_233_0.cl_bobamt_vert and (tonumber(arg_233_0.cl_bobamt_vert:string()) or 0.25) or 0.25
		arg_233_0.original_bobcycle = arg_233_0.cl_bobcycle and (tonumber(arg_233_0.cl_bobcycle:string()) or 0.98) or 0.98
		arg_233_0.original_draw_viewmodel = arg_233_0.r_drawviewmodel and (tonumber(arg_233_0.r_drawviewmodel:string()) or 1) or 1

		local var_233_0 = arg_233_0.menu.elements.other.elements.viewmodel

		local function var_233_1()
			arg_233_0:apply()
		end

		events.shutdown(function()
			arg_233_0:shutdown()
		end)
		events.override_view(function(arg_236_0)
			arg_233_0:override_scope_viewmodel(arg_236_0)
		end)
		events.render(function()
			arg_233_0:render()
		end)
		var_233_0.fov:set_callback(var_233_1, true)
		var_233_0.axis_x:set_callback(var_233_1)
		var_233_0.axis_y:set_callback(var_233_1)
		var_233_0.axis_z:set_callback(var_233_1)
		var_233_0.main_hand:set_callback(var_233_1)
		var_233_0.show_scope:set_callback(var_233_1)
		var_233_0.anims_1_6:set_callback(function()
			arg_233_0:apply_bob(true)
		end, true)
	end,
	reset_bob_to_safe = function(arg_239_0)
		if arg_239_0.cl_bobamt_lat then
			arg_239_0.cl_bobamt_lat:float(0.4, true)
		end

		if arg_239_0.cl_bobamt_vert then
			arg_239_0.cl_bobamt_vert:float(0.25, true)
		end

		if arg_239_0.cl_bobcycle then
			arg_239_0.cl_bobcycle:float(0.98, true)
		end

		arg_239_0.bob_forced = false
	end,
	apply_bob = function(arg_240_0, arg_240_1)
		local var_240_0 = arg_240_0.menu.elements.other.elements.viewmodel

		if var_240_0.anims_1_6 and var_240_0.anims_1_6:get() then
			if arg_240_1 or not arg_240_0.bob_forced then
				if arg_240_0.cl_bobamt_lat then
					arg_240_0.cl_bobamt_lat:float(0.05, true)
				end

				if arg_240_0.cl_bobamt_vert then
					arg_240_0.cl_bobamt_vert:float(0.05, true)
				end

				if arg_240_0.cl_bobcycle then
					arg_240_0.cl_bobcycle:float(0.98, true)
				end

				arg_240_0.bob_forced = true
			end
		elseif arg_240_1 or arg_240_0.bob_forced then
			arg_240_0:reset_bob_to_safe()
		end
	end,
	restore_scoped_flag = function(arg_241_0)
		if not arg_241_0.scoped_flag_forced then
			return
		end

		local var_241_0 = arg_241_0.scoped_flag_player or entity.get_local_player()

		if var_241_0 ~= nil then
			pcall(function()
				var_241_0.m_bIsScoped = true
			end)
		end

		arg_241_0.scoped_flag_forced = false
		arg_241_0.scoped_flag_player = nil
	end,
	override_scope_viewmodel = function(arg_243_0, arg_243_1)
		local var_243_0 = arg_243_0.menu.elements.other.elements.viewmodel

		if not var_243_0.show_scope or not var_243_0.show_scope:get() then
			return
		end

		local var_243_1 = entity.get_local_player()

		if not var_243_1 or not var_243_1:is_alive() then
			return
		end

		if not var_243_1.m_bIsScoped then
			return
		end

		if arg_243_0.r_drawviewmodel then
			arg_243_0.r_drawviewmodel:int(1, true)
		end

		arg_243_0.viewmodel_fov:float(var_243_0.fov:get(), true)

		if pcall(function()
			var_243_1.m_bIsScoped = false
		end) then
			arg_243_0.scoped_flag_forced = true
			arg_243_0.scoped_flag_player = var_243_1
			arg_243_0.scope_forced = true
		end
	end,
	apply_scope_viewmodel = function(arg_245_0)
		local var_245_0 = arg_245_0.menu.elements.other.elements.viewmodel

		if not (var_245_0.show_scope and var_245_0.show_scope:get()) then
			if arg_245_0.scope_forced and arg_245_0.r_drawviewmodel then
				arg_245_0.r_drawviewmodel:int(arg_245_0.original_draw_viewmodel or 1, true)
			end

			arg_245_0.scope_forced = false

			return
		end

		local var_245_1 = entity.get_local_player()

		if var_245_1 and var_245_1:is_alive() and var_245_1.m_bIsScoped then
			if arg_245_0.r_drawviewmodel then
				arg_245_0.r_drawviewmodel:int(1, true)
			end

			arg_245_0.viewmodel_fov:float(var_245_0.fov:get(), true)

			arg_245_0.scope_forced = true
		elseif arg_245_0.scope_forced and arg_245_0.r_drawviewmodel then
			arg_245_0.r_drawviewmodel:int(arg_245_0.original_draw_viewmodel or 1, true)

			arg_245_0.scope_forced = false
		end
	end,
	render = function(arg_246_0)
		arg_246_0:restore_scoped_flag()
		arg_246_0:apply_scope_viewmodel()
	end,
	shutdown = function(arg_247_0)
		arg_247_0:restore_scoped_flag()
		arg_247_0.viewmodel_fov:float(arg_247_0.original_fov, false)
		arg_247_0.viewmodel_offset_x:float(arg_247_0.original_x, false)
		arg_247_0.viewmodel_offset_y:float(arg_247_0.original_y, false)
		arg_247_0.viewmodel_offset_z:float(arg_247_0.original_z, false)
		arg_247_0.cl_righthand:int(arg_247_0.original_hand)
		arg_247_0:reset_bob_to_safe()

		if arg_247_0.r_drawviewmodel then
			arg_247_0.r_drawviewmodel:int(arg_247_0.original_draw_viewmodel or 1)
		end
	end,
	apply = function(arg_248_0)
		local var_248_0 = arg_248_0.menu.elements.other.elements.viewmodel

		arg_248_0.viewmodel_fov:float(var_248_0.fov:get(), true)
		arg_248_0.viewmodel_offset_x:float(var_248_0.axis_x:get() * 0.1, true)
		arg_248_0.viewmodel_offset_y:float(var_248_0.axis_y:get() * 0.1, true)
		arg_248_0.viewmodel_offset_z:float(var_248_0.axis_z:get() * 0.1, true)
		arg_248_0.cl_righthand:int(var_248_0.main_hand:get() == "Right" and 1 or 0)
		arg_248_0:apply_bob(false)
		arg_248_0:apply_scope_viewmodel()
	end
}):struct("fast_ladder")({
	init = function(arg_249_0)
		local function var_249_0(arg_250_0)
			arg_249_0:createmove(arg_250_0)
		end

		local function var_249_1(arg_251_0)
			local var_251_0 = arg_251_0:get()

			events.createmove(var_249_0, var_251_0)
		end

		arg_249_0.menu.elements.other.elements.fast_ladder:set_callback(var_249_1, true)
	end,
	createmove = function(arg_252_0, arg_252_1)
		if arg_252_1.in_use then
			return
		end

		local var_252_0 = entity.get_local_player()

		if var_252_0 == nil or not var_252_0:is_alive() then
			return
		end

		local var_252_1 = var_252_0:get_player_weapon()

		if var_252_1 == nil then
			return
		end

		if var_252_1:get_weapon_info().weapon_type == 9 and var_252_1.m_fThrowTime ~= nil and var_252_1.m_fThrowTime ~= 0 then
			return
		end

		if var_252_0.m_MoveType ~= 9 then
			return
		end

		local var_252_2 = var_252_0.m_vecLadderNormal
		local var_252_3 = arg_252_1.view_angles
		local var_252_4 = var_252_2:angles()
		local var_252_5 = math.normalize_yaw(var_252_3.y - var_252_4.y)
		local var_252_6 = math.abs(var_252_5) <= 45

		if math.abs(arg_252_1.forwardmove) > 0 then
			local var_252_7 = arg_252_1.forwardmove > 0

			if var_252_6 then
				var_252_7 = not var_252_7
			end

			arg_252_1.in_back = var_252_7 and 1 or 0
			arg_252_1.in_forward = var_252_7 and 0 or 1
			arg_252_1.in_moveleft = var_252_6 and (var_252_7 and 1 or 0) or var_252_7 and 0 or 1
			arg_252_1.in_moveright = var_252_6 and (var_252_7 and 0 or 1) or var_252_7 and 1 or 0
			arg_252_1.view_angles.x = 89
			arg_252_1.view_angles.y = var_252_4.y + (var_252_6 and 90 or -90)
		elseif math.abs(arg_252_1.sidemove) > 0 and arg_252_1.forwardmove > 0 then
			local var_252_8 = var_252_5 >= -145 and var_252_5 <= 0
			local var_252_9 = var_252_5 <= 145 and var_252_5 > 0

			if var_252_8 then
				arg_252_1.view_angles.x = 89
				arg_252_1.view_angles.y = math.floor(var_252_4.y + 90) + 1
				arg_252_1.in_moveleft = 1
				arg_252_1.in_back = 1
				arg_252_1.in_moveright = 0
				arg_252_1.in_forward = 0
			elseif var_252_9 then
				arg_252_1.view_angles.x = 89
				arg_252_1.view_angles.y = math.floor(var_252_4.y - 90) + 1
				arg_252_1.in_moveright = 1
				arg_252_1.in_back = 1
				arg_252_1.in_moveleft = 0
				arg_252_1.in_forward = 0
			end
		end
	end
}):struct("no_fall_damage")({
	will_hit_ground = function(arg_253_0, arg_253_1, arg_253_2, arg_253_3)
		local var_253_0 = arg_253_1.m_vecMins
		local var_253_1 = arg_253_1.m_vecMaxs

		var_253_1.z = 54

		local var_253_2 = utils.trace_hull(arg_253_2, arg_253_2 - vector(0, 0, arg_253_3), var_253_0, var_253_1, arg_253_1, 1)

		if var_253_2.fraction < 1 and not var_253_2.start_solid and not var_253_2.all_solid and var_253_2.plane.normal.z >= 0.7 then
			return true, var_253_2
		end

		return false
	end,
	is_fatal_fall = function(arg_254_0, arg_254_1, arg_254_2)
		local var_254_0 = globals.tickinterval
		local var_254_1 = cvar.sv_gravity:float() * var_254_0 * 0.5
		local var_254_2 = arg_254_1
		local var_254_3 = arg_254_2

		while var_254_2 > 11 do
			var_254_3 = var_254_3 - var_254_1
			var_254_2 = var_254_2 + var_254_0 * var_254_3
		end

		return var_254_3 <= -580 and var_254_2 >= 9
	end,
	init = function(arg_255_0)
		local function var_255_0(arg_256_0)
			arg_255_0:createmove(arg_256_0)
		end

		local function var_255_1(arg_257_0)
			events.createmove(var_255_0, arg_257_0:get())
		end

		arg_255_0.menu.elements.other.elements.no_fall_damage:set_callback(var_255_1, true)
	end,
	createmove = function(arg_258_0, arg_258_1)
		local var_258_0 = entity.get_local_player()

		if var_258_0 == nil or not var_258_0:is_alive() then
			return
		end

		if bit.band(var_258_0.m_fFlags, 1) == 1 then
			return
		end

		local var_258_1 = var_258_0:get_origin():clone()

		if bit.band(var_258_0.m_fFlags, 2) == 0 then
			var_258_1.z = var_258_1.z + 9
		end

		local var_258_2, var_258_3 = arg_258_0:will_hit_ground(var_258_0, var_258_1, 1000)

		if var_258_2 then
			local var_258_4 = var_258_3.fraction * 1000
			local var_258_5 = var_258_0.m_vecVelocity

			if var_258_5.z >= 0 or var_258_4 >= 11 then
				if arg_258_0:is_fatal_fall(var_258_4, var_258_5.z) then
					arg_258_1.in_duck = 1
					arg_258_1.in_jump = 0
				end
			elseif var_258_5.z < -580 and var_258_4 > 9 then
				arg_258_1.in_jump = 1
				arg_258_1.in_duck = 0
			end
		end
	end
}):struct("unlock_fakelatency")({
	maxunlag = cvar.sv_maxunlag,
	init = function(arg_259_0)
		local function var_259_0(arg_260_0)
			arg_259_0:set(arg_260_0)
		end

		arg_259_0.menu.elements.other.elements.unlock_fakelatency:set_callback(var_259_0, true)
	end,
	set = function(arg_261_0, arg_261_1)
		arg_261_0.maxunlag:float(arg_261_1:get() and 0.4 or 0.2)
	end
}):struct("watermark_runtime")({
	_enc_chars = "abcdefghijklmnopqrstuvwxyz0123456789~!@#$%^&*+-/=?_<>",
	_cached_hh = 0,
	_cached_hw = 0,
	dragging = false,
	pos_loaded = false,
	screen = render.screen_size(),
	position = vector(0, 0),
	drag_offset = vector(0, 0),
	c_white = color(255, 255, 255, 255),
	_rainbow_colors = {
		color(255, 0, 0, 255),
		color(255, 127, 0, 255),
		color(255, 255, 0, 255),
		color(0, 255, 0, 255),
		color(0, 0, 255, 255),
		color(75, 0, 130, 255),
		color(148, 0, 211, 255),
		color(255, 0, 0, 255)
	},
	save_pos = function(arg_262_0, arg_262_1, arg_262_2)
		db.STARSYNC_WATERMARK_X = arg_262_1
		db.STARSYNC_WATERMARK_Y = arg_262_2
	end,
	load_pos = function(arg_263_0)
		arg_263_0.loaded_x = db.STARSYNC_WATERMARK_X
		arg_263_0.loaded_y = db.STARSYNC_WATERMARK_Y
		arg_263_0.pos_loaded = true
	end,
	is_point_in_rect = function(arg_264_0, arg_264_1, arg_264_2)
		return arg_264_1.x >= arg_264_2.x1 and arg_264_1.x <= arg_264_2.x2 and arg_264_1.y >= arg_264_2.y1 and arg_264_1.y <= arg_264_2.y2
	end,
	get_font = function(arg_265_0, arg_265_1)
		return ({
			Default = 1,
			Pixel = 2,
			Console = 3,
			Bold = 4
		})[arg_265_1] or 1
	end,
	trim = function(arg_266_0, arg_266_1)
		if arg_266_1 == nil then
			return ""
		end

		return string.gsub(string.gsub(arg_266_1, "^%s+", ""), "%s+$", "")
	end,
	parse_segment = function(arg_267_0, arg_267_1, arg_267_2, arg_267_3)
		local var_267_0, var_267_1 = arg_267_1:find(arg_267_2)

		if not var_267_0 then
			return nil
		end

		local var_267_2 = math.huge

		for iter_267_0 = 1, #arg_267_3 do
			local var_267_3 = arg_267_1:find(arg_267_3[iter_267_0], var_267_1 + 1)

			if var_267_3 ~= nil and var_267_3 < var_267_2 then
				var_267_2 = var_267_3
			end
		end

		local var_267_4

		if var_267_2 ~= math.huge then
			var_267_4 = arg_267_1:sub(var_267_1 + 1, var_267_2 - 1)
		else
			var_267_4 = arg_267_1:sub(var_267_1 + 1)
		end

		return arg_267_0:trim(var_267_4)
	end,
	parse_layout = function(arg_268_0, arg_268_1)
		local var_268_0 = {
			main_text = "",
			prefix_text = "",
			build_text = ""
		}
		local var_268_1 = arg_268_0:parse_segment(arg_268_1, "prefix=", {
			"main=",
			"build="
		})
		local var_268_2 = arg_268_0:parse_segment(arg_268_1, "main=", {
			"prefix=",
			"build="
		})
		local var_268_3 = arg_268_0:parse_segment(arg_268_1, "build=", {
			"prefix=",
			"main="
		})

		if var_268_1 ~= nil then
			var_268_0.prefix_text = var_268_1
		end

		if var_268_2 ~= nil then
			var_268_0.main_text = var_268_2
		end

		if var_268_3 ~= nil then
			var_268_0.build_text = var_268_3
		end

		if var_268_1 == nil and var_268_2 == nil and var_268_3 == nil then
			var_268_0.main_text = arg_268_1
		end

		return var_268_0
	end,
	encode_text = function(arg_269_0, arg_269_1, arg_269_2)
		if arg_269_1 == nil or arg_269_1 == "" then
			return ""
		end

		local var_269_0 = arg_269_0._enc_chars
		local var_269_1 = #var_269_0
		local var_269_2 = #arg_269_1
		local var_269_3 = var_0_2(var_0_8(var_0_7(arg_269_2 * 0.5 % 2 - 1) * (var_269_2 + 1), 0, var_269_2))
		local var_269_4 = {}

		for iter_269_0 = 1, var_269_2 do
			local var_269_5 = var_0_3(var_269_1)

			var_269_4[iter_269_0] = var_269_0:sub(var_269_5, var_269_5)
		end

		return arg_269_1:sub(1, var_269_3) .. var_0_11(var_269_4):sub(var_269_3 + 1)
	end,
	apply_case = function(arg_270_0, arg_270_1, arg_270_2)
		if arg_270_2 == "Pixel" then
			return string.upper(arg_270_1)
		end

		return arg_270_1
	end,
	apply_alpha = function(arg_271_0, arg_271_1, arg_271_2)
		return color(arg_271_1.r, arg_271_1.g, arg_271_1.b, var_0_2(arg_271_1.a * arg_271_2))
	end,
	build_rainbow_text = function(arg_272_0, arg_272_1, arg_272_2, arg_272_3)
		if arg_272_1 == nil or arg_272_1 == "" then
			return ""
		end

		local var_272_0 = var_0_2(255 * arg_272_3)
		local var_272_1 = arg_272_0._rainbow_colors
		local var_272_2 = {}
		local var_272_3 = 0

		for iter_272_0 in arg_272_1:gmatch(".[\x80-\xBF]*") do
			var_272_3 = var_272_3 + 1
		end

		local var_272_4 = 0

		for iter_272_1 in arg_272_1:gmatch(".[\x80-\xBF]*") do
			local var_272_5 = ((var_272_3 > 1 and 1 - var_272_4 / (var_272_3 - 1) or 0) + arg_272_2 * 1.2) % 1 * 7
			local var_272_6 = var_0_2(var_272_5)

			if var_272_6 >= 7 then
				var_272_6 = 6
			end

			local var_272_7 = var_272_5 - var_272_6
			local var_272_8 = var_272_1[var_272_6 + 1]
			local var_272_9 = var_272_1[var_272_6 + 2]
			local var_272_10 = color(var_0_2(var_272_8.r + (var_272_9.r - var_272_8.r) * var_272_7), var_0_2(var_272_8.g + (var_272_9.g - var_272_8.g) * var_272_7), var_0_2(var_272_8.b + (var_272_9.b - var_272_8.b) * var_272_7), var_272_0)

			var_272_2[#var_272_2 + 1] = "\a" .. var_272_10:to_hex() .. iter_272_1
			var_272_4 = var_272_4 + 1
		end

		return var_0_11(var_272_2)
	end,
	build_layout_text = function(arg_273_0, arg_273_1)
		local var_273_0 = {}

		if arg_273_1.prefix_text ~= "" then
			var_273_0[#var_273_0 + 1] = arg_273_1.prefix_text
		end

		if arg_273_1.main_text ~= "" then
			var_273_0[#var_273_0 + 1] = arg_273_1.main_text
		end

		if arg_273_1.build_text ~= "" then
			var_273_0[#var_273_0 + 1] = arg_273_1.build_text
		end

		return var_0_11(var_273_0, " ")
	end,
	build_colored_text = function(arg_274_0, arg_274_1, arg_274_2, arg_274_3, arg_274_4, arg_274_5, arg_274_6, arg_274_7)
		local var_274_0 = {}

		local function var_274_1(arg_275_0, arg_275_1)
			if arg_275_0 == nil or arg_275_0 == "" then
				return
			end

			if #var_274_0 > 0 then
				var_274_0[#var_274_0 + 1] = " "
			end

			var_274_0[#var_274_0 + 1] = arg_275_1
		end

		if arg_274_1.prefix_text ~= "" then
			local var_274_2 = arg_274_7 and arg_274_7:get("Prefix")
			local var_274_3 = var_274_2 and var_274_2[1] or color(150, 200, 60, 255)
			local var_274_4 = arg_274_0:apply_alpha(var_274_3, arg_274_3)

			var_274_1(arg_274_1.prefix_text, "\a" .. var_274_4:to_hex() .. arg_274_1.prefix_text)
		end

		if arg_274_1.main_text ~= "" then
			local var_274_5

			if arg_274_4 then
				var_274_5 = arg_274_0:build_rainbow_text(arg_274_1.main_text, arg_274_2, arg_274_3)
			elseif arg_274_5 == "Gradient" then
				local var_274_6 = arg_274_0:apply_alpha(arg_274_6[1] or arg_274_0.c_white, arg_274_3)
				local var_274_7 = arg_274_0:apply_alpha(arg_274_6[2] or arg_274_0.c_white, arg_274_3)

				var_274_5 = arg_274_0.string:wave(arg_274_1.main_text, arg_274_2, var_274_6, var_274_7)
			else
				local var_274_8 = arg_274_0:apply_alpha(type(arg_274_6) == "table" and arg_274_6[1] or arg_274_6 or arg_274_0.c_white, arg_274_3)

				var_274_5 = "\a" .. var_274_8:to_hex() .. arg_274_1.main_text
			end

			var_274_1(arg_274_1.main_text, var_274_5)
		end

		if arg_274_1.build_text ~= "" then
			local var_274_9 = arg_274_7 and arg_274_7:get("Build")
			local var_274_10 = var_274_9 and var_274_9[1] or color(255, 64, 64, 255)
			local var_274_11 = arg_274_0:apply_alpha(var_274_10, arg_274_3)

			var_274_1(arg_274_1.build_text, "\a" .. var_274_11:to_hex() .. arg_274_1.build_text)
		end

		return var_0_11(var_274_0)
	end,
	render = function(arg_276_0)
		if not globals.is_in_game then
			return
		end

		local var_276_0 = arg_276_0.menu.elements.global.customization.watermark_gear

		if var_276_0 == nil then
			return
		end

		if not arg_276_0.pos_loaded then
			arg_276_0:load_pos()
		end

		local var_276_1 = var_276_0.input:get()

		if var_276_1 == nil or var_276_1 == "" then
			return
		end

		local var_276_2 = globals.realtime
		local var_276_3 = var_276_0.font:get()
		local var_276_4 = arg_276_0:get_font(var_276_3)
		local var_276_5 = var_276_0.mode:get("Rainbow")
		local var_276_6 = var_276_0.mode:get("Encode")
		local var_276_7 = var_276_0.mode:get("Pulse") and var_0_6(var_276_2 * 5) * 0.5 + 0.5 or 1
		local var_276_8 = arg_276_0:parse_layout(var_276_1)

		if var_276_6 then
			var_276_8.main_text = arg_276_0:encode_text(var_276_8.main_text, var_276_2)
		end

		var_276_8.prefix_text = arg_276_0:apply_case(var_276_8.prefix_text, var_276_3)
		var_276_8.main_text = arg_276_0:apply_case(var_276_8.main_text, var_276_3)
		var_276_8.build_text = arg_276_0:apply_case(var_276_8.build_text, var_276_3)

		local var_276_9 = arg_276_0:build_layout_text(var_276_8)

		if var_276_9 == "" then
			return
		end

		if var_276_9 ~= arg_276_0._last_text or var_276_3 ~= arg_276_0._last_font_name then
			arg_276_0._cached_size = render.measure_text(var_276_4, "c", var_276_9)
			arg_276_0._cached_hw = arg_276_0._cached_size.x * 0.5
			arg_276_0._cached_hh = arg_276_0._cached_size.y * 0.5
			arg_276_0._last_text = var_276_9
			arg_276_0._last_font_name = var_276_3
		end

		local var_276_10 = arg_276_0._cached_hw
		local var_276_11 = arg_276_0._cached_hh
		local var_276_12 = var_276_0.position and var_276_0.position:get() or "Bottom"
		local var_276_13 = 8

		local function var_276_14(arg_277_0)
			if arg_277_0 == "Top" then
				return vector(arg_276_0.screen.x * 0.5, var_276_11 + var_276_13)
			elseif arg_277_0 == "Left" then
				return vector(var_276_10 + var_276_13, arg_276_0.screen.y * 0.5)
			elseif arg_277_0 == "Right" then
				return vector(arg_276_0.screen.x - var_276_10 - var_276_13, arg_276_0.screen.y * 0.5)
			end

			return vector(arg_276_0.screen.x * 0.5, arg_276_0.screen.y - var_276_11 - var_276_13)
		end

		if arg_276_0.last_position_mode == nil then
			arg_276_0.last_position_mode = var_276_12

			if arg_276_0.loaded_x ~= nil and arg_276_0.loaded_y ~= nil then
				arg_276_0.position = vector(arg_276_0.loaded_x, arg_276_0.loaded_y)

				arg_276_0:save_pos(arg_276_0.position.x, arg_276_0.position.y)

				arg_276_0.loaded_x = nil
				arg_276_0.loaded_y = nil
			elseif arg_276_0.position.x == 0 and arg_276_0.position.y == 0 then
				arg_276_0.position = var_276_14(var_276_12)

				arg_276_0:save_pos(arg_276_0.position.x, arg_276_0.position.y)
			end
		elseif arg_276_0.last_position_mode ~= var_276_12 then
			arg_276_0.position = var_276_14(var_276_12)
			arg_276_0.last_position_mode = var_276_12
			arg_276_0.loaded_x = nil
			arg_276_0.loaded_y = nil

			arg_276_0:save_pos(arg_276_0.position.x, arg_276_0.position.y)
		elseif arg_276_0.loaded_x ~= nil and arg_276_0.loaded_y ~= nil then
			arg_276_0.position = vector(arg_276_0.loaded_x, arg_276_0.loaded_y)

			arg_276_0:save_pos(arg_276_0.position.x, arg_276_0.position.y)

			arg_276_0.loaded_x = nil
			arg_276_0.loaded_y = nil
		elseif arg_276_0.position.x == 0 and arg_276_0.position.y == 0 then
			arg_276_0.position = var_276_14(var_276_12)
		end

		local var_276_15, var_276_16 = var_276_0.accent_color:get()
		local var_276_17 = arg_276_0:build_colored_text(var_276_8, var_276_2, var_276_7, var_276_5, var_276_15, var_276_16, var_276_0.parts_color)
		local var_276_18 = var_0_1.get_mouse_position and var_0_1.get_mouse_position() or vector(-1, -1)
		local var_276_19 = var_0_1.get_alpha() > 0
		local var_276_20 = {
			x1 = arg_276_0.position.x - var_276_10,
			y1 = arg_276_0.position.y - var_276_11,
			x2 = arg_276_0.position.x + var_276_10,
			y2 = arg_276_0.position.y + var_276_11
		}
		local var_276_21 = arg_276_0:is_point_in_rect(var_276_18, var_276_20)

		if common.is_button_down(1) then
			if var_276_21 and not arg_276_0.dragging and var_276_19 then
				arg_276_0.dragging = true
				arg_276_0.drag_offset = vector(var_276_18.x - arg_276_0.position.x, var_276_18.y - arg_276_0.position.y)
			end
		elseif arg_276_0.dragging and common.is_button_released(1) then
			arg_276_0.dragging = false

			arg_276_0:save_pos(arg_276_0.position.x, arg_276_0.position.y)
		end

		if arg_276_0.dragging and var_276_19 then
			arg_276_0.position.x = var_0_4(var_276_10, var_0_5(arg_276_0.screen.x - var_276_10, var_276_18.x - arg_276_0.drag_offset.x))
			arg_276_0.position.y = var_0_4(var_276_11, var_0_5(arg_276_0.screen.y - var_276_11, var_276_18.y - arg_276_0.drag_offset.y))
		end

		render.text(var_276_4, arg_276_0.position, arg_276_0.c_white, "c", var_276_17)
	end,
	init = function(arg_278_0)
		local function var_278_0()
			arg_278_0:render()
		end

		local function var_278_1()
			arg_278_0:save_pos(arg_278_0.position.x, arg_278_0.position.y)
		end

		events.render(var_278_0)
		events.shutdown(var_278_1)
	end
}):struct("custom_scope_overlay")({
	animation_speed = 12,
	animated_size = 0,
	animated_gap = 0,
	overlay_ref = var_0_1.find("Visuals", "World", "Main", "Override Zoom", "Scope Overlay"),
	screen = render.screen_size(),
	center = vector(),
	lerp = function(arg_281_0, arg_281_1, arg_281_2, arg_281_3)
		return arg_281_1 + (arg_281_2 - arg_281_1) * var_0_8(arg_281_3, 0, 1)
	end,
	init = function(arg_282_0)
		arg_282_0.center = vector(var_0_2(arg_282_0.screen.x / 2 + 0.5), var_0_2(arg_282_0.screen.y / 2 + 0.5))

		local function var_282_0()
			arg_282_0:render()
		end

		local function var_282_1()
			arg_282_0.overlay_ref:override()
		end

		local function var_282_2(arg_285_0)
			arg_282_0.overlay_ref:override(arg_285_0:get() and "Remove All" or "Remove Overlay")
			events.render(var_282_0, arg_285_0:get())
			events.shutdown(var_282_1, arg_285_0:get())
		end

		arg_282_0.menu.elements.other.elements.custom_scope:set_callback(var_282_2, true)
	end,
	render = function(arg_286_0)
		if not arg_286_0.menu.elements.other.elements.custom_scope:get() then
			arg_286_0.overlay_ref:override()

			return
		end

		local var_286_0 = entity.get_local_player()

		if var_286_0 == nil or not var_286_0:is_alive() or not var_286_0.m_bIsScoped then
			return
		end

		local var_286_1 = arg_286_0.menu.elements.other.elements.custom_scope
		local var_286_2 = var_286_1.rotated:get()
		local var_286_3 = var_286_1.inverted:get()
		local var_286_4 = var_286_1.size:get()
		local var_286_5 = var_286_1.gap:get()
		local var_286_6 = {
			main = var_286_1.main_accent:get(),
			edge = var_286_1.edge_accent:get()
		}
		local var_286_7 = globals.frametime * arg_286_0.animation_speed

		arg_286_0.animated_gap = arg_286_0:lerp(arg_286_0.animated_gap, var_286_5, var_286_7)
		arg_286_0.animated_size = arg_286_0:lerp(arg_286_0.animated_size, var_286_4, var_286_7)

		local var_286_8
		local var_286_9

		if var_286_3 then
			var_286_8, var_286_9 = var_286_6.main, var_286_6.edge
		else
			var_286_8, var_286_9 = var_286_6.edge, var_286_6.main
		end

		if var_286_2 then
			render.push_rotation(45, arg_286_0.screen / 2 + 1)
		end

		local var_286_10 = 1

		render.gradient(vector(arg_286_0.center.x, arg_286_0.center.y - arg_286_0.animated_gap - arg_286_0.animated_size), vector(arg_286_0.center.x + var_286_10, arg_286_0.center.y - arg_286_0.animated_gap), var_286_8, var_286_8, var_286_9, var_286_9)
		render.gradient(vector(arg_286_0.center.x, arg_286_0.center.y + arg_286_0.animated_gap + 1), vector(arg_286_0.center.x + var_286_10, arg_286_0.center.y + arg_286_0.animated_gap + arg_286_0.animated_size), var_286_9, var_286_9, var_286_8, var_286_8)
		render.gradient(vector(arg_286_0.center.x - arg_286_0.animated_gap - arg_286_0.animated_size, arg_286_0.center.y), vector(arg_286_0.center.x - arg_286_0.animated_gap, arg_286_0.center.y + var_286_10), var_286_8, var_286_9, var_286_8, var_286_9)
		render.gradient(vector(arg_286_0.center.x + arg_286_0.animated_gap + 1, arg_286_0.center.y), vector(arg_286_0.center.x + arg_286_0.animated_gap + arg_286_0.animated_size, arg_286_0.center.y + var_286_10), var_286_9, var_286_8, var_286_9, var_286_8)

		if var_286_2 then
			render.pop_rotation()
		end
	end
}):struct("log_events_runtime")({
	data = {},
	logs_ref = var_0_1.find("Miscellaneous", "Main", "Other", "Log Events"),
	hitboxes = {
		[0] = "generic",
		"head",
		"chest",
		"stomach",
		"left arm",
		"right arm",
		"left leg",
		"right leg",
		"neck",
		"generic",
		"gear"
	},
	verbs = {
		inferno = "Burned",
		knife = "Knifed",
		hegrenade = "Naded"
	},
	branded_printing = function(arg_287_0, arg_287_1)
		if arg_287_0.menu.elements.other.elements.log_events.remove_prefix:get() then
			print_raw(arg_287_1)
			print_dev(arg_287_1)

			return
		end

		local var_287_0 = arg_287_0.menu.elements.other.elements.log_events.console_color:get("Prefix")[1]:to_hex()
		local var_287_1 = "[\a" .. var_287_0 .. star .. "\aDEFAULT" .. sync .. "]"
		local var_287_2 = var_0_9("%s %s", var_287_1, arg_287_1)

		print_raw(var_287_2)
		print_dev(var_287_2)
	end,
	fmt = function(arg_288_0, arg_288_1, arg_288_2)
		if type(arg_288_1) ~= "string" then
			arg_288_1 = tostring(arg_288_1)
		end

		if type(arg_288_2) == "userdata" then
			arg_288_2 = arg_288_2:to_hex()
		end

		return "\a" .. arg_288_2 .. arg_288_1 .. "\aDEFAULT"
	end,
	init = function(arg_289_0)
		if arg_289_0.logs_ref ~= nil then
			arg_289_0.logs_ref:override("")
		end

		local function var_289_0(arg_290_0)
			arg_289_0:console_aim_ack(arg_290_0)
		end

		local function var_289_1(arg_291_0)
			arg_289_0:console_player_hurt(arg_291_0)
		end

		local function var_289_2(arg_292_0)
			arg_289_0:aim_fire(arg_292_0)
		end

		local function var_289_3(arg_293_0)
			local var_293_0 = arg_293_0:get()

			events.aim_fire(var_289_2, var_293_0)
			events.aim_ack(var_289_0, var_293_0)
			events.player_hurt(var_289_1, var_293_0)
		end

		arg_289_0.menu.elements.other.elements.log_events.console_logs:set_callback(var_289_3, true)

		local function var_289_4(arg_294_0)
			arg_289_0:console_purchase(arg_294_0)
		end

		local function var_289_5(arg_295_0)
			events.item_purchase(var_289_4, arg_295_0:get())
		end

		arg_289_0.menu.elements.other.elements.log_events.console_purchases:set_callback(var_289_5, true)

		local function var_289_6(arg_296_0)
			arg_289_0:player_hurt(arg_296_0)
		end

		local function var_289_7(arg_297_0)
			arg_289_0:aim_ack(arg_297_0)
		end

		local function var_289_8(arg_298_0)
			local var_298_0 = arg_298_0:get()

			events.player_hurt(var_289_6, var_298_0)
			events.aim_fire(var_289_2, var_298_0)
			events.aim_ack(var_289_7, var_298_0)
		end

		arg_289_0.menu.elements.other.elements.log_events.new_logs:set_callback(var_289_8, true)

		local function var_289_9(arg_299_0)
			arg_289_0:new_purchase(arg_299_0)
		end

		local function var_289_10(arg_300_0)
			events.item_purchase(var_289_9, arg_300_0:get())
		end

		arg_289_0.menu.elements.other.elements.log_events.new_purchases:set_callback(var_289_10, true)
	end,
	console_aim_ack = function(arg_301_0, arg_301_1)
		local var_301_0 = arg_301_1.target

		if var_301_0 == nil then
			return
		end

		local var_301_1 = var_301_0:get_name()
		local var_301_2 = arg_301_0.hitboxes[arg_301_1.hitgroup]
		local var_301_3 = arg_301_0.hitboxes[arg_301_1.wanted_hitgroup]
		local var_301_4 = arg_301_0.menu.elements.other.elements.log_events.console_color:get("Main")[1]:to_hex()
		local var_301_5 = globals.server_tick
		local var_301_6 = var_0_4(1, var_0_2(2 / globals.tickinterval))

		for iter_301_0, iter_301_1 in pairs(arg_301_0.data) do
			if var_301_6 < var_301_5 - iter_301_1.tick then
				arg_301_0.data[iter_301_0] = nil
			end
		end

		local var_301_7 = arg_301_0.data[arg_301_1.id]
		local var_301_8 = var_301_7 and var_0_4(var_301_5 - var_301_7.tick - 1, -2) or 0

		if arg_301_1.state == nil then
			arg_301_0:branded_printing(var_0_9("\a%sHit \aDEFAULTshot at %s's %s for \a%s%d(%d) \aDEFAULTdamage (hc: \a%s%d%%\aDEFAULT) (bt: \a%s%s\aDEFAULT)", var_301_4, var_301_1, var_301_2, var_301_4, arg_301_1.damage, arg_301_1.wanted_damage, var_301_4, arg_301_1.hitchance, var_301_4, arg_301_1.backtrack, var_301_4, var_301_8))
		else
			arg_301_0:branded_printing(var_0_9("\a%sMissed \aDEFAULTshot at %s's %s due to \a%s%s \aDEFAULT(hc: \a%s%d%%\aDEFAULT) (damage: \a%s%d\aDEFAULT) (bt: \a%s%s\aDEFAULT)", var_301_4, var_301_1, var_301_3, var_301_4, arg_301_1.state, var_301_4, arg_301_1.hitchance, var_301_4, arg_301_1.wanted_damage, var_301_4, arg_301_1.backtrack, var_301_4, var_301_8))
		end
	end,
	console_player_hurt = function(arg_302_0, arg_302_1)
		local var_302_0 = entity.get_local_player()
		local var_302_1 = entity.get(arg_302_1.userid, true)
		local var_302_2 = entity.get(arg_302_1.attacker, true)

		if var_302_0 == nil or var_302_1 == nil or var_302_2 == nil then
			return
		end

		if var_302_1 == var_302_0 or var_302_2 ~= var_302_0 then
			return
		end

		local var_302_3 = arg_302_0.verbs[arg_302_1.weapon]

		if var_302_3 == nil then
			return
		end

		local var_302_4 = arg_302_0.menu.elements.other.elements.log_events.console_color:get("Main")[1]:to_hex()
		local var_302_5 = var_302_1:get_name()

		arg_302_0:branded_printing(var_0_9("%s \a%s%s \aDEFAULTfor \a%s%d \aDEFAULTdamage (%d health remaining)", var_302_3, var_302_4, var_302_5, var_302_4, arg_302_1.dmg_health, arg_302_1.health))
	end,
	console_purchase = function(arg_303_0, arg_303_1)
		local var_303_0 = entity.get(arg_303_1.userid, true)

		if var_303_0 == nil or not var_303_0:is_alive() then
			return
		end

		if var_303_0:is_enemy() == false then
			return
		end

		if arg_303_1.weapon == "weapon_unknown" then
			return
		end

		local var_303_1 = arg_303_0.menu.elements.other.elements.log_events.console_color:get("Main")[1]:to_hex()
		local var_303_2 = var_303_0:get_name()

		arg_303_0:branded_printing(var_0_9("\a%s%s \aDEFAULTbought \a%s%s\aDEFAULT", var_303_1, var_303_2, var_303_1, arg_303_1.weapon))
	end,
	player_hurt = function(arg_304_0, arg_304_1)
		local var_304_0 = entity.get(arg_304_1.attacker, true)
		local var_304_1 = entity.get(arg_304_1.userid, true)

		if var_304_0 ~= entity.get_local_player() then
			return
		end

		local var_304_2 = var_304_1:get_name()
		local var_304_3 = arg_304_0.hitboxes[arg_304_1.hitgroup] or "gear"
		local var_304_4 = arg_304_0.verbs[arg_304_1.weapon]
		local var_304_5 = arg_304_0.menu.elements.other.elements.log_events.new_style_color:get("Main")[1]

		if var_304_4 ~= nil and var_304_3 == "generic" then
			arg_304_0.menu:branded_print(var_0_9("%s %s for %s damage (%s health remaining)", var_304_4, arg_304_0:fmt(var_304_2, var_304_5), arg_304_0:fmt(arg_304_1.dmg_health, var_304_5), arg_304_0:fmt(arg_304_1.health, var_304_5)), true)
		end
	end,
	aim_fire = function(arg_305_0, arg_305_1)
		local var_305_0 = entity.get_local_player()

		if var_305_0 == nil or not var_305_0:is_alive() then
			return
		end

		arg_305_0.data[arg_305_1.id] = {
			target = arg_305_1.target,
			tick = globals.server_tick
		}
	end,
	aim_ack = function(arg_306_0, arg_306_1)
		local var_306_0 = globals.server_tick
		local var_306_1 = arg_306_0._ack_threshold_ticks or var_0_4(1, var_0_2(2 / globals.tickinterval))

		arg_306_0._ack_threshold_ticks = var_306_1

		for iter_306_0, iter_306_1 in pairs(arg_306_0.data) do
			if var_306_1 < var_306_0 - iter_306_1.tick then
				arg_306_0.data[iter_306_0] = nil
			end
		end

		local var_306_2 = arg_306_0.data[arg_306_1.id]

		if var_306_2 == nil then
			return
		end

		arg_306_0.data[arg_306_1.id] = nil

		local var_306_3 = arg_306_1.target or var_306_2.target

		if var_306_3 == nil then
			return
		end

		local var_306_4 = var_306_3:get_name()

		var_306_4 = #var_306_4 > 16 and var_306_4:sub(0, 16) .. "..." or var_306_4

		local var_306_5 = var_0_4(globals.server_tick - var_306_2.tick - 1, -2)
		local var_306_6 = arg_306_0.hitboxes[arg_306_1.hitgroup]
		local var_306_7 = arg_306_0.hitboxes[arg_306_1.wanted_hitgroup]
		local var_306_8 = arg_306_0.menu.elements.other.elements.log_events.new_style_color:get("Main")[1]

		if arg_306_1.state == nil then
			local var_306_9 = arg_306_1.damage ~= arg_306_1.wanted_damage and var_0_9("(%s)", arg_306_1.wanted_damage) or ""
			local var_306_10 = var_306_3:is_dormant() and "Dormant hit" or var_306_3:is_alive() and "Hit" or "Killed"
			local var_306_11 = var_306_6 ~= var_306_7 and var_0_9("(%s)", var_306_7) or ""

			arg_306_0.menu:branded_print(var_0_9("%s %s in the %s%s for %s%s damage (hc: %s%% · bt: %st)", var_306_10, arg_306_0:fmt(var_306_4, var_306_8), arg_306_0:fmt(var_306_6, var_306_8), var_306_11, arg_306_0:fmt(arg_306_1.damage, var_306_8), var_306_9, arg_306_0:fmt(arg_306_1.hitchance, var_306_8), arg_306_0:fmt(arg_306_1.backtrack, var_306_8), arg_306_0:fmt(var_306_5, var_306_8)), true)
		else
			arg_306_0.menu:branded_print(var_0_9("Missed %s's %s due to %s for %s damage (hc: %s%% · bt: %st)", arg_306_0:fmt(var_306_4, var_306_8), arg_306_0:fmt(var_306_7, var_306_8), arg_306_0:fmt(arg_306_1.state, var_306_8), arg_306_0:fmt(arg_306_1.wanted_damage, var_306_8), arg_306_0:fmt(arg_306_1.hitchance, var_306_8), arg_306_0:fmt(arg_306_1.backtrack, var_306_8), arg_306_0:fmt(var_306_5, var_306_8)), false)
		end
	end,
	new_purchase = function(arg_307_0, arg_307_1)
		local var_307_0 = entity.get(arg_307_1.userid, true)

		if var_307_0 == nil or not var_307_0:is_alive() then
			return
		end

		if var_307_0:is_enemy() == false then
			return
		end

		if arg_307_1.weapon == "weapon_unknown" then
			return
		end

		local var_307_1 = arg_307_0.menu.elements.other.elements.log_events.new_style_color:get("Main")[1]
		local var_307_2 = var_307_0:get_name()

		arg_307_0.menu:branded_print(var_0_9("\aFF4040FF%s\aDEFAULT bought %s", var_307_2, arg_307_0:fmt(arg_307_1.weapon, var_307_1)), true)
	end
}):struct("sidebar")({
	init = function(arg_308_0)
		local var_308_0 = {}

		for iter_308_0 in arg_308_0.globals.name:gmatch(".[\x80-\xBF]*") do
			var_308_0[#var_308_0 + 1] = iter_308_0
			var_308_0[#var_308_0 + 1] = arg_308_0.globals.ZWSP
		end

		arg_308_0._sidebar_str = var_0_11(var_308_0)
		arg_308_0._sidebar_suffix = var_0_1.get_icon("function")
		arg_308_0._sidebar_icon = ""

		events.render(function()
			arg_308_0:render()
		end)
	end,
	render = function(arg_310_0)
		if var_0_1.get_alpha() <= 0 then
			return
		end

		local var_310_0 = var_0_1.get_style()["Link Active"]
		local var_310_1 = color(var_310_0.r, var_310_0.g, var_310_0.b, 200)
		local var_310_2 = color(var_310_0.r, var_310_0.g, var_310_0.b, 0)
		local var_310_3 = var_0_9("%s  •  %s", arg_310_0._sidebar_str, arg_310_0._sidebar_suffix)
		local var_310_4 = arg_310_0.string:wave(var_310_3, globals.realtime, var_310_1, var_310_2)

		var_0_1.sidebar(var_310_4, arg_310_0._sidebar_icon)
	end
}):struct("clientside_nickname_runtime")({
	was_applied = false,
	native_BaseLocalClient_base = var_0_14("uintptr_t**", utils.opcode_scan("engine.dll", "A1 ? ? ? ? 0F 28 C1 F3 0F 5C 80 ? ? ? ? F3 0F 11 45 ? A1 ? ? ? ? 56 85 C0 75 04 33 F6 EB 26 80 78 14 00 74 F6 8B 4D 08 33 D2 E8 ? ? ? ? 8B F0 85 F6", 1)),
	player_info_t = var_0_15("struct { int64_t unknown; int64_t steamID64; char szName[128]; int userId; char szSteamID[20]; char pad_0x00A8[0x10]; unsigned long iSteamID; char szFriendsName[128]; bool fakeplayer; bool ishltv; unsigned int customfiles[4]; unsigned char filesdownloaded; }"),
	get_info = function(arg_311_0)
		local var_311_0 = entity.get_local_player()

		if not var_311_0 then
			return nil
		end

		if arg_311_0.native_GetStringUserData == nil then
			arg_311_0.native_GetStringUserData = utils.get_vfunc(11, var_0_15("$*(__thiscall*)(void*, int, int*)", arg_311_0.player_info_t))
		end

		if arg_311_0.native_GetStringUserData == nil then
			return nil
		end

		local var_311_1 = arg_311_0.native_BaseLocalClient_base[0][0]

		if not var_311_1 or var_311_1 == 0 then
			return nil
		end

		local var_311_2 = var_0_14("void***", var_311_1 + 21184)[0]

		if not var_311_2 then
			return nil
		end

		return arg_311_0.native_GetStringUserData(var_311_2, var_311_0:get_index() - 1, nil)
	end,
	apply = function(arg_312_0, arg_312_1)
		arg_312_1 = tostring(arg_312_1 or ""):sub(1, 32)

		local var_312_0 = arg_312_0:get_info()

		if not var_312_0 then
			return false
		end

		local var_312_1 = ffi.string(var_312_0[0].szName)

		if arg_312_1 == var_312_1 then
			return true
		end

		if arg_312_0.previous_name == nil and var_312_1 ~= "" then
			arg_312_0.previous_name = var_312_1
		end

		ffi.copy(var_312_0[0].szName, arg_312_1, var_0_5(#arg_312_1 + 1, 128))

		return true
	end,
	reset = function(arg_313_0)
		local var_313_0 = arg_313_0.previous_name or panorama.MyPersonaAPI.GetName()

		arg_313_0:apply(var_313_0)

		arg_313_0.previous_name = nil
		arg_313_0.was_applied = false
	end,
	init = function(arg_314_0)
		local var_314_0 = arg_314_0.menu.elements.other.elements.clientside_nickname

		if var_314_0 == nil or var_314_0.input == nil then
			return
		end

		local function var_314_1()
			if not var_314_0:get() then
				return
			end

			local var_315_0 = var_314_0.input:get():sub(1, 32)

			if #var_315_0 == 0 then
				if arg_314_0.was_applied then
					arg_314_0:reset()
				end

				return
			end

			if arg_314_0:apply(var_315_0) then
				arg_314_0.was_applied = true
			end
		end

		local function var_314_2()
			arg_314_0:reset()
		end

		local function var_314_3(arg_317_0)
			local var_317_0 = arg_317_0:get()

			events.net_update_end(var_314_1, var_317_0)
			events.shutdown(var_314_2, var_317_0)

			if var_317_0 then
				var_314_1()
			else
				var_314_2()
			end
		end

		var_314_0:set_callback(var_314_3, true)
		events.shutdown(var_314_2)
	end
}):struct("hitmarkers_runtime")({
	world_wait_time = 5,
	screen_wait_time = 0.25,
	screen_active = false,
	screen_duration = 1,
	screen_fade_time = 0.25,
	center_y = 0,
	center_x = 0,
	hit_markers = {},
	screen = render.screen_size(),
	init = function(arg_318_0)
		arg_318_0.center_x = var_0_2(arg_318_0.screen.x / 2 + 0.5)
		arg_318_0.center_y = var_0_2(arg_318_0.screen.y / 2 + 0.5)

		local function var_318_0(arg_319_0)
			arg_318_0:player_hurt(arg_319_0)
		end

		local function var_318_1(arg_320_0)
			if arg_320_0.state == nil then
				arg_318_0:aim_ack(arg_320_0)
			end
		end

		local function var_318_2()
			arg_318_0:render()
		end

		local function var_318_3(arg_322_0)
			local var_322_0 = arg_322_0:get(1) or arg_322_0:get(2)

			events.player_hurt(var_318_0, var_322_0)
			events.aim_ack(var_318_1, var_322_0)
			events.render(var_318_2, var_322_0)
		end

		arg_318_0.menu.elements.other.elements.hitmarkers:set_callback(var_318_3, true)
	end,
	resolve_picker_color = function(arg_323_0, arg_323_1)
		if arg_323_1 == nil then
			return color(255, 255, 255, 255)
		end

		if arg_323_1.r ~= nil and arg_323_1.g ~= nil and arg_323_1.b ~= nil then
			return color(arg_323_1.r, arg_323_1.g, arg_323_1.b, arg_323_1.a or 255)
		end

		if arg_323_1.Simple ~= nil then
			local var_323_0 = arg_323_1.Simple

			if type(var_323_0) == "table" then
				var_323_0 = var_323_0[1]
			end

			if var_323_0 ~= nil and var_323_0.r ~= nil then
				return color(var_323_0.r, var_323_0.g, var_323_0.b, var_323_0.a or 255)
			end
		end

		if arg_323_1.Double ~= nil and type(arg_323_1.Double) == "table" and arg_323_1.Double[1] ~= nil then
			local var_323_1 = arg_323_1.Double[1]

			if var_323_1.r ~= nil then
				return color(var_323_1.r, var_323_1.g, var_323_1.b, var_323_1.a or 255)
			end
		end

		if type(arg_323_1) == "table" and arg_323_1[1] ~= nil then
			local var_323_2 = arg_323_1[1]

			if var_323_2 ~= nil and var_323_2.r ~= nil then
				return color(var_323_2.r, var_323_2.g, var_323_2.b, var_323_2.a or 255)
			end
		end

		return color(255, 255, 255, 255)
	end,
	draw_hit_indicator = function(arg_324_0)
		if not arg_324_0.screen_active or not globals.is_in_game then
			return
		end

		arg_324_0.screen_wait_time = arg_324_0.screen_wait_time - globals.frametime

		if arg_324_0.screen_wait_time <= 0 then
			arg_324_0.screen_duration = arg_324_0.screen_duration - globals.frametime / arg_324_0.screen_fade_time
		end

		local var_324_0 = arg_324_0:resolve_picker_color(arg_324_0.menu.elements.other.elements.screen_color:get())
		local var_324_1 = var_0_2((var_324_0.a or 255) * var_0_4(arg_324_0.screen_duration, 0))
		local var_324_2 = color(var_324_0.r, var_324_0.g, var_324_0.b, var_324_1)
		local var_324_3 = arg_324_0.center_x
		local var_324_4 = arg_324_0.center_y
		local var_324_5 = {
			{
				5,
				5,
				10,
				10
			},
			{
				-5,
				5,
				-10,
				10
			},
			{
				-5,
				-5,
				-10,
				-10
			},
			{
				5,
				-5,
				10,
				-10
			}
		}

		for iter_324_0, iter_324_1 in ipairs(var_324_5) do
			render.line(vector(var_324_3 + iter_324_1[1], var_324_4 + iter_324_1[2]), vector(var_324_3 + iter_324_1[3], var_324_4 + iter_324_1[4]), var_324_2)
		end

		if arg_324_0.screen_duration <= 0 then
			arg_324_0.screen_active = false
		end
	end,
	draw_hit_markers = function(arg_325_0)
		if not next(arg_325_0.hit_markers) then
			return
		end

		local var_325_0, var_325_1 = arg_325_0.menu.elements.other.elements.world_color:get()
		local var_325_2 = arg_325_0:resolve_picker_color(var_325_1)

		for iter_325_0 = #arg_325_0.hit_markers, 1, -1 do
			local var_325_3 = arg_325_0.hit_markers[iter_325_0]
			local var_325_4 = var_325_3.time - globals.realtime

			if var_325_4 <= 0 then
				var_0_13(arg_325_0.hit_markers, iter_325_0)
			else
				local var_325_5 = var_325_3.position:to_screen()

				if var_325_5 and var_325_5.x ~= nil then
					local var_325_6 = var_325_3.duration or arg_325_0.world_wait_time
					local var_325_7 = var_0_2((var_325_2.a or 255) * var_0_5(var_325_4 / var_0_4(var_325_6, globals.frametime), 1))
					local var_325_8 = color(var_325_2.r, var_325_2.g, var_325_2.b, var_325_7)
					local var_325_9 = 5

					render.rect(var_325_5 - vector(var_325_9, 0), var_325_5 + vector(var_325_9, 0), var_325_8)
					render.rect(var_325_5 - vector(0, var_325_9), var_325_5 + vector(0, var_325_9), var_325_8)
				end
			end
		end
	end,
	aim_ack = function(arg_326_0, arg_326_1)
		if not arg_326_0.menu.elements.other.elements.hitmarkers:get(2) then
			return
		end

		local var_326_0 = arg_326_1.aim or vector()
		local var_326_1 = arg_326_0.menu.elements.other.elements.world_duration:get() * 0.5

		arg_326_0.hit_markers[#arg_326_0.hit_markers + 1] = {
			position = var_326_0,
			time = globals.realtime + var_326_1,
			duration = var_326_1
		}
	end,
	player_hurt = function(arg_327_0, arg_327_1)
		local var_327_0 = entity.get_local_player()
		local var_327_1 = entity.get(arg_327_1.attacker, true)
		local var_327_2 = entity.get(arg_327_1.userid, true)

		if var_327_0 == nil or not var_327_0:is_alive() then
			return
		end

		if var_327_1 == var_327_0 and var_327_2 ~= var_327_1 and arg_327_0.menu.elements.other.elements.hitmarkers:get(1) then
			arg_327_0.screen_active = true
			arg_327_0.screen_wait_time = arg_327_0.menu.elements.other.elements.screen_duration:get() * 0.5
			arg_327_0.screen_duration = 1
		end
	end,
	render = function(arg_328_0)
		if arg_328_0.menu.elements.other.elements.hitmarkers:get(1) then
			arg_328_0:draw_hit_indicator()
		end

		if arg_328_0.menu.elements.other.elements.hitmarkers:get(2) then
			arg_328_0:draw_hit_markers()
		end
	end
}):struct("damage_indicator_runtime")({
	screen = render.screen_size(),
	render = function(arg_329_0)
		local var_329_0 = entity.get_local_player()

		if not var_329_0 or not var_329_0:is_alive() then
			return
		end

		if type(var_0_1.get_binds) ~= "function" then
			return
		end

		for iter_329_0, iter_329_1 in pairs(var_0_1.get_binds()) do
			if iter_329_1.name == "Min. Damage" and iter_329_1.active then
				render.text(1, vector(arg_329_0.screen.x / 2 + 4, arg_329_0.screen.y / 2 - 15), color(255, 255, 255, 255), "", tostring(iter_329_1.value))

				break
			end
		end
	end,
	init = function(arg_330_0)
		local function var_330_0()
			arg_330_0:render()
		end

		local function var_330_1(arg_332_0)
			events.render(var_330_0, arg_332_0:get())
		end

		arg_330_0.menu.elements.other.elements.damage_indicator:set_callback(var_330_1, true)
	end
}):struct("addons_runtime")({
	foot_shadows = cvar.cl_foot_contact_shadows,
	use_buy = cvar.cl_use_opens_buy_menu,
	ragdoll_physics = cvar.cl_ragdoll_physics_enable,
	no_sleeves_filter = function(arg_333_0, arg_333_1)
		if entity.get_local_player() ~= nil then
			return not arg_333_1.name:match("sleeve")
		end

		return true
	end,
	reset = function(arg_334_0)
		arg_334_0.foot_shadows:int(1)
		arg_334_0.use_buy:int(1)
		arg_334_0.ragdoll_physics:int(1)

		if arg_334_0.no_sleeves_callback ~= nil then
			events.draw_model:unset(arg_334_0.no_sleeves_callback)
		end
	end,
	apply = function(arg_335_0)
		local var_335_0 = arg_335_0.menu.elements.other.elements

		if arg_335_0.no_sleeves_callback == nil then
			function arg_335_0.no_sleeves_callback(arg_336_0)
				return arg_335_0:no_sleeves_filter(arg_336_0)
			end
		end

		if var_335_0.no_sleeves:get() then
			events.draw_model:set(arg_335_0.no_sleeves_callback)
		else
			events.draw_model:unset(arg_335_0.no_sleeves_callback)
		end

		arg_335_0.ragdoll_physics:int(var_335_0.extra:get(1) and 0 or 1)
		arg_335_0.use_buy:int(var_335_0.extra:get(2) and 0 or 1)
		arg_335_0.foot_shadows:int(var_335_0.extra:get(3) and 0 or 1)
	end,
	init = function(arg_337_0)
		events.shutdown(function()
			arg_337_0:reset()
		end)

		local function var_337_0()
			arg_337_0:apply()
		end

		arg_337_0.menu.elements.other.elements.no_sleeves:set_callback(var_337_0, true)
		arg_337_0.menu.elements.other.elements.extra:set_callback(var_337_0, true)
	end
}):struct("animations_runtime")({
	smoothed_lean = 0,
	earthquake_value = 0,
	earthquake_counter = 0,
	animation_layers_offset = 10640,
	walk_directory_ref = var_0_1.find("Aimbot", "Anti Aim", "Misc", "Leg Movement"),
	smoothed_pose_p = {},
	smoothed_layers = {},
	CAnimationLayer_pp = var_0_15("CAnimationLayer**"),
	uintptr_t = var_0_15("uintptr_t"),
	reset = function(arg_340_0)
		arg_340_0.smoothed_pose_p = {}
		arg_340_0.smoothed_layers = {}
		arg_340_0.smoothed_lean = 0
		arg_340_0.earthquake_counter = 0
		arg_340_0.earthquake_value = 0

		for iter_340_0 = 0, 12 do
			arg_340_0.smoothed_pose_p[iter_340_0] = 0
			arg_340_0.smoothed_layers[iter_340_0] = 0
		end
	end,
	override_animations = function(arg_341_0)
		local var_341_0 = entity.get_local_player()

		if not var_341_0 or not var_341_0:is_alive() then
			return
		end

		if arg_341_0.smoothed_pose_p[0] == nil or arg_341_0.smoothed_layers[0] == nil then
			arg_341_0:reset()
		end

		local var_341_1 = arg_341_0.menu.elements.other.elements
		local var_341_2 = var_0_14(arg_341_0.uintptr_t, var_341_0[0]) + arg_341_0.animation_layers_offset
		local var_341_3 = var_0_14(arg_341_0.CAnimationLayer_pp, var_341_2)[0]
		local var_341_4 = var_341_1.jitter

		if var_341_4 and var_341_4:get() then
			local var_341_5 = var_341_4.offset1
			local var_341_6 = var_341_4.offset2
			local var_341_7 = var_341_5 and var_341_5:get() or 0
			local var_341_8 = var_341_6 and var_341_6:get() or 0

			if var_341_7 > 0 or var_341_8 > 0 then
				local var_341_9 = globals.tickcount
				local var_341_10 = globals.commandack
				local var_341_11 = bit.band(var_341_0.m_fFlags, 1) ~= 0

				arg_341_0.walk_directory_ref:override("Sliding")

				local var_341_12 = var_341_7 >= 2 and var_341_7 <= 4 and var_341_8 >= 9 or var_341_8 >= 2 and var_341_8 <= 4 and var_341_7 >= 9
				local var_341_13 = var_341_7 > 0 and var_341_8 > 0

				if var_341_12 then
					if bit.band(var_341_9, 2) == 0 then
						arg_341_0.walk_directory_ref:override("Default")
					else
						arg_341_0.walk_directory_ref:override("Sliding")
					end

					if bit.band(var_341_9, 1) == 0 then
						var_341_0.m_flPoseParameter[0] = 1
						var_341_0.m_flPoseParameter[1] = 1
					else
						local var_341_14 = 50 / (var_341_9 % 8 >= 4 and 200 or 400)

						var_341_0.m_flPoseParameter[0] = var_341_14 * (math.max(var_341_7, var_341_8) / 10)
						var_341_0.m_flPoseParameter[1] = var_341_11 and 1 - var_341_14 or 0
					end
				elseif var_341_13 then
					local var_341_15 = var_341_9 % 64 / 64
					local var_341_16 = (math.sin(var_341_15 * math.pi * 2) + 1) / 2
					local var_341_17 = var_341_7 * (1 - var_341_16) + var_341_8 * var_341_16

					if bit.band(var_341_9, 3) > 1 then
						var_341_0.m_flPoseParameter[0] = 1
						var_341_0.m_flPoseParameter[1] = 1
					else
						local var_341_18 = 50 / (var_341_9 % 8 >= 4 and 200 or 400)

						var_341_0.m_flPoseParameter[0] = var_341_18 * (var_341_17 / 10)
						var_341_0.m_flPoseParameter[1] = var_341_11 and 1 - var_341_18 or 0
					end
				else
					local var_341_19 = var_341_7 > 0 and var_341_7 or var_341_8

					if bit.band(var_341_9, 3) > 1 then
						var_341_0.m_flPoseParameter[0] = 1
						var_341_0.m_flPoseParameter[1] = 1
					else
						local var_341_20 = 50 / (var_341_9 % 8 >= 4 and 200 or 400)

						var_341_0.m_flPoseParameter[0] = var_341_20 * (var_341_19 / 10)
						var_341_0.m_flPoseParameter[1] = var_341_11 and 1 - var_341_20 or 0
					end
				end

				if var_341_11 then
					arg_341_0.walk_directory_ref:override(var_341_10 % 3 == 0 and "Default" or "Sliding")
				end
			else
				arg_341_0.walk_directory_ref:override()
			end
		else
			arg_341_0.walk_directory_ref:override()
		end

		local var_341_21 = var_341_1.leaning:get()
		local var_341_22 = var_341_3[12]

		if var_341_22 then
			if var_341_21 ~= 0 then
				local var_341_23 = var_341_1.earthquake

				if var_341_23 and var_341_23:get() then
					arg_341_0.earthquake_counter = arg_341_0.earthquake_counter + 1

					if arg_341_0.earthquake_counter % 4 == 0 then
						arg_341_0.earthquake_value = math.random()
					end

					var_341_22.m_flWeight = arg_341_0.earthquake_value
					arg_341_0.smoothed_lean = arg_341_0.earthquake_value
				else
					arg_341_0.earthquake_counter = 0

					local var_341_24 = var_341_21 / 100
					local var_341_25 = var_341_0.m_vecVelocity:length2d()
					local var_341_26 = globals.tickinterval
					local var_341_27 = 5
					local var_341_28 = 130
					local var_341_29 = math.max(0, math.min((var_341_25 - var_341_27) / (var_341_28 - var_341_27), 1))
					local var_341_30 = var_341_24 * (var_341_29 * var_341_29 * (3 - 2 * var_341_29))
					local var_341_31 = var_341_26 * (var_341_30 > arg_341_0.smoothed_lean and 17 or 9)

					arg_341_0.smoothed_lean = arg_341_0.smoothed_lean + (var_341_30 - arg_341_0.smoothed_lean) * math.min(var_341_31, 1)
					var_341_22.m_flWeight = arg_341_0.smoothed_lean
				end
			elseif arg_341_0.smoothed_lean > 0.001 then
				arg_341_0.smoothed_lean = arg_341_0.smoothed_lean * 0.75
				var_341_22.m_flWeight = arg_341_0.smoothed_lean
			else
				arg_341_0.smoothed_lean = 0
			end
		end

		if var_341_1.falling:get() ~= 0 then
			var_341_0.m_flPoseParameter[6] = var_341_1.falling:get() / 10
		end

		if var_341_1.interpolating:get() > 0 then
			local var_341_32 = globals.tickinterval * var_341_1.interpolating:get()

			for iter_341_0 = 0, 12 do
				arg_341_0.smoothed_pose_p[iter_341_0] = var_341_32 * arg_341_0.smoothed_pose_p[iter_341_0] + (1 - var_341_32) * var_341_0.m_flPoseParameter[iter_341_0]
				var_341_0.m_flPoseParameter[iter_341_0] = arg_341_0.smoothed_pose_p[iter_341_0]
			end

			for iter_341_1 = 0, 12 do
				local var_341_33 = var_341_3[iter_341_1]

				arg_341_0.smoothed_layers[iter_341_1] = var_341_32 * arg_341_0.smoothed_layers[iter_341_1] + (1 - var_341_32) * var_341_33.m_flWeight
				var_341_33.m_flWeight = arg_341_0.smoothed_layers[iter_341_1]
			end
		end
	end,
	init = function(arg_342_0)
		arg_342_0:reset()

		local function var_342_0()
			arg_342_0:override_animations()
		end

		local function var_342_1()
			arg_342_0:reset()
		end

		events.post_update_clientside_animation(var_342_0)
		events.round_start(var_342_1)
		events.disconnect(var_342_1)
		events.shutdown(function()
			arg_342_0.walk_directory_ref:override()
		end)
	end
}):struct("vgui_color_runtime")({
	overridden = false,
	cached_materials = {},
	material_names = {
		"vgui_white",
		"vgui/hud/800corner1",
		"vgui/hud/800corner2",
		"vgui/hud/800corner3",
		"vgui/hud/800corner4"
	},
	init = function(arg_346_0)
		local var_346_0, var_346_1 = pcall(utils.get_vfunc, "client.dll", "GameConsole004", 5, "bool(__thiscall*)(void*)")

		if var_346_0 then
			arg_346_0.in_console_fn = var_346_1
		end

		local var_346_2, var_346_3 = pcall(utils.get_vfunc, "vguimatsurface.dll", "VGUI_Surface031", 58, "bool(__thiscall*)(void*)")

		if var_346_2 then
			arg_346_0.is_cursor_locked_fn = var_346_3
		end

		for iter_346_0, iter_346_1 in ipairs(arg_346_0.material_names) do
			materials.get_materials(iter_346_1, false, function(arg_347_0)
				arg_346_0.cached_materials[#arg_346_0.cached_materials + 1] = arg_347_0
			end)
		end

		local function var_346_4()
			arg_346_0:apply()
		end

		local function var_346_5()
			arg_346_0:restore()
		end

		local function var_346_6(arg_350_0)
			events.render(var_346_4, arg_350_0:get())

			if not arg_350_0:get() then
				arg_346_0:restore()
			end
		end

		arg_346_0.menu.elements.other.elements.vgui_color:set_callback(var_346_6, true)
		events.shutdown(var_346_5)
	end,
	is_ui_visible = function(arg_351_0)
		if arg_351_0.in_console_fn ~= nil and arg_351_0.is_cursor_locked_fn ~= nil then
			return arg_351_0.in_console_fn() or arg_351_0.is_cursor_locked_fn()
		end

		return var_0_1.get_alpha() > 0
	end,
	restore = function(arg_352_0)
		for iter_352_0, iter_352_1 in ipairs(arg_352_0.cached_materials) do
			iter_352_1:color_modulate(color())
			iter_352_1:alpha_modulate(1)
		end

		arg_352_0.overridden = false
	end,
	apply = function(arg_353_0)
		if not arg_353_0.menu.elements.other.elements.vgui_color:get() then
			if arg_353_0.overridden then
				arg_353_0:restore()
			end

			return
		end

		if not arg_353_0:is_ui_visible() then
			if arg_353_0.overridden then
				arg_353_0:restore()
			end

			return
		end

		local var_353_0 = arg_353_0.menu.elements.other.elements.vgui_color.col:get()
		local var_353_1 = type(var_353_0) == "table" and var_353_0[1] or var_353_0

		if var_353_1 == nil then
			return
		end

		local var_353_2 = var_353_1.a / 255

		for iter_353_0, iter_353_1 in ipairs(arg_353_0.cached_materials) do
			iter_353_1:color_modulate(var_353_1)
			iter_353_1:alpha_modulate(var_353_2)
		end

		arg_353_0.overridden = true
	end
}):struct("aa_arrows_runtime")({
	padding = 40,
	screen = render.screen_size(),
	center = vector(0, 0),
	big_font = render.load_font("museo900", 20, "ad"),
	render = function(arg_354_0)
		local var_354_0 = entity.get_local_player()

		if not var_354_0 or not var_354_0:is_alive() then
			return
		end

		local var_354_1 = arg_354_0.menu.elements.other.elements.arrows
		local var_354_2, var_354_3 = pcall(function()
			return arg_354_0.menu.elements.angles.hotkeys.manual_yaw
		end)

		if not var_354_2 or not var_354_3 then
			return
		end

		local var_354_4 = var_354_3:get()

		if var_354_4 ~= "Left" and var_354_4 ~= "Right" and var_354_4 ~= "Forward" then
			return
		end

		local var_354_5 = var_354_1.accent and var_354_1.accent:get() or color(255, 255, 255, 255)

		if type(var_354_5) == "table" then
			var_354_5 = var_354_5[1] or color(255, 255, 255, 255)
		end

		local var_354_6 = ({
			Default = 1,
			Pixel = 2,
			Console = 3,
			Bold = 4,
			Large = arg_354_0.big_font
		})[var_354_1.font and var_354_1.font:get()] or 1
		local var_354_7
		local var_354_8
		local var_354_9

		if var_354_4 == "Left" then
			var_354_7 = var_354_1.left and var_354_1.left:get() or "<"

			local var_354_10 = render.measure_text(var_354_6, "", var_354_7)

			var_354_9 = vector(arg_354_0.center.x - arg_354_0.padding - var_354_10.x, arg_354_0.center.y - var_354_10.y * 0.5)
		elseif var_354_4 == "Right" then
			var_354_7 = var_354_1.right and var_354_1.right:get() or ">"

			local var_354_11 = render.measure_text(var_354_6, "", var_354_7)

			var_354_9 = vector(arg_354_0.center.x + arg_354_0.padding, arg_354_0.center.y - var_354_11.y * 0.5)
		elseif var_354_4 == "Forward" then
			var_354_7 = var_354_1.forward and var_354_1.forward:get() or "^"

			local var_354_12 = render.measure_text(var_354_6, "", var_354_7)

			var_354_9 = vector(arg_354_0.center.x - var_354_12.x * 0.5, arg_354_0.center.y - arg_354_0.padding - var_354_12.y)
		end

		local var_354_13 = 0.5 + 0.5 * math.abs(math.sin(globals.realtime))
		local var_354_14, var_354_15, var_354_16, var_354_17 = var_354_5:unpack()

		render.text(var_354_6, var_354_9, color(var_354_14, var_354_15, var_354_16, var_354_17 * var_354_13), "a", var_354_7)
	end,
	init = function(arg_356_0)
		arg_356_0.center = vector(arg_356_0.screen.x * 0.5, arg_356_0.screen.y * 0.5)

		local function var_356_0()
			arg_356_0:render()
		end

		local function var_356_1(arg_358_0)
			events.render(var_356_0, arg_358_0:get())
		end

		arg_356_0.menu.elements.other.elements.arrows:set_callback(var_356_1, true)
	end
}):struct("star_clantag_runtime")({
	step = 1,
	speed = 10,
	ref = var_0_1.find("Miscellaneous", "Main", "In-Game", "Clan Tag"),
	list = {
		"s",
		"st",
		"sta",
		"star",
		"stars",
		"starsy",
		"starsyn",
		"starsync",
		"starsync",
		"starsync",
		"starsync",
		"starsync",
		"starsync",
		"starsync",
		"tarsync",
		"arsync",
		"rsync",
		"sync",
		"ync",
		"nc",
		"c",
		""
	},
	init = function(arg_359_0)
		local var_359_0 = arg_359_0.menu.elements.other.elements.star_clantag

		if var_359_0 == nil then
			return
		end

		local function var_359_1()
			if not globals.is_in_game then
				return
			end

			local var_360_0 = var_0_2(globals.tickcount / arg_359_0.speed) % #arg_359_0.list + 1

			if var_360_0 == arg_359_0.step then
				return
			end

			arg_359_0.step = var_360_0

			if arg_359_0.ref then
				arg_359_0.ref:override(false)
			end

			common.set_clan_tag(arg_359_0.list[var_360_0] or "")
		end

		local function var_359_2()
			common.set_clan_tag("")

			if arg_359_0.ref then
				arg_359_0.ref:override()
			end
		end

		local function var_359_3(arg_362_0)
			events.net_update_end(var_359_1, arg_362_0:get())
			events.shutdown(var_359_2, arg_362_0:get())

			if not arg_362_0:get() then
				var_359_2()
			end
		end

		var_359_0:set_callback(var_359_3, true)
		events.shutdown(var_359_2)
	end
}):run()
