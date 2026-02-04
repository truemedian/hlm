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

local sin, cos, atan2 = math.sin, math.cos, math.atan2
local exp, log = math.exp, math.log

---@class hlm.complex : hate.struct
---@field real number
---@field imag number
local complex, complex_t = struct.new("hlm.complex", {
	{ "real", "number" },
	{ "imag", "number" },
})

--- Constructs a new complex number.
---@param real number
---@param imag number
---@return hlm.complex
function complex.new(real, imag)
	return complex_t(real, imag)
end

--- Constructs a new complex number from polar coordinates.
---@param mag number
---@param angle number in radians
---@return hlm.complex
function complex.polar(mag, angle)
	local real = mag * cos(angle)
	local imag = mag * sin(angle)
	return complex_t(real, imag)
end

--- The complex number 0 + 0i.
---@type hlm.complex
complex.zero = complex_t(0, 0)

--- The complex number 1 + 0i.
---@type hlm.complex
complex.one = complex_t(1, 0)

--- The complex number 0 + 1i.
---@type hlm.complex
complex.i = complex_t(0, 1)

--- Duplicates the complex number.
---@param result hlm.complex? result location
---@return hlm.complex
function complex:dup(result)
	result = result or complex_t()
	result.real = self.real
	result.imag = self.imag
	return result
end

--- Returns the squared norm of the complex number.
---@return number
function complex:norm2()
	return self.real * self.real + self.imag * self.imag
end

--- Returns the L2 norm of the complex number.
---@return number
function complex:norm()
	return (self.real * self.real + self.imag * self.imag) ^ 0.5
end

--- Returns the argument (angle) of the complex number in radians.
---@return number
function complex:arg()
	return atan2(self.imag, self.real)
end

--- Adds two complex numbers or a complex number and a scalar.
---@param self hlm.complex|number
---@param other hlm.complex|number
---@param result hlm.complex? result location
---@return hlm.complex
function complex:add(other, result)
	result = result or complex_t()
	if type(self) == "number" then
		-- scalar + complex
		result.real = self + other.real
		result.imag = other.imag
		return result
	elseif type(other) == "number" then
		-- complex + scalar
		result.real = other + self.real
		result.imag = self.imag
		return result
	end

	-- complex + complex
	result.real = self.real + other.real
	result.imag = self.imag + other.imag
	return result
end

--- Subtracts two complex numbers or a complex number and a scalar.
---@param self hlm.complex|number
---@param other hlm.complex|number
---@param result hlm.complex? result location
---@return hlm.complex
function complex:sub(other, result)
	result = result or complex_t()
	if type(self) == "number" then
		-- scalar - complex
		result.real = self - other.real
		result.imag = -other.imag
		return result
	elseif type(other) == "number" then
		-- complex - scalar
		result.real = self.real - other
		result.imag = self.imag
		return result
	end

	-- complex - complex
	result.real = self.real - other.real
	result.imag = self.imag - other.imag
	return result
end

--- Multiplies two complex numbers or a complex number and a scalar.
---@param self hlm.complex|number
---@param other hlm.complex|number
---@param result hlm.complex? result location
---@return hlm.complex
function complex:mul(other, result)
	result = result or complex_t()
	if type(self) == "number" then
		-- scalar * complex
		result.real = self * other.real
		result.imag = self * other.imag
		return result
	elseif type(other) == "number" then
		-- complex * scalar
		result.real = other * self.real
		result.imag = other * self.imag
		return result
	end

	-- complex * complex
	result.real = self.real * other.real - self.imag * other.imag
	result.imag = self.real * other.imag + self.imag * other.real
	return result
end

--- Divides two complex numbers or a complex number and a scalar.
---@param self hlm.complex|number
---@param other hlm.complex|number
---@param result hlm.complex? result location
---@return hlm.complex
function complex:div(other, result)
	result = result or complex_t()
	if type(self) == "number" then
		-- scalar / complex
		result.real = (self * other.real) / (other.real * other.real + other.imag * other.imag)
		result.imag = (-self * other.imag) / (other.real * other.real + other.imag * other.imag)
		return result
	elseif type(other) == "number" then
		-- complex / scalar
		result.real = self.real / other
		result.imag = self.imag / other
		return result
	end

	-- complex / complex
	result.real = (self.real * other.real + self.imag * other.imag)
		/ (other.real * other.real + other.imag * other.imag)
	result.imag = (self.imag * other.real - self.real * other.imag)
		/ (other.real * other.real + other.imag * other.imag)
	return result
