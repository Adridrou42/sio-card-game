class_name PoisonEffect
extends CardEffect

## Dégâts de poison appliqués par tour.
@export var poison: int = 2
## Durée du poison, en tours.
@export var duration: int = 3


func apply(context: CardEffectContext) -> void:
	if not is_instance_valid(context.target):
		return
	if not context.target.has_method("apply_poison"):
		push_warning("PoisonEffect : la cible n'a pas de méthode apply_poison().")
		return
	context.target.call("apply_poison", poison, duration)
