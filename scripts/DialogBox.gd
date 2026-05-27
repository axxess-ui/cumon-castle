extends Control
@onready var label = $Label

func show_message(text: String, time: float = 2.5) -> void:
	label.text = text
	show()
	# hide after time seconds
	_start_timer(time)

func _start_timer(t):
	var tw = get_tree().create_timer(t)
	await tw.timeout
	hide()
