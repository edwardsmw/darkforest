extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Vars.lastScene == "house":
		$AudioStreamPlayer3D.stream = Vars.sfx_doorclose
		$AudioStreamPlayer3D.play()
		await $AudioStreamPlayer3D.finished


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
