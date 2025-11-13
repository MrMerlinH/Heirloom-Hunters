extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_button_pressed() -> void:
	$"../AnimationPlayer".active = true
	$"../AnimationPlayer".play("fly_in")
	
	$".".hide()
	pass # Replace with function body.
	
