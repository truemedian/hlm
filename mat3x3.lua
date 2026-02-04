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
local vec3 = require("hlm.vec3")

---@class hlm.mat3x3 : hate.struct
---@field m00 number
---@field m01 number
---@field m02 number
---@field m10 number
---@field m11 number
---@field m12 number
---@field m20 number
---@field m21 number
---@field m22 number
local mat3x3, mat3x3_t = struct.new("hlm.mat3x3", {
	{ "m00", "number" },
	{ "m01", "number" },
	{ "m02", "number" },
	{ "m10", "number" },
	{ "m11", "number" },
	{ "m12", "number" },
	{ "m20", "number" },
	{ "m21", "number" },
	{ "m22", "number" },
})

mat3x3.dim = 3

--- Creates a new 3x3 matrix.
---@param m00 number
---@param m01 number
---@param m02 number
---@param m10 number
---@param m11 number
---@param m12 number
---@param m20 number
---@param m21 number
---@param m22 number
---@return hlm.mat3x3
function mat3x3.new(m00, m01, m02, m10, m11, m12, m20, m21, m22)
	return mat3x3_t(m00, m01, m02, m10, m11, m12, m20, m21, m22)
end

--- Creates a new empty 3x3 matrix.
---@return hlm.mat3x3
function mat3x3.empty()
	return mat3x3()
end

---@type hlm.mat3x3
mat3x3.zero = struct.freeze(mat3x3, mat3x3_t(0, 0, 0, 0, 0, 0, 0, 0, 0))

---@type hlm.mat3x3
mat3x3.identity = struct.freeze(mat3x3, mat3x3_t(1, 0, 0, 0, 1, 0, 0, 0, 1))

--- Duplicates the matrix.
---@param result hlm.mat3x3? result location
---@return hlm.mat3x3
function mat3x3:dup(result)
	result = result or mat3x3_t()
	result.m00 = self.m00
	result.m01 = self.m01
	result.m02 = self.m02
	result.m10 = self.m10
	result.m11 = self.m11
	result.m12 = self.m12
	result.m20 = self.m20
	result.m21 = self.m21
	result.m22 = self.m22
	return result
end

--- Computes the trace of the matrix.
---@return number
function mat3x3:trace()
	return self.m00 + self.m11 + self.m22
end

--- Adds two matrices.
---@param other hlm.mat3x3
---@param result hlm.mat3x3? result location
---@return hlm.mat3x3
function mat3x3:add(other, result)
	result = result or mat3x3_t()
	result.m00 = self.m00 + other.m00
	result.m01 = self.m01 + other.m01
	result.m02 = self.m02 + other.m02
	result.m10 = self.m10 + other.m10
	result.m11 = self.m11 + other.m11
	result.m12 = self.m12 + other.m12
	result.m20 = self.m20 + other.m20
	result.m21 = self.m21 + other.m21
	result.m22 = self.m22 + other.m22
	return result
end

--- Subtracts two matrices.
---@param other hlm.mat3x3
---@param result hlm.mat3x3? result location
---@return hlm.mat3x3
function mat3x3:sub(other, result)
	result = result or mat3x3_t()
	result.m00 = self.m00 - other.m00
	result.m01 = self.m01 - other.m01
	result.m02 = self.m02 - other.m02
	result.m10 = self.m10 - other.m10
	result.m11 = self.m11 - other.m11
	result.m12 = self.m12 - other.m12
	result.m20 = self.m20 - other.m20
	result.m21 = self.m21 - other.m21
	result.m22 = self.m22 - other.m22
	return result
end

--- Multiplies two matrices or a matrix and a scalar or vec3.
---@param self hlm.mat3x3|number
---@param other hlm.mat3x3|number
---@param result hlm.mat3x3? result location
---@overload fun(self: hlm.mat3x3, other: hlm.vec3, result?: hlm.vec3): hlm.vec3
---@return hlm.mat3x3
function mat3x3:mul(other, result)
	if type(self) == "number" then
		-- scalar * mat3x3
		result = result or mat3x3_t()
		result.m00 = self * other.m00
		result.m01 = self * other.m01
		result.m02 = self * other.m02
		result.m10 = self * other.m10
		result.m11 = self * other.m11
		result.m12 = self * other.m12
		result.m20 = self * other.m20
		result.m21 = self * other.m21
		result.m22 = self * other.m22
		return result
	elseif type(other) == "number" then
		-- mat3x3 * scalar
		result = result or mat3x3_t()
		result.m00 = self.m00 * other
		result.m01 = self.m01 * other
		result.m02 = self.m02 * other
		result.m10 = self.m10 * other
		result.m11 = self.m11 * other
		result.m12 = self.m12 * other
		result.m20 = self.m20 * other
		result.m21 = self.m21 * other
		result.m22 = self.m22 * other
		return result
	elseif struct.is(vec3, other) then
		-- mat3x3 * vec3
		result = result or vec3.new(0, 0, 0)
		result.x = self.m00 * other.x + self.m01 * other.y + self.m02 * other.z
		result.y = self.m10 * other.x + self.m11 * other.y + self.m12 * other.z
		result.z = self.m20 * other.x + self.m21 * other.y + self.m22 * other.z
		return result
	end

	result = result or mat3x3_t()
	result.m00 = self.m00 * other.m00 + self.m01 * other.m10 + self.m02 * other.m20
	result.m01 = self.m00 * other.m01 + self.m01 * other.m11 + self.m02 * other.m21
	result.m02 = self.m00 * other.m02 + self.m01 * other.m12 + self.m02 * other.m22
	result.m10 = self.m10 * other.m00 + self.m11 * other.m10 + self.m12 * other.m20
	result.m11 = self.m10 * other.m01 + self.m11 * other.m11 + self.m12 * other.m21
	result.m12 = self.m10 * other.m02 + self.m11 * other.m12 + self.m12 * other.m22
	result.m20 = self.m20 * other.m00 + self.m21 * other.m10 + self.m22 * other.m20
	result.m21 = self.m20 * other.m01 + self.m21 * other.m11 + self.m22 * other.m21
	result.m22 = self.m20 * other.m02 + self.m21 * other.m12 + self.m22 * other.m22
	return result
