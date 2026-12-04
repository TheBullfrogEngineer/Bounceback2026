extends Control


@onready var panels: Control = $Panels
@onready var main_buttons: Control = $MainButtons
@onready var menu_label: Label = $MenuLabel
@onready var play_panel: Panel = $Panels/PlayPanel
@onready var volume_panel: Panel = $Panels/VolumePanel
@onready var settings_panel: Panel = $Panels/SettingsPanel
@onready var settings_button: TextureButton = $MainButtons/SettingsButton
@onready var volume_button: TextureButton = $MainButtons/VolumeButton
@onready var play_button: TextureButton = $MainButtons/PlayButton
@onready var back_sfx: AudioStreamPlayer2D = $SfxUiBack
@onready var error_sfx: AudioStreamPlayer2D = $SfxUiError
@onready var hover_sfx: AudioStreamPlayer2D = $SfxUiHover
@onready var select_sfx: AudioStreamPlayer2D = $SfxUiSelect

@export var shake: float = 4.0
@export var min_offset: float = 2.0
@export var max_offset: float = 15.0
@export var master_audio_bus: String
@export var music_audio_bus: String
@export var sfx_audio_bus: String


var hovered_button: TextureButton = null
## Bumped on every new shake so any older loop still awaiting can tell it is stale.
var shake_token: int = 0
var rand_offset: Vector2
var this: TextureButton
var z: int = 0
var selected: TextureButton
var element: int
var master_bus_id
var music_bus_id
var sfx_bus_id

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	play_panel.visible = true
	volume_panel.visible = false
	settings_panel.visible = false
	selected = play_button


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if selected != null:
		selected.button_pressed = true



func visible(element) -> void:
	for i in range(0, panels.get_children().size()):
		panels.get_child(i).visible = false
	panels.get_child(element).visible = true


func _on_start_button_pressed() -> void:
	back_sfx.play()
	get_tree().change_scene_to_file("res://Levels/Lobby/Lobby.tscn")



func _on_master_slider_value_changed(value: float) -> void:
	var db = linear_to_db(value)
	AudioServer.set_bus_volume_db(master_bus_id, db)


func _on_sfx_slider_value_changed(value: float) -> void:
	var db = linear_to_db(value)
	AudioServer.set_bus_volume_db(sfx_bus_id, db)


func _on_music_slider_value_changed(value: float) -> void:
	var db = linear_to_db(value)
	AudioServer.set_bus_volume_db(music_bus_id, db)







func _on_start_button_mouse_entered() -> void:
	hover_sfx.play()

func _on_intro_finished() -> void:
	$Loop.play()



func _on_play_button_mouse_entered() -> void:
	hover_sfx.play()
	play_button.self_modulate.a = 1


func _on_play_button_mouse_exited() -> void:
	play_button.self_modulate.a = 0.59


func _on_settings_button_pressed() -> void:
	select_sfx.play()
	selected = settings_button
	element = selected.get_index()
	visible(element)
	settings_button.self_modulate.a = 1
	play_button.scale.x = 0.415
	play_button.scale.y = 0.415
	settings_button.scale.x = 0.455
	settings_button.scale.y = 0.455
	volume_button.scale.x = 0.415
	volume_button.scale.y = 0.415


func _on_settings_button_mouse_entered() -> void:
	hover_sfx.play()
	settings_button.self_modulate.a = 1


func _on_settings_button_mouse_exited() -> void:
	hover_sfx.play()
	settings_button.self_modulate.a = 0.59
	


func _on_play_button_pressed() -> void:
	select_sfx.play()
	selected = play_button
	element = selected.get_index()
	visible(element)
	play_button.self_modulate.a = 1
	play_button.scale.x = 0.455
	play_button.scale.y = 0.455
	settings_button.scale.x = 0.415
	settings_button.scale.y = 0.415
	volume_button.scale.x = 0.415
	volume_button.scale.y = 0.415


func _on_volume_button_pressed() -> void:
	select_sfx.play()
	selected = volume_button
	element = selected.get_index()
	visible(element)
	settings_button.scale.x = 0.415
	settings_button.scale.y = 0.415
	play_button.scale.x = 0.415
	play_button.scale.y = 0.415
	volume_button.scale.x = 0.455
	volume_button.scale.y = 0.455


func _on_volume_button_mouse_entered() -> void:
	hover_sfx.play()
	volume_button.self_modulate.a = 1


func _on_volume_button_mouse_exited() -> void:
	hover_sfx.play()
	volume_button.self_modulate.a = 0.59
