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

---@class hlm.vec3 : hate.struct
---@field x number
---@field y number
---@field z number
local vec3, vec3_t = struct.new("hlm.vec3", {
	{ "x", "number" },
	{ "y", "number" },
	{ "z", "number" },
})

vec3.dim = 3

--- Constructs a new 3D vector.
---@param x number
---@param y number
---@param z number
---@return hlm.vec3
function vec3.new(x, y, z)
	return vec3_t(x, y, z)
end

--- Constructs a vector from spherical coordinates.
---@param theta number in radians
---@param phi number in radians
---@param length number?
---@return hlm.vec3
function vec3.from_spherical(theta, phi, length)
	length = length or 1

	local sp = sin(phi)
	return vec3_t(cos(theta) * sp * length, sin(theta) * sp * length, cos(phi) * length)
end

--- Constructs a vector from cylindrical coordinates.
---@param theta number in radians
---@param z number
---@param radius number?
---@return hlm.vec3
function vec3.from_cylindrical(theta, z, radius)
	radius = radius or 1

	return vec3_t(cos(theta) * radius, sin(theta) * radius, z)
end

--- A vector with all components set to zero.
---@type hlm.vec3
vec3.zero = struct.freeze(vec3, vec3_t(0, 0, 0))

--- A vector with all components set to one.
---@type hlm.vec3
vec3.one = struct.freeze(vec3, vec3_t(1, 1, 1))

--- A unit vector pointing in the positive X direction.
---@type hlm.vec3
vec3.i = struct.freeze(vec3, vec3_t(1, 0, 0))

--- A unit vector pointing in the positive Y direction.
---@type hlm.vec3
vec3.j = struct.freeze(vec3, vec3_t(0, 1, 0))

--- A unit vector pointing in the positive Z direction.
---@type hlm.vec3
vec3.k = struct.freeze(vec3, vec3_t(0, 0, 1))

--- Computes the component-wise minimum of two vectors.
---@param a hlm.vec3
---@param b hlm.vec3
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3.min(a, b, result)
	result = result or vec3_t()
	result.x = min(a.x, b.x)
	result.y = min(a.y, b.y)
	result.z = min(a.z, b.z)
	return result
end

--- Computes the component-wise maximum of two vectors.
---@param a hlm.vec3
---@param b hlm.vec3
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3.max(a, b, result)
	result = result or vec3_t()
	result.x = max(a.x, b.x)
	result.y = max(a.y, b.y)
	result.z = max(a.z, b.z)
	return result
end

--- Clamps a vector between a minimum and maximum vector.
---@param v hlm.vec3
---@param minv hlm.vec3
---@param maxv hlm.vec3
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3.clamp(v, minv, maxv, result)
	result = result or vec3_t()
	result.x = scalar.clamp(v.x, minv.x, maxv.x)
	result.y = scalar.clamp(v.y, minv.y, maxv.y)
	result.z = scalar.clamp(v.z, minv.z, maxv.z)
	return result
end

--- Duplicates the vector.
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:dup(result)
	result = result or vec3_t()
	result.x = self.x
	result.y = self.y
	result.z = self.z
	return result
end

--- Computes the squared norm of the vector.
---@return number
function vec3:norm2()
	return self.x * self.x + self.y * self.y + self.z * self.z
end

--- Computes the L2 norm of the vector.
---@return number
function vec3:norm()
	return (self.x * self.x + self.y * self.y + self.z * self.z) ^ 0.5
end

--- Computes the angle of the vector from the positive Z axis in radians.
---@return number
function vec3:theta()
	local len = self:norm()
	return len ~= 0 and acos(self.z / len) or 0
end

--- Computes the angle of the vector from the positive X axis in the XY plane in radians.
---@return number
function vec3:phi()
	return atan2(self.y, self.x)
end

--- Adds two vectors.
---@param other hlm.vec3
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:add(other, result)
	result = result or vec3_t()
	result.x = self.x + other.x
	result.y = self.y + other.y
	result.z = self.z + other.z
	return result
