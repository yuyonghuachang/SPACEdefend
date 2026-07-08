extends Camera2D

## 摄像头移动速度（像素/秒）
@export var 移动速度 := 600.0

## 滚轮缩放速度（倍数/格）
@export var 缩放速度 := 0.1
## 最小缩放（1.0 = 原大）
@export var 最小缩放 := 0.3
## 最大缩放
@export var 最大缩放 := 3.0


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	var 方向 := Vector2.ZERO

	if Input.is_key_pressed(KEY_W):
		方向.y -= 1  # 前（上）
	if Input.is_key_pressed(KEY_S):
		方向.y += 1  # 后（下）
	if Input.is_key_pressed(KEY_A):
		方向.x -= 1  # 左
	if Input.is_key_pressed(KEY_D):
		方向.x += 1  # 右

	# 归一化防止斜向加速
	if 方向 != Vector2.ZERO:
		方向 = 方向.normalized()

	position += 方向 * 移动速度 * delta


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			# 滚轮向前 → 放大
			zoom += Vector2.ONE * 缩放速度
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			# 滚轮向后 → 缩小
			zoom -= Vector2.ONE * 缩放速度

		# 限制缩放范围
		zoom.x = clampf(zoom.x, 最小缩放, 最大缩放)
		zoom.y = clampf(zoom.y, 最小缩放, 最大缩放)
