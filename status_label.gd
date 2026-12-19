extends Label

func _on_status_manager_status_applied(status: Status) -> void:
	text = str(status.display_name)

func _on_status_manager_status_removed(status: Status) -> void:
	text = ""