end

--- Subtracts two vectors.
---@param other hlm.vec3
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:sub(other, result)
	result = result or vec3_t()
	result.x = self.x - other.x
	result.y = self.y - other.y
	result.z = self.z - other.z
	return result
end

--- Multiplies the vector by a scalar.
---@param other number
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:mul(other, result)
	result = result or vec3_t()
	result.x = self.x * other
	result.y = self.y * other
	result.z = self.z * other
	return result
end

--- Computes the dot product of two vectors.
---@param other hlm.vec3
---@return number
function vec3:dot(other)
	return self.x * other.x + self.y * other.y + self.z * other.z
end

--- Computes the "cross" product of two vectors.
---@param other hlm.vec3
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:cross(other, result)
	result = result or vec3_t()
	result.x = self.y * other.z - self.z * other.y
	result.y = self.z * other.x - self.x * other.z
	result.z = self.x * other.y - self.y * other.x
	return result
end

--- Computes the Hadamard product of two vectors.
---@param other hlm.vec3
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:hadamard(other, result)
	result = result or vec3_t()
	result.x = self.x * other.x
	result.y = self.y * other.y
	result.z = self.z * other.z
	return result
end

--- Divides the vector by a scalar.
---@param other number
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:div(other, result)
	result = result or vec3_t()
	result.x = self.x / other
	result.y = self.y / other
	result.z = self.z / other
	return result
end

--- Negates the vector.
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:neg(result)
	result = result or vec3_t()
	result.x = -self.x
	result.y = -self.y
	result.z = -self.z
	return result
end

--- Normalizes the vector.
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:normalize(result)
	local len = self:norm()

	result = result or vec3_t()
	if len == 0 then
		result.x = 0
		result.y = 0
		result.z = 0
		return result
	end

	result.x = self.x / len
	result.y = self.y / len
	result.z = self.z / len
	return result
end

--- Computes the squared distance to another vector.
---@param other hlm.vec3
---@return number
function vec3:distance2(other)
	local dx = self.x - other.x
	local dy = self.y - other.y
	local dz = self.z - other.z
	return dx * dx + dy * dy + dz * dz
end

--- Computes the distance to another vector.
---@param other hlm.vec3
---@return number
function vec3:distance(other)
	local dx = self.x - other.x
	local dy = self.y - other.y
	local dz = self.z - other.z
	return (dx * dx + dy * dy + dz * dz) ^ 0.5
end

--- Computes the angle to another vector in radians.
---@param other hlm.vec3
---@return number
function vec3:angle_between(other)
	local dot = self:dot(other)
	local det = self:cross(other)
	return atan2(det:norm(), dot)
end

--- Rotates the vector around an axis by an angle in radians.
---@param axis hlm.vec3
---@param angle number in radians
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:rotate_around(axis, angle, result)
	local c, s = cos(angle), sin(angle)
	local dot = self:dot(axis)

	result = result or vec3_t()
	result.x = self.x * c + (axis.y * self.z - axis.z * self.y) * s + axis.x * dot * (1 - c)
	result.y = self.y * c + (axis.z * self.x - axis.x * self.z) * s + axis.y * dot * (1 - c)
	result.z = self.z * c + (axis.x * self.y - axis.y * self.x) * s + axis.z * dot * (1 - c)
	return result
end

--- Projects this vector onto another vector.
---@param other hlm.vec3
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:project(other, result)
	local len2 = other:norm2()

	result = result or vec3_t()
	if len2 == 0 then
		result.x = 0
		result.y = 0
		result.z = 0
		return result
	end

	local dot = self:dot(other) / len2
	result.x = other.x * dot
	result.y = other.y * dot
	result.z = other.z * dot
	return result
end

--- Computes the reflection direction from an incidence vector and surface normal.
---@param normal hlm.vec3
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:reflect(normal, result)
	local dot = self:dot(normal)

	result = result or vec3_t()
	result.x = self.x - 2 * dot * normal.x
	result.y = self.y - 2 * dot * normal.y
	result.z = self.z - 2 * dot * normal.z
	return result
