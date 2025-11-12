extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#DialogueManager.show_dialogue_balloon(load("res://Dialogs/main.dialogue"), "start")
	$AuctioneerAi.auctioneer_response.connect(openChatBoxWithText)
	print("test")
	$AuctioneerAi.send_text_to_ai("Today in addition to everythign else you also sell really rare unicorn meat. Tell the audiance what is being auctioned off today?")
	pass # Replace with function body.

func openChatBoxWithText(text:String):
	print(text)
	DialogueManager.show_dialogue_balloon(load("res://Dialogs/test1.dialogue"), "start")
