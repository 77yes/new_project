extends CanvasLayer

func _ready():
	visible = false # На старті екран приховано

func show_game_over():
	visible = true
	get_tree().paused = true # Зупиняємо гру, щоб персонаж не рухався


func _on_button_pressed() -> void:
	# 1. Знімаємо паузу, щоб гра знову почала працювати
	get_tree().paused = false
	
	# 2. Перезавантажуємо поточну сцену
	get_tree().reload_current_scene()
