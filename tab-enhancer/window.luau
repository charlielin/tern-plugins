-- Antigravity CLI：用命令名标记图标，CSS 再替换为官方图片。
tern.chrome.program_icon("agy", "rocket")
tern.chrome.program_icon("antigravity", "rocket")

-- 隐藏 Pi 的标题前缀。保留原始 pane 标题，让图标仍能识别 Pi。
local generated = tern.kv.get("generated_titles") or {}
local prefix = "π - "
local numbered_count = nil

local function update_numbers(cx)
    local count = 0
    for _, session in ipairs(cx.session:sessions()) do
        count = math.max(count, #session.tabs)
    end
    if count == numbered_count then return end
    local rules = {}
    for index = 1, count do
        rules[index] = string.format(
            '.tn-vt .nav-items .nav-row:nth-of-type(%d)::before { content: "%d"; }',
            index, index
        )
    end
    tern.css("tab-numbers", table.concat(rules, "\n"))
    numbered_count = count
end

local function update_titles(cx)
    update_numbers(cx)
    local changed = false
    for _, tab in ipairs(cx.session:tabs()) do
        local key = tostring(tab.id)
        local title = tab.title or ""
        local previous = generated[key]
        local name = tab.name
        if string.sub(title, 1, #prefix) == prefix then
            local clean = string.sub(title, #prefix + 1)
            -- 用户手动命名优先；仅更新本插件生成的名称。
            if not name or name == "" or name == previous or name == clean then
                if previous ~= clean then
                    generated[key] = clean
                    changed = true
                end
                if name ~= clean then
                    cx.layout:name_tab(tab.id, clean)
                end
            end
        elseif previous and title ~= "" then
            generated[key] = nil
            changed = true
            if name == previous then
                cx.layout:name_tab(tab.id, nil)
            end
        end
    end
    if changed then
        tern.kv.set("generated_titles", generated)
    end
end

tern.on("window_start", update_titles)
for _, event in ipairs({ "title", "tab_created", "tab_closed", "pane_created", "focus", "cwd", "session_ended" }) do
    tern.on(event, function(_, cx) update_titles(cx) end)
end

-- 冷启动时会话由 daemon 异步恢复，window_start / timer(0) 可能看不到标签页。
-- 有界补查覆盖恢复过程；之后依靠事件更新，不保持后台轮询。
for _, delay in ipairs({ 0, 250, 1000, 3000, 10000 }) do
    tern.timer(delay, update_titles)
end
