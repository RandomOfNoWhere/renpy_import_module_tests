extends AutoworkTest

func test_service_rejects_an_unknown_id() -> void:
	var service = ClassDB.instantiate("ProjectImportService")
	assert_not_null(service, "ProjectImportService is registered in an editor build")
	var err: String = service.import_project("not-a-real-importer", "/tmp", "/tmp")
	assert_string_contains(err, "Unknown project import id")
	service.free()

func test_import_renpy() -> void:
	var service = ClassDB.instantiate("ProjectImportService")
	var source := ProjectSettings.globalize_path("res://tests/fixtures/renpy")
	assert_true(service.recognizes_path("renpy", source))
	assert_false(service.recognizes_path("renpy", "/tmp/e2b-not-a-project"))
	var dest := ProjectSettings.globalize_path("user://e2b_renpy_%d" % Time.get_ticks_msec())
	DirAccess.make_dir_recursive_absolute(dest)
	var err: String = service.import_project("renpy", source, dest)
	assert_eq(err, "")
	var project := dest.path_join("project.godot")
	assert_file_exists(project)
	var text := FileAccess.get_file_as_string(project)
	assert_string_contains(text, "config_version=5")
	var dialogue := FileAccess.get_file_as_string(dest.path_join("data/dialogue.json"))
	assert_string_contains(dialogue, "The import test can read this line.")
	assert_string_contains(text, "Import Test")
	service.free()

