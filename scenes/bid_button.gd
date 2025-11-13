extends Control

var timer: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	$CurrentBid.text = str(Globals.current_bid)
	
	if Globals.bidding_active:
		timer += delta
	if timer >=Globals.bidding_time:
		end_auction()
	pass
	
	# Occasionally let bots bid
	if randf() < 0.05:
		bot_make_bid()

func end_auction():
	Globals.bidding_active = false
	pass
	
func bot_make_bid():
	var bid_increase = randf_range(10, 50) * Globals.bot_aggression
	var new_bid = Globals.current_bid + bid_increase
	
	# bots won't overbid beyond a certain threshold (item value * aggression * random factor)
	var max_willing = Globals.CurrentAuctionPrice * Globals.bot_aggression * randf_range(0.9, 1.3)
	
	if new_bid < max_willing:
		Globals.highest_bidder = "Bot"
		Globals.current_bid = new_bid
	
func player_bid(amount:int):
		if !Globals.bidding_active:
			return
		if amount > Globals.current_bid:
			Globals.highest_bidder = "Player"
			Globals.current_bid = amount
		else:
			print("keine ahnung was du gemacht hast das du hier hergekommen bist, biete mal mehr")


func _on_button_pressed() -> void:
	print("OMFG WARUM PRESSED DER BUTTON NICHT")
	pass # Replace with function body.
