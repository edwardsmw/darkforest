extends RigidBody3D

var direction
var base_velocity = 10

var sfxPlaying = false
func play_footstep():
	sfxPlaying = true
	$AudioStreamPlayer3D.stream = Vars.sfx_footstep
	$AudioStreamPlayer3D.play()
	await $AudioStreamPlayer3D.finished
	sfxPlaying = false

func _physics_process(delta: float) -> void:
	linear_velocity += get_gravity() * delta
		
	if ($"../Player".position - self.position):
		direction = ($"../Player".position - self.position).normalized()
		linear_velocity.x = direction.x * base_velocity
		linear_velocity.z = direction.z * base_velocity

	if !sfxPlaying:
		play_footstep()
		
	if get_colliding_bodies():	
		var bodies = get_colliding_bodies()
		for body in bodies:
			if body.name == "Player":
				get_tree().change_scene_to_file("res://dead.tscn")
			
	move_and_collide(linear_velocity * delta)
