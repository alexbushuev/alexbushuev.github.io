class_name Sim extends RefCounted
# The race itself: no graphics, no sound, no engine objects. It can run with no screen, which is how the bot tests it.
# Rules come from the 2D game (data/*.json); distances are real metres, speeds m/s.

const RIDE := 0
const DOWN := 1
const WAIT := 2

const X2M := 7.2          # 2D game's road half-width in metres
const REACH_M := 4.7      # 2D reach numbers to metres
const Z_REACH := 3.0
const BUST_M := 50.0
const G := 9.81
const STEER_F := 0.5      # steering and bend pull, relative to the 2D game. Only their ratio sets how fast a bend can be taken
const LANES := [-5.4, -1.8, 1.8, 5.4]
const MY_LANES := [1.8, 5.4]

class Rider:
	var name := ""
	var is_me := false
	var is_cop := false
	var s := 0.0
	var d := 0.0
	var v := 0.0
	var vx := 0.0
	var psi := 0.0        # heading against the road, radians
	var lat := 0.0        # sideways speed right now, m/s
	var lean := 0.0       # radians, + right
	var a_lat := 0.0
	var sv := 0.0         # steering smoothed
	var push := 0.0
	var state := 0
	var hp := 100.0
	var max_hp := 100.0
	var bike_hp := 100.0
	var weapon := "none"
	var attack: Variant = null  # {type, t, side, w, done}
	var inv := 0.0
	var flash := 0.0
	var stun := 0.0
	var top := 20.0
	var acc := 0.2
	var a_grip := 11.0
	var a_brake := 12.0
	var hand := 70.0
	var dur := 100.0
	var prot := 0.0
	var no_hand := false
	var hit_mul := 1.0
	var reach_k := 1.0
	var skill := 1.0
	var aggr := 0.5
	var ch: Variant = null      # rival character
	var lines: Array = []       # what he shouts over the radio
	var voice_id := ""
	var talk_t := 0.0           # a cop on your tail keeps talking
	var style := ""
	var bike: Dictionary = {}
	var look: Dictionary = {}
	var cd := 2.0
	var hit_t := -99.0
	var angry := 0.0
	var lane := 1.8
	var lane_t := 3.0
	var look_t := 0.0
	var lim := 1e9
	var finished := false
	var said := false
	var out := false
	var down_t := 0.0
	var down_dur := 2.0
	var life := 100.0           # a rival's health across falls; at zero he is out of the race
	var run_phase := 0          # after a fall: 0 flying or lying, 1 getting up, 2 running to the bike, 3 lifting it
	var run_t := 0.0
	var run_side := 1.0         # which side of the bike he stands to lift it
	var lie_t := 0.0
	var bike_side := 1.0        # which side the bike lies on
	var path := 0               # 0 the main road, i + 1 side road i
	var ps := 0.0               # how far along the race, in main-road metres, whatever road he is on
	var take := {}              # side road i -> will he take it
	var finish_t := 0.0         # a rival's race time, for the records table
	var ko_me := 0              # how many times this rival knocked you off
	# off the ground over a crest: height and vertical speed in the world, height above the road under him
	var air := false
	var air_y := 0.0
	var air_vy := 0.0
	var air_h := 0.0
	var air_t := 0.0
	var air_s0 := 0.0
	var trick := ""             # what he does in the air: the longer the flight, the bigger the trick
	var trick_t := 0.0
	var trick_len := 0.0
	var arrested := false       # the police took him
	var calm_t := 0.0           # a cop who just let someone go: he sits back for a while
	var gone := false           # taken away by the police or the ambulance: no body on the road any more
	var emote := ""             # after the line: "joy", "sad", "angry"
	var emote_t := 0.0
	var emote_k := 0.5          # how strongly he shows it
	var place := 0
	# rider's own flight while the bike slides
	var fly_s := 0.0
	var fly_d := 0.0
	var fly_y := 0.0
	var fly_vy := 0.0
	var fly_v := 0.0
	var fly_vd := 0.0
	var spin := 0.0
	var bike_rot := 0.0
	# gears
	var gear := 0
	var gears := 3
	var shift_t := 0.0
	var shift_len := 0.1
	var rpm := 0.1
	var gas_on := false
	var slide := false
	# player only
	var st: Dictionary = {}
	var off_t := 0.0
	var falls := 0
	var dead := false
	var bustable := false
	var last_hit := -99.0
	var scrape_t := -99.0
	var start_w := "none"
	var start_gone := false
	var target: Rider = null     # cop: who he is after
	var retarget_t := 0.0
	var last_side := 1
	var fall_kmh := 0.0
	var bot_lane := 1.8
	var bot_block := 0.0

class Car:
	var s := 0.0
	var d := 0.0
	var v := 0.0        # signed: + travels with us, - oncoming
	var dir := 1
	var v0 := 10.0      # the speed this driver wants, never above the limit for its type
	var hw := 0.95
	var len := 4.4
	var kind := "sedan"
	var color := Color.WHITE
	var lead: Variant = null
	var braking := false

# Someone crossing the road. A light one goes flying and you lose half your speed; a heavy one stands, and you fall.
class Ped:
	var s := 0.0
	var d := 0.0
	var dir := 1.0          # walking towards +d or -d
	var v := 1.4
	var heavy := false
	var state := 0          # 0 walking (or waiting at the kerb), 1 knocked over, 2 getting up, 3 gone, 4 staggering
	var t := 0.0
	var wait := 0.0
	var look := 0
	var fly_s := 0.0
	var fly_d := 0.0
	var fly_y := 0.0
	var fly_vy := 0.0
	var fly_v := 0.0
	var fly_vd := 0.0
	var spin := 0.0

const PED_R := 0.35         # a person, seen from above
const PED_KERB := Road.EDGE + 2.0

const CAR_DEF := {"sedan": [0.95, 4.4], "van": [1.05, 5.2], "truck": [1.3, 8.0]}
# how drivers keep their distance (Intelligent Driver Model, a standard traffic formula)
const CAR_A := 2.4         # gentle acceleration, m/s2
const CAR_B := 4.0         # comfortable braking, m/s2
const CAR_BRAKE_MAX := 11.0
const CAR_T := 0.9         # seconds of headway
const CAR_S0 := 3.0        # metres left to whatever it stopped behind
const CAR_LOOK := 170.0
const CAR_AB2 := 6.197     # 2 * sqrt(A * B)
const CAR_COLS := ["#c0392b", "#2f6fb0", "#d8d8d8", "#3a3a42", "#b08a2e", "#3f7a55", "#6f4aa8"]

var road: Road
var tr: Dictionary
var track_i := 0
var v_top := 20.0
var me: Rider
var foes: Array[Rider] = []
var cops: Array[Rider] = []
var cars: Array[Car] = []
var peds: Array[Ped] = []
var _cross_i := 0          # the next crossing to put people on
var peds_hit := 0
var riders: Array[Rider] = []
var phase := "count"
var t := 0.0
var count := 3.0
var inp := {"steer": 0.0, "gas": false, "brake": false, "hand": false, "kick": false}
var bot := false
var bot_peace := false
var bot_human := false   # bot presses buttons like a thumb: full left, full right or nothing, with a reaction delay
var bot_phone := false   # no gas button: full gas unless it brakes, like a phone
var _hum_t := 0.0
var _hum_steer := 0.0
var demo := false
var order: Array[Rider] = []
var final_place := 0
var end_kind := ""
var end_t := 0.0
var next_atk := 0.0
var say_at := 0.0
var stats := {"ko": 0, "cop_ko": 0, "shifts": 0, "t_finish": 0.0, "tricks": 0, "trick_pts": 0}
var events: Array = []    # for sound and effects, drained by the view each frame
var banner := ""
var banner_bad := false
var say_txt := ""
var rng := RandomNumberGenerator.new()
var bot_branch := ""      # test bot at a fork: "" stays on the main road, "take" takes every side road
var solo := false         # the race goes on without you: rivals ride their own race, nobody waits or catches up
var me_parked := false    # your race is over and the end scene has your bike: the sim leaves you alone
var diff := 1             # 0 easy: rivals ahead ease off, you take 70 % damage; 1 as designed; 2 hard: rivals behind push, you take 130 %
var dmg_k := 1.0

func ev(kind: String, a: Variant = null, b: Variant = null, c: Variant = null) -> void:
	events.append([kind, a, b, c])

# ---------- which road a rider is on ----------
func rd(r: Rider) -> Road:
	return road if r.path == 0 else road.branches[r.path - 1]

func _calc_ps(r: Rider) -> void:
	r.ps = r.s if r.path == 0 else road.branch_prog(r.path - 1, r.s)

func gravel(r: Rider) -> bool:
	return r.path != 0 and rd(r).kind == "cut"

func _wants_branch(r: Rider, i: int) -> bool:
	if r.is_me:
		return false
	if r.is_cop:
		return r.target != null and r.target.path == i + 1
	return bool(r.take.get(i, false))

# Through the junction: whoever passes the split in the outer lane on that side goes down the side road.
# You also have the whole mouth of the junction to make up your mind: steer in late, or back out.
func _update_path(r: Rider, prev_s: float) -> void:
	if r.path == 0:
		for i in road.branches.size():
			var b: Road = road.branches[i]
			var at_split: bool = prev_s < b.s0 and r.s >= b.s0 and r.d * b.side > 3.6
			var late: bool = r.is_me and r.s > b.s0 and r.s < b.s0 + b.mouth and r.d * b.side > max(2.8, road.main_offset(b, r.s - b.s0) * b.side - b.half - 0.3)
			if at_split or late:
				var off: float = road.main_offset(b, r.s - b.s0)
				r.path = i + 1
				r.s -= b.s0
				r.d -= off
				r.lane = clamp(r.d, -b.half + 0.8, b.half - 0.8)
				if r.is_me:
					show_banner("Срезка" if b.kind == "cut" else "Объезд")
				break
	else:
		var b2: Road = rd(r)
		if r.is_me and r.s >= 0.0 and r.s < b2.mouth:
			var main_d: float = road.main_offset(b2, r.s, r.d)
			if main_d * b2.side < 2.0:
				r.path = 0
				r.s += b2.s0
				r.d = main_d
				r.lane = clamp(r.d, -5.4, 5.4)
				_calc_ps(r)
				return
		if r.s >= b2.length:
			r.s = b2.s1 + (r.s - b2.length)
			r.d += b2.side * 5.4
			r.lane = clamp(r.d, -5.4, 5.4)
			r.path = 0
	_calc_ps(r)

# the side road ahead on the main road, for the hint and for riders who want it
func branch_ahead(r: Rider, within: float) -> int:
	if r.path != 0:
		return -1
	for i in road.branches.size():
		var dd: float = road.branches[i].s0 - r.s
		if dd > 0.0 and dd < within:
			return i
	return -1

