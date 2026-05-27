extends CharacterBody2D

@export var auto_scale_enabled := true
@export var speed := 700.0
@export var vertical_speed_multiplier := 1.0  # 1.0 = velocidade normal
var target_pos := Vector2.INF
var moving := false
var facing_right := true
enum State { IDLE, WALK }
var state = State.IDLE

@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var sprite_idle: Sprite2D = $PlayerIdle        # PNG único (idle)
@onready var skeleton: Skeleton2D = $Skeleton2D          # Rig com ossos

@export var min_scale := 0.0  # menor tamanho (lá em cima)
@export var max_scale := 0.2   # maior tamanho (lá embaixo)
@export var min_y := 0.0       # limite superior da cena
@export var max_y := 500.0     # limite inferior da cena
# Para escala horizontal
@export var min_x := 0.0       # limite esquerdo da cena
@export var max_x := 1000.0    # limite direito da cena
@export var min_scale_x := 0.0 # menor tamanho (esquerda)
@export var max_scale_x := 0.2 # maior tamanho (direita)
@export var scale_exponent := 1.0 # >1 aumenta contraste embaixo, <1 em cima

func set_scale_range(p_min_y: float, p_max_y: float, p_min_scale: float = -1.0, p_max_scale: float = -1.0) -> void:
	"""Configura os limites de escala vertical para o jogador.
	Se p_min_scale ou p_max_scale forem negativos, os valores exportados atuais são mantidos."""
	min_y = p_min_y
	max_y = p_max_y
	if p_min_scale >= 0.0:
		min_scale = p_min_scale
	if p_max_scale >= 0.0:
		max_scale = p_max_scale
	# aplicar escala imediatamente
	_apply_auto_scale()

func _apply_auto_scale() -> void:
	if not auto_scale_enabled:
		return
	var denom_y = max_y - min_y
	var denom_x = max_x - min_x
	if denom_y == 0:
		denom_y = 0.0001
	if denom_x == 0:
		denom_x = 0.0001
	var t_y = clamp((global_position.y - min_y) / denom_y, 0.0, 1.0)
	var t_x = clamp((global_position.x - min_x) / denom_x, 0.0, 1.0)
	# aplicar exponenciação para aumentar a variação visual
	if scale_exponent != 1.0:
		t_y = pow(t_y, scale_exponent)
		t_x = pow(t_x, scale_exponent)
	var scale_y = lerp(min_scale, max_scale, t_y)
	var scale_x = lerp(min_scale_x, max_scale_x, t_x)
	# Combinar os dois efeitos (média)
	var scale_val = (scale_y + scale_x) / 2.0
	scale = Vector2(scale_val, scale_val)
func _ready():
	_show_idle()

func _input(event):
	
	if event is InputEventMouseButton:
		# Quando soltar o botão, parar de mover
		_show_walk()
		if event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
			moving = false
			velocity = Vector2.ZERO
			_show_idle()
			

func _physics_process(delta):
	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	if direction != Vector2.ZERO:
		direction.y *= vertical_speed_multiplier
		velocity = direction * speed

		# virar sprite
		if direction.x > 0.1 and not facing_right:
			facing_right = true
			sprite_idle.flip_h = false
			skeleton.scale.x = -1
		elif direction.x < -0.1 and facing_right:
			facing_right = false
			sprite_idle.flip_h = true
			skeleton.scale.x = 1

		if state != State.WALK:
			_show_walk()
			state = State.WALK
	else:
		velocity = Vector2.ZERO
		if state != State.IDLE:
			_show_idle()
			state = State.IDLE

	move_and_slide()
# ---- Funções auxiliares ----
func _show_idle():
	sprite_idle.visible = true
	skeleton.visible = false
	anim.play("idle")

func _show_walk():
	sprite_idle.visible = false
	skeleton.visible = true
	anim.play("walk")
	
func _process(_delta):
	if auto_scale_enabled:
		_apply_auto_scale()
