--==============================================================
--  MADDY AIMBOT ONLY
--  Extracted from maddy_hack_redesign.lua
--  Only the existing Aimbot modes are retained.
--==============================================================

gg.setVisible(false)
gg.clearResults()
gg.clearList()

local menuuuvis = 1

--==============================================================
--  MINIMAL UI HELPERS
--==============================================================
local MUI = {}
MUI.ON  = "⊂❍ "
MUI.OFF = "❍⊃ "
MUI.HR  = "━━━━━━━━━━━━━━━━"
MUI.hr  = "────────────────"

function MUI.isOn(state)
    return state == MUI.ON or state == true
end

function MUI.sw(name, state)
    if MUI.isOn(state) then
        return "●   " .. name .. "   ·   ON"
    end
    return "○   " .. name
end

function MUI.go(name)
    return "►   " .. name
end

function MUI.back()
    return "◄   Back"
end

function MUI.head(path, sub)
    local title = "M A D D Y   ›   " .. path .. "\n" .. MUI.hr
    if type(sub) == "number" then
        title = title .. "\n" .. (sub > 0 and (sub .. " active") or "All off") .. "   ·   ● on    ○ off"
    elseif sub then
        title = title .. "\n" .. sub
    end
    return title
end

function MUI.brand()
    return "M A D D Y   H A C K S\nAIMBOT ONLY\n" .. MUI.HR
end

--==============================================================
--  AIMBOT MODELS
--==============================================================
local AIM_DEFAULT = "1042536202"

local aim_st = {
    {n = "Ultra Legit", v = "1051999999", s = false},
    {n = "Legit",       v = "1055999999", s = false},
    {n = "Medium",      v = "1076999999", s = false},
    {n = "Ultra",       v = "1080999999", s = false},
    {n = "HvH",         v = "1089999999", s = false}
}

function MUI.n_aim()
    local count = 0
    for _, model in ipairs(aim_st) do
        if model.s then count = count + 1 end
    end
    return count
end

--==============================================================
--  NEW AIM MODELS
--==============================================================
function aimnew()
    local inNewAim = true

    while inNewAim do
        gg.setVisible(false)

        local names = {}
        local active = MUI.n_aim()

        for i, model in ipairs(aim_st) do
            names[#names + 1] = MUI.sw(model.n, model.s)
        end
        names[#names + 1] = MUI.back()

        local choice = gg.choice(names, nil, MUI.head("AIMBOT   ›   NEW MODELS", active))

        if choice and choice <= #aim_st then
            local model = aim_st[choice]
            local turningOn = not model.s

            gg.clearResults()
            gg.setRanges(gg.REGION_C_ALLOC | gg.REGION_OTHER)

            if turningOn then
                gg.searchNumber(AIM_DEFAULT, gg.TYPE_DWORD)
                if gg.getResultCount() > 0 then
                    gg.getResults(10000)
                    gg.editAll(model.v, gg.TYPE_DWORD)
                    model.s = true
                    gg.toast("MADDY  ·  " .. model.n .. " activated")
                else
                    gg.toast("MADDY  ·  Value not found")
                end
            else
                gg.searchNumber(model.v, gg.TYPE_DWORD)
                if gg.getResultCount() > 0 then
                    gg.getResults(10000)
                    gg.editAll(AIM_DEFAULT, gg.TYPE_DWORD)
                    model.s = false
                    gg.toast("MADDY  ·  " .. model.n .. " deactivated")
                else
                    gg.toast("MADDY  ·  Value not found")
                end
            end

            gg.clearResults()
        elseif choice == #aim_st + 1 then
            inNewAim = false
        elseif choice == nil then
            inNewAim = false
        end
    end
end

--==============================================================
--  OLD AIM MODELS
--==============================================================
function aimold()
    local aims = {
        {"Ultra Legit", "1051999999", AIM_DEFAULT},
        {"Legit",       "1055999999", AIM_DEFAULT},
        {"Medium",      "1076999999", AIM_DEFAULT},
        {"Ultra",       "1080999999", AIM_DEFAULT},
        {"HvH",         "1089999999", AIM_DEFAULT}
    }

    local names = {}
    for _, model in ipairs(aims) do
        names[#names + 1] = MUI.go(model[1])
    end
    names[#names + 1] = MUI.back()

    local choice = gg.choice(names, nil, MUI.head(
        "AIMBOT   ›   OLD MODELS",
        "Pick a model   ·   tap the GG icon to stop"
    ))

    if choice and choice <= #aims then
        gg.setVisible(false)
        gg.toast("MADDY  ·  Running  ·  tap the GG icon to stop")

        for _ = 1, 10000 do
            if gg.isVisible() then break end

            gg.clearResults()
            gg.setRanges(gg.REGION_C_ALLOC | gg.REGION_OTHER)
            gg.searchNumber(aims[choice][3], gg.TYPE_DWORD)

            if gg.getResultCount() > 0 then
                gg.getResults(10000)
                gg.editAll(aims[choice][2], gg.TYPE_DWORD)
            end
            gg.clearResults()

            for _ = 1, 20 do
                if gg.isVisible() then
                    gg.setVisible(false)
                    gg.clearResults()
                    gg.setRanges(gg.REGION_C_ALLOC | gg.REGION_C_DATA | gg.REGION_OTHER)
                    gg.searchNumber(aims[choice][2], gg.TYPE_DWORD)

                    if gg.getResultCount() > 0 then
                        gg.getResults(10000)
                        gg.editAll(aims[choice][3], gg.TYPE_DWORD)
                    end

                    gg.clearResults()
                    gg.toast("MADDY  ·  Stopped  ·  back to menu")
                    return aimold()
                end
                gg.sleep(200)
            end
        end

        gg.setVisible(true)
        gg.clearResults()
    elseif choice == #aims + 1 then
        return
    end
end

--==============================================================
--  AIMBOT MENU
--==============================================================
function MaddyAimMenu()
    local inAimMenu = true

    while inAimMenu do
        gg.setVisible(false)
        local choice = gg.choice({
            MUI.go("Old Aim Models"),
            MUI.go("New Aim Models"),
            MUI.back()
        }, nil, MUI.head("AIMBOT", MUI.n_aim()))

        if choice == 1 then
            aimold()
        elseif choice == 2 then
            aimnew()
        elseif choice == 3 or choice == nil then
            inAimMenu = false
        end
    end
end

--==============================================================
--  MAIN MENU — AIMBOT ONLY
--==============================================================
function mainMenu()
    menuuuvis = 0

    local choice = gg.choice({
        MUI.go("Aimbot"),
        "✕   Exit"
    }, nil, MUI.brand())

    if choice == 1 then
        MaddyAimMenu()
    elseif choice == 2 then
        gg.clearResults()
        gg.setVisible(true)
        os.exit()
    end

    menuuuvis = -1
end

--==============================================================
--  SCRIPT START
--==============================================================
gg.alert(
    "M A D D Y   H A C K S\nAIMBOT ONLY\n" .. MUI.HR ..
    "\n\nOnly Aimbot options are included.",
    "Start"
)

gg.toast("MADDY  ·  Aimbot loaded")

while true do
    if gg.isVisible(true) then
        menuuuvis = 1
        gg.setVisible(false)
    end

    if menuuuvis == 1 then
        mainMenu()
    end

    gg.sleep(100)
end
