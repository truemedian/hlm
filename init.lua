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

local class = require("hlm.class")
local struct = require("hlm.struct")

local cos, sin = math.cos, math.sin

local complex = require("hlm.complex")
local quat = require("hlm.quat")
local mat4x4 = require("hlm.mat4x4")
local mat3x3 = require("hlm.mat3x3")
local mat2x2 = require("hlm.mat2x2")
local vec4 = require("hlm.vec4")
local vec3 = require("hlm.vec3")
local vec2 = require("hlm.vec2")

local hlm = {
	class = class,
	struct = struct,
	complex = complex,
	quat = quat,
	vec2 = vec2,
	vec3 = vec3,
	vec4 = vec4,
	mat2x2 = mat2x2,
	mat3x3 = mat3x3,
	mat4x4 = mat4x4,
}

--- Translates the matrix in place.
---@param m hlm.mat4x4 The matrix to translate.
---@param x number The x component of the translation vector.
---@param y number The y component of the translation vector.
---@param z number The z component of the translation vector.
---@overload fun(m: hlm.mat4x4, v: hlm.vec3): hlm.mat4x4
---@return hlm.mat4x4
function hlm.translate(m, x, y, z)
	if struct.is(vec3, x) then
		z = x.z
		y = x.y
		x = x.x
	end

	m.m03 = m.m00 * x + m.m01 * y + m.m02 * z + m.m03
	m.m13 = m.m10 * x + m.m11 * y + m.m12 * z + m.m13
	m.m23 = m.m20 * x + m.m21 * y + m.m22 * z + m.m23
	m.m33 = m.m30 * x + m.m31 * y + m.m32 * z + m.m33
	return m
end

--- Creates a translation transformation.
---@param x number The x component of the translation vector.
---@param y number The y component of the translation vector.
---@param z number The z component of the translation vector.
---@param result hlm.mat4x4? result location.
---@overload fun(v: hlm.vec3, result?: hlm.mat4x4): hlm.mat4x4
---@return hlm.mat4x4
function hlm.translation(x, y, z, result)
	if struct.is(vec3, x) then
		z = x.z
		y = x.y
		x = x.x
	end

	result = mat4x4.identity:dup(result)
	result.m03 = x
	result.m13 = y
	result.m23 = z
	return result
end

--- Creates a rotation transformation around the X axis.
---@param angle number The rotation angle in radians.
---@param result hlm.mat4x4? result location.
---@return hlm.mat4x4
function hlm.rotationX(angle, result)
	local c = cos(angle)
	local s = sin(angle)

	result = mat4x4.identity:dup(result)
	result.m11 = c
	result.m12 = -s
	result.m21 = s
	result.m22 = c
	return result
end

--- Creates a rotation transformation around the Y axis.
---@param angle number The rotation angle in radians.
---@param result hlm.mat4x4? result location.
---@return hlm.mat4x4
function hlm.rotationY(angle, result)
	local c = cos(angle)
	local s = sin(angle)

	result = mat4x4.identity:dup(result)
	result.m00 = c
	result.m02 = s
	result.m20 = -s
	result.m22 = c
	return result
end

--- Creates a rotation transformation around the Z axis.
---@param angle number The rotation angle in radians.
---@param result hlm.mat4x4? result location.
---@return hlm.mat4x4
function hlm.rotationZ(angle, result)
	local c = cos(angle)
	local s = sin(angle)

	result = mat4x4.identity:dup(result)
	result.m00 = c
	result.m01 = -s
	result.m10 = s
	result.m11 = c
	return result
end

--- Creates a rotation transformation from a 3x3 rotation matrix.
---@param m hlm.mat3x3
---@param result hlm.mat4x4? result location.
---@return hlm.mat4x4
function hlm.rotation(m, result)
	result = mat4x4.identity:dup(result)
	result.m00 = m.m00
	result.m01 = m.m01
	result.m02 = m.m02
	result.m10 = m.m10
	result.m11 = m.m11
	result.m12 = m.m12
	result.m20 = m.m20
	result.m21 = m.m21
	result.m22 = m.m22
	return result
end

--- Creates a frustum projection matrix.
---@param left number The left plane.
---@param right number The right plane.
---@param bottom number The bottom plane.
---@param top number The top plane.
---@param near number The near plane.
---@param far number The far plane.
---@param result hlm.mat4x4? result location.
---@return hlm.mat4x4
function hlm.frustum(left, right, bottom, top, near, far, result)
	result = mat4x4.zero:dup(result)

	local rl = right - left
	local tb = top - bottom
	local fn = far - near

	result.m00 = 2 * near / rl
	result.m02 = (right + left) / rl
	result.m11 = 2 * near / tb
	result.m12 = (top + bottom) / tb
	result.m22 = -(far + near) / fn
	result.m23 = -2 * far * near / fn
	result.m32 = -1
	return result
end

--- Creates an orthographic projection matrix.
---@param left number The left plane.
---@param right number The right plane.
---@param bottom number The bottom plane.
---@param top number The top plane.
---@param near number The near plane.
---@param far number The far plane.
---@param result hlm.mat4x4? result location.
---@return hlm.mat4x4
function hlm.ortho(left, right, bottom, top, near, far, result)
	result = mat4x4.zero:dup(result)

	local rl = right - left
	local tb = top - bottom
	local fn = far - near

	result.m00 = 2 / rl
	result.m11 = 2 / tb
	result.m22 = -2 / fn
	result.m03 = -(right + left) / rl
	result.m13 = -(top + bottom) / tb
	result.m23 = -(far + near) / fn
	result.m33 = 1
	return result
end

--- Creates an orthographic projection matrix.
---@param fovy number The field of view in the y direction, in radians.
---@param aspect number The aspect ratio of the viewport.
---@param near number The near plane.
---@param far number The far plane.
---@param result hlm.mat4x4? result location.
---@return hlm.mat4x4
function hlm.perspective(fovy, aspect, near, far, result)
	result = mat4x4.zero:dup(result)

	local f = 1 / math.tan(fovy / 2)
	local fn = far - near

	result.m00 = f / aspect
	result.m11 = f
	result.m22 = -(far + near) / fn
	result.m23 = -2 * far * near / fn
	result.m32 = -1
	return result
end

--- Creates a lookAt view matrix.
---@param eye hlm.vec3 The position of the camera.
---@param target hlm.vec3 The target point the camera is looking at.
---@param up hlm.vec3 The up direction.
---@param result hlm.mat4x4? result location.
---@return hlm.mat4x4
function hlm.lookat(eye, target, up, result)
	local f = (target - eye):normalize()
	local s = f:cross(up):normalize()
	local u = s:cross(f)

	result = mat4x4.identity:dup(result)
	result.m00 = s.x
	result.m01 = s.y
	result.m02 = s.z
	result.m10 = u.x
	result.m11 = u.y
	result.m12 = u.z
	result.m20 = -f.x
	result.m21 = -f.y
	result.m22 = -f.z

	hlm.translate(result, -eye.x, -eye.y, -eye.z)
	return result
end

return hlm
