extends Label

# ==================== Miss提示标签脚本 ====================
# 显示"Miss"文字并播放淡出动画

func _ready():
	# 设置文本样式
	horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	add_theme_color_override("font_color", Color(1, 0.2, 0.2, 1))
	add_theme_font_size_override("font_size", 36)
	
	# 居中锚点
	pivot_offset = size / 2
	
	# 播放淡出和上浮动画
	play_fade_out_animation()

# 播放淡出动画
func play_fade_out_animation():
	var tween = create_tween()
	
	# 同时执行上浮和淡出
	tween.parallel().tween_property(self, "position:y", position.y - 50, 0.8)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.8)
	
	# 动画结束后销毁节点
	tween.tween_callback(queue_free)
