-- Feedback links for the XPBrasil fork. The GitHub bug form receives the current guide context.
local _, OXP = ...
local Feedback = {}
OXP.Feedback = Feedback

local Style, L = OXP.Style, OXP.L
local C = Style.C

local GITHUB = "https://github.com/KunlaiCore/XPBrasil"
local CURSEFORGE = "https://www.curseforge.com/projects/1792509"
local PATREON = "https://www.patreon.com/cw/Mjared/membership"
Feedback.links = {
    bug = GITHUB .. "/issues/new?template=bug_report.yml",
    suggestion = GITHUB .. "/issues/new?template=suggestion.yml",
    issues = GITHUB .. "/issues",
    rate = CURSEFORGE,
    support = PATREON,
}

function Feedback.UrlEncode(s)
    s = OXP.Text.Strip(tostring(s or "")):gsub("[\r\n]+", " ")
    return (s:gsub("[^A-Za-z0-9%-%._~ ]", function(c) return ("%%%02X"):format(c:byte()) end):gsub(" ", "+"))
end

--- What the GitHub bug form is filled in with.
function Feedback.BugInfo()
    local g = OXP.Engine.GetGuide()
    local step, guide = L("Not applicable"), L("None")
    if g then
        local _, total = OXP.Engine.GetProgress(g)
        local position = OXP.Engine.GetPosition()
        if position and total and total > 0 then step = L("%d of %d"):format(math.min(position, total), total) end
        local tab = OXP.GuidePicker and OXP.GuidePicker.TabOf(g)
        local title = OXP.Registry.DisplayName(g)
        guide = tab and (L(tab) .. " — " .. title) or title
    end
    local p = OXP.Player
    return {
        version = tostring(OXP.version),
        guide = guide,
        step = step,
        character = (L("%s %s, level %s")):format(tostring(p.race), tostring(p.class), tostring(p.level)),
        zone = GetRealZoneText and GetRealZoneText() or "",
    }
end

function Feedback.BugLink()
    local info = Feedback.BugInfo()
    local E = Feedback.UrlEncode
    local zone = info.zone ~= "" and L(" in %s"):format(OXP.Locale.Place(info.zone)) or ""
    return ("%s&version=%s&guide=%s&step=%s&character=%s"):format(Feedback.links.bug, E(info.version),
        E(info.guide), E(info.step), E(info.character .. zone))
end

-- a one-line box holding a link: clicking selects it all, typing can't change it
local function LinkBox(parent)
    local box = CreateFrame("EditBox", nil, parent, "BackdropTemplate")
    box:SetHeight(22)
    box:SetAutoFocus(false)
    box:SetFontObject("GameFontHighlightSmall")
    box:SetTextInsets(6, 6, 0, 0)
    Style.Backdrop(box, { 10 / 255, 11 / 255, 14 / 255, 1 }, C.line)
    function box:SetLink(url)
        self.url = url
        self:SetText(url)
        self:SetCursorPosition(0)
    end
    box:SetScript("OnTextChanged", function(self, user)
        if user and self.url then
            self:SetText(self.url)
            self:HighlightText()
        end
    end)
    box:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
    box:SetScript("OnEditFocusLost", function(self) self:HighlightText(0, 0) end)
    box:SetScript("OnMouseUp", function(self) self:HighlightText() end)
    box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    box:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    return box
end

local SECTIONS = {
    { key = "bug", title = "Report a bug",
      text = "Report a bug on GitHub with your addon version, guide, step and character context already filled in." },
    { key = "suggestion", title = "Suggest something", text = "Send a suggestion for XPBrasil on GitHub." },
    { key = "issues", title = "Browse reports", text = "See bugs and suggestions already filed for XPBrasil." },
    { key = "rate", title = "Rate the original OpenXP", text = "Rate the original OpenXP on CurseForge." },
    { key = "support", title = "Support the original OpenXP",
      text = "Support the author of the original OpenXP on Patreon." },
}

local f
local function Build()
    f = Style.Window("XPBrasilFeedback", 460, 564, L("Feedback"))
    local hint = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hint:SetPoint("TOPLEFT", 16, -50)
    hint:SetPoint("RIGHT", f, "RIGHT", -16, 0)
    hint:SetJustifyH("LEFT")
    Style.TextColor(hint, C.dim)
    hint:SetText(L("WoW can't open web pages, so click a link, press Ctrl+C to copy it, and paste it into your web browser."))
    f.boxes = {}
    local anchor = hint
    for i, s in ipairs(SECTIONS) do
        local panel = CreateFrame("Frame", nil, f, "BackdropTemplate")
        panel:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, i == 1 and -12 or -8)
        panel:SetPoint("RIGHT", f, "RIGHT", -16, 0)
        panel:SetHeight(86)
        Style.Backdrop(panel, C.panel, C.line)
        local head = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        head:SetPoint("TOPLEFT", 10, -9)
        head:SetText(L(s.title))
        Style.TextColor(head, C.blue)
        local body = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        body:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -4)
        body:SetPoint("RIGHT", panel, "RIGHT", -10, 0)
        body:SetJustifyH("LEFT")
        Style.TextColor(body, C.text)
        body:SetText(L(s.text))
        local box = LinkBox(panel)
        box:SetPoint("BOTTOMLEFT", 10, 9)
        box:SetPoint("RIGHT", panel, "RIGHT", -10, 0)
        f.boxes[s.key] = box
        anchor = panel
    end
end

function Feedback.Show()
    if not f then Build() end
    for key, box in pairs(f.boxes) do box:SetLink(key == "bug" and Feedback.BugLink() or Feedback.links[key]) end
    f:Show()
end

OXP.AddCommand("feedback", "open XPBrasil feedback and bug links", Feedback.Show)
OXP.AddCommand("bug", nil, Feedback.Show)
