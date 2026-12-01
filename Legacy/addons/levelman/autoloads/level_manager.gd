extends Node

var _levels : Array[LevelData] = []

var initialized : bool = false

func initialize(path: String) -> Dictionary:
	if not FileAccess.file_exists(path): return {"error_exists": true, "error_string": "file does not exist", "error_code": ERR_FILE_NOT_FOUND}
	var levels_registered : LevelsRegistered = load(path)
	_levels = levels_registered.levels
	initialized = true
	return {"error_exists": false}

func get_levels() -> Dictionary:
	if not initialized: return {"error_exists": true, "error_string": "not initialized", "error_code": ERR_UNAVAILABLE}
	return {"error_exists": false, "data": _levels}

func register_level(level_data : LevelData) -> Dictionary:
	if not initialized: return {"error_exists": true, "error_string": "not initialized", "error_code": ERR_UNAVAILABLE}
	
	for l in _levels:
		if l == level_data:
			return {"error_exists": true, "error_string": "level already exists", "error_code": ERR_ALREADY_EXISTS}
	
	_levels.append(level_data)
	return {"error_exists": false}

func save_levels(path : String) -> Dictionary: ## Path should be a path with either endinf .tres or .res (Res is binary, tres is text)
	if not initialized: return {"error_exists": true, "error_string": "not initialized", "error_code": ERR_UNAVAILABLE}
	if not DirAccess.dir_exists_absolute(path.get_base_dir()):
		DirAccess.make_dir_recursive_absolute(path.get_base_dir())
	
	var levels_registered : LevelsRegistered = LevelsRegistered.new()
	levels_registered.levels = _levels
	ResourceSaver.save(levels_registered, path)
	return {"error_exists": false}
