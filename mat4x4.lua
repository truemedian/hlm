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

local struct = require("hlm.struct")
local scalar = require("hlm.scalar")
local vec4 = require("hlm.vec4")

---@class hlm.mat4x4 : hate.struct
---@field m00 number
---@field m01 number
---@field m02 number
---@field m03 number
---@field m10 number
---@field m11 number
---@field m12 number
---@field m13 number
---@field m20 number
---@field m21 number
---@field m22 number
---@field m23 number
---@field m30 number
---@field m31 number
---@field m32 number
---@field m33 number
local mat4x4, mat4x4_t = struct.new("hlm.mat4x4", {
	{ "m00", "number" },
	{ "m01", "number" },
	{ "m02", "number" },
	{ "m03", "number" },
	{ "m10", "number" },
	{ "m11", "number" },
	{ "m12", "number" },
	{ "m13", "number" },
	{ "m20", "number" },
	{ "m21", "number" },
	{ "m22", "number" },
	{ "m23", "number" },
	{ "m30", "number" },
	{ "m31", "number" },
	{ "m32", "number" },
	{ "m33", "number" },
})

mat4x4.dim = 4

--- Creates a new 4x4 matrix.
---@param m00 number
---@param m01 number
---@param m02 number
---@param m03 number
---@param m10 number
---@param m11 number
---@param m12 number
---@param m13 number
---@param m20 number
---@param m21 number
---@param m22 number
---@param m23 number
---@param m30 number
---@param m31 number
---@param m32 number
---@param m33 number
---@return hlm.mat4x4
function mat4x4.new(m00, m01, m02, m03, m10, m11, m12, m13, m20, m21, m22, m23, m30, m31, m32, m33)
	return mat4x4(m00, m01, m02, m03, m10, m11, m12, m13, m20, m21, m22, m23, m30, m31, m32, m33)
end

--- Creates a new empty 4x4 matrix.
---@return hlm.mat4x4
function mat4x4.empty()
	return mat4x4()
end

---@type hlm.mat4x4
mat4x4.zero = struct.freeze(mat4x4, mat4x4_t(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0))

---@type hlm.mat4x4
mat4x4.identity = struct.freeze(mat4x4, mat4x4_t(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1))

--- Duplicates the matrix.
---@param result hlm.mat4x4? result location
---@return hlm.mat4x4
function mat4x4:dup(result)
	result = result or mat4x4_t()
	result.m00 = self.m00
	result.m01 = self.m01
	result.m02 = self.m02
	result.m03 = self.m03
	result.m10 = self.m10
	result.m11 = self.m11
	result.m12 = self.m12
	result.m13 = self.m13
	result.m20 = self.m20
	result.m21 = self.m21
	result.m22 = self.m22
	result.m23 = self.m23
	result.m30 = self.m30
	result.m31 = self.m31
	result.m32 = self.m32
	result.m33 = self.m33
	return result
end

--- Computes the trace of the matrix.
---@return number
function mat4x4:trace()
	return self.m00 + self.m11 + self.m22 + self.m33
end

--- Adds two matrices.
---@param other hlm.mat4x4
---@param result hlm.mat4x4? result location
---@return hlm.mat4x4
function mat4x4:add(other, result)
	result = result or mat4x4_t()
	result.m00 = self.m00 + other.m00
	result.m01 = self.m01 + other.m01
	result.m02 = self.m02 + other.m02
	result.m03 = self.m03 + other.m03
	result.m10 = self.m10 + other.m10
	result.m11 = self.m11 + other.m11
	result.m12 = self.m12 + other.m12
	result.m13 = self.m13 + other.m13
	result.m20 = self.m20 + other.m20
	result.m21 = self.m21 + other.m21
	result.m22 = self.m22 + other.m22
	result.m23 = self.m23 + other.m23
	result.m30 = self.m30 + other.m30
	result.m31 = self.m31 + other.m31
	result.m32 = self.m32 + other.m32
	result.m33 = self.m33 + other.m33
	return result
end

