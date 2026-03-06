extends Node2D

@onready var label_pongs = $Pong
@onready var ball = $Ball
@onready var tutorial = $Tutorial

func _process(_delta: float) -> void:
	
	if ball.started:
		label_pongs.visible = true
		tutorial.visible = false
		
	label_pongs.text = str(ball.pong)


func _on_hole_body_entered(_body: Node2D) -> void:
	get_tree().reload_current_scene()
