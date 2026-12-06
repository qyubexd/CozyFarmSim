extends Node2D

@onready var Dirt := $Dirt
signal farm(cell)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Grass.add_to_group("walkable")
	$Bridge.add_to_group("walkable")

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var clicked_cell: Vector2i = Dirt.local_to_map(to_local(get_global_mouse_position()))

		# Check if this layer has a tile at the clicked cell
		if Dirt.get_cell_source_id(clicked_cell) != -1:
			farm.emit(clicked_cell)
			
