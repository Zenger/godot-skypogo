extends Camera3D

var base_position: Vector3
@export var buffer: Vector3 = Vector3(0,8,8)
@export var smooth_speed: float = 2.0

func _enter_tree() -> void:
	EventBus.new_platform_added.connect(_on_new_platform_added)
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void: 
	base_position = position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = position.lerp(base_position, smooth_speed * delta)
	
func _on_new_platform_added(pos: Vector3) -> void:
	base_position = pos + buffer
