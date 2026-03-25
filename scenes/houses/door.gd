extends StaticBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var interractable_component: InteractableComponent = $InterractableComponent

func _ready() -> void:
	interractable_component.Interactable_actived.connect(on_interactable_activated)
	interractable_component.Interactable_deactived.connect(on_interactable_deactivated)
	collision_layer=1

func on_interactable_activated() -> void:
	animated_sprite_2d.play("open_door")
	print("Door opened")
	collision_layer=2
	
func on_interactable_deactivated() -> void:
	animated_sprite_2d.play("close_door")
	print("Door closed")
	collision_layer=1
