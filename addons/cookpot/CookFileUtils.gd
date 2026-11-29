class_name CookFileUtils


static func find_files(path: String, extensions: Array[String] = [], relative_dir: String = "", results: Array[String] = []) -> Array[String]:
	var clean_rel := relative_dir.strip_edges(true, true).trim_prefix("/").trim_suffix("/")
	var dir := DirAccess.open(path.path_join(clean_rel))
	if dir == null:
		return results

	dir.list_dir_begin()
	var entry := dir.get_next()
	while not entry.is_empty():
		if entry != "." and entry != "..":
			var rel := entry if clean_rel.is_empty() else clean_rel.path_join(entry)
			if dir.current_is_dir():
				find_files(path, extensions, rel, results)
			elif in_extensions(entry, extensions):
				results.append(rel)
		entry = dir.get_next()
	dir.list_dir_end()
	return results


static func is_extension(file_name: String, extension: String) -> bool:
	return file_name and extension and file_name.ends_with(extension)
	
	
static func in_extensions(file_name: String, extensions: Array[String]) -> bool:
	for ext in extensions:
		if is_extension(file_name, ext):
			return true
	return false
