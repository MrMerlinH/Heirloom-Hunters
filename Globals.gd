extends Node
var Auctioneer_response_text = "im stupid and something is not working in my code sry"
var spawned_item_dict = {}

var spawned_item_names


#variables for bidding system
var CurrentAuctionPrice:int = 0
var bidding_active: bool = false

#TODO Change Values
var moneyOwned: int = 10000
var totalMoneySpent: int = 100
var totalBuyValue = 0
func hardcoded_animation_spamton_stop():
	get_parent().get_node("Node3D/Auctioneer/TalkAnimationPlayer").stop()
	#get_parent().get_node("Node3D/Auctioneer/TalkAnimationPlayer").play_backwards("flyIn")

func hardcoded_animation_spamton_fly_out():
	get_parent().get_node("Node3D/AnimationPlayer").play("spamtonFlyOut")
	get_parent().get_node("Node3D/BidControlls").visible = true
