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

local sin, cos, atan2, acos = math.sin, math.cos, math.atan2, math.acos
local min, max = math.min, math.max

---@class hlm.vec2 : hate.struct
---@field x number
---@field y number
local vec2, vec2_t = struct.new("hlm.vec2", {
	{ "x", "number" },
	{ "y", "number" },
})

vec2.dim = 2

--- Constructs a new 2D vector.
---@param x number
---@param y number
---@return hlm.vec2
function vec2.new(x, y)
	return vec2_t(x, y)
end

--- Constructs a vector from an angle and optional length.
---@param angle number in radians
---@param length number?
---@return hlm.vec2
function vec2.from_angle(angle, length)
	length = length or 1
	return vec2_t(cos(angle) * length, sin(angle) * length)
end

--- A vector with all components set to zero.
---@type hlm.vec2
vec2.zero = struct.freeze(vec2, vec2_t(0, 0))

--- A vector with all components set to one.
---@type hlm.vec2
vec2.one = struct.freeze(vec2, vec2_t(1, 1))

--- A unit vector pointing in the positive X direction.
---@type hlm.vec2
vec2.i = struct.freeze(vec2, vec2_t(1, 0))

--- A unit vector pointing in the positive Y direction.
---@type hlm.vec2
vec2.j = struct.freeze(vec2, vec2_t(0, 1))

--- Computes the component-wise minimum of two vectors.
---@param a hlm.vec2
---@param b hlm.vec2
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2.min(a, b, result)
	result = result or vec2_t()
	result.x = min(a.x, b.x)
	result.y = min(a.y, b.y)
	return result
end

--- Computes the component-wise maximum of two vectors.
---@param a hlm.vec2
---@param b hlm.vec2
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2.max(a, b, result)
	result = result or vec2_t()
	result.x = max(a.x, b.x)
	result.y = max(a.y, b.y)
	return result
end

--- Clamps a vector between a minimum and maximum vector.
---@param v hlm.vec2
---@param minv hlm.vec2
---@param maxv hlm.vec2
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2.clamp(v, minv, maxv, result)
	result = result or vec2_t()
	result.x = scalar.clamp(v.x, minv.x, maxv.x)
	result.y = scalar.clamp(v.y, minv.y, maxv.y)
	return result
end

--- Duplicates the vector.
---@return hlm.vec2
function vec2:dup()
	return vec2_t(self.x, self.y)
end

--- Computes the squared norm of the vector.
---@return number
function vec2:norm2()
	return self.x * self.x + self.y * self.y
end

--- Computes the L2 norm of the vector.
---@return number
function vec2:norm()
	return (self.x * self.x + self.y * self.y) ^ 0.5
end

--- Computes the angle of the vector from the positive X axis in radians.
---@return number
function vec2:angle()
	return atan2(self.y, self.x)
end

--- Adds two vectors.
---@param other hlm.vec2
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:add(other, result)
	result = result or vec2_t()
	result.x = self.x + other.x
	result.y = self.y + other.y
	return result
end

--- Subtracts two vectors.
---@param other hlm.vec2
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:sub(other, result)
	result = result or vec2_t()
	result.x = self.x - other.x
	result.y = self.y - other.y
	return result
end

--- Multiplies the vector by a scalar.
---@param other number
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:mul(other, result)
	result = result or vec2_t()
	result.x = self.x * other
	result.y = self.y * other
	return result
end

--- Computes the dot product of two vectors.
---@param other hlm.vec2
---@return number
function vec2:dot(other)
	return self.x * other.x + self.y * other.y
end

--- Computes the "cross" product of two vectors.
---@param other hlm.vec2
---@return number
function vec2:cross(other)
	return self.x * other.y - self.y * other.x
end

--- Computes the Hadamard product of two vectors.
---@param other hlm.vec2
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:hadamard(other, result)
	result = result or vec2_t()
	result.x = self.x * other.x
	result.y = self.y * other.y
	return result
end

--- Divides the vector by a scalar.
---@param other number
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:div(other, result)
	result = result or vec2_t()
	result.x = self.x / other
	result.y = self.y / other
	return result
end

--- Negates the vector.
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:neg(result)
	result = result or vec2_t()
	result.x = -self.x
	result.y = -self.y
	return result
end

--- Normalizes the vector.
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:normalize(result)
	local len = self:norm()

	result = result or vec2_t()
	if len == 0 then
		result.x = 0
		result.y = 0
		return result
	end

	result.x = self.x / len
	result.y = self.y / len
	return result
end

--- Computes the squared distance to another vector.
---@param other hlm.vec2
---@return number
function vec2:distance2(other)
	local dx = self.x - other.x
	local dy = self.y - other.y
	return dx * dx + dy * dy
end

--- Computes the distance to another vector.
---@param other hlm.vec2
---@return number
function vec2:distance(other)
	local dx = self.x - other.x
	local dy = self.y - other.y
	return (dx * dx + dy * dy) ^ 0.5
end

