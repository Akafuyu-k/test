extends Node

# ==================== 全局游戏管理器（单例）====================
# 负责管理游戏状态、分数、生命值、设置等全局数据

# 信号：当分数改变时发出
signal score_changed(new_score: int)
# 信号：当生命值改变时发出
signal health_changed(new_health: int)
# 信号：当游戏结束时发出
signal game_over(final_score: int)

# 游戏状态变量
var score: int = 0          # 当前分数
var health: int = 10        # 当前生命值
var max_health: int = 10    # 最大生命值

# 设置变量
var bg_color_index: int = 0  # 背景颜色索引 (0=白色, 1=黑色, 2=蓝色, 3=粉色)
var volume: float = 1.0      # 音量 (0.0 - 1.0)
var window_size_index: int = 0  # 窗口大小索引

# 背景颜色数组
var bg_colors: Array[Color] = [
	Color(1, 1, 1),           # 白色
	Color(0, 0, 0),           # 黑色
	Color(0.2, 0.4, 0.8),     # 蓝色
	Color(1, 0.7, 0.8)        # 粉色
]

# 窗口大小数组
var window_sizes: Array[Vector2i] = [
	Vector2i(1280, 720),   # 720p
	Vector2i(1920, 1080),  # 1080p
	Vector2i(800, 600)     # 小窗口
]

# ==================== 初始化 ====================
func _ready():
	# 应用保存的设置
	apply_settings()

# ==================== 游戏逻辑方法 ====================

# 开始新游戏，重置所有状态
func start_new_game():
	score = 0
	health = max_health
	emit_signal("score_changed", score)
	emit_signal("health_changed", health)

# 增加分数和生命值
func add_score():
	score += 1
	# 生命值增加，但不超过最大值
	if health < max_health:
		health += 1
	emit_signal("score_changed", score)
	emit_signal("health_changed", health)

# 减少生命值（Miss时调用）
func decrease_health():
	health -= 1
	emit_signal("health_changed", health)
	
	# 检查是否游戏结束
	if health <= 0:
		game_over.emit(score)

# 获取当前背景颜色
func get_current_bg_color() -> Color:
	return bg_colors[bg_color_index]

# 切换背景颜色
func cycle_bg_color():
	bg_color_index = (bg_color_index + 1) % bg_colors.size()
	apply_bg_color()

# 应用背景颜色到当前场景
func apply_bg_color():
	var current_scene = get_tree().current_scene
	if current_scene and current_scene.has_method("set_background_color"):
		current_scene.set_background_color(get_current_bg_color())

# 切换窗口大小
func cycle_window_size():
	window_size_index = (window_size_index + 1) % window_sizes.size()
	apply_window_size()

# 应用窗口大小
func apply_window_size():
	get_window().size = window_sizes[window_size_index]

# 设置音量
func set_volume(vol: float):
	volume = clamp(vol, 0.0, 1.0)
	# 应用到音频总线
	var bus_idx = AudioServer.get_bus_index("Master")
	if bus_idx != -1:
		AudioServer.set_bus_volume_db(bus_idx, linear_to_db(volume))

# 应用所有设置
func apply_settings():
	apply_bg_color()
	apply_window_size()
	set_volume(volume)

# 返回主菜单
func go_to_main_menu():
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")

# 开始游戏
func start_game():
	start_new_game()
	get_tree().change_scene_to_file("res://scenes/Game.tscn")

# 显示游戏结束界面
func show_game_over():
	get_tree().change_scene_to_file("res://scenes/GameOver.tscn")
