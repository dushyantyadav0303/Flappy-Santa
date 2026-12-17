extends ParallaxBackground

@onready var sky: Sprite2D = get_node("$sky")

const scroll_speed = 100

func _ready():
	sky . texture = load("res://Assest/bg.png"+ str(randi_range(1, 2)) + ".png")
	
func _process(delta):
	scroll_offset.x -= scroll_speed * delta
