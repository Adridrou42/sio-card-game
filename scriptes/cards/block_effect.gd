class_name BlockEffect
extends CardEffect

## Points de défense accordés au joueur.
@export var block: int = 5


func apply(context: CardEffectContext) -> void:
	if not is_instance_valid(context.player):
		return
	if not context.player.has_method("add_block"):
		push_warning("BlockEffect : le joueur n'a pas de méthode add_block().")
		return
	context.player.call("add_block", block)
