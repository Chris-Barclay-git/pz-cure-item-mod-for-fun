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
        playerObj:getInventory():Remove(serum)
        playerObj:Say("The infection... it's gone.")
    end)
end

Events.OnFillInventoryObjectContextMenu.Add(onFillInventoryObjectContextMenu)
