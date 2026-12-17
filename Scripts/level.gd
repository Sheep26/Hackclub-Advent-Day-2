extends Node2D

@export var playerSpawnPos: Node2D
@export var playerScene: PackedScene

@export var pipeScene: PackedScene
@export var pipeSpacing: int
@export var pipeSpawnAread: int
@export var pipeGapYMin: int
@export var pipeGapYMax: int

@export var camera: Camera2D
@export var scoreText: RichTextLabel

var next_pipe_x = 600.0
var pipe_list = []

var playuh: Playuh
var playerScore = 0

func _ready() -> void:
	playuh = playerScene.instantiate()
	playuh.global_position = playerSpawnPos.global_position

	add_child(playuh)

func _process(_delta: float) -> void:
	while next_pipe_x < playuh.position.x + pipeSpawnAread:
		spawn_pipe(next_pipe_x)
		next_pipe_x += pipeSpacing

	if pipe_list.size() > 0 and pipe_list[0].position.x < playuh.position.x - 1000.0:
		pipe_list.pop_front().queue_free()

func _physics_process(_delta: float) -> void:
	if playuh == null:
		return

	camera.global_position.x = lerpf(global_position.x, playuh.global_position.x, 1)
	camera.global_position.y = 0

func spawn_pipe(x: float) -> void:
	var pipes = pipeScene.instantiate()
	pipes.position = Vector2(x, randf_range(pipeGapYMin, pipeGapYMax))

	add_child(pipes)
	pipe_list.append(pipes)

func kill():
	get_tree().change_scene_to_file("res://Scenes/uded.tscn")

func score():
	playerScore += 1
	scoreText.text = str(playerScore)
