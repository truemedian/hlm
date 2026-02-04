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
local complex = require("hlm.complex")
local scalar = require("hlm.scalar")
local mat3x3 = require("hlm.mat3x3")
local vec3 = require("hlm.vec3")

local sin, cos = math.sin, math.cos

---@class hlm.quat : hate.struct
---@field x number
---@field y number
---@field z number
---@field w number
local quat, quat_t = struct.new("hlm.quat", {
	{ "x", "number" },
	{ "y", "number" },
	{ "z", "number" },
	{ "w", "number" },
})

--- Constructs a new quaternion.
---@param x number
---@param y number
---@param z number
---@param w number
---@return hlm.quat
function quat.new(x, y, z, w)
	return quat_t(x, y, z, w)
end

--- Constructs a new quaternion from two complex numbers.
---@param x hlm.complex
---@param y hlm.complex?
---@param result hlm.quat? result location
---@return hlm.quat
function quat.from_complex(x, y, result)
	result = result or quat_t()
	y = y or complex.zero
	result.x = x.real
	result.y = x.imag
	result.z = y.real
	result.w = y.imag
	return result
end

--- Constructs a new quaternion from Euler angles (in radians) applied in the order pitch (X), yaw (Y), roll (Z).
---@param x number pitch
---@param y number yaw
---@param z number roll
---@param result hlm.quat? result location
---@return hlm.quat
function quat.from_euler(x, y, z, result)
	result = result or quat_t()

	local cx = cos(x * 0.5)
	local sx = sin(x * 0.5)
	local cy = cos(y * 0.5)
	local sy = sin(y * 0.5)
	local cz = cos(z * 0.5)
	local sz = sin(z * 0.5)

	result.x = cx * cy * cz + sx * sy * sz
	result.y = sx * cy * cz - cx * sy * sz
	result.z = cx * sy * cz + sx * cy * sz
	result.w = cx * cy * sz - sx * sy * cz
	return result
end

--- Constructs a new quaternion representing a rotation around an axis.
---@param axis hlm.vec3
---@param angle number angle in radians
---@param result hlm.quat? result location
---@return hlm.quat
function quat.from_axis(axis, angle, result)
	result = result or quat_t()

	local half_angle = angle * 0.5
	local s = sin(half_angle)

	result.x = cos(half_angle)
	result.y = axis.x * s
	result.z = axis.y * s
	result.w = axis.z * s
	return result
end

--- Constructs a new quaternion representing a rotation around an axis.
---@param m hlm.mat3x3
---@param result hlm.quat? result location
---@return hlm.quat
function quat.from_rotation_matrix(m, result)
	result = result or quat_t()
	local t = m:trace()

	if t > 0 then
		local s = (t + 1) ^ 0.5 * 2
		result.x = 0.25 * s
		result.y = (m.m21 - m.m12) / s
		result.z = (m.m02 - m.m20) / s
		result.w = (m.m10 - m.m01) / s
	elseif m.m00 > m.m11 and m.m00 > m.m22 then
		local s = (1 + m.m00 - m.m11 - m.m22) ^ 0.5 * 2
		result.x = (m.m21 - m.m12) / s
		result.y = 0.25 * s
		result.z = (m.m01 + m.m10) / s
		result.w = (m.m02 + m.m20) / s
	elseif m.m11 > m.m22 then
		local s = (1 + m.m11 - m.m00 - m.m22) ^ 0.5 * 2
		result.x = (m.m02 - m.m20) / s
		result.y = (m.m01 + m.m10) / s
		result.z = 0.25 * s
		result.w = (m.m12 + m.m21) / s
	else
		local s = (1 + m.m22 - m.m00 - m.m11) ^ 0.5 * 2
		result.x = (m.m10 - m.m01) / s
		result.y = (m.m02 + m.m20) / s
		result.z = (m.m12 + m.m21) / s
		result.w = 0.25 * s
	end

	return result
end

--- A quaternion with all components set to zero.
---@type hlm.quat
quat.zero = struct.freeze(quat, quat_t(0, 0, 0, 0))

--- A quaternion with the scalar part set to one and all others to zero.
---@type hlm.quat
quat.one = struct.freeze(quat, quat_t(1, 0, 0, 0))

--- A quaternion representing the complex unit i.
---@type hlm.quat
quat.i = struct.freeze(quat, quat_t(0, 1, 0, 0))

--- A quaternion representing the complex unit j.
---@type hlm.quat
quat.j = struct.freeze(quat, quat_t(0, 0, 1, 0))

