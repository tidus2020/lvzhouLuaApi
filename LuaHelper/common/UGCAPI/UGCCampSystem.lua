---Experimental
---@class UGCCampSystem @阵营接口库
_G.UGCCampSystem = {}

---Experimental
---增加阵营
---生效范围：服务器
---@param InCampName string @阵营名称
---@return int32 @通过CampName创建的阵营ID，CampName与CampID都是阵营唯一标识符
function UGCCampSystem.AddCamp(InCampName)
end

---Experimental
---设置非玩家Actor所属阵营，例如设置怪物的阵营
---生效范围：服务器
---@param InActor AActor @AActor
---@param InCampID int32 @阵营ID
function UGCCampSystem.SetCampForActor(InActor, InCampID)
end

---Experimental
---设置队伍所属阵营
---生效范围：服务器
---@param InTeamID int32 @队伍ID
---@param InCampID int32 @阵营ID
---@return bool @设置队伍所属阵营是否成功
function UGCCampSystem.SetCampForTeam(InTeamID, InCampID)
end

---Experimental
---通过非玩家Actor获取阵营ID，获取失败的时候返回-1
---生效范围：客户端&服务器
---@param InActor AActor @AActor
---@return int32 @阵营ID
function UGCCampSystem.GetCampIDByActor(InActor)
end

---Experimental
---通过非玩家Actor获取阵营名称，获取失败的时候返回空字符串
---生效范围：客户端&服务器
---@param InActor AActor @AActor
---@return string @阵营名称
function UGCCampSystem.GetCampNameByActor(InActor)
end

---Experimental
---通过队伍ID获取阵营ID，获取失败的时候返回-1
---生效范围：客户端&服务器
---@param InTeamID int32 @队伍ID
---@return int32 @阵营ID
function UGCCampSystem.GetCampIDByTeamID(InTeamID)
end

---Experimental
---通过队伍ID获取阵营名称，获取失败的时候返回空字符串
---生效范围：客户端&服务器
---@param InTeamID int32 @队伍ID
---@return string @阵营名称
function UGCCampSystem.GetCampNameByTeamID(InTeamID)
end

---Experimental
---设置默认阵营关系
---生效范围：服务器
---@param InCampRelation ECampRelation @阵营关系,1:友好,2:中立,3:敌对
function UGCCampSystem.SetDefaultCampRelation(InCampRelation)
end

---Experimental
---设置两个阵营之间的阵营关系
---生效范围：服务器
---@param InCampA_ID int32 @阵营A ID
---@param InCampB_ID int32 @阵营B ID
---@param InCampRelation ECampRelation @阵营关系,0:友好,1:中立,2:敌对
function UGCCampSystem.SetCampRelation(InCampA_ID, InCampB_ID, InCampRelation)
end

---Experimental
---获取两个阵营之间的阵营关系，获取失败默认返回中立
---生效范围：服务器
---@param InCampA_ID int32 @阵营A ID
---@param InCampB_ID int32 @阵营B ID
---@return ECampRelation @阵营关系,1:友好,2:中立,3:敌对
function UGCCampSystem.GetCampRelation(InCampA_ID, InCampB_ID)
end

---Experimental
---获取两个Actor之间的阵营关系，获取失败默认返回中立
---生效范围：服务器&客户端
---@param InActorA AActor @AActor
---@param InActorB AActor @AActor
---@return ECampRelation @阵营关系,1:友好,2:中立,3:敌对
function UGCCampSystem.GetCampRelationWithActor(InActorA, InActorB)
end

---Experimental
---设置阵营出生方式
---生效范围：服务器
---@param InCampID int32 @阵营ID
---@param SpawnPointSelectionMethod EUGCCampSpawnPointSelectionMethod @阵营出生方式
---@param SpawnMethodInfo FVector|uint8 @指定PlayerStartID或者世界坐标
---@param PlayerStartInfo bool @是否随机出生点ID
function UGCCampSystem.SetCampDefaultSpawnMethod(InCampID, SpawnPointSelectionMethod, SpawnMethodInfo, PlayerStartInfo)
end