func branch_hint() -> String:
	var i := branch_ahead(me, 280.0)
	if i < 0:
		return ""
	var b: Road = road.branches[i]
	var dist: float = b.s0 - me.s
	if dist < 25.0:
		return ""
	var what := "Срезка: гравий и ямы" if b.kind == "cut" else "Объезд: без машин"
	return ("%s, правый ряд → %d м" if b.side > 0 else "← левый ряд, %s %d м") % ([what, int(round(dist / 10.0) * 10.0)] if b.side > 0 else [what.to_lower(), int(round(dist / 10.0) * 10.0)])

# what the speedometer shows for a rider going at world speed v
func dial(r: Rider, v: float) -> float:
	var top_kmh: float = r.st.kmh if r.is_me else float(r.bike.kmh)
	return v / max(1.0, r.top) * top_kmh

func show_banner(txt: String, bad := false) -> void:
	banner = txt
	banner_bad = bad
	ev("banner", txt, bad)

func setup(track_index: int, bike_id: String, upgrades := {}, ts := 2, th := 2, cs := 0, ch := 0, seed_v := 1, extra := {}) -> void:
	track_i = track_index
	tr = D.tracks[track_index]
	rng.seed = seed_v
	diff = clampi(int(extra.get("diff", 1)), 0, 2)
	dmg_k = [0.7, 1.0, 1.3][diff]
	v_top = D.world_speed(tr.kmh)
	road = Road.new()
	road.build(tr)
	var b: Dictionary = D.bike_by_id[bike_id]
	var glove: int = extra.get("glove", 0)
	var boot: int = extra.get("boot", 0)
	var st := D.rider_stats(b, upgrades, ts, th, glove, boot, extra.get("weapon", "none"))
	me = Rider.new()
	me.is_me = true
	me.name = "Ты"
	me.st = st
	me.bike = b
	me.s = road.start_s
	me.ps = me.s
	me.d = 1.8
	me.top = st.top
	me.acc = st.accel
	me.a_grip = st.a_grip
	me.a_brake = st.a_brake
	me.prot = st.prot
	me.no_hand = st.no_hand
	me.bike_hp = st.dur
	me.dur = st.dur
	me.gears = st.gears
	me.shift_len = st.shift
	me.reach_k = st.reach_k
	me.weapon = st.weapon
	me.start_w = st.weapon
	me.look = {"outfit": D.outfit(ts, cs, ch, glove, boot), "helmet": th, "paint": int(extra.get("paint", b.paint))}
	var roster: Array = tr.roster
	for k in roster.size():
		var e: Array = roster[k]
		var c: Dictionary = D.rivals[e[0]]
		var rb: Dictionary = D.bike_by_id[e[1]]
		var fx := D.gear_fx(int(c.suit), int(c.helmet))
		var row := int(k / 2)
		var f := Rider.new()
		f.name = c.name
		f.ch = c
		f.lines = c.say
		f.voice_id = e[0]
		f.style = c.style
		f.skill = c.skill
		f.aggr = c.aggr
		f.weapon = e[2] if e.size() > 2 else c.get("weapon", "none")
		f.s = me.s + (3 - row) * 6.0
		f.d = 5.4 if (k == 6 or k % 2 == 0) else 1.8
		f.lane = f.d
		f.max_hp = tr.foeHp * c.hp
		# who takes the side roads: the fast and the reckless take the shortcut, the careful stay on the main road
		var p_cut: float = {"maniac": 0.85, "racer": 0.7, "thief": 0.55, "brawler": 0.45, "blocker": 0.3, "calm": 0.2, "coward": 0.25}.get(c.style, 0.4)
		for bi in road.branches.size():
			f.take[bi] = rng.randf() < (p_cut if road.branches[bi].kind == "cut" else 0.45)
		f.hp = f.max_hp
		f.bike = rb
		f.top = D.world_speed(rb.kmh * (1.0 - D.aero_loss(fx.aero, rb.kmh)))
		f.acc = rb.acc * (1.0 - D.weight_loss(fx.kg, rb.hp))
		f.a_grip = D.a_grip(rb.grip, rb.hand)
		f.a_brake = D.a_brake(rb.grip, f.top)
		f.hand = rb.hand
		f.dur = rb.dur
		f.prot = fx.prot
		f.no_hand = fx.no_hand
		f.hit_mul = fx.kick if fx.no_hand else fx.hit
		f.reach_k = fx.reach_k
		if fx.no_hand:
			f.weapon = "none"
		f.cd = rng.randf_range(1.2, 2.6)
		f.lane_t = rng.randf_range(2.0, 5.0)
		var lg: Dictionary = D.leagues[int(rb.cat)]
		f.gears = int(lg.gears)
		f.look = {"outfit": D.outfit(int(c.suit), int(c.c), int(c.h)), "helmet": int(c.helmet), "paint": int(c.paint)}
		foes.append(f)
	var cop_i := 0
	for fr in tr.cops:
		var c2 := Rider.new()
		c2.name = "Инспектор" + ("" if cop_i == 0 else " %d" % (cop_i + 1))
		var cop_voice: Dictionary = D.sound.cops[cop_i % D.sound.cops.size()]
		c2.lines = cop_voice.say
		c2.voice_id = cop_voice.id
		c2.talk_t = 4.0
		c2.is_cop = true
		c2.state = WAIT
		c2.s = road.finish_s * fr
		while road.in_branch_zone(c2.s, 160.0):
			c2.s += 120.0
		c2.d = 9.2
		c2.max_hp = tr.copHp
		c2.hp = c2.max_hp
		c2.top = v_top
		c2.acc = 0.3
		c2.a_grip = 13.0
		c2.a_brake = D.a_brake(70.0, v_top)
		c2.weapon = "baton"
		c2.cd = 1.0
		c2.dur = 999.0
		var art: String = D.leagues[int(tr.cat)].cop
		c2.bike = {"art": art, "kmh": tr.kmh, "name": "Полиция", "cat": tr.cat, "cc": 0}
		c2.look = {"outfit": {"jacket": "#1f3f8a", "stripe": "#f3eedf", "pants": "#1a2a55", "boots": "#0e0e12", "glove": "#16151b", "skin": "#e0b48c", "helmet": "#e9e6dc", "hs": "#1f3f8a", "sleeve": "#1f3f8a"}, "helmet": 2, "paint": -1}
		foes.append(c2)
		cops.append(c2)
		cop_i += 1
	riders.append(me)
	for f2 in foes:
		riders.append(f2)
	_make_cars()

func _make_cars() -> void:
	var r2 := RandomNumberGenerator.new()
	r2.seed = int(tr.seed) + 1
	var types := ["sedan", "sedan", "van", "sedan", "truck"]
	var zspan := road.finish_s - road.start_s
	var limits: Dictionary = D.rules.traffic.max_kmh
	var add := func(ln: int, share: float, e: float) -> void:
		var c := Car.new()
		c.kind = types[r2.randi() % types.size()]
		c.hw = CAR_DEF[c.kind][0]
		c.len = CAR_DEF[c.kind][1]
		c.color = Color(CAR_COLS[r2.randi() % CAR_COLS.size()])
		c.d = LANES[ln]
		c.dir = 1 if ln >= 2 else -1
		c.v0 = min(share * v_top, D.world_speed(float(limits[c.kind])))
		c.v = c.dir * c.v0
		# spread so that a rider at league speed meets them evenly through the race
		c.s = road.start_s + zspan * e * (1.0 - c.dir * c.v0 / (v_top * 0.9))
		cars.append(c)
	var prev := -1
	var total: int = int(round(float(tr.cars) * float(D.rules.traffic.density)))
	for k in total:
		var ln := 2 if r2.randf() < 0.5 else 3
		if ln == prev and r2.randf() < 0.6:
			ln = 5 - ln
		prev = ln
		var e: float = lerp(0.07, 0.96, float(k) / total) + r2.randf() * 0.015
		add.call(ln, 0.5 if ln == 2 else 0.38, e)
	var on := int(round(total * 0.8))
	for k in on:
		var ln := 1 if r2.randf() < 0.55 else 0
		var e: float = lerp(0.05, 0.98, float(k) / on) + r2.randf() * 0.02
		add.call(ln, 0.5 if ln == 1 else 0.42, e)
	link_cars()

# each car follows the next one ahead in its lane; they start spaced out and never swap order
func link_cars() -> void:
	for lane in LANES:
		var list: Array[Car] = []
		for c in cars:
			if is_equal_approx(c.d, lane):
				list.append(c)
		list.sort_custom(func(a: Car, b: Car) -> bool: return a.dir * a.s > b.dir * b.s)
		for i in list.size():
			var c: Car = list[i]
			c.lead = null
			if i > 0:
				var l: Car = list[i - 1]
				c.lead = l
				var room: float = (l.len + c.len) * 0.5 + 12.0
				if c.dir * (l.s - c.s) < room:
					c.s = l.s - c.dir * room

func _update_car(c: Car, dt: float) -> void:
	if c.dir > 0 and c.s >= road.length - 30.0:
		c.v = 0.0
		c.braking = false
		return
	if c.dir < 0 and c.s < -100.0:
		return
	var speed: float = abs(c.v)
	var gap := 1e9
	var obs_v := 0.0
	if c.lead != null:
		var l: Car = c.lead
		gap = c.dir * (l.s - c.s) - (l.len + c.len) * 0.5
		obs_v = abs(l.v)
	var reach: float = c.hw + 1.0
	for r in riders:
		if r.state == WAIT or r.path != 0 or r.gone or (r.out and r.down_t > 20.0):
			continue
		var fallen: bool = r.state == DOWN
		var rv: float = r.v
		if c.dir < 0:
			# oncoming drivers only stop for someone lying or standing in their lane; riding at them stays deadly
			if not fallen and r.v > 4.0:
				continue
			rv = 0.0
		if abs(r.d - c.d) < reach or abs(r.d + r.lat * 0.35 - c.d) < reach:
			var g: float = c.dir * (r.s - c.s) - c.len * 0.5 - 1.0
			if g > -1.5 and g < CAR_LOOK and g < gap:
				gap = g
				obs_v = rv
		if fallen and abs(r.fly_d - c.d) < reach:
			var g2: float = c.dir * (r.fly_s - c.s) - c.len * 0.5 - 0.6
			if g2 > -1.5 and g2 < CAR_LOOK and g2 < gap:
				gap = g2
				obs_v = max(0.0, r.fly_v) if c.dir > 0 else 0.0
	for p in peds:
		if p.state == 3 or abs(p.d) > Road.EDGE + 0.5:
			continue
		# someone in its lane or stepping into it
		if abs(p.d - c.d) < reach + 0.4 or abs(p.d + p.dir * 1.5 - c.d) < reach:
			var gp: float = c.dir * ((p.fly_s if p.state == 1 else p.s) - c.s) - c.len * 0.5 - 1.5
			if gp > -1.5 and gp < CAR_LOOK and gp < gap:
				gap = gp
				obs_v = 0.0
	var ratio: float = speed / c.v0
	var free: float = ratio * ratio * ratio * ratio
	var a: float
	if gap < 1e8:
		var s_star: float = max(CAR_S0, CAR_S0 + speed * CAR_T + speed * (speed - obs_v) / CAR_AB2)
		var q: float = s_star / max(gap, 0.1)
		a = CAR_A * (1.0 - free - q * q)
	else:
		a = CAR_A * (1.0 - free)
	a = max(a, -CAR_BRAKE_MAX)
	speed = max(0.0, speed + a * dt)
	c.braking = a < -1.2
	c.v = c.dir * speed
	c.s += c.v * dt
	if c.lead != null:
		var l2: Car = c.lead
		var touch: float = (l2.len + c.len) * 0.5 + 0.5
		if c.dir * (l2.s - c.s) < touch:
			c.s = l2.s - c.dir * touch
			c.v = c.dir * min(speed, abs(l2.v))

