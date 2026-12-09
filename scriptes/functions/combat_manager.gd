extends Node

## Gestionnaire de combat minimal.
## NB : sans entité « combattant » dédiée, l'énergie est lue/écrite via get()/set()
## sur les nœuds player/enemy. Adapte ces échanges à ton propre système de combat.

@export var player: Node
@export var enemy: Node

## Objet actuellement survolé à la souris (renseigné par mouse_3d.gd).
## Sert de cible par défaut quand aucune n'est fournie à play_card().
var hovered_target: Node = null


## Reçoit la cible survolée par la souris (null quand plus rien n'est survolé).
## À connecter au signal hovered_target_changed de la caméra (mouse_3d.gd).
func set_hovered_target(target: Node) -> void:
	hovered_target = target


## Vérifie le coût, dépense l'énergie puis applique les effets de la carte.
## `target` est optionnel : à défaut, on utilise la cible survolée puis l'ennemi.
func play_card(card: CardBase, target: Node = null) -> void:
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

	# Résout la cible : paramètre explicite > objet survolé > ennemi par défaut.
	var final_target: Node = target
	if not is_instance_valid(final_target):
		final_target = hovered_target
	if not is_instance_valid(final_target):
		final_target = enemy

	# Applique les effets de la carte.
	card.play(player, final_target, self)
