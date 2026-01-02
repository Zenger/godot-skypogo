extends CharacterBody3D

class_name Player

const GRAVITY: float = 62.0
const JUMP_FORCE: float = 30.0
const ROTATION_SPEED: float = 4.0
const MOVE_SPEED: float = 3.5
const LAND_BUFFER: float = 1.0
const FALL_OFF_THRESHOLD: float = -40

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var land_effect: AudioStreamPlayer3D = $LandEffect
@onready var long_fall: AudioStreamPlayer3D = $LongFall

var _last_landed: float = 0.0
var _start_height: float = 0.00
var _best_height: float = 0.00



func _enter_tree() -> void:
	EventBus.spawner_loaded.connect(_on_spawner_loaded)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_start_height = position.y
	await get_tree().process_frame
	EventBus.emit_new_height_reached(_best_height)
 

func _physics_process(delta: float) -> void:
	handle_rotation(delta)
	handle_gravity(delta)
	handle_movement()
	move_and_slide()
	handle_animation()
	handle_sound_effects()
	update_best_height()



func handle_rotation(delta: float) -> void:
	if Input.is_action_pressed("move_left"):
		rotate_y(ROTATION_SPEED * delta)
	if Input.is_action_pressed("move_right"):
		rotate_y(-ROTATION_SPEED * delta)
		
	
func handle_movement() -> void:
	var direction: Vector3 = Vector3.ZERO
	
	if Input.is_action_pressed("move_up"):
		direction = transform.basis.z
		
	velocity.x = direction.x * MOVE_SPEED
	velocity.z = direction.z * MOVE_SPEED


func handle_gravity(delta: float) -> void:
	if is_on_floor():
		velocity.y = JUMP_FORCE

		
	else:
		velocity.y -= GRAVITY * delta
	pass
	
	
func handle_animation() -> void:	
	if velocity.y > 0:
		animation_player.play("jump")
	else:
		animation_player.play("fall")
		
		
func handle_sound_effects() -> void:
	if is_on_floor():
		if position.y > _last_landed:
			land_effect.volume_db = -18
			land_effect.play()
			_last_landed = position.y + LAND_BUFFER
			
	if velocity.y < FALL_OFF_THRESHOLD and !long_fall.playing:
			long_fall.volume_db = -15
			long_fall.play()
	
func _on_spawner_loaded(y: float) -> void:
	_last_landed = y - LAND_BUFFER * 2
		
		
func update_best_height() -> void:
	if position.y - _start_height > _best_height:
		_best_height = position.y + _start_height
		EventBus.emit_new_height_reached(_best_height)