--- Subtracts two matrices.
---@param other hlm.mat4x4
---@param result hlm.mat4x4? result location
---@return hlm.mat4x4
function mat4x4:sub(other, result)
	result = result or mat4x4_t()
	result.m00 = self.m00 - other.m00
	result.m01 = self.m01 - other.m01
	result.m02 = self.m02 - other.m02
	result.m03 = self.m03 - other.m03
	result.m10 = self.m10 - other.m10
	result.m11 = self.m11 - other.m11
	result.m12 = self.m12 - other.m12
	result.m13 = self.m13 - other.m13
	result.m20 = self.m20 - other.m20
	result.m21 = self.m21 - other.m21
	result.m22 = self.m22 - other.m22
	result.m23 = self.m23 - other.m23
	result.m30 = self.m30 - other.m30
	result.m31 = self.m31 - other.m31
	result.m32 = self.m32 - other.m32
	result.m33 = self.m33 - other.m33
	return result
end

--- Multiplies two matrices or a matrix and a scalar or vec4.
---@param self hlm.mat4x4|number
---@param other hlm.mat4x4|number
---@param result hlm.mat4x4? result location
---@overload fun(self: hlm.mat4x4, other: hlm.vec4, result?: hlm.vec4): hlm.vec4
---@return hlm.mat4x4
function mat4x4:mul(other, result)
	if type(self) == "number" then
		-- scalar * mat4x4
		result = result or mat4x4_t()
		result.m00 = self * other.m00
		result.m01 = self * other.m01
		result.m02 = self * other.m02
		result.m03 = self * other.m03
		result.m10 = self * other.m10
		result.m11 = self * other.m11
		result.m12 = self * other.m12
		result.m13 = self * other.m13
		result.m20 = self * other.m20
		result.m21 = self * other.m21
		result.m22 = self * other.m22
		result.m23 = self * other.m23
		result.m30 = self * other.m30
		result.m31 = self * other.m31
		result.m32 = self * other.m32
		result.m33 = self * other.m33
		return result
	elseif type(other) == "number" then
		-- mat4x4 * scalar
		result = result or mat4x4_t()
		result.m00 = self.m00 * other
		result.m01 = self.m01 * other
		result.m02 = self.m02 * other
		result.m03 = self.m03 * other
		result.m10 = self.m10 * other
		result.m11 = self.m11 * other
		result.m12 = self.m12 * other
		result.m13 = self.m13 * other
		result.m20 = self.m20 * other
		result.m21 = self.m21 * other
		result.m22 = self.m22 * other
		result.m23 = self.m23 * other
		result.m30 = self.m30 * other
		result.m31 = self.m31 * other
		result.m32 = self.m32 * other
		result.m33 = self.m33 * other
		return result
	elseif struct.is(vec4, other) then
		-- mat4x4 * vec4
		result = result or vec4.new(0, 0, 0, 0)
		result.x = self.m00 * other.x + self.m01 * other.y + self.m02 * other.z + self.m03 * other.w
		result.y = self.m10 * other.x + self.m11 * other.y + self.m12 * other.z + self.m13 * other.w
		result.z = self.m20 * other.x + self.m21 * other.y + self.m22 * other.z + self.m23 * other.w
		result.w = self.m30 * other.x + self.m31 * other.y + self.m32 * other.z + self.m33 * other.w
		return result
	end

	result = result or mat4x4_t()
	local m00 = self.m00 * other.m00 + self.m01 * other.m10 + self.m02 * other.m20 + self.m03 * other.m30
	local m01 = self.m00 * other.m01 + self.m01 * other.m11 + self.m02 * other.m21 + self.m03 * other.m31
	local m02 = self.m00 * other.m02 + self.m01 * other.m12 + self.m02 * other.m22 + self.m03 * other.m32
	local m03 = self.m00 * other.m03 + self.m01 * other.m13 + self.m02 * other.m23 + self.m03 * other.m33
	local m10 = self.m10 * other.m00 + self.m11 * other.m10 + self.m12 * other.m20 + self.m13 * other.m30
	local m11 = self.m10 * other.m01 + self.m11 * other.m11 + self.m12 * other.m21 + self.m13 * other.m31
	local m12 = self.m10 * other.m02 + self.m11 * other.m12 + self.m12 * other.m22 + self.m13 * other.m32
	local m13 = self.m10 * other.m03 + self.m11 * other.m13 + self.m12 * other.m23 + self.m13 * other.m33
	local m20 = self.m20 * other.m00 + self.m21 * other.m10 + self.m22 * other.m20 + self.m23 * other.m30
	local m21 = self.m20 * other.m01 + self.m21 * other.m11 + self.m22 * other.m21 + self.m23 * other.m31
	local m22 = self.m20 * other.m02 + self.m21 * other.m12 + self.m22 * other.m22 + self.m23 * other.m32
	local m23 = self.m20 * other.m03 + self.m21 * other.m13 + self.m22 * other.m23 + self.m23 * other.m33
	local m30 = self.m30 * other.m00 + self.m31 * other.m10 + self.m32 * other.m20 + self.m33 * other.m30
	local m31 = self.m30 * other.m01 + self.m31 * other.m11 + self.m32 * other.m21 + self.m33 * other.m31
	local m32 = self.m30 * other.m02 + self.m31 * other.m12 + self.m32 * other.m22 + self.m33 * other.m32
	local m33 = self.m30 * other.m03 + self.m31 * other.m13 + self.m32 * other.m23 + self.m33 * other.m33

	-- necessary to handle aliasing
	result.m00, result.m01, result.m02, result.m03 = m00, m01, m02, m03
	result.m10, result.m11, result.m12, result.m13 = m10, m11, m12, m13
	result.m20, result.m21, result.m22, result.m23 = m20, m21, m22, m23
	result.m30, result.m31, result.m32, result.m33 = m30, m31, m32, m33
	return result
