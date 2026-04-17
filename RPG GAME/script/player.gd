extends CharacterBody2D

var speed = 100
var player_state
@export var inv: Inv
var bow_equiped = false
var bow_cooldown = true
var arrow = preload("res://scence/arrow.tscn")
var mouse_loc_from_player = null

func _physics_process(delta: float) -> void:
	mouse_loc_from_player = get_global_mouse_position() - self.position
	print(mouse_loc_from_player)
	
	var direction = Input.get_vector("left", "right", "up", "down")
	
	if direction.x == 0 and direction.y == 0:
		player_state = "idle"
	else:
		player_state = "walking"
		velocity = direction * speed
		move_and_slide()
	
	if Input.is_action_just_pressed("e"):
		bow_equiped = not bow_equiped  # Toggle bow equipped state
	
	var mouse_pos = get_global_mouse_position()
	$Marker2D.look_at(mouse_pos)
	
	if Input.is_action_just_pressed("left_mouse") and bow_equiped and bow_cooldown:
		bow_cooldown = false
		var arrow_instance = arrow.instantiate()
		arrow_instance.rotation = $Marker2D.rotation
		arrow_instance.global_position = $Marker2D.global_position
		add_child(arrow_instance)
		await get_tree().create_timer(0.4).timeout
		bow_cooldown = true

	play_anim(direction)

func play_anim(dir):
	if not bow_equiped:  # Play walking animations when bow is not equipped
		if player_state == "idle":
			$AnimatedSprite2D.play("idle")
		elif player_state == "walking":
			if dir.y == -1:
				$AnimatedSprite2D.play("n-walk")
			elif dir.x == 1:
				$AnimatedSprite2D.play("e-walk")
			elif dir.y == 1:
				$AnimatedSprite2D.play("s-walk")
			elif dir.x == -1:
				$AnimatedSprite2D.play("w-walk")

	if bow_equiped and player_state == "idle":  # Only play attack animations if idle
		if mouse_loc_from_player.x >= -25 and mouse_loc_from_player.x <= 25 and mouse_loc_from_player.y < 0:
			$AnimatedSprite2D.play("n-attack")
		elif mouse_loc_from_player.x > 0 and mouse_loc_from_player.y >= -25 and mouse_loc_from_player.y <= 25:
			$AnimatedSprite2D.play("e-attack")
		elif mouse_loc_from_player.x >= -25 and mouse_loc_from_player.x <= 25 and mouse_loc_from_player.y > 0:
			$AnimatedSprite2D.play("s-attack")
		elif mouse_loc_from_player.x < 0 and mouse_loc_from_player.y >= -25 and mouse_loc_from_player.y <= 25:
			$AnimatedSprite2D.play("w-attack")

func player():
	pass

func collect(item):
	inv.insert(item)
