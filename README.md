
# HLM

A linear mathematics library for Lua, designed for high performance and ease of use in 3D graphics applications.

## Dependencies

1. A LuaJIT-compatible `ffi` module.

## Included

### `hlm`: Main Module

The main module that provides access to all other submodules and a few utility functions.

- `hlm.complex`: Complex numbers.
- `hlm.quat`: Quaternions.
- `hlm.vec2`: 2D vectors.
- `hlm.vec3`: 3D vectors.
- `hlm.vec4`: 4D vectors.
- `hlm.mat2x2`: 2x2 matrices.
- `hlm.mat3x3`: 3x3 matrices.
- `hlm.mat4x4`: 4x4 matrices.
- `hlm.class`: Basic class system.
- `hlm.struct`: Class system using FFI structs.

As well as some utility functions:

- `translate(m, x, y, z[, result])`: Translates a 4x4 matrix in place.
- `translation(x, y, z[, result])`: Creates a translation transformation matrix.
- `rotationX(angle[, result])`: Creates a rotation transformation matrix around the X axis.
- `rotationY(angle[, result])`: Creates a rotation transformation matrix around the Y axis.
- `rotationZ(angle[, result])`: Creates a rotation transformation matrix around the Z axis.
- `rotation(m[, result])`: Creates a rotation transformation matrix from a 3x3 rotation matrix.
- `frustum(left, right, bottom, top, near, far[, result])`: Creates a frustum projection matrix.
- `ortho(left, right, bottom, top, near, far[, result])`: Creates an orthographic projection matrix.
- `perspective(fov_y, aspect, near, far[, result])`: Creates a perspective projection matrix.
- `lookat(eye, center, up[, result])`: Creates a transformation matrix that looks from eye to center with the given up direction.

### Complex Numbers

#### `hlm.complex`: Complex Numbers

There are a few static fields:

- `zero`: The complex number 0 + 0i.
- `one`: The complex number 1 + 0i.
- `i`: The complex number 0 + 1i.

There are several functions:

- `new(real, imag)`: Create a new complex number.
- `polar(r, theta)`: Create a new complex number from polar coordinates.
- `dup(z[, r])`: Duplicate a complex number.
- `norm(z)`: The L2 norm of a complex number.
- `norm2(z)`: The squared L2 norm of a complex number.
- `arg(z)`: The argument (angle) of a complex number.
- `add(a, b[, r])`: Addition of two complex numbers.
- `sub(a, b[, r])`: Subtraction of two complex numbers.
- `mul(a, b[, r])`: Multiplication of two complex numbers.
- `div(a, b[, r])`: Division of two complex numbers.
- `conj(a[, r])`: The complex conjugate of a complex number.
- `neg(a[, r])`: Negation of a complex number.
- `exp(a[, r])`: The complex exponential of a complex number.
- `log(a[, r])`: The complex natural logarithm of a complex number.
- `pow(a, b[, r])`: Raise a complex number to the power of another complex number.
- `sqrt(a[, r])`: The complex square root of a complex number.
- `iszero()`: Check if the complex number is zero.
- `isnonzero()`: Check if the complex number is non-zero.
- `isnan()`: Check if either component of the complex number is NaN.
- `isinf()`: Check if either component of the complex number is infinite.
- `isfinite()`: Check if both components of the complex number are finite.
- `equal(a, b[, eps])`: Check if two complex numbers are equal within an optional epsilon tolerance.

And support the following operations:

- `+`: Addition.
- `-`: Subtraction.
- `*`: Multiplication.
- `/`: Division.
- `-`: Negation.
- `==`: Exact equality.
- `tostring`: String representation.

#### `hlm.quat`: Quaternions

There are a few static fields:

- `zero`: The complex number 0 + 0i + 0j + 0k.
- `one`: The complex number 1 + 0i + 0j + 0k.
- `i`: The complex number 0 + 1i + 0j + 0k.
- `j`: The complex number 0 + 0i + 1j + 0k.
- `k`: The complex number 0 + 0i + 0j + 1k.

There are several functions:

