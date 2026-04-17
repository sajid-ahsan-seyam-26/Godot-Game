extends Panel

@onready var item_visual: Sprite2D = $CenterContainer/Panel/item_display
@onready var amount_text: Label = $CenterContainer/Panel/Label  

# Change parameter type from InvItem to InvSlot
func update(slot: InvSlot):  
	if slot and slot.item:  # Check if slot and slot.item exist
		item_visual.visible = true
		item_visual.texture = slot.item.texture
		if slot.amount>1:
			amount_text.visible = true
		amount_text.text = str(slot.amount)
	else:
		item_visual.visible = false 
		amount_text.visible = false
