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

local min, max, abs = math.min, math.max, math.abs

local scalar = {}

local inf = math.huge

scalar.epsilon = 1e-6
scalar.pi = math.pi
scalar.tau = math.pi * 2
scalar.inf = inf
scalar.nan = 0 / 0

--- Clamps a number between a minimum and maximum value.
---@param v number
---@param n number minimum
---@param m number maximum
---@return number
function scalar.clamp(v, n, m)
	return max(n, min(m, v))
end

--- Checks if a number is zero.
---@param x number
---@return boolean
function scalar.iszero(x)
	return x == 0
end

--- Checks if a number is non-zero.
---@param x number
---@return boolean
function scalar.isnonzero(x)
	return x ~= 0
end

--- Checks if a number is nan.
---@param x number
---@return boolean
function scalar.isnan(x)
	return x ~= x
end

--- Checks if a number is infinite.
---@param x number
---@return boolean
function scalar.isinf(x)
	return x == inf or x == -inf
end

--- Checks if a number is finite (not NaN or Infinity).
---@param x number
---@return boolean
function scalar.isfinite(x)
	return x ~= inf and x ~= -inf and x == x
end

--- Checks if two numbers are equal within an epsilon.
---@param x number
---@param y number
---@param epsilon number? default=0
---@return boolean
function scalar.equal(x, y, epsilon)
	epsilon = epsilon or 0
	return abs(x - y) <= epsilon
end

return scalar
