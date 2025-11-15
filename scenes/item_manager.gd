extends Node
signal SpawnedItems
@onready var itemScene: PackedScene = load("res://scenes/item.tscn")

var names = ["Gilded Sword", "Gilded Axe", "Gilded Hammer", "Gilded Dagger", "Gilded Bow", "Gilded Scepter", "Gilded Scythe", "Gilded Wand", "Gilded Gauntlet", "Gilded Shield",
"Myhtril Sword", "Myhtril Axe", "Myhtril Hammer", "Myhtril Dagger", "Myhtrild Bow", "Myhtril Scepter", "Myhtril Scythe",  "Myhtril Wand", "Myhtril Gauntlet", "Myhtril Shield",
"Wooden Sword", "Wooden Axe", "Wooden Hammer", "Wooden Dagger", "Wooden Bow", "Wooden Scepter", "Wooden Scythe",  "Wooden Wand", "Wooden Gauntlet", "Wooden Shield",
"Ebony Sword", "Ebony Axe", "Ebony Hammer", "Ebony Dagger", "Ebony Bow", "Ebony Scepter", "Ebony Scythe",  "Ebony Wand", "Ebony Gauntlet", "Ebony Shield",
"Bone Sword", "Bone Axe", "Bone Hammer", "Bone Dagger", "Bone Bow", "Bone Scepter", "Bone Scythe",  "Bone Wand", "Bone Gauntlet", "Bone Shield"
]
var spawned_item_names = []

var spawned_item_dict = {}

func _ready() -> void:
	var itemId = 0	
	var itemSum = 0
	var spawnPoints:Array = get_children()
	for item in (randi() % 5) + 5:
		var randomSpawn = spawnPoints.pop_at(randi()%len(spawnPoints))
		var itemToSpawn = itemScene.instantiate()
		itemToSpawn.position = randomSpawn.position
		var sprite = itemToSpawn.get_child(0)
		sprite._initialize_item()
		var item_name = "Legendary " + names[int(sprite.item_type)] if sprite.isEpic else names[int(sprite.item_type)]
		spawned_item_names.append(item_name)
		print(item_name)
		spawned_item_dict[itemId] = [item_name, int(sprite._get_buy()), int(sprite._get_sell()), sprite.item_type]
		print(str(sprite.buyValue) + " , " + str(sprite.sellValue))
		add_child(itemToSpawn)
		itemId += 1
	Globals.spawned_item_names = spawned_item_names
		
	for item in spawned_item_dict:
		itemSum += spawned_item_dict[item][1]
	Globals.CurrentAuctionPrice = itemSum
	Globals.spawned_item_dict = spawned_item_dict
	print(spawned_item_dict)
	
	emit_signal("SpawnedItems")
	pass
