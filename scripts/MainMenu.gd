extends Control

# ==================== 主菜单脚本 ====================

@onready var title_label: Label = $VBoxContainer/TitleLabel
@onready var start_button: Button = $VBoxContainer/StartButton
@onready var settings_button: Button = $VBoxContainer/SettingsButton
@onready var quit_button: Button = $VBoxContainer/QuitButton

func _ready():
	# 应用背景颜色
	GameManager.apply_bg_color()
	
	# 连接按钮信号
	start_button.pressed.connect(_on_start_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

# 设置背景颜色（由GameManager调用）
func set_background_color(color: Color):
	modulate = color

# 开始游戏按钮点击
func _on_start_pressed():
	GameManager.start_game()

# 设置按钮点击
func _on_settings_pressed():
	get_tree().change_scene_to_file("res://scenes/Settings.tscn")

# 退出游戏按钮点击
func _on_quit_pressed():
	get_tree().quit()
