extends Node
var Auctioneer_response_text = "im stupid and something is not working in my code sry"
var spawned_item_dict = {}

var spawned_item_names

@onready var endScene = preload("res://earnings_UI.tscn")


#variables for bidding system
var current_bid:float = 0 #highest bid
var CurrentAuctionPrice:int = 0 #total value of items
var bidding_active: bool = false 
var bidding_time: = 10.0 #time
var highest_bidder: = "Bot"  #Bot or Player
var bot_aggression: = 0.5 #goofy value idk 


#TODO Change Values
var moneyOwned: int = 69420
var totalMoneySpent: int = 0

func hardcoded_animation_spamton_stop():
	get_parent().get_node("Node3D/Auctioneer/TalkAnimationPlayer").stop()
	#get_parent().get_node("Node3D/Auctioneer/TalkAnimationPlayer").play_backwards("flyIn")

func hardcoded_animation_spamton_fly_out():
	get_parent().get_node("Node3D/AnimationPlayer").play("spamtonFlyOut")
	get_parent().get_node("Node3D/BidControlls").visible = true
	bidding_active = true
	
func endAuction():
	
	if highest_bidder == "Player":
		totalMoneySpent = int(current_bid)
	else:
		totalMoneySpent = 0
	
	print(get_parent().get_node("Node3D"))
	var initedEndScene = endScene.instantiate()
	get_parent().add_child(initedEndScene)
	get_parent().get_node("Node3D").queue_free()
	pass
	
	
