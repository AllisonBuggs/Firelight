extends Area3D

@export var mapToLoad : String = ""
@export var entranceUsed: String = ""

func interact():
		print(mapToLoad, entranceUsed)
		GlobalSignalBus.call_deferred("ChangeMap", mapToLoad, entranceUsed)
