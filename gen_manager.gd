extends Node

var PiercingFlamePrefab = preload("res://piercing_flame.tscn")

@export var clustersToPlace : int = 20;
## how high/low a cluster's center can be
@export var heightRange : float = 50;
@export var maxHorizDist : float = 1000;
@export var minHorizDist : float = 150;
@export var clusterMaxRadius : float = 50;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var angleFromOrigin = 200;
	var dist = minHorizDist;
	
	for i in clustersToPlace:
		
		
		var height = (randf() - 0.5) * 2 * heightRange;
		
		angleFromOrigin += 76;
		dist += (maxHorizDist - minHorizDist)/clustersToPlace;
		
		var horizontalPos = Vector2(dist, 0).rotated(deg_to_rad(angleFromOrigin))
		#var horizontalPos : Vector2 = _random_inside_unit_circle()
		#horizontalPos *= maxHorizDist;
		
		#if horizontalPos.length() < minHorizDist:
			#continue
		
		
		for j in 3:
			
			var pf = PiercingFlamePrefab.instantiate()
			add_child(pf)
			
			var pos : Vector3 = Vector3(horizontalPos.x, height, horizontalPos.y);
			
			pos += random_on_unit_sphere() * clusterMaxRadius;
			
			pf.global_position = pos;
		


func _random_inside_unit_circle() -> Vector2:
	var theta : float = randf() * 2 * PI
	return Vector2(cos(theta), sin(theta)) * sqrt(randf())


func random_on_unit_sphere() -> Vector3:
	var x1 = randf_range (-1, 1)
	var x2 = randf_range (-1, 1)
	while x1*x1 + x2*x2 >= 1:
		x1 = randf_range(-1, 1)
		x2 = randf_range(-1, 1)
	var random_pos_on_unit_sphere = Vector3 (
	2 * x1 * sqrt(1 - x1*x1 - x2*x2),
	2 * x2 * sqrt(1 - x1*x1 - x2*x2),
	1 - 2 * (x1*x1 + x2*x2))
	return random_pos_on_unit_sphere
