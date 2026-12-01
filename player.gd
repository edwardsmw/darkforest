extends CharacterBody3D

@export var crouch_speed := 5
@export var walk_speed := 8
@export var sprint_speed := 15
@export var jump_vel := 6

var flashlight_on
var MOUSE_SENSITIVITY = 0.01
var camera

var door_interact = false

var sfxPlaying = false


func play_footstep():
	if is_on_floor():
		sfxPlaying = true
		$AudioStreamPlayer3D.stream = Vars.sfx_footstep
		$AudioStreamPlayer3D.play()
		await $AudioStreamPlayer3D.finished
		sfxPlaying = false
		

func _ready():
	flashlight_on = false
	$Head/Camera3D/flashlight.visible = flashlight_on

func get_move_speed():
	if Input.is_action_pressed("sprint"):
		return sprint_speed
	
	return walk_speed

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("flashlight"):
		flashlight_on = !flashlight_on
		$Head/Camera3D/flashlight.visible = flashlight_on
	
	if Input.is_action_just_pressed("interact"):
		if door_interact:
			if get_tree().current_scene.name == "Node3D":
				$AudioStreamPlayer3D.stream = Vars.sfx_dooropen
				$AudioStreamPlayer3D.play()
				await $AudioStreamPlayer3D.finished
				get_tree().change_scene_to_file("res://house_interior.tscn")
			elif get_tree().current_scene.name == "HouseInterior":
				$AudioStreamPlayer3D.stream = Vars.sfx_doorclose
				$AudioStreamPlayer3D.play()
				await $AudioStreamPlayer3D.finished
				get_tree().change_scene_to_file("res://node_3d.tscn")
				
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_vel

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * get_move_speed()
		velocity.z = direction.z * get_move_speed()
		if !sfxPlaying:
			play_footstep()
	else:
		velocity.x = move_toward(velocity.x, 0, get_move_speed())
		velocity.z = move_toward(velocity.z, 0, get_move_speed())
		
	move_and_slide()
	
func _unhandled_input(event):
	

	if event is InputEventMouseButton:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	elif event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		
	if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
			$Head/Camera3D.rotate_x(-event.relative.y * MOUSE_SENSITIVITY)
			$Head/Camera3D.rotation.x = clamp($Head/Camera3D.rotation.x, deg_to_rad(-90), deg_to_rad(90))



func _on_area_3d_body_entered(body: Node3D) -> void:
	door_interact = true


func _on_area_3d_body_exited(body: Node3D) -> void:
	door_interact = false


func _on_area_3d_interior_body_entered(body: Node3D) -> void:
	door_interact = true


func _on_area_3d_interior_body_exited(body: Node3D) -> void:
	door_interact = false
	
	
	
