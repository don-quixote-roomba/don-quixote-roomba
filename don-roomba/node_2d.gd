extends Node2D

@export var walk_speed: float = -60.0 
@export var bottom_offset: float = 0.0 
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var exact_x: float = 0.0
var screen_rect: Rect2i

func _ready() -> void:
	var win := get_window()
	screen_rect = DisplayServer.screen_get_usable_rect()
	
	# Calculate Don Roomba's exact scaled pixel size
	var tex := sprite.sprite_frames.get_frame_texture("default", 0)
	var pet_w := int(tex.get_width() * sprite.scale.x)
	var pet_h := int(tex.get_height() * sprite.scale.y)
	
	
	win.content_scale_mode = Window.CONTENT_SCALE_MODE_DISABLED
	
	
	win.size = Vector2i(pet_w, pet_h)
	win.transparent = true
	get_viewport().transparent_bg = true
	
	
	sprite.position = Vector2(pet_w / 2.0, pet_h / 2.0)
	sprite.flip_h = walk_speed > 0
	
	
	exact_x = screen_rect.position.x + (screen_rect.size.x / 2.0)
	win.position = Vector2i(int(exact_x), screen_rect.position.y + screen_rect.size.y - pet_h - int(bottom_offset))

func _process(delta: float) -> void:
	var win := get_window()
	exact_x += walk_speed * delta
	
	var left_edge := float(screen_rect.position.x - win.size.x)
	var right_edge := float(screen_rect.position.x + screen_rect.size.x)
	
	
	if walk_speed > 0 and exact_x > right_edge:
		exact_x = left_edge
	elif walk_speed < 0 and exact_x < left_edge:
		exact_x = right_edge
		
	win.position.x = int(exact_x)

	
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().quit()