end

--- Computes the refraction direction from an incidence vector, surface normal, and eta.
---@param normal hlm.vec3
---@param eta number
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:refract(normal, eta, result)
	local dot = self:dot(normal)
	local k = 1 - eta * eta * (1 - dot * dot)

	result = result or vec3_t()
	if k < 0 then
		result.x = 0
		result.y = 0
		result.z = 0
		return result
	end

	local sqrt_k = k ^ 0.5
	result.x = eta * self.x - (eta * dot + sqrt_k) * normal.x
	result.y = eta * self.y - (eta * dot + sqrt_k) * normal.y
	result.z = eta * self.z - (eta * dot + sqrt_k) * normal.z
	return result
end

--- Linearly interpolates between this vector and another vector.
---@param endpoint hlm.vec4
---@param t number interpolation factor [0, 1]
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:lerp(endpoint, t, result)
	result = result or vec3_t()
	result.x = self.x + (endpoint.x - self.x) * t
	result.y = self.y + (endpoint.y - self.y) * t
	result.z = self.z + (endpoint.z - self.z) * t
	return result
end

--- Spherically interpolates between this vector and another vector.
---@param endpoint hlm.vec3
---@param t number interpolation factor [0, 1]
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec3:slerp(endpoint, t, result)
	local dot = max(-1, min(1, self:dot(endpoint)))
	local theta = acos(dot) * t

	local rx = endpoint.x - self.x * dot
	local ry = endpoint.y - self.y * dot
	local rz = endpoint.z - self.z * dot
	local rlen = (rx * rx + ry * ry + rz * rz) ^ 0.5

	result = result or vec3_t()
	result.x = self.x * cos(theta) + rx * sin(theta) / rlen
	result.y = self.y * cos(theta) + ry * sin(theta) / rlen
	result.z = self.z * cos(theta) + rz * sin(theta) / rlen
	return result
end

--- Unpacks the vector components.
---@return number x, number y, number z
function vec3:unpack()
	return self.x, self.y, self.z
end

--- Checks if the vector is a zero vector.
---@return boolean
function vec3:iszero()
	return scalar.iszero(self.x) and scalar.iszero(self.y) and scalar.iszero(self.z)
end

--- Checks if the vector is a non-zero vector.
---@return boolean
function vec3:isnonzero()
	return scalar.isnonzero(self.x) or scalar.isnonzero(self.y) or scalar.isnonzero(self.z)
end

--- Checks if any component of the vector is NaN.
---@return boolean
function vec3:isnan()
	return scalar.isnan(self.x) or scalar.isnan(self.y) or scalar.isnan(self.z)
end

--- Checks if any component of the vector is Infinity.
---@return boolean
function vec3:isinf()
	return scalar.isinf(self.x) or scalar.isinf(self.y) or scalar.isinf(self.z)
end

--- Checks if all components of the vector are finite.
---@return boolean
function vec3:isfinite()
	return scalar.isfinite(self.x) and scalar.isfinite(self.y) and scalar.isfinite(self.z)
end

--- Checks if two vectors are equal.
---@param other hlm.vec3
---@param epsilon number?
---@return boolean
function vec3:equal(other, epsilon)
	if not struct.is(self, vec3) or not struct.is(other, vec3) then
		return false
	end

	return scalar.equal(self.x, other.x, epsilon)
		and scalar.equal(self.y, other.y, epsilon)
		and scalar.equal(self.z, other.z, epsilon)
end

vec3.__add = vec3.add
vec3.__sub = vec3.sub
vec3.__mul = vec3.mul
vec3.__div = vec3.div
vec3.__unm = vec3.neg
vec3.__len = vec3.norm

function vec3:__tostring()
	return string.format("(%.4f, %.4f, %.4f)", self.x, self.y, self.z)
end

vec3.__eq = vec3.equal

return struct.finish(vec3)
