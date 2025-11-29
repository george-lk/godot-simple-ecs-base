class_name SysClassGridRenderInitialize
extends Node

@onready var entityNode: Node = get_node("/root/Node3D/mainNode/entities")
var EscHelperFunctions: EcsClassFunctions = preload("res://script/helper/EcsFunctions.gd").new()
const Grid = preload("res://script/components/grid.gd")
var processDone: bool = false


func generateMesh(xPos: int, yPos: int, xSize: float, ySize: float) -> MeshInstance3D:
	var cube: MeshInstance3D = MeshInstance3D.new()
	var box: BoxMesh = BoxMesh.new()
	box.size = Vector3(xSize, 1, ySize)
	cube.position = Vector3(xPos * xSize, 0, yPos * ySize)
	cube.mesh = BoxMesh.new()
	cube.name = "GridMesh_%d_%d" % [xPos, yPos]

	return cube


func _physics_process(_delta: float) -> void:    
	if not processDone and Engine.get_process_frames() % 2:
		
		var gridSize: float = 2.0 # Size of each cube
		var allGridEntities: Array[Node] = EscHelperFunctions.getEntitiesWithComponentType(GridClass, entityNode)
		for gridEntity in allGridEntities:
			var gridComponent: Node = EscHelperFunctions.getComponent(gridEntity, GridClass)
			var gridMesh: MeshInstance3D = generateMesh(gridComponent.x, gridComponent.y, gridSize, gridSize)
			
			gridEntity.add_child(gridMesh)

			processDone = true
