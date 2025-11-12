extends Node
@onready var itemScene: PackedScene = load("res://scenes/item.tscn")

func _ready() -> void:
	
	var spawnPoints:Array = get_children()
	
	for item in (randi() % 5) + 5:
		var randomSpawn = spawnPoints.pop_at(randi()%len(spawnPoints))
		var itemToSpawn = itemScene.instantiate()
		itemToSpawn.position = randomSpawn.position
		print(randomSpawn.position)
		add_child(itemToSpawn)
	pass
