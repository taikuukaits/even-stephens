extends RefCounted
class_name CommonBootstrap

var registry: Registry
var text_resolver: TextResolver

func initialize():
	registry = Registry.new()
	text_resolver = TextResolver.new()
	text_resolver.registry = registry

	create_content()
	
func create_content():
	var content = ContentBootstrap.new()
	content.initialize(self)
