extends Control

var timer: float = 0.0
@export var curve:Curve = load("res://presets/Agression.tres")

var finaltext = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void: #bidding_time
	
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	$CurrentBid.text = "Highest Bid: "+str(int(Globals.current_bid))
	
	$CurrentBid2.text = "KROMERS: "+str(int(Globals.moneyOwned))
	$ColorRect.material.set_shader_parameter("progress", timer / Globals.bidding_time)
	print(timer / Globals.bidding_time)
	if Globals.bidding_active:
		timer += delta
	if timer >= Globals.bidding_time:
		print("WHAT THE HELLY")
		end_auction()
	pass
	
	# Occasionally let bots bid
	if Globals.bidding_active and randf() < 0.005:
		#print("bot tries to bid")
		#print(Globals.CurrentAuctionPrice)
		bot_make_bid()

func end_auction():
	Globals.bidding_active = false
	Globals.endAuction()
	pass
	
func bot_make_bid():
	var bid_increase = randf_range(100, 500) * Globals.bot_aggression
	var new_bid = Globals.current_bid + bid_increase
	
	var botaggro = curve.sample(clamp((Globals.current_bid/Globals.CurrentAuctionPrice), 0.0, 1.0))
	
	# bots won't overbid beyond a certain threshold (item value * aggression * random factor)
	var max_willing = Globals.current_bid + Globals.CurrentAuctionPrice * botaggro * randf_range(0.9, 1.3)
	
	print(str(botaggro) + " : " + str(Globals.CurrentAuctionPrice) + " : " + str(max_willing))
	
	if new_bid < max_willing:
		#print("BOT PLACED NEW BET")
		Globals.highest_bidder = "Bot"
		#Globals.current_bid = new_bid
		
		
		var tween := create_tween()
		tween.set_trans(Tween.TRANS_QUAD)
		tween.set_ease(Tween.EASE_OUT)
		tween.tween_property(Globals, "current_bid", new_bid, 1.0).from(Globals.current_bid)
	
func player_bid(amount:int):
		if !Globals.bidding_active:
			return
		
		if amount > Globals.current_bid and amount <= Globals.moneyOwned:
			Globals.highest_bidder = "Player"
			Globals.current_bid = amount
		else:
			print("keine ahnung was du gemacht hast das du hier hergekommen bist, biete mal mehr")


func _on_button_pressed() -> void:
	print("OMFG WARUM PRESSED DER BUTTON NICHT")
	pass # Replace with function body.


func plus500_pressed() -> void:
	if $LineEdit.text.is_valid_int():
		$LineEdit.text = str(int($LineEdit.text) + 500)
	else:
		$LineEdit.text = str(500)
	
	pass # Replace with function body.


func plus50_pressed() -> void:
	if $LineEdit.text.is_valid_int():
		$LineEdit.text = str(int($LineEdit.text) + 50)
	else:
		$LineEdit.text = str(50)
	pass # Replace with function body.


func _on_bid_button_pressed() -> void:
	if $LineEdit.text.is_valid_int():
		player_bid(int($LineEdit.text))
	else:
		$LineEdit.text = ""
	pass # Replace with function body.
