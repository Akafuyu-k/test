extends Control

# ==================== 设置界面脚本 ====================

@onready var bg_color_button: Button = $VBoxContainer/BGColorButton
@onready var window_size_button: Button = $VBoxContainer/WindowSizeButton
@onready var volume_slider: HSlider = $VBoxContainer/VolumeContainer/VolumeSlider
@onready var volume_label: Label = $VBoxContainer/VolumeContainer/VolumeLabel
@onready var back_button: Button = $VBoxContainer/BackButton

# 背景颜色名称数组
var bg_color_names: Array[String] = ["白色", "黑色", "蓝色", "粉色"]
# 窗口大小名称数组
var window_size_names: Array[String] = ["1280x720", "1920x1080", "800x600"]

func _ready():
	# 应用当前背景颜色
	GameManager.apply_bg_color()
	
	# 更新UI显示
	update_ui()
	
	# 连接信号
	bg_color_button.pressed.connect(_on_bg_color_pressed)
	window_size_button.pressed.connect(_on_window_size_pressed)
	volume_slider.value_changed.connect(_on_volume_changed)
	back_button.pressed.connect(_on_back_pressed)

# 设置背景颜色（由GameManager调用）
func set_background_color(color: Color):
	modulate = color

# 更新UI显示
func update_ui():
	# 更新背景颜色按钮文本
	bg_color_button.text = "背景颜色: " + bg_color_names[GameManager.bg_color_index]
	
	# 更新窗口大小按钮文本
	window_size_button.text = "窗口大小: " + window_size_names[GameManager.window_size_index]
	
	# 更新音量滑块和标签
	volume_slider.value = GameManager.volume
	volume_label.text = "音量: " + str(int(GameManager.volume * 100)) + "%"

# 背景颜色按钮点击
func _on_bg_color_pressed():
	GameManager.cycle_bg_color()
	update_ui()

# 窗口大小按钮点击
func _on_window_size_pressed():
	GameManager.cycle_window_size()
	update_ui()

# 音量滑块改变
func _on_volume_changed(value: float):
	GameManager.set_volume(value)
	volume_label.text = "音量: " + str(int(value * 100)) + "%"

# 返回主菜单
func _on_back_pressed():
	GameManager.go_to_main_menu()
