extends CanvasLayer

@onready var player: CharacterBody3D = $"../Player"
@onready var healthBar: ProgressBar = $Healthbar/ProgressBar
@onready var scrapBar: ProgressBar = $Scrapbar/ProgressBar


@onready var upgradeCards: Control = $UpgradeCards

var upgrades = ["1", "2", "3"]
var upgradeDesc = ["aaaa", "bbb", "cccc"]

#var cardUpgrade = []


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	healthBar.value = lerp(healthBar.value, player.health, delta * 4)
	scrapBar.value = lerp(scrapBar.value, float(player.scrap), delta * 4)
	
	player.mouseLocked = upgradeCards.visible
	
	
func showUpgrades() -> void:
	for card in upgradeCards.get_children():
		randomizeCard(card)
		
	
	upgradeCards.visible = true
	
func randomizeCard(card : Button) -> void:
	var upgNum = randi_range(0,upgrades.size() - 1)
	card.get_child(0).text = upgrades[upgNum]
	card.get_child(1).text = upgradeDesc[upgNum]
	
	



func _button1_up() -> void:
	pass # Replace with function body.


func _button2_up() -> void:
	pass # Replace with function body.


func _button3_up() -> void:
	pass # Replace with function body.
