extends Node

## Gestionnaire de combat minimal.
## NB : sans entité « combattant » dédiée, l'énergie est lue/écrite via get()/set()
## sur les nœuds player/enemy. Adapte ces échanges à ton propre système de combat.

@export var player: Node
@export var enemy: Node


## Vérifie le coût, dépense l'énergie puis applique les effets de la carte.
func play_card(card: CardBase) -> void:
	if card == null:
		return
	if not is_instance_valid(player):
		push_warning("CombatManager : aucun joueur assigné.")
		return

	# Vérifie que le joueur possède assez d'énergie.
	var current_energy: int = int(player.get("energy"))
	if current_energy < card.energy_cost:
		return

	# Dépense l'énergie.
	player.set("energy", current_energy - card.energy_cost)

	# Applique les effets de la carte.
	card.play(player, enemy, self)