end

--- Divides two matrices or a matrix and a scalar.
---@param self hlm.mat3x3|number
---@param other hlm.mat3x3|number
---@param result hlm.mat3x3? result location
---@return hlm.mat3x3
function mat3x3:div(other, result)
	result = result or mat3x3_t()
	if type(self) == "number" then
		-- scalar / mat3x3
		result.m00 = self / other.m00
		result.m01 = self / other.m01
		result.m02 = self / other.m02
		result.m10 = self / other.m10
		result.m11 = self / other.m11
		result.m12 = self / other.m12
		result.m20 = self / other.m20
		result.m21 = self / other.m21
		result.m22 = self / other.m22
		return result
	elseif type(other) == "number" then
		-- mat3x3 / scalar
		result.m00 = self.m00 / other
		result.m01 = self.m01 / other
		result.m02 = self.m02 / other
		result.m10 = self.m10 / other
		result.m11 = self.m11 / other
		result.m12 = self.m12 / other
		result.m20 = self.m20 / other
		result.m21 = self.m21 / other
		result.m22 = self.m22 / other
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
---@param result hlm.mat3x3? result location
---@return hlm.mat3x3
function mat3x3:neg(result)
	result = result or mat3x3_t()
	result.m00 = -self.m00
	result.m01 = -self.m01
	result.m02 = -self.m02
	result.m10 = -self.m10
	result.m11 = -self.m11
	result.m12 = -self.m12
	result.m20 = -self.m20
	result.m21 = -self.m21
	result.m22 = -self.m22
	return result
end

--- Transposes the matrix.
---@param result hlm.mat3x3? result location
---@return hlm.mat3x3
function mat3x3:transpose(result)
	result = result or mat3x3_t()
	result.m00 = self.m00
	result.m01, result.m10 = self.m10, self.m01
	result.m02, result.m20 = self.m20, self.m02
	result.m11 = self.m11
	result.m12, result.m21 = self.m21, self.m12
	result.m22 = self.m22
	return result
end

--- Computes the determinant of the matrix.
---@return number
function mat3x3:det()
	return self.m00 * (self.m11 * self.m22 - self.m12 * self.m21)
		- self.m01 * (self.m10 * self.m22 - self.m12 * self.m20)
		+ self.m02 * (self.m10 * self.m21 - self.m11 * self.m20)
end

--- Inverts the matrix.
---@param result hlm.mat3x3? result location
---@return hlm.mat3x3
function mat3x3:invert(result)
	result = result or mat3x3_t()

	local det = self:det()
	assert(scalar.isnonzero(det), "matrix is not invertible")

	result.m00 = (self.m11 * self.m22 - self.m12 * self.m21) / det
	result.m01 = (self.m02 * self.m21 - self.m01 * self.m22) / det
	result.m02 = (self.m01 * self.m12 - self.m02 * self.m11) / det
	result.m10 = (self.m12 * self.m20 - self.m10 * self.m22) / det
	result.m11 = (self.m00 * self.m22 - self.m02 * self.m20) / det
	result.m12 = (self.m02 * self.m10 - self.m00 * self.m12) / det
	result.m20 = (self.m10 * self.m21 - self.m11 * self.m20) / det
	result.m21 = (self.m01 * self.m20 - self.m00 * self.m21) / det
	result.m22 = (self.m00 * self.m11 - self.m01 * self.m10) / det
	return result
end

--- Extracts a row from the matrix as a vec3.
---@param index number
---@param result hlm.vec3? result location
---@return hlm.vec3
function mat3x3:row(index, result)
	result = result or vec3.new(0, 0, 0)
	if index == 0 then
		result.x = self.m00
		result.y = self.m01
		result.z = self.m02
	elseif index == 1 then
		result.x = self.m10
		result.y = self.m11
		result.z = self.m12
	elseif index == 2 then
		result.x = self.m20
		result.y = self.m21
		result.z = self.m22
	end
	return result
