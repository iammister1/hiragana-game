extends Node2D

var hiragana = {
	"a" = "あ",
	"e" = "え",
	"i" = "い",
	"o" = "お",
	"u" = "う",
	"ka" = "か",
	"ki" = "き",
	"ku" = "く",
	"ke" = "け",
	"ko" = "こ",
	"sa" = "さ",
	"shi" = "し",
	"su" = "す",
	"se" = "せ",
	"so" = "そ",
	"ta" = "た",
	"chi" = "ち",
	"tsu" = "つ",
	"te" = "て",
	"to" = "と",
	"na" = "な",
	"ni" = "に",
	"nu" = "ぬ",
	"ne" = "ね",
	"no" = "の",
	"ha" = "は",
	"hi" = "ひ",
	"fu" = "ふ",
	'he' = "へ",
	'ho' = "ほ",
	'ma' = "ま",
	"mi" = "み",
	"mu" = "む",
	"me" = "め",
	"mo" = "も",
	"ya" = "や",
	"yo" = "よ",
	"yu" = "ゆ",
	"ra" = "ら",
	"ri" = "り",
	"ru" = "る",
	"re" = "れ",
	"ro" = "ろ",
	"wa" = "わ",
	"wo" = "を",
	"n" = "ん",
	"ga" = "が",
	"gi" = "ぎ",
	"gu" = "ぐ",
	"ge" = "げ",
	"go" = "ご",
	"za" = "ざ",
	"ji" = "じ",
	"zu" = "ず",
	"ze" = "で",
	"zo" = "ぞ",
	"da" = "だ",
	"de" = "で",
	"do" = "ど",
	"ba" = "ば",
	"bi" = "び",
	"bu" = "ぶ",
	"be" = "べ",
	"bo" = "ぼ",
	"pa" = "ぱ",
	"pi" = "ぴ",
	"pu" = "ぷ",
	"pe" = "ぺ",
	"po" = "ぽ"
	
	
	
}

var pronunciation = {
	"a" = "a",
	"e" = "e",
	"i" = "i",
	"o" = "o",
	"u" = "u",
	"ka" = "ka",
	"ki" = "ki",
	"ku" = "ku",
	"ke" = "ke",
	"ko" = "ko",
	"sa" = "sa",
	"shi" = "shi",
	"su" = "su",
	"se" = "se",
	"so" = "so",
	"ta" = "ta",
	"chi" = "chi",
	"tsu" = "tsu",
	"te" = "te",
	"to" = "to",
	"na" = "na",
	"ni" = "ni",
	"nu" = "nu",
	"ne" = "ne",
	"no" = "no",
	"ha" = "ha",
	"hi" = "hi",
	"fu" = "fu",
	'he' = "he",
	'ho' = "ho",
	'ma' = "ma",
	"mi" = "mi",
	"mu" = "mu",
	"me" = "me",
	"mo" = "mo",
	"ya" = "ya",
	"yo" = "yo",
	"yu" = "yu",
	"ra" = "ra",
	"ri" = "ri",
	"ru" = "ru",
	"re" = "re",
	"ro" = "ro",
	"wa" = "wa",
	"wo" = "wo",
	"n" = "n",
	"ga" = "ga",
	"gi" = "gi",
	"gu" = "gu",
	"ge" = "ge",
	"go" = "go",
	"za" = "za",
	"ji" = "ji",
	"zu" = "zu",
	"ze" = "ze",
	"zo" = "zo",
	"da" = "da",
	"de" = "de",
	"do" = "do",
	"ba" = "ba",
	"bi" = "bi",
	"bu" = "bu",
	"be" = "be",
	"bo" = "bo",
	"pa" = "pa",
	"pi" = "pi",
	"pu" = "pu",
	"pe" = "pe",
	"po" = "po"
}
func load_txt(path: String) -> String:
	var file = FileAccess.open(path, FileAccess.READ)
	
	if file == null:
		return "null"
	var content = file.get_as_text()
	
	return content

