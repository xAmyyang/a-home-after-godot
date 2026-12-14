extends Sprite2D

var trust = 0
@onready var label = $"../Label"

func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if global_position.distance_to(event.position) < 120:
			trust += 1
			label.text = "Trust: " + str(trust)
			spawn_heart()
			scale = Vector2(1.2, 1.2)
			await get_tree().create_timer(0.15).timeout
			scale = Vector2.ONE

func spawn_heart():
	var heart = Label.new()
	heart.text = "❤"
	heart.add_theme_font_size_override("font_size", 48)
	heart.add_theme_color_override("font_color", Color(1, 0.3, 0.4))
	heart.position = global_position + Vector2(randf_range(-40, 40), -120)
	get_parent().add_child(heart)
	var tween = create_tween()
	tween.tween_property(heart, "position:y", heart.position.y - 80, 0.8)
	tween.parallel().tween_property(heart, "modulate:a", 0.0, 0.8)
	tween.tween_callback(heart.queue_free)
