extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func FlyInDoorAnimationFinished(anim_name: StringName) -> void:
	if anim_name == "fly_in":
		print("CALLING talkNPC")
		$Auctioneer.talkWithAnimation("Today in addition to everythign else you also sell really rare unicorn meat. Tell the audiance a few items that are beeing auctioned off today and tell them that there is much more that cant be seen, also include that they have have a 60 sekonds to place their bid, and dekorate the text a bit")
	
	pass # Replace with function body.