--- A quaternion representing the complex unit k.
---@type hlm.quat
quat.k = struct.freeze(quat, quat_t(0, 0, 0, 1))

--- Duplicates the quaternion.
---@param result hlm.quat? result location
---@return hlm.quat
function quat:dup(result)
	result = result or quat_t()
	result.x = self.x
	result.y = self.y
	result.z = self.z
	result.w = self.w
	return result
end

--- Returns the first complex component of the quaternion.
---@return hlm.complex
function quat:c1()
	return complex.new(self.x, self.y)
end

--- Returns the second complex component of the quaternion.
---@return hlm.complex
function quat:c2()
	return complex.new(self.z, self.w)
end

--- Returns the real (scalar) part of the quaternion.
---@return number
function quat:real()
	return self.x
end

--- Returns the imaginary part of the quaternion as a quaternion.
---@return hlm.quat
function quat:unreal()
	return quat_t(0, self.y, self.z, self.w)
end

--- Returns the squared norm of the quaternion.
---@return number
function quat:norm2()
	return self.x * self.x + self.y * self.y + self.z * self.z + self.w * self.w
end

--- Returns the L2 norm of the quaternion.
---@return number
function quat:norm()
	return (self.x * self.x + self.y * self.y + self.z * self.z + self.w * self.w) ^ 0.5
end

--- Returns the squared norm of the imaginary part of the quaternion.
---@return number
function quat:unreal_norm2()
	return self.y * self.y + self.z * self.z + self.w * self.w
end

--- Returns the L2 norm of the imaginary part of the quaternion.
---@return number
function quat:unreal_norm()
	return (self.y * self.y + self.z * self.z + self.w * self.w) ^ 0.5
end

--- Normalizes the quaternion.
---@param result hlm.quat? result location
---@return hlm.quat
function quat:normalize(result)
	result = result or quat_t()
	local n = self:norm()
	if n == 0 then
		result.x = 0
		result.y = 0
		result.z = 0
		result.w = 0
		return result
	end

	result.x = self.x / n
	result.y = self.y / n
	result.z = self.z / n
	result.w = self.w / n
	return result
end

--- Normalizes the imaginary part of the quaternion, adjusting the real part accordingly.
---@param result hlm.quat? result location
---@return hlm.quat
function quat:normalize_real(result)
	result = result or quat_t()
	result.x = (1 - self:unreal_norm2()) ^ 0.5
	result.y = self.y
	result.z = self.z
	result.w = self.w
	return result
end

--- Adds two quaternions or a quaternion and a scalar or complex number.
---@param self hlm.quat|number|hlm.complex
---@param other hlm.quat|number|hlm.complex
---@param result hlm.quat? result location
---@return hlm.quat
function quat:add(other, result)
	result = result or quat_t()

	if type(self) == "number" then
		-- scalar + quat
		result.x = self + other.x
		result.y = other.y
		result.z = other.z
		result.w = other.w
		return result
	elseif type(other) == "number" then
		-- quat + scalar
		result.x = self.x + other
		result.y = self.y
		result.z = self.z
		result.w = self.w
		return result
	elseif struct.is(complex, self) then
		-- complex + quat
		result.x = self.real + other.x
		result.y = self.imag + other.y
		result.z = other.z
		result.w = other.w
		return result
	elseif struct.is(complex, other) then
		-- complex + quat
		result.x = self.x + other.real
		result.y = self.y + other.imag
		result.z = self.z
		result.w = self.w
		return result
	end

	-- quat + quat
	result.x = self.x + other.x
	result.y = self.y + other.y
	result.z = self.z + other.z
	result.w = self.w + other.w
	return result
end

--- Subtracts two quaternions or a quaternion and a scalar or complex number.
---@param self hlm.quat|number|hlm.complex
---@param other hlm.quat|number|hlm.complex
---@param result hlm.quat? result location
---@return hlm.quat
function quat:sub(other, result)
	result = result or quat_t()

	if type(self) == "number" then
		-- scalar - quat
		result.x = self - other.x
		result.y = other.y
		result.z = other.z
		result.w = other.w
		return result
	elseif type(other) == "number" then
		-- quat - scalar
		result.x = self.x - other
		result.y = self.y
		result.z = self.z
		result.w = self.w
		return result
	elseif struct.is(complex, self) then
		-- complex - quat
		result.x = self.real - other.x
		result.y = self.imag - other.y
		result.z = -other.z
		result.w = -other.w
		return result
	elseif struct.is(complex, other) then
		-- complex - quat
		result.x = self.x - other.real
		result.y = self.y - other.imag
		result.z = self.z
		result.w = self.w
		return result
	end

	-- quat - quat
	result.x = self.x - other.x
	result.y = self.y - other.y
	result.z = self.z - other.z
	result.w = self.w - other.w
	return result
