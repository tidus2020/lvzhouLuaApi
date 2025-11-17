---@class RankingListPlayerComponent:UUGCGamePartPlayerComponent @UGC排行榜系统组件
local RankingListPlayerComponent = {}

---打开举报界面
---生效范围：客户端
---@param UID number @举报玩家UID
---@param PlayerName string @举报玩家姓名
---@param RankID number @排行榜ID
---@param ShowUID bool @是否显示UID
function RankingListPlayerComponent:OpenReportUI(UID, PlayerName, RankID, ShowUID)
end

---批量获取玩家信息
---生效范围：客户端
---@param UIDList table @玩家UID列表
---@param RankID number @排行榜ID
---@param CallBack function @函数回调
function RankingListPlayerComponent:GetProfileDataList(UIDList, RankID, CallBack)
end