- `new(w, x, y, z)`: Create a new quaternion.
- `from_complex(c1, c2[, r])`: Create a quaternion from two complex numbers.
- `from_axis_angle(axis, angle[, r])`: Create a quaternion from an axis and angle in radians.
- `from_euler_angles(roll, pitch, yaw[, r])`: Create a quaternion from Euler angles in radians.
- `from_rotation_matrix(mat[, r])`: Create a quaternion from a rotation matrix.
- `dup(a[, r])`: Duplicate a quaternion.
- `c1(a)`: Get the first complex component of a quaternion.
- `c2(a)`: Get the second complex component of a quaternion.
- `real(a)`: Get the real (scalar) part of a quaternion.
- `imag(a)`: Get the imaginary part of a quaternion.
- `norm(a)`: The L2 norm of a quaternion.
- `norm2(a)`: The squared L2 norm of a quaternion.
- `unreal_norm(a)`: The L2 norm of the imaginary part of a quaternion.
- `unreal_norm2(a)`: The squared L2 norm of the imaginary part of a quaternion.
- `add(a, b[, r])`: Addition of two quaternions.
- `sub(a, b[, r])`: Subtraction of two quaternions.
- `mul(a, b[, r])`: Multiplication of two quaternions.
- `dot(a, b)`: Dot product of two quaternions.
- `div(a, b[, r])`: Division of two quaternions.
- `conj(a[, r])`: The quaternion conjugate of a quaternion.
- `neg(a[, r])`: Negation of a quaternion.
- `normalize(a[, r])`: Normalize a quaternion to unit length.
- `normalize_real(a[, r])`: Normalize the imaginary part of a quaternion, adjusting the real part accordingly.
- `inverse(a[, r])`: Inverse of a quaternion.
- `rotation_matrix(a[, r])`: Convert a quaternion to a rotation matrix.
- `axis_angle(a[, r])`: Get the axis and angle of rotation represented by the quaternion.
- `isunit(a)`: Check if a quaternion is a unit quaternion.
- `isreal(a)`: Check if a quaternion is a real quaternion.
- `iscomplex(a)`: Check if a quaternion is a complex quaternion.
- `isunreal(a)`: Check if a quaternion is a pure imaginary quaternion.
- `iszero()`: Check if the quaternion is zero.
- `isnonzero()`: Check if the quaternion is non-zero.
- `isnan()`: Check if any component of the quaternion is NaN.
- `isinf()`: Check if any component of the quaternion is infinite.
- `isfinite()`: Check if all components of the quaternion are finite.
- `equal(a, b[, eps])`: Check if two quaternions are equal within an optional epsilon tolerance.

And support the following operations:

- `+`: Addition.
- `-`: Subtraction.
- `*`: Multiplication.
- `/`: Division.
- `-`: Negation.
- `==`: Exact equality.
- `tostring`: String representation.

### Vectors

All vector types have the following static fields:

- `dim`: The number of components in the vector (e.g., 2 for vec2, 3 for vec3).
- `zero`: The zero vector of the corresponding dimension.
- `one`: The vector with all components set to one.
- `i`: The unit vector along the x-axis (for vec2, vec3, vec4).
- `j`: The unit vector along the y-axis (for vec2, vec3, vec4).
- `k`: The unit vector along the z-axis (for vec3, vec4).
- `l`: The unit vector along the w-axis (for vec4).

All vector types support the following functions:

- `new(...)`: Create a new vector.
- `min(a, b[, r])`: Element-wise minimum of two vectors.
- `max(a, b[, r])`: Element-wise maximum of two vectors.
- `clamp(v, min, max[, r])`: Clamp vector components between min and max.
- `dup(a[, r])`: Duplicate a vector.
- `norm(a)`: The L2 norm of a vector (commonly referred to as magnitude or length).
- `norm2(a)`: The squared L2 norm of a vector.
- `add(a, b[, r])`: Element-wise addition of two vectors.
- `sub(a, b[, r])`: Element-wise subtraction of two vectors.
- `mul(a, b[, r])`: Scalar multiplication of a vector.
- `dot(a, b)`: Dot product of two vectors.
- `hadamard(a, b[, r])`: Element-wise multiplication of two vectors.
- `div(a, b[, r])`: Scalar division of a vector.
- `neg(a[, r])`: Negation of a vector.
- `normalize(a[, r])`: Normalize a vector to unit length.
- `distance(a, b)`: Euclidean distance between two vectors.
- `distance2(a, b)`: Squared Euclidean distance between two vectors.
- `project(onto[, r])`: Project the vector onto another vector.
- `reflect(I, N[, r])`: Reflect vector I around normal N.
- `refract(I, N, eta[, r])`: Refract vector I through normal N with ratio eta.
- `lerp(a, b, t[, r])`: Linear interpolation between vectors a and b by t.
- `slerp(a, b, t[, r])`: Spherical linear interpolation between vectors a and b by t.
- `unpack()`: Unpack vector components.
- `iszero()`: Check if the vector is a zero vector.
- `isnonzero()`: Check if the vector is a non-zero vector.
- `isnan()`: Check if any component of the vector is NaN.
- `isinf()`: Check if any component of the vector is infinite.
- `isfinite()`: Check if all components of the vector are finite.
- `equal(a, b[, eps])`: Check if two vectors are equal within an optional epsilon tolerance.

And support the following operations:

