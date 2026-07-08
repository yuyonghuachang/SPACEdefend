extends GutTest

## 摄像头 WASD 移动 + 滚轮缩放 的单元测试

var 摄像头: Camera2D

# --------------------------------------------------------------------------
# 夹具
# --------------------------------------------------------------------------

func before_each() -> void:
	var 脚本 := load("res://游戏场景/工厂/摄像头.gd")
	摄像头 = 脚本.new() as Camera2D
	摄像头.移动速度 = 100.0
	摄像头.缩放速度 = 0.2
	摄像头.最小缩放 = 0.3
	摄像头.最大缩放 = 3.0
	add_child(摄像头)


func after_each() -> void:
	# 清理 Input 按键状态
	for 键 in [KEY_W, KEY_S, KEY_A, KEY_D]:
		var 弹起 := InputEventKey.new()
		弹起.keycode = 键
		弹起.pressed = false
		Input.parse_input_event(弹起)


# --------------------------------------------------------------------------
# 辅助方法
# --------------------------------------------------------------------------

## 模拟一次鼠标滚轮事件，直接调用 _input
func _模拟滚轮(按键索引: int) -> void:
	var 事件 := InputEventMouseButton.new()
	事件.button_index = 按键索引
	事件.pressed = true
	摄像头._input(事件)


## 模拟按键并调用 _process，通过直接发送事件到 Input 系统
func _模拟按键移动(键码: int, delta: float = 1.0) -> Vector2:
	var 原位置 := 摄像头.position

	var 按下 := InputEventKey.new()
	按下.keycode = 键码
	按下.pressed = true
	Input.parse_input_event(按下)

	摄像头._process(delta)

	var 弹起 := InputEventKey.new()
	弹起.keycode = 键码
	弹起.pressed = false
	Input.parse_input_event(弹起)

	return 摄像头.position - 原位置


# --------------------------------------------------------------------------
# 缩放测试（直接调用 _input，稳定可靠）
# --------------------------------------------------------------------------

func test_缩放_滚轮向上放大() -> void:
	var 原值 := 摄像头.zoom.x
	_模拟滚轮(MOUSE_BUTTON_WHEEL_UP)
	assert_gt(摄像头.zoom.x, 原值, "滚轮向上后 zoom.x 应增大（放大）")


func test_缩放_滚轮向下缩小() -> void:
	# 先放大一点再缩小，避免缩到下限
	_模拟滚轮(MOUSE_BUTTON_WHEEL_UP)
	_模拟滚轮(MOUSE_BUTTON_WHEEL_UP)
	var 原值 := 摄像头.zoom.x
	_模拟滚轮(MOUSE_BUTTON_WHEEL_DOWN)
	assert_lt(摄像头.zoom.x, 原值, "滚轮向下后 zoom.x 应减小（缩小）")


func test_缩放_不超过上限() -> void:
	摄像头.zoom = Vector2.ONE * 2.9
	_模拟滚轮(MOUSE_BUTTON_WHEEL_UP)
	assert_lte(摄像头.zoom.x, 摄像头.最大缩放, "zoom.x 不应超过最大缩放")
	assert_lte(摄像头.zoom.y, 摄像头.最大缩放, "zoom.y 不应超过最大缩放")


func test_缩放_不低于下限() -> void:
	摄像头.zoom = Vector2.ONE * 0.4
	_模拟滚轮(MOUSE_BUTTON_WHEEL_DOWN)
	assert_gte(摄像头.zoom.x, 摄像头.最小缩放, "zoom.x 不应低于最小缩放")
	assert_gte(摄像头.zoom.y, 摄像头.最小缩放, "zoom.y 不应低于最小缩放")


func test_缩放_上下限夹紧() -> void:
	# 极限放大后应被 clamp 到最大值
	摄像头.zoom = Vector2.ONE * 999.0
	_模拟滚轮(MOUSE_BUTTON_WHEEL_UP)
	assert_almost_eq(摄像头.zoom.x, 摄像头.最大缩放, 0.001, "极限放大后应被夹紧到最大缩放")


func test_缩放_零速度不变化() -> void:
	摄像头.缩放速度 = 0.0
	var 原值 := 摄像头.zoom.x
	_模拟滚轮(MOUSE_BUTTON_WHEEL_UP)
	assert_eq(摄像头.zoom.x, 原值, "缩放速度为 0 时 zoom 不应变化")


# --------------------------------------------------------------------------
# 移动测试
# 注意：GUT 测试环境中 Input.parse_input_event() 可能无法更新
# Input.is_key_pressed() 的状态（因为缺少主循环处理），因此移动测试
# 只覆盖不依赖实际按键状态的逻辑：零速度、无按键。
# WASD 完整方向测试需通过集成测试（运行项目）验证。
# --------------------------------------------------------------------------

func test_移动_零速度不移动() -> void:
	摄像头.移动速度 = 0.0
	_模拟按键移动(KEY_D)
	assert_eq(摄像头.position.length(), 0.0, "移动速度为 0 时不应移动")


func test_移动_无按键不移动() -> void:
	var 原位置 := 摄像头.position
	摄像头._process(1.0)
	assert_eq(摄像头.position, 原位置, "无按键时位置不应变化")
