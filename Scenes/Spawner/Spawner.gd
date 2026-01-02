extends Node

var platform_scenes: Array[PackedScene] = [
	preload("res://Scenes/Platform/PlatformA.tscn"),
	preload("res://Scenes/Platform/PlatformB.tscn"),
	preload("res://Scenes/Platform/PlatformC.tscn"),
	preload("res://Scenes/Platform/PlatformD.tscn"),
	preload("res://Scenes/Platform/PlatformE.tscn"),
]

# max distance from origin we can spawn a new platform
const OFFSET_UP: Vector2 = Vector2(2.5, 4.5)
const OFFSET_SIDE: Vector2 = Vector2(1.5, 3.5)

# first platform loaded initially hardcoded
@onready var platform_a: Platform = $PlatformA


func _ready() -> void:
	EventBus.emit_spawner_loaded(platform_a.position.y)

func _enter_tree() -> void:
	EventBus.new_platform_added.connect(_on_new_platform_added)

func _on_new_platform_added(pos: Vector3) -> void:
	spawn_platform(pos)

func get_random_offset(offset_range: Vector2) -> float:
	if randf() < 0.5:
		return randf_range( -offset_range.y, -offset_range.x )
	return randf_range( offset_range.x, -offset_range.y )

	
func spawn_platform(old_plat_pos: Vector3) -> void:
	var new: Platform = (platform_scenes.pick_random() as PackedScene).instantiate()
	
	var y_pos: float = randf_range(OFFSET_UP.x, OFFSET_UP.y)
	var x_pos: float = get_random_offset(OFFSET_SIDE)
	var z_pos: float = get_random_offset(OFFSET_SIDE)
	
	new.position = old_plat_pos + Vector3(x_pos,y_pos,z_pos)
	add_child(new)
