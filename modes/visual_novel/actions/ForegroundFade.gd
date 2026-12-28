class_name VNForegroundFade
extends VNForegroundAction

@export_enum("fade_in", "fade_out") var type: String
@export_range(0.0, 60.0) var fade_time: float = 3.0
