extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func FlyInDoorAnimationFinished(anim_name: StringName) -> void:
	print("CALLING talkNPC")
	$Auctioneer.talkWithAnimation("Today in addition to everythign else you also sell really rare unicorn meat. Tell the audiance what is being auctioned off today?")
	pass # Replace with function body.
