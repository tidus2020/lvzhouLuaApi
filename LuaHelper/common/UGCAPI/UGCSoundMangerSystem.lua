---@class UGCSoundManagerSystem @语音系统接口库
_G.UGCSoundManagerSystem = {}

---播放 2D 音效
---生效范围：客户端
---@param AKEvent UAkAudioEvent @音效资源（通过 UE.LoadObject(SoundPath) 获取）
---@return int @ 音效 ID
function UGCSoundManagerSystem.PlaySound2D(AKEvent)
end

---在指定位置播放音效
---生效范围：客户端
---@param AKEvent UAkAudioEvent @音效资源（通过 UE.LoadObject(SoundPath) 获取），需要导入音效时选 3D
---@param Location Vector @位置
---@param Orientation Rotator @旋转 可使用 Rotator.New(Roll,Pitch,Yaw) 创建,结构 {Roll=Roll, Pitch=Pitch, Yaw=Yaw}
---@return int @ 音效 ID
function UGCSoundManagerSystem.PlaySoundAtLocation(AKEvent, Location, Orientation)
end

---依附于 Actor 播放音效
---生效范围：客户端
---@param AKEvent UAkAudioEvent @音效资源（通过 UE.LoadObject(SoundPath) 获取）
---@param AttachedActor Actor @依附的 Actor
---@param StopWhenAttachedToDestroyed bool @依附的 Actor 销毁时是否停止音效播放
---@return int @ 音效 ID
function UGCSoundManagerSystem.PlaySoundAttachActor(AKEvent, AttachedActor, StopWhenAttachedToDestroyed)
end

---停止全部音效
---生效范围：客户端
function UGCSoundManagerSystem.StopAllSound()
end

---停止指定 Actor 上的所有音效
---生效范围：客户端
---@param Actor Actor @指定的Actor
function UGCSoundManagerSystem.StopSoundByActor(Actor)
end

---停止指定 ID 的音效
---生效范围：客户端
---@param ID int @音效 ID
function UGCSoundManagerSystem.StopSoundByID(ID)
end