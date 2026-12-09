-- ~/.config/hypr/configs/monitors-windows-and-workspaces.lua
local dp1_name    = os.getenv("WM_DP1_NAME") or "DP-1"
local dp1_res     = os.getenv("WM_DP1_RES") or "preferred"
local dp1_pos     = os.getenv("WM_DP1_POS") or "auto"
local dp1_scaling = tonumber(os.getenv("WM_DP1_SCALING")) or 1

local dp2_name    = os.getenv("WM_DP2_NAME") or "DP-2"
local dp2_res     = os.getenv("WM_DP2_RES") or "preferred"
local dp2_pos     = os.getenv("WM_DP2_POS") or "auto"
local dp2_scaling = tonumber(os.getenv("WM_DP2_SCALING")) or 1

hl.monitor({
    output = dp1_name,
    mode = dp1_res,
    position = dp1_pos,
    scale = dp1_scaling,
})

hl.monitor({
    output = dp2_name,
    mode = dp2_res,
    position = dp2_pos,
    scale = dp2_scaling,
})

-- Unscale XWayland
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-- Bind workspaces 1-10 to DP1 and 11-20 to DP2
for i = 1, 10 do
    hl.workspace_rule({ workspace = tostring(i), monitor = dp1_name })
end

for i = 11, 20 do
    hl.workspace_rule({ workspace = tostring(i), monitor = dp2_name })
end