end

--- Extracts a column from the matrix as a vec3.
---@param index number
---@param result hlm.vec3? result location
---@return hlm.vec3
function mat3x3:column(index, result)
	result = result or vec3.new(0, 0, 0)
	if index == 0 then
		result.x = self.m00
		result.y = self.m10
		result.z = self.m20
	elseif index == 1 then
		result.x = self.m01
		result.y = self.m11
		result.z = self.m21
	elseif index == 2 then
		result.x = self.m02
		result.y = self.m12
		result.z = self.m22
	end
	return result
end

--- Returns the elements of the matrix as individual values in row-major order.
--- @return number m00
--- @return number m01
--- @return number m02
--- @return number m10
--- @return number m11
--- @return number m12
--- @return number m20
--- @return number m21
--- @return number m22
function mat3x3:unpack()
	return self.m00, self.m01, self.m02, self.m10, self.m11, self.m12, self.m20, self.m21, self.m22
end

--- Checks if the matrix is zero.
---@return boolean
function mat3x3:iszero()
	return scalar.iszero(self.m00)
		and scalar.iszero(self.m01)
		and scalar.iszero(self.m02)
		and scalar.iszero(self.m10)
		and scalar.iszero(self.m11)
		and scalar.iszero(self.m12)
		and scalar.iszero(self.m20)
		and scalar.iszero(self.m21)
		and scalar.iszero(self.m22)
end

--- Checks if the matrix is non-zero.
---@return boolean
function mat3x3:isnonzero()
	return scalar.isnonzero(self.m00)
		or scalar.isnonzero(self.m01)
		or scalar.isnonzero(self.m02)
		or scalar.isnonzero(self.m10)
		or scalar.isnonzero(self.m11)
		or scalar.isnonzero(self.m12)
		or scalar.isnonzero(self.m20)
		or scalar.isnonzero(self.m21)
		or scalar.isnonzero(self.m22)
end

--- Checks if any component of the matrix is NaN.
---@return boolean
function mat3x3:isnan()
	return scalar.isnan(self.m00)
		or scalar.isnan(self.m01)
		or scalar.isnan(self.m02)
		or scalar.isnan(self.m10)
		or scalar.isnan(self.m11)
		or scalar.isnan(self.m12)
		or scalar.isnan(self.m20)
		or scalar.isnan(self.m21)
		or scalar.isnan(self.m22)
end

--- Checks if any component of the matrix is Infinity.
---@return boolean
function mat3x3:isinf()
	return scalar.isinf(self.m00)
		or scalar.isinf(self.m01)
		or scalar.isinf(self.m02)
		or scalar.isinf(self.m10)
		or scalar.isinf(self.m11)
		or scalar.isinf(self.m12)
		or scalar.isinf(self.m20)
		or scalar.isinf(self.m21)
		or scalar.isinf(self.m22)
end

--- Checks if all components of the matrix are finite.
---@return boolean
function mat3x3:isfinite()
	return scalar.isfinite(self.m00)
		and scalar.isfinite(self.m01)
		and scalar.isfinite(self.m02)
		and scalar.isfinite(self.m10)
		and scalar.isfinite(self.m11)
		and scalar.isfinite(self.m12)
		and scalar.isfinite(self.m20)
		and scalar.isfinite(self.m21)
		and scalar.isfinite(self.m22)
end

--- Checks if two matrices are equal.
---@param self hlm.mat3x3|number
---@param other hlm.mat3x3|number
---@param epsilon number?
---@return boolean
function mat3x3:equal(other, epsilon)
	if not struct.is(self, mat3x3) or not struct.is(other, mat3x3) then
		return false
	end

	return scalar.equal(self.m00, other.m00, epsilon)
		and scalar.equal(self.m01, other.m01, epsilon)
		and scalar.equal(self.m02, other.m02, epsilon)
		and scalar.equal(self.m10, other.m10, epsilon)
		and scalar.equal(self.m11, other.m11, epsilon)
		and scalar.equal(self.m12, other.m12, epsilon)
		and scalar.equal(self.m20, other.m20, epsilon)
		and scalar.equal(self.m21, other.m21, epsilon)
		and scalar.equal(self.m22, other.m22, epsilon)
end

mat3x3.__add = mat3x3.add
mat3x3.__sub = mat3x3.sub
mat3x3.__mul = mat3x3.mul
mat3x3.__div = mat3x3.div
mat3x3.__unm = mat3x3.neg

function mat3x3:__tostring()
	return string.format(
		"[[%.4f, %.4f, %.4f],\n [%.4f, %.4f, %.4f],\n [%.4f, %.4f, %.4f]]",
		self.m00,
		self.m01,
		self.m02,
		self.m10,
		self.m11,
		self.m12,
		self.m20,
		self.m21,
		self.m22
	)
end

mat3x3.__eq = mat3x3.equal

return struct.finish(mat3x3)
