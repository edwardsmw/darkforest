extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.rotation.y += 0.01

func _physics_process(delta):
	var bodies = $StaticBody3D.get_overlapping_bodies()
	for body in bodies:
		if body.name == "Player":
			self.queue_free()
	
