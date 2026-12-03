extends VBoxContainer

const MAX_LEN = 24

var edit = null
var status = null

func _ready():
	add_constant_override("separation", 8)
	var title = Label.new()
	title.text = "Username"
	add_child(title)
	edit = LineEdit.new()
	edit.max_length = MAX_LEN
	edit.placeholder_text = "Enter a username"
	edit.rect_min_size = Vector2(0, 60)
	edit.text = str(Steam.getPersonaName())
	edit.connect("text_entered", self, "_apply")
	add_child(edit)
	var btn = Button.new()
	btn.text = "Change Username"
	btn.rect_min_size = Vector2(0, 60)
	btn.connect("pressed", self, "_apply_pressed")
	add_child(btn)
	status = Label.new()
	status.autowrap = true
	add_child(status)

func _clean(raw):
	var s = str(raw)
	s = s.replace("[", "").replace("]", "")
	s = s.replace("\n", " ").replace("\t", " ")
	s = s.strip_edges()
	if s.length() > MAX_LEN:
		s = s.substr(0, MAX_LEN)
	return s

func _apply_pressed():
	_apply(edit.text)

func _apply(raw):
	var new_name = _clean(raw)
	if new_name == "":
		status.text = "Username can't be empty."
		return
	Steam._persona_name = new_name
	Steam._save_state()
	Network.STEAM_USERNAME = new_name
	edit.text = new_name
	edit.release_focus()
	status.text = "Username changed to " + new_name + ". Other players see it next time you host or join a lobby."
