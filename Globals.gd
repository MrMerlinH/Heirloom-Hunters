extends Node
var Auctioneer_response_text = "im stupid and something is not working in my code sry"
var spawned_item_dict = {}

var spawned_item_names





#variables for bidding system
var current_bid:float = 0 #highest bid
var CurrentAuctionPrice:int = 0 #total value of items
var bidding_active: bool = false 
var bidding_time: = 60.0 #time
var highest_bidder: = "Bot"  #Bot or Player
var bot_aggression: = 0.5 #goofy value idk 



#TODO Change Values
var moneyOwned: int = 250
var totalMoneySpent: int = 100

func hardcoded_animation_spamton_stop():
	get_parent().get_node("Node3D/Auctioneer/TalkAnimationPlayer").stop()
	#get_parent().get_node("Node3D/Auctioneer/TalkAnimationPlayer").play_backwards("flyIn")

func hardcoded_animation_spamton_fly_out():
	get_parent().get_node("Node3D/AnimationPlayer").play("spamtonFlyOut")
	get_parent().get_node("Node3D/BidControlls").visible = true
	bidding_active = true
	
#func endTextBox():
	
