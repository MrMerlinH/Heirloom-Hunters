
@tool
class_name Item extends Sprite3D

var buyValue: float = 0.0
var sellValue: float = 0.0
var isEpic: bool = (randi() % 24) % 24 == 0

var item_type = randi() % 50
#enum NAMES = []

func _ready() -> void:
	
	pass
func _initialize_item():
	set("frame", item_type)
	
	var minBuy = 0
	var maxBuy = 0
	
	if item_type >= 0 and item_type <= 9:
		minBuy = 99
		maxBuy = 380
		buyValue = randi_range(minBuy, maxBuy)
		sellValue = randi_range(int(minBuy*0.8), int(maxBuy*1.4))
		print(str(item_type) + " is a Gold item. It costs " + str(buyValue) + " and sells for " + str(sellValue))
	elif item_type >= 10 and item_type <= 19:
		minBuy = 203
		maxBuy = 689
		buyValue = randi_range(minBuy, maxBuy)
		sellValue = randi_range(int(minBuy*0.8), int(maxBuy*1.4))
		print(str(item_type) + " is a Mythril item. It costs " + str(buyValue) + " and sells for " + str(sellValue))
	elif item_type >= 20 and item_type <= 29:
		minBuy = 18
		maxBuy = 112
		buyValue = randi_range(minBuy, maxBuy)
		sellValue = randi_range(int(minBuy*0.8), int(maxBuy*1.4))
		print(str(item_type) + " is a Wood item. It costs " + str(buyValue) + " and sells for " + str(sellValue))
	elif item_type >= 30 and item_type <= 39:
		minBuy = 158
		maxBuy = 475
		buyValue = randi_range(minBuy, maxBuy)
		sellValue = randi_range(int(minBuy*0.8), int(maxBuy*1.4))
		print(str(item_type) + " is a Ebony item. It costs " + str(buyValue) + " and sells for " + str(sellValue))
	elif item_type >= 40 and item_type <= 49:
		minBuy = 79
		maxBuy = 231
		buyValue = randi_range(minBuy, maxBuy)
		sellValue = randi_range(int(minBuy*0.8), int(maxBuy*1.4))
		print(str(item_type) + " is a Bone item. It costs " + str(buyValue) + " and sells for " + str(sellValue))
	else:
		print(str(item_type))
	
	
	#isEpic
	if(isEpic):
		print("Epic")
		var img = ImageTexture.create_from_image(load("res://Assets/fantasy_epicweapons_pack1_nobg.png"))
		self.texture = img
		buyValue *= 1.5
		sellValue *= 1.6
		pass
	
func _get_buy():
	print(buyValue)
	return buyValue
	
func _get_sell():
	print(sellValue)
	return sellValue
