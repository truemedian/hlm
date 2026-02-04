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

local sin, cos, acos = math.sin, math.cos, math.acos
local min, max = math.min, math.max

---@class hlm.vec4 : hate.struct
---@field x number
---@field y number
---@field z number
---@field w number
local vec4, vec4_t = struct.new("hlm.vec4", {
	{ "x", "number" },
	{ "y", "number" },
	{ "z", "number" },
	{ "w", "number" },
})

vec4.dim = 4

--- Constructs a new 4D vector.
---@param x number
---@param y number
---@param z number
---@param w number
---@return hlm.vec4
function vec4.new(x, y, z, w)
	return vec4_t(x, y, z, w)
end

--- A vector with all components set to zero.
---@type hlm.vec4
vec4.zero = struct.freeze(vec4, vec4_t(0, 0, 0, 0))

--- A vector with all components set to one.
---@type hlm.vec4
vec4.one = struct.freeze(vec4, vec4_t(1, 1, 1, 1))

--- A unit vector pointing in the positive X direction.
---@type hlm.vec4
vec4.i = struct.freeze(vec4, vec4_t(1, 0, 0, 0))

--- A unit vector pointing in the positive Y direction.
---@type hlm.vec4
vec4.j = struct.freeze(vec4, vec4_t(0, 1, 0, 0))

--- A unit vector pointing in the positive Z direction.
---@type hlm.vec4
vec4.k = struct.freeze(vec4, vec4_t(0, 0, 1, 0))

--- A unit vector pointing in the positive W direction.
---@type hlm.vec4
vec4.l = struct.freeze(vec4, vec4_t(0, 0, 0, 1))

--- Constructs a 4D vector from a 3D vector and a W component.
---@param v hlm.vec3
---@param w number
---@return hlm.vec4
function vec4.homogeneous(v, w)
	return vec4_t(v.x, v.y, v.z, w)
end

--- Computes the component-wise minimum of two vectors.
---@param a hlm.vec4
---@param b hlm.vec4
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4.min(a, b, result)
	result = result or vec4_t()
	result.x = min(a.x, b.x)
	result.y = min(a.y, b.y)
	result.z = min(a.z, b.z)
	result.w = min(a.w, b.w)
	return result
end

--- Computes the component-wise maximum of two vectors.
---@param a hlm.vec4
---@param b hlm.vec4
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4.max(a, b, result)
	result = result or vec4_t()
	result.x = max(a.x, b.x)
	result.y = max(a.y, b.y)
	result.z = max(a.z, b.z)
	result.w = max(a.w, b.w)
	return result
end

--- Clamps a vector between a minimum and maximum vector.
---@param v hlm.vec4
---@param minv hlm.vec4
---@param maxv hlm.vec4
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4.clamp(v, minv, maxv, result)
	result = result or vec4_t()
	result.x = scalar.clamp(v.x, minv.x, maxv.x)
	result.y = scalar.clamp(v.y, minv.y, maxv.y)
	result.z = scalar.clamp(v.z, minv.z, maxv.z)
	result.w = scalar.clamp(v.w, minv.w, maxv.w)
	return result
end

--- Duplicates the vector.
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:dup(result)
	result = result or vec4_t()
	result.x = self.x
	result.y = self.y
	result.z = self.z
	result.w = self.w
	return result
end

--- Converts the 4D homogeneous vector to a 3D vector by dividing by the W component.
---@param result hlm.vec3? result location
---@return hlm.vec3
function vec4:dehomogenize(result)
	result = vec3.zero:dup(result)
	result.x = self.x / self.w
	result.y = self.y / self.w
	result.z = self.z / self.w
	return result
end

--- Computes the squared norm of the vector.
---@return number
function vec4:norm2()
	return self.x * self.x + self.y * self.y + self.z * self.z + self.w * self.w
end

--- Computes the L2 norm of the vector.
---@return number
function vec4:norm()
	return (self.x * self.x + self.y * self.y + self.z * self.z + self.w * self.w) ^ 0.5
end

