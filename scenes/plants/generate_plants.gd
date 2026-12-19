@tool
extends EditorScript

# --- CONFIGURATION ---
const BASE_SCENE_PATH = "res://scenes/plants/plant_0.tscn"
const ATLAS_TEXTURE_PATH = "res://assets/Vegetation/plants.png"
const OUTPUT_DIR = "res://scenes/plants/"

const TILE_SIZE = Vector2(8, 16) 
# ---------------------

func _run() -> void:
	var base_scene = load(BASE_SCENE_PATH)
	var atlas_tex = load(ATLAS_TEXTURE_PATH)
	
	if not base_scene or not atlas_tex:
		print("Error: Could not load base scene or atlas texture. Check your paths.")
		return
		
	if not DirAccess.dir_exists_absolute(OUTPUT_DIR):
		DirAccess.make_dir_absolute(OUTPUT_DIR)
		
	var tex_size = atlas_tex.get_size()
	var cols = int(tex_size.x / TILE_SIZE.x)
	var rows = int(tex_size.y / TILE_SIZE.y)
	
	var count = 0
	
	for y in range(rows):
		for x in range(cols):
			if count == 64:
				break
			
			var instance = base_scene.instantiate()
			set_owner_recursive(instance, instance)
			
			var sprite: Sprite2D = instance.get_node("Sprite2D")
			if sprite:
				# --- THE NEW ATLAS TEXTURE LOGIC ---
				# 1. Create a new AtlasTexture resource
				var new_atlas_texture = AtlasTexture.new()
				
				# 2. Assign the base image to it
				new_atlas_texture.atlas = atlas_tex
				
				# 3. Define the specific slice
				new_atlas_texture.region = Rect2(x * TILE_SIZE.x, y * TILE_SIZE.y, TILE_SIZE.x, TILE_SIZE.y)
				
				# 4. Apply the AtlasTexture to the Sprite and turn off Sprite regions
				sprite.texture = new_atlas_texture
				sprite.region_enabled = false 
				# -----------------------------------
			else:
				print("Error: Could not find a node named 'Sprite2D' in the base scene.")
				instance.free()
				return
				
			var packed = PackedScene.new()
			packed.pack(instance)
			
			var save_path = OUTPUT_DIR + "plant_" + str(count) + ".tscn"
			ResourceSaver.save(packed, save_path)
			
			instance.free()
			count += 1
			
	print("Success! Generated ", count, " plant scenes with AtlasTextures in ", OUTPUT_DIR)
	EditorInterface.get_resource_filesystem().scan()

func set_owner_recursive(node: Node, owner_node: Node) -> void:
	if node != owner_node:
		node.owner = owner_node
	for child in node.get_children():
		set_owner_recursive(child, owner_node)
