-- This file is loaded from "CasterName.toc"
-- Addon by Acrilion

hooksecurefunc(GameTooltip, "SetUnitAura", function(self, unit, index, filter)
    local caster = select(8, UnitAura(unit, index, filter))
    if caster and UnitExists(caster) then
        local _, classFileName = UnitClass(caster)
        local color = RAID_CLASS_COLORS[classFileName]
        GameTooltip:AddLine(""..UnitName(caster), color.r, color.g, color.b, 1)
        GameTooltip:Show()
    end
end)