end

--- Negates the complex number.
---@param result hlm.complex? result location
---@return hlm.complex
function complex:neg(result)
	result = result or complex_t()
	result.real = -self.real
	result.imag = -self.imag
	return result
end

--- Conjugates the complex number.
---@param result hlm.complex? result location
---@return hlm.complex
function complex:conj(result)
	result = result or complex_t()
	result.real = self.real
	result.imag = -self.imag
	return result
end

--- Computes the exponential of a complex number or a scalar.
---@param z hlm.complex|number
---@param result hlm.complex? result location
---@return hlm.complex
function complex.exp(z, result)
	result = result or complex_t()
	if type(z) == "number" then
		local r = exp(z)
		result.real = r
		result.imag = 0
		return result
	end

	local r = exp(z.real)
	result.real = r * cos(z.imag)
	result.imag = r * sin(z.imag)
	return result
end

--- Computes the natural logarithm of a complex number or a scalar.
---@param z hlm.complex|number
---@param result hlm.complex? result location
---@return hlm.complex
function complex.log(z, result)
	result = result or complex_t()
	if type(z) == "number" then
		result.real = log(z)
		result.imag = 0
		return result
	end

	result.real = 0.5 * log(z.real * z.real + z.imag * z.imag)
	result.imag = atan2(z.imag, z.real)
	return result
end

--- Computes the power of a complex number or a scalar.
---@param x hlm.complex|number
---@param y hlm.complex|number
---@param result hlm.complex? result location
---@return hlm.complex
function complex.pow(x, y, result)
	result = result or complex_t()
	return complex.exp(y * complex.log(x), result)
end

--- Computes the square root of a complex number or a scalar.
---@param z hlm.complex|number
---@param result hlm.complex? result location
---@return hlm.complex
function complex.sqrt(z, result)
	result = result or complex_t()
	if type(z) == "number" then
		if z >= 0 then
			result.real = z ^ 0.5
			result.imag = 0
			return result
		end

		result.real = 0
		result.imag = (-z) ^ 0.5
		return result
	end

	local mag = (z.real * z.real + z.imag * z.imag) ^ 0.5
	local angle = atan2(z.imag, z.real) / 2
	result.real = mag ^ 0.5 * cos(angle)
	result.imag = mag ^ 0.5 * sin(angle)
	return result
end

--- Checks if the complex number is zero.
---@return boolean
function complex:iszero()
	return scalar.iszero(self.real) and scalar.iszero(self.imag)
end

--- Checks if the complex number is non-zero.
---@return boolean
function complex:isnonzero()
	return scalar.isnonzero(self.real) or scalar.isnonzero(self.imag)
end

--- Checks if any component of the complex number is NaN.
---@return boolean
function complex:isnan()
	return scalar.isnan(self.real) or scalar.isnan(self.imag)
end

--- Checks if any component of the complex number is Infinity.
---@return boolean
function complex:isinf()
	return scalar.isinf(self.real) or scalar.isinf(self.imag)
end

--- Checks if all components of the complex number are finite.
---@return boolean
function complex:isfinite()
	return scalar.isfinite(self.real) and scalar.isfinite(self.imag)
end

--- Checks if two complex numbers are equal.
---@param self hlm.complex|number
---@param other hlm.complex|number
---@param epsilon number?
---@return boolean
function complex:equal(other, epsilon)
	if type(self) == "number" then
		return scalar.equal(self, other.real, epsilon) and scalar.equal(0, other.imag, epsilon)
	elseif type(other) == "number" then
		return scalar.equal(self.real, other, epsilon) and scalar.equal(self.imag, 0, epsilon)
	end

	return scalar.equal(self.real, other.real, epsilon) and scalar.equal(self.imag, other.imag, epsilon)
end

complex.__add = complex.add
complex.__sub = complex.sub
complex.__mul = complex.mul
complex.__div = complex.div
complex.__unm = complex.neg

function complex:__tostring()
	return string.format("%.4f + %.4fi", self.real, self.imag)
end

complex.__eq = complex.equal

return struct.finish(complex)
