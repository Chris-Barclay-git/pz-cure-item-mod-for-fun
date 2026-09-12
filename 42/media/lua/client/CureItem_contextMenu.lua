local function onFillInventoryObjectContextMenu(player, context, items)
    local playerObj = getSpecificPlayer(player)
    if not playerObj then return end

    -- find our item in the raw item list (items can be ItemStacks or InventoryItems)
    local serum = nil
    for _, v in ipairs(items) do
        local item = type(v) == "table" and v.items[1] or v
        if item:getFullType() == "CureItem.CureSerum" then
            serum = item
            break
        end
    end
    if not serum then return end

    local bodyDamage = playerObj:getBodyDamage()
    if not bodyDamage:IsInfected() then return end -- only show the option if actually infected

    context:addOption("Use Serum (Cure Infection)", playerObj, function()
        bodyDamage:setInfected(false)

        -- also clear any bite/scratch wounds so they don't keep the player "infected"
        for i = 0, bodyDamage:getBodyParts():size() - 1 do
            local part = bodyDamage:getBodyParts():get(i)
            if part:bitten() then
                part:SetBitten(false, false)
            end
            if part:scratched() then
                part:setScratched(false, true)
            end
        end

        playerObj:getInventory():Remove(serum)
        playerObj:Say("The infection... it's gone.")
    end)
end

Events.OnFillInventoryObjectContextMenu.Add(onFillInventoryObjectContextMenu)
