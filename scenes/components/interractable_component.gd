class_name InteractableComponent
extends Area2D

signal Interactable_actived
signal Interactable_deactived	


func _on_body_entered(body: Node2D) -> void:
	Interactable_actived.emit()


func _on_body_shape_exited(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	Interactable_deactived.emit()
