extends Node3D
signal ClosedChatbox
signal LlmTextUpdated

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#DialogueManager.show_dialogue_balloon(load("res://Dialogs/main.dialogue"), "start")
	
	#DialogueManager.show_dialogue_balloon(load("res://Dialogs/CallingStuffFromDialog.dialogue"), "start")
	
	pass # Replace with function body.

func openChatBoxWithText(text:String):
	print(text)
	DialogueManager.show_dialogue_balloon(load("res://Dialogs/test1.dialogue"), "start")
	#DialogueManager.show_dialogue_balloon(load("res://Dialogs/CallingStuffFromDialog.dialogue"), "start")
	
func openChatBoxWithTextAndAnimation(text:String):
	openChatBoxWithText(text)
	$TalkAnimationPlayer.play("talk in rooom")

func talkNPC(text:String):
	#if Globals.Auctioneer_response_text == ""
	$AuctioneerAi.auctioneer_response.connect(openChatBoxWithText)
	$AuctioneerAi.send_text_to_ai(text)

func talkWithAnimation(text:String):
	$AuctioneerAi.auctioneer_response.connect(openChatBoxWithTextAndAnimation)
	$AuctioneerAi.send_text_to_ai(text)
	
func textUpdated(text:String):
	emit_signal("LlmTextUpdated")
	
func preGenerateText(text:String):
	$AuctioneerAi.auctioneer_response.connect(textUpdated)
	$AuctioneerAi.send_text_to_ai(text)
	
func emit_and_disconnect():
	print("Freaky chatbox closed")
	emit_signal("ClosedChatbox")