end

--- Divides two matrices or a matrix and a scalar.
---@param self hlm.mat4x4|number
---@param other hlm.mat4x4|number
---@param result hlm.mat4x4? result location
---@return hlm.mat4x4
function mat4x4:div(other, result)
	result = result or mat4x4_t()
	if type(self) == "number" then
		-- scalar / mat4x4
		result.m00 = self / other.m00
		result.m01 = self / other.m01
		result.m02 = self / other.m02
		result.m03 = self / other.m03
		result.m10 = self / other.m10
		result.m11 = self / other.m11
		result.m12 = self / other.m12
		result.m13 = self / other.m13
		result.m20 = self / other.m20
		result.m21 = self / other.m21
		result.m22 = self / other.m22
		result.m23 = self / other.m23
		result.m30 = self / other.m30
		result.m31 = self / other.m31
		result.m32 = self / other.m32
		result.m33 = self / other.m33
		return result
	elseif type(other) == "number" then
		-- mat4x4 / scalar
		result.m00 = self.m00 / other
		result.m01 = self.m01 / other
		result.m02 = self.m02 / other
		result.m03 = self.m03 / other
		result.m10 = self.m10 / other
		result.m11 = self.m11 / other
		result.m12 = self.m12 / other
		result.m13 = self.m13 / other
		result.m20 = self.m20 / other
		result.m21 = self.m21 / other
		result.m22 = self.m22 / other
		result.m30 = self.m30 / other
		result.m31 = self.m31 / other
		result.m32 = self.m32 / other
		result.m33 = self.m33 / other
		return result
	end

	if rawequal(self, result) then
		local inverse = other:invert()
		return inverse:mul(self, result)
	end

	other:invert(result)
	return self:mul(result, result)
end

--- Negates the matrix.
---@param result hlm.mat4x4? result location
---@return hlm.mat4x4
function mat4x4:neg(result)
	result = result or mat4x4_t()
	result.m00 = -self.m00
	result.m01 = -self.m01
	result.m02 = -self.m02
	result.m03 = -self.m03
	result.m10 = -self.m10
	result.m11 = -self.m11
	result.m12 = -self.m12
	result.m13 = -self.m13
	result.m20 = -self.m20
	result.m21 = -self.m21
	result.m22 = -self.m22
	result.m23 = -self.m23
	result.m30 = -self.m30
	result.m31 = -self.m31
	result.m32 = -self.m32
	result.m33 = -self.m33
	return result
end

--- Transposes the matrix.
---@param result hlm.mat4x4? result location
---@return hlm.mat4x4
function mat4x4:transpose(result)
	result = result or mat4x4_t()
	result.m00 = self.m00
	result.m01, result.m10 = self.m10, self.m01
	result.m02, result.m20 = self.m20, self.m02
	result.m03, result.m30 = self.m30, self.m03
	result.m11 = self.m11
	result.m12, result.m21 = self.m21, self.m12
	result.m13, result.m31 = self.m31, self.m13
	result.m22 = self.m22
	result.m23, result.m32 = self.m32, self.m23
	result.m33 = self.m33
	return result
