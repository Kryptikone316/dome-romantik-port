# Added to the ending screen by nodes.ini. The desktop game has nothing to press here (you close the window); on this handheld
# START takes you back to the title screen, from where a new game can be started. Your game file is not changed.
extends Node2D

var age = 0.0
var done = false
var hint = null

func _ready():
	set_process(true)
	set_process_input(true)

func _process(delta):
	age += delta
	if hint == null and age > 10.0:
		var layer = CanvasLayer.new()
		layer.layer = 50
		hint = Label.new()
		hint.theme = load("res://theme/theme.tres")
		hint.text = "START: back to the title"
		hint.anchor_left = 1.0
		hint.anchor_right = 1.0
		hint.margin_left = -520.0
		hint.margin_right = -24.0
		hint.margin_top = 8.0
		hint.align = Label.ALIGN_RIGHT
		layer.add_child(hint)
		add_child(layer)

func _input(event):
	if done or age < 3.0:
		return
	if event is InputEventKey and event.pressed and not event.echo and event.scancode == KEY_P:
		done = true
		get_node("/root/StageManager").startStage("game/title/title")
