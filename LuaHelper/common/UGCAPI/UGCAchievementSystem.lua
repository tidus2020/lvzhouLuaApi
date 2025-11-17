---@class UGCAchievementSystem @徽章专用接口库
_G.UGCAchievementSystem = {}

---累积徽章进度
---计数为覆盖累计，单场内多次调用不会累加计数，需自行计算累计总数单次调用
---详细使用流程参考wiki (https://developer.gp.qq.com/wiki/#/lvzhou_huizhang.html)
---生效范围：服务器
---@param PlayerKey int @玩家PlayerKey
---@param AchievementID int @徽章ID
---@param Count int @徽章计数
function UGCAchievementSystem.AddAchievementProgress(PlayerKey, AchievementID, Count)
end