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
local vec2 = require("hlm.vec2")

---@class hlm.mat2x2 : hate.struct
---@field m00 number
---@field m01 number
---@field m10 number
---@field m11 number
local mat2x2, mat2x2_t = struct.new("hlm.mat2x2", {
	{ "m00", "number" },
	{ "m01", "number" },
	{ "m10", "number" },
	{ "m11", "number" },
})

mat2x2.dim = 2

--- Creates a new 2x2 matrix.
---@param m00 number
---@param m01 number
---@param m10 number
---@param m11 number
---@return hlm.mat2x2
function mat2x2.new(m00, m01, m10, m11)
	return mat2x2_t(m00, m01, m10, m11)
end

--- Creates a new empty 2x2 matrix.
---@return hlm.mat2x2
function mat2x2.empty()
	return mat2x2()
end

---@type hlm.mat2x2
mat2x2.zero = struct.freeze(mat2x2, mat2x2_t(0, 0, 0, 0))

---@type hlm.mat2x2
mat2x2.identity = struct.freeze(mat2x2, mat2x2_t(1, 0, 0, 1))

--- Duplicates the matrix.
---@param result hlm.mat2x2? result location
---@return hlm.mat2x2
function mat2x2:dup(result)
	result = result or mat2x2_t()
	result.m00 = self.m00
	result.m01 = self.m01
	result.m10 = self.m10
	result.m11 = self.m11
	return result
end

--- Computes the trace of the matrix.
---@return number
function mat2x2:trace()
	return self.m00 + self.m11
end

--- Adds two matrices.
---@param other hlm.mat2x2
---@param result hlm.mat2x2? result location
---@return hlm.mat2x2
function mat2x2:add(other, result)
	result = result or mat2x2_t()
	result.m00 = self.m00 + other.m00
	result.m01 = self.m01 + other.m01
	result.m10 = self.m10 + other.m10
	result.m11 = self.m11 + other.m11
	return result
end

--- Subtracts two matrices.
---@param other hlm.mat2x2
---@param result hlm.mat2x2? result location
---@return hlm.mat2x2
function mat2x2:sub(other, result)
	result = result or mat2x2_t()
	result.m00 = self.m00 - other.m00
	result.m01 = self.m01 - other.m01
	result.m10 = self.m10 - other.m10
	result.m11 = self.m11 - other.m11
	return result
end

--- Multiplies two matrices or a matrix and a scalar or vec2.
---@param self hlm.mat2x2|number
---@param other hlm.mat2x2|number
---@param result hlm.mat2x2? result location
---@overload fun(self: hlm.mat2x2, other: hlm.vec2, result?: hlm.vec2): hlm.vec2
---@return hlm.mat2x2
function mat2x2:mul(other, result)
	if type(self) == "number" then
		-- scalar * mat2x2
		result = result or mat2x2_t()
		result.m00 = self * other.m00
		result.m01 = self * other.m01
		result.m10 = self * other.m10
		result.m11 = self * other.m11
		return result
	elseif type(other) == "number" then
		-- mat2x2 * scalar
		result = result or mat2x2_t()
		result.m00 = self.m00 * other
		result.m01 = self.m01 * other
		result.m10 = self.m10 * other
		result.m11 = self.m11 * other
		return result
	elseif struct.is(vec2, other) then
		-- mat2x2 * vec2
		result = result or vec2.new(0, 0)
		result.x = self.m00 * other.x + self.m01 * other.y
		result.y = self.m10 * other.x + self.m11 * other.y
		return result
	end

	result = result or mat2x2_t()
	result.m00 = self.m00 * other.m00 + self.m01 * other.m10
	result.m01 = self.m00 * other.m01 + self.m01 * other.m11
	result.m10 = self.m10 * other.m00 + self.m11 * other.m10
	result.m11 = self.m10 * other.m01 + self.m11 * other.m11
	return result
end

--- Divides two matrices or a matrix and a scalar.
---@param self hlm.mat2x2|number
---@param other hlm.mat2x2|number
---@param result hlm.mat2x2? result location
---@return hlm.mat2x2
function mat2x2:div(other, result)
	result = result or mat2x2_t()
	if type(self) == "number" then
		-- scalar / mat2x2
		result.m00 = self / other.m00
		result.m01 = self / other.m01
		result.m10 = self / other.m10
		result.m11 = self / other.m11
		return result
	elseif type(other) == "number" then
		-- mat2x2 / scalar
		result.m00 = self.m00 / other
		result.m01 = self.m01 / other
		result.m10 = self.m10 / other
		result.m11 = self.m11 / other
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
---@param result hlm.mat2x2? result location
---@return hlm.mat2x2
function mat2x2:neg(result)
	result = result or mat2x2_t()
	result.m00 = -self.m00
	result.m01 = -self.m01
	result.m10 = -self.m10
	result.m11 = -self.m11
	return result
