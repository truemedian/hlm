--[[

HLM - A Lua math library for computer graphics.

Copyright 2026 truemedian

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

--]]

local class = require("hlm.class")
local ffi = require("ffi")

local struct = {}

local field_redefinitions = {
	number = "double",
	boolean = "bool",
}

local reftable = { [0] = nil }
local function ref(v)
	local id = reftable[0]
	if id then
		reftable[0] = reftable[id]
	else
		id = #reftable + 1
	end

	reftable[id] = v
	return id
end

local function unref(id)
	local v = reftable[id]
	reftable[id] = reftable[0]
	reftable[0] = id
	return v
end

local function cdef(name, fields)
	name = string.gsub(name, "%.", "_")

	local refs = {}
	local buffer = {}
	table.insert(buffer, string.format("typedef struct %s {", name))

	for _, field in pairs(fields) do
		local field_name = field[1]
		local field_type = field[2]

		local ffi_type = field_redefinitions[field_type]
		if type(field_type) == "table" then
			ffi_type = string.gsub(field_type.__name, "%.", "_")
		elseif field_type == "ref" then
			ffi_type = "uint32_t"
			field_name = field_name .. "_ref"

			table.insert(refs, field[1])
		elseif not ffi_type then
			ffi_type = field_type
		end

		table.insert(buffer, string.format("%s %s;", ffi_type, field_name))
	end

	table.insert(buffer, string.format("} %s;", name))
	ffi.cdef(table.concat(buffer, "\n"))

	return ffi.typeof(name), refs
end

--- @class hlm.struct.field
--- @field [1] string
--- @field [2] string|any

--- @class hlm.struct : hlm.class
--- @field __fields hlm.struct.field[]
--- @field __parent hlm.struct?
--- @field __ctype ffi.ctype*
--- @field __gc function?

---@generic T
---@param name `T`
---@param fields hlm.struct.field[]
---@param parent hlm.struct?
---@return hlm.struct cls
---@return T ctype
---@return table getters
---@return table setters
function struct.new(name, fields, parent)
	assert(parent == nil or parent.__ctype ~= nil, "struct.new: parent must be a hlm.struct or nil")

	local this, getters, setters = class.new(name, parent)
	---@cast this hlm.struct

	if parent then
		for i, f in pairs(parent.__fields) do
			table.insert(fields, i, f)
		end
	end

	local ctype, refs = cdef(name, fields)

	this.__ctype = ctype
	this.__fields = fields

	if #refs > 0 then
		for _, k in ipairs(refs) do
			local field_name = k .. "_ref"

			this.__getters[k] = function(o)
				local ref_id = o[field_name]
				return reftable[ref_id]
			end

			this.__setters[k] = function(o, v)
				local ref_id = o[field_name]
				if ref_id ~= 0 then
					unref(ref_id)
				end
				o[field_name] = ref(v)
			end
		end

		function this.__gc(o)
			for _, k in ipairs(refs) do
				local field_name = k .. "_ref"
				local ref_id = o[field_name]
				if ref_id ~= 0 then
					unref(ref_id)
				end
			end
		end
	end

	function this.__tostring(o)
		return string.format("%s: %p", name, o)
	end

	function this.__index(o, k)
		local get = this.__getters[k]
		if get then
			return get(o)
		end

		return rawget(this, k)
	end

	function this.__newindex(o, k, v)
		local set = this.__setters[k]
		if set then
			return set(o, v)
		end

		error(string.format("attempt to set undefined property '%s' on class '%s'", k, name), 2)
	end

	return setmetatable(this, struct), ctype, getters, setters
end

--- @generic T
--- @param cls T
--- @return T
function struct.finish(cls)
	---@cast cls hlm.struct
	cls = class.finish(cls)

	ffi.metatype(cls.__ctype, cls)
	return cls
end

--- Returns `true` if `obj` is an instance of class `cls` or one of its parents.
--- @generic T
--- @param obj any
--- @param cls hlm.struct<T>
--- @return boolean
function struct.is(obj, cls)
	return ffi.istype(cls.__ctype, obj)
end

--- Freezes the given struct object, preventing further modifications.
--- @generic T
--- @param cls hlm.struct<T>
--- @param obj T
--- @return T
function struct.freeze(cls, obj)
	local name = string.gsub(cls.__name, "%.", "_")

	return ffi.cast("const " .. name .. "*", obj)
end

return struct
