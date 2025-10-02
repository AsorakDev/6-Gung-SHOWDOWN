extends CharacterBody2D
class_name Player

@export var ignore_gravity: bool
@export var max_gravity: float

@onready var ray_cast_2d: RayCast2D = $RayCast2D

func _ready():
	pass

func _process(_delta: float) -> void:
	aim()

func _physics_process(delta: float) -> void:
	apply_gravity(delta)
	move_and_slide()
	
func apply_gravity(delta):
	if not ignore_gravity: 
		velocity.y = move_toward(velocity.y, max_gravity, delta * 1600)

func aim():
	ray_cast_2d.target_position = get_local_mouse_position()
