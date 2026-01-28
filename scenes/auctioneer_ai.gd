extends Node
@onready var aiChat #= $NobodyWhoChat

var aiChatText:String

signal auctioneer_response(text:String)

func send_text_to_ai(text:String):
	#aiChat.say(text)
	pass

func clean_ai_response(response: String) -> String:
	var regex := RegEx.new()
	regex.compile(r"<think>[\s\S]*?<\/think>")
	var cleaned = regex.sub(response, "", true)
	return cleaned.strip_edges()

func _on_nobody_who_chat_response_finished(response: String) -> void:
	Globals.Auctioneer_response_text = clean_ai_response(response)
	emit_signal("auctioneer_response", Globals.Auctioneer_response_text)
