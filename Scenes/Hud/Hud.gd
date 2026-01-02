extends Control

@onready var score_label: Label = $MarginContainer/HBoxContainer/ScoreLabel
@onready var high_score_label: Label = $MarginContainer/HBoxContainer/HighScoreLabel
@onready var game_over_overlay: ColorRect = $GameOverOverlay
@onready var game_over_label: Label = $GameOverOverlay/VBoxContainer/GameOverLabel


var _hsr: HighScoreResource = HighScoreResource.load_or_create()
var _current_score: int = 0

# Called when the node enters the scene tree for the first time.
func _enter_tree() -> void:
	EventBus.new_height_reached.connect(_on_new_height_reached)
	EventBus.game_over.connect(_on_game_over)

func _ready():
	high_score_label.text = "Best: %05d" % _hsr.high_score
	game_over_overlay.hide()


func _on_game_over() -> void:
	var is_high_score = _hsr.check_and_update(_current_score)
	if is_high_score:
		game_over_label.text = "New high score: %05d" % _current_score
	
	game_over_overlay.show()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_new_height_reached(height: float) -> void:
	_current_score = int(height)
	score_label.text = "%05d" % _current_score
	if _current_score > _hsr.high_score:
		high_score_label.text = "Best: %05d" % _current_score


func _unhandled_input(event: InputEvent) -> void:
	if get_tree().paused:
		if event.is_action_pressed("reload"):
			get_tree().reload_current_scene()
			pass
	
