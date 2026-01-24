extends CharacterBody2D
@onready var target=$"../../Guy"
const speed=300
func _physics_process(_delta: float) -> void:
	var direction=(target.position-position).normalized()
	velocity=direction*speed
	look_at(target.position)
	move_and_slide()


func _on_owchie_owch_area_entered(area: Area2D) -> void:
	if area == $Collide:return
	pass # Replace with function body.
