extends Resource
class_name  PoemWords

var fluff_words: Array[String] = ["Balangay", "Rajah", "Lakan", "Sultan", "Barangay", "Baybayin", "Pintados", "Bulul", "Anito", "Babaylan", "Maharlika", "Timawa", "Alipin", "Gold", "Silk", "Jade", "Trade", "Port", "Sea", "Spain", "Galleon", "Manila", "Friar", "Crown", "Tax", "Polo", "Indio", "Mestizo", "Adobe", "Fort", "Wall", "Bell", "Church", "School", "Press", "Ink", "Red", "Blue", "White", "Sun", "Star", "Flag", "Spear", "Gun", "Pact", "Trial", "March", "Act", "Vote", "Law", "Senate", "Court", "Rail", "Road", "Tram", "Coin", "Peso", "Book", "Desk", "Map", "Seal", "Camp", "Base", "Scout", "Draft", "War", "Siege", "Bataan", "Death", "Tank", "Bomb", "Ruin", "Raid", "Spy", "Peace", "Free", "EDSA", "Yellow", "People", "Power", "Past", "Treaty", "Truce", "Guard", "Rice", "Salt", "Sugar", "Hemp", "Abaca", "Pearl", "Brass", "Loom", "Cloth", "Weave", "Pottery", "Jar", "Shell", "Bone", "Cave", "River"]

var rizal_words: Array[String] = ["Noli", "Fili", "Calamba", "Dapitan", "Luneta", "Bagumbayan", "Laong", "Dimasalang", "Paciano", "Leonor", "Josephine", "MiUltimo", "Adios", "Oftalmo", "Polymath", "Pen", "Novel", "Propaganda", "Liga", "Spoliarium"] 

var bonifacio_words: Array[String] = ["Katipunan", "KKK", "Supremo", "Tondo", "Cedula", "PugadLawin", "Kalayaan", "Agapito", "Maypagasa", "Gregoria", "Oryang", "Kartilya", "Tejeros", "Magdiwang", "Bolo", "Dagger", "BloodPact", "Cavite", "Maragondon", "Cry"] 

var melchora_words: Array[String] = ["Tandang", "Sora", "Balintawak", "Banlat", "SariSari", "Store", "Mother", "Refuge", "Shelter", "Herb", "Broth", "Rice", "Medic", "Nurse", "Guam", "Exile", "Centennial", "Matriarch", "Aid", "Kindness"] 

var silang_words: Array[String] = ["Ilocos", "Vigan", "Diego", "Abra", "Pidigan", "Joan", "Arc", "Female", "General", "Bolo", "Horse", "Rider", "Ambush", "Rebellion", "Tribute", "Revolt", "Hanged", "Plaza", "Martyr", "Bravery"]

var lapu2x_words: Array[String] = ["Mactan", "Cebu", "Datu", "Magellan", "Kampilan", "Shield", "Shore", "Tide", "Coral", "Reef", "Canoe", "Tribe", "Chief", "Victory", "1521", "Cross", "Fierce", "Unbowed", "Warrior", "First"]

var ibarra_clara_words: Array[String] = ["SanDiego", "Europe", "Azotea", "Locket", "Sampaguita", "Cloister", "Convent", "Veil", "Piano", "Letter", "Gown", "Fiesta", "Damaso", "Tiago", "Linares", "Elias", "Lake", "Fugitive", "Vow", "Betrayal"]

enum CHARACTER {RIZAL, BONIFACIO, MELCHORA, SILANG, LAPU_LAPU, IBARRA_CLARA}

func _ready() -> void:
	pass

	
func get_character_words(character: CHARACTER) -> Array[String]:
	var character_words: Array[String]
	print("E")
	match character:
		CHARACTER.RIZAL:
			character_words = rizal_words.duplicate()
		CHARACTER.BONIFACIO:
			character_words = bonifacio_words.duplicate()
		CHARACTER.MELCHORA:
			character_words = melchora_words.duplicate()
		CHARACTER.SILANG:
			character_words = silang_words.duplicate()
		CHARACTER.LAPU_LAPU:
			character_words = lapu2x_words.duplicate()
		CHARACTER.IBARRA_CLARA:
			character_words = ibarra_clara_words.duplicate()
	
	return character_words
	


func get_poem_random_words(character_words: Array[String], word_count: int = 12) -> Array[String]:
	var poem_words: Array[String]
	var fluff_words_copy = fluff_words.duplicate()
	for i in range(word_count - 1):
		fluff_words_copy.shuffle()
		var random_word = fluff_words_copy.pop_back()
		poem_words.append(random_word)
	poem_words.append(character_words.pick_random())
	return poem_words

func check_if_fluff_word(word: String)-> bool:
	if word in fluff_words:
		return true
	else: 
		return false
