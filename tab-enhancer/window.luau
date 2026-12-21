-- Antigravity CLI：用命令名标记图标，CSS 再替换为官方图片。
tern.chrome.program_icon("agy", "rocket")
tern.chrome.program_icon("antigravity", "rocket")

-- 只格式化显示文字，保留用户命名和原始 pane 标题。
local prefix = "π - "
local function format_title(tab)
    if tab.name and tab.name ~= "" then return nil end
    if string.sub(tab.title, 1, #prefix) == prefix then
        return string.sub(tab.title, #prefix + 1)
    end
    return nil
end
tern.chrome.tab_title(format_title)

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

-- 同一批标签变更只读取一次布局。
local pending = false
local function schedule_numbers()
    if pending then return end
    pending = true
    tern.timer(0, function(cx)
        pending = false
        update_numbers(cx)
    end)
end

for _, event in ipairs({ "tab_created", "tab_closed", "session_ended" }) do
    tern.on(event, schedule_numbers)
end

-- CLI 新建的标签可能只报告 title，每个窗格首次报告时补查一次布局。
local seen = {}
tern.on("title", function(ev)
    if seen[ev.pane] then return end
    seen[ev.pane] = true
    schedule_numbers()
end)
tern.on("pane_closed", function(ev)
    seen[ev.pane] = nil
end)

-- 旧版把自动标题写成了标签名。只清除仍与旧记录一致的名称。
local generated = tern.kv.get("generated_titles")
local function restore(cx, last)
    update_numbers(cx)
    if not generated then return end
    if next(generated) then
        for _, tab in ipairs(cx.session:tabs()) do
            local key = tostring(tab.id)
            if generated[key] and tab.name == generated[key] then
                cx.layout:name_tab(tab.id, nil)
                generated[key] = nil
            end
        end
    end
    if last or not next(generated) then
        generated = nil
        tern.kv.set("generated_titles", nil)
    end
end

-- 冷启动时 daemon 异步恢复会话，最后一次补查后丢弃失效记录。
for _, delay in ipairs({ 0, 250, 1000, 3000, 10000 }) do
    tern.timer(delay, function(cx) restore(cx, delay == 10000) end)
end