end

--- Multiplies two quaternions or a quaternion and a scalar or complex number.
---@param self hlm.quat|number|hlm.complex
---@param other hlm.quat|number|hlm.complex
---@param result hlm.quat? result location
---@return hlm.quat
function quat:mul(other, result)
	result = result or quat_t()

	if type(self) == "number" then
		-- scalar * quat
		result.x = self * other.x
		result.y = self * other.y
		result.z = self * other.z
		result.w = self * other.w
		return result
	elseif type(other) == "number" then
		-- quat * scalar
		result.x = self.x * other
		result.y = self.y * other
		result.z = self.z * other
		result.w = self.w * other
		return result
	elseif struct.is(complex, self) then
		-- complex * quat
		result.x = self.real * other.x - self.imag * other.y
		result.y = self.imag * other.x + self.real * other.y
		result.z = self.real * other.z + self.imag * other.w
		result.w = self.imag * other.z - self.real * other.w
		return result
	elseif struct.is(complex, other) then
		-- complex * quat
		result.x = self.x * other.real - self.y * other.imag
		result.y = self.x * other.imag + self.y * other.real
		result.z = self.z * other.real + self.w * other.imag
		result.w = self.z * other.imag - self.w * other.real
		return result
	end

	-- quat * quat
	result.x = self.x * other.x - self.y * other.y - self.z * other.z - self.w * other.w
	result.y = self.x * other.y + self.y * other.x + self.z * other.w - self.w * other.z
	result.z = self.x * other.z - self.y * other.w + self.z * other.x + self.w * other.y
	result.w = self.x * other.w + self.y * other.z - self.z * other.y + self.w * other.x
	return result
end

--- Computes the dot product of two quaternions.
---@param other hlm.quat
---@return number
function quat:dot(other)
	return self.x * other.x + self.y * other.y + self.z * other.z + self.w * other.w
end

--- Divides two quaternions or a quaternion and a scalar or complex number.
---@param self hlm.quat|number|hlm.complex
---@param other hlm.quat|number|hlm.complex
---@param result hlm.quat? result location
---@return hlm.quat
function quat:div(other, result)
	result = result or quat_t()

	if type(self) == "number" then
		-- scalar / quat
		result.x = self / other.x
		result.y = self / other.y
		result.z = self / other.z
		result.w = self / other.w
		return result
	elseif type(other) == "number" then
		-- quat / scalar
		result.x = self.x / other
		result.y = self.y / other
		result.z = self.z / other
		result.w = self.w / other
		return result
	elseif struct.is(complex, self) then
		-- complex / quat = complex * quat^-1
		local n2 = other:norm2()
		result.x = (self.real * other.x + self.imag * other.y) / n2
		result.y = (self.imag * other.x - self.real * other.y) / n2
		result.z = (self.real * other.z - self.imag * other.w) / n2
		result.w = (self.imag * other.z + self.real * other.w) / n2
		return result
	elseif struct.is(complex, other) then
		-- quat / complex
		local n2 = other:norm2()
		result.x = (self.x * other.real + self.y * other.imag) / n2
		result.y = (self.y * other.real - self.x * other.imag) / n2
		result.z = (self.z * other.real - self.w * other.imag) / n2
		result.w = (self.w * other.real + self.z * other.imag) / n2
		return result
	end

	-- quat / quat
	local n2 = other:norm2()
	result.x = (self.x * other.x + self.y * other.y + self.z * other.z + self.w * other.w) / n2
	result.y = (self.y * other.x - self.x * other.y - self.w * other.z + self.z * other.w) / n2
	result.z = (self.z * other.x + self.w * other.y - self.x * other.z - self.y * other.w) / n2
	result.w = (self.w * other.x - self.z * other.y + self.y * other.z - self.x * other.w) / n2
	return result
end

--- Negates the quaternion.
---@param result hlm.quat? result location
---@return hlm.quat
function quat:neg(result)
	result = result or quat_t()
	result.x = -self.x
	result.y = -self.y
	result.z = -self.z
	result.w = -self.w
	return result
end

--- Inverts the quaternion.
---@param result hlm.quat? result location
---@return hlm.quat
function quat:inverse(result)
	result = result or quat_t()
	local n2 = self:norm2()
	result.x = self.x / n2
	result.y = -self.y / n2
	result.z = -self.z / n2
	result.w = -self.w / n2
	return result
