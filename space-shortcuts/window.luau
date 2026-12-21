--!strict
-- 编号使用侧栏的 session 顺序；0 对应第十项。
for position = 1, 10 do
	local index = position
	tern.command({
		id = "session_" .. tostring(index),
		title = "切换到 Space " .. tostring(index),
		run = function(cx: WindowCx)
			local sessions = cx.session:sessions()
			local target = sessions[index]
			if target then
				cx.sessions:switch(target.id)
			end
		end,
	})
end