end

--- Transposes the matrix.
---@param result hlm.mat2x2? result location
---@return hlm.mat2x2
function mat2x2:transpose(result)
	result = result or mat2x2_t()
	result.m00 = self.m00
	result.m01, result.m10 = self.m10, self.m01
	result.m11 = self.m11
	return result
end

--- Computes the determinant of the matrix.
---@return number
function mat2x2:det()
	return self.m00 * self.m11 - self.m01 * self.m10
end

--- Inverts the matrix.
---@param result hlm.mat2x2? result location
---@return hlm.mat2x2
function mat2x2:invert(result)
	result = result or mat2x2_t()

	local det = self:det()
	assert(det ~= 0, "matrix is not invertible")

	result.m00 = self.m11 / det
	result.m01 = -self.m01 / det
	result.m10 = -self.m10 / det
	result.m11 = self.m00 / det
	return result
end

--- Extracts a row from the matrix as a vec2.
---@param index number
---@param result hlm.vec2? result location
---@return hlm.vec2
function mat2x2:row(index, result)
	result = result or vec2.new(0, 0)
	if index == 0 then
		result.x = self.m00
		result.y = self.m01
	elseif index == 1 then
		result.x = self.m10
		result.y = self.m11
	end
	return result
end

--- Extracts a column from the matrix as a vec2.
---@param index number
---@param result hlm.vec2? result location
---@return hlm.vec2
function mat2x2:column(index, result)
	result = result or vec2.new(0, 0)
	if index == 0 then
		result.x = self.m00
		result.y = self.m10
	elseif index == 1 then
		result.x = self.m01
		result.y = self.m11
	end
	return result
end

--- Returns the elements of the matrix as individual values in row-major order.
--- @return number m00
--- @return number m01
--- @return number m10
--- @return number m11
function mat2x2:unpack()
	return self.m00, self.m01, self.m10, self.m11
end

--- Checks if the matrix is zero.
---@return boolean
function mat2x2:iszero()
	return scalar.iszero(self.m00) and scalar.iszero(self.m01) and scalar.iszero(self.m10) and scalar.iszero(self.m11)
end

--- Checks if the matrix is non-zero.
---@return boolean
function mat2x2:isnonzero()
	return scalar.isnonzero(self.m00)
		or scalar.isnonzero(self.m01)
		or scalar.isnonzero(self.m10)
		or scalar.isnonzero(self.m11)
end

--- Checks if any component of the matrix is NaN.
---@return boolean
function mat2x2:isnan()
	return scalar.isnan(self.m00) or scalar.isnan(self.m01) or scalar.isnan(self.m10) or scalar.isnan(self.m11)
end

--- Checks if any component of the matrix is Infinity.
---@return boolean
function mat2x2:isinf()
	return scalar.isinf(self.m00) or scalar.isinf(self.m01) or scalar.isinf(self.m10) or scalar.isinf(self.m11)
end

--- Checks if all components of the matrix are finite.
---@return boolean
function mat2x2:isfinite()
	return scalar.isfinite(self.m00)
		and scalar.isfinite(self.m01)
		and scalar.isfinite(self.m10)
		and scalar.isfinite(self.m11)
end

--- Checks if two matrices are equal.
---@param self hlm.mat2x2|number
---@param other hlm.mat2x2|number
---@param epsilon number?
---@return boolean
function mat2x2:equal(other, epsilon)
	if not struct.is(self, mat2x2) or not struct.is(other, mat2x2) then
		return false
	end

	return scalar.equal(self.m00, other.m00, epsilon)
		and scalar.equal(self.m01, other.m01, epsilon)
		and scalar.equal(self.m10, other.m10, epsilon)
		and scalar.equal(self.m11, other.m11, epsilon)
end

mat2x2.__add = mat2x2.add
mat2x2.__sub = mat2x2.sub
mat2x2.__mul = mat2x2.mul
mat2x2.__div = mat2x2.div
mat2x2.__unm = mat2x2.neg

function mat2x2:__tostring()
	return string.format("[[%.4f, %.4f],\n [%.4f, %.4f]]", self.m00, self.m01, self.m10, self.m11)
end

mat2x2.__eq = mat2x2.equal

return struct.finish(mat2x2)
