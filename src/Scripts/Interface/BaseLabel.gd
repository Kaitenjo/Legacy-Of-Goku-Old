extends Control
	
func init(text, max_chars: int = 0, align = "Left") -> void:
	if typeof(text) != TYPE_STRING: text = str(text)
	text = text.to_upper()
	if not max_chars: max_chars = text.length()
	set_text(text, max_chars)
	set_dimension(text, max_chars)
	set_align(max_chars, align)

func set_text(text: String, max_chars: int) -> void:
	var rows_number = ceil(text.length()/float(max_chars))
	if rows_number != 1:
		for i in range(0, rows_number):
			$Label.text += text.left(max_chars) + "\n"
			text.erase(0, max_chars)
	else:
		$Label.text = text

func set_dimension(text: String, max_chars: int) -> void:
	$Label.rect_size.x = 100 * (max_chars if text.length() > max_chars else text.length())
	var rows_number = ceil(text.length()/float(max_chars))
	$Label.rect_size.y = 115 * (rows_number if rows_number <= 4 else 4)
	rect_size.x = 100 * max_chars
	
func set_align(max_chars: int, align: String) -> void:
	if align == "Center":
		$Label.rect_position.x = (rect_size.x - $Label.rect_size.x)/2
		if $Label.text.length() % 2 == 1 or ($Label.text.length() == max_chars and max_chars % 2 == 1):
			$Label.rect_position.x += 50
	elif align == "Right":
		$Label.rect_position.x = rect_size.x - $Label.rect_size.x
	
func clear() -> void:
	$Label.text = ""

func set_red() -> void:
	$Label.set("custom_colors/default_color", "a0080f")

func set_font() -> void:
	$Label.set("custom_fonts/normal_font", load("res://Font/Dialogue-Description.tres"))
	
