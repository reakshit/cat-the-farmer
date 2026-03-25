class_name ColleactableComponent
extends Area2D

@export var collectable_Name: String


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		print("collected")
		get_parent().queue_free()