--- Computes the angle to another vector in radians.
---@param other hlm.vec2
---@return number
function vec2:angle_between(other)
	local dot = self:dot(other)
	local det = self:cross(other)
	return atan2(det, dot)
end

--- Rotates the vector by an angle in radians.
---@param angle number in radians
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:rotate(angle, result)
	local c, s = cos(angle), sin(angle)

	result = result or vec2_t()
	result.x = self.x * c - self.y * s
	result.y = self.x * s + self.y * c
	return result
end

--- Rotates the vector around a center point by an angle in radians.
---@param center hlm.vec2
---@param angle number in radians
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:rotate_around(center, angle, result)
	local tx, ty = self.x - center.x, self.y - center.y
	local c, s = cos(angle), sin(angle)

	result = result or vec2_t()
	result.x = tx * c - ty * s + center.x
	result.y = tx * s + ty * c + center.y
	return result
end

--- Projects this vector onto another vector.
---@param other hlm.vec2
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:project(other, result)
	local len2 = other:norm2()

	result = result or vec2_t()
	if len2 == 0 then
		result.x = 0
		result.y = 0
		return result
	end

	local dot = self:dot(other) / len2
	result.x = other.x * dot
	result.y = other.y * dot
	return result
end

--- Computes a vector perpendicular to this vector (rotated 90 degrees counter-clockwise).
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:perp(result)
	result = result or vec2_t()
	result.x = -self.y
	result.y = self.x
	return result
end

--- Computes the reflection direction from an incidence vector and surface normal.
---@param normal hlm.vec2
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:reflect(normal, result)
	local dot = self:dot(normal)

	result = result or vec2_t()
	result.x = self.x - 2 * dot * normal.x
	result.y = self.y - 2 * dot * normal.y
	return result
end

--- Computes the refraction direction from an incidence vector, surface normal, and eta.
---@param normal hlm.vec2
---@param eta number
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:refract(normal, eta, result)
	local dot = self:dot(normal)
	local k = 1 - eta * eta * (1 - dot * dot)

	result = result or vec2_t()
	if k < 0 then
		result.x = 0
		result.y = 0
		return result
	end

	local sqrt_k = k ^ 0.5
	result.x = eta * self.x - (eta * dot + sqrt_k) * normal.x
	result.y = eta * self.y - (eta * dot + sqrt_k) * normal.y
	return result
end

--- Linearly interpolates between this vector and another vector.
---@param endpoint hlm.vec2
---@param t number interpolation factor [0, 1]
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:lerp(endpoint, t, result)
	result = result or vec2_t()
	result.x = self.x + (endpoint.x - self.x) * t
	result.y = self.y + (endpoint.y - self.y) * t
	return result
end

--- Spherically interpolates between this vector and another vector.
---@param endpoint hlm.vec2
---@param t number interpolation factor [0, 1]
---@param result hlm.vec2? result location
---@return hlm.vec2
function vec2:slerp(endpoint, t, result)
	local dot = max(-1, min(1, self:dot(endpoint)))

	local theta = acos(dot) * t

	local rx = endpoint.x - self.x * dot
	local ry = endpoint.y - self.y * dot
	local rlen = (rx * rx + ry * ry) ^ 0.5

	result = result or vec2_t()
	result.x = self.x * cos(theta) + rx * sin(theta) / rlen
	result.y = self.y * cos(theta) + ry * sin(theta) / rlen
	return result
end

--- Unpacks the vector components.
---@return number x, number y
function vec2:unpack()
	return self.x, self.y
end

--- Checks if the vector is a zero vector.
---@return boolean
function vec2:iszero()
	return scalar.iszero(self.x) and scalar.iszero(self.y)
end

--- Checks if the vector is a non-zero vector.
---@return boolean
function vec2:isnonzero()
	return scalar.isnonzero(self.x) or scalar.isnonzero(self.y)
end

--- Checks if any component of the vector is NaN.
---@return boolean
function vec2:isnan()
	return scalar.isnan(self.x) or scalar.isnan(self.y)
end

--- Checks if any component of the vector is Infinity.
---@return boolean
function vec2:isinf()
	return scalar.isinf(self.x) or scalar.isinf(self.y)
end

--- Checks if all components of the vector are finite.
---@return boolean
function vec2:isfinite()
	return scalar.isfinite(self.x) and scalar.isfinite(self.y)
end

--- Checks if two vectors are equal.
---@param other hlm.vec2
---@param epsilon number?
---@return boolean
function vec2:equal(other, epsilon)
	if not struct.is(self, vec2) or not struct.is(other, vec2) then
		return false
	end

	return scalar.equal(self.x, other.x, epsilon) and scalar.equal(self.y, other.y, epsilon)
end

vec2.__add = vec2.add
vec2.__sub = vec2.sub
vec2.__mul = vec2.mul
vec2.__div = vec2.div
vec2.__unm = vec2.neg
vec2.__len = vec2.norm

function vec2:__tostring()
	return string.format("(%.4f, %.4f)", self.x, self.y)
end

vec2.__eq = vec2.equal

return struct.finish(vec2)
