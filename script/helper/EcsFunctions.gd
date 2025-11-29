class_name EcsClassFunctions
extends Node

#@warning_ignore("untyped_declaration")
func getOneEntityWithComponentType(nodeType: RefCounted, entityNode: Node) -> Node:
	var returnChildNode: Node

	if entityNode:
		for x in range(entityNode.get_child_count()):
			var child: Node = entityNode.get_child(x)

			for y in range(child.get_child_count()):
				var childComponent: Node = child.get_child(y)
				if is_instance_of(childComponent, nodeType):
					returnChildNode = child
					break
				
	return returnChildNode

	
#@warning_ignore("untyped_declaration")
func getEntitiesWithComponentType(nodeType: RefCounted, entityNode: Node) -> Array[Node]:
	var returnChildNodeList: Array[Node]

	if entityNode:
		for x: int in range(entityNode.get_child_count()): # entity level
			var child: Node = entityNode.get_child(x)
			for y: int in range(child.get_child_count()): # components level
				var childComponent: Node = child.get_child(y)
				if is_instance_of(childComponent, nodeType):
					returnChildNodeList.append(child)
					break
				
	return returnChildNodeList


#@warning_ignore("untyped_declaration")
func getEntitiesWithMultipleComponentType(nodeType: Array[RefCounted], entityNode: Node) -> Array[Node]:
	var returnChildNodeList: Array[Node]

	if entityNode:
		for x: int in range(entityNode.get_child_count()): # entity level
			var child: Node = entityNode.get_child(x)
			var isConditionMetForEachCase: Array[bool] = []
			var allConditionMet: bool = true

			for condition in nodeType:
				var foundCondition:bool = false
				for y: int in range(child.get_child_count()): # components level
					var childComponent: Node = child.get_child(y)
					if is_instance_of(childComponent, condition):
						foundCondition = true
						break
				isConditionMetForEachCase.append(foundCondition)
				
			if false in isConditionMetForEachCase:
				allConditionMet = false
			else:
				allConditionMet = true
				
			if allConditionMet and len(isConditionMetForEachCase) >= 1:
				returnChildNodeList.append(child)
				 
	return returnChildNodeList


#@warning_ignore("untyped_declaration")
func getComponent(currNode: Node, componentType: RefCounted) -> Node:
	for component: Node in currNode.get_children():
		if is_instance_of(component, componentType):
			return component
	return null