# Getting back on the bike: never inside a car, whichever lane has room
func _safe_spawn(r: Rider) -> void:
	if r.path != 0:
		return
	for lane in [r.d, 1.8, 5.4]:
		var clear := true
		for c in cars:
			if c.dir > 0 and abs(c.s - r.s) < c.len * 0.5 + 4.0 and abs(c.d - lane) < c.hw + 0.6:
				clear = false
				break
		if clear:
			r.d = lane
			return
	var ahead: float = r.s
	for c in cars:
		if c.dir > 0 and abs(c.s - r.s) < c.len * 0.5 + 4.0:
			ahead = max(ahead, c.s + c.len * 0.5 + 4.0)
	r.s = ahead

# Touching traffic. Told apart by where the contact happened, and nobody ever stays inside a car.
# Only a square hit is a crash; clipping a corner or rubbing a side throws you off with a scratch.
func _car_contact(dt: float) -> void:
	var m := me
	for c in cars:
		var halfs: float = c.len * 0.5 + 1.0
		var dd: float = c.s - m.s
		if abs(dd) >= halfs:
			continue
		var halfw: float = c.hw + 0.3
		var dw: float = c.d - m.d
		if abs(dw) >= halfw:
			continue
		var kmh: float = dial(m, m.v)
		var rel: float = m.v - c.v
		var depth: float = halfw - abs(dw)
		var glancing: bool = depth < 0.35
		var from_end: bool = halfs - abs(dd) <= abs(rel) * dt * 1.6 + 0.08
		if c.dir < 0:
			if glancing:
				_scrape(c, dw, rel)
				continue
			m.s = min(m.s, c.s - halfs)
			m.v = 0.0
			crash("head", kmh + min(60.0, abs(c.v) * 3.6))
			return
		if from_end and dd > 0.0 and rel > 0.0 and not glancing:
			# rode square into its tail
			m.s = c.s - halfs
			m.v = max(0.0, c.v) * 0.4
			crash("car", kmh)
			return
		if from_end and dd <= 0.0 and rel <= 0.0:
			# cut in so close it could not stop: it shoves you, and hard if it was going much faster
			c.s = m.s - halfs
			c.v = m.v
			if -rel > 8.0:
				crash("rear", dial(m, -rel))
				return
			m.v = min(m.top, m.v - rel * 0.5)
			ev("bump")
			continue
		if abs(rel) > 22.0 and not glancing:
			if dd <= 0.0 and rel < 0.0:
				c.s = m.s - halfs
				c.v = m.v
				crash("rear", dial(m, -rel))
				return
			m.v = max(0.0, c.v) * 0.4
			crash("car", kmh)
			return
		_scrape(c, dw, rel)

func _scrape(c: Car, dw: float, rel: float) -> void:
	var m := me
	var side: float = -1.0 if dw > 0.0 else 1.0
	m.d = c.d + side * (c.hw + 0.3)
	m.push = side * 3.0
	m.sv = 0.0
	if rel > 0.0:
		m.v = max(m.v * 0.85, c.v if c.dir > 0 else 0.0)
	if t - m.scrape_t > 0.5:
		m.scrape_t = t
		m.bike_hp = max(1.0, m.bike_hp - (2.0 + abs(rel) * 0.15) * dmg_k)
		m.hp = max(1.0, m.hp - abs(rel) * 0.25 * dmg_k)
		m.last_hit = t
		m.flash = 0.08
		ev("scrape")

# ---------- combat ----------
func weapon_def(w: String) -> Dictionary:
	return D.gear.weapons[w]

func nearest_foe() -> Rider:
	var best: Rider = null
	var bs := 1e9
	for f in foes:
		if (f.state != RIDE and f.state != WAIT) or f.path != me.path:
			continue
		var dz: float = f.s - me.s
		if abs(dz) > Z_REACH:
			continue
		var sc: float = abs(f.d - me.d) + abs(dz) * 0.3
		if sc < bs:
			bs = sc
			best = f
	return best

func try_attack(kind: String) -> void:
	if phase != "race" or me.state != RIDE or me.attack != null:
		return
	if kind == "hand" and me.no_hand:
		ev("denied")
		show_banner("Комбез не даёт ударить", true)
		return
	var base: Dictionary = D.gear.kick if kind == "kick" else weapon_def(me.weapon)
	var tg := nearest_foe()
	var cdk: float = me.st.cd_k
	var w := {"reach": base.reach * REACH_M * me.reach_k, "cd": base.cd * cdk, "hit_at": base.hitAt * cdk, "dmg": base.dmg}
	var side := 1
	if tg != null:
		side = 1 if tg.d >= me.d else -1
	elif me.sv > 0.1:
		side = 1
	elif me.sv < -0.1:
		side = -1
	else:
		side = me.last_side
	me.last_side = side
	me.attack = {"type": kind, "t": 0.0, "side": side, "w": w, "done": false, "weapon": "none" if kind == "kick" else me.weapon}
	if tg != null and abs(tg.d - me.d) < w.reach + 0.5:
		me.push += side * 2.5

func _resolve_hit(a: Dictionary) -> void:
	var list: Array[Rider] = []
	for f in foes:
		if (f.state != RIDE and f.state != WAIT) or f.path != me.path:
			continue
		var dz: float = f.s - me.s
		var dx: float = f.d - me.d
		if abs(dz) > Z_REACH or abs(dx) > a.w.reach or dx * a.side < -0.8:
			continue
		list.append(f)
	list.sort_custom(func(p: Rider, q: Rider) -> bool: return abs(p.d - me.d) < abs(q.d - me.d))
	if list.is_empty():
		ev("whiff")
		return
	var n := 3 if (a.type == "hand" and me.weapon == "chain") else 1
	for i in min(n, list.size()):
		_hit_foe(list[i], a)

func _hit_foe(f: Rider, a: Dictionary) -> void:
	if f.inv > 0.0:
		return
	var st := me.st
	var kick: bool = a.type == "kick"
	var dmg: float
	if kick:
		dmg = st.kick
	elif me.weapon == "none":
		dmg = st.fist
	else:
		dmg = max(1.0, round(a.w.dmg * st.hit_k))
	if f.state == WAIT:
		_start_chase(f)
	f.hit_t = t
	f.angry = 6.0
	f.hp -= dmg * (1.0 - 0.5 * f.prot)
	f.stun = 0.45
	f.flash = 0.12
	f.push += a.side * (2.6 if kick else 0.6) * X2M * 0.8 * (st.push if kick else 1.0)
	ev("hit", f, "kick" if kick else me.weapon)
	_say(f, 0.3)
	if f.hp <= 0.0:
		ko_foe(f, a.side, true, "")

func ko_foe(f: Rider, side: int, by_me: bool, why: String) -> void:
	var kmh := dial(f, f.v)
	var knock := why == ""
	var inj: float = D.fall_injury(kmh, f.prot, knock)
	if why != "":
		f.dur -= 30.0 if why == "car" else 25.0
	f.life -= inj
	f.out = not f.is_cop and (f.life <= 0.0 or f.dur <= 0.0)
	f.state = DOWN
	f.down_t = 0.0
	f.down_dur = 1e9 if (f.is_cop or f.out) else 0.0
	_down_start(f)
	f.attack = null
	f.bike_rot = 0.0
	f.push = side * 1.3 * X2M * 0.5
	_launch(f, side)
	if abs(f.s - me.s) < 120.0:
		ev("ko", f, why)
	if f.is_cop:
		var any_left := false
		for c in cops:
			if c.state == RIDE:
				any_left = true
		if not any_left:
			ev("siren", false)
	var mine := by_me or (t - f.hit_t < 2.5)
	if mine and not f.is_cop:
		stats.ko += 1
	if f.is_cop:
		if mine:
			stats.cop_ko += 1
		show_banner("Коп вырублен" if mine else "Коп разбился")
	elif f.out and mine:
		show_banner("Выбывает: " + f.name)
	elif why == "pole" and mine:
		show_banner("В столб!")
	elif by_me:
		show_banner("Нокаут")
	if by_me and not me.no_hand and f.weapon != "none" and weapon_def(f.weapon).rank > weapon_def(me.weapon).rank:
		var w := f.weapon
		lose_weapon()
		me.weapon = w
		if not f.is_cop:
			f.weapon = "none"
		show_banner(weapon_def(w).win)
		ev("weapon")

func _down_start(r: Rider) -> void:
	r.run_phase = 0
	r.run_t = 0.0
	r.lie_t = 0.0
	r.bike_side = 1.0 if r.lean >= 0.0 else -1.0

# After a fall: the body flies and lands, lies a moment, gets up, runs to the bike, lifts it and gets on.
# The bike (s, d) slides to a stop on its own. Returns true when he is back in the saddle.
func _update_down(r: Rider, dt: float, can_rise: bool) -> bool:
	r.down_t += dt
	r.gear = 0
	r.v = max(0.0, r.v - 14.0 * dt)
	r.s += r.v * dt
	r.d = clamp(r.d + r.push * dt, -12.4, 12.4)
	r.push *= exp(-3.0 * dt)
	if r.run_phase < 3:
		r.bike_rot = min(1.0, r.bike_rot + dt * 5.0)
	match r.run_phase:
		0:
			_update_flight(r, dt)
			if r.fly_y <= 0.19 and r.fly_v < 0.8:
				r.lie_t += dt
				if r.lie_t > 0.55 and can_rise:
					r.run_phase = 1
					r.run_t = 0.0
					r.fly_v = 0.0
					r.fly_vd = 0.0
					r.fly_y = 0.0
					r.fly_s -= 0.9    # he lay head first; he gets up where his feet were
		1:
			r.run_t += dt
			if r.run_t > 0.5:
				r.run_phase = 2
				r.run_t = 0.0
				r.run_side = 1.0 if r.fly_d >= r.d else -1.0
		2:
			# runs to the side of the bike he came from, stands by the handlebar
			r.run_t += dt
			var tx: float = r.s + 0.35
			var ty: float = r.d + r.run_side * 0.72
			var to := Vector2(tx - r.fly_s, ty - r.fly_d)
			var step: float = float(D.rules.run_v) * (0.9 if not r.is_me else 1.0) * dt * min(1.0, r.run_t * 3.0 + 0.3)
			if to.length() <= step or to.length() < 0.12:
				r.fly_s = tx
				r.fly_d = ty
				r.run_phase = 3
				r.run_t = 0.0
			else:
				var u := to.normalized()
				r.fly_s += u.x * step
				r.fly_d += u.y * step
		3:
			# lifts the bike; if it lies off the road he walks it back onto the edge
			r.run_t += dt
			r.bike_rot = max(0.0, 1.0 - r.run_t / 0.7)
			r.lean = move_toward(r.lean, 0.0, 2.0 * dt)
			var lim: float = rd(r).edge - 0.4
			r.d = move_toward(r.d, clamp(r.d, -lim, lim), 3.0 * dt)
			r.fly_s = r.s + 0.35
			r.fly_d = r.d + r.run_side * 0.72
			if r.run_t >= 0.75:
				return true
	return false

