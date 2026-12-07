class_name CardEffect
extends Resource


## Applique l'effet au contexte de jeu fourni.
## À redéfinir dans chaque effet concret (DamageEffect, BlockEffect, ...).
func apply(_context: CardEffectContext) -> void:
	push_warning("La méthode apply() doit être redéfinie dans un effet.")
