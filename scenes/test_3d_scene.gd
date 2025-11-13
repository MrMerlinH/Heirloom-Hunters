extends Node3D
signal ClosedChatbox


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#DialogueManager.show_dialogue_balloon(load("res://Dialogs/main.dialogue"), "start")
	$AuctioneerAi.auctioneer_response.connect(openChatBoxWithText)
	print("test")
	
	pass # Replace with function body.

func openChatBoxWithText(text:String):
	print(text)
	$"../rich_citizzens_1/AnimationPlayer".play("talk in rooom")
	DialogueManager.show_dialogue_balloon(load("res://Dialogs/test1.dialogue"), "start")

func talkNPC():
	$AuctioneerAi.send_text_to_ai("Today in addition to everythign else you also sell really rare unicorn meat. Tell the audiance what is being auctioned off today?")


func _on_example_balloon_visibility_changed() -> void:
	print("#####################################################")
	emit_signal("ClosedChatbox")
	pass # Replace with function body.
