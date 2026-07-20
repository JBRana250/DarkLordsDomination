extends Camera2D

@export var cam_speed: int

func _ready() -> void:
	set_process(false)

func _process(delta: float) -> void:
	if Input.is_action_pressed("PanCameraUp"):
		self.position.y -= cam_speed * delta
	if Input.is_action_pressed("PanCameraDown"):
		self.position.y += cam_speed * delta

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_released("PanCameraUp") or Input.is_action_just_released("PanCameraDown"):
		set_process(false)
		
	if Input.is_action_pressed("PanCameraUp"):
		set_process(true)
	if Input.is_action_pressed("PanCameraDown"):
		set_process(true)
