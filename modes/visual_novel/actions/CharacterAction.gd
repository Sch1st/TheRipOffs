class_name VNCharacterAction
extends VNAction

@export_enum("translate", "shake", "jump") var type: String
@export var character: String
@export_range(0.0, 1.0) var payload: float = 0.5
