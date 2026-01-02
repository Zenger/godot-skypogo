extends Node3D

class_name Platform

const WAIT_TIME: float = 5.0
const WAIT_TIME_VAR: float = 1.5


@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer
@onready var player_detect: Area3D = $PlayerDetect

func _ready() -> void:
	timer.wait_time = WAIT_TIME
	timer.wait_time += randf_range(-WAIT_TIME_VAR, WAIT_TIME_VAR)
	


func _on_player_detect_body_entered(body: Node3D) -> void:
	if body is Player:
			timer.start()
			player_detect.body_entered.disconnect(_on_player_detect_body_entered)
			EventBus.emit_new_platform_added(position)  
		



func _on_timer_timeout() -> void:
	animation_player.play("vanish")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "vanish":
		queue_free()
