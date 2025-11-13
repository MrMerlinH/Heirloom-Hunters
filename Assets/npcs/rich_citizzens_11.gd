extends Node3D

func _ready():
	pass

func _process(delta):
	pass


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "flyIn":
		$"../test 3d scene".talkNPC()
	if anim_name == "talk in room":
		self.visible = false
	pass # Replace with function body.


func _on_test_3d_scene_closed_chatbox() -> void:
	$AnimationPlayer.play_backwards("flyIn")
	pass # Replace with function body.
