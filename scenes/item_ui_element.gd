extends Control

func _set_vals(itemName: String, buyValue: int, sellValue: int, type: int):
	$Card/ItemSprite.set("frame", type)
	$Card/CostValue.text = str(buyValue)
	$Card/SoldValue.text = str(sellValue)
	$Card/Name.text = itemName
