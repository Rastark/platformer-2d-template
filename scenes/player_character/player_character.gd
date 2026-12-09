class_name PlayerCharacter
extends CharacterBody2D

signal died()

# Asset import
const JUMP_SFX = preload("res://assets/audio/player_character_sfx/sfx_jump.ogg")

## Base speed (px/s) of the character
const SPEED = 300.0
## Jump speed (px/s) of the character
const JUMP_VELOCITY = -680.0

## Physics collision shape
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
## Player character's sprite with baked-in animation logic
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
# SFX player
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


# Physics logic - runs every physics frame
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed(&"jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
		# Play JUMP SFX
		audio_stream_player.stream = JUMP_SFX
		audio_stream_player.play()
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis(&"move_left", &"move_right")
	if direction:
		velocity.x = direction * SPEED
		animated_sprite_2d.play("walk")
		
		# Turns the character towards the move direction
		if direction < 0:
			animated_sprite_2d.flip_h = true
		else:
			animated_sprite_2d.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		animated_sprite_2d.play("idle")

	# Necessary to activate movement and collision calculations. Remove it or comment is out to stop them.
	move_and_slide()


## Handles reactions to damage.
func take_damage() -> void:
	die()


## Executes death cleanup operations.
func die() -> void:
	velocity = Vector2.ZERO
	died.emit()

