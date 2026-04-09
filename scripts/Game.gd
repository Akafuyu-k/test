extends Control

# ==================== 游戏主场景脚本 ====================
# 负责游戏核心逻辑：生成圆球、处理点击、显示UI等

@onready var background: ColorRect = $Background
@onready var score_label: Label = $UI/ScoreLabel
@onready var health_bar: ProgressBar = $UI/HealthBar
@onready var balloon_container: Node2D = $BalloonContainer
@onready var miss_label_scene: PackedScene = preload("res://scenes/MissLabel.tscn")

# 圆球预制件
var balloon_scene: PackedScene = preload("res://scenes/Balloon.tscn")

# 游戏参数
var spawn_interval: float = 1.5     # 圆球生成间隔（秒）
var spawn_timer: float = 0.0        # 生成计时器

func _ready():
	# 应用背景颜色
	set_background_color(GameManager.get_current_bg_color())
	
	# 连接GameManager信号
	GameManager.score_changed.connect(_on_score_changed)
	GameManager.health_changed.connect(_on_health_changed)
	GameManager.game_over.connect(_on_game_over)
	
	# 初始化UI显示
	update_ui()

# 设置背景颜色
func set_background_color(color: Color):
	background.color = color

# 每帧更新
func _process(delta):
	# 更新生成计时器
	spawn_timer += delta
	
	# 达到生成间隔时生成新圆球
	if spawn_timer >= spawn_interval:
		spawn_balloon()
		spawn_timer = 0.0

# 在随机位置生成圆球
func spawn_balloon():
	var balloon = balloon_scene.instantiate()
	
	# 计算随机位置（留出边距）
	var margin = 80
	var viewport_size = get_viewport_rect().size
	var random_x = randf_range(margin, viewport_size.x - margin)
	var random_y = randf_range(margin, viewport_size.y - margin)
	
	balloon.position = Vector2(random_x, random_y)
	
	# 连接圆球信号
	balloon.balloon_clicked.connect(_on_balloon_clicked)
	balloon.balloon_missed.connect(_on_balloon_missed)
	
	# 添加到场景
	balloon_container.add_child(balloon)

# 圆球被点击时的处理
func _on_balloon_clicked(position: Vector2):
	# 增加分数和生命值
	GameManager.add_score()
	
	# 可选：在这里添加点击特效或音效

# 圆球Miss时的处理
func _on_balloon_missed(position: Vector2):
	# 减少生命值
	GameManager.decrease_health()
	
	# 显示Miss提示
	show_miss_text(position)

# 显示Miss文字提示
func show_miss_text(position: Vector2):
	var miss_label = miss_label_scene.instantiate()
	miss_label.position = position
	miss_label.text = "Miss"
	add_child(miss_label)

# 更新UI显示
func update_ui():
	# 更新分数显示
	score_label.text = "分数: " + str(GameManager.score)
	
	# 更新生命条
	health_bar.value = GameManager.health
	health_bar.max_value = GameManager.max_health

# 分数改变时的回调
func _on_score_changed(new_score: int):
	update_ui()

# 生命值改变时的回调
func _on_health_changed(new_health: int):
	update_ui()

# 游戏结束时的回调
func _on_game_over(final_score: int):
	# 延迟一点再跳转，让玩家看到最后的状态
	await get_tree().create_timer(0.5).timeout
	GameManager.show_game_over()
