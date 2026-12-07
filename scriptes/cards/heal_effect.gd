class_name HealEffect
extends CardEffect

## Points de vie restaurés au joueur.
@export var healing: int = 5


func apply(context: CardEffectContext) -> void:
	if not is_instance_valid(context.player):
		return
	if not context.player.has_method("heal"):
		push_warning("HealEffect : le joueur n'a pas de méthode heal().")
		return
	context.player.call("heal", healing)