end

--- Converts the quaternion to a 3x3 rotation matrix.
---@param result hlm.mat3x3? result location
---@return hlm.mat3x3
function quat:rotation_matrix(result)
	result = result or mat3x3.empty()

	local xx, yy, zz, ww = self.x * self.x, self.y * self.y, self.z * self.z, self.w * self.w
	local xy, xz, xw = self.x * self.y, self.x * self.z, self.x * self.w
	local yz, yw, zw = self.y * self.z, self.y * self.w, self.z * self.w

	result.m00 = ww + xx - yy - zz
	result.m01 = 2 * (xy - zw)
	result.m02 = 2 * (xz + yw)
	result.m10 = 2 * (xy + zw)
	result.m11 = ww - xx + yy - zz
	result.m12 = 2 * (yz - xw)
	result.m20 = 2 * (xz - yw)
	result.m21 = 2 * (yz + xw)
	result.m22 = ww - xx - yy + zz
	return result
end

--- Returns the axis-angle representation of the quaternion.
---@param result hlm.vec3? axis result location
---@return hlm.vec3 axis
---@return number angle in radians
function quat:axis_angle(result)
	result = vec3.zero:dup(result)

	local angle = 2 * math.acos(self.x)
	local s = (1 - self.x * self.x) ^ 0.5
	if s < 0.0001 then
		-- If s is close to zero, direction of axis is not important
		result.x = 1
		result.y = 0
		result.z = 0
	else
		result.x = self.y / s
		result.y = self.z / s
		result.z = self.w / s
	end

	return result, angle
end

--- Checks if the quaternion is a unit quaternion.
---@return boolean
function quat:isunit()
	return scalar.iszero(self:norm2() - 1)
end

--- Checks if the quaternion is a real quaternion.
---@return boolean
function quat:isreal()
	return scalar.iszero(self.y) and scalar.iszero(self.z) and scalar.iszero(self.w)
end

--- Checks if the quaternion is a complex quaternion.
---@return boolean
function quat:iscomplex()
	return scalar.iszero(self.z) and scalar.iszero(self.w)
end

--- Checks if the quaternion is an unreal quaternion.
---@return boolean
function quat:isunreal()
	return scalar.iszero(self.x) and (scalar.isnonzero(self.y) or scalar.isnonzero(self.z) or scalar.isnonzero(self.w))
end

--- Checks if the quaternion is a zero quaternion.
---@return boolean
function quat:iszero()
	return scalar.iszero(self.x) and scalar.iszero(self.y) and scalar.iszero(self.z) and scalar.iszero(self.w)
end

--- Checks if the quaternion is a non-zero quaternion.
---@return boolean
function quat:isnonzero()
	return scalar.isnonzero(self.x) or scalar.isnonzero(self.y) or scalar.isnonzero(self.z) or scalar.isnonzero(self.w)
end

--- Checks if any component of the quaternion is NaN.
---@return boolean
function quat:isnan()
	return scalar.isnan(self.x) or scalar.isnan(self.y) or scalar.isnan(self.z) or scalar.isnan(self.w)
end

--- Checks if any component of the quaternion is Infinity.
---@return boolean
function quat:isinf()
	return scalar.isinf(self.x) or scalar.isinf(self.y) or scalar.isinf(self.z) or scalar.isinf(self.w)
end

--- Checks if all components of the quaternion are finite.
---@return boolean
function quat:isfinite()
	return scalar.isfinite(self.x) and scalar.isfinite(self.y) and scalar.isfinite(self.z) and scalar.isfinite(self.w)
end

--- Checks if two quaternions are equal.
---@param other hlm.quat
---@param epsilon number?
---@return boolean
function quat:equal(other, epsilon)
	if not struct.is(self, quat) or not struct.is(other, quat) then
		return false
	end

	return scalar.equal(self.x, other.x, epsilon)
		and scalar.equal(self.y, other.y, epsilon)
		and scalar.equal(self.z, other.z, epsilon)
		and scalar.equal(self.w, other.w, epsilon)
end

quat.__add = quat.add
quat.__sub = quat.sub
quat.__mul = quat.mul
quat.__div = quat.div
quat.__unm = quat.neg
quat.__len = quat.norm

function quat:__tostring()
	return string.format("%.4f + %.4fi + %.4fj + %.4fk", self.x, self.y, self.z, self.w)
end

quat.__eq = quat.equal

struct.finish(quat)
