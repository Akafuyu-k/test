extends Area2D

# ==================== 圆球脚本 ====================
# 负责圆球的生成、变大、点击检测和消失逻辑

@onready var sprite: ColorRect = $ColorRect
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var shape: CircleShape2D = $CollisionShape2D.shape

# 圆球参数
var min_scale: float = 0.3          # 最小缩放（初始大小）
var max_scale: float = 2.5          # 最大缩放（消失阈值）
var grow_speed: float = 0.8         # 变大速度
var current_scale: float            # 当前缩放值

# 信号：当圆球被点击时发出
signal balloon_clicked(position: Vector2)
# 信号：当圆球自动消失时发出（Miss）
signal balloon_missed(position: Vector2)

func _ready():
	# 启用输入拾取
	input_pickable = true
	
	# 初始化缩放
	current_scale = min_scale
	scale = Vector2(current_scale, current_scale)
	
	# 设置圆球颜色（随机鲜艳颜色）
	var random_color = Color(
		randf_range(0.5, 1.0),
		randf_range(0.3, 0.9),
		randf_range(0.3, 0.9),
		1.0
	)
	sprite.color = random_color
	
	# 更新碰撞形状大小
	update_collision_shape()
	
	# 连接输入事件
	input_event.connect(_on_input_event)

func _process(delta):
	# 圆球逐渐变大
	current_scale += grow_speed * delta
	scale = Vector2(current_scale, current_scale)
	
	# 更新碰撞形状
	update_collision_shape()
	
	# 检查是否达到最大大小
	if current_scale >= max_scale:
		# 触发Miss事件
		balloon_missed.emit(global_position)
		queue_free()

# 更新碰撞形状以匹配当前大小
func update_collision_shape():
	if shape:
		shape.radius = 25 * current_scale

# 处理点击事件
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			# 圆球被点击
			handle_click()

# 处理点击逻辑
func handle_click():
	# 发出点击信号
	balloon_clicked.emit(global_position)
	
	# 播放缩小消失动画
	play_disappear_animation()

# 播放消失动画
func play_disappear_animation():
	# 禁用碰撞检测，防止重复点击
	collision.set_deferred("disabled", true)
	
	# 创建Tween动画实现缩小消失
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(0, 0), 0.2)
	tween.tween_callback(queue_free)