end

--- Computes the determinant of the matrix.
---@return number
function mat4x4:det()
	local s0 = self.m00 * self.m11 - self.m10 * self.m01
	local s1 = self.m00 * self.m12 - self.m10 * self.m02
	local s2 = self.m00 * self.m13 - self.m10 * self.m03
	local s3 = self.m01 * self.m12 - self.m11 * self.m02
	local s4 = self.m01 * self.m13 - self.m11 * self.m03
	local s5 = self.m02 * self.m13 - self.m12 * self.m03

	local c0 = self.m20 * self.m31 - self.m30 * self.m21
	local c1 = self.m20 * self.m32 - self.m30 * self.m22
	local c2 = self.m20 * self.m33 - self.m30 * self.m23
	local c3 = self.m21 * self.m32 - self.m31 * self.m22
	local c4 = self.m21 * self.m33 - self.m31 * self.m23
	local c5 = self.m22 * self.m33 - self.m32 * self.m23

	return s0 * c5 - s1 * c4 + s2 * c3 + s3 * c2 - s4 * c1 + s5 * c0
end

--- Inverts the matrix.
---@param result hlm.mat4x4? result location
---@return hlm.mat4x4
function mat4x4:invert(result)
	result = result or mat4x4_t()

	local s0 = self.m00 * self.m11 - self.m10 * self.m01
	local s1 = self.m00 * self.m12 - self.m10 * self.m02
	local s2 = self.m00 * self.m13 - self.m10 * self.m03
	local s3 = self.m01 * self.m12 - self.m11 * self.m02
	local s4 = self.m01 * self.m13 - self.m11 * self.m03
	local s5 = self.m02 * self.m13 - self.m12 * self.m03

	local c0 = self.m20 * self.m31 - self.m30 * self.m21
	local c1 = self.m20 * self.m32 - self.m30 * self.m22
	local c2 = self.m20 * self.m33 - self.m30 * self.m23
	local c3 = self.m21 * self.m32 - self.m31 * self.m22
	local c4 = self.m21 * self.m33 - self.m31 * self.m23
	local c5 = self.m22 * self.m33 - self.m32 * self.m23

	local det = s0 * c5 - s1 * c4 + s2 * c3 + s3 * c2 - s4 * c1 + s5 * c0
	assert(scalar.isnonzero(det), "matrix is not invertible")

	local m00 = (self.m11 * c5 - self.m12 * c4 + self.m13 * c3) / det
	local m01 = (self.m01 * c5 + self.m02 * c4 - self.m03 * c3) / -det
	local m02 = (self.m31 * s5 - self.m32 * s4 + self.m33 * s3) / det
	local m03 = (self.m21 * s5 + self.m22 * s4 - self.m23 * s3) / -det
	local m10 = (self.m12 * c2 - self.m10 * c5 - self.m13 * c1) / -det
	local m11 = (self.m02 * c2 + self.m00 * c5 + self.m03 * c1) / det
	local m12 = (self.m32 * s2 - self.m30 * s5 - self.m33 * s1) / -det
	local m13 = (self.m22 * s2 + self.m20 * s5 + self.m23 * s1) / det
	local m20 = (self.m10 * c4 - self.m11 * c2 + self.m13 * c0) / det
	local m21 = (self.m01 * c4 + self.m02 * c2 - self.m03 * c0) / -det
	local m22 = (self.m30 * s4 - self.m31 * s2 + self.m33 * s0) / det
	local m23 = (self.m20 * s4 + self.m21 * s2 - self.m23 * s0) / -det
	local m30 = (self.m11 * c1 - self.m10 * c3 - self.m12 * c0) / -det
	local m31 = (self.m02 * c1 + self.m00 * c3 + self.m01 * c0) / det
	local m32 = (self.m31 * s1 - self.m30 * s3 - self.m32 * s0) / -det
	local m33 = (self.m21 * s1 + self.m20 * s3 + self.m22 * s0) / det

	-- necessary to handle aliasing
	result.m00, result.m01, result.m02, result.m03 = m00, m01, m02, m03
	result.m10, result.m11, result.m12, result.m13 = m10, m11, m12, m13
	result.m20, result.m21, result.m22, result.m23 = m20, m21, m22, m23
	result.m30, result.m31, result.m32, result.m33 = m30, m31, m32, m33
	return result
