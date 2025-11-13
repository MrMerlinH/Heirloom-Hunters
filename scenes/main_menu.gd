extends Control

var ui_scene = preload("res://earnings_UI.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_button_pressed() -> void:
	$"../AnimationPlayer".active = true
	$"../AnimationPlayer".play("fly_in")
	
	$".".hide()
	pass # Replace with function body.
	


func _on_button_2_pressed() -> void:
	#var ui = ui_scene.instantiate()
	get_tree().change_scene_to_packed(ui_scene)
	pass # Replace with function body.
