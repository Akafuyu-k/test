extends Control

# ==================== 游戏结束界面脚本 ====================

@onready var final_score_label: Label = $VBoxContainer/FinalScoreLabel
@onready var back_button: Button = $VBoxContainer/BackButton

func _ready():
	# 应用背景颜色
	GameManager.apply_bg_color()
	
	# 显示最终分数
	final_score_label.text = "最终得分: " + str(GameManager.score)
	
	# 连接按钮信号
	back_button.pressed.connect(_on_back_pressed)

# 设置背景颜色（由GameManager调用）
func set_background_color(color: Color):
	modulate = color

# 返回主菜单按钮点击
func _on_back_pressed():
	GameManager.go_to_main_menu()
