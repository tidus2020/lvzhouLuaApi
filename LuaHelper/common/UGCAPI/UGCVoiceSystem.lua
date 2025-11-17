---@class UGCVoiceManagerSystem @语音系统接口库
_G.UGCVoiceManagerSystem = {}

---获取 Voice 组件
---生效范围：客户端
---@return UGVoiceInterface @对应语音管理类的指针
function UGCVoiceManagerSystem.GetGVoiceInterface()
end

---获取玩家的语音房间 MemberID
---生效范围：服务器
---@param PlayerKey int @角色的 PlayerKey
---@return int @角色语音房间的 MemberID
function UGCVoiceManagerSystem.GetPlayerMemberID(PlayerKey)
end

---加入语音房间
---RoomKey 为语音房间唯一标识，可由自己进行拼接
---生效范围：客户端
---@param RoomKey string @语音房间 Key
function UGCVoiceManagerSystem.JoinVoiceRoom(RoomKey)
end

---退出 UGC 语音房间
---生效范围：客户端
function UGCVoiceManagerSystem.QuitVoiceRoom()
end

---获取当前房间 RoomKey
---生效范围：客户端
---@return string @语音房间 Key
function UGCVoiceManagerSystem.GetVoiceRoomKey()
end

---设置全局语音生效范围
---生效范围：客户端
---@param Radius int @全局语音半径（单位：cm）
function UGCVoiceManagerSystem.SetGlobalVoiceRadius(Radius)
end

---开启/关闭语音房间喇叭
---生效范围：客户端
---@param IsEnable bool @开启或者关闭喇叭
function UGCVoiceManagerSystem.SetVoiceRoomSoundEnable(IsEnable)
end

---开启/关闭语音房间麦克风
---生效范围：客户端
---@param IsEnable bool @开启或者关闭麦克风
function UGCVoiceManagerSystem.SetVoiceRoomMicphoneEnable(IsEnable)
end

---开启/关闭全局语音喇叭
---生效范围：客户端
---@param IsEnable bool @开启或者关闭喇叭
function UGCVoiceManagerSystem.SetGlobalVoiceSoundEnable(IsEnable)
end

---开启/关闭 全局语音麦克风
---生效范围：客户端
---@param IsEnable bool @开启或者关闭麦克风
function UGCVoiceManagerSystem.SeGlobalVoiceMicrophoneEnable(IsEnable)
end

---设置语音房间指定玩家语音屏蔽（静音）状态
---生效范围：客户端
---@param MemberID int @当前房间要被屏蔽的玩家的 UID
---@param IsMute bool @是否屏蔽
function UGCVoiceManagerSystem.SetVoiceRoomPlayerMuteState(MemberID, IsMute)
end

---设置全局房间指定玩家语音屏蔽（静音）状态
---生效范围：客户端
---@param MemberID int @当前房间要被屏蔽的玩家的 MemberID
---@param IsMute bool @是否屏蔽
function UGCVoiceManagerSystem.SetGlobalVoicePlayerMuteState(MemberID, IsMute)
end

---获得语音房间声音（喇叭）开关状态
---生效范围：客户端
---@return bool @当前房间喇叭状态
function UGCVoiceManagerSystem.IsVoiceRoomSoundEnable()
end

---获得语音房间麦克风开关状态
---生效范围：客户端
---@return bool @当前房间麦克风状态
function UGCVoiceManagerSystem.IsVoiceRoomMicrophoneEnable()
end

---获得全局语音声音（喇叭）开关状态
---生效范围：客户端
---@return bool @当前房间喇叭状态
function UGCVoiceManagerSystem.IsGlobalVoiceSoundEnable()
end

---获得全局语音麦克风开关状态
---生效范围：客户端
---@return bool @当前房间麦克风状态
function UGCVoiceManagerSystem.IsGlobalVoiceMicrophoneEnable()
end

---加入全局语音房间（依赖于全局语音房间的某个范围可听可说,区域语音，包厢等等）
---生效范围：客户端
---@param GlobalVoiceRoomId int @区域小房间的 index
function UGCVoiceManagerSystem.JoinGlobalVoiceRoom(GlobalVoiceRoomId)
end

---退出全局语音房间（区域语音，包厢等等）
---生效范围：客户端
function UGCVoiceManagerSystem.QuitGlobalVoiceRoom()
end

---关闭文明语音检测和 lbs 小号限制
---生效范围：客户端
function UGCVoiceManagerSystem.CloseCivilVoiceDetect()
end