extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#$Auctioneer.preGenerateText("Today you are in a old house selling the remains of the previous owners, items found inside are: "+ str($ItemManager.spawned_item_names) +". Write a welcome speech for the auction that mentions a two of these items and hints that there are more treasures to discover, and reminds participants that they have only \"60\" seconds to place their bids.")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func FlyInDoorAnimationFinished(anim_name: StringName) -> void:
	if anim_name == "fly_in":
		print("CALLING talkNPC")
		
		Globals.Auctioneer_response_text = "Welcome to the opportunity of a lifetime! Today we have a special selection of items from a recently deceased adventurer. Let's just say the Halls of Death stayed true to their name! BAHAHAHA!Look for anything out of place, and listen to your gut whether or not you want to purchase this magnificent lot."
		Globals.Auctioneer_response_text_copy = Globals.Auctioneer_response_text
		$Auctioneer.openChatBoxWithTextAndAnimation(Globals.Auctioneer_response_text)
		
		#print("Curretn Auctioneer_response_text: "+ str(Globals.Auctioneer_response_text))
		#if Globals.Auctioneer_response_text == "":
		#	await $Auctioneer.LlmTextUpdated
		
		#Globals.Auctioneer_response_text_copy = Globals.Auctioneer_response_text
		#Globals.Auctioneer_response_text = ""
		#$Auctioneer.openChatBoxWithTextAndAnimation(Globals.Auctioneer_response_text_copy)
		
		#$Auctioneer.talkWithAnimation("Today you are in a old house selling the remains of the previous owners, items found inside are: "+ str($ItemManager.spawned_item_names) +". Write a welcome speech for the auction that mentions a two of these items and hints that there are more treasures to discover, and reminds participants that they have only 60(sixty)  seconds to place their bids.")
		

		
		
	pass # Replace with function body.