- `+`: Element-wise addition.
- `-`: Element-wise subtraction.
- `*`: Scalar multiplication.
- `/`: Scalar division.
- `-`: Negation.
- `==`: Exact equality.
- `tostring`: String representation.

Vector fields are named `x`, `y`, `z`, and `w` as applicable.

#### `hlm.vec2`: 2D Vectors

Additionally supports:

- `from_angle(angle[, radius])`: Create a vector from an angle in radians and optional radius.
- `angle(a)`: Get the angle of the vector from the positive x-axis in radians.
- `cross(a, b)`: Compute the scalar cross product of two vectors.
- `angle_between(a, b)`: Compute the angle between two vectors in radians.
- `rotate_around(center, angle[, r])`: Rotate the vector around a center point by an angle in radians.
- `perp([r])`: Get a perpendicular vector.

#### `hlm.vec3`: 3D Vectors

Additionally supports:

- `from_spherical(theta, phi[, radius])`: Create a vector from spherical coordinates.
- `from_cylindrical(theta, z[, radius])`: Create a vector from cylindrical coordinates.
- `theta(a)`: Get the angle of the vector from the positive z-axis in radians.
- `phi(a)`: Get the azimuthal angle of the vector in radians.
- `cross(a, b[, r])`: Compute the vector cross product of two vectors.
- `angle_between(a, b)`: Compute the angle between two vectors in radians.
- `rotate_around(axis, angle[, r])`: Rotate the vector around an axis by an angle in radians.

#### `hlm.vec4`: 4D Vectors

Additionally supports:

- `homogeneous(v[, w])`: Create a 4D vector from a 3D vector and optional w component.
- `dehomogenize([r])`: Convert a 4D vector to a 3D vector by dividing by the w component.

### Matrices

All matrix types have the following static fields:

- `dim`: The number of rows and columns (e.g., 2 for 2x2, 3 for 3x3).
- `zero`: The zero matrix of the corresponding size.
- `identity`: The identity matrix of the corresponding size.

All matrix types support the following functions:

- `new(...)`: Create a new matrix.
- `empty()`: Create an uninitialized matrix.
- `dup(a[, r])`: Duplicate a matrix.
- `trace(a)`: Compute the trace of a matrix.
- `det(a)`: Compute the determinant of a matrix.
- `add(a, b[, r])`: Element-wise addition of two matrices.
- `sub(a, b[, r])`: Element-wise subtraction of two matrices.
- `mul(a, b[, r])`: Matrix-matrix, matrix-vector, or scalar multiplication.
- `div(a, b[, r])`: Scalar division of a matrix.
- `neg(a[, r])`: Negation of a matrix.
- `transpose(a[, r])`: Transpose of a matrix.
- `inverse(a[, r])`: Inverse of a matrix.
- `row(a, i[, r])`: Get the i-th row of a matrix.
- `col(a, j[, r])`: Get the j-th column of a matrix.
- `unpack()`: Unpack vector components.
- `iszero()`: Check if all elements of the matrix are zero.
- `isnonzero()`: Check if any element of the matrix is non-zero.
- `isnan()`: Check if any element of the matrix is NaN.
- `isinf()`: Check if any element of the matrix is infinite.
- `isfinite()`: Check if all elements of the matrix are finite.
- `equal(a, b[, eps])`: Check if two matrices are equal within an optional epsilon tolerance.

And support the following operations:

- `+`: Element-wise addition.
- `-`: Element-wise subtraction.
- `*`: Matrix-matrix, matrix-vector, or scalar multiplication.
- `/`: Scalar division.
- `-`: Negation.
- `==`: Exact equality.
- `tostring`: String representation.

Matrix fields are named `mXY`, where X is the row index and Y is the column index, both starting from 0.

#### `hlm.mat2x2`: 2x2 Matrices

No additional functions.

#### `hlm.mat3x3`: 3x3 Matrices

No additional functions.

#### `hlm.mat4x4`: 4x4 Matrices

No additional functions.

### Auxiliary

#### `hlm.class`: Classes

Provides a basic class system.

- `new(name[, parent])`: Create a new class with an optional parent class.
- `is_subclass(class, parent)`: Check if a class is a subclass of another class.
- `is(class, obj)`: Check if an object is an instance of a class or its subclasses.
- `finish(class)`: Finalize a class definition. This should be returned at the end of a class definition.

#### `hlm.struct`: Classes using FFI structs

Extends `hlm.class` to support classes backed by FFI structs for better performance.

- `new(name, fields[, parent])`: Create a new struct-backed class with an optional parent class.
  - `fields` is an array of `{ name, type }` tables defining the struct fields.
- `is(class, obj)`: Check if an object is an instance of a class.
- Other functions are inherited from `hlm.class`.

Note: Struct-backed classes must use the `hlm.struct.is` function for type checking due to how FFI structs work.

## License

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
