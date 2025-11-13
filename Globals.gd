extends Node
var Auctioneer_response_text = "im stupid and something is not working in my code sry"

func hardcoded_animation_spamton_stop():
	print("fuck this shit im out")
	#print(get_parent().get_node("Node3D/Auctioneer/TalkAnimationPlayer"))
	get_parent().get_node("Node3D/Auctioneer/TalkAnimationPlayer").stop()
	get_parent().get_node("Node3D/Auctioneer/TalkAnimationPlayer").play_backwards("flyIn")
