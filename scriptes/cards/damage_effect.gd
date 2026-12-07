class_name DamageEffect
extends CardEffect

## Dégâts infligés à chaque coup.
@export var damage: int = 5
## Nombre de coups portés.
@export var hits: int = 1


func apply(context: CardEffectContext) -> void:
	if not is_instance_valid(context.target):
		return
	if not context.target.has_method("take_damage"):
		push_warning("DamageEffect : la cible n'a pas de méthode take_damage().")
		return
	for _i in range(hits):
		context.target.call("take_damage", damage)
