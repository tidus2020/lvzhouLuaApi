---@class ULuaMulticastDelegate @Lua 多播委托
local ULuaMulticastDelegate = {}

---添加一个回调函数
---Add: Func 作为 Key, 同 Func 不同 Param 会覆盖；
---@param Callback function @回调函数
---@return function @新添加的回调函数引用
function ULuaMulticastDelegate:Add(Callback)
end

---添加一个回调函数（可区分不同函数签名的同名函数）
---AddInstance: Func&&Param 共同作为 Key, 同 Func 不同 Param 会共存。
---@param Callback function @函数
---@vararg any @回调函数的形式参数列表
function ULuaMulticastDelegate:AddInstance(Callback, ...)
end

---移除一个回调函数
function ULuaMulticastDelegate:Remove()
end

---移除所有回调函数（Lua）
function ULuaMulticastDelegate:RemoveAll()
end

---清除所有回调函数（C++/BP/Lua）
function ULuaMulticastDelegate:Clear()
end

---触发委托，执行已绑定的回调函数（只触发 Lua 广播）
---@vararg any @参数列表
function ULuaMulticastDelegate:Broadcast(...)
end

---触发委托，执行已绑定的回调函数（C++/BP/Lua）
---@vararg any @参数列表
function ULuaMulticastDelegate:BroadcastAll(...)
end