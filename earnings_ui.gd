extends Control

var spawned_item_dict = Globals.spawned_item_dict
var itemsPerPage = 2
var itemsDone = 0
var current_value = Globals.moneyOwned
var current_value_earned = 0.0
var page = 0
var earningSum = 0
var counter = 0
var remainderDone = false
var lastPageVisited = false

var gameOverScene = preload("res://GameOver.tscn")
var mainScene = preload("res://scenes/node_3d.tscn")

func _ready() -> void:
	#if Globals.highest_bidder == "Bot":
	if len(spawned_item_dict) == 0:
		$TextureButton.disabled = false
		$"First Page".visible = false
		$Fourth.visible = true
		$Fourth/PreviousKromer.text = str(Globals.moneyOwned)
	$"First Page/PreviousKromer".text = str(Globals.moneyOwned)
	$"First Page/ItemAmnt".text = str(len(spawned_item_dict))
	$"Third Page/NewKromer".text = str(Globals.moneyOwned - Globals.totalMoneySpent)
	$"First Page/Spending".text = str(Globals.totalMoneySpent)
	pass
		
func update_label(value):
	current_value = value
	$"First Page/PreviousKromer".text = str(round(value))

func update_earning_label(value):
	current_value_earned = value
	$"Third Page/NewKromer".text = str(round(value))

func _animate_money_loss():
	var start_value = Globals.moneyOwned
	var end_value = Globals.moneyOwned - Globals.totalMoneySpent
	Globals.moneyOwned = end_value
		# Create the tween
	var tween = create_tween()
	tween.tween_method(update_label, start_value, end_value, 2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	await tween.finished
	$TextureButton.disabled = false
	
func _on_timer_timeout() -> void:
	_animate_money_loss()
	pass # Replace with function body.


func _on_texture_button_pressed() -> void:
	
	#huh wtf wann is das spawned item dict == 0???
	#sam ich checke da jetzt einfach obs der bot gewonnen hat
	#if len(spawned_item_dict) == 0:
	if Globals.highest_bidder == "Bot":
		if !Globals.moneyOwned <= 250:
			#also check if no money if bot wins, if player wind he 
			#TODO No buy, go straight to new round
			Globals.current_bid = 0 #highest bid
			Globals.CurrentAuctionPrice = 0 #total value of items
			Globals.totalMoneySpent = 0
					
			var initedLvl = load("res://scenes/node_3d.tscn").instantiate()
			get_parent().add_child(initedLvl)
			self.queue_free()
			#get_tree().change_scene_to_packed(mainScene)
					
		#if Globals.moneyOwned <= 250:
		else:
			get_tree().change_scene_to_packed(gameOverScene)
			#TODO Game Over. YOURE BROKE
				
			pass
		
	else:
		var remainderPage = len(spawned_item_dict) % 2 == 1
		
		if page == 0:
			$"First Page".visible = false
			$"Second Page".visible = true
			var item = spawned_item_dict[counter]
			$"Second Page/Item1"._set_vals(item[0], item[1], item[2], item[3])
			earningSum += item[2]
			item = spawned_item_dict[counter+1]
			$"Second Page/Item2"._set_vals(item[0], item[1], item[2], item[3])
			earningSum += item[2]
			counter += 2
			page += 1
		elif page > 0 and page < floor(len(spawned_item_dict) / 2):
			var item = spawned_item_dict[counter]
			$"Second Page/Item1"._set_vals(item[0], item[1], item[2], item[3])
			earningSum += item[2]
			item = spawned_item_dict[counter+1]
			$"Second Page/Item2"._set_vals(item[0], item[1], item[2], item[3])
			earningSum += item[2]
			counter += 2
			page += 1
			print(page)
		else:
			if remainderPage and !remainderDone:
				var item = spawned_item_dict[counter]
				$"Second Page/Item1"._set_vals(item[0], item[1], item[2], item[3])
				earningSum += item[2]
				$"Second Page/Item2".visible = false
				remainderDone = true
			else:
				if !lastPageVisited:
					$"Third Page".visible = true
					$"Second Page".visible = false
					$"Third Page/Earning".text = str(earningSum)
					$TextureButton.disabled = true
					current_value_earned = Globals.moneyOwned
					var tween = create_tween()
					tween.tween_method(update_earning_label, Globals.moneyOwned, Globals.moneyOwned+earningSum, 2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
					await tween.finished
					Globals.moneyOwned = Globals.moneyOwned+earningSum
					$TextureButton.disabled = false
				
				#bro sam hab grad kein bock die letzte seite so fixen,
				#mach hier einfach nen timer hin damit die letzte seite nit insta weg ist
				#oder wait
				#ich machs richtig shit damit ich den restlichen code nit lesen muss und es ehh niemand siet
				
				
				
				
				if Globals.moneyOwned + earningSum <= 250 and lastPageVisited:
					get_tree().change_scene_to_packed(gameOverScene)
					pass
				elif lastPageVisited:
					
					Globals.current_bid = 0 #highest bid
					Globals.CurrentAuctionPrice = 0 #total value of items
					Globals.totalMoneySpent = 0
					
					var initedLvl = load("res://scenes/node_3d.tscn").instantiate()
					get_parent().add_child(initedLvl)
					self.queue_free()
					#get_tree().change_scene_to_packed(mainScene)
					
					#TODO Start new round logic
					pass
				lastPageVisited = true
