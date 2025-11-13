extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func FlyInDoorAnimationFinished(anim_name: StringName) -> void:
	print("what the helli")
	#$rich_citizzens_1/AnimationPlayer.play("flyIn")
	pass # Replace with function body.
