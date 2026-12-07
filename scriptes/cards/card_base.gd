@tool
class_name CardBase
extends CardResource

## Script commun à toutes les cartes du jeu.
## Hérite de CardResource (SimpleCards) pour rester compatible avec le nœud Card
## (propriété card_data) et ses layouts.
## @tool est nécessaire pour que le menu déroulant des layout ID apparaisse dans l'inspecteur.

@export_group("Informations")
## Nom affiché de la carte.
@export var card_name: String = "Nouvelle carte"
## Description affichée de la carte.
@export_multiline var description: String = ""
## Coût en énergie pour jouer la carte.
@export var energy_cost: int = 1
## Illustration de la carte (optionnelle).
@export var card_image: Texture2D

@export_group("Effets")
## Liste des effets appliqués dans l'ordre quand la carte est jouée.
@export var effects: Array[CardEffect] = []


## Joue la carte : construit un contexte et applique chaque effet dans l'ordre.
func play(
	player: Node,
	target: Node,
	combat_manager: Node = null
) -> void:
	var context := CardEffectContext.new(player, target, combat_manager)

	for effect in effects:
		if effect != null:
			effect.apply(context)
