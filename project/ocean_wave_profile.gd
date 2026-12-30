class_name OceanWaveProfile
extends Resource

# Defines the size of the simulation texture (e.g., 256x256, 512x512).
# Higher values provide more detail but increase compute load.
enum TextureResolution {
	RES_64 = 64,
	RES_128 = 128,
	RES_256 = 256,
	RES_512 = 512,
	RES_1024 = 1024,
	RES_2048 = 2048
}

# ==========================================
# [1. Simulation Settings]
# ==========================================

## The resolution (N) of the square FFT grid.
@export var resolution: TextureResolution = TextureResolution.RES_256:
	set(value):
		resolution = value
		emit_signal("changed") # Notify the driver that simulation needs restart

## The spatial size of the ocean patch in meters (L).
## This controls how frequently the texture tiles.
@export var patch_size: float = 100.0:
	set(value):
		patch_size = max(1.0, value)
		emit_signal("changed")

## The time multiplier (controls wave speed).
@export var time_scale: float = 1.0:
	set(value):
		time_scale = max(0.0, value)
		emit_signal("changed")

# ==========================================
# [2. Wave Spectrum Parameters]
# ==========================================

## The direction the wind is blowing.
@export var wind_direction: Vector2 = Vector2(1.0, 0.0):
	set(value):
		wind_direction = value.normalized()
		emit_signal("changed")

## The wind speed in m/s. Directly affects maximum wave height.
@export var wind_speed: float = 15.0:
	set(value):
		wind_speed = max(0.1, value)
		emit_signal("changed")

## Philips Spectrum constant (controls global wave amplitude).
@export var phillips_A: float = 0.0005:
	set(value):
		phillips_A = max(0.0, value)
		emit_signal("changed")

## Suppresses waves smaller than this value (small L^2 term in Philips).
@export var smallest_wave_suppression: float = 0.01:
	set(value):
		smallest_wave_suppression = max(0.0001, value)
		emit_signal("changed")

## Damping coefficient to suppress waves moving *against* the wind.
@export var directional_damping: float = 0.5:
	set(value):
		directional_damping = clamp(value, 0.0, 1.0)
		emit_signal("changed")
