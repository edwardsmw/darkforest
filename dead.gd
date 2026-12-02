extends Control

func _ready():
	$AudioStreamPlayer2D.volume_db -= 5
	$AudioStreamPlayer2D.stream = Vars.sfx_explosion
	$AudioStreamPlayer2D.play()