--- Adds two vectors.
---@param other hlm.vec4
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:add(other, result)
	result = result or vec4_t()
	result.x = self.x + other.x
	result.y = self.y + other.y
	result.z = self.z + other.z
	result.w = self.w + other.w
	return result
end

--- Subtracts two vectors.
---@param other hlm.vec4
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:sub(other, result)
	result = result or vec4_t()
	result.x = self.x - other.x
	result.y = self.y - other.y
	result.z = self.z - other.z
	result.w = self.w - other.w
	return result
end

--- Multiplies the vector by a scalar.
---@param other number
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:mul(other, result)
	result = result or vec4_t()
	result.x = self.x * other
	result.y = self.y * other
	result.z = self.z * other
	result.w = self.w * other
	return result
end

--- Computes the dot product of two vectors.
---@param other hlm.vec4
---@return number
function vec4:dot(other)
	return self.x * other.x + self.y * other.y + self.z * other.z + self.w * other.w
end

--- Computes the Hadamard product of two vectors.
---@param other hlm.vec4
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:hadamard(other, result)
	result = result or vec4_t()
	result.x = self.x * other.x
	result.y = self.y * other.y
	result.z = self.z * other.z
	result.w = self.w * other.w
	return result
end

--- Divides the vector by a scalar.
---@param other number
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:div(other, result)
	result = result or vec4_t()
	result.x = self.x / other
	result.y = self.y / other
	result.z = self.z / other
	result.w = self.w / other
	return result
end

--- Negates the vector.
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:neg(result)
	result = result or vec4_t()
	result.x = -self.x
	result.y = -self.y
	result.z = -self.z
	result.w = -self.w
	return result
end

--- Normalizes the vector.
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:normalize(result)
	local len = self:norm()

	result = result or vec4_t()
	if len == 0 then
		result.x = 0
		result.y = 0
		result.z = 0
		result.w = 0
		return result
	end

	result = result or vec4_t()
	result.x = self.x / len
	result.y = self.y / len
	result.z = self.z / len
	result.w = self.w / len
	return result
end

--- Computes the squared distance to another vector.
---@param other hlm.vec4
---@return number
function vec4:distance2(other)
	local dx = self.x - other.x
	local dy = self.y - other.y
	local dz = self.z - other.z
	local dw = self.w - other.w
	return dx * dx + dy * dy + dz * dz + dw * dw
end

--- Computes the distance to another vector.
---@param other hlm.vec4
---@return number
function vec4:distance(other)
	local dx = self.x - other.x
	local dy = self.y - other.y
	local dz = self.z - other.z
	local dw = self.w - other.w
	return (dx * dx + dy * dy + dz * dz + dw * dw) ^ 0.5
end

--- Projects this vector onto another vector.
---@param other hlm.vec4
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:project(other, result)
	local len2 = other:norm2()

	result = result or vec4_t()
	if len2 == 0 then
		result.x = 0
		result.y = 0
		result.z = 0
		result.w = 0
		return result
	end

	local dot = self:dot(other) / len2
	result.x = other.x * dot
	result.y = other.y * dot
	result.z = other.z * dot
	result.w = other.w * dot
	return result
end

--- Computes the reflection direction from an incidence vector and surface normal.
---@param normal hlm.vec4
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:reflect(normal, result)
	local dot = self:dot(normal)

	result = result or vec4_t()
	result.x = self.x - 2 * dot * normal.x
	result.y = self.y - 2 * dot * normal.y
	result.z = self.z - 2 * dot * normal.z
	result.w = self.w - 2 * dot * normal.w
	return result
end

--- Computes the refraction direction from an incidence vector, surface normal, and eta.
---@param normal hlm.vec4
---@param eta number
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:refract(normal, eta, result)
	local dot = self:dot(normal)
	local k = 1 - eta * eta * (1 - dot * dot)

	result = result or vec4_t()
	if k < 0 then
		result.x = 0
		result.y = 0
		result.z = 0
		result.w = 0
		return result
	end

	local sqrt_k = k ^ 0.5
	result.x = eta * self.x - (eta * dot + sqrt_k) * normal.x
	result.y = eta * self.y - (eta * dot + sqrt_k) * normal.y
	result.z = eta * self.z - (eta * dot + sqrt_k) * normal.z
	result.w = eta * self.w - (eta * dot + sqrt_k) * normal.w
	return result
