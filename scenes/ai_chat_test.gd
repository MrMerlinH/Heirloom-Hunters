extends Control

@onready var aiText = $PanelContainer/VBoxContainer/RichTextLabel
@onready var textEdit = $PanelContainer/VBoxContainer/TextEdit
@onready var aiChat = $NobodyWhoChat

var aiChatText:String

func send_text_to_ai():
	$PanelContainer/VBoxContainer/TextEdit.editable = false
	aiChat.say(textEdit.text)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_text_newline"):
		send_text_to_ai()
		print("######################nice")
		

func _on_nobody_who_chat_response_updated(new_token: String) -> void:
	aiChatText += new_token
	aiText.text += new_token
	pass # Replace with function body.

func clean_ai_response(response: String) -> String:
	var regex := RegEx.new()
	regex.compile(r"<think>[\s\S]*?<\/think>")
	var cleaned = regex.sub(response, "", true)
	return cleaned.strip_edges()


func _on_nobody_who_chat_response_finished(response: String) -> void:
	#aiText.text = clean_ai_response(response)
	aiText.text = response
	#aiText.text = aiChatText
	#print(aiChatText)
	textEdit.editable = true
	textEdit.text = ""
	pass # Replace with function body.
