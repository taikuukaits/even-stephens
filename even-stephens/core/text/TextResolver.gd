extends RefCounted
class_name TextResolver

var registry: Registry

func resolve(text: String):
	for it: Registry.TextReplacement in registry._text_replacements:
		text = text.replace(it.trigger_text, it.replacement)
