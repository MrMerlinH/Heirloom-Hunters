extends Node
@onready var itemScene: PackedScene = load("res://scenes/item.tscn")

var names = ["Gilded Sword", "Gilded Axe", "Gilded Hammer", "Gilded Dagger", "Gilded Bow", "Gilded Scepter", "Gilded Scythe", "Gilded Wand", "Gilded Gauntlet", "Gilded Shield",
"Myhtril Sword", "Myhtril Axe", "Myhtril Hammer", "Myhtril Dagger", "Myhtrild Bow", "Myhtril Scepter", "Myhtril Scythe",  "Myhtril Wand", "Myhtril Gauntlet", "Myhtril Shield",
"Wooden Sword", "Wooden Axe", "Wooden Hammer", "Wooden Dagger", "Wooden Bow", "Wooden Scepter", "Wooden Scythe",  "Wooden Wand", "Wooden Gauntlet", "Wooden Shield",
"Ebony Sword", "Ebony Axe", "Ebony Hammer", "Ebony Dagger", "Ebony Bow", "Ebony Scepter", "Ebony Scythe",  "Ebony Wand", "Ebony Gauntlet", "Ebony Shield",
"Bone Sword", "Bone Axe", "Bone Hammer", "Bone Dagger", "Bone Bow", "Bone Scepter", "Bone Scythe",  "Bone Wand", "Bone Gauntlet", "Bone Shield"
]
var spawned_items = []

func _ready() -> void:
	
	var spawnPoints:Array = get_children()
	
	for item in (randi() % 5) + 5:
		var randomSpawn = spawnPoints.pop_at(randi()%len(spawnPoints))
		var itemToSpawn = itemScene.instantiate()
		itemToSpawn.position = randomSpawn.position
		
		var item_name = "Legendary " + names[int(itemToSpawn.get_child(0).item_type)] if itemToSpawn.get_child(0).isEpic else names[int(itemToSpawn.get_child(0).item_type)]
		spawned_items.append(item_name)
		print(item_name)
		add_child(itemToSpawn)
	pass
