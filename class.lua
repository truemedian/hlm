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

local class = {}

--- @generic T
--- @class hlm.class
--- @field __name string
--- @field __index T
--- @field __newindex function?
--- @field __tostring function
--- @field __parent hlm.class?
--- @field __getters table
--- @field __setters table

---@generic T
---@param name `T`
---@param parent hlm.class?
---@return T cls
---@return table getters
---@return table setters
function class.new(name, parent)
	local this = {}
	---@cast this hlm.class

	local getters = {}
	local setters = {}

	if parent then
		this.__parent = parent

		for k, v in pairs(parent) do
			this[k] = v
		end

		for k, f in pairs(parent.__getters) do
			getters[k] = f
		end

		for k, f in pairs(parent.__setters) do
			setters[k] = f
		end
	end

	this.__name = name
	this.__getters = getters
	this.__setters = setters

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

	return setmetatable(this, class), getters, setters
end

--- @generic T
--- @param cls T
--- @return T
function class.finish(cls)
	local n_getters = 0

	---@cast cls hlm.class
	for _ in pairs(cls.__getters) do
		n_getters = n_getters + 1
	end

	if n_getters == 0 then
		cls.__index = cls
	end

	return cls
end

--- Returns `true` if `cls` is a subclass of `parent`.
--- @param cls hlm.class
--- @param parent hlm.class
--- @return boolean
function class.is_subclass(cls, parent)
	while cls do
		if cls == parent then
			return true
		end
		cls = cls.__parent
	end
	return false
end

--- Returns `true` if `obj` is an instance of class `cls` or one of its parents.
--- @generic T
--- @param obj any
--- @param cls hlm.class<T>
--- @return boolean
function class.is(obj, cls)
	local obj_cls = getmetatable(obj)
	return class.is_subclass(obj_cls, cls)
end

return class