end

--- Extracts a row from the matrix as a vec4.
---@param index number
---@param result hlm.vec4? result location
---@return hlm.vec4
function mat4x4:row(index, result)
	result = result or vec4.new(0, 0, 0, 0)
	if index == 0 then
		result.x = self.m00
		result.y = self.m01
		result.z = self.m02
		result.w = self.m03
	elseif index == 1 then
		result.x = self.m10
		result.y = self.m11
		result.z = self.m12
		result.w = self.m13
	elseif index == 2 then
		result.x = self.m20
		result.y = self.m21
		result.z = self.m22
		result.w = self.m23
	elseif index == 3 then
		result.x = self.m30
		result.y = self.m31
		result.z = self.m32
		result.w = self.m33
	end
	return result
end

--- Extracts a column from the matrix as a vec4.
---@param index number
---@param result hlm.vec4? result location
---@return hlm.vec4
function mat4x4:column(index, result)
	result = result or vec4.new(0, 0, 0, 0)
	if index == 0 then
		result.x = self.m00
		result.y = self.m10
		result.z = self.m20
		result.w = self.m30
	elseif index == 1 then
		result.x = self.m01
		result.y = self.m11
		result.z = self.m21
		result.w = self.m31
	elseif index == 2 then
		result.x = self.m02
		result.y = self.m12
		result.z = self.m22
		result.w = self.m32
	elseif index == 3 then
		result.x = self.m03
		result.y = self.m13
		result.z = self.m23
		result.w = self.m33
	end
	return result
end

--- Returns the elements of the matrix as individual values in row-major order.
--- @return number m00
--- @return number m01
--- @return number m02
--- @return number m03
--- @return number m10
--- @return number m11
--- @return number m12
--- @return number m13
--- @return number m20
--- @return number m21
--- @return number m22
--- @return number m23
--- @return number m30
--- @return number m31
--- @return number m32
--- @return number m33
function mat4x4:unpack()
	return self.m00,
		self.m01,
		self.m02,
		self.m03,
		self.m10,
		self.m11,
		self.m12,
		self.m13,
		self.m20,
		self.m21,
		self.m22,
		self.m23,
		self.m30,
		self.m31,
		self.m32,
		self.m33
end

--- Checks if the matrix is zero.
---@return boolean
function mat4x4:iszero()
	return scalar.iszero(self.m00)
		and scalar.iszero(self.m01)
		and scalar.iszero(self.m02)
		and scalar.iszero(self.m03)
		and scalar.iszero(self.m10)
		and scalar.iszero(self.m11)
		and scalar.iszero(self.m12)
		and scalar.iszero(self.m13)
		and scalar.iszero(self.m20)
		and scalar.iszero(self.m21)
		and scalar.iszero(self.m22)
		and scalar.iszero(self.m23)
		and scalar.iszero(self.m30)
		and scalar.iszero(self.m31)
		and scalar.iszero(self.m32)
		and scalar.iszero(self.m33)
end

--- Checks if the matrix is non-zero.
---@return boolean
function mat4x4:isnonzero()
	return scalar.isnonzero(self.m00)
		or scalar.isnonzero(self.m01)
		or scalar.isnonzero(self.m02)
		or scalar.isnonzero(self.m03)
		or scalar.isnonzero(self.m10)
		or scalar.isnonzero(self.m11)
		or scalar.isnonzero(self.m12)
		or scalar.isnonzero(self.m13)
		or scalar.isnonzero(self.m20)
		or scalar.isnonzero(self.m21)
		or scalar.isnonzero(self.m22)
		or scalar.isnonzero(self.m23)
		or scalar.isnonzero(self.m30)
		or scalar.isnonzero(self.m31)
		or scalar.isnonzero(self.m32)
		or scalar.isnonzero(self.m33)
end