func _launch(r: Rider, side: int) -> void:
	r.fly_s = r.s
	r.fly_d = r.d
	r.fly_y = 0.9 + r.air_h
	r.fly_vy = rng.randf_range(2.8, 4.2) + (r.air_vy - r.v * rd(r).grade_at(r.s) if r.air else 0.0)
	r.air = false
	r.air_h = 0.0
	r.trick = ""
	r.fly_v = r.v * 0.92
	r.fly_vd = side * rng.randf_range(0.6, 2.2)
	r.spin = rng.randf_range(4.0, 9.0) * (1.0 if rng.randf() < 0.5 else -1.0)

func _update_flight(r: Rider, dt: float) -> void:
	r.fly_vy -= G * dt
	r.fly_y += r.fly_vy * dt
	var on_ground := r.fly_y <= 0.18
	if on_ground:
		r.fly_y = 0.18
		r.fly_vy = abs(r.fly_vy) * 0.34
		if r.fly_vy < 0.5:
			r.fly_vy = 0.0
		r.fly_v = move_toward(r.fly_v, 0.0, 36.0 * dt)
		r.fly_vd *= exp(-3.0 * dt)
		r.spin *= exp(-2.6 * dt)
	r.fly_s += r.fly_v * dt
	r.fly_d = clamp(r.fly_d + r.fly_vd * dt, -13.0, 13.0)

func hurt_me(dmg: float, side: int) -> void:
	if me.inv > 0.0 or me.state != RIDE or phase != "race":
		return
	dmg = round(dmg * (1.0 - 0.5 * me.prot) * dmg_k)
	me.hp -= dmg
	me.last_hit = t
	me.flash = 0.12
	me.push += side * 0.9 * X2M * 0.6
	ev("hurt", dmg)
	if me.hp <= 0.0:
		me.hp = 0.0
		crash("knock")

# ---------- tricks ----------
const TRICKS := {"nohands": ["Без рук", 1], "nacnac": ["Нак-нак", 1], "superman": ["Супермен", 2], "heel": ["Ноги в стороны", 2],
	"seat": ["Стойка на сиденье", 3], "whip": ["Байк вбок", 3], "flip": ["Сальто", 5]}

# The longer he is going to be in the air, the bigger the trick. The careful ones keep it small.
func pick_trick(r: Rider, flight: float) -> String:
	var tier := 0
	if flight >= 1.2:
		tier = 4
	elif flight >= 0.9:
		tier = 3
	elif flight >= 0.6:
		tier = 2
	elif flight >= 0.38:
		tier = 1
	if not r.is_me:
		tier = min(tier, {"coward": 1, "calm": 2, "blocker": 3}.get(r.style, 4))
		if r.is_cop:
			tier = min(tier, 1)
	match tier:
		1:
			return "nohands" if rng.randf() < 0.5 else "nacnac"
		2:
			return "superman" if rng.randf() < 0.6 else "heel"
		3:
			return "seat" if rng.randf() < 0.5 else "whip"
		4:
			return "flip"
	return ""

# After the line: the first three are happy, the rest show it each in his own way, some sulk, some rage
const MOODS := {"maniac": ["angry", 1.0], "brawler": ["angry", 0.9], "thief": ["angry", 0.6], "blocker": ["angry", 0.75],
	"racer": ["angry", 0.5], "calm": ["sad", 0.5], "coward": ["sad", 0.8]}

func set_emote(r: Rider, place_v: int) -> void:
	r.emote_t = 0.0
	if place_v >= 1 and place_v <= 3:
		r.emote = "joy"
		r.emote_k = [1.0, 0.8, 0.6][place_v - 1]
		return
	var mood: Array = ["angry", 0.7] if r.is_me else MOODS.get(r.style, ["angry", 0.6])
	r.emote = mood[0]
	r.emote_k = clamp(float(mood[1]) * (0.7 + 0.5 * r.aggr), 0.3, 1.0) if not r.is_me else float(mood[1])

func trick_name(tr_id: String) -> String:
	return TRICKS[tr_id][0] if TRICKS.has(tr_id) else ""

# coming down: soft is nothing, hard costs speed and the bike, too hard is a fall
func _land(v_in: float) -> void:
	var m := me
	var dist: float = m.s - m.air_s0
	var done_trick: String = m.trick
	m.trick = ""
	if phase != "race":
		return
	if v_in > 9.5:
		crash("landing", dial(m, m.v))
		return
	if done_trick != "":
		stats.tricks += 1
		stats.trick_pts += int(TRICKS[done_trick][1])
		ev("trick", done_trick)
	if v_in > 6.5:
		m.v *= 1.0 - min(0.2, 0.04 * (v_in - 6.5))
		m.bike_hp = max(1.0, m.bike_hp - (v_in - 6.5) * 2.5 * dmg_k)
		show_banner((trick_name(done_trick) + "! Жёстко") if done_trick != "" else "Жёсткая посадка", true)
	elif done_trick != "":
		show_banner("%s! %d м" % [trick_name(done_trick), int(round(dist))])
	elif dist > 15.0:
		show_banner("Прыжок %d м" % int(round(dist)))
	ev("land", v_in)

func lose_weapon() -> String:
	var w := me.weapon
	if w == "none":
		return ""
	if me.start_w == w and not me.start_gone:
		me.start_gone = true
		ev("stock", w)
	me.weapon = "none"
	ev("weapon")
	return w

func crash(why: String, kmh_at := -1.0) -> void:
	if me.state != RIDE or me.inv > 0.0 or phase != "race":
		return
	var kmh: float = dial(me, me.v) if kmh_at < 0.0 else kmh_at
	me.bustable = false
	for c in cops:
		if c.state == RIDE and abs(c.s - me.s) < BUST_M:
			me.bustable = true
	me.state = DOWN
	me.down_t = 0.0
	me.attack = null
	me.falls += 1
	me.bike_rot = 0.0
	_down_start(me)
	var loss := {"head": 45.0, "car": 30.0, "pole": 25.0, "wall": 25.0, "rear": 20.0, "off": 18.0}.get(why, 12.0) as float
	me.bike_hp = max(0.0, me.bike_hp - loss * dmg_k)
	if why == "knock":
		me.hp = max(me.hp, 50.0)
	me.hp = max(0.0, me.hp - D.fall_injury(kmh, me.prot, why == "knock") * dmg_k)
	me.fall_kmh = round(kmh)
	me.dead = me.hp <= 0.0
	_launch(me, 1 if me.lean >= 0.0 else -1)
	var lost := lose_weapon()
	if me.dead:
		show_banner("Скорая уже едет", true)
	elif lost != "":
		show_banner("Потерял " + str(weapon_def(lost).acc), true)
	elif why == "off":
		show_banner("Вылетел с дороги", true)
	elif why == "head":
		show_banner("Лоб в лоб", true)
	elif why == "rear":
		show_banner("Въехали сзади", true)
	elif why == "pillar":
		show_banner("В опору моста", true)
	elif why == "wall":
		show_banner("В стену тоннеля", true)
	elif why == "rock":
		show_banner("На камень", true)
	elif why == "hole":
		show_banner("Яма", true)
	elif why == "landing":
		show_banner("Не удержал посадку", true)
	elif why == "ped":
		show_banner("Как в стену", true)
	elif why != "knock":
		show_banner("Авария", true)
	else:
		show_banner("Тебя вырубили", true)
	ev("crash", why)

# what he hit: a tunnel wall, a bridge pillar, a rock on the shortcut, a pole by the road
func _solid_why(r: Rider) -> String:
	if r.path != 0:
		return "rock" if abs(r.d) < rd(r).edge else "pole"
	if road.feature_at(r.s, "tunnel") != null:
		return "wall"
	for f in road.features:
		if f.kind == "bridge" and abs(float(f.s) - r.s) < 2.0:
			return "pillar"
	return "pole"

# potholes on the shortcut: a jolt, and a fall if you hit one flat out
func _potholes(m: Rider, prev_s: float) -> void:
	for b in rd(m).bumps:
		if float(b[0]) > prev_s and float(b[0]) <= m.s and abs(float(b[1]) - m.d) < 0.75:
			var pct: float = m.v / m.top
			if pct > 0.82 and rng.randf() < 0.35:
				crash("hole")
				return
			m.v *= 0.95
			m.push += (1.0 if rng.randf() < 0.5 else -1.0) * rng.randf_range(1.5, 3.0)
			show_banner("Яма!", true)
			ev("bump")
			return

func _start_chase(c: Rider, who: Rider = null) -> void:
	c.state = RIDE
	c.target = who if who != null else me
	c.v = max(c.v, c.target.v * 0.35)
	c.lane = 5.4
	if abs(c.s - me.s) < 150.0:
		show_banner("Сирена!", true)
		_say(c, 1.0)
	ev("siren", true)

# Cops go for whichever racer is closest. Whoever just hit one gets his full attention.
func _nearest_racer(f: Rider) -> Rider:
	var best: Rider = null
	var bd := 1e9
	for r in riders:
		if r.is_cop or r.state != RIDE or r.finished:
			continue
		if r.is_me and phase != "race":
			continue
		var dist: float = abs(r.ps - f.ps) + (abs(r.d - f.d) * 0.5 if r.path == f.path else 30.0)
		if dist < bd:
			bd = dist
			best = r
	return best

func _pick_target(f: Rider) -> void:
	if f.angry > 0.0 and me.state == RIDE and phase == "race":
		f.target = me
		return
	var near := _nearest_racer(f)
	if near == null:
		f.target = null
		return
	var cur := f.target
	var keep: bool = cur != null and cur.state == RIDE and not cur.finished and (not cur.is_me or phase == "race")
	if keep:
		var cur_d: float = abs(cur.ps - f.ps) + abs(cur.d - f.d) * 0.5
		var near_d: float = abs(near.ps - f.ps) + abs(near.d - f.d) * 0.5
		if cur_d < near_d + 5.0:
			return
	f.target = near

