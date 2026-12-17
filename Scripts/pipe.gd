extends Node2D

func _on_score_body_entered(body: Node2D) -> void:
	if body is Playuh:
		get_tree().current_scene.call('score')

func _on_bottom_body_entered(body: Node2D) -> void:
	if body is Playuh:
		get_tree().current_scene.call('kill')

func _on_top_body_entered(body: Node2D) -> void:
	if body is Playuh:
		get_tree().current_scene.call('kill')
