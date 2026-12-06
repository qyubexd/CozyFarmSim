extends Node2D

@onready var Ground := %Ground
@onready var Dirt := %"Ground/Dirt"
@export var crop_scene : PackedScene
@export var item_scene : PackedScene
@onready var ItemsNode := $"../DroppedItems"
@onready var timer := $Timer

var sown_cells: Dictionary[Vector2i, Node2D] = {}

func _ready() -> void:
	Ground.farm.connect(_on_farm)

func _on_farm(cell):
	
	if sown_cells.has(cell):
		return
	
	var crop = crop_scene.instantiate()
	add_child(crop)
	crop.set_meta("can_hurt", true)
	crop.set_meta("can_harvest", false)
	crop.global_position = Dirt.to_global(Dirt.map_to_local(cell))
	
	crop.body_entered.connect(_on_crop_stepped_on.bind(cell))
	
	sown_cells[cell] = crop

func _on_crop_stepped_on(_body: Node2D, cell: Vector2i) -> void:
	var crop: Node2D = sown_cells.get(cell, null)
	if crop == null:
		return   # already removed this frame, ignore duplicate signals
		
	if not crop.get_meta("can_hurt") and not crop.get_meta("can_harvest"):
		return
	
	if crop.get_meta("can_harvest"):
		var item := item_scene.instantiate()
		item.global_position = crop.global_position
		ItemsNode.add_child(item)
	
	sown_cells.erase(cell)
	crop.queue_free()

func _on_timer_timeout() -> void:
	for crop in get_children():
		if crop.name == "Timer":
			continue
		var sprite : Sprite2D = crop.get_node("Sprite2D")
		
		# stages of the crop
		if sprite.frame in [1, 2, 3, 7, 8, 9]:
			sprite.frame += 1
		
		# Prevent crop from dying if not in stage 1
		if crop.get_meta("can_hurt") == true:
			crop.set_meta("can_hurt", false);
		
		if sprite.frame in [3, 9]:
			crop.set_meta("can_harvest", true)