end

--- Linearly interpolates between this vector and another vector.
---@param endpoint hlm.vec4
---@param t number interpolation factor [0, 1]
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:lerp(endpoint, t, result)
	result = result or vec4_t()
	result.x = self.x + (endpoint.x - self.x) * t
	result.y = self.y + (endpoint.y - self.y) * t
	result.z = self.z + (endpoint.z - self.z) * t
	result.w = self.w + (endpoint.w - self.w) * t
	return result
end

--- Spherically interpolates between this vector and another vector.
---@param endpoint hlm.vec4
---@param t number interpolation factor [0, 1]
---@param result hlm.vec4? result location
---@return hlm.vec4
function vec4:slerp(endpoint, t, result)
	local dot = max(-1, min(1, self:dot(endpoint)))
	local theta = acos(dot) * t

	local rx = endpoint.x - self.x * dot
	local ry = endpoint.y - self.y * dot
	local rz = endpoint.z - self.z * dot
	local rw = endpoint.w - self.w * dot
	local rlen = (rx * rx + ry * ry + rz * rz + rw * rw) ^ 0.5

	result = result or vec4_t()
	result.x = self.x * cos(theta) + rx * sin(theta) / rlen
	result.y = self.y * cos(theta) + ry * sin(theta) / rlen
	result.z = self.z * cos(theta) + rz * sin(theta) / rlen
	result.w = self.w * cos(theta) + rw * sin(theta) / rlen
	return result
end

--- Unpacks the vector components.
---@return number x, number y, number z, number w
function vec4:unpack()
	return self.x, self.y, self.z, self.w
end

--- Checks if the vector is a zero vector.
---@return boolean
function vec4:iszero()
	return scalar.iszero(self.x) and scalar.iszero(self.y) and scalar.iszero(self.z) and scalar.iszero(self.w)
end

--- Checks if the vector is a non-zero vector.
---@return boolean
function vec4:isnonzero()
	return scalar.isnonzero(self.x) or scalar.isnonzero(self.y) or scalar.isnonzero(self.z) or scalar.isnonzero(self.w)
end

--- Checks if any component of the vector is NaN.
---@return boolean
function vec4:isnan()
	return scalar.isnan(self.x) or scalar.isnan(self.y) or scalar.isnan(self.z) or scalar.isnan(self.w)
end

--- Checks if any component of the vector is Infinity.
---@return boolean
function vec4:isinf()
	return scalar.isinf(self.x) or scalar.isinf(self.y) or scalar.isinf(self.z) or scalar.isinf(self.w)
end

--- Checks if all components of the vector are finite.
---@return boolean
function vec4:isfinite()
	return scalar.isfinite(self.x) and scalar.isfinite(self.y) and scalar.isfinite(self.z) and scalar.isfinite(self.w)
end

--- Checks if two vectors are equal.
---@param other hlm.vec4
---@param epsilon number?
---@return boolean
function vec4:equal(other, epsilon)
	if not struct.is(self, vec4) or not struct.is(other, vec4) then
		return false
	end

	return scalar.equal(self.x, other.x, epsilon)
		and scalar.equal(self.y, other.y, epsilon)
		and scalar.equal(self.z, other.z, epsilon)
		and scalar.equal(self.w, other.w, epsilon)
end

vec4.__add = vec4.add
vec4.__sub = vec4.sub
vec4.__mul = vec4.mul
vec4.__div = vec4.div
vec4.__unm = vec4.neg
vec4.__len = vec4.norm

function vec4:__tostring()
	return string.format("(%.4f, %.4f, %.4f, %.4f)", self.x, self.y, self.z, self.w)
end

vec4.__eq = vec4.equal

return struct.finish(vec4)
