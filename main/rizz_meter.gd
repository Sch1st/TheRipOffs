extends Control
class_name RizzMeter

@onready var progress_bar: ProgressBar = $ProgressBar
@export var rizz_meter_value: int

func _ready() -> void:
	progress_bar.value = rizz_meter_value

func showRizzMeterValue():
	return rizz_meter_value

func increaseRizzMeter(value):
	rizz_meter_value += value
	progress_bar.value = rizz_meter_value
	return rizz_meter_value
	
func decreaseRizzMeter(value):
	progress_bar.value -= value
	rizz_meter_value = rizz_meter_value
	return rizz_meter_value