func _cop_hit(f: Rider, tg: Rider, w: Dictionary, side: int) -> void:
	if tg.inv > 0.0 or tg.state != RIDE:
		return
	var near_me: bool = abs(tg.ps - me.ps) < 120.0
	tg.hp -= w.foe * tr.foeDmg * 1.2 * (1.0 - 0.5 * tg.prot)
	tg.stun = 0.45
	tg.flash = 0.12
	tg.push += side * 2.5
	if near_me:
		ev("hit", tg, f.weapon)
	if tg.hp <= 0.0:
		ko_foe(tg, side, false, "")
		# knocked off by the police: about half the time he stays with them, otherwise he scrambles back on and the cop,
		# busy with his report, lets him go for a while
		if tg.out or rng.randf() < 0.45:
			tg.out = true
			tg.arrested = true
			tg.down_dur = 1e9
			if near_me:
				show_banner("Коп взял: " + tg.name)
		else:
			f.calm_t = 12.0
			f.target = null
			if near_me:
				show_banner("%s ушёл от копа" % tg.name)

func _say(f: Rider, chance: float) -> void:
	if f.lines.is_empty() or rng.randf() > chance or t < say_at:
		return
	say_at = t + 3.5
	var i: int = rng.randi() % f.lines.size()
	say_txt = f.name + ": " + str(f.lines[i])
	ev("say", say_txt, f.voice_id, i)

# the police or the ambulance took him: nothing lies on the road any more, traffic goes by
func clear_body(r: Rider, side_v: float) -> void:
	r.gone = true
	r.fly_d = side_v * 40.0

func live_place() -> int:
	var p := 1
	for f in foes:
		if not f.is_cop and not f.out and (f.finished or f.ps > me.ps):
			p += 1
	return p

# how many are still in the race, you included: the dead and the arrested drop off the count
func racers_left() -> int:
	var n := 1
	for f in foes:
		if not f.is_cop and not f.out:
			n += 1
	return n

# ---------- bends: how fast a rider can be here and still make everything he can see ----------
func corner_limit(s: float, v: float, a_grip: float, a_brake: float, margin := 0.92, on: Road = null, branch_i := -1) -> float:
	var rr: Road = road if on == null else on
	var lim := 1e9
	var look: float = max(50.0, v * v / (2.0 * a_brake) + v * 0.8)
	var ds := 8.0
	var x := 0.0
	var b: Road = null if branch_i < 0 else road.branches[branch_i]
	while x < look:
		# a rider heading for a side road reads the side road's bends once he gets to it
		var k: float
		if b != null and s + x >= b.s0:
			k = abs(b.kappa_at(s + x - b.s0))
		else:
			k = abs(rr.kappa_at(s + x))
		if k > 0.0005:
			var vk := sqrt(a_grip * margin / k)
			var allowed := sqrt(vk * vk + 2.0 * a_brake * 0.9 * max(0.0, x - v * 0.25))
			lim = min(lim, allowed)
		x += ds
	return lim

# ---------- player ----------
# Same steering model as the 2D game, in metres per second across the road:
# the bars give a sideways speed, a bend pulls you to its outside with the square of your speed.
func steer_auth(m: Rider) -> float:
	var pct: float = m.v / m.top
	var auth: float = 2.5 * m.st.steer * (0.4 + 0.6 * min(1.0, pct * 1.4)) * (1.0 - 0.25 * pct) * X2M * STEER_F
	return min(auth, m.v * 0.75)

func bend_pull(m: Rider, s: float) -> float:
	return rd(m).kappa_at(s) * m.v * m.v * 1.487 * m.st.grip_f * STEER_F * (1.15 if gravel(m) else 1.0)

# corner limit for a rider on whatever road he is on, and the side road he means to take
func _limit_for(r: Rider, margin: float) -> float:
	var bi := branch_ahead(r, 400.0)
	var takes: bool = bi >= 0 and ((r.is_me and bot_branch == "take") or _wants_branch(r, bi))
	var a_grip: float = r.a_grip * (0.85 if gravel(r) else 1.0)
	var lim := corner_limit(r.s, r.v, a_grip, r.a_brake, margin, rd(r), bi if takes else -1)
	# a crest you fly off: riders know how fast it can be jumped and still landed, the reckless push it
	if r.path == 0:
		for kk in road.kickers:
			var x: float = float(kk.s) - r.s
			if x > -2.0 and x < 400.0:
				var vs: float = float(kk.v_safe) * (1.08 if r.style == "maniac" else 0.97)
				lim = min(lim, sqrt(vs * vs + 2.0 * r.a_brake * 0.85 * max(0.0, x - r.v * 0.25)))
	return lim

# ---------- hills ----------
# what gravity does along the road, m/s2: + holds you back uphill, - pulls you on downhill
func slope_pull(r: Rider) -> float:
	var g: float = rd(r).grade_at(r.s)
	return G * g / sqrt(1.0 + g * g)

# The bike's own push and what holds it back, for the player, in m/s2. On the flat their difference is the old
# acceleration curve exactly: full at a standstill, a little left at top speed where the rev limiter stops it.
# Past top speed (downhill) the engine is past its peak and its push fades out over 15 %.
func drag(r: Rider, p: float) -> float:
	return r.top * (0.02 + 0.05 * p)

func thrust(r: Rider, p: float) -> float:
	var a: float = r.top * r.acc
	if p <= 1.0:
		return a * (1.0 - 0.96 * p) + drag(r, p)
	return (a * 0.04 + drag(r, 1.0)) * clamp(1.0 - (p - 1.0) / 0.15, 0.0, 1.0)

# a rival's speed here against his flat top speed: the same balance of push, drag and gravity, solved for where it settles
func slope_cap(acc: float, top: float, gs: float) -> float:
	var a: float = acc * top
	if gs > -0.15:
		return clamp((1.0 - gs / a) / 0.96, 0.3, 1.0)
	var d1: float = top * 0.07
	return clamp(1.0 + 0.15 * (1.0 - max(0.0, d1 + gs) / (a * 0.04 + d1)), 1.0, 1.35)

# Into the air where the road drops away faster than gravity can follow, and back down onto it.
# Returns how hard he came down (m/s into the road) on the frame he lands, -1 otherwise.
func _vertical(r: Rider, dt: float, s_prev: float) -> float:
	var on := rd(r)
	if not r.air:
		r.air_h = 0.0
		var sj: float = on.takeoff_between(s_prev, r.s, r.v) if r.state == RIDE else -1.0
		if sj < 0.0:
			return -1.0
		# off the edge of the crest, and already this far along the arc
		var tt: float = (r.s - sj) / max(1.0, r.v)
		var g0: float = on.grade_at(sj - 0.5)
		r.air = true
		r.air_y = on.height_at(sj) + r.v * g0 * tt - 0.5 * G * tt * tt
		r.air_vy = r.v * g0 - G * tt
		r.air_t = tt
		r.air_s0 = sj
		r.air_h = r.air_y - on.height_at(r.s)
		var flight: float = on.flight_time(r.s, r.air_y, r.air_vy, r.v)
		r.trick = pick_trick(r, flight)
		r.trick_len = max(0.2, flight - 0.3)
		r.trick_t = -0.1
		if r.is_me:
			ev("air")
		return -1.0
	r.air_t += dt
	r.trick_t += dt
	r.air_vy -= G * dt
	r.air_y += r.air_vy * dt
	var ground: float = on.height_at(r.s)
	r.air_h = r.air_y - ground
	if r.air_h > 0.0:
		return -1.0
	r.air = false
	r.air_h = 0.0
	var g: float = on.grade_at(r.s)
	return max(0.0, (r.v * g - r.air_vy) / sqrt(1.0 + g * g))

func gear_span(k: int) -> float:
	return pow(float(k + 1) / me.gears, 0.72) * (1.06 if k == me.gears - 1 else 1.0)

func _update_gear(dt: float, pulling: bool) -> void:
	var p: float = me.v / me.top
	if me.shift_t > 0.0:
		me.shift_t -= dt
	if me.state == RIDE and me.shift_t <= 0.0:
		if pulling and me.gear < me.gears - 1 and p / gear_span(me.gear) >= 0.97:
			me.gear += 1
			me.shift_t = me.shift_len
			stats.shifts += 1
			ev("shift", true)
		elif me.gear > 0 and p < gear_span(me.gear - 1) * 0.6:
			me.gear -= 1
			me.shift_t = me.shift_len * 0.5
			ev("shift", false)
	var target: float = clamp(p / gear_span(me.gear), 0.28 if me.v > me.top * 0.02 else 0.1, 1.0)
	if me.air and me.gas_on:
		target = 1.0    # the back wheel spins free
	me.rpm += (target - me.rpm) * min(1.0, dt * (30.0 if me.shift_t > 0.0 else 14.0))

func _lane_clear(lane: float, within_extra: float) -> bool:
	for o in cars:
		var e: float = o.s - me.s
		var closing: float = me.v - o.v
		if e > -8.0 and e < max(30.0, closing * 2.4) + within_extra and abs(o.d - lane) < o.hw + 1.1:
			return false
	return true

# nothing alongside between here and that lane
func _path_clear(lane: float) -> bool:
	var lo: float = min(me.d, lane)
	var hi: float = max(me.d, lane)
	for o in cars:
		var e: float = o.s - me.s
		if e > -o.len and e < 7.0 + max(0.0, me.v - o.v) * 0.7 and o.d + o.hw + 0.5 > lo and o.d - o.hw - 0.5 < hi and abs(o.d - me.d) > 0.3:
			return false
	return true