--- Checks if any component of the matrix is NaN.
---@return boolean
function mat4x4:isnan()
	return scalar.isnan(self.m00)
		or scalar.isnan(self.m01)
		or scalar.isnan(self.m02)
		or scalar.isnan(self.m03)
		or scalar.isnan(self.m10)
		or scalar.isnan(self.m11)
		or scalar.isnan(self.m12)
		or scalar.isnan(self.m13)
		or scalar.isnan(self.m20)
		or scalar.isnan(self.m21)
		or scalar.isnan(self.m22)
		or scalar.isnan(self.m23)
		or scalar.isnan(self.m30)
		or scalar.isnan(self.m31)
		or scalar.isnan(self.m32)
		or scalar.isnan(self.m33)
end

--- Checks if any component of the matrix is Infinity.
---@return boolean
function mat4x4:isinf()
	return scalar.isinf(self.m00)
		or scalar.isinf(self.m01)
		or scalar.isinf(self.m02)
		or scalar.isinf(self.m03)
		or scalar.isinf(self.m10)
		or scalar.isinf(self.m11)
		or scalar.isinf(self.m12)
		or scalar.isinf(self.m13)
		or scalar.isinf(self.m20)
		or scalar.isinf(self.m21)
		or scalar.isinf(self.m22)
		or scalar.isinf(self.m23)
		or scalar.isinf(self.m30)
		or scalar.isinf(self.m31)
		or scalar.isinf(self.m32)
		or scalar.isinf(self.m33)
end

--- Checks if all components of the matrix are finite.
---@return boolean
function mat4x4:isfinite()
	return scalar.isfinite(self.m00)
		and scalar.isfinite(self.m01)
		and scalar.isfinite(self.m02)
		and scalar.isfinite(self.m03)
		and scalar.isfinite(self.m10)
		and scalar.isfinite(self.m11)
		and scalar.isfinite(self.m12)
		and scalar.isfinite(self.m13)
		and scalar.isfinite(self.m20)
		and scalar.isfinite(self.m21)
		and scalar.isfinite(self.m22)
		and scalar.isfinite(self.m23)
		and scalar.isfinite(self.m30)
		and scalar.isfinite(self.m31)
		and scalar.isfinite(self.m32)
		and scalar.isfinite(self.m33)
end

--- Checks if two matrices are equal.
---@param self hlm.mat4x4|number
---@param other hlm.mat4x4|number
---@param epsilon number?
---@return boolean
function mat4x4:equal(other, epsilon)
	if not struct.is(self, mat4x4) or not struct.is(other, mat4x4) then
		return false
	end

	return scalar.equal(self.m00, other.m00, epsilon)
		and scalar.equal(self.m01, other.m01, epsilon)
		and scalar.equal(self.m02, other.m02, epsilon)
		and scalar.equal(self.m03, other.m03, epsilon)
		and scalar.equal(self.m10, other.m10, epsilon)
		and scalar.equal(self.m11, other.m11, epsilon)
		and scalar.equal(self.m12, other.m12, epsilon)
		and scalar.equal(self.m13, other.m13, epsilon)
		and scalar.equal(self.m20, other.m20, epsilon)
		and scalar.equal(self.m21, other.m21, epsilon)
		and scalar.equal(self.m22, other.m22, epsilon)
		and scalar.equal(self.m23, other.m23, epsilon)
		and scalar.equal(self.m30, other.m30, epsilon)
		and scalar.equal(self.m31, other.m31, epsilon)
		and scalar.equal(self.m32, other.m32, epsilon)
		and scalar.equal(self.m33, other.m33, epsilon)
end

mat4x4.__add = mat4x4.add
mat4x4.__sub = mat4x4.sub
mat4x4.__mul = mat4x4.mul
mat4x4.__div = mat4x4.div
mat4x4.__unm = mat4x4.neg

function mat4x4:__tostring()
	return string.format(
		"[[%.4f, %.4f, %.4f, %.4f],\n [%.4f, %.4f, %.4f, %.4f],\n [%.4f, %.4f, %.4f, %.4f],\n [%.4f, %.4f, %.4f, %.4f]]",
		self.m00,
		self.m01,
		self.m02,
		self.m03,
		self.m10,
		self.m11,
		self.m12,
		self.m13,
		self.m20,
		self.m21,
		self.m22,
		self.m23,
		self.m30,
		self.m31,
		self.m32,
		self.m33
	)
end

mat4x4.__eq = mat4x4.equal

return struct.finish(mat4x4)