func save_text_file(content: String, file_name: String):
	var file = FileAccess.open("res://data/" + file_name, FileAccess.WRITE)
	
	if file:
		file.store_string(content)
		file.close()
	else:
		print("error")

var normal_stylebox = StyleBoxFlat.new()

var reseting = false

var points = int(load_txt("res://data/points.txt"))



func buttonPress(buttonPressed):
	if reseting == false:
		reseting = true
		$Timer.paused = true
	
		var current_pronunciation = $Pronunciation.text
	
		if buttonPressed.text == hiragana[current_pronunciation]:
			print("correct")
			$correct.play()
			var stylebox = StyleBoxFlat.new()
			stylebox.bg_color = Color.html("00ff00")
		
			buttonPressed.add_theme_stylebox_override("normal", stylebox)
			buttonPressed.add_theme_stylebox_override("hover", stylebox)
			
			points += 1
			
			save_text_file(str(points), "points.txt")
			
		else:
			print("wrong")
			$incorrect.play()
			var stylebox = StyleBoxFlat.new()
			stylebox.bg_color = Color.html("#ff0000")
			buttonPressed.add_theme_stylebox_override("normal", stylebox)
			buttonPressed.add_theme_stylebox_override("hover", stylebox)
		await get_tree().create_timer(2).timeout
		new_Round()


func new_Round():
	#points grab
	print(load_txt("res://data/points.txt"))
	
	
	
	reseting = false
	$Timer.paused = false
	$Timer.start(4)
	var pronunciation = get_random_item("pronunciation")
	
	normal_stylebox.bg_color = Color.html("#36454F")
	
	$Pronunciation.text = pronunciation
	
	var first = get_random_item("hiragana")
	var second = get_random_item("hiragana")
	
	while true:
		if second == first:
			second = get_random_item("hiragana")
		else:
			break
		
	
	var third = get_random_item("hiragana")
	
	while true:
		if third == first or third == second:
			third = get_random_item("hiragana")
		else:
			break
	
	var random_block = get_random_item("number")
	
	if random_block == 1:
		first = hiragana[pronunciation]
	elif random_block == 2:
		second = hiragana[pronunciation]
	elif random_block == 3:
		third = hiragana[pronunciation]
		
	$TextEdit.add_theme_stylebox_override("normal", normal_stylebox)	
	$TextEdit2.add_theme_stylebox_override("normal", normal_stylebox)
	$TextEdit3.add_theme_stylebox_override("normal", normal_stylebox)
	$TextEdit.add_theme_stylebox_override("hover", normal_stylebox)
	$TextEdit2.add_theme_stylebox_override("hover", normal_stylebox)
	$TextEdit3.add_theme_stylebox_override("hover", normal_stylebox)
	$TextEdit.text = first
	$TextEdit2.text = second
	$TextEdit3.text = third


func get_random_item(type):

	if type == "hiragana":
		if hiragana.is_empty():
			return null
	
		var last_choice = null
		
		var keys = hiragana.keys()
		var random_key = keys.pick_random()
		var random_value = hiragana[random_key]
		
		while random_value == last_choice:
			random_value = hiragana[random_key]
	
		return random_value
	elif type == "pronunciation":
		if pronunciation.is_empty():
			return null
		var keys = pronunciation.keys()
		var random_key = keys.pick_random()
		var random_value = pronunciation[random_key]
		
		return random_value
	elif type == "number":
		return randi_range(1,3)
	
	
func _ready() -> void:
	new_Round()
	
	


func _on_timer_timeout() -> void:
	
	await get_tree().create_timer(2).timeout
	$Timer.start()
	new_Round()


func _on_text_edit_button_up() -> void:
	buttonPress($TextEdit)


func _on_text_edit_2_button_up() -> void:
	buttonPress($TextEdit2)


func _on_text_edit_3_button_up() -> void:
	buttonPress($TextEdit3)
