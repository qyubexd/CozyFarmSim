extends Node2D

var walkable_layers: Array[TileMapLayer] = []
@onready var collider = $"../CollisionShape2D"

func _ready() -> void:
	for n in get_tree().get_nodes_in_group("walkable"):
		if n is TileMapLayer:
			walkable_layers.append(n)

func can_walk(pos: Vector2, offset: Vector2) -> bool:
	var shape = collider.shape
	var half_size = shape.size / 2.0

	var points = [
		Vector2(-half_size.x, -half_size.y),
		Vector2(half_size.x, -half_size.y),
		Vector2(-half_size.x, half_size.y),
		Vector2(half_size.x, half_size.y)
	]

	for point in points:
		var world_point = pos + point + offset
		var walkable = false
		
		for tilemap in walkable_layers:
			var cell = tilemap.local_to_map(tilemap.to_local(world_point))

			if tilemap.get_cell_source_id(cell) != -1:
				walkable = true
				break
			
		if not walkable:
			return false

	return true