func _bot_input() -> void:
	var lim := _limit_for(me, 0.9)
	var tx := me.bot_lane
	me.bot_block = 0.0
	var bi := branch_ahead(me, 220.0)
	if me.path != 0:
		tx = 0.0
	elif bi >= 0 and bot_branch == "take":
		tx = road.branches[bi].side * 5.4
	elif bi >= 0 and road.branches[bi].side > 0 and road.branches[bi].s0 - me.s < 90.0:
		tx = 1.8
	if me.path != 0:
		pass
	elif not _lane_clear(tx, 0.0):
		var free: Array = []
		for v2 in [1.8, 5.4, -1.8, -5.4]:
			if _lane_clear(v2, 8.0) and _path_clear(v2):
				free.append(v2)
		if free.size() > 0:
			free.sort_custom(func(a: float, b: float) -> bool: return abs(a - me.d) + (6.0 if a < 0.0 else 0.0) < abs(b - me.d) + (6.0 if b < 0.0 else 0.0))
			tx = free[0]
		else:
			for c in cars:
				var e: float = c.s - me.s
				var closing: float = max(0.0, me.v - c.v)
				if c.dir > 0 and e > 0.0 and e < closing * closing / 18.0 + 18.0 and abs(c.d - me.d) < 2.2:
					me.bot_block = max(0.05, c.v * 0.95)
					break
	elif tx < 0.0 and _lane_clear(1.8, 15.0) and not (bi >= 0 and bot_branch == "take"):
		tx = 1.8
	var ob: Variant = rd(me).solid_ahead(me.s, tx, max(30.0, me.v * 1.8))
	if ob != null:
		tx = float(ob[1]) + (float(ob[2]) + 1.5) * (1.0 if me.d >= float(ob[1]) else -1.0)
	if me.path == 0:
		me.bot_lane = tx
		for p in peds:
			var dp: float = p.s - me.s
			if p.state != 3 and dp > 0.0 and dp < max(30.0, me.v * 1.6) and abs(p.d + p.dir * p.v * dp / max(5.0, me.v) - tx) < 1.8:
				tx = p.d + (2.6 if me.d >= p.d else -2.6)
				break
	inp.steer = clamp((tx - me.d) * 0.55 + bend_pull(me, me.s) / max(1.0, steer_auth(me)), -1.0, 1.0)
	if bot_human:
		_hum_t -= 1.0 / 60.0
		if _hum_t <= 0.0:
			_hum_t = 0.1
			_hum_steer = 0.0 if abs(inp.steer) < 0.3 else sign(inp.steer)
		inp.steer = _hum_steer
	if me.bot_block > 0.0 and me.v > me.bot_block:
		inp.gas = false
		inp.brake = true
	else:
		inp.gas = me.v < lim * 0.97
		inp.brake = me.v > lim * 1.02
		if bot_phone:
			inp.gas = not inp.brake
	inp.hand = false
	inp.kick = false
	if not bot_peace:
		var tg := nearest_foe()
		if tg != null and abs(tg.d - me.d) < weapon_def(me.weapon).reach * REACH_M:
			if me.no_hand or rng.randf() < 0.25:
				inp.kick = true
			else:
				inp.hand = true

func _update_me(dt: float) -> void:
	if me_parked:
		return
	var m := me
	var top := m.top
	var pct: float = m.v / top
	var k_road := rd(m).kappa_at(m.s)
	var prev_s := m.s
	m.inv = max(0.0, m.inv - dt)
	m.flash = max(0.0, m.flash - dt)
	var stopping := phase == "finish" or phase == "over"
	var auto := phase != "race" or bot
	if m.state == RIDE:
		if auto and not stopping:
			_bot_input()
		var steer: float = inp.steer
		var brk: bool = inp.brake and not stopping
		var gas: bool = inp.gas and not brk and not stopping
		var pull: float = bend_pull(m, m.s)
		var auth: float = steer_auth(m)
		if stopping:
			steer = clamp((clamp(m.d, 1.8, 5.4) - m.d) * 0.55 + pull / max(1.0, auth), -1.0, 1.0)
		m.sv += (steer - m.sv) * min(1.0, dt * 7.0)
		var off: bool = abs(m.d) > rd(m).edge
		var over: bool = abs(pull) > auth * 1.15
		m.slide = abs(pull) > auth * 0.82 and m.v > top * 0.3
		var bars: float = 0.0 if m.air else m.sv * auth * (0.68 if over else (0.88 if m.slide else 1.0))
		var lateral: float = bars - pull
		m.lat = lateral + m.push
		m.d += m.lat * dt
		m.push *= exp(-5.0 * dt)
		# what you see: the bike points where it is really going and leans for the turn it is actually making
		var want_psi: float = atan2(lateral + m.push, max(4.0, m.v))
		m.psi += (want_psi - m.psi) * min(1.0, dt * 9.0)
		var v2: float = m.v * m.v
		var a_req: float = v2 * rd(m).kappa_at(m.s)
		var q: float = bars / pull if abs(pull) > 0.5 else 0.0
		var a_eff: float = a_req * clamp(q, -0.2, 1.25)
		var want_lean: float = atan2(a_eff, G) * 0.8 + m.sv * 0.24 * (1.0 - min(1.0, abs(q)))
		want_lean = clamp(want_lean, -0.75, 0.75) * clamp(m.v / 8.0, 0.0, 1.0)
		m.lean += (want_lean - m.lean) * min(1.0, dt * 10.0)
		m.s += m.v * cos(m.psi) * dt
		# pedals
		m.gas_on = gas
		var gs: float = slope_pull(m)
		var v_was: float = m.v
		if m.air:
			pass    # nothing to push on and nothing to brake against: the speed carries over
		elif stopping:
			m.v -= top * 0.3 * dt
		elif brk:
			m.v -= (m.a_brake + gs) * dt
		elif gas:
			if m.shift_t <= 0.0:
				m.v += (thrust(m, pct) - drag(m, pct) - gs) * dt
			else:
				m.v -= gs * dt
		else:
			m.v -= (drag(m, pct) + gs) * dt
		# the rev limiter in top gear holds the bike at its top speed on the flat and uphill; downhill gravity carries it past
		if v_was <= top and m.v > top and gs > -0.15:
			m.v = top
		if off and m.v > top * 0.4 and not m.air:
			m.v -= top * 0.75 * m.st.off * dt
			ev("dust")
		# gravel holds you back: no more than 80 % of top speed on the shortcut
		if gravel(m) and m.v > top * 0.8:
			m.v -= top * 0.6 * dt
		m.v = clamp(m.v, 0.0, top * 1.35)
		var landed: float = _vertical(m, dt, prev_s)
		if landed >= 0.0:
			_land(landed)
		if phase == "race" and m.inv <= 0.0 and m.state == RIDE:
			if m.path == 0 and m.air_h < 1.4:
				_car_contact(dt)
			if m.state == RIDE and m.path != 0 and not m.air:
				_potholes(m, prev_s)
			if m.state == RIDE:
				if off and pct > 0.62 and dial(m, m.v) > 110.0 and not m.air:
					m.off_t += dt
				else:
					m.off_t = max(0.0, m.off_t - dt * 2.0)
				if m.off_t > 0.3:
					m.off_t = 0.0
					crash("off")
			if m.state == RIDE and m.air_h < 2.0 and rd(m).solid_hit(m.s, m.d):
				crash(_solid_why(m))
		m.d = clamp(m.d, -(rd(m).edge + 4.4), rd(m).edge + 4.4)
		if m.state == RIDE:
			_update_path(m, prev_s)
		if m.state == RIDE:
			if m.attack != null:
				var a: Dictionary = m.attack
				a.t += dt
				if not a.done and a.t >= a.w.hit_at:
					a.done = true
					_resolve_hit(a)
				if m.attack != null and a.t >= a.w.cd:
					m.attack = null
			elif phase == "race":
				if inp.hand:
					try_attack("hand")
				elif inp.kick:
					try_attack("kick")
			if m.hp < 100.0 and t - m.last_hit > 4.0 and phase == "race":
				m.hp = min(100.0, m.hp + 1.5 * dt)
	else:
		var rise_ok: bool = phase == "race" and not m.dead and not m.bustable and m.bike_hp > 0.0
		var up := _update_down(m, dt, rise_ok)
		if phase == "race":
			if m.dead:
				if m.down_t > 1.6:
					end_race("dead")
			elif m.down_t > 0.8 and m.bustable:
				end_race("busted")
			if phase == "race" and not m.dead and m.down_t > 1.4 and m.bike_hp <= 0.0:
				end_race("wrecked")
			if phase == "race" and up:
				m.state = RIDE
				_safe_spawn(m)
				m.off_t = 0.0
				m.v = 0.0
				m.hp = max(m.hp, 15.0)
				m.inv = 1.5
				m.sv = 0.0
				m.push = 0.0
				m.lean = 0.0
				m.a_lat = 0.0
				m.psi = 0.0
				m.bike_rot = 0.0
				ev("up")
	_update_gear(dt, m.state == RIDE and not stopping and m.gas_on)
	_calc_ps(m)
	if m.emote != "":
		m.emote_t += dt
	if phase == "race" and m.path == 0 and m.s >= road.finish_s:
		final_place = live_place()
		m.place = final_place
		set_emote(m, final_place)
		stats.t_finish = t
		end_kind = "finish"
		end_t = 3.6
		phase = "finish"
		show_banner("Первый!" if final_place == 1 else "Финиш")
		ev("siren", false)
		if m.state == DOWN:
			m.state = RIDE
			m.inv = 9.0

func end_race(kind: String) -> void:
	end_kind = kind
	end_t = 1.0
	phase = "finish"
	final_place = 0
	ev("siren", false)

