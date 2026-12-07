class_name CardEffectContext
extends RefCounted

## Contexte transmis à chaque effet lors de l'application d'une carte.
## Évite de multiplier les paramètres dans les signatures d'effets.

## Le joueur qui utilise la carte.
var player: Node
## La cible de la carte (généralement un ennemi). Peut être null.
var target: Node
## Le gestionnaire de combat, si un effet doit interagir avec lui.
var combat_manager: Node


func _init(
	p_player: Node,
	p_target: Node,
	p_combat_manager: Node = null
) -> void:
	player = p_player
	target = p_target
	combat_manager = p_combat_manager
