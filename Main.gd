extends Node2D

@onready var Begin_Button: TextureButton = $Begin_Button
@onready var Player: CharacterBody2D = $Player
@onready var Opponent: CharacterBody2D = $Opponent
@onready var Ball: CharacterBody2D = $Ball
@onready var player_score_rect: TextureRect = $Score/HBoxContainer/Player_Score_Rect
@onready var opponent_score_rect: TextureRect = $Score/HBoxContainer/Opponent_Score_Rect
@onready var player_win_banner: TextureRect = $Winner_Banner/Player_Win_Banner
@onready var player_lose_banner: TextureRect = $Winner_Banner/Player_Lose_Banner

const SCORE_1 = preload("res://Assets/EPM-one.png")
const SCORE_2 = preload("res://Assets/EPM-two.png")
const SCORE_3 = preload("res://Assets/EPM-three.png")
const SCORE_4 = preload("res://Assets/EPM-four.png")
const SCORE_5 = preload("res://Assets/EPM-five.png")

var game_running = false
var player_score = 0
var opponent_score = 0

func _on_texture_button_pressed() -> void:
	
	Begin_Button.hide()
	Player.show()
	Opponent.show()
	Ball.show()
	
	game_running = true
	
	Ball.start_ball_movement()



func _on_opponent_goal_area_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		player_score += 1
		player_score_rect.texture = get_score_texture(player_score)
		if player_score == 5:
			get_winner()
		else:
			Ball.start_ball_movement()


func _on_player_goal_area_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		opponent_score += 1
		opponent_score_rect.texture = get_score_texture(opponent_score)
		if opponent_score == 5:
			get_winner()
		else:
			Ball.start_ball_movement()


func get_score_texture(score: int) -> Texture2D:
	match score:
		1: return SCORE_1
		2: return SCORE_2
		3: return SCORE_3
		4: return SCORE_4
		5: return SCORE_5
		_: return null

func get_winner():
	Player.hide()
	Opponent.hide()
	Ball.hide()
	
	if player_score == 5:
		player_win_banner.show()
		game_running = false
	else:
		player_lose_banner.show()
		game_running = false