# ---------- rivals and cops ----------
func _update_foe(f: Rider, dt: float) -> void:
	var m := me
	f.flash = max(0.0, f.flash - dt)
	f.inv = max(0.0, f.inv - dt)
	f.stun = max(0.0, f.stun - dt)
	_calc_ps(f)
	if f.state == WAIT:
		if phase == "race":
			var near := _nearest_racer(f)
			if near != null and near.path == 0 and near.s > f.s - 40.0 and near.s < f.s + 60.0:
				_start_chase(f, near)
		return
	if f.path == 0 and f.s >= road.length - 20.0:
		f.v = 0.0
		return
	if f.state == DOWN:
		if _update_down(f, dt, not f.out and not f.is_cop):
			f.state = RIDE
			f.hp = f.max_hp * 0.6
			f.v = 0.0
			if f.path == 0:
				_safe_spawn(f)
			f.inv = 1.5
			f.push = 0.0
			f.vx = 0.0
			f.bike_rot = 0.0
			f.lane = clamp(f.d, -rd(f).half + 1.8, rd(f).half - 1.8) if f.path == 0 else clamp(f.d, -1.0, 1.0)
		return
	var tg: Rider = m
	if f.is_cop:
		f.retarget_t -= dt
		if f.calm_t > 0.0:
			f.calm_t -= dt
			f.target = null
			f.v = max(0.0, f.v - v_top * 0.3 * dt)
			f.s += f.v * dt
			return
		if f.retarget_t <= 0.0 or f.target == null or f.target.state != RIDE:
			f.retarget_t = 0.4
			_pick_target(f)
		if f.target == null:
			f.v = max(0.0, f.v - v_top * 0.3 * dt)
			f.s += f.v * dt
			return
		tg = f.target
	var same: bool = tg.path == f.path
	var dz: float = (f.s - tg.s) if same else (f.ps - tg.ps)
	var adz: float = abs(dz)
	var tgt: float
	var prev_s := f.s
	f.look_t -= dt
	if f.look_t <= 0.0:
		f.look_t = 0.2
		f.lim = _limit_for(f, 0.9)
	if f.is_cop:
		# closes up until he is right alongside, then holds there and swings. There is no timer: only a knockout stops him
		tgt = max(0.0, tg.v + clamp(-dz * 0.8, -8.0, max(8.0, v_top * 0.35)))
		tgt = min(tgt, f.lim)
	else:
		var top_here: float = f.top * slope_cap(f.acc, f.top, slope_pull(f))
		tgt = top_here * f.skill
		tgt = min(tgt, f.lim)
		if f.style == "brawler" and adz < 12.0 and m.state == RIDE:
			# comes alongside and stays there to fight
			tgt = min(f.top * 1.07, max(m.v + clamp(-dz * 0.8, -5.0, 6.0), v_top * 0.2))
		if f.style == "coward" and f.angry > 0.0:
			tgt *= 1.06
		if m.state == RIDE and dz < -2.0 and dz > -45.0 and (f.style == "brawler" or (f.style == "thief" and m.weapon != "none")):
			tgt *= 1.07
		# difficulty: on easy whoever is ahead of you eases off by up to 15 %, on hard whoever is behind pushes up to 15 % past his bike
		var boost := 1.0
		if solo or diff == 1 or m.state == WAIT:
			pass
		elif diff == 0 and dz > 5.0:
			tgt *= 1.0 - 0.15 * clamp((dz - 5.0) / 25.0, 0.0, 1.0)
		elif diff == 2 and dz < -5.0:
			boost = 1.0 + 0.15 * clamp((-dz - 5.0) / 25.0, 0.0, 1.0)
			tgt = min(f.lim, tgt * boost)
		# whatever he wants, his bike goes no faster than it goes: his times stand next to yours in the table
		tgt = min(tgt, top_here * boost)
		if f.finished:
			tgt = v_top * 0.6
	if f.stun > 0.0:
		tgt *= 0.82
	if abs(f.d) > rd(f).edge:
		tgt *= 0.6
	var pull: float
	if f.is_cop:
		pull = 0.3 * v_top
	else:
		pull = f.acc * f.top * max(0.18 if (diff == 2 and dz < -10.0 and not solo) else 0.06, 1.0 - 0.96 * f.v / f.top)
	if gravel(f):
		tgt = min(tgt, f.top * 0.8)
	if not f.air:
		var gs: float = slope_pull(f)
		f.v += clamp(tgt - f.v, -(f.a_brake + gs) * dt, (pull - gs) * dt)
	f.v = max(0.0, f.v)
	# steering
	f.lane_t -= dt
	if f.lane_t <= 0.0:
		if f.path != 0:
			f.lane = rd(f).half * (0.4 if rng.randf() < 0.5 else -0.4)
		else:
			f.lane = LANES[1] if (f.style == "maniac" and rng.randf() < 0.25) else MY_LANES[rng.randi() % 2]
		f.lane_t = rng.randf_range(2.5, 6.0)
	var tx: float = f.lane
	# a side road coming up: get into its lane, or keep out of it
	var bi := branch_ahead(f, 170.0)
	if bi >= 0:
		var bb: Road = road.branches[bi]
		if _wants_branch(f, bi):
			tx = bb.side * 5.4
		elif bb.side > 0 and bb.s0 - f.s < 90.0 and tx > 3.6:
			tx = 1.8
	f.angry = max(0.0, f.angry - dt)
	var sty := "cop" if f.is_cop else f.style
	var live := phase == "race" and tg.state == RIDE and tg.inv <= 0.0 and same
	var lane_lim: float = 6.6 if f.path == 0 else rd(f).half - 0.5
	var range_m: float = {"cop": 70.0, "brawler": 32.0, "thief": 32.0 if m.weapon != "none" else 12.0, "maniac": 15.0, "blocker": 13.0, "racer": 4.5, "calm": 4.5, "coward": 0.0}[sty]
	if f.angry > 0.0 and sty != "coward":
		range_m = max(range_m, 25.0)
	if live and adz < range_m:
		var hash_v := (f.name.length() * 7) % 3
		tx = clamp(tg.d + (-1.0 if f.d < tg.d else 1.0) * (1.25 + hash_v * 0.3), -lane_lim, lane_lim)
	if live and sty == "blocker" and dz > 2.5 and dz < 28.0 and m.path == f.path:
		tx = clamp(m.d, -lane_lim, lane_lim)
	if live and sty == "coward" and f.angry > 0.0 and adz < 30.0 and m.path == f.path:
		tx = lane_lim if f.d >= m.d else -lane_lim
	if live and not f.said and adz < 13.0:
		f.said = true
		_say(f, 1.0 if f.is_cop else 0.5)
	if live and f.is_cop and adz < 30.0:
		f.talk_t -= dt
		if f.talk_t <= 0.0:
			f.talk_t = rng.randf_range(7.0, 13.0)
			_say(f, 1.0)
	# people on the road: round them; a maniac, or a brawler with a grudge, goes for you if you are on foot
	var look_p: float = max(25.0, f.v * 1.3)
	if f.path == 0:
		for p in peds:
			var dp: float = p.s - f.s
			if p.state != 3 and dp > 0.0 and dp < look_p and abs(p.d - f.d) < 1.9:
				tx = p.d + (2.5 if f.d >= p.d else -2.5)
				break
	if m.state == DOWN and m.run_phase >= 1 and m.path == f.path and phase == "race":
		var dm: float = m.fly_s - f.s
		if dm > 0.0 and dm < look_p and abs(m.fly_d - f.d) < 2.5:
			if sty == "maniac" or (sty == "brawler" and f.angry > 0.0):
				tx = m.fly_d
			elif abs(m.fly_d - f.d) < 1.9:
				tx = m.fly_d + (2.5 if f.d >= m.fly_d else -2.5)
	for c in (cars if f.path == 0 else []):
		var dd: float = c.s - f.s
		if dd > 0.0 and dd < (16.0 + (f.v - c.v) * 0.9) * (0.5 if sty == "maniac" else 1.0) and abs(c.d - f.d) < 2.3:
			var nx: float = c.d + (-3.6 if f.d <= c.d else 3.6)
			if abs(nx) > 6.6 or (nx < 0.0 and c.dir > 0 and rng.randf() < 0.02):
				nx = c.d + (3.6 if f.d <= c.d else -3.6)
			tx = nx
			break
	if f.is_cop and f.path == 0 and abs(f.d) > 7.2:
		tx = sign(f.d) * 5.6
	var ob: Variant = rd(f).solid_ahead(f.s, tx, max(25.0, f.v * 1.6))
	if ob != null:
		tx = float(ob[1]) + (float(ob[2]) + 1.4) * (1.0 if f.d >= float(ob[1]) else -1.0)
	var lat_max: float = max(1.5, f.v * 0.45)
	var want: float = clamp(clamp(tx - f.d, -7.2, 7.2) * 1.5 * (0.72 + 0.006 * f.hand), -lat_max, lat_max)
	f.vx += (want - f.vx) * min(1.0, dt * 5.0)
	f.lat = f.vx + f.push
	f.d = clamp(f.d + f.lat * dt, -(rd(f).edge + 4.4), rd(f).edge + 4.4)
	f.push *= exp(-3.0 * dt)
	var path0 := f.path
	f.s += f.v * dt
	_update_path(f, prev_s)
	# onto or off a side road s jumps to another road's count: no crest to look for in between
	var landed: float = _vertical(f, dt, prev_s if f.path == path0 else f.s)
	if landed >= 0.0:
		f.trick = ""
	if landed > 9.0 and (not f.is_cop or t - f.hit_t < 2.5):
		ko_foe(f, 1 if f.d >= 0.0 else -1, false, "landing")
		return
	var k: float = rd(f).kappa_at(f.s)
	var a_lat: float = clamp(f.v * f.v * k, -f.a_grip, f.a_grip) + f.vx * 3.5
	f.lean += (clamp(atan2(a_lat, G) * 0.8, -0.75, 0.75) * clamp(f.v / 8.0, 0.0, 1.0) - f.lean) * min(1.0, dt * 8.0)
	f.psi = atan2(f.vx, max(4.0, f.v))
	f.rpm = clamp(f.v / max(1.0, f.top), 0.2, 1.0)
	# crashes
	var can_crash: bool = not f.is_cop or t - f.hit_t < 2.5
	if f.inv <= 0.0 and f.air_h < 1.4:
		for c in (cars if f.path == 0 else []):
			var dd2: float = c.s - f.s
			if abs(dd2) < c.len * 0.5 + 1.0 and abs(c.d - f.d) < c.hw + 0.35:
				if c.dir > 0 and f.v <= c.v:
					# the car caught up: it waits behind, or the rival slides off its side
					if dd2 < 0.0:
						c.s = f.s - (c.len * 0.5 + 1.0)
						c.v = f.v
					else:
						f.d = c.d + (1.0 if f.d >= c.d else -1.0) * (c.hw + 0.35)
					continue
				if can_crash:
					ko_foe(f, 1 if f.d >= c.d else -1, false, "car")
					f.v = max(0.0, c.v) * 0.5
					return
				f.v = max(0.0, c.v)
				break
		if can_crash and rd(f).solid_hit(f.s, f.d):
			ko_foe(f, 0, false, "pole")
			f.v *= 0.3
			return
	# shove with the player
	if tg.is_me and same and m.state == RIDE and adz < 2.2 and abs(f.d - m.d) < 1.0:
		var sd := 1 if f.d >= m.d else -1
		f.d += sd * 4.0 * dt
		m.d -= sd * 2.5 * dt
	# attack
	f.cd -= dt
	if f.attack != null:
		var a: Dictionary = f.attack
		a.t += dt
		if not a.done and a.t >= 0.28:
			a.done = true
			var w := weapon_def(f.weapon)
			if tg.path == f.path and abs(f.s - tg.s) < Z_REACH and abs(f.d - tg.d) < w.reach * REACH_M * f.reach_k + 0.3:
				if not tg.is_me:
					_cop_hit(f, tg, w, 1 if tg.d >= f.d else -1)
				else:
					var had := m.weapon
					var could := m.inv <= 0.0 and m.state == RIDE and phase == "race"
					if could:
						ev("hit", m, f.weapon)
					hurt_me(w.foe * tr.foeDmg * (1.2 if f.is_cop else 1.0) * f.hit_mul, 1 if m.d >= f.d else -1)
					if could and m.state == DOWN:
						f.ko_me += 1
					if could:
						_say(f, 0.35)
					var steal: float = 0.25 if f.is_cop else (0.36 if f.style == "thief" else 0.12)
					if could and m.state == RIDE and had != "none" and m.weapon == had and rng.randf() < steal:
						var got := lose_weapon()
						if not f.is_cop and not f.no_hand and weapon_def(got).rank >= weapon_def(f.weapon).rank:
							f.weapon = got
						show_banner("Отобрали " + str(weapon_def(got).acc), true)
		if a.t > 0.48:
			f.attack = null
	elif f.cd <= 0.0 and phase == "race" and same and tg.state == RIDE and tg.inv <= 0.0 and adz < 2.6 and f.stun <= 0.0 and (t >= next_atk or not tg.is_me):
		var calm_type: bool = sty == "racer" or sty == "calm" or sty == "coward"
		if not (calm_type and f.angry <= 0.0) and not (sty == "coward" and rng.randf() < 0.7):
			var w2 := weapon_def(f.weapon)
			if abs(f.d - tg.d) < w2.reach * REACH_M * f.reach_k:
				if tg.is_me:
					next_atk = t + 0.8
				f.attack = {"t": 0.0, "side": 1 if tg.d >= f.d else -1, "done": false, "weapon": f.weapon, "type": "hand"}
				f.cd = rng.randf_range(1.3, 2.6) * (1.6 - f.aggr * 0.6)
	if f.emote != "":
		f.emote_t += dt
		if f.emote_t > 6.5:
			f.emote = ""
	if not f.is_cop and not f.finished and f.path == 0 and f.s >= road.finish_s:
		f.finished = true
		f.finish_t = t
		order.append(f)
		f.place = order.size() + (1 if (end_kind == "finish" and stats.t_finish > 0.0 and stats.t_finish <= t) else 0)
		set_emote(f, f.place)

