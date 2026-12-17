extends Node2D
var pontos: int = 0
@onready var player: AudioStreamPlayer = $AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$FatTeto.pressed.connect(on_teto_clicked)

func on_teto_clicked() -> void:
	pontos += 1
	$Label.text = str(pontos)
	player.play()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
