local addonName, SnowfallKeyPress = ...

local mainFrame = CreateFrame("Frame", "SnowfallKeyPressMainFrame", UIParent, "BasicFrameTemplateWithInset")
mainFrame:SetSize(350, 200)
mainFrame:SetPoint("CENTER")
mainFrame:SetMovable(true)
mainFrame:EnableMouse(true)
mainFrame:RegisterForDrag("LeftButton")
mainFrame:SetScript("OnDragStart", mainFrame.StartMoving)
mainFrame:SetScript("OnDragStop", mainFrame.StopMovingOrSizing)
mainFrame:Hide()

mainFrame.title = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
mainFrame.title:SetPoint("TOP", mainFrame, "TOP", 0, -25)
mainFrame.title:SetText("SnowfallKeyPress")

local enableCheckbox = CreateFrame("CheckButton", nil, mainFrame, "UICheckButtonTemplate")
enableCheckbox:SetPoint("TOPLEFT", 20, -50)
enableCheckbox.Text:SetFontObject("GameFontHighlight")
enableCheckbox.Text:SetText("Enable Key Press Mode")
enableCheckbox.Text:SetPoint("LEFT", enableCheckbox, "RIGHT", 10, 0)

enableCheckbox:SetScript("OnClick", function(self)
    SnowfallKeyPressSettings.enabled = self:GetChecked()
    SetCVar("ActionButtonUseKeyDown", SnowfallKeyPressSettings.enabled and 1 or 0)
end)

local branding = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
branding:SetPoint("BOTTOM", mainFrame, "BOTTOM", 0, 10)
branding:SetText("|cffffd700c0ded by enjoymygripz|r")

local closeButton = CreateFrame("Button", nil, mainFrame, "UIPanelButtonTemplate")
closeButton:SetSize(120, 25)
closeButton:SetPoint("BOTTOM", mainFrame, "BOTTOM", 0, 40)
closeButton:SetText("Close")
closeButton:SetScript("OnClick", function()
    mainFrame:Hide()
end)

SLASH_SNOWFALLKEYPRESS1 = "/snowpress"
SlashCmdList["SNOWFALLKEYPRESS"] = function()
    if mainFrame:IsShown() then
        mainFrame:Hide()
    else
        mainFrame:Show()
        enableCheckbox:SetChecked(SnowfallKeyPressSettings.enabled)
    end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:SetScript("OnEvent", function(_, event, addon)
    if event == "ADDON_LOADED" and addon == addonName then
        if not SnowfallKeyPressSettings then
            SnowfallKeyPressSettings = {enabled = true}
        end

        SetCVar("ActionButtonUseKeyDown", SnowfallKeyPressSettings.enabled and 1 or 0)

        print("|cffffd700SnowfallKeyPress|r: Use /snowpress to open settings.")
        print("|cffffd700SnowfallKeyPress|r: Feedback and suggestions? Leave a comment!")
    end
end)