# ---------- people on foot: pedestrians, and riders running back to their bikes ----------
# People turn up at the crossings ahead of you, timed so that some are on the road when you get there.
func _spawn_peds() -> void:
	var cr: Array = road.crossings
	while _cross_i < cr.size() and float(cr[_cross_i].s) < me.ps + 420.0:
		var c: Dictionary = cr[_cross_i]
		_cross_i += 1
		var ahead: float = float(c.s) - me.ps
		if ahead < 140.0 or rng.randf() > 0.75 or peds.size() >= 8:
			continue
		var arrive: float = ahead / max(10.0, me.v)
		for k in (1 if rng.randf() < 0.6 else 2):
			var p := Ped.new()
			p.heavy = rng.randf() < 0.3
			p.v = (0.9 if p.heavy else 1.4) * rng.randf_range(0.85, 1.15)
			p.dir = 1.0 if rng.randf() < 0.5 else -1.0
			p.s = float(c.s) + rng.randf_range(-1.5, 1.5)
			p.look = rng.randi() % 6
			# somewhere on the road when you get there; if that means he set off before the kerb, he waits at it first
			var at: float = rng.randf_range(-6.5, 6.5)
			var d0: float = at - p.dir * p.v * arrive
			if d0 * p.dir < -PED_KERB:
				p.wait = (-PED_KERB - d0 * p.dir) / p.v
				d0 = -p.dir * PED_KERB
			p.d = d0
			peds.append(p)

func _update_peds(dt: float) -> void:
	if phase == "race" and not solo:
		_spawn_peds()
	for i in range(peds.size() - 1, -1, -1):
		var p: Ped = peds[i]
		match p.state:
			0:
				if p.wait > 0.0:
					p.wait -= dt
				else:
					# does not step out in front of a car
					var nd: float = p.d + p.dir * 1.3
					var blocked := false
					for c in cars:
						if abs(c.s - p.s) < c.len * 0.5 + 2.0 + abs(c.v) * 0.7 and abs(c.d - nd) < c.hw + 0.5 and abs(c.d - p.d) > c.hw:
							blocked = true
							break
					if not blocked:
						p.d += p.dir * p.v * dt
					if p.d * p.dir > PED_KERB + 1.0:
						p.state = 3
			1:
				p.t += dt
				p.fly_vy -= G * dt
				p.fly_y += p.fly_vy * dt
				if p.fly_y <= 0.15:
					p.fly_y = 0.15
					p.fly_vy = abs(p.fly_vy) * 0.3 if abs(p.fly_vy) > 1.5 else 0.0
					p.fly_v = move_toward(p.fly_v, 0.0, 30.0 * dt)
					p.fly_vd = move_toward(p.fly_vd, 0.0, 8.0 * dt)
					p.spin *= exp(-3.0 * dt)
				p.fly_s += p.fly_v * dt
				p.fly_d += p.fly_vd * dt
				if p.t > 2.2 and p.fly_y <= 0.16:
					p.state = 2
					p.t = 0.0
					p.s = p.fly_s
					p.d = p.fly_d
			2:
				p.t += dt
				if p.t > 0.7:
					# gets up and hurries off the road the nearest way
					p.state = 0
					p.wait = 0.0
					p.dir = 1.0 if p.d >= 0.0 else -1.0
					p.v = 1.9
			4:
				p.t += dt
				if p.t > 1.3:
					p.state = 0
		if p.state == 3 or p.s < me.ps - 90.0:
			peds.remove_at(i)

# Every bike against everyone standing in its way: pedestrians, and riders on foot running back to their bikes.
# Traffic hits riders on foot too. Only near you: further off nobody would see it.
func _foot_traffic() -> void:
	if phase != "race" or solo:
		return
	var m := me
	for r in riders:
		if r.state != RIDE or r.v < 3.0 or r.air_h > 1.0 or r.inv > 0.0:
			continue
		if not r.is_me and abs(r.ps - m.ps) > 300.0:
			continue
		if r.path == 0:
			for p in peds:
				if (p.state == 0 or p.state == 2 or p.state == 4) and abs(p.s - r.s) < 0.9 and abs(p.d - r.d) < PED_R + 0.35:
					_hit_ped(r, p)
					break
		if r.state != RIDE:
			continue
		for o in riders:
			if o != r and o.state == DOWN and o.run_phase >= 1 and o.path == r.path and abs(o.fly_s - r.s) < 0.9 and abs(o.fly_d - r.d) < PED_R + 0.35:
				_run_over(r, o)
	for c in cars:
		if abs(c.v) < 2.0 or abs(c.s - m.ps) > 200.0:
			continue
		for o in riders:
			if o.state == DOWN and o.run_phase >= 1 and o.path == 0 and abs(o.fly_s - c.s) < c.len * 0.5 + 0.3 and abs(o.fly_d - c.d) < c.hw + 0.35:
				_knock_on_foot(o, abs(c.v) * 3.6 * 0.8, c.v * 0.7, 1 if o.fly_d >= c.d else -1)
				c.v *= 0.3
				if o.is_me:
					show_banner("Сбила машина" if not o.dead else "Скорая уже едет", true)

# a rider back on his feet is knocked flat again: it hurts like a fall at that speed
func _knock_on_foot(o: Rider, kmh: float, fly_v: float, side: int) -> float:
	var inj: float = D.fall_injury(kmh, o.prot)
	o.run_phase = 0
	o.run_t = 0.0
	o.lie_t = 0.0
	o.fly_y = 0.6
	o.fly_vy = rng.randf_range(2.5, 4.0)
	o.fly_v = fly_v
	o.fly_vd = side * rng.randf_range(1.0, 2.5)
	o.spin = rng.randf_range(4.0, 8.0) * (1.0 if rng.randf() < 0.5 else -1.0)
	if o.is_me:
		o.hp = max(0.0, o.hp - inj * dmg_k)
		o.dead = o.hp <= 0.0
		o.down_t = 0.0
		o.last_hit = t
		o.flash = 0.12
		ev("hurt", inj)
		ev("hit", o, "kick")
	else:
		o.life -= inj
		if not o.is_cop and o.life <= 0.0:
			o.out = true
			o.down_dur = 1e9
	return inj

func _run_over(by: Rider, o: Rider) -> void:
	var side := 1 if o.fly_d >= by.d else -1
	_knock_on_foot(o, dial(by, by.v) * 0.8, by.v * 0.6, side)
	by.v *= 0.6
	by.push -= side * 1.5
	if o.is_me:
		if not by.is_cop:
			by.ko_me += 1
		show_banner(("Тебя сбил " + by.name) if not o.dead else "Скорая уже едет", true)
	elif by.is_me:
		stats.ko += 1
		o.hit_t = t
		show_banner(("Выбывает: " if o.out else "Сбил: ") + o.name)
		ev("ko", o, "run")
		ev("hit", o, "kick")

func _hit_ped(r: Rider, p: Ped) -> void:
	var side := 1 if p.d >= r.d else -1
	if p.heavy:
		# like riding into a wall: he staggers, you go down
		p.state = 4
		p.t = 0.0
		if r.is_me:
			peds_hit += 1
			ev("ped", true)
			crash("ped")
		else:
			ko_foe(r, -side, false, "ped")
		return
	p.state = 1
	p.t = 0.0
	p.fly_s = p.s
	p.fly_d = p.d
	p.fly_y = 0.9
	p.fly_vy = rng.randf_range(3.0, 4.5)
	p.fly_v = r.v * 0.55
	p.fly_vd = side * rng.randf_range(1.0, 2.5)
	p.spin = rng.randf_range(5.0, 9.0) * (1.0 if rng.randf() < 0.5 else -1.0)
	r.v *= 0.5
	if r.is_me:
		peds_hit += 1
		show_banner("Пешеход!", true)
		ev("ped", false)
		ev("bump")

# ---------- after you are done: the rivals still out there finish their race, for the records ----------
func start_solo() -> void:
	solo = true
	peds.clear()
	phase = "race"
	me.state = WAIT
	me.s = -1e6
	me.ps = -1e6
	end_t = t

func solo_done() -> bool:
	if t - end_t > 240.0:
		return true
	for f in foes:
		if not f.is_cop and not f.finished and not f.out:
			return false
	return true

func step_rivals(dt: float) -> void:
	t += dt
	for f in foes:
		_update_foe(f, dt)
	for c in cars:
		_update_car(c, dt)
	events.clear()

func bot_stats() -> Array:
	var out: Array = []
	for f in foes:
		if f.is_cop or f.voice_id == "":
			continue
		var b: Dictionary = f.bike
		out.append({"id": f.voice_id, "name": f.name, "bike": "%s %dcc" % [b.name, int(b.cc)], "finished": f.finished,
			"time_ms": int(round(f.finish_t * 1000.0)) if f.finished else 0, "ko": f.ko_me, "ko_cops": 0})
	return out

func step(dt: float) -> void:
	t += dt
	if phase == "count":
		var b := ceili(count)
		count -= dt
		var n := ceili(count)
		if n != b and n > 0:
			ev("count", n)
		me.rpm += ((0.6 if inp.gas else 0.1) - me.rpm) * min(1.0, dt * 8.0)
		if count <= 0.0:
			phase = "race"
			t = 0.0
			show_banner("Газ!")
			ev("go")
		return
	_update_me(dt)
	for f in foes:
		_update_foe(f, dt)
	for c in cars:
		_update_car(c, dt)
	_update_peds(dt)
	_foot_traffic()
	if phase == "finish":
		end_t -= dt
		if end_t <= 0.0:
			phase = "over"
			ev("over", end_kind)
