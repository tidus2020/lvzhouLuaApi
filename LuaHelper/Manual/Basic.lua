---将 UE 原始数据（userdata）转为 lua table 格式（支持容器、结构体等）
---@param data userdata @需要转换的数据对象
---@return table @转换后的 lua table
function totable(data)
end

---判断lua table是否为空
---@param t table @必须是非nil值
---@return boolean @特别注意：如果传入的是nil或并非table，本函数返回true
function isemptytable(t)
end

---判断lua table是否仅包含基本类型（仅string、number、boolean、nil）
---@param t table @必须是非nil值
---@param bAllowUObjectValue boolean @是否允许嵌套子table
---@param bAllowUObjectValue boolean @是否允许UObject类型的值
function issimpletable(t, bAllowTableAsValue, bAllowUObjectValue)
end


---@class ELogLevel @日志详细级别等级
ELogLevel = {
    ---记录级别
    Log = 0,
    ---警告级别
    Warning = 1,
    ---错误级别
    Error = 2,
}



---打印 UGC 专用日志
---@param Log string @日志内容
function ugcprint(Log)
end

---打印 UGC 专用日志，指定日志级别
---@param Log string @日志内容
---@param LogLevel ELogLevel @日志详细级别（Log、Warning、Error）
function ugcprint_withlevel(Log, LogLevel)
end

---打印格式化的 UGC 专用日志，通过格式化字符串对标签内容使用参数按照规定的格式进行解析
---@param FormatString string @日志内容格式串
---@vararg any @输入参数，对应格式串的占位符
function ugctagprint(FormatString, ...)
end

---Dev 环境下打印 table 的内容
---@param Name string @Table name
---@param Table table @Table itself
function log_tree(Name, Table)
end
