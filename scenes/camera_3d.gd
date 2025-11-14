extends Camera3D

@export var maxPan: float = 30
@export var sens: float = 0.1
@export var speed: float = 5.0
@export var maxPanX = 30

var canMove: bool = false
var defaultRotationY = 0.0
var targetRotationY = 0.0
var defaultRotationX = 0.0
var targetRotationX = 0.0


var defaultZoom = 75.0
var targetZoom = 30.0
var zoomSpeed = 8.0

var targetFOV = 75.0

var zooming: bool = false
var mouseZoomOffset: Vector2 = Vector2.ZERO

func _ready() -> void:
	rotation = Vector3(-0.121377, -3.110885, 0.0)

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fly_in":
		canMove = true
		defaultRotationY = rotation_degrees.y
		defaultRotationX = rotation_degrees.x

func _input(event: InputEvent) -> void:
	if canMove and event is InputEventMouseMotion:
		targetRotationY -= event.relative.x * sens
		targetRotationY = clamp(targetRotationY, -maxPan, maxPan)
		targetRotationX -= event.relative.y * sens
		targetRotationX = clamp(targetRotationX, -maxPanX, 0)

	if canMove and event is InputEventMouseButton and event.button_index == 2 :
		if event.pressed:
			zooming = true
			targetFOV = targetZoom
			maxPan = 60
			mouseZoomOffset = _compute_centering_offset()
		else:
			maxPan = 30
			zooming = false
			targetFOV = defaultZoom

func _process(delta: float) -> void:
	if canMove:
		var currentY = rotation_degrees.y
		var newY = lerp(currentY, defaultRotationY + targetRotationY + mouseZoomOffset.y, delta * speed)
		rotation_degrees.y = newY
		
		var currentX = rotation_degrees.x
		var newX = lerp(currentX, defaultRotationX + targetRotationX + mouseZoomOffset.x, delta * speed)
		rotation_degrees.x = newX

		fov = lerp(fov, targetFOV, clamp(delta * zoomSpeed, 0, 1))


func _compute_centering_offset() -> Vector2:
	var vp = get_viewport().get_visible_rect()
	var mp = get_viewport().get_mouse_position()
	if vp.size.x == 0 or vp.size.y == 0:
		return Vector2.ZERO

	var offset = Vector2(
		(mp.x - vp.size.x / 2) / (vp.size.x / 2),
		(mp.y - vp.size.y / 2) / (vp.size.y / 2)
	)
	offset.x = clamp(offset.x, -1, 1)
	offset.y = clamp(offset.y, -1, 1)

	var yawOffset = -offset.x * (maxPan * 0.5)   
	var pitchOffset = -offset.y * (maxPanX * 0.5) 

	return Vector2(yawOffset, pitchOffset)
