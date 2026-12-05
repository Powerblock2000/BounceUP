class_name BetterTooltipComponent
extends FancyUIComponent

var tooltip_on : bool = false

func _init() -> void:
	trigger.connect(_show_tooltip)

func _show_tooltip(node: Control, context : Dictionary) -> void:
	if context.has("show"):
		if context["show"] == true and context.has("text"):
			
			if context.has("font_array"):
				TooltipManager.show_tooltip(context["text"], context["font_array"])
			else:
				TooltipManager.show_tooltip(context["text"])
		if not context["show"]:
			TooltipManager.hide_tooltip()
