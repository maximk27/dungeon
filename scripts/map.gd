extends TileMapLayer

const SOURCE_ID := 0;

func render(room: Room) -> void:
	clear();
	for r in room.n:
		for c in room.m:
			var cell := Vector2i(r, c);
			set_cell(cell, SOURCE_ID, )
