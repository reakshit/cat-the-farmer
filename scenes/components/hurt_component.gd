class_name HurtComponent
extends Area2D

@export var tool: DataType.Tools = DataType.Tools.None

signal hurt



func _on_area_entered(area: Area2D) -> void:
	var hit_Component = area as HitComponent
	
	if tool == hit_Component.current_tool:
		hurt.emit(hit_Component.hitDamage)
		print(tool, hit_Component.current_tool)
