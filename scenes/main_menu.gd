extends Control

var ui_scene = preload("res://earnings_UI.tscn")
# Called when the node enters the scene tree for the first time.
func _process(delta: float) -> void:
	$CurrentBid2.text = "CURRENT KROMERS:" + str(int(Globals.moneyOwned))

func _ready() -> void:
	
	pass # Replace with function body.


func _on_button_pressed() -> void:
	var target_value = Globals.moneyOwned - 50
	
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(Globals, "moneyOwned", target_value, 1.5).from(Globals.moneyOwned)
	await tween.finished 
	await get_tree().create_timer(1.0).timeout
	
	$"../AnimationPlayer".active = true
	$"../AnimationPlayer".play("fly_in")
	
	$".".hide()
	pass # Replace with function body.
	

func _on_button_2_pressed() -> void:
	#var ui = ui_scene.instantiate()
	get_tree().change_scene_to_packed(ui_scene)
	pass # Replace with function body.
