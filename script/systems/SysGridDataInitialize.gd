class_name SysClassGridDataInitialize
extends Node

@onready var entityNode: Node = get_node("/root/Node3D/mainNode/entities")
const Grid = preload("res://script/components/grid.gd")


func generateBaseNode(xPos: int, yPos: int) -> Node:
	var newGridNode: Node

	newGridNode = Node.new()
	newGridNode.name = "Grid_%d_%d" % [xPos, yPos]

	return newGridNode


func generateGridComponent(xPos: int, yPos: int) -> GridClass:
	var gridComponent: GridClass

	gridComponent = Grid.new()
	gridComponent.name = "Grid"
	gridComponent.x = xPos
	gridComponent.y = yPos

	return gridComponent


func _ready() -> void:
	var grid_size: int = 3
	for xPos in range(grid_size):
		for yPos in range(grid_size):
			var newGridNode: Node
			var gridComponent: GridClass

			newGridNode = generateBaseNode(xPos, yPos)
			gridComponent = generateGridComponent(xPos, yPos)

			entityNode.add_child(newGridNode)
			newGridNode.add_child(gridComponent)
