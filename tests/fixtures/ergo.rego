# Ergo 0.9.0, the Rego engine. Implements spec v0.9.
# Built from commit 5fbaf61ad3b7dd0fc23335ee691a0b9e0aa346d1 on 2026-12-07T10:04:22Z.
# Project: https://github.com/kosli-dev/ergo
# Read about it in OPA.md in the project.
# License: Apache-2.0. The notice below holds the license text.
# This is a release file. If you edit your copy, the changes are yours.

# Copyright 2026 Kosli, Inc
# SPDX-License-Identifier: Apache-2.0

# METADATA
# scope: package
# schemas:
#   - input["ergo/names"]: {"type": "object"}
package ergo

import rego.v1

default _cmp(_, _, _, _, _) := false

_cmp("eq", l, r, _, _) if {
	l == r
	not _holds_numbers(l)
}

_cmp("eq", l, r, check, subj) if {
	l == r
	_holds_numbers(l)
	_same_texts(json.marshal(l), json.marshal(r))
	_ = check
	_ = subj
}

_cmp("ne", l, r, _, _) if l != r

_cmp("ne", l, r, _, _) if {
	l == r
	_holds_numbers(l)
	not _same_texts(json.marshal(l), json.marshal(r))
}

_holds_numbers(x) if is_number(x)

_holds_numbers(x) if is_object(x)

_holds_numbers(x) if is_array(x)

_same_texts(a, b) if a == b

_same_texts(a, b) if {
	a != b
	x := json.unmarshal(a)
	y := json.unmarshal(b)
	x == y
	xs := {p: json.marshal(n) | walk(x, [p, n]); is_number(n)}
	ys := {p: json.marshal(n) | walk(y, [p, n]); is_number(n)}
	every p, t in xs {
		_text_order(t, ys[p]) == 0
	}
}

_has_number(x) if is_number(x)

_has_number(x) if {
	_holds_numbers(x)
	not is_number(x)
	walk(x, [_, n])
	is_number(n)
}

_exact_key(x, []) := x

_exact_key(_, [t]) := [v, {p: _decimal_parts(json.marshal(n)) | walk(v, [p, n]); is_number(n)}] if v := json.unmarshal(t)

default _long_text(_) := false

_long_text(t) if contains(strings.replace_n(_digit_marks, t), "0000000000000000")

_digit_marks := {"1": "0", "2": "0", "3": "0", "4": "0", "5": "0", "6": "0", "7": "0", "8": "0", "9": "0", ".": "0"}

_exact_keys(vs, t) := vs if not _long_text(t)

else := [_exact_key(v, [json.marshal(v) | _holds_numbers(v)]) | some v in vs]

_cmp("gt", l, r, _, _) if l > r

_cmp("gt", l, r, _, _) if {
	l == r
	is_number(l)
	_text_order(json.marshal(l), json.marshal(r)) == 1
}

_cmp("gte", l, r, _, _) if l > r

_cmp("gte", l, r, _, _) if {
	l == r
	not is_number(l)
}

_cmp("gte", l, r, _, _) if {
	l == r
	is_number(l)
	_text_order(json.marshal(l), json.marshal(r)) >= 0
}

_cmp("lt", l, r, _, _) if l < r

_cmp("lt", l, r, _, _) if {
	l == r
	is_number(l)
	_text_order(json.marshal(l), json.marshal(r)) == -1
}

_cmp("lte", l, r, _, _) if l < r

_cmp("lte", l, r, _, _) if {
	l == r
	not is_number(l)
}

_cmp("lte", l, r, _, _) if {
	l == r
	is_number(l)
	_text_order(json.marshal(l), json.marshal(r)) <= 0
}

_text_order(a_text, b_text) := 0 if a_text == b_text

_text_order(a_text, b_text) := _signed_order(a.negative, b.negative, _magnitude_order(a, b)) if {
	a_text != b_text
	a := _decimal_parts(a_text)
	b := _decimal_parts(b_text)
}

_signed_order(false, false, m) := m

_signed_order(true, true, m) := 0 - m

_signed_order(true, false, _) := -1

_signed_order(false, true, _) := 1

_magnitude_order(a, b) := _ordered(a.digits != "0", b.digits != "0") if "0" in {a.digits, b.digits}

_magnitude_order(a, b) := _ordered(count(a.digits) + a.exponent, count(b.digits) + b.exponent) if {
	not "0" in {a.digits, b.digits}
	count(a.digits) + a.exponent != count(b.digits) + b.exponent
}

_magnitude_order(a, b) := _ordered(_padded(a.digits, n), _padded(b.digits, n)) if {
	not "0" in {a.digits, b.digits}
	count(a.digits) + a.exponent == count(b.digits) + b.exponent
	n := max([count(a.digits), count(b.digits)])
}

_padded(digits, n) := concat("", [digits, _zeros(n - count(digits))])

_ordered(x, y) := -1 if x < y

_ordered(x, y) := 1 if x > y

_ordered(x, y) := 0 if x == y

_member(list, x, _) if {
	not _holds_numbers(x)
	x in list
}

_member(_, _, pairs) if {
	some p in pairs
	_same_texts(p[0], p[1])
}

_cmp("starts_with", l, r, _, _) if {
	is_string(l)
	is_string(r)
	startswith(l, r)
}

_cmp("ends_with", l, r, _, _) if {
	is_string(l)
	is_string(r)
	endswith(l, r)
}

_cmp("not_starts_with", l, r, _, _) if {
	is_string(l)
	is_string(r)
	not startswith(l, r)
}

_cmp("not_ends_with", l, r, _, _) if {
	is_string(l)
	is_string(r)
	not endswith(l, r)
}

_cmp("alphabetically_lte", l, r, _, _) if {
	is_string(l)
	is_string(r)
	l <= r
}

_cmp("alphabetically_gte", l, r, _, _) if {
	is_string(l)
	is_string(r)
	l >= r
}

_cmp("alphabetically_before", l, r, _, _) if {
	is_string(l)
	is_string(r)
	l < r
}

_cmp("alphabetically_after", l, r, _, _) if {
	is_string(l)
	is_string(r)
	l > r
}

_cmp("in", l, r, _, _) if {
	l != null
	is_array(r)
	_fits_list(l, r)
	_member(r, l, [[json.marshal(y), json.marshal(l)] | some y in r; y == l; _holds_numbers(y)])
}

_cmp("not_in", l, r, _, _) if {
	l != null
	is_array(r)
	_fits_list(l, r)
	not _member(r, l, [[json.marshal(y), json.marshal(l)] | some y in r; y == l; _holds_numbers(y)])
}

_cmp("includes", l, r, _, _) if {
	is_array(l)
	r != null
	_items_fit(l, [r])
	_member(l, r, [[json.marshal(y), json.marshal(r)] | some y in l; y == r; _holds_numbers(y)])
}

_cmp("excludes", l, r, _, _) if {
	is_array(l)
	r != null
	_items_fit(l, [r])
	not _member(l, r, [[json.marshal(y), json.marshal(r)] | some y in l; y == r; _holds_numbers(y)])
}

_cmp("includes_all", l, r, _, _) if {
	is_array(l)
	_wanted(r)
	_items_fit(l, r)
	every want in r {
		_member(l, want, [[json.marshal(y), json.marshal(want)] | some y in l; y == want; _holds_numbers(y)])
	}
}

_cmp("excludes_all", l, r, _, _) if {
	is_array(l)
	_wanted(r)
	_items_fit(l, r)
	every want in r {
		not _member(l, want, [[json.marshal(y), json.marshal(want)] | some y in l; y == want; _holds_numbers(y)])
	}
}

_cmp("includes_some", l, r, _, _) if {
	is_array(l)
	_wanted(r)
	_items_fit(l, r)
	some want in r
	_member(l, want, [[json.marshal(y), json.marshal(want)] | some y in l; y == want; _holds_numbers(y)])
}

_cmp("not_includes_all", l, r, _, _) if {
	is_array(l)
	_wanted(r)
	_items_fit(l, r)
	some want in r
	not _member(l, want, [[json.marshal(y), json.marshal(want)] | some y in l; y == want; _holds_numbers(y)])
}

_cmp("matches_any", l, r, _, _) if {
	is_string(l)
	_valid_patterns(r)
	some pattern in r
	regex.match(pattern, l)
}

_cmp("not_matches_any", l, r, _, _) if {
	is_string(l)
	_valid_patterns(r)
	every pattern in r {
		not regex.match(pattern, l)
	}
}

_list_cmp(leaf) if {
	leaf.op == "compare"
	leaf.cmp in _list_cmps
	is_array(leaf.right)
}

_list_cmp(leaf) if {
	leaf.op == "compare"
	leaf.cmp in _list_cmps
	_walked_side(leaf.right)
}

default _list_flaw(_, _) := set()

_list_flaw(leaf, x) := {_lstate(leaf, x)} if {
	_list_cmp(leaf)
	not _text_walk_failed(leaf, x)
	_lstate(leaf, x) != "value"
}

_list_flaw(leaf, x) := _text_walk_states(x, _rpath(leaf.right)) | _text_side_states(leaf.left, x) if {
	_list_cmp(leaf)
	_text_walk_failed(leaf, x)
}

_text_walk_failed(leaf, x) if {
	leaf.ignoring
	leaf.cmp in _membership_ops
	_lfailed(leaf, x)
	_lstate(leaf, x) != "value"
}

_list_flaw(leaf, x) := {"value"} if {
	_list_cmp(leaf)
	_lfailed(leaf, x)
	_lstate(leaf, x) == "value"
}

_list_flaw(leaf, x) := {"unusable"} if {
	_list_cmp(leaf)
	not leaf.ignoring
	_lstate(leaf, x) == "value"
	not _lfailed(leaf, x)
	not _list_right_usable(leaf.cmp, _lvalue(leaf, x))
}

_list_flaw(leaf, x) := {st} | _text_side_states(leaf.left, x) if {
	_list_cmp(leaf)
	leaf.ignoring
	_lstate(leaf, x) == "value"
	not _lfailed(leaf, x)
	st := _list_text_state(_lvalue(leaf, x))
}

_list_flaw(leaf, x) := {st} | _text_side_states(leaf.path, x) if {
	leaf.op in _membership_ops
	leaf.ignoring
	_is_ref(leaf.values)
	st := _text_ref_state(leaf.values.ref)
}

_text_side_states(p, x) := {st | st := _read_state(x, p); st != "value"} | {"unusable" |
	v := _found(x, p)
	not is_string(v)
}

_text_items_kind := "text in every item"

_text_list_kind(r) := "a list" if not is_array(r)

else := _text_items_kind if _text_items_state(r) == "unusable"

_list_flawed(leaf, x) if count(_list_flaw(leaf, x)) > 0

_list_right_usable(cmp, r) if {
	cmp in _membership_ops
	is_array(r)
	not _mixed_types(r)
}

_list_right_usable(cmp, _) if cmp in _single_contain_ops

_list_right_usable(cmp, r) if {
	cmp in _all_cmps
	_wanted(r)
	not _mixed_types(r)
}

_list_right_usable(cmp, r) if {
	cmp in _pattern_ops
	_valid_patterns(r)
}

_leaf_ops := {"range", "excludes", "includes", "in", "equals", "present", "missing", "non_empty_string", "matches_any", "not_matches_any", "compare", "compare_time"}

_prepared(text, ignoring) := _cased(_trimmed(text, ignoring), ignoring)

_trimmed(text, ignoring) := trim_space(text) if contains(ignoring, "spaces")

else := text

_cased(text, ignoring) := lower(text) if contains(ignoring, "case")

else := text

_text_cmp("eq", a, b) if a == b

_text_cmp("ne", a, b) if a != b

_text_cmp("in", a, b) if a in b

_text_cmp("not_in", a, b) if not a in b

_texts(vs) if {
	every v in vs {
		is_string(v)
	}
}

_text_compared(cmp, l, r, ignoring) if {
	cmp in {"eq", "ne"}
	_texts([l, r])
	_text_cmp(cmp, _prepared(l, ignoring), _prepared(r, ignoring))
}

_text_compared(cmp, l, r, ignoring) if {
	cmp in _membership_ops
	is_string(l)
	is_array(r)
	_texts(r)
	_text_cmp(cmp, _prepared(l, ignoring), {_prepared(v, ignoring) | some v in r})
}

_elapsed_seconds := {"seconds": 1, "minutes": 60, "hours": 3600, "days": 86400, "weeks": 604800}

_join_piece(piece) if _basic_form(piece) == "path"

_join_piece(piece) if {
	_basic_form(piece) == "literal"
	is_string(_written(piece))
}

_operand(x) if _basic_form(x) in {"path", "count_of", "sum_of", "elapsed"}

_operand(x) if {
	_basic_form(x) == "literal"
	is_number(_written(x))
}

default _derived(_) := false

_derived(side) if _side_form(side) in _derived_forms

_simple_value(subj, side) := _value_at(subj, side) if is_array(side)

_simple_value(_, side) := _written(side) if _basic_form(side) == "literal"

_basic_value(subj, side) := _simple_value(subj, side) if _basic_form(side) in {"path", "literal"}

_basic_value(subj, side) := _elapsed_units(side.unit, _value_at(subj, side.elapsed_from), _value_at(subj, side.elapsed_to)) if _basic_form(side) == "elapsed"

_basic_value(subj, side) := r.value if {
	_basic_form(side) in _tally_forms
	r := _tally(subj, side)
	r.states == set()
}

_elapsed_units(unit, x, y) := _elapsed_ns(unit, _time_ns(y) - _time_ns(x)) if {
	_rfc3339_shaped(x)
	_rfc3339_shaped(y)
}

_elapsed_units(unit, x, y) := _elapsed_ns(unit, _time_ns(y) - _time_ns(x)) if {
	_date_shaped(x)
	_date_shaped(y)
}

_elapsed_units(unit, x, y) := _elapsed_ns(unit, (round(y * 1000000) - round(x * 1000000)) * 1000) if {
	_elapsed_seconds_time(x)
	_elapsed_seconds_time(y)
}

_elapsed_ns(unit, n) := ((n - (n % step)) / step) / 1000000 if {
	n >= 0
	step := _elapsed_seconds[unit] * 1000
}

_elapsed_seconds_time(v) if {
	is_number(v)
	v >= -9000000000
	v <= 9000000000
}

_elapsed_times(x, y) if {
	_rfc3339_shaped(x)
	_rfc3339_shaped(y)
}

_elapsed_times(x, y) if {
	_date_shaped(x)
	_date_shaped(y)
}

_elapsed_times(x, y) if {
	_elapsed_seconds_time(x)
	_elapsed_seconds_time(y)
}

_time_ns(v) := time.parse_rfc3339_ns(v) if _rfc3339_shaped(v)

_time_ns(v) := time.parse_rfc3339_ns(concat("", [v, "T00:00:00Z"])) if _date_shaped(v)

_elapsed_path_states(subj, path) := {s} if {
	s := _read_state(subj, path)
	s != "value"
}

_elapsed_path_states(subj, path) := set() if _read_state(subj, path) == "value"

_elapsed_states(subj, side) := (_elapsed_path_states(subj, side.elapsed_from) | _elapsed_path_states(subj, side.elapsed_to)) | {"unusable" |
	_elapsed_path_states(subj, side.elapsed_from) == set()
	_elapsed_path_states(subj, side.elapsed_to) == set()
	not _elapsed_times(_value_at(subj, side.elapsed_from), _value_at(subj, side.elapsed_to))
}

_side_value(subj, side) := _basic_value(subj, side) if _basic_form(side)

_side_value(subj, side) := _add_numbers(side, nums) if {
	_side_form(side) == "add"
	nums := [n | some operand in side.add; n := _basic_value(subj, operand)]
	count(nums) == count(side.add)
	every n in nums {
		is_number(n)
	}
}

_add_numbers(side, nums) := _decimal_sum(nums) if "text" in object.keys(side)

_number_states(x, path) := {s} if {
	s := _side_state(x, path)
	s != "value"
}

_number_states(x, path) := {"unusable"} if {
	_read_state(x, path) == "value"
	not is_number(_value_at(x, path))
}

_number_states(x, path) := set() if {
	_read_state(x, path) == "value"
	is_number(_value_at(x, path))
}

_usable_sides(check, l, r, _) if {
	not "within" in object.keys(check)
	_usable_pair(check.cmp, l, r)
}

_usable_sides(check, l, r, subj) if {
	"within" in object.keys(check)
	_within_usable(check, l, r, subj)
}

_usable_sides(check, l, r, _) if {
	check.cmp in _single_contain_ops
	is_array(l)
	is_string(r)
	_items_fit(l, [r])
}

_within_usable(check, l, r, subj) if {
	_ = subj
	_numbers(l, r)
	is_number(check.within)
	_within_spread([json.marshal(l), json.marshal(r), json.marshal(check.within)]) <= 4096
}

_within_gap(l_text, r_text, w_text) if {
	texts := [l_text, r_text, w_text]
	_within_spread(texts) <= 4096
	_within_texts(texts)
}

_within_texts(texts) := _at_most(gap, round(to_number(texts[2]) * scale)) if {
	scale := _text_scale(texts)
	gap := abs(round(to_number(texts[0]) * scale) - round(to_number(texts[1]) * scale))
	gap < 1e15
} else := _within_exact(texts)

_at_most(a, b) := a <= b

_text_scale(texts) := scale if {
	every t in texts {
		count(_decimal_parts(t).digits) + _decimal_parts(t).exponent <= 15
	}
	places := max([_text_places(t) | some t in texts])
	places <= 15
	scale := product([10 | some i in numbers.range(1, 15); i <= places])
	every t in texts {
		round(abs(to_number(t)) * scale) < 1e15
	}
}

_text_places(text) := max([0, count(trim_right(digits, "0")) - point]) if {
	m := _number_match(text)
	digits := concat("", [m[1], m[2]])
	point := count(m[1]) + _exponent(m[3])
}

_within_spread(texts) := max(exponents) - min(exponents) if exponents := [_decimal_parts(t).exponent | some t in texts]

_decimal_parts(text) := {"negative": false, "digits": "0", "exponent": 0} if trim_left(_number_digits(text), "0") == ""

_decimal_parts(text) := {"negative": startswith(text, "-"), "digits": trimmed, "exponent": ((_exponent(m[3]) - count(m[2])) + count(stripped)) - count(trimmed)} if {
	m := _number_match(text)
	stripped := trim_left(_number_digits(text), "0")
	stripped != ""
	trimmed := trim_right(stripped, "0")
}

_number_match(text) := regex.find_all_string_submatch_n(`^-?([0-9]+)(?:\.([0-9]*))?(?:[eE]([+-]?[0-9]+))?$`, text, 1)[0]

_number_digits(text) := concat("", [m[1], m[2]]) if m := _number_match(text)

_within_exact(texts) if {
	parts := [_decimal_parts(t) | some t in texts]
	low := min([p.exponent | some p in parts])
	mags := [concat("", [p.digits, _zeros(p.exponent - low)]) | some p in parts]
	width := 7 * ceil((max([count(m) | some m in mags]) + 1) / 7)
	chunks := [_chunks(m, width) | some m in mags]
	_within_chunks(parts[0].negative == parts[1].negative, chunks)
}

_within_chunks(true, chunks) if {
	chunks[0] <= _sum_chunks(chunks[1], chunks[2])
	chunks[1] <= _sum_chunks(chunks[0], chunks[2])
}

_within_chunks(false, chunks) if _sum_chunks(chunks[0], chunks[1]) <= chunks[2]

_chunks(mag, width) := [_chunk(substring(padded, start, 7)) | some i in numbers.range(0, (width / 7) - 1); start := i * 7] if padded := concat("", [_zeros(width - count(mag)), mag])

_chunk(text) := 0 if trim_left(text, "0") == ""

_chunk(text) := to_number(trim_left(text, "0")) if trim_left(text, "0") != ""

_sum_chunks(x, y) := [_normalized(sums, i) | some i, _ in sums] if {
	sums := [total | some i, v in x; total := v + y[i]]
}

_normalized(sums, i) := total - 10000000 if {
	total := sums[i] + _carry(sums, i)
	total >= 10000000
}

_normalized(sums, i) := total if {
	total := sums[i] + _carry(sums, i)
	total < 10000000
}

_carry(sums, i) := _carry_from(sums, [j | some j, s in sums; j > i; s != 9999999])

_carry_from(_, []) := 0

_carry_from(sums, later) := 1 if {
	later != []
	sums[min(later)] >= 10000000
}

_carry_from(sums, later) := 0 if {
	later != []
	sums[min(later)] < 10000000
}

_basic_inputs(subj, side) := [_path_input(subj, side)] if _basic_form(side) == "path"

_basic_inputs(_, side) := [] if _basic_form(side) == "literal"

_basic_inputs(subj, side) := _tally_inputs(subj, side, r) if {
	_basic_form(side) in _tally_forms
	r := _tally(subj, side)
}

_tally_inputs(subj, side, t) := array.concat(
	[
		{"name": side.text, "value": object.get(t, "value", null), "locations": t.locations, "ergo/worked": true},
		_tally_list_input(t),
	],
	_merged_inputs(array.concat(
		_conds_named_inputs(subj, object.get(side, "whose", [])),
		_input_ref_inputs(object.get(side, "whose", [])),
	)),
) if not side.kept

else := array.concat(
	array.concat(
		[
			{"name": side.text, "value": object.get(t, "value", null), "locations": t.locations, "ergo/worked": true},
			_tally_list_input(t),
		],
		[_tally_list_input(t.listed) | _ = t.listed],
	),
	_merged_inputs(array.concat(
		_conds_named_inputs(subj, whose),
		_input_ref_inputs(whose),
	)),
) if {
	whose := array.concat(side.kept.whose, side.whose)
}

_tally_list_input(t) := {"name": t.list, "value": t.values, "locations": t.locations, "ergo/outcome": t["ergo/outcome"]} if _ = t["ergo/outcome"]

else := {"name": t.list, "value": t.values, "locations": t.locations} if _ = t.list

else := {"name": t.name, "value": t.values, "locations": t.locations, "ergo/outcome": t["ergo/outcome"]} if _ = t["ergo/outcome"]

else := {"name": t.name, "value": t.values, "locations": t.locations}

_basic_inputs(subj, side) := [_number_input(side.text, _first_or_null([x | x := _basic_value(subj, side)]), [from, to]), from, to] if {
	_basic_form(side) == "elapsed"
	from := _path_input(subj, side.elapsed_from)
	to := _path_input(subj, side.elapsed_to)
}

_side_inputs(subj, side) := _basic_inputs(subj, side) if _basic_form(side)

_side_inputs(subj, side) := [i | some piece in side.join; some i in _basic_inputs(subj, piece)] if _side_form(side) == "join"

_side_inputs(subj, side) := array.concat([_derived_input(subj, side, _side_text(side), operands)], operands) if {
	_side_form(side) == "add"
	operands := [i | some operand in side.add; some i in _basic_inputs(subj, operand)]
}

_tally(subj, side) := {"states": {"not_an_object"}, "list": _path_name(path), "values": [], "locations": [], "ergo/outcome": "not_an_object"} if {
	path := side[_basic_form(side)]
	not _off_subject(path)
	not _old_subject_part(path)
	not _reads_subject(path)
	not _list_start(path, subj)
	not is_object(subj)
} else := {"states": {st}, "list": _path_name(path), "values": [], "locations": [], "ergo/outcome": _outcome_word(st)} if {
	path := side[_basic_form(side)]
	not _walk_keys({"path": path}, subj)
	st := _tally_list_state(subj, path)
} else := r if {
	lw := _walk(_walk_start({"path": side.kept.path}, subj), _walk_keys({"path": side.kept.path}, subj), true)
	lw.walked == set()
	stop := _walk_stop(lw)
	kside := {"count_of": side.kept.path, "whose": side.kept.whose}
	states := (({x.cause | some x in lw.fails} | {x.cause | some x in stop}) | {fl | some c in _marked_whose(side.kept.whose); fl := _root_read_flaw(subj, c); fl != ""}) | _tally_keep_states(subj, kside, lw)
	r := {"states": states, "list": side.kept.name, "values": [], "locations": [], "listed": object.union({"name": _walk_name(side.kept.path, lw.walked), "values": [], "locations": []}, _tally_stop_outcome(subj, side.kept.path, stop))}
} else := _tally_read(subj, side, f, w, roots, seen) if {
	not side.kept
	f := _basic_form(side)
	w := _walk(_walk_start({"path": side[f]}, subj), _walk_keys(_tally_walked(side, side[f]), subj), true)
	roots := {fl | some c in _marked_whose(side.whose); fl := _root_read_flaw(subj, c); fl != ""}
	seen := {"list": _walk_name(side[f], w.walked), "values": [_walk_value(e.v, e, w) | some e in w.items], "locations": _walk_locations(w)}
} else := r if {
	f := _basic_form(side)
	lw := _walk(_walk_start({"path": side.kept.path}, subj), _walk_keys({"path": side.kept.path}, subj), true)
	k := _tally_keep(side.kept, lw)
	w := _tally_aliased(_walk(object.union(_walk_start({"path": side[f]}, subj), {"keep": [k.n, k.ks]}), _walk_keys(_tally_walked(side, side[f]), subj), true), side, subj)
	kept_states := k.states | {fl | some c in _marked_whose(side.kept.whose); fl := _root_read_flaw(subj, c); fl != ""}
	flaws := [_cond_flaw(c) | some c in side.whose]
	long := _long_text(json.marshal([e.iv | some e in w.items]))
	shown := [i | some i, e in w.items; _tally_judge(side, e, flaws, w, long).read]
	locations := _walk_locations(w)
	roots := {fl | some c in _marked_whose(side.whose); fl := _root_read_flaw(subj, c); fl != ""}
	seen := {"list": _walk_name(side[f], w.walked), "values": [_walk_value(e.v, e, w) | some e in w.items], "locations": locations}
	r := object.union(_tally_read(subj, side, f, w, ((kept_states | roots) | _tally_keep_states(subj, {"count_of": side.kept.path, "whose": side.kept.whose}, lw)), seen), {
		"list": side.kept.name,
		"values": [_walk_value(w.items[i].v, w.items[i], w) | some i in shown],
		"locations": [locations[i] | some i in shown],
		"listed": {"name": _walk_name(side.kept.path, lw.walked), "values": [_walk_value(e.v, e, lw) | some e in lw.items], "locations": _walk_locations(lw)},
	})
}

_tally_aliased(w, side, subj) := w if not side.alias_of

else := object.union(w, {"items": [object.union(object.remove(e, ["v", "iv"]), {"v": v, "iv": v}) | some e in w.items; v := _tally_alias_value(side.alias_of, subj)]})

_tally_alias_value(p, subj) := object.get({"v": _start_of(subj, p)}, array.concat(["v"], array.slice(p, 1, count(p))), _absent)

_tally_read(subj, side, f, w, extra, seen) := r if {
	flaws := [_cond_flaw(c) | some c in side.whose]
	long := _long_text(json.marshal([e.iv | some e in w.items]))
	judged := [_tally_judge(side, e, flaws, w, long) | some e in w.items]
	kept := [e.v | some i, e in w.items; judged[i].kept]
	read := [e.v | some i, e in w.items; judged[i].read]
	stop := _walk_stop(w)
	walk_states := {x.cause | some x in w.fails} | {x.cause | some x in stop}
	judged_states := {c | some j in judged; some c in j.states}
	flaw_states := {fl | some fl in flaws; fl != ""}
	states := ((((((walk_states | judged_states) | _tally_number_states(f, _tally_distinct(side, read, subj, "read"))) | flaw_states) | _tally_alone_states(subj, side, w)) | _tally_keyed_root_states(subj, side, w.items)) | _whose_root_key_states(side)) | extra
	r := object.union(object.union(object.union({"states": states}, seen), _tally_value(f, _tally_distinct(side, kept, subj, "kept"), states)), _tally_stop_outcome(subj, side[f], stop))
}

_tally_keep(kept, lw) := {"n": max(lw.walked), "ks": ks, "states": states} if {
	lw.walked != set()
	kside := {"whose": kept.whose}
	flaws := [_cond_flaw(c) | some c in kept.whose]
	long := _long_text(json.marshal([e.iv | some e in lw.items]))
	judged := [_tally_judge(kside, e, flaws, lw, long) | some e in lw.items]
	ks := {e.i | some i, e in lw.items; judged[i].kept; judged[i].states == set()}
	states := ({c | some j in judged; some c in j.states} | {fl | some fl in flaws; fl != ""}) | ({x.cause | some x in lw.fails} | {x.cause | some x in _walk_stop(lw)})
}

_tally_keep_states(subj, kside, lw) := (_tally_alone_states(subj, kside, lw) | _tally_keyed_root_states(subj, kside, lw.items)) | _whose_root_key_states(kside)

_whose_root_key_states(side) := {_key_state(x[1]) | some c in side.whose; some x in _root_keys_unread(c)}

_root_keys_unread(c) := array.concat(
	[[name, v] |
		some name in sort({step.named_by | walk(c, [_, step]); _name_step(step)})
		v := input["ergo/names"][name]
		not is_string(v)
	],
	_subject_keys_unread(c),
)

_subject_keys_unread(c) := [[_fk_text(step), v] |
	some step in sort({x | walk(c, [_, x]); _field_step(x); _from_root(x)})
	subject := _fb({}, step)
	is_object(subject)
	v := object.get(subject, _fk(step), _absent)
	not is_string(v)
]

_present_on_focus(c) if {
	c.op == "present"
	c.path == []
}

_guarded_out(whose, causes) if {
	some i, c in whose
	c.op == "present"
	causes[i] in {"value", "missing"}
}

_tally_left_out(side, e, flaws) if _guarded_out(side.whose, [_tally_focus_cause(c, e, flaws[i]) | some i, c in side.whose])

_tally_alone_states(subj, side, w) := {s |
	alone := _whose_alone(subj, side)
	some c in alone.whose
	flaw := _cond_flaw(c)
	some e in w.items
	s := _tally_focus_cause(c, e, flaw)
	s in _failed_read_states
} if _items_judged_alone(subj, side)

else := set()

_tally_keyed_root_states(subj, side, items) := {f.cause | some f in b.faults} | {s | some e in items; some c in side.whose; s := _keyed_own_cause(c, e, b.paths)} if {
	b := _m_tally_keyed_base(subj, side)
} else := set()

_keyed_own_cause(c, e, paths) := _worst_of(states) if {
	o := _keyed_own(c, e, paths)
	states := {s | some s in array.concat([o.operand], o.keys); not s in _tally_decided_causes}
	states != set()
}

_keyed_own(c, e, paths) := {"sides": sides, "stand": s, "operand": _tally_focus_cause(s, e, ""), "keys": [_keyed_key_state(_keyed_focus_value(e), c[f]) | some f in sides]} if {
	c.op in _two_sided_ops
	sides := [x | some x in _compare_side_list; c[x] in paths]
	sides != []
	s := _keyed_stand_in_all(c, sides)
}

_keyed_stand_in_all(c, [f]) := _keyed_stand_in(c, f)

_keyed_stand_in_all(c, [_, _]) := object.union(c, {"op": "compare", "cmp": "eq", "left": {"literal": 0}, "right": {"literal": 0}})

_keyed_stand_in(c, f) := _typed_stand_in(c.cmp, c.left) if {
	f == "right"
	c.cmp in ((_contain_ops | _all_cmps) | _pattern_ops)
} else := _typed_stand_in("excludes", c.right) if {
	f == "left"
	c.cmp in ((_all_cmps | _membership_ops) | _pattern_ops)
} else := object.union(c, {f: {"literal": _stand_in_value[c.op]}}) if {
	_keyed_ordered(c)
} else := object.union(c, {f: {"literal": "x"}}) if {
	c.cmp in _text_cmps
} else := object.union(c, {"cmp": "eq", f: c[_keyed_other_side(f)]})

_typed_stand_in(op, path) := {"op": "not_matches_any", "path": path, "patterns": {"literal": []}} if op in _pattern_ops

else := {"op": "excludes", "path": path, "values": {"literal": []}}

_keyed_ordered(c) if c.cmp in {"gt", "gte", "lt", "lte"}

_keyed_ordered(c) if "within" in object.keys(c)

_keyed_other_side("left") := "right"

_keyed_other_side("right") := "left"

_keyed_focus_value(e) := e.iv if e.r == []

else := e.v if not e.v in {_absent, _unusable_mark}

_keyed_key_state(item, p) := _key_state(object.get(item, _fk(_keyed_item_step(p)), _absent)) if {
	is_object(item)
	not is_string(object.get(item, _fk(_keyed_item_step(p)), null))
} else := "satisfied"

_keyed_item_at(p) := min({i |
	some i, step in p
	i > 1
	_field_step(step)
	not _from_root(step)
	_fk(step) == step.named_by_field
})

_keyed_item_step(p) := p[_keyed_item_at(p)]

_tally_walked(side, p) := {"path": p, "member": true} if side.member == true

else := {"path": p}

_tally_stop_outcome(subj, path, stop) := {"ergo/outcome": stop[0].cause} if {
	stop != []
	stop[0].cause in _no_value_states
} else := {"ergo/outcome": "unusable"} if {
	stop != []
	_tally_list_state(subj, path) == "value"
} else := {}

_tally_judge(side, e, flaws, w, true) := j if {
	_holds_numbers(e.iv)
	t := json.marshal(e.iv)
	_long_text(t)
	j := _tally_judgement(side, e, flaws) with data.ergo_item as [t, w]
} else := _tally_judgement(side, e, flaws)

_tally_judge(side, e, flaws, _, false) := _tally_judgement(side, e, flaws)

_tally_judgement(side, e, flaws) := {"kept": kept, "read": read, "states": (undecided | _tally_mark(read, e))} if {
	causes := [_tally_focus_cause(c, e, flaws[i]) | some i, c in side.whose]
	undecided := {c | some c in causes; not c in _tally_decided_causes; not _guarded_out(side.whose, causes)}
	kept := count([c | some c in causes; c in {"value", "missing"}]) == 0
	read := count([c | some c in causes; c != "satisfied"]) == 0
}

_tally_focus_cause(c, e, flaw) := _tally_cond_cause(c, e.iv, flaw) if e.r == []

else := "value" if {
	_present_on_focus(c)
	_focus_lost(e, c)
	_focus_lost_state(e) in _no_value_states
}

else := _focus_lost_state(e) if _focus_lost(e, c)

else := _tally_cond_cause(c, e.v, flaw)

_tally_cond_cause(c, item, "") := _eval_cause(passed, _ref_cause(c), states) if {
	_derived_once(c)
	l := _cond_side(item, c.left)
	r := _cond_side(item, c.right)
	passed := _eval_compared(c, l.v, r.v, item)
	states := (l.states | r.states) | {"unusable" | [lf] := l.found; [rf] := r.found; not _usable_sides(c, lf, rf, item)}
}

_cond_side(item, side) := {"v": v, "found": v, "states": _elapsed_states(item, side)} if {
	_basic_form(side) == "elapsed"
	v := [x | x := _elapsed_units(side.unit, _value_at(item, side.elapsed_from), _value_at(item, side.elapsed_to))]
}

_cond_side(item, side) := {"v": [x | x := t.value], "found": [x | x := t.value], "states": t.states} if {
	_basic_form(side) == "count_of"
	t := _cond_tally(item, side)
}

_cond_tally(item, side) := {"states": {"not_an_object"}} if {
	not _off_subject(side.count_of)
	not _old_subject_part(side.count_of)
	not _reads_subject(side.count_of)
	not _list_start(side.count_of, item)
	not is_object(item)
} else := {"states": {_walk_read_state(item, side.count_of)}} if {
	not _walk_keys({"path": side.count_of}, item)
} else := r if {
	w := _walk(_walk_start({"path": side.count_of}, item), _walk_keys(_tally_walked(side, side.count_of), item), true)
	kept := [e.v | some e in w.items]
	states := ({x.cause | some x in w.fails} | {x.cause | some x in _walk_stop(w)}) | {c | some e in w.items; some c in _tally_mark(true, e)}
	r := object.union({"states": states}, _tally_value("count_of", _tally_distinct(side, kept, item, "kept"), states))
}

_cond_side(item, side) := {"v": [x | x := _value_at(item, side)], "found": [x | x := _simple_found(item, side)], "states": {_read_state(item, side)}} if _basic_form(side) == "path"

_cond_side(item, side) := {"v": [_written(side)], "found": [x | x := _simple_found(item, side)], "states": set()} if _basic_form(side) == "literal"

_tally_cond_cause(c, item, "") := _leaf_cause(c, item) if not _derived_once(c)

_tally_cond_cause(c, item, flaw) := _worst_of((({flaw} | _item_states_beside_key(c, item)) | _item_key_bases(c, item))) if flaw in _no_value_states

_item_key_bases(c, item) := {b.cause |
	some [p, mode] in _key_base_reads(c)
	not p[0] in _params_starts
	p[0] != "$$input"
	some b in _key_base_flaws(item, p, mode)
	b.cause in _value_fault_causes
	_key_bases_clean(item, c)
}

_key_bases_clean(item, c) if {
	is_object(item)
	every r in _key_base_reads(c) {
		_key_base_read_fine(item, r[0])
	}
}

_key_base_read_fine(_, p) if p[0] in _params_starts

_key_base_read_fine(_, p) if p[0] == "$$input"

_key_base_read_fine(_, p) if {
	some seg in p
	_ref_step_flaw(seg)
}

_key_base_read_fine(item, p) if _read_state(item, p) == "value"

_tally_cond_cause(_, _, flaw) := flaw if not flaw in _no_read_fault_causes

_item_states_beside_key(c, item) := set() if {
	_list_cmp(c)
	_reads_unreadable_ref(c, c.right)
} else := {s |
	_two_sided(c)
	some p in _read_paths(c)
	not _reads_unreadable_ref(c, p)
	s := _read_state(item, p)
	s != "value"
}

_cond_flaw(c) := "unusable" if {
	_node_param_broken(c)
} else := _worst_of({_used_ref_state(c, r) | some r in _check_refs(c)}) if {
	_unreadable_ref(c)
} else := ""

_tally_mark(true, e) := {"not_an_object"} if {
	e.v == _absent
	not is_object(e.iv)
}

_tally_mark(true, e) := {"absent"} if {
	e.v == _absent
	is_object(e.iv)
	not _tally_null_step(e)
}

_tally_mark(true, e) := {"null"} if {
	e.v == _absent
	is_object(e.iv)
	_tally_null_step(e)
}

_tally_null_step(e) := min(steps) if {
	steps := {j | some j in numbers.range(1, count(e.r)); _read_state(e.iv, array.slice(e.r, 0, j)) == "null"}
	steps != set()
}

_tally_mark(true, e) := {_read_state(e.iv, e.r)} if e.v == _unusable_mark

_tally_mark(_, e) := set() if not _walk_marked(e.v)

_tally_mark(false, e) := set() if _walk_marked(e.v)

_tally_distinct(side, kept, subj, part) := kept if {
	object.get(side, "distinct", false) != true
	_ = subj
	_ = part
}

else := [x[2] | some j, x in sorted; _first_of_kind(sorted, j)] if {
	keys := _exact_keys(kept, json.marshal(kept))
	others := [[0, keys[i], v] | some i, v in kept; not is_number(v)]
	nums := [[1, _decimal_parts(json.marshal(v)), v] | some v in kept; is_number(v)]
	sorted := sort(array.concat(others, nums))
}

_first_of_kind(_, 0)

_first_of_kind(sorted, j) if {
	j > 0
	array.slice(sorted[j], 0, 2) != array.slice(sorted[j - 1], 0, 2)
}

_tally_value(_, _, states) := {} if states != set()

_tally_value("count_of", kept, set()) := {"value": count(kept)}

_tally_value("sum_of", kept, set()) := {"value": _decimal_sum(kept)}

_tally_number_states("count_of", _) := set()

_tally_number_states("sum_of", kept) := {_sum_state(n) | some n in kept; not _walk_marked(n); not is_number(n)} | {"unusable" | _unaddable(kept)}

_sum_state(null) := "null"

_sum_state(n) := "unusable" if n != null

_decimal_scale(nums) := scale if {
	places := max(array.concat([0], [_value_places(n) | some n in nums]))
	places <= 15
	scale := product([10 | some i in numbers.range(1, 15); i <= places])
	every n in nums {
		round(abs(n) * scale) < 1e15
	}
}

_decimal_sum(nums) := total / scale if {
	scale := _decimal_scale(nums)
	total := sum([round(n * scale) | some n in nums])
	abs(total) < 1e15
}

_value_places(n) := max([0, count(trim_right(digits, "0")) - point]) if {
	m := regex.find_all_string_submatch_n(`^-?([0-9]+)(?:\.([0-9]*))?(?:[eE]([+-]?[0-9]+))?$`, json.marshal(n), 1)[0]
	digits := concat("", [m[1], m[2]])
	point := count(m[1]) + _exponent(m[3])
}

_unaddable(nums) if {
	every n in nums {
		is_number(n)
	}
	not _decimal_sum(nums)
}

_derived_input(subj, side, name, operands) := _number_input(name, v, operands) if {
	v := _side_value(subj, side)
} else := _number_input(name, null, operands)

_side_text(side) := side.text if {
	_side_form(side) == "add"
	"text" in object.keys(side)
}

_sentence_side(side) if _basic_form(side) in {"count_of", "sum_of", "elapsed"}

_sentence_side(side) if {
	is_object(side)
	"text" in object.keys(side)
}

_where_children(node, names) := [[c, array.concat(at, ["whose", i]), "where", names] |
	node.op == "compare"
	some f in _compare_side_list
	f in object.keys(node)
	some [at, side] in _tallies(node[f], [f])
	some i, c in side.whose
]

_tallies(side, at) := [[at, side]] if _basic_form(side) in _tally_forms

_tallies(side, at) := [[array.concat(at, ["add", i]), operand] | some i, operand in side.add; _basic_form(operand) in _tally_forms] if _side_form(side) == "add"

_tallies(side, _) := [] if not _side_form(side) in {"count_of", "sum_of", "add"}

_side_problem(node, here) := ({concat("", ["invalid ", f]) |
	node.op == "compare"
	some f in _compare_sides
	f in object.keys(node)
	not _side_form(node[f])
} | {concat("", ["invalid ", f]) |
	node.op == "compare"
	some f in _compare_sides
	f in object.keys(node)
	_sentence_side(node[f])
	not _s_read(node, here)
}) | {concat("", ["invalid ", f]) |
	node.op == "compare_time"
	some f in _compare_sides
	f in object.keys(node)
	not is_array(node[f])
	not _sentence_time_value(f, node, here)
}

_sentence_time_value("right", node, here) if {
	_basic_form(node.right) == "literal"
	_s_read(node, here)
}

_within_problem(node) := {"invalid within" |
	node.op == "compare"
	"within" in object.keys(node)
	not _non_negative(node.within)
}

_non_negative(n) if {
	is_number(n)
	n >= 0
}

_derived_placement_problem(node, kinds, here) := {concat("", [_side_form(side), " can't go here"]) |
	kinds != []
	not _assertion_kinds(kinds)
	some side in _derived_sides(node)
	not _sentence_side_in_whose(side, kinds, node, here)
}

_sentence_side_in_whose(side, kinds, node, here) if {
	_basic_form(side) in {"elapsed", "count_of"}
	kinds[count(kinds) - 1] == "where"
	_s_read(node, here)
}

_out_of_range(x) if {
	walk(x, [_, n])
	is_number(n)
	not _fits_a_float(n)
}

_number_flaws(x) := {p | walk(x, [_, n]); is_number(n); p := _number_flaw(n, json.marshal(n))}

_number_flaw(n, _) := "number out of range" if not _fits_a_float(n)

_number_flaw(n, t) := _too_long_problem if {
	_fits_a_float(n)
	count(_decimal_parts(t).digits) > 15
}

_too_long_problem := "number with more than 15 significant digits"

_fits_a_float(0)

_fits_a_float(n) if {
	abs(n) >= 2.2250738585072014e-308
	abs(n) <= 1.7976931348623157e308
}

default _leaf_passed(_, _) := false

_leaf_passed(check, subj) if _leaf_op_passed(check.op, check, subj)

_leaf_op_passed("range", check, subj) if {
	v := _value_at(subj, check.path)
	is_number(v)
	lo := _arg(check.min)
	hi := _arg(check.max)
	is_number(lo)
	is_number(hi)
	_cmp("gte", v, lo, check, subj)
	_cmp("lte", v, hi, check, subj)
}

_leaf_op_passed("outside_range", check, subj) if {
	v := _value_at(subj, check.path)
	is_number(v)
	lo := _arg(check.min)
	hi := _arg(check.max)
	is_number(lo)
	is_number(hi)
	_cmp("lt", v, lo, check, subj)
}

_leaf_op_passed("outside_range", check, subj) if {
	v := _value_at(subj, check.path)
	is_number(v)
	lo := _arg(check.min)
	hi := _arg(check.max)
	is_number(lo)
	is_number(hi)
	_cmp("gt", v, hi, check, subj)
}

_leaf_op_passed("includes_some", check, subj) if {
	v := _value_at(subj, check.path)
	is_array(v)
	wants := _wants(check.values)
	_wanted(wants)
	_items_fit(v, wants)
	some want in wants
	_member(v, want, [[json.marshal(y), json.marshal(want)] | some y in v; y == want; _holds_numbers(y)])
}

_leaf_op_passed("not_includes_all", check, subj) if {
	v := _value_at(subj, check.path)
	is_array(v)
	wants := _wants(check.values)
	_wanted(wants)
	_items_fit(v, wants)
	some want in wants
	not _member(v, want, [[json.marshal(y), json.marshal(want)] | some y in v; y == want; _holds_numbers(y)])
}

_leaf_op_passed("excludes", check, subj) if {
	v := _value_at(subj, check.path)
	is_array(v)
	want := _arg(check.value)
	_items_fit(v, [want])
	not _member(v, want, [[json.marshal(y), json.marshal(want)] | some y in v; y == want; _holds_numbers(y)])
}

_leaf_op_passed("includes", check, subj) if {
	v := _value_at(subj, check.path)
	is_array(v)
	want := _arg(check.value)
	_items_fit(v, [want])
	_member(v, want, [[json.marshal(y), json.marshal(want)] | some y in v; y == want; _holds_numbers(y)])
}

_leaf_op_passed("excludes", check, subj) if {
	v := _value_at(subj, check.path)
	is_array(v)
	wants := _wants(check.values)
	_wanted(wants)
	_items_fit(v, wants)
	every want in wants {
		not _member(v, want, [[json.marshal(y), json.marshal(want)] | some y in v; y == want; _holds_numbers(y)])
	}
}

_leaf_op_passed("includes", check, subj) if {
	v := _value_at(subj, check.path)
	is_array(v)
	wants := _wants(check.values)
	_wanted(wants)
	_items_fit(v, wants)
	every want in wants {
		_member(v, want, [[json.marshal(y), json.marshal(want)] | some y in v; y == want; _holds_numbers(y)])
	}
}

_leaf_op_passed(op, check, subj) if {
	check.ignoring
	op in _membership_ops
	_text_compared(op, _value_at(subj, check.path), _wants(check.values), check.ignoring)
}

_leaf_op_passed("in", check, subj) if {
	not check.ignoring
	v := _value_at(subj, check.path)
	v != null
	vals := _wants(check.values)
	_value_list(vals)
	_fits_list(v, vals)
	_member(vals, v, [[json.marshal(y), json.marshal(v)] | some y in vals; y == v; _holds_numbers(y)])
}

_leaf_op_passed("has_type", check, subj) if {
	v := _value_at(subj, check.path)
	v != null
	type_name(v) == _json_types[check.type]
}

_leaf_op_passed("lacks_type", check, subj) if {
	v := _value_at(subj, check.path)
	v != null
	type_name(v) != _json_types[check.type]
}

_json_types := {"list": "array", "string": "string", "number": "number", "boolean": "boolean", "object": "object"}

_leaf_op_passed("not_in", check, subj) if {
	not check.ignoring
	v := _value_at(subj, check.path)
	v != null
	vals := _wants(check.values)
	_value_list(vals)
	_fits_list(v, vals)
	not _member(vals, v, [[json.marshal(y), json.marshal(v)] | some y in vals; y == v; _holds_numbers(y)])
}

_leaf_op_passed("equals", check, subj) if {
	_cmp("eq", _field(subj, check.path), _arg(check.value), check, subj)
}

_leaf_op_passed("present", check, subj) if {
	_value_at(subj, check.path) != null
}

_leaf_op_passed("non_empty_string", check, subj) if {
	v := _value_at(subj, check.path)
	is_string(v)
	v != ""
}

_leaf_op_passed("not_non_empty_string", check, subj) if {
	v := _value_at(subj, check.path)
	v != null
	not _non_empty_text(v)
}

_non_empty_text(v) if {
	is_string(v)
	v != ""
}

_leaf_op_passed("missing", check, subj) if {
	_missing_at(subj, check.path)
	not _params_not_given(check.path)
}

_leaf_op_passed("empty_string_or_list", check, subj) if {
	_value_at(subj, check.path) in {[], ""}
}

_leaf_op_passed("not_empty_string_or_list", check, subj) if {
	v := _value_at(subj, check.path)
	_string_or_list(v)
	count(v) > 0
}

_string_or_list(v) if is_string(v)

_string_or_list(v) if is_array(v)

_missing_at(x, path) if {
	_keys_in(x, path)
	_ := _start_of(x, path)
	_read_state(x, path) in _no_value_states
}

_blocked(start, [k]) if not _can_hold(start, k)

_blocked(start, keys) if {
	count(keys) > 1
	_blocked_under(start, keys, _parent_read(start, keys))
}

_parent_read(start, keys) := v if {
	v := _read_from(start, array.slice(keys, 0, count(keys) - 1))
} else := _absent

_blocked_under(_, keys, parent) if {
	parent != _absent
	not _can_hold(parent, keys[count(keys) - 1])
}

_blocked_under(start, keys, parent) if {
	parent == _absent
	some i, k in keys
	v := _read_from(start, array.slice(keys, 0, i))
	not _can_hold(v, k)
}

_can_hold(v, _) if v == _absent

_can_hold(v, _) if v == null

_can_hold(v, k) if {
	is_object(v)
	is_string(k)
}

_can_hold(v, k) if {
	is_array(v)
	is_number(k)
}

_leaf_op_passed("matches_any", check, subj) if {
	v := _value_at(subj, check.path)
	is_string(v)
	patterns := _wants(check.patterns)
	some pattern in patterns
	is_string(pattern)
	regex.match(pattern, v)
}

_leaf_op_passed("not_matches_any", check, subj) if {
	v := _value_at(subj, check.path)
	is_string(v)
	patterns := _wants(check.patterns)
	every pattern in patterns {
		is_string(pattern)
		not regex.match(pattern, v)
	}
}

_leaf_op_passed("compare", check, subj) if {
	l := _simple_value(subj, check.left)
	r := _right_value(subj, check)
	_compared(check, l, r, subj)
}

_right_value(subj, check) := _lvalue(check, subj) if {
	_list_cmp(check)
	not _lfailed(check, subj)
}

_right_value(subj, check) := _simple_value(subj, check.right) if not _list_cmp(check)

_compared(check, l, r, _) if {
	check.ignoring
	_text_compared(check.cmp, l, r, check.ignoring)
}

_compared(check, l, r, subj) if {
	not "within" in object.keys(check)
	not check.ignoring
	not check.cmp in _list_cmps
	check.cmp != "outside"
	_comparable(l, r)
	_orderable(check.cmp, l)
	_cmp(check.cmp, l, r, check, subj)
	_at_most_max(check, l, subj)
}

default _at_most_max(_, _, _) := false

_at_most_max(check, _, _) if not "max" in object.keys(check)

_at_most_max(check, l, subj) if {
	is_number(l)
	is_number(check.max)
	_cmp("lte", l, check.max, check, subj)
}

_compared(check, l, r, subj) if {
	not "within" in object.keys(check)
	not check.ignoring
	check.cmp in _list_cmps
	not "max" in object.keys(check)
	_cmp(check.cmp, l, r, check, subj)
}

_compared(check, l, r, _) if {
	"within" in object.keys(check)
	check.cmp == "eq"
	is_number(l)
	is_number(r)
	not "max" in object.keys(check)
	_within_gap(json.marshal(l), json.marshal(r), json.marshal(check.within))
}

_compared(check, l, r, subj) if {
	"within" in object.keys(check)
	check.cmp == "ne"
	_within_usable(check, l, r, subj)
	not "max" in object.keys(check)
	not _within_gap(json.marshal(l), json.marshal(r), json.marshal(check.within))
}

_compared(check, l, r, subj) if {
	not "within" in object.keys(check)
	check.cmp == "outside"
	_comparable(l, r)
	_orderable(check.cmp, l)
	is_number(check.max)
	_cmp("lt", l, r, check, subj)
}

_compared(check, l, r, subj) if {
	not "within" in object.keys(check)
	check.cmp == "outside"
	_comparable(l, r)
	_orderable(check.cmp, l)
	is_number(check.max)
	_cmp("gt", l, check.max, check, subj)
}

_leaf_op_passed("compare_time", check, subj) if {
	l := _value_at(subj, check.left)
	r := _simple_value(subj, check.right)
	_rfc3339_shaped(l)
	_rfc3339_shaped(r)
	ln := time.parse_rfc3339_ns(l)
	rn := time.parse_rfc3339_ns(r)
	_cmp(check.cmp, ln, rn, check, subj)
}

_leaf_op_passed("compare_time", check, subj) if {
	l := _value_at(subj, check.left)
	r := _simple_value(subj, check.right)
	is_number(l)
	is_number(r)
	_cmp(check.cmp, l, r, check, subj)
}

_leaf_op_passed("compare_time", check, subj) if {
	l := _value_at(subj, check.left)
	r := _simple_value(subj, check.right)
	_date_shaped(l)
	_date_shaped(r)
	_cmp(check.cmp, l, r, check, subj)
}

_wants(values) := _arg(values) if not _value_list(values)

_wants(values) := [_arg(x) | some x in values] if {
	_value_list(values)
	every x in values {
		_readable(x)
	}
}

_readable(x) if _ = _arg(x)

_wanted(v) if {
	_value_list(v)
	count(v) > 0
}

_value_list(v) if is_array(v)

_comparable(l, r) if {
	l != null
	type_name(l) == type_name(r)
}

_orderable(c, _) if c in _equality_cmps

_orderable(c, v) if {
	is_number(v)
	not c in _text_cmps
}

_orderable(c, v) if {
	is_string(v)
	c in _text_cmps
}

_unusable_states(leaf, x) := {"unusable" | _unusable(leaf, x)}

_unusable(leaf, x) if {
	leaf.ignoring
	leaf.op in _membership_ops
	not is_string(_found(x, leaf.path))
}

_unusable(leaf, x) if {
	leaf.ignoring
	leaf.op == "compare"
	leaf.cmp in {"eq", "ne"}
	l := _simple_found(x, leaf.left)
	r := _simple_found(x, leaf.right)
	not _texts([l, r])
}

_unusable(leaf, x) if {
	leaf.op in _range_ops
	v := _found(x, leaf.path)
	not is_number(v)
}

_unusable(leaf, x) if {
	leaf.op in _pattern_ops
	v := _found(x, leaf.path)
	not is_string(v)
}

_unusable(leaf, x) if {
	leaf.op in _contain_ops
	v := _found(x, leaf.path)
	not is_array(v)
}

_unusable(leaf, x) if {
	leaf.op in _contain_ops
	v := _found(x, leaf.path)
	is_array(v)
	not _items_fit(v, _leaf_wants(leaf))
}

_leaf_wants(leaf) := [_arg(leaf.value)] if "value" in object.keys(leaf)

_leaf_wants(leaf) := vals if {
	vals := _wants(leaf.values)
	_value_list(vals)
}

_items_fit(items, wants) if not _mixed_types(array.concat(items, wants))

_unusable(leaf, x) if {
	leaf.op in _empty_list_ops
	v := _found(x, leaf.path)
	not _string_or_list(v)
}

_unusable(leaf, x) if {
	leaf.op == "compare"
	not "within" in object.keys(leaf)
	not leaf.ignoring
	not leaf.cmp in _list_cmps
	l := _simple_found(x, leaf.left)
	r := _simple_found(x, leaf.right)
	not _usable_pair(leaf.cmp, l, r)
}

_unusable(leaf, x) if {
	leaf.op == "equals"
	v := _found(x, leaf.path)
	w := _arg(leaf.value)
	w != null
	type_name(v) != type_name(w)
}

_unusable(leaf, x) if {
	leaf.op in _membership_ops
	not leaf.ignoring
	v := _found(x, leaf.path)
	vals := _wants(leaf.values)
	_value_list(vals)
	not _fits_list(v, vals)
}

_unusable(leaf, x) if {
	_list_cmp(leaf)
	leaf.cmp in _membership_ops
	l := _found(x, leaf.left)
	r := _rfound(x, leaf.right)
	is_array(r)
	not _fits_list(l, r)
}

_unusable(leaf, x) if {
	leaf.ignoring
	_list_cmp(leaf)
	leaf.cmp in _membership_ops
	l := _found(x, leaf.left)
	l != null
	not is_string(l)
}

_fits_list(v, vals) if {
	every w in vals {
		_fits(v, w)
	}
}

_fits(_, w) if w == null

_fits(v, w) if type_name(v) == type_name(w)

_mixed_types(vals) if count({type_name(w) | some w in vals; w != null}) > 1

_unusable(leaf, x) if {
	_list_cmp(leaf)
	leaf.cmp in _pattern_ops
	v := _found(x, leaf.left)
	not is_string(v)
}

_unusable(leaf, x) if {
	_list_cmp(leaf)
	leaf.cmp in _list_left_cmps
	v := _found(x, leaf.left)
	not is_array(v)
}

_unusable(leaf, x) if {
	_list_cmp(leaf)
	leaf.cmp in _single_contain_ops
	l := _found(x, leaf.left)
	r := _found(x, leaf.right)
	is_array(l)
	not _items_fit(l, [r])
}

_unusable(leaf, x) if {
	_list_cmp(leaf)
	leaf.cmp in _all_cmps
	l := _found(x, leaf.left)
	r := _rfound(x, leaf.right)
	is_array(l)
	is_array(r)
	not _items_fit(l, r)
}

_unusable(leaf, x) if {
	leaf.op == "compare"
	"within" in object.keys(leaf)
	l := _simple_found(x, leaf.left)
	r := _simple_found(x, leaf.right)
	not _within_usable(leaf, l, r, x)
}

_numbers(l, r) if {
	is_number(l)
	is_number(r)
}

_simple_found(x, side) := _found(x, side) if is_array(side)

_simple_found(_, side) := v if {
	_basic_form(side) == "literal"
	v := _written(side)
	v != null
}

_unusable(leaf, x) if {
	leaf.op == "compare_time"
	l := _found(x, leaf.left)
	r := _simple_found(x, leaf.right)
	not _timestamps(l, r)
}

_usable_pair(cmp, l, r) if {
	_comparable(l, r)
	_orderable(cmp, l)
}

_timestamps(l, r) if {
	_rfc3339_shaped(l)
	_rfc3339_shaped(r)
}

_timestamps(l, r) if {
	is_number(l)
	is_number(r)
}

_timestamps(l, r) if {
	_date_shaped(l)
	_date_shaped(r)
}

_found(x, path) := v if {
	v := _field(x, path)
	v != null
}

_rfc3339_shaped(v) if {
	is_string(v)
	m := regex.find_all_string_submatch_n(`^(1[6-9][0-9]{2}|2[0-2][0-9]{2})-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])T([01][0-9]|2[0-3]):[0-5][0-9]:[0-5][0-9](\.[0-9]+)?(Z|[+-]([01][0-9]|2[0-3]):[0-5][0-9])$`, v, 1)[0]
	_real_date(m)
}

_date_shaped(v) if {
	is_string(v)
	m := regex.find_all_string_submatch_n(`^(1[6-9][0-9]{2}|2[0-2][0-9]{2})-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])$`, v, 1)[0]
	_real_date(m)
}

_real_date(m) if {
	year := to_number(m[1])
	year >= 1678
	year <= 2261
	to_number(trim_left(m[3], "0")) <= _days_in(year, to_number(trim_left(m[2], "0")))
}

_days_in(_, month) := 31 if month in {1, 3, 5, 7, 8, 10, 12}

_days_in(_, month) := 30 if month in {4, 6, 9, 11}

_days_in(year, 2) := 29 if _leap_year(year)

_days_in(year, 2) := 28 if not _leap_year(year)

_leap_year(year) if {
	year % 4 == 0
	year % 100 != 0
}

_leap_year(year) if year % 400 == 0

_check_outcome(check, subj, flaw) := object.union(
	{
		"inputs": _row_inputs(subj, check),
		"passed": _check_passed(check, subj, flaw),
		"cause": cause,
	},
	_key_base_stash(check, subj, cause),
) if {
	not _all_of_run(check)
	not _any_of_run(check)
	not _walk_run(check)
	not _derived_once(check)
	cause := _row_cause(check, subj, flaw)
}

_check_outcome(check, subj, flaw) := object.union(
	{
		"inputs": _with_key_fields(subj, check, e.inputs),
		"passed": _once_passed(flaw, e),
		"cause": _once_cause(flaw, e),
	},
	_key_base_stash(check, subj, e.cause),
) if {
	_derived_once(check)
	e := _derived_eval(check, subj)
}

_key_base_stash(check, subj, cause) := {"ergo/key_bases": bs} if {
	cause in _value_fault_causes
	bs := _key_base_inputs(check, subj)
	bs != []
} else := {}

_key_base_inputs(check, subj) := _once([{"input": _path_input(subj, f.prefix), "cause": f.cause} |
	some [p, mode] in _key_base_reads(check)
	some f in _key_base_flaws(subj, p, mode)
])

_key_base_reads(check) := [[p, _key_base_mode(piece)] |
	some side in _key_base_sides(check)
	some piece in _side_pieces(side)
	some p in _side_paths(piece)
	is_array(p)
]

_key_base_sides(check) := [check.left, check.right] if _two_sided(check)

else := [check.path] if is_array(check.path)

else := []

_side_pieces(side) := side.add if _side_form(side) == "add"

else := side.join if _side_form(side) == "join"

else := [side]

_key_base_mode(piece) := "tally" if _basic_form(piece) in _tally_forms

else := "object"

_once_passed("", e) := e.passed

_once_passed(flaw, _) := false if flaw != ""

_once_cause("", e) := e.cause

_once_cause(flaw, _) := flaw if flaw != ""

default _derived_once(_) := false

_derived_once(check) if check["$once"] == true

_derived_once(check) if {
	not _answered_once(check)
	_once_shaped(check)
}

_answered_once(check) if {
	is_object(check)
	object.get(check, "$once", null) != null
}

default _once_shaped(_) := false

_once_shaped(check) if {
	check.op == "compare"
	_derived_sides(check) != []
	every f in _compare_sides {
		_side_form(object.get(check, f, null))
	}
}

_ref_cause(check) := check["$ref_cause"] if {
	is_object(check)
	"$ref_cause" in object.keys(check)
} else := _worst_of(states) if {
	_unreadable_ref(check)
	states := {s | some r in _unwhosed_refs(check); s := _used_ref_state(check, r); s != "value"}
	count(states) > 0
} else := ""

_unwhosed_refs(check) := {x.ref |
	walk(check, [p, x])
	_is_ref(x)
	not _under_literal(check, p)
	not "whose" in p
}

_derived_eval(check, subj) := {"passed": passed, "cause": cause, "inputs": array.concat(l.inputs, r.inputs)} if {
	l := _side_eval(subj, check.left)
	r := _side_eval(subj, check.right)
	passed := _eval_compared(check, l.v, r.v, subj)
	states := _eval_states(check, l, r, subj)
	cause := _eval_cause(passed, _ref_cause(check), states)
}

_eval_states(check, _, r, _) := r.states if {
	_side_form(check.right) == "join"
	count(r.states) > 0
}

_eval_states(check, l, r, subj) := (l.states | r.states) | {"unusable" | [lf] := l.found; [rf] := r.found; not _usable_sides(check, lf, rf, subj)} if {
	not _side_form(check.right) == "join"
}

_eval_states(check, l, r, subj) := (l.states | r.states) | {"unusable" | [lf] := l.found; [rf] := r.found; not _usable_sides(check, lf, rf, subj)} if {
	_side_form(check.right) == "join"
	count(r.states) == 0
}

_eval_compared(check, [lv], [rv], subj) if _compared(check, lv, rv, subj)

default _eval_compared(_, _, _, _) := false

_eval_cause(true, _, _) := "satisfied"

_eval_cause(false, "", states) := _worst_or_value(states)

_eval_cause(false, ref_cause, states) := _worst_of(states | {ref_cause}) if ref_cause in _no_value_states

_eval_cause(false, ref_cause, _) := ref_cause if not ref_cause in _no_read_fault_causes

_basic_eval(subj, side) := {"v": v, "found": [x | x := _simple_found(subj, side)], "states": {_side_state(subj, side)}, "inputs": _basic_inputs(subj, side)} if {
	_basic_form(side) == "path"
	v := [x | x := _value_at(subj, side)]
}

_basic_eval(subj, side) := {"v": [_written(side)], "found": [x | x := _simple_found(subj, side)], "states": set(), "inputs": []} if _basic_form(side) == "literal"

_basic_eval(subj, side) := {"v": v, "found": v, "states": t.states, "inputs": _tally_inputs(subj, side, t)} if {
	_basic_form(side) in _tally_forms
	t := _tally(subj, side)
	v := [x | x := t.value]
}

_basic_eval(subj, side) := {"v": v, "found": v, "states": _elapsed_states(subj, side), "inputs": _basic_inputs(subj, side)} if {
	_basic_form(side) == "elapsed"
	v := [x | x := _basic_value(subj, side)]
}

_side_eval(subj, side) := _basic_eval(subj, side) if _basic_form(side)

_side_eval(subj, side) := {"v": v, "found": v, "states": (union({o.states | some o in ops}) | _add_states(ops)), "inputs": array.concat([_number_input(_side_text(side), _first_or_null(v), operands)], operands)} if {
	_side_form(side) == "add"
	ops := [_operand_eval(subj, operand) | some operand in side.add]
	operands := [i | some o in ops; some i in o.inputs]
	v := _added(side, ops)
}

_side_eval(subj, side) := {"v": v, "found": v, "states": _join_states(ops), "inputs": [i | some o in ops; some i in o.inputs]} if {
	_side_form(side) == "join"
	ops := [_basic_eval(subj, piece) | some piece in side.join]
	v := _joined_pieces(ops)
}

_joined_pieces(ops) := [concat("", pieces)] if {
	pieces := [v | some o in ops; [v] := o.v]
	count(pieces) == count(ops)
	every v in pieces {
		is_string(v)
	}
} else := []

_piece_state(o) := state if {
	count(o.states) == 1
	some state in o.states
	state != "value"
}

_piece_state(o) := "unusable" if {
	o.states == {"value"}
	[v] := o.v
	not is_string(v)
}

_join_states(ops) := {_piece_state(ops[i]) |
	some i, _ in ops
	not _earlier_bad(ops, i)
}

_earlier_bad(ops, i) if {
	some j, o in ops
	j < i
	_piece_state(o)
}

_operand_eval(subj, operand) := object.union(_basic_eval(subj, operand), {"states": _number_states(subj, operand)}) if _basic_form(operand) == "path"

_operand_eval(subj, operand) := _basic_eval(subj, operand) if _basic_form(operand) != "path"

_add_states(ops) := {"unusable" |
	nums := [n | some o in ops; [n] := o.v]
	count(nums) == count(ops)
	_unaddable(nums)
}

_added(side, ops) := [_add_numbers(side, nums)] if {
	nums := [n | some o in ops; [n] := o.v]
	count(nums) == count(ops)
	every n in nums {
		is_number(n)
	}
} else := []

_check_outcome(check, subj, _) := object.union(
	{
		"inputs": _with_key_fields(subj, check, r.inputs),
		"passed": r.cause == "satisfied",
		"cause": r.cause,
		"failed_items": r.failed,
	},
	object.union(_m_walk_outcome(check, subj, r), object.filter(r, {"ergo/key_lists"})),
) if {
	_walks(check)
	_walk_run(check)
	r := _walk_row(check, subj)
}

_m_walk_outcome(_, _, r) := {} if r.cause == "satisfied"

_m_walk_outcome(_, _, r) := _m_walk_said(r.root_msgs, object.get(r, "ergo/alone_items", [])) if {
	r.cause != "satisfied"
	"root_msgs" in object.keys(r)
}

_m_walk_outcome(check, subj, r) := _m_walk_said(_parts_ahead(parts, r), _walk_item_texts(parts, r)) if {
	r.cause != "satisfied"
	not "root_msgs" in object.keys(r)
	parts := _walk_parts(check, subj, r, r)
}

_walk_list_names(check) := {_input_name(array.slice(p, 0, i)) |
	p := check.path
	is_array(p)
	some i in numbers.range(1, count(p))
	every seg in array.slice(p, 0, i) {
		is_string(seg)
	}
}

_walk_item_texts(parts, r) := parts if count(parts) == count(r.failed)

else := []

_walk_run(check) if {
	check.op in {"every", "some", "for"}
}

_check_outcome(check, subj, _) := object.union(
	{
		"inputs": r.inputs,
		"passed": r.cause == "satisfied",
		"cause": r.cause,
		"failed_items": r.failed,
	},
	object.filter(r, {"message", "ergo/for_raw", "ergo/key_lists"}),
) if {
	check.op == "for"
	_walk_run(check)
	r := _for_row(check, subj)
}

_all_of_run(check) if {
	check.op == "all_of"
}

_check_outcome(check, subj, flaw) := {
	"inputs": _merged_inputs([i | some o in outs; some i in o.inputs]),
	"passed": count(failed) == 0,
	"cause": _all_of_cause(failed),
	"failed_assertions": failed,
} if {
	_all_of_run(check)
	outs := [_assertion_out(c, subj, flaw) | some c in check.checks]
	failed := [{"assertion": check.assertions[i], "cause": o.cause, "inputs": o.inputs, "at": i, "key_bases": o.key_bases} | some i, o in outs; o.cause != "satisfied"]
}

_any_of_run(check) if {
	check.op == "sentence_any_of"
}

_check_outcome(check, subj, flaw) := object.union(
	{
		"inputs": _merged_inputs([i | some o in outs; some i in o.inputs]),
		"passed": cause == "satisfied",
		"cause": cause,
	},
	_option_outs(outs, lines, cause),
) if {
	_any_of_run(check)
	outs := [_assertion_out(c, subj, flaw) | some c in check.checks]
	lines := [_option_line_cause(c, outs[i].cause, subj) | some i, c in check.checks]
	cause := _any_of_lines_cause(check.option_of, lines, flaw)
}

_option_outs(_, _, "satisfied") := {}

_option_outs(outs, lines, cause) := {"ergo/outs": [{"cause": o.cause, "line": lines[i], "inputs": o.inputs, "key_bases": o.key_bases} | some i, o in outs]} if cause != "satisfied"

_option_line_cause(c, cause, subj) := "missing" if {
	cause == "value"
	not _walks(c)
	_asks_presence(c, subj)
	_read_state(subj, c.path) in _no_value_states
} else := cause

_any_of_lines_cause(_, _, flaw) := flaw if flaw != ""

_any_of_lines_cause(option_of, lines, "") := "satisfied" if {
	some nm in option_of
	every i, n in option_of {
		_line_passed_or_elsewhere(n, nm, lines[i])
	}
} else := _worst_or_value({_group_cause({lines[i] | some i, n in option_of; n == nm}) | some nm in option_of})

_line_passed_or_elsewhere(n, nm, _) if n != nm

_line_passed_or_elsewhere(_, _, "satisfied")

_assertion_out(c, subj, "") := {"cause": e.cause, "inputs": _with_key_fields(subj, c, e.inputs), "key_bases": _assertion_key_bases(c, subj, e.cause)} if {
	_derived_once(c)
	e := _derived_eval(c, subj)
} else := {"cause": cause, "inputs": _with_key_fields(subj, c, _assertion_inputs(subj, c)), "key_bases": _assertion_key_bases(c, subj, cause)} if {
	cause := _assertion_cause(c, subj, "")
}

_assertion_out(c, subj, flaw) := {"cause": cause, "inputs": _with_key_fields(subj, c, _assertion_inputs(subj, c)), "key_bases": _assertion_key_bases(c, subj, cause)} if {
	flaw != ""
	cause := _assertion_cause(c, subj, flaw)
}

_assertion_key_bases(c, subj, cause) := _key_base_inputs(c, subj) if {
	cause in _value_fault_causes
	not _walks(c)
}

else := []

_assertion_cause(c, subj, "") := _row_cause(c, subj, "") if not _walks(c)

_assertion_cause(c, subj, _) := _walk_row(c, subj).cause if _walks(c)

_assertion_cause(c, subj, "unusable") := "unusable" if {
	not _walks(c)
	_unusable_assertion(c)
} else := _row_cause(c, subj, "") if not _walks(c)

_unusable_assertion(_) if _unreadable_input

_unusable_assertion(c) if _node_param_broken(c)

_assertion_inputs(subj, c) := _row_inputs(subj, c) if not _walks(c)

_assertion_inputs(subj, c) := _walk_row(c, subj).inputs if _walks(c)

_all_of_cause([]) := "satisfied"

_all_of_cause(failed) := [c | some c in array.concat(_cause_precedence, ["value"]); c in {f.cause | some f in failed}][0] if failed != []

default _subject_matches(_, _) := false

_subject_matches(evals, req) if {
	count(evals) == count(_applies_to_of(req))
	every _, e in evals {
		e.passed
	}
}

_req_subject_ref(req) := object.union({"type": _subject_type_of(req), "id": null}, _row_in)

default _row_in := {}

_row_in := {"in": data.ergo_in} if data.ergo_in != {}

_for_names := object.get(input, "ergo/names", {})

_bound(names, name, v, at) := object.union(names, {name: v, "$at": object.union(object.get(names, "$at", {}), {"names": object.union(object.get(object.get(names, "$at", {}), "names", {}), {name: at})})})

_for_row(check, subj) := _for_key_cause(check, _key_listed(_for_row_of(check, subj, _for_freed(check, subj, _for_row_raw(check, subj))), subj, check.items[0].path, object.get(check.items[0], "if_any", false) == true))

_for_key_cause(check, r) := object.union(r, {"cause": _worst_of({r.cause, "unusable"})}) if {
	r.cause != "satisfied"
	_for_key_not_text(check)
} else := r

_for_key_not_text(check) if {
	some item in check.items
	some c in object.get(item, "whose", [])
	some [p, _] in _key_base_reads(c)
	some seg in p
	_ref_step_flaw(seg) == "unusable"
}

_for_freed(check, subj, r) := object.union(r, {"cause": _worst_or_value({r.cause, free.cause}), "free_lines": array.concat(object.get(r, "free_lines", []), lines), "unfreed": r}) if {
	r.cause != "satisfied"
	free := _for_lines(_for_unaliased(check), subj, _for_names)
	ran := {l.assertion | some f in r.failed; some l in object.get(f, "failed_assertions", [])} | {l.assertion | some l in object.get(r, "free_lines", [])}
	lines := [l | some l in free.lines; not l.assertion in ran]
	lines != []
} else := r

_for_row_of(check, subj, r) := r if {
	r.cause == "satisfied"
} else := object.union(object.remove(r, _row_extra_keys), {"failed": [], "message": m, "ergo/for_raw": {"check": check, "subj": subj, "r": object.union(r, {"failed": []}), "once": [], "line": [m]}}) if {
	not r.cause in {"satisfied", "ambiguous"}
	_m_params_unread(check)
	m := _m_fallback_text(check)
} else := object.union(object.remove(r, _row_extra_keys), {"failed": [_m_strip(f) | some f in r.failed], "message": "", "ergo/for_raw": {"check": check, "subj": subj, "r": r, "tree": true}}) if {
	r.cause != "satisfied"
	_for_on_tree(check, r)
} else := object.union(object.remove(r, _row_extra_keys), {"failed": [_m_strip(f) | some f in r.failed], "message": said.message, "ergo/for_raw": {"check": check, "subj": subj, "r": r, "once": said.once, "line": object.get(said, "line", [])}}) if {
	r.cause != "satisfied"
	said := _for_row_text(check, subj, r)
}

_for_on_tree(check, r) if {
	count(check.items) == 1
	object.get(r, "natural", null) != "satisfied"
	not _walk_flawed(check)
	not _for_alias_key_beside_a_list_outside(check)
	count([c | some c in check.checks; _for_reads_an_alias(check, c); _for_reads_a_list(c)]) < 2
	every c in object.get(check.items[0], "whose", []) {
		every p in _condition_paths(c) {
			p != []
		}
	}
}

_for_alias_key_beside_a_list_outside(check) if {
	walk(check.checks, [_, y])
	is_object(y)
	some item in check.items
	object.get(y, "named_by", null) == item.as
	some c in object.get(item, "whose", [])
	walk(c, [_, x])
	is_object(x)
	_for_reads_a_list_outside(x)
}

_for_reads_a_list_outside(x) if {
	_list_cmp(x)
	_walk_outside(x.right)
}

_for_reads_a_list_outside(x) if {
	x.op in (_list_phrase_ops | _single_contain_ops)
	some f in ["values", "value", "patterns"]
	_is_ref(object.get(x, f, null))
	_walk_outside(x[f].ref)
}

_for_key_unread(check) if {
	some item in check.items
	some c in object.get(item, "whose", [])
	some [p, _] in _key_base_reads(c)
	some seg in p
	_ref_step_flaw(seg) in {"absent", "null"}
}

_for_reads_a_list(c) if _walks(c)

_for_reads_a_list(c) if _for_reads_a_tally(c)

_for_reads_a_tally(c) if {
	walk(c, [_, y])
	is_object(y)
	some f in _tally_forms
	is_array(object.get(y, f, null))
}

_for_row_raw(check, subj) := object.union(r, {"cause": _for_shape_cause(r), "natural": r.cause}) if {
	_params_shape_only_unreadable(check)
	not _param_broken(check, set())
	r := _for_rooted(check, subj, _for_outer(check, subj, _for_names))
} else := object.union(r, {"cause": _for_flawed_cause(r), "failed": _for_unreadable_failed(check, r)}) if {
	_walk_flawed(check)
	_walk_root_flaw(check, subj) != ""
	r := _for_rooted(check, subj, _for_outer(check, subj, _for_names))
} else := object.union(r, {"root_msgs": ms | ms := array.concat(_flawed_root_msgs(check, subj), [m | some x in _for_second_roots(check, subj); some m in x.ms]); ms != []}) if {
	_walk_flawed(check)
	r := object.union(_for_outer(check, subj, _for_names), {"cause": "unusable", "failed": []})
} else := {"cause": "not_an_object", "inputs": [], "failed": []} if {
	some item in check.items
	not _off_subject(item.path)
	not _for_list_item(item, subj)
	not is_object(subj)
} else := _for_rooted(check, subj, _for_outer(check, subj, _for_names))

_for_flawed_cause(r) := "ambiguous" if {
	_params_not_an_object
	r.cause == "ambiguous"
}

_for_flawed_cause(r) := "unusable" if {
	_params_not_an_object
	r.cause != "ambiguous"
}

_for_flawed_cause(r) := _worst_of({"unusable", r.cause}) if not _params_not_an_object

_for_shape_cause(r) := "ambiguous" if r.cause == "ambiguous"

_for_shape_cause(r) := "unusable" if r.cause != "ambiguous"

_params_not_an_object if {
	some p in data.ergo_unreadable
	p.name == "$params"
	"not an object" in p.value
}

_for_row_text(check, _, r) := {"message": m, "once": [], "line": [m]} if {
	object.get(r, "natural", null) == "satisfied"
	m := _m_fallback_text(check)
}

_for_row_text(check, subj, r) := _for_row_message(check, subj, r) if object.get(r, "natural", null) != "satisfied"

_for_unreadable_failed(check, r) := [] if {
	_unreadable_input
	r.cause == "unusable"
	not "other_roots" in object.keys(r)
	not _params_shape_only_unreadable(check)
}

else := r.failed

_params_shape_only_unreadable(check) if {
	[{"name": "$params", "value": ["not an object"], "locations": []}] == data.ergo_unreadable
	not _m_reads_params(check)
}

_flawed_root_msgs(check, subj) := roots if {
	roots := _once(array.concat(_walk_root_msgs(check, subj), sort(_m_for_said(check))))
	roots != []
} else := []

_with_roots(said, roots) := roots if {
	texts := {_clause_text(m) | some m in roots}
	every part in said {
		_clause_text(part) in texts
	}
} else := array.concat([m | some m in roots; not _m_said_in(_clause_text(m), [_clause_text(p) | some p in said])], [_root_or_part(p, roots) | some p in said])

_root_or_part(p, roots) := ms[0] if {
	ms := [m | some m in roots; _clause_text(m) == _clause_text(p)]
	ms != []
} else := p

_for_alias_list(item, v) if {
	is_array(v)
	not "pick" in object.keys(item)
	is_string(item.path[1])
}

_for_list_item(item, subj) if {
	not "pick" in object.keys(item)
	_list_start(item.path, subj)
}

_for_rooted(check, subj, r) := _for_rooted_second(check, _for_rooted_row(check, subj, r), _for_second_roots(check, subj))

_for_rooted_second(check, rr, xs) := _for_second_rooted(rr, xs) if {
	xs != []
	not _for_some_passed(check, rr, xs)
} else := rr

_for_some_passed(check, rr, xs) if {
	check.items[0].q == "some"
	rr.cause == "satisfied"
	unread := {x.i | some x in xs}
	some i in object.get(rr, "passed_items", set())
	not i in unread
}

_for_second_rooted(rr, xs) := object.union(rr, {"cause": _worst_or_value({rr.cause} | {x.fl | some x in xs}), "root_msgs": array.concat(rr.root_msgs, [m | some x in xs; some m in x.ms])}) if {
	"root_msgs" in object.keys(rr)
} else := object.union(rr, {"cause": _worst_or_value({rr.cause} | {x.fl | some x in xs}), "other_roots": array.concat(rr.other_roots, [m | some x in xs; some m in x.ms])}) if {
	"other_roots" in object.keys(rr)
} else := object.union(rr, {"cause": _worst_or_value({x.fl | some x in xs}), "failed": [], "root_msgs": [m | some x in xs; some m in x.ms]}) if {
	rr.cause == "satisfied"
} else := object.union(rr, {"cause": _worst_or_value({rr.cause} | {x.fl | some x in xs}), "other_roots": [m | some x in xs; some m in x.ms]}) if {
	_for_list_failures(rr)
} else := object.union(rr, {"cause": _worst_or_value({x.fl | some x in xs}), "failed": [], "root_msgs": [m | some x in xs; some m in x.ms]}) if {
	rr.cause == "value"
} else := object.union(rr, {"root_msgs": [m | some x in xs; some m in x.ms]}) if {
	rr.cause == _worst_or_value({x.fl | some x in xs})
} else := object.union(rr, {"cause": _worst_or_value({rr.cause} | {x.fl | some x in xs}), "other_roots": [m | some x in xs; some m in x.ms]})

_for_list_failures(r) if {
	r.cause != "satisfied"
	r.failed != []
	every f in r.failed {
		object.get(f, "failed_assertions", []) == []
		object.get(f, "failed_items", []) == []
	}
}

_for_rooted_row(check, subj, r) := object.union(r, {"cause": "unusable", "other_roots": _walk_key_msgs(check, subj, r)}) if {
	_for_list_failures(r)
	r.cause == "value"
	_walk_key_texts(check, r) != []
	_key_beats_roots(check, subj)
} else := object.union(r, {"cause": _worst_or_value({flaw, r.cause}), "other_roots": ms}) if {
	_for_list_failures(r)
	flaw := _walk_root_flaw(check, subj)
	flaw != ""
	ms := _walk_root_msgs(check, subj)
	ms != []
} else := _m_row_texts(_worse_root(check, subj, _rooted_row(check, subj, r)))

_worse_root(check, subj, rr) := object.union(rr, {"cause": _worst_or_value({rr.cause, flaw})}) if {
	"other_roots" in object.keys(rr)
	flaw := _walk_root_flaw(check, subj)
	flaw != ""
} else := rr

_for_root_clauses(check, subj) := _for_roots_of(check, subj, [_for_sentence_said(check, c, subj) | some c in check.checks])

_for_roots_of(check, subj, said) := [_m_root_in(c.name, c.cause, c.text, min({d.group | some d in cs; d.text == c.text})) | some i, c in cs; not c.text in {d.text | some d in array.slice(cs, 0, i)}] if {
	cs := array.concat(
		[_m_root_in(_m_clause_name(x[1]), x[0], x[1], count(check.checks)) | some x in _walk_root_said(object.union(check, {"checks": [], "assertions": []}), subj)],
		[_m_root_in(_m_clause_name(x[1]), x[0], x[1], _for_sentence_group(check, i)) | some i, xs in said; some x in xs],
	)
}

_for_sentence_group(check, i) := (count(check.checks) + 1) + i if _for_reads_an_alias(check, check.checks[i])

else := i

_for_one_sentence(check, c) := object.union(check, {"items": [object.remove(it, ["whose"]) | some it in check.items], "checks": [c]})

_for_sentence_roots(check, c, subj) := {x[1] | some x in _for_sentence_said(check, c, subj)}

_for_sentence_said(check, c, subj) := said if {
	said := _walk_root_said(_for_one_sentence(check, c), subj) with input as {"ergo/names": _for_unbound(check, _for_names)}
}

_for_said_parts(check, subj) := {"all": line, "said": said} if {
	top := _for_conds_said(subj, object.get(check, "whose", []))
	own := _for_conds_said(subj, _for_line_whose_conds(check))
	ps := [_for_sentence_parts(subj, {"op": "for", "checks": [c]}) | some c in check.checks]
	line := _once(array.concat(array.concat(array.concat(_for_line_keys_said(check), _for_keyed_roots_said(check, subj)), _said_by_text([x | some p in ps; some x in p.count])), array.concat(array.concat(array.concat(top, own), [x | some p in ps; some x in p.nested]), [x | some p in ps; some x in p.conds])))
	said := [_once(array.concat(_said_by_text(p.count), array.concat(array.concat(top, p.nested), p.conds))) | some p in ps]
}

_for_line_keys_said(check) := _once([_name_key_said(x) | some c in _for_line_whose_conds(check); some x in _subject_keys_unread(c)])

_for_sentence_parts(subj, one) := {
	"count": array.concat(_for_root_keys_said(one), [x | some c in _walk_count_conds(one); some x in array.concat(_m_root_said_all(subj, c), _m_cond_walked_said(c)); x[0] in _no_value_states; startswith(x[1], "$")]),
	"nested": _for_conds_said(subj, _for_nested_conds(one)),
	"conds": [x | some c in _for_sentence_conds(one); some x in array.concat(_m_cond_root_said(subj, c), _m_walked_root_said(c))],
}

_for_conds_said(subj, cs) := [x | some c in cs; some x in array.concat(_m_cond_root_said(subj, c), _m_cond_walked_said(c))]

_said_by_text(xs) := [[y[1], y[0]] | some y in sort([[x[1], x[0]] | some x in xs])]

_for_unbound(check, names) := object.union(object.remove(names, aliases), {"$at": object.union(at, {"names": object.remove(object.get(at, "names", {}), aliases)})}) if {
	aliases := [item.as | some item in check.items]
	at := object.get(names, "$at", {})
}

_for_second_roots(check, subj) := _once([{"i": e.i, "fl": fl, "ms": ms, "raw": [_m_aliased(m) | some m in said]} |
	count(check.items) == 2
	item := check.items[0]
	w := _for_walk(item, subj, _for_names)
	outer := _walk_root_msgs(check, subj)
	whose := _marked_whose(object.get(check.items[1], "whose", []))
	sentence := _for_sentence_conds(check)
	conds := array.concat(whose, array.concat(sentence, _for_nested_conds(check)))
	some e in w.items
	wh := _for_whose(item, e, _for_names)
	wh.undecided == []
	wh.kept
	names := _bound(_for_names, item.as, e.v, _walk_at(w, e))
	some j, c in conds
	keys := _for_second_keys_said(check, subj, c, _for_second_keyed(j, count(whose), count(whose) + count(sentence))) with input as {"ergo/names": names}
	root := _second_root(subj, c) with input as {"ergo/names": names}
	fl := _second_flaw(root, keys)
	fl != ""
	_second_root_counts(fl)
	said := array.concat([k[1] | some k in keys], _second_root_texts(subj, c, root)) with input as {"ergo/names": names}
	ms := [_m_under(_m_for_item_name(check, e.i), _m_aliased(m)) | some m in said; not m in outer]
	ms != []
])

_for_second_keys_said(check, subj, c, true) := [_name_key_said(k) |
	some k in _root_keys_unread(c)
	k[0] == check.items[0].as
	not _for_second_has_items(check, subj)
]

_for_second_keys_said(_, _, _, false) := []

_for_second_keyed(j, nw, ns) := j < nw if j < ns

else := true

_for_second_has_items(check, subj) if {
	item := object.remove(check.items[1], ["pick"])
	some e in _for_walk(object.remove(item, ["whose"]), subj, _for_names).items
	_for_second_whose_keeps(_for_whose(object.union({"whose": []}, item), e, _for_names))
}

_for_second_whose_keeps(wh) if wh.kept

_for_second_whose_keeps(wh) if wh.undecided != []

_second_root(subj, c) := root if {
	root := _root_read_flaw(subj, c)
	not root in _tolerated_root_flaws
} else := "not_an_object" if {
	some y in _undecided_tallies(subj, c)
	"not_an_object" in _undecided_states(subj, y)
} else := ""

_second_flaw(root, keys) := _worst_of({k[0] | some k in keys} | ({root} - {""})) if keys != []

else := root

_second_root_texts(subj, c, root) := [] if root == ""

else := array.concat(_m_cond_root_texts(subj, c), _m_walked_root_texts(c))

_second_root_counts(fl) if fl != "value"

_second_root_counts("value") if _walk_roots_on

_for_row_message(check, subj, r) := {"message": _m_joined(array.concat(_m_tally_grouped(check, once), parts)), "once": once, "line": [t | r.failed == []; some t in parts]} if {
	rs := object.get(r, "root_msgs", object.get(r, "other_roots", []))
	second := {m | some x in _for_second_roots(check, subj); some m in x.ms}
	once := _once(array.concat(array.concat(array.concat(array.concat(_for_key_once(check, r), [m | some m in rs; not m in second]), [t | some p in _for_free_texts(check, r); t := _m_unskipped(p, _m_root_skip(rs)); t != ""]), _for_hoisted_texts(check, r)), [m | some m in rs; m in second]))
	once != []
	parts := [t | some t in _for_item_parts(check, subj, r, once); t != ""; not t in once; not _for_led_more(t); not _for_led_once(t, once)]
} else := {"message": m, "once": [], "line": [m | r.failed == []]} if m := _for_message(check, subj, r)

_for_deduped(m) := concat("; ", [c | some c in cs; not _for_led_more(c); not _for_led_once(c, cs)]) if {
	cs := _m_top_split(m, "; ")
	some c in cs
	_for_led_once(c, cs)
} else := m

_for_led_once(t, once) if {
	_walk_kind(t) == "item"
	some o in once
	_walk_kind(o) == "item"
	endswith(t, concat("", [": ", o]))
}

_for_led_more(t) if {
	_walk_kind(t) == "item"
	regex.match(`: and [0-9]+ more$`, t)
	not contains(t, ";")
}

_m_root_skip(rs) := [x | some m in rs; some x in split(m, "; ")] if _walk_roots_on

else := rs

_for_hoisted_texts(check, r) := [p |
	rs := object.get(r, "root_msgs", object.get(r, "other_roots", []))
	rs != []
	some i, f in r.failed
	object.get(f, "hoisted", false) == true
	some p in _m_for_part(check, r.failed, i, f)
]

_for_item_parts(check, subj, r, once) := [] if {
	"root_msgs" in object.keys(r)
	r.failed == []
} else := _for_message_parts(check, subj, r.unfreed) if {
	"unfreed" in object.keys(r)
	r.failed == []
} else := [] if {
	"free_lines" in object.keys(r)
	r.failed == []
} else := _for_message_parts(check, subj, r) if {
	r.failed == []
} else := _for_message_parts(check, subj, object.union(r, {"failed": [_for_second_skipping(check, f, skip, hoisted) | some f in r.failed]})) if {
	skip := array.concat(once, [m | some x in _for_second_roots(check, subj); some m in x.raw])
	hoisted := _for_hoisted_texts(check, r)
}

_for_second_skipping(check, f, skip, hoisted) := object.union(f, {"skip": skip, "failed_assertions": [_for_line_skipping(check, l, skip, hoisted) | some l in f.failed_assertions]}) if f.failed_assertions != []

else := object.union(f, {"skip": skip})

_for_line_skipping(check, l, skip, hoisted) := object.union(l, {"skip": [s | some s in skip; not s in hoisted]}) if {
	some i, c in check.checks
	check.assertions[i] == l.assertion
	_for_reads_an_alias(check, c)
	not _for_reads_a_tally(c)
} else := l

_for_free_texts(check, r) := array.concat(
	[p |
		some f in r.failed
		some l in object.get(f, "failed_assertions", [])
		_for_free_line(check, l)
		some m in _m_line_msg(l, f)
		some p in split(m, "; ")
	],
	[p |
		some l in object.get(r, "free_lines", [])
		some m in l.msg
		some p in split(m, "; ")
	],
)

_for_free_line(check, l) if {
	not "items" in object.keys(l)
	some i, a in check.assertions
	a == l.assertion
	not _for_reads_an_alias(check, check.checks[i])
}

_for_reads_an_alias(check, c) if {
	some item in check.items
	_reads_name(c, item.as)
}

_for_outer(check, subj, names) := object.union(_for_outer_of(_for_after_first(check), subj, names), {"inputs": _for_inputs(check, subj, names, check.items[0], w), "said_items": [check.items[1]]}) if {
	count(check.items) == 2
	object.get(check.items[0], "if_any", false) == true
	not _for_needs_first(check)
	_for_after_first(check).checks != []
	w := _for_walk(check.items[0], subj, names)
	_for_none_kept(check.items[0], w, names)
} else := _for_outer_of(check, subj, names)

_for_none_kept(item, w, names) if {
	object.get(item, "if_any", false) == true
	not "unread" in object.keys(w)
	w.fails == []
	_walk_stop(w) == []
	every e in w.items {
		wh := _for_whose(item, e, names)
		wh.undecided == []
		wh.kept == false
	}
}

_for_needs_first(check) if _for_from_first(check)

_for_needs_first(check) if _for_whose_reads(object.get(check.items[1], "whose", []), check.items[0].as)

_for_needs_first(check) if _for_sorts_by_first(check)

_for_after_first(check) := object.union(_for_without(check, check.items[0].as), {"items": [check.items[1]]})

_for_unaliased(check) := object.union(check, {
	"checks": [x | some x in check.checks; not _for_reads_an_alias(check, x)],
	"assertions": [check.assertions[i] | some i, x in check.checks; not _for_reads_an_alias(check, x)],
})

_for_with_free(check, subj, names, item, w, r) := object.union(r, {"cause": free.cause, "free_lines": free.lines}) if {
	r.cause == "satisfied"
	_for_none_kept(item, w, names)
	free := _for_lines(_for_unaliased(check), subj, names)
	not free.passed
} else := r

_for_outer_of(check, subj, names) := {"cause": w.unread, "inputs": _for_inputs(check, subj, names, check.items[0], w), "failed": _for_failed(check, w.unread, [object.union(f, {"lines": []}) | some f in w.fails])} if {
	w := _for_walk(check.items[0], subj, names)
	"unread" in object.keys(w)
} else := {"cause": cause, "inputs": _for_inputs(check, subj, names, check.items[0], _for_walk(check.items[0], subj, names)), "failed": _for_failed(check, cause, [_for_pick_why(check, names, object.union(f, {"lines": []})) | some f in _for_pick_fails(check, pre)])} if {
	pre := _for_pre(check, subj, names)
	pre != null
	"pick" in object.keys(check.items[1])
	not _for_pick_reads_first(check)
	cause := _for_pick_failure(pre)
} else := _for_with_free(check, subj, names, item, w, {"cause": cause, "inputs": inputs, "failed": failed, "passed_items": passed}) if {
	item := check.items[0]
	w := _for_walk(item, subj, names)
	pre := _for_pre(check, subj, names)
	raw := [_for_judge_outer(check, subj, names, item, e, pre, w) | some e in w.items]
	judged := _for_copies_merged(item, names, w, raw)
	passed := _for_passed_items(item, w, raw)
	fails := array.concat(array.concat([object.union(f, {"lines": []}) | some f in w.fails], [object.union(f, {"lines": []}) | some f in _walk_stop(w)]), [j.failure | some j in judged; j.failure != null])
	cause := _for_verdict(item, w, judged, fails)
	failed := _for_failed(check, cause, _for_shared(check, fails, pre, names))
	inputs := _for_inputs(check, subj, names, item, w)
}

_for_passed_items(item, w, raw) := {w.items[k].i | some k, j in raw; j.passed} if item.q == "some"

else := set()

_for_unwalked(check, w) := [f | some f in array.concat(w.fails, _walk_stop(w))] if not "unread" in object.keys(w)

else := w.fails if w.fails != []

else := array.concat([object.union(object.union({"path": check.items[1].path, "item": check.items[1].path, "cause": w.unread, "value": null}, object.get(w, "unread_at", {})), _for_input_key_why(check.items[1].path))], [{"path": f.prefix, "item": f.prefix, "cause": f.cause, "value": _key_list_value(f.value)} | some f in _key_list_flaws(object.get(input, ["ergo/names", "ergo/subject"], null), check.items[1].path, object.get(check.items[1], "if_any", false) == true)])

_for_input_key_why(path) := {"why": [_m_isnt("$input", data.ergo_document, "an object")]} if _reads_input_key({"path": path})

else := {"why": ks, "root_why": true, "free": true} if {
	ks := _walk_key_ref_texts(path)
	ks != []
} else := {"why": ks, "root_why": true, "free": true} if {
	ks := [_m_isnt(_ref_label(seg.ref), _ref_read(seg.ref), "text") | some seg in path; _ref_step_flaw(seg) == "unusable"]
	ks != []
} else := {}

_m_unread_text(f) := f.msg if is_array(object.get(f, "msg", null))

else := []

_m_inner_fail(x) := x.text if count(object.get(x, "text", [])) > 0

else := [_m_named_fail(object.union(x, {"path": object.get(x, "msg", x.path)}))]

_m_unread_names(path, subj, f) := {"msg": ms} if {
	f.path == path
	f.value == null
	is_array(path)
	ms := [_m_name_state(n, v) | some seg in path; [n, v] := _m_step_name(seg, subj); not is_string(v)]
	ms != []
} else := {}

_m_step_name(seg, _) := [seg.named_by, object.get(input, ["ergo/names", seg.named_by], _absent)] if _name_step(seg)

_m_step_name(seg, subj) := [_fk(seg), object.get(_fb(subj, seg), _fk(seg), _absent)] if {
	_field_step(seg)
	is_object(subj)
}

_m_name_state(n, v) := concat("", [n, " is missing"]) if v == _absent

else := concat("", [n, " is null"]) if v == null

else := _m_isnt(n, v, "text")

_for_pick_fails(check, pre) := _for_unwalked(check, pre) if pre.walked == set()

else := pre.fails

_for_pick_why(check, names, f) := object.union(object.remove(f, ["pick_of"]), {"whose_of": [check.items[1], f.pick_of[0], names, f.pick_of[1]]}) if "pick_of" in object.keys(f)

else := f

_for_shared(_, fails, null, _) := fails

_for_shared(check, fails, pre, names) := array.concat([trimmed[i] | some i, f in fails; not _for_only_shared(f, trimmed[i])], shared) if {
	pre != null
	seen := {h.path | some f in fails; some h in object.get(f, "inner", [])}
	shared := [object.union(g, {"hoisted": true}) | some g in array.concat([object.union(f, {"lines": []}) | some f in _for_unwalked(check, pre)], _for_free_undecided(check, pre, names)); g.path in seen]
	paths := {g.path | some g in shared}
	trimmed := [_for_trim(f, [g | some g in object.get(f, "inner", []); not g.path in paths]) | some f in fails]
}

_for_free_undecided(check, _, _) := [] if _for_whose_reads(check.items[1].whose, check.items[0].as)

_for_free_undecided(check, pre, names) := [{"path": e.i, "item": e.i, "rest": _for_rest(e), "cause": wh.undecided[0], "value": _walk_value(e.v, e, pre), "lines": [], "at": _walk_at(pre, e), "whose_of": [check.items[1], e, names, wh]} |
	some e in pre.items
	wh := _for_whose(check.items[1], e, names)
	wh.undecided != []
] if not _for_whose_reads(check.items[1].whose, check.items[0].as)

_for_whose_reads(whose, name) if {
	some c in whose
	_reads_name(c, name)
}

_for_trim(f, own) := object.union(f, {"inner": own, "cause": _walk_worst([{"cause": c} | some c in ({l.cause | some l in f.lines} | {g.cause | some g in own})])}) if {
	count(own) < count(object.get(f, "inner", []))
	count(f.lines) + count(own) > 0
} else := object.union(f, {"inner": own})

_for_only_shared(f, t) if {
	f.lines == []
	object.get(f, "inner", []) != []
	t.inner == []
}

_for_walk(item, subj, names) := _for_picked(item, w, names) if {
	keys := _walk_keys(item, subj) with input as {"ergo/names": names}
	w := _walk(_walk_start(item, subj), keys, _for_empty_ok(item)) with input as {"ergo/names": names}
} else := object.union({"items": [], "fails": _for_null_fails(item, subj, names), "walked": set(), "trail": [], "unread": _for_unread(subj, item.path, names)}, _unread_at(subj, item, names))

_for_unread(subj, path, names) := _key_state(object.get(_fb(subj, path[i]), _fk(path[i]), _absent)) if {
	is_object(subj)
	i := _bad_field_at(subj, path)
	_open_before_field(subj, array.slice(path, 0, i)) with input as {"ergo/names": names}
} else := "null" if {
	is_object(subj)
	i := _bad_field_at(subj, path)
	_null_before_field(subj, array.slice(path, 0, i)) with input as {"ergo/names": names}
} else := s if {
	s := _walk_list_state(subj, path) with input as {"ergo/names": names}
}

_open_before_field(subj, prefix) if _read_before_field(_resolved(subj, prefix))

_open_before_field(subj, prefix) if _walks_before_field(subj, prefix)

_unread_at(subj, item, names) := {"unread_at": {"at": at}} if at := _unread_pointer(subj, item.path) with input as {"ergo/names": names}

else := {}

_unread_pointer(subj, path) := _pointer(_start_at(path), start, _leading_keys(subj, path)) if start := _start_of(subj, path)

_for_empty_ok(item) if "pick" in object.keys(item)

else := item.if_any == true

_for_picked(item, w, _) := w if not "pick" in object.keys(item)

_for_picked(item, w, _) := w if {
	"pick" in object.keys(item)
	w.walked == set()
}

_for_picked(item, w, names) := _for_pick_sorted(item, object.union(w, {"items": kept}), w.items, names) if {
	"pick" in object.keys(item)
	w.walked != set()
	judged := [[e, _for_whose(item, e, names)] | some e in w.items]
	whose_fails := [{"path": j[0].i, "item": j[0].i, "cause": j[1].undecided[0], "value": _walk_value(j[0].v, j[0], w), "at": _walk_at(w, j[0])} | some j in judged; j[1].undecided != []]
	kept := [j[0] | some j in judged; j[1].undecided == []; j[1].kept]
	_for_no_fails(w, whose_fails)
}

_for_picked(item, w, names) := object.union(w, {"items": [], "fails": array.concat(w.fails, whose_fails), "input": _for_list_input(item, w)}) if {
	"pick" in object.keys(item)
	w.walked != set()
	whose_fails := [object.union({"path": e.i, "item": e.i, "rest": _for_rest(e), "cause": wh.undecided[0], "value": _walk_value(e.v, e, w), "at": _walk_at(w, e), "pick_of": [e, wh]}, _for_raw(e)) | some e in w.items; wh := _for_whose(item, e, names); wh.undecided != []]
	not _for_no_fails(w, whose_fails)
}

_for_no_fails(w, whose_fails) if {
	w.fails == []
	whose_fails == []
}

_for_pick_sorted(item, w, read, names) := object.union(w, {"items": [], "fails": bad, "input": _for_list_input(item, object.union(w, {"items": read}))}) if {
	bad := _for_unsortable(item, w, names)
	bad != []
} else := object.union(w, {"items": read, "unread": "absent"}) if {
	not _for_pick_index(item, w.items, names)
} else := object.union(w, {"items": [], "fails": tied, "input": _for_list_input(item, object.union(w, {"items": read}))}) if {
	tied := _for_tied(item, w, names)
	count(tied) > 1
} else := object.union(w, {"items": [e], "input": [_path_name(e.i), _walk_value(e.v, e, w), [_walk_at(w, e)]]}) if {
	e := w.items[_for_pick_index(item, w.items, names)]
}

_for_pick_failure(w) := w.unread if "unread" in object.keys(w)

else := _walk_worst(fails) if {
	fails := array.concat(w.fails, _walk_stop(w))
	fails != []
}

_for_list_input(item, w) := [_walk_name(item.path, w.walked), [], [], s] if {
	s := _ref_step_state(item.path)
} else := [_walk_name(item.path, w.walked), [], [], _walk_stop_state(_walk_stopped_at(w.trail).v)] if w.walked == set()

else := [_walk_name(item.path, w.walked), [_walk_value(e.v, e, w) | some e in w.items], _walk_locations(w)]

_for_sort_key(item, x, names) := _for_sortable_exact(_for_sortable(v, object.get(item.pick, "alphabetically", false)), [json.marshal(v) | is_number(v)]) if {
	"by" in object.keys(item.pick)
	e := _focus_entry(x)
	is_object(e.iv)
	v := _resolved(e.iv, item.pick.by) with input as {"ergo/names": names}
}

_for_sortable_exact(k, []) := k

_for_sortable_exact(k, [t]) := [k[0], json.unmarshal(t)]

_for_sortable(v, false) := ["number", v] if is_number(v)

_for_sortable(v, false) := ["time", _time_ns(v)] if _rfc3339_shaped(v)

_for_sortable(v, false) := ["date", v] if _date_shaped(v)

_for_sortable(v, true) := ["text", v] if is_string(v)

_for_kept_kind(kinds) := [k | some k in ["number", "time", "date", "text"]; k in kinds][0]

_for_unsortable(item, _, _) := [] if not "by" in object.keys(item.pick)

_for_unsortable(item, w, names) := array.concat(unread, mixed) if {
	"by" in object.keys(item.pick)
	items := w.items
	unread := [object.union({"path": e.i, "item": e.i, "cause": _for_sort_state(item, e, names), "value": _for_sort_shown(item, e, names), "raw": _focus_entry(e).iv, "at": _for_sort_at(item, w, e, names), "sorted": _for_sorted(item, w, e, _for_sort_state(item, e, names))}, _m_sort_why(item, _focus_entry(e), names)) | some e in items; not _for_sort_key(item, e, names)]
	kinds := {_for_sort_key(item, e, names)[0] | some e in items}
	mixed := [{"path": e.i, "item": e.i, "cause": "unusable", "value": _for_sort_shown(item, e, names), "at": _for_sort_at(item, w, e, names), "sorted": _for_sorted(item, w, e, "unusable"), "why": [_m_leaf(_focus_entry(e).i, _m_isnt(_input_name(item.pick.by), _for_sort_shown(item, e, names), _m_kind_word[_for_kept_kind(kinds)]))]} |
		count(kinds) > 1
		some e in items
		_for_sort_key(item, e, names)[0] != _for_kept_kind(kinds)
	]
}

_m_sort_why(item, e, names) := {"why": array.concat(array.slice(ps, 0, n), [_m_leaf(e.i, concat("; ", array.slice(ps, n, count(ps))))]), "why_roots": [[f, ps[i]] | some i, f in fs]} if {
	is_object(e.iv)
	_key_base_flaws(e.iv, item.pick.by, "object") != [] with input as {"ergo/names": names}
	fs := [f | some seg in item.pick.by; f := _ref_step_flaw(seg)] with input as {"ergo/names": names}
	n := count(fs)
	ps := split(_m_sort_text(item, e, "absent"), "; ") with input as {"ergo/names": names}
	count(ps) > n
} else := {"why": [m], "why_roots": [[state, m]]} if {
	is_object(e.iv)
	state := _for_sort_state(item, e, names)
	m := _m_sort_text(item, e, state) with input as {"ergo/names": names}
	startswith(m, "$")
} else := {"why": [_m_leaf(e.i, m)]} if {
	is_object(e.iv)
	state := _for_sort_state(item, e, names)
	m := _m_sort_text(item, e, state) with input as {"ergo/names": names}
} else := {}

_m_kind_word := {"number": "a number", "time": "a time", "date": "a date", "text": "text"}

_m_sort_kind(true) := "text"

_m_sort_kind(false) := "a number, a time or a date"

_m_sort_text(item, e, state) := _message({"op": "present", "path": item.pick.by}, e.iv, state) if state in _no_value_states

else := m if {
	ms := _m_key_faults(e.iv, {"op": "present", "path": item.pick.by})
	ms != []
	m := concat(", and ", ms)
} else := m if {
	ms := [c.text | some c in _m_blocked(e.iv, {"op": "present", "path": item.pick.by})]
	ms != []
	m := concat(", and ", ms)
} else := _m_isnt(_input_name(item.pick.by), v, _m_sort_kind(object.get(item.pick, "alphabetically", false))) if {
	v := _resolved(e.iv, item.pick.by)
	v != _absent
}

_for_sort_state(item, x, names) := s if {
	e := _focus_entry(x)
	is_object(e.iv)
	s := _worst_of({_walk_read_state(e.iv, item.pick.by)} | _key_base_causes(e.iv, item.pick.by, "object")) with input as {"ergo/names": names}
	s != "value"
} else := "unusable" if is_object(_focus_entry(x).iv)

else := "not_an_object"

_for_sort_at(item, w, x, names) := _item_read_at(w, _focus_entry(x), item.pick.by) if is_object(_focus_entry(x).iv) with input as {"ergo/names": names}

else := _item_at(w, _focus_entry(x))

_for_sort_shown(item, x, names) := _walk_shown(v) if {
	e := _focus_entry(x)
	is_object(e.iv)
	v := _resolved(e.iv, item.pick.by) with input as {"ergo/names": names}
}

else := null

_for_order(item, items, names) := [pair[2] | some pair in sort([[k, _tie_rank(keys, i), i] | some i, k in keys])] if {
	"by" in object.keys(item.pick)
	keys := [_for_sort_key(item, e, names)[1] | some e in items]
}

_tie_rank(keys, i) := count([j | some j, k in keys; k == keys[i]; is_number(k); _text_order(json.marshal(k), json.marshal(keys[i])) < 0])

_for_order(item, items, _) := numbers.range(0, count(items) - 1) if not "by" in object.keys(item.pick)

_for_pick_index(item, items, names) := order[_for_pick_slot(item.pick, count(order))] if {
	order := _for_order(item, items, names)
	count(items) > 0
}

_for_pick_slot(pick, n) := pick.at - 1 if {
	not pick.from_last
	pick.at <= n
}

_for_pick_slot(pick, n) := n - pick.at if {
	pick.from_last
	pick.at <= n
}

_for_sorted(item, w, e, outcome) := {"name": _for_sorted_name(_input_name(array.concat(e.i, item.pick.by)), e.i[0]), "value": _walk_value(e.v, e, w), "at": _walk_at(w, e), "outcome": outcome}

_for_sorted_name(name, start) := substring(name, 1, -1) if {
	is_string(start)
	startswith(start, "$")
	not startswith(start, "$$")
} else := name

_for_tied(item, _, _) := [] if not "by" in object.keys(item.pick)

_for_tied(item, w, names) := [{"path": e.i, "item": e.i, "cause": "ambiguous", "value": _for_sort_shown(item, e, names), "at": _for_sort_at(item, w, e, names), "sorted": _for_sorted(item, w, e, "usable")} |
	some e in w.items
	k := _for_sort_key(item, e, names)[1]
	k == key
	_same_texts(json.marshal(k), json.marshal(key))
] if {
	"by" in object.keys(item.pick)
	key := _for_sort_key(item, w.items[_for_pick_index(item, w.items, names)], names)[1]
}

_for_pre(check, subj, names) := _for_walk(check.items[1], subj, names) if {
	count(check.items) == 2
	not _for_from_first(check)
	not _for_pick_reads_first(check)
} else := w if {
	count(check.items) == 2
	not _for_from_first(check)
	_for_pick_reads_first(check)
	w := _for_plain_walk(check, subj, names)
	w.walked == set()
} else := null

_for_plain_walk(check, subj, names) := _for_walk(object.union(object.remove(check.items[1], ["pick", "whose"]), {"if_any": true}), subj, names)

_for_pick_reads_first(check) if {
	"pick" in object.keys(check.items[1])
	_for_whose_reads(check.items[1].whose, check.items[0].as)
}

_for_pick_reads_first(check) if _for_sorts_by_first(check)

_for_sorts_by_first(check) if _reads_name(object.get(check.items[1], ["pick", "by"], []), check.items[0].as)

_for_from_first(check) if check.items[1].path[0] == concat("", ["$", check.items[0].as])

_for_from_first(check) if {
	some step in check.items[1].path
	_name_step(step)
	step.named_by == check.items[0].as
}

_for_judge_outer(check, subj, names, item, e, pre, w) := {"passed": res.passed, "kept": wh.kept, "failure": _for_why(true, item, e, names, wh, _for_failure(e, wh.undecided, wh.kept, res, w)), "lines": res.lines} if {
	wh := _for_whose(item, e, names)
	res := _for_outer_next(check, subj, _bound(names, item.as, e.v, _walk_at(w, e)), wh.undecided, wh.kept, pre)
}

_for_judge_inner(check, subj, names, item, e, w) := {"passed": res.passed, "kept": wh.kept, "failure": _for_why(false, item, e, names, wh, _for_failure(e, wh.undecided, wh.kept, res, w)), "lines": res.lines} if {
	wh := _for_whose(item, e, names)
	res := _for_inner_next(check, subj, _bound(names, item.as, e.v, _walk_at(w, e)), wh.undecided, wh.kept)
}

_for_copies_merged(item, _, _, judged) := judged if object.get(item, "distinct", false) != true

_for_copies_merged(item, names, w, judged) := [_for_copied(j, i, w, copies) | some i, j in judged; not i in copies.dropped] if {
	object.get(item, "distinct", false) == true
	copies := _for_copies(item, names, w)
}

_for_copied(j, i, w, copies) := object.union(j, {"failure": _copied_failure(j.failure, [_walk_at(w, w.items[k]) | some k in copies.groups[i]])}) if {
	j.failure != null
	i in object.keys(copies.groups)
} else := j

_copied_failure(f, ats) := object.union(f, {"ats": ats})

_copied_inputs(xs, c) := [object.union(x, {"locations": _copied_locations(x.locations, c)}) | some x in xs]

_copied_locations(ls, c) := [m | some l in ls; some m in _copied_location(l, c)]

_copied_location(l, c) := [concat("", [a, substring(l, count(c.from), -1)]) | some a in c.to] if _under_location(l, c.from)

else := [l]

_under_location(l, at) if l == at

_under_location(l, at) if startswith(l, concat("", [at, "/"]))

_for_whose(item, e, names) := {"undecided": _for_undecided(undecided, kept, e), "kept": kept} if {
	causes := [_for_focus_cause(c, e) | some c in item.whose] with input as {"ergo/names": names}
	undecided := [x | some i, x in causes; _for_cause_undecided(x, item.whose[i]); not _for_guarded_out(item.whose, causes)] with input as {"ergo/names": names}
	kept := count([c | some c in causes; c == "value"]) == 0
}

_for_cause_undecided(x, _) if not x in _not_failing_causes

_for_cause_undecided("value", c) if "value" in _walked_root_states(c)

_for_guarded_out(whose, causes) if {
	some i, c in whose
	c.op == "present"
	causes[i] == "value"
	not _for_cause_undecided("value", c)
}

_for_focus_cause(c, e) := "unusable" if {
	_node_param_broken(c)
} else := _focus_cause(c, e)

_for_undecided(undecided, true, e) := _for_worst_first(array.concat(undecided, _for_mark_cause(e)))

_for_undecided(undecided, false, _) := _for_worst_first(undecided)

_for_worst_first(causes) := array.concat([c | some p in _cause_precedence; some c in causes; c == p], [c | some c in causes; not c in _cause_precedence])

_for_mark_cause(e) := ["not_an_object"] if {
	_walk_marked(e.v)
	not is_object(e.iv)
}

_for_mark_cause(e) := ["absent"] if {
	e.v == _absent
	is_object(e.iv)
}

_for_mark_cause(e) := ["unusable"] if {
	e.v == _unusable_mark
	is_object(e.iv)
}

_for_mark_cause(e) := [] if not _walk_marked(e.v)

_for_outer_next(_, _, _, undecided, _, _) := {"passed": false, "cause": undecided[0], "lines": []} if undecided != []

_for_outer_next(_, _, _, [], false, _) := {"passed": false, "cause": "value", "lines": []}

_for_outer_next(check, subj, bound, [], true, null) := _for_inner(check, subj, bound, _for_walk(check.items[1], subj, bound)) if count(check.items) == 2

_for_outer_next(check, subj, bound, [], true, pre) := _for_inner(check, subj, bound, pre) if pre != null

_for_outer_next(check, subj, bound, [], true, _) := _for_lines(check, subj, bound) if count(check.items) == 1

_for_inner_next(_, _, _, undecided, _) := {"passed": false, "cause": undecided[0], "lines": []} if undecided != []

_for_inner_next(_, _, _, [], false) := {"passed": false, "cause": "value", "lines": []}

_for_inner_next(check, subj, bound, [], true) := _for_lines(check, subj, bound)

_for_failure(_, [], false, _, _) := null

_for_failure(e, undecided, _, res, w) := object.union({"path": e.i, "item": e.i, "rest": _for_rest(e), "cause": res.cause, "value": _walk_value(e.v, e, at), "lines": res.lines, "inner": object.get(res, "unchecked", []), "at": at, "lv": _item_levels(w, e)}, _for_raw(e)) if {
	undecided != []
	at := _walk_at(w, e)
}

_for_failure(e, [], true, res, w) := {"path": e.i, "item": e.i, "rest": _for_rest(e), "cause": res.cause, "value": _walk_value(e.v, e, at), "lines": res.lines, "inner": object.get(res, "unchecked", []), "at": at, "lv": _item_levels(w, e), "nothing_picked": object.get(res, "nothing_picked", false)} if {
	not res.passed
	at := _walk_at(w, e)
}

_for_failure(_, [], true, res, _) := null if res.passed

_for_raw(e) := {"raw": e.iv} if {
	_walk_marked(e.v)
	not is_object(e.iv)
} else := {}

_for_inner(check, subj, names, w) := _for_inner_freed(check, subj, names, _for_inner_raw(check, subj, names, w))

_for_inner_freed(check, subj, names, res) := object.union(res, {"cause": _worst_or_value({res.cause} | {l.cause | some l in lines}), "lines": array.concat(res.lines, lines)}) if {
	not res.passed
	ran := {l.assertion | some l in res.lines}
	lines := [l | some l in _for_lines(_for_without(check, check.items[1].as), subj, names).lines; not l.assertion in ran]
	lines != []
} else := res

_for_inner_raw(check, subj, names, w) := {"passed": false, "cause": "not_an_object", "lines": []} if {
	check.items[1].path[0] == concat("", ["$", check.items[0].as])
	count(check.items[1].path) > 1
	not is_object(names[check.items[0].as])
	not _for_alias_list(check.items[1], names[check.items[0].as])
} else := {"passed": false, "cause": w.unread, "lines": [], "unchecked": [], "nothing_picked": true} if {
	"unread" in object.keys(w)
	"pick" in object.keys(check.items[1])
	not _for_from_first(check)
	w.walked != set()
} else := {"passed": false, "cause": w.unread, "lines": [], "unchecked": u} if {
	"unread" in object.keys(w)
	u := [object.union(f, _m_unread_names(check.items[1].path, subj, f)) | some f in _for_unwalked(check, w)] with input as {"ergo/names": names}
} else := res if {
	item := check.items[1]
	judged := _for_copies_merged(item, names, w, [_for_judge_inner(check, subj, names, item, e, w) | some e in w.items])
	fails := array.concat(array.concat([_for_pick_why(check, names, object.union(f, {"lines": []})) | some f in w.fails], [object.union(f, {"lines": []}) | some f in _walk_stop(w)]), [j.failure | some j in judged; j.failure != null])
	cause := _for_verdict(item, w, judged, fails)
	res := _for_inner_result(check, subj, names, judged, fails, cause)
}

_for_inner_result(check, subj, names, judged, fails, cause) := _for_lines(_for_without(check, check.items[1].as), subj, names) if {
	cause == "satisfied"
	check.items[1].if_any == true
	every j in judged {
		j.kept == false
	}
} else := {"passed": cause == "satisfied", "cause": cause, "lines": _for_merge_lines(check, cause, fails), "unchecked": [f | some f in fails; f.lines == []]}

_for_without(check, name) := object.union(check, {
	"checks": [c | some c in check.checks; not _reads_name(c, name)],
	"assertions": [check.assertions[i] | some i, c in check.checks; not _reads_name(c, name)],
})

_for_lines(check, subj, names) := {"passed": count(lines) == 0, "cause": _all_of_cause(lines), "lines": lines} if {
	lines := [object.union({"assertion": check.assertions[i], "cause": cause, "inputs": _for_line_inputs(check, c, o.read), "msg": [_m_aliased(x) | some x in m]}, object.remove(o, ["read"])) |
		some i, c in check.checks
		cause := _for_cause(c, subj) with input as {"ergo/names": names}
		cause != "satisfied"
		read := _for_read(c, subj) with input as {"ergo/names": names}
		m := _m_line(c, subj, cause) with input as {"ergo/names": names}
		o := _m_own_msg(check, c, m, [read, subj, cause]) with input as {"ergo/names": names}
	]
}

_for_cause(c, subj) := e.cause if {
	_derived_once(c)
	e := _derived_eval(c, subj)
} else := _assertion_cause(c, subj, "unusable") if {
	not _walks(c)
	_node_param_broken(c)
} else := _assertion_cause(c, subj, "")

_for_read(c, subj) := _with_key_fields(subj, c, e.inputs) if {
	_derived_once(c)
	e := _derived_eval(c, subj)
} else := _with_key_fields(subj, c, _assertion_inputs(subj, c))

_for_merge_lines(_, "satisfied", _) := []

_for_merge_lines(check, cause, fails) := [object.union({"assertion": a, "cause": _walk_worst([{"cause": c} | some c in causes])}, _for_line_items(check, i, a, fails)) |
	some i, a in check.assertions
	causes := [l.cause | some f in fails; some l in f.lines; l.assertion == a]
	count(causes) > 0
] if cause != "satisfied"

_for_line_inputs(check, c, inputs) := array.concat([r | some i in inputs; r := _for_renamed(check, i); r.name != i.name], [i | some i in inputs; _for_renamed(check, i).name == i.name]) if _walks(c)

_for_line_inputs(check, c, inputs) := [_for_renamed(check, i) | some i in inputs] if not _walks(c)

_for_renamed(check, i) := object.union(i, {"name": _for_input_name(i.name, {item.as | some item in check.items})})

_for_input_name(name, aliases) := concat("", [parts[0], alias, rest]) if {
	parts := split(name, "\u0002")
	count(parts) == 2
	regex.match(`^(?:item [0-9]+ of )?$`, parts[0])
	some alias in aliases
	startswith(parts[1], alias)
	rest := substring(parts[1], count(alias), -1)
	_alias_rest(rest)
} else := name

_alias_rest("")

_alias_rest(rest) if regex.match(`^[.\[ ]`, rest)

_for_line_items(check, i, a, fails) := {"items": [{"item": _for_item_name(check, f.path), "cause": l.cause, "inputs": l.inputs, "value": f.value, "locations": _fail_locations(f), "msg": [_m_under(_m_for_item_name(check, f.path), x) | some x in l.msg], "own": _m_own_under(_m_for_item_name(check, f.path), object.get(l, "own_msg", null)), "ergo/levels": object.get(f, "lv", [])} |
	some p in sort({f.path | some f in fails; some l in f.lines; l.assertion == a})
	some f in fails
	f.path == p
	some l in f.lines
	l.assertion == a
]} if _reads_name(check.checks[i], check.items[1].as)

else := {"inputs": _for_line_first_inputs(a, fails), "msg": _for_line_first_msg(a, fails)}

_for_line_first_msg(a, fails) := ms[0] if ms := [l.msg | some f in fails; some l in f.lines; l.assertion == a]

_for_line_first_inputs(a, fails) := inputs[0] if inputs := [l.inputs | some f in fails; some l in f.lines; l.assertion == a]

_reads_name(c, name) if {
	walk(c, [at, x])
	not _under_data(at)
	not _under_literal(c, at)
	_name_read(x, name)
}

_under_data(at) if {
	some k in at
	k in _check_argument_keys
}

_name_read(x, name) if {
	is_array(x)
	count(x) > 0
	x[0] == concat("", ["$", name])
}

_name_read(x, name) if {
	is_object(x)
	x.named_by == name
}

_for_item_name(check, p) := _input_name(array.concat([substring(p[0], 1, -1)], array.slice(p, 1, count(p)))) if p[0] in {concat("", ["$", item.as]) | some item in check.items}

else := _failed_name(p, _for_dotted(check))

_m_for_item_name(check, p) := _for_item_name(check, p) if p[0] in {concat("", ["$", item.as]) | some item in check.items}

_m_for_item_name(check, p) := _m_item_name(p, _for_dotted(check)) if not p[0] in {concat("", ["$", item.as]) | some item in check.items}

_for_verdict(item, w, judged, fails) := _walk_stop(w)[0].cause if {
	w.walked == set()
	count(_walk_stop(w)) > 0
} else := _walk_verdict(item.q, item.if_any == true, judged, fails)

_for_dotted(check) := _dotted_roots([item.path | some item in check.items])

_dotted_roots(paths) := {p[0].literal |
	some p in paths
	is_array(p)
	_string_literal(p[0])
	not startswith(p[0].literal, "$")
}

default _dotted_root(_, _) := false

_dotted_root(path, roots) if path[0] in roots

_failed_name(path, roots) := _input_name(path) if not _dotted_root(path, roots)

_failed_name(path, roots) := _with_dot(_input_name(path), true) if _dotted_root(path, roots)

_failed_read_name(path, roots) := _item_read_name(path) if not _dotted_root(path, roots)

_failed_read_name(path, roots) := _with_dot(_item_read_name(path), true) if _dotted_root(path, roots)

_item_read_name(path) := _steps_name(path) if not _has_parents

_item_read_name(path) := _with_dot(_steps_name(path), _dot_kept(path)) if _has_parents

_for_failed(_, "satisfied", _) := []

_for_failed(check, cause, fails) := [_for_failed_row(check, f) |
	some p in sort({f.path | some f in fails; not object.get(f, "nothing_picked", false)})
	some f in fails
	f.path == p
	not object.get(f, "nothing_picked", false)
] if cause != "satisfied"

_for_failed_row(check, f) := object.union(object.union(_for_failed_base(check, f), _for_unchecked(check, object.get(f, "inner", []))), _for_failed_flags(f))

_for_failed_base(check, f) := {
	"path": _failed_name(f.path, _for_dotted(check)),
	"item": _failed_name(f.item, _for_dotted(check)),
	"cause": f.cause,
	"value": f.value,
	"failed_assertions": f.lines,
	"locations": _fail_locations(f),
	"said": _m_for_item_name(check, f.item),
	"bare": _m_rest_named(_m_for_item_name(check, f.item), f),
}

_for_failed_flags(f) := object.union(object.union(object.union(object.union({"msg": f.why | "why" in object.keys(f)}, {"raw": f.raw | "raw" in object.keys(f)}), {"hoisted": true | object.get(f, "hoisted", false) == true}), {"whose_of": f.whose_of | "whose_of" in object.keys(f)}), object.union(object.union(_fail_levels(f), {"ergo/sorted": f.sorted | "sorted" in object.keys(f)}), object.union({"wants": f.msg | object.get(f, "msg", "") == "an object"}, {"ergo/why_roots": f.why_roots | "why_roots" in object.keys(f)})))

_fail_levels(f) := {"ergo/levels": f.lv} if {
	"lv" in object.keys(f)
	f.lv != []
} else := {}

_for_unchecked(_, []) := {}

_for_unchecked(check, inner) := {"failed_items": [_for_unchecked_item(check, f) |
	some p in sort({f.path | some f in inner})
	some f in inner
	f.path == p
]} if inner != []

_for_unchecked_item(check, f) := object.union({"path": _for_item_name(check, f.path), "item": _for_item_name(check, f.item), "cause": f.cause, "value": f.value, "locations": _fail_locations(f), "msg": _m_rest_named(_m_for_item_name(check, f.path), f), "text": _m_inner_text(check, f), "free": _m_inner_free(f)}, object.union({"ergo/sorted": f.sorted | "sorted" in object.keys(f)}, {"wants": f.msg | object.get(f, "msg", "") == "an object"}))

_for_inputs(check, subj, names, item, w) := _merged_inputs([_for_input_of(t) | some t in ((_for_input_pairs(check, subj, names, item, w) | _for_listed_pairs(check, subj)) | _for_whose_pairs(check, subj))])

_for_pair(subj, path) := [n, v, l] if {
	n := _input_name(path)
	v := _value_at(subj, path)
	v != null
	l := _locations_of(subj, path)
} else := [_input_name(path), null, _locations_of(subj, path), _outcome_word(_input_state(subj, path))]

_for_tuple(i) := [i.name, i.value, i.locations] if i.value != null

else := [i.name, i.value, i.locations, o] if o := i["ergo/outcome"]

else := [i.name, i.value, i.locations]

_for_input_of(t) := {"name": t[0], "value": t[1], "locations": t[2]} if count(t) == 3

else := {"name": t[0], "value": t[1], "locations": t[2], "ergo/outcome": t[3]}

_for_whose_pairs(check, subj) := {[x[1].name, x[1].value, x[1].locations] |
	some item in check.items
	some x in _listed_reads(subj, object.get(item, "whose", []))
	x[1].value != []
} | {_for_tuple(i) |
	some item in check.items
	some i in _input_ref_inputs(object.get(item, "whose", []))
}

_for_listed_pairs(check, subj) := {[r.name, r.value, r.locations] |
	some c in check.checks
	not _walks(c)
	some p in _leaf_paths(c)
	_for_listed(subj, c, p)
	r := _rwalk(subj, p)
}

_for_listed(subj, c, p) if {
	_for_listed_right(c, p)
	not _named(p)
	_rwalks(subj, p)
}

_for_listed(subj, c, p) if {
	_for_listed_right(c, p)
	_list_start(p, subj)
	_rwalks(subj, p)
}

_for_listed(subj, c, p) if {
	_for_listed_right(c, p)
	is_string(p[0])
	_parent_name(p[0])
	_rwalks(subj, p)
}

_for_listed(subj, c, p) if {
	_for_listed_right(c, p)
	_part_start(p)
	_rwalks(subj, p)
}

_for_listed_right(c, p) if {
	_list_cmp(c)
	not _one_right(c)
	p == c.right
}

_for_input_pairs(check, subj, names, item, w) := (((((((((({object.get(w, "input", _for_list_input(item, w))} | _for_inner_pairs(check, subj, names, item, w)) | {_for_pair(subj, shown) |
	some c in check.checks
	not _walks(c)
	some p in _for_read_paths(c)
	not _for_listed(subj, c, p)
	shown := _before_names(p)
}) | {_for_pair(subj, shown) |
	some c in check.checks
	not _walks(c)
	some p in _for_read_paths(c)
	_starts_at_name(p)
	not p[0] in {concat("", ["$", item.as]) | some item in check.items}
	not _for_listed(subj, c, p)
	shown := _before_later_names(p)
}) | {_for_tuple(i) |
	some c in check.checks
	some side in _derived_sides(c)
	not _tally_named(check, side)
	some i in _side_inputs(subj, side)
}) | {_for_tuple(i) |
	some c in check.checks
	some side in _derived_sides(c)
	_tally_named(check, side)
	some part in _tally_parts(side)
	some i in _tally_kept_inputs(check, subj, part)
}) | {_for_tuple(i) |
	some c in check.checks
	_walks(c)
	not _for_alias_path(check, c.path)
	some i in _walk_read_row(c, subj).inputs
	not i in _named_inputs(subj, [p | some p in _walk_condition_paths(c); _for_alias_path(check, p)])
}) | {_for_tuple(i) |
	some c in check.checks
	_walks(c)
	_for_alias_path(check, c.path)
	some i in array.concat(_conds_named_inputs_but(subj, array.concat([c.check], c.whose), {p | some p in _walk_condition_paths(c); _for_alias_path(check, p)}), _input_ref_inputs(array.concat([c.check], c.whose)))
}) | {_for_pair(subj, shown) |
	some c in check.checks
	_walks(c)
	shown := _before_alias_name(check, subj, c.path)
}) | {_for_tuple(i) |
	some c in check.checks
	_walks(c)
	some i in _named_inputs(subj, [shown | some p in _walk_condition_paths(c); shown := _before_alias_name(check, subj, p)])
}) | {_for_pair(subj, [f]) |
	some f in _for_key_fields(check)
}) | {_for_tuple(i) |
	some c in check.checks
	c.op in _right_ref_ops
	some i in _ref_inputs(object.remove(c, ["path"]))
}

_for_read_paths(c) := array.concat(
	array.concat(_leaf_paths(c), [piece |
		some f in _compare_side_list
		_side_form(object.get(c, f, null)) == "join"
		some piece in c[f].join
		is_array(piece)
	]),
	[piece |
		not _params_not_an_object
		some f in _compare_side_list
		_side_form(object.get(c, f, null)) == "add"
		some piece in c[f].add
		is_array(piece)
	],
)

_for_alias_path(check, p) if p[0] in {concat("", ["$", item.as]) | some item in check.items}

_for_alias_path(_, p) if _has_name_step(p)

_before_alias_name(check, subj, p) := shown if {
	_has_name_step(p)
	_starts_at_name(p)
	not p[0] in {concat("", ["$", item.as]) | some item in check.items}
	shown := _before_later_names(p)
	not _through_list(subj, shown)
}

_before_alias_name(check, subj, p) := shown if {
	_has_name_step(p)
	not _starts_at_name(p)
	not p[0] in {concat("", ["$", item.as]) | some item in check.items}
	shown := _before_names(p)
	not _through_list(subj, shown)
}

_through_list(subj, path) if {
	count(path) > 1
	some i in numbers.range(1, count(path) - 1)
	is_array(_value_at(subj, array.slice(path, 0, i)))
}

_for_key_fields(check) := ({_fk(seg) |
	some item in check.items
	some seg in item.path
	_field_step(seg)
} | {f | some c in check.checks; some f in _key_fields(c)}) | {_fk(seg) |
	some c in check.checks
	contains(json.marshal(c), "\\u0003")
	walk(c, [_, seg])
	_subject_keyed_step(seg)
}

_subject_keyed_step(seg) if {
	is_object(seg)
	is_string(object.get(seg, "named_by_field", null))
	startswith(seg.named_by_field, _subject_key)
}

_for_inner_pairs(check, _, _, _, _) := set() if count(check.items) == 1

_for_inner_pairs(check, subj, names, item, w) := {_for_inner_stopped(check, _for_inner_read([_for_list_name(check, check.items[1].path, walked), values, locations], inner))} if {
	count(check.items) == 2
	_for_from_first(check)
	dropped := _for_dropped(item, names, w)
	inner := [_for_walk(check.items[1], subj, _bound(names, item.as, e.v, _walk_at(w, e))) |
		some i, e in w.items
		not i in dropped
		wh := _for_whose(item, e, names)
		wh.undecided == []
		wh.kept
	]
	walked := {i | some iw in inner; some i in iw.walked}
	values := [_walk_value(e2.v, e2, iw) | some iw in inner; some e2 in iw.items]
	locations := [_walk_at(iw, e2) | some iw in inner; some e2 in iw.items]
}

_for_inner_pairs(check, subj, names, item, w) := {object.get(iw, "input", _for_inner_list_input(check, iw)) | some iw in inner} if {
	count(check.items) == 2
	not _for_from_first(check)
	_for_pick_reads_first(check)
	w.items != []
	dropped := _for_dropped(item, names, w)
	inner := [_for_walk(check.items[1], subj, _bound(names, item.as, e.v, _walk_at(w, e))) | some i, e in w.items; not i in dropped]
}

_for_inner_read(t, inner) := array.concat(t, [_worst_of({s | some s in stops})]) if {
	t[1] == []
	stops := [s | some iw in inner; s := _for_inner_end_stop(iw)]
	count(stops) == count(inner)
	stops != []
} else := t

_for_inner_end_stop(iw) := _stopped_list_outcome(iw.items, fails) if {
	object.get(iw, "members", false) == true
	fails := array.concat(iw.fails, _walk_stop(iw))
	every f in fails {
		object.get(f, "msg", "") == "an object"
	}
}

_for_inner_stopped(check, t) := [t[0], [], [], s] if {
	s := _ref_step_state(check.items[1].path)
} else := t

_for_inner_list_input(check, iw) := [_for_list_name(check, check.items[1].path, iw.walked), [], [], s] if {
	s := _ref_step_state(check.items[1].path)
} else := [_for_list_name(check, check.items[1].path, iw.walked), [], [], _walk_stop_state(_walk_stopped_at(iw.trail).v)] if iw.walked == set()

else := [_for_list_name(check, check.items[1].path, iw.walked), [_walk_value(e.v, e, iw) | some e in iw.items], _walk_locations(iw)]

_for_dropped(item, _, _) := set() if object.get(item, "distinct", false) != true

_for_dropped(item, names, w) := _for_copies(item, names, w).dropped if object.get(item, "distinct", false) == true

_for_copies(item, names, w) := _copies_of([[keys[i], i] | some i, e in w.items; wh := _for_whose(item, e, names); wh.kept; wh.undecided == []; not _walk_marked(e.v)]) if {
	vs := [e.v | some e in w.items]
	keys := _exact_keys(vs, json.marshal(vs))
}

_for_inner_pairs(check, subj, names, _, w) := {object.get(pw, "input", _for_inner_list_input(check, pw))} if {
	count(check.items) == 2
	not _for_from_first(check)
	_for_pick_reads_first(check)
	w.items == []
	pw := _for_plain_walk(check, subj, names)
}

_for_inner_pairs(check, subj, names, _, _) := {object.get(iw, "input", _for_inner_list_input(check, iw))} if {
	count(check.items) == 2
	not _for_from_first(check)
	not _for_pick_reads_first(check)
	iw := _for_walk(check.items[1], subj, names)
}

_tally_named(check, side) if {
	some p in _side_paths(side)
	_for_alias_path(check, p)
}

_tally_named(check, side) if {
	some t in _tally_parts(side)
	some c in t.whose
	some p in _condition_paths(c)
	_for_alias_path(check, p)
}

_tally_named(_, side) if {
	some t in _tally_parts(side)
	_tally_field_aliased(t)
}

_tally_field_aliased(t) if t.kept.path == t[_basic_form(t)]

_tally_shown_list(t, part) := t.listed if _tally_field_aliased(part)

else := t

_tally_kept_inputs(check, subj, part) := _basic_inputs(subj, part) if not _tally_named(check, part)

_tally_kept_inputs(check, subj, part) := array.concat(
	array.concat(
		[_tally_list_input(_tally_shown_list(_tally(subj, part), part)) | not _for_alias_path(check, part[_basic_form(part)])],
		[{"name": _input_name(shown), "value": _value_at(subj, shown), "locations": _locations_of(subj, shown)} | shown := _before_alias_name(check, subj, part[_basic_form(part)])],
	),
	_merged_inputs(array.concat(
		array.concat(
			_conds_named_inputs_but(subj, part.whose, {p | some c in part.whose; some p in _condition_paths(c); _for_alias_path(check, p)}),
			_named_inputs(subj, [shown | some c in part.whose; some p in _condition_paths(c); shown := _before_alias_name(check, subj, p)]),
		),
		_input_ref_inputs(part.whose),
	)),
) if _tally_named(check, part)

_tally_parts(side) := [side] if _basic_form(side) in _tally_forms

_tally_parts(side) := [o | some o in side.add; _basic_form(o) in _tally_forms] if _side_form(side) == "add"

_for_list_name(check, path, walked) := substring(_walk_name(path, walked), 1, -1) if path[0] in {concat("", ["$", item.as]) | some item in check.items}

_for_list_name(check, path, walked) := _walk_name(path, walked) if not path[0] in {concat("", ["$", item.as]) | some item in check.items}

_starts_at_name(p) if {
	_off_subject(p)
	not _builtin(p)
}

_before_names(p) := p if {
	not _starts_at_name(p)
	not _has_name_step(p)
} else := array.slice(p, 0, i) if {
	not _starts_at_name(p)
	i := min([j | some j, step in p; _name_step(step)])
	i > 0
}

_before_later_names(p) := array.slice(p, 0, min(array.concat([count(p)], [j | some j, step in p; j > 0; _name_step(step)])))

_has_name_step(p) if {
	is_array(p)
	some step in p
	_name_step(step)
}

_size(x) := count(x) if type_name(x) in {"array", "object", "set", "string"}

_from_path(req) := array.slice(_from_of(req), 0, count(_from_of(req)) - 1) if _has_step(req)

_from_path(req) := _from_of(req) if not _has_step(req)

default _has_step(_) := false

_has_step(req) if _each_step(req)

_each_step(req) := req["ergo/fixed"].each_step[0] if _has_fixed(req)

_each_step(req) := _each_step_of(req) if not _has_fixed(req)

_has_fixed(req) if is_set(req["ergo/fixed"].mark)

_with_fixed(req) := object.union(req, {"ergo/fixed": {
	"mark": set(),
	"each_step": [step | step := _each_step_of(req)],
	"has_parts": _has_parts_of(req),
	"names_subject": _names_subject_of(req),
	"tagging": _tagging_of(req),
	"scoped": _scoped_of(req),
}}) if is_object(req)

_each_step_of(req) := step if {
	f := _from_of(req)
	is_array(f)
	count(f) > 0
	step := f[count(f) - 1]
	is_object(step)
	not _is_ref(step)
}

default _stepped(_) := false

_stepped(req) if {
	f := _from_of(req)
	is_array(f)
	some seg in f
	is_object(seg)
	not _is_ref(seg)
}

default _from_well_formed(_) := false

_from_well_formed(req) if {
	is_object(req)
	is_array(_from_of(req))
	not _stepped(req)
}

_from_well_formed(req) if {
	_each_step(req)
	every seg in _from_path(req) {
		_plain_step(seg)
	}
}

_plain_step(seg) if not is_object(seg)

_plain_step(seg) if _is_ref(seg)

_valid_name(n) if {
	is_string(n)
	n != ""
	not startswith(n, "$")
	not n in _reserved_names
}

_listed_keys(step) := v if {
	_is_ref(step.keys)
	v := _ref_read(step.keys.ref)
	is_array(v)
}

_target(doc, req) := object.get(doc, _from_keys(req), null) if is_object(doc)

_target(doc, req) := object.get({"v": doc}, array.concat(["v"], _from_keys(req)), null) if _array_read(doc, req)

_target_read(doc, req) := object.get(doc, _from_keys(req), _absent) if is_object(doc)

_target_read(doc, req) := doc if {
	not _is_collection(doc)
	_from_keys(req) == []
}

_target_read(doc, req) := object.get({"v": doc}, array.concat(["v"], _from_keys(req)), _absent) if _array_read(doc, req)

_target_read(doc, req) := _absent if {
	not is_object(doc)
	count(_from_keys(req)) > 0
	not _array_read(doc, req)
}

default _array_read(_, _) := false

_array_read(doc, req) if {
	is_array(doc)
	not _keys_step(req)
	_from_keys(req) == []
}

_array_read(doc, req) if {
	is_array(doc)
	_index_step(_from_keys(req)[0])
}

_target_cause(doc, req) := c if {
	_from_well_formed(req)
	not _from_unreadable(req)
	not _keys_step(req)
	not _every_from(req)
	c := _target_state(doc, req)
	c != "value"
}

_target_cause(doc, req) := c if {
	_from_well_formed(req)
	not _from_unreadable(req)
	_every_from(req)
	c := _every_cause(doc, req)
}

_target_cause(doc, req) := c if {
	_from_well_formed(req)
	not _from_unreadable(req)
	_keys_step(req)
	c := _keyed_state(doc, req)
}

_keyed_state(doc, req) := "not_an_object" if {
	_target_state(doc, req) == "not_an_object"
} else := "unusable" if {
	_fl_keyed_met_at(doc, req)
} else := c if {
	c := _target_state(doc, req)
	c != "value"
} else := "unusable" if is_array(_target_read(doc, req))

default _walkable(_) := false

_walkable(doc) if is_object(doc)

_walkable(doc) if is_array(doc)

_every_cause(doc, req) := c if {
	not _walkable(doc)
	_every_unwalked(doc)
	c := _target_state(doc, req)
	c != "value"
} else := "not_an_object" if {
	_member_from(req)
	is_array(doc)
	_fl_parent_unread(doc, req)
} else := _worst_of({f.cause | some f in w.fails} | {"unusable" | count(w.notes) > 0}) if {
	w := _fl_broken(doc, _fl_keys(req))
	count(w.fails) + count(w.notes) > 0
}

_every_unwalked(doc) if doc != null

_every_unwalked(_) if is_object(data.ergo_parent)

default _every_from(_) := false

_every_from(req) if {
	is_object(req)
	is_string(object.get(req, "subject", null))
	some m in graph.reachable({n: object.get(object.get(data.ergo_subject_sentences, "narrowing", {}), n, []) | some n, _ in data.ergo_resolved}, [req.subject])
	m in object.get(data.ergo_subject_sentences, "every", set())
}

_every_walk(doc, keys) := {"subjects": [{"subject": e.v, "at": _walk_at(w, e), "c": e.c} | some e in w.items; last], "fails": array.concat(array.concat(w.fails, _walk_stop(w)), [object.union(_every_end_fail(e), {"at": _walk_at(w, e)}) | some e in w.items; not last])} if {
	w := _walk({"c": [], "v": doc, "i": null, "iv": null, "r": [], "a": _doc_at}, keys, true)
	last := count(keys) in w.walked
}

_every_end_fail(e) := {"path": e.c, "item": e.c, "cause": _walk_stop_state(e.v), "value": _walk_value(e.v, e, null)}

_fl_walk(doc, keys) := _fm_walk(doc, _fm_path(keys)) if {
	_fm_keyed(keys)
} else := {"subjects": [{"subject": x, "at": concat("", [base, "/", format_int(i, 10)]), "i": i} | some i, x in end], "fails": [], "notes": []} if {
	end := _fl_simple_end(doc, keys)
	base := _joined(_doc_at, keys)
} else := _fl_full_walk(doc, keys)

_fl_broken(doc, keys) := {"fails": w.fails, "notes": w.notes} if {
	_fm_keyed(keys)
	w := _fm_walk(doc, _fm_path(keys))
} else := {"fails": [], "notes": []} if {
	_fl_simple_end(doc, keys)
} else := _fl_full_walk(doc, keys)

_fl_simple_end(doc, keys) := end if {
	end := _fl_value_at(doc, keys, count(keys))
	is_array(end)
	every j in numbers.range(0, count(keys) - 1) {
		is_object(_fl_value_at(doc, keys, j))
	}
	count({_fl_type(x) | some x in end; x != null}) < 2
}

_fl_full_walk(doc, keys) := r if {
	l0 := _fl_level([{"c": [], "i": [], "v": doc, "x": false}], keys, 0)
	l1 := _fl_level(l0.next, keys, 1)
	l2 := _fl_level(l1.next, keys, 2)
	l3 := _fl_level(l2.next, keys, 3)
	l4 := _fl_level(l3.next, keys, 4)
	l5 := _fl_level(l4.next, keys, 5)
	l6 := _fl_level(l5.next, keys, 6)
	l7 := _fl_level(l6.next, keys, 7)
	l8 := _fl_level(l7.next, keys, 8)
	l9 := _fl_level(l8.next, keys, 9)
	l10 := _fl_level(l9.next, keys, 10)
	r := _fl_result(doc, keys, [l0, l1, l2, l3, l4, l5, l6, l7, l8, l9, l10], l10.next)
}

_fl_result(doc, keys, levels, ends) := {"subjects": [{"subject": e.v, "at": _joined(_doc_at, e.c), "c": e.c} | some e in kept], "fails": [_fl_at(doc, f) | some f in fails], "notes": [_fl_note_at(doc, n) | some n in array.concat([n | some l in levels; some n in l.notes], _fl_type_note(kept))]} if {
	some l in levels
	l.lists
	kept := [e | some e in ends; _fl_kept_end(e)]
	fails := array.concat([f | some l in levels; some f in l.fails], [_fl_fail(e, _walk_state(e.v)) | some e in ends; not _fl_kept_end(e)])
} else := object.union(_every_walk(doc, keys), {"notes": []})

_fl_at(doc, f) := object.union(f, {"at": _pointer(_doc_at, doc, f.path)})

_fl_note_at(doc, n) := object.union(n, {"items": [_fl_at(doc, f) | some f in n.items]})

_fl_level(es, keys, i) := {"next": es, "fails": [], "lists": false, "notes": []} if i > count(keys)

_fl_level(es, keys, i) := {"next": next, "fails": array.concat(gone, bad), "lists": lists, "notes": _fl_mixed_note(es, lists)} if {
	i <= count(keys)
	lists := _fl_lists_here(es, keys, i)
	gone := [_fl_fail(e, _walk_state(e.v)) | some e in es; _fl_dropped(e, lists)]
	expanded := [x | some e in es; not _fl_dropped(e, lists); some x in _fl_expand(e, lists)]
	bad := [_fl_item_fail(x) | some x in expanded; _fl_list_item_read(x, keys, i)]
	next := [_fl_step(x, keys, i) | some x in expanded; not _fl_list_item_read(x, keys, i)]
}

_fl_lists_here(es, keys, i) if {
	_fl_reads(keys, i)
	some e in es
	is_array(e.v)
} else := false

_fl_reads(keys, i) if i == count(keys)

_fl_reads(keys, i) if {
	i < count(keys)
	not is_number(keys[i])
}

_fl_dropped(e, true) if {
	not is_array(e.v)
	_fl_gone(e.v)
}

_fl_gone(v) if _walk_marked(v)

_fl_gone(null)

_fl_expand(e, lists) := [{"c": array.concat(e.c, [j]), "i": array.concat(e.c, [j]), "v": x, "x": true, "w": null} | some j, x in e.v] if {
	lists
	is_array(e.v)
} else := [e]

_fl_list_item_read(x, keys, i) if {
	i < count(keys)
	is_string(keys[i])
	x.x
	not is_object(x.v)
	x.v != null
}

_fl_step(x, keys, i) := x if i >= count(keys)

_fl_step(x, keys, i) := {"c": array.concat(x.c, [keys[i]]), "i": x.i, "v": _walk_read(x.v, keys[i], x, null), "x": false, "w": _fl_why(x, keys[i])} if i < count(keys)

_fl_why(x, k) := x.w if {
	_walk_marked(x.v)
	_is_key(k)
} else := {"path": x.c, "value": x.v, "kind": _fl_wanted(k)} if {
	not _fl_readable(x.v, k)
	x.v != null
} else := null

_fl_wanted(k) := "an object" if is_string(k)

else := "a list"

_fl_readable(v, k) if {
	is_string(k)
	is_object(v)
}

_fl_readable(v, k) if {
	is_number(k)
	is_array(v)
}

_fl_fail(e, cause) := {"path": e.c, "item": e.c, "cause": cause, "value": _walk_value(e.v, e, null), "why": e.w}

_fl_item_fail(x) := {"path": x.c, "item": x.c, "cause": _fl_item_cause(x.v), "value": x.v, "why": {"path": x.c, "value": x.v, "kind": "an object"}}

_fl_item_cause(v) := "not_an_object" if is_array(v)

else := "unusable"

_fl_note_item(path, v) := {"path": path, "item": path, "cause": "unusable", "value": v}

_fl_kept_end(e) if {
	not _walk_marked(e.v)
	e.v != null
}

_fl_kept_end(e) if {
	e.v == null
	e.x
}

_fl_mixed_note(es, lists) := [{"list": ls[0], "other": os[0], "items": [_fl_note_item(ls[0].c, ls[0].v), _fl_note_item(os[0].c, os[0].v)]}] if {
	lists
	ls := [e | some e in es; is_array(e.v)]
	os := [e | some e in es; not is_array(e.v); not _fl_gone(e.v)]
	count(os) > 0
} else := []

_fl_type_note(kept) := [{"types": types, "items": [_fl_note_item(t[1], t[2]) | some t in types]}] if {
	typed := [[_fl_type(e.v), e.c, e.v] | some e in kept; e.v != null]
	ks := sort({min({i | some i, x in typed; x[0] == t}) | some t in {x[0] | some x in typed}})
	count(ks) > 1
	types := [typed[k] | some k in ks]
} else := []

_fl_type(v) := "an object" if is_object(v)

else := "a list" if is_array(v)

else := "text" if is_string(v)

else := "a number" if is_number(v)

else := "true or false"

_fl_plain_types(doc, req) := [{"types": types, "plain": true, "items": [_fl_at(doc, _fl_note_item(t[1], t[2])) | some t in types]}] if {
	coll := _target(doc, req)
	is_array(coll)
	count({_fl_type(x) | some x in coll; x != null}) > 1
	not _every_from(req)
	not _keys_step(req)
	keys := _from_keys(req)
	typed := [[_fl_type(x), array.concat(keys, [i]), x] | some i, x in coll; x != null]
	ks := sort({min({i | some i, x in typed; x[0] == t}) | some t in {x[0] | some x in typed}})
	count(ks) > 1
	types := [typed[k] | some k in ks]
}

_fl_note_text(req, n) := concat(", ", [concat("", [_fl_type_name(req, n, t[1]), " is ", t[0]]) | some t in n.types]) if "types" in object.keys(n)

_fl_type_name(req, n, path) := _visible_path_name(_visible(path), _m_from_root(req)) if object.get(n, "plain", false) == true

else := _m_from_item_name(req, path)

_fl_note_text(req, n) := concat(", ", [cs[t[1]] | some t in sort([[it.path, k] | some k, it in n.items])]) if {
	"list" in object.keys(n)
	cs := _fl_note_clauses(req, n)
}

_fl_note_clauses(req, n) := [concat("", [_fl_type_name(req, n, t[1]), " is ", t[0]]) | some t in n.types] if "types" in object.keys(n)

_fl_note_clauses(req, n) := [concat("", [_fl_type_name(req, {}, n.list.c), " is a list"]), concat("", [_fl_type_name(req, {}, n.other.c), " is ", _fl_type(n.other.v)])] if "list" in object.keys(n)

_fl_key_names(req) := count([k | some k in _from_keys(req); is_string(k)])

_fl_many_names(req) if _fl_key_names(req) + count([1 | _chained(req)]) > 1

else if {
	_fl_key_names(req) + count([1 | _chained(req)]) == 1
	_fl_rooted(req)
}

_fl_rooted(req) if object.get(object.get(data.ergo_subject_sentences, "rooted", {}), req.subject, false) == true

_fl_named_start(req) if _chained(req)

_fl_named_start(req) if _fl_rooted(req)

_fl_value_at(doc, _, 0) := doc

_fl_value_at(doc, keys, j) := object.get(doc, array.slice(keys, 0, j), _absent) if {
	j > 0
	is_object(doc)
}

_fl_value_at(doc, keys, j) := object.get({"v": doc}, array.concat(["v"], array.slice(keys, 0, j)), _absent) if {
	j > 0
	not is_object(doc)
}

_fl_point(keys, j, _) if j == count(keys)

_fl_point(keys, j, _) if {
	j > 0
	j < count(keys)
	is_string(keys[j])
}

_fl_point(keys, 0, req) if {
	count(keys) > 0
	is_string(keys[0])
	_fl_named_start(req)
}

_fl_met_at(doc, req) := js[0] if {
	_fl_many_names(req)
	not _keys_step(req)
	not _every_from(req)
	keys := _from_keys(req)
	js := [j | some j in numbers.range(0, count(keys)); _fl_point(keys, j, req); is_array(_fl_value_at(doc, keys, j))]
	count(js) > 0
}

_fl_keyed_met_at(doc, req) := js[0] if {
	_keys_step(req)
	keys := _from_keys(req)
	js := [j | some j in numbers.range(0, count(keys)); _fl_keyed_point(keys, j, req); is_array(_fl_value_at(doc, keys, j))]
	count(js) > 0
}

_fl_keyed_point(keys, j, req) if {
	j > 0
	_fl_point(keys, j, req)
}

_fl_keyed_point(keys, 0, req) if {
	_fl_named_start(req)
	not _fl_index_first(keys)
}

_fl_index_first(keys) if _index_step(keys[0])

_fl_list_name(req, 0) := _m_from_root(req)

_fl_list_name(req, j) := _visible_path_name(array.slice(_from_keys(req), 0, j), _m_from_root(req)) if j > 0

_fl_plain_message(doc, req) := concat("", [_fl_list_name(req, j), " is a list: write ", data.ergo_subject_sentences.every_text[req.subject], " to read each item"]) if {
	j := _fl_met_at(doc, req)
} else := concat("", [_fl_list_name(req, j), " is a list, but named by each of reads the keys of one object: make each item a subject and read the keys in it"]) if {
	j := _fl_keyed_met_at(doc, req)
} else := _fl_note_text(req, _fl_plain_typed(doc, req))

_fl_plain_typed(doc, req) := n if {
	not _from_unreadable(req)
	not _fl_met_at(doc, req)
	_target_state(doc, req) == "unusable"
	[n] := _fl_plain_types(doc, req)
}

_fl_fail_text(req, f) := _m_isnt(_m_from_item_name(req, f.why.path), f.why.value, f.why.kind) if is_object(object.get(f, "why", null))

else := _m_named_fail(object.union(f, {"path": _m_from_item_name(req, f.path)}))

_fl_typed_only(doc, req) if {
	not _every_from(req)
	_fl_plain_typed(doc, req)
}

_fl_typed_only(doc, req) if {
	_every_from(req)
	_walkable(doc)
	_fl_broken(doc, _fl_keys(req)).fails == []
}

_fl_parent_unread(doc, req) if {
	_chained(req)
	not _walkable(doc)
}

_fl_parent_unread(doc, req) if {
	_chained(req)
	doc == _absent
}

_fl_parent_unread(doc, req) if {
	_member_from(req)
	is_array(doc)
	_chained(req)
	_from_keys(req) == []
}

_keys_step(req) if "keys" in object.keys(_each_step(req))

_target_state(doc, req) := "not_an_object" if {
	is_object(data.ergo_parent)
	not is_object(doc)
	_reads_inside_parent(req)
	not _starts_at_position(req)
} else := "unusable" if {
	_fl_met_at(doc, req)
} else := "unusable" if {
	_fl_plain_types(doc, req)
} else := _from_state(doc, req)

_starts_at_position(req) if _index_step(_from_keys(req)[0])

_reads_inside_parent(req) if count(_from_keys(req)) > 0

_reads_inside_parent(req) if _keys_step(req)

_reads_inside_parent(req) if _member_from(req)

default _from_state(_, _) := "absent"

_from_state(doc, req) := "null" if _target_read(doc, req) == null

_from_state(doc, req) := "unusable" if {
	is_array(doc)
	not _array_read(doc, req)
}

_from_state(doc, req) := "unusable" if {
	_target_read(doc, req) == _absent
	_blocked(doc, _from_keys(req))
}

_from_state(doc, req) := "unusable" if {
	v := _target_read(doc, req)
	v != _absent
	v != null
	not _is_collection(v)
	not _fl_scalar_subject(v, req)
}

_from_state(doc, req) := "value" if _fl_scalar_subject(_target_read(doc, req), req)

_fl_scalar_subject(v, req) if {
	v != _absent
	v != null
	not _is_collection(v)
	not _keys_step(req)
	_fl_reads_inside(req)
}

_fl_reads_inside(req) if count(_from_keys(req)) > 0

_from_state(doc, req) := "value" if {
	v := _target_read(doc, req)
	v != _absent
	_is_collection(v)
}

_id_keys(req) := ks if ks := _from_keys(req)

else := []

_from_keys(req) := ks if {
	p := _from_path(req)
	is_array(p)
	ks := [_step_key(seg) | some seg in p]
	count(ks) == count(p)
}

_from_unreadable(_) if _unreadable_input

_from_unreadable(req) if {
	p := _from_path(req)
	is_array(p)
	some seg in p
	_is_ref(seg)
	not _step_key(seg)
}

_from_unreadable(req) if {
	step := _each_step(req)
	_is_ref(step.keys)
	not _listed_keys(step)
}

_from_unreadable(req) if {
	some k in _listed_keys(_each_step(req))
	not is_string(k)
}

_from_cause(doc, req) := "unusable" if {
	_unreadable_input
	is_array(data.ergo_document)
} else := "unusable" if {
	some r in _m_from_ref_list(req)
	_m_from_params_unread(r.ref)
} else := _worst_of({f | some f in flaws} | _key_base_causes(doc, _from_path(req), "list")) if {
	flaws := _from_path_flaws(req)
	count(flaws) > 0
} else := _worst_of(unread) if {
	unread := {_ref_state(r) | some r in _keys_refs(_each_step(req))} - {"value"}
	count(unread) > 0
} else := "unusable"

_from_path_flaws(req) := [f | some seg in p; f := _ref_step_flaw(seg)] if {
	p := _from_path(req)
	is_array(p)
}

_keys_refs(step) := {step.keys.ref} if _is_ref(step.keys)

_listed_subjects(doc, req) := [] if {
	_fl_met_at(doc, req)
} else := [{"subject": subj, "at": concat("", [base, "/", format_int(i, 10)]), "i": i} | some i, subj in coll] if {
	coll := _target(doc, req)
	is_array(coll)
	base := _pointer(_doc_at, doc, _from_keys(req))
} else := [{"subject": coll, "at": _pointer(_doc_at, doc, _from_keys(req))}] if {
	coll := _target(doc, req)
	is_object(coll)
} else := [{"subject": v, "at": _pointer(_doc_at, doc, _from_keys(req))}] if {
	v := _target_read(doc, req)
	_fl_scalar_subject(v, req)
} else := []

_raw_entries(doc, req) := [entry | some entry in _listed_subjects(doc, req)] if {
	not _stepped(req)
	_from_well_formed(req)
	not _every_from(req)
}

_raw_entries(doc, req) := _fm_entries_of(_distinct_entries(_fl_walk(doc, _fl_keys(req)).subjects, req), req) if {
	_from_well_formed(req)
	_every_from(req)
	_walkable(doc)
}

_distinct_entries(entries, req) := _copies_merged(entries) if _distinct_from(req)

else := entries

default _distinct_from(_) := false

_distinct_from(req) if {
	object.get(data.ergo_subject_sentences, "distinct", set()) != set()
	is_object(req)
	is_string(object.get(req, "subject", null))
	some m in graph.reachable({n: object.get(object.get(data.ergo_subject_sentences, "narrowing", {}), n, []) | some n, _ in data.ergo_resolved}, [req.subject])
	m in object.get(data.ergo_subject_sentences, "distinct", set())
}

_copies_merged(entries) := [_with_copies(entries, i, copies) | some i, e in entries; not i in copies.dropped] if {
	subjects := [e.subject | some e in entries]
	keys := _exact_keys(subjects, json.marshal(subjects))
	copies := _copies_of([[keys[i], i] | some i, _ in entries])
}

_with_copies(entries, i, copies) := object.union(entries[i], {"ats": [entries[k].at | some k in copies.groups[i]]}) if i in object.keys(copies.groups)

else := entries[i]

_matching_ats(matching, req) := [m.at | some m in matching] if not _distinct_from(req)

else := [a | some m in matching; some a in object.get(m, "ats", [m.at])]

_raw_entries(doc, req) := [] if {
	_from_well_formed(req)
	_every_from(req)
	not _walkable(doc)
}

_raw_entries(_, req) := [] if {
	_from_well_formed(req)
	_every_from(req)
	not _from_keys_read(req)
}

_from_keys_read(req) if _from_keys(req)

_raw_entries(doc, req) := [{"key": k, "subject": object.get(_keyed(doc, req), [k], _absent), "at": _pointer(_doc_at, doc, array.concat(_from_keys(req), [k]))} | some k in sort({k | some k in _listed_keys(_each_step(req))})] if {
	_from_well_formed(req)
	"keys" in object.keys(_each_step(req))
	_listed_keys(_each_step(req))
	not _from_unreadable(req)
	_target_state(doc, req) != "not_an_object"
}

_raw_entries(_, req) := [] if {
	_from_well_formed(req)
	"keys" in object.keys(_each_step(req))
	not _listed_keys(_each_step(req))
}

_raw_entries(_, req) := [] if {
	_from_well_formed(req)
	"keys" in object.keys(_each_step(req))
	_listed_keys(_each_step(req))
	_from_unreadable(req)
}

_raw_entries(doc, req) := [] if {
	_from_well_formed(req)
	"keys" in object.keys(_each_step(req))
	_listed_keys(_each_step(req))
	not _from_unreadable(req)
	_target_state(doc, req) == "not_an_object"
}

_keyed(doc, req) := coll if {
	coll := _target(doc, req)
	is_object(coll)
}

_keyed(doc, req) := {} if not _target_is_object(doc, req)

_target_is_object(doc, req) if is_object(_target(doc, req))

_scope_of(req, subj) := {"ergo/names": object.union(object.union(object.union(names, _parent_names), _subject_name(req, subj)), {"$at": {"names": _name_ats(req), "subject": _subject_at}})} if names := _each_names(req, subj)

_name_ats(req) := object.union({_each_step(req).each_as: _subject_at}, _parent_ats) if {
	_has_step(req)
	_from_well_formed(req)
}

_name_ats(req) := _parent_ats if not _has_step(req)

_subject_name(req, subj) := {"ergo/subject": subj} if _carries_subject(req)

_subject_name(req, _) := {} if not _carries_subject(req)

_carries_subject(req) if _has_parts(req)

_carries_subject(req) if _names_subject(req)

default _names_subject(_) := false

_names_subject(req) if {
	_has_fixed(req)
	req["ergo/fixed"].names_subject == true
}

_names_subject(req) if {
	not _has_fixed(req)
	_names_subject_of(req)
}

default _names_subject_of(_) := false

_names_subject_of(req) if _names_subject_in(_applies_to_of(req))

_names_subject_of(req) if {
	is_object(req)
	is_object(req.checks)
	some c in req.checks
	_names_subject_in(c)
}

_names_subject_of(req) if _has_root_check(req)

_names_subject_of(req) if _has_for_check(req)

_has_for_check(req) if {
	is_object(req)
	is_object(req.checks)
	some c in req.checks
	is_object(c)
	_for_check(c)
}

_for_check(c) if c.op == "for"

_for_check(c) if "for" in object.keys(c)

_names_subject_of(req) if _has_root_field(_applies_to_of(req))

_has_root_check(req) if {
	is_object(req)
	is_object(req.checks)
	some c in req.checks
	_has_root_field(c)
}

_has_root_field(x) if {
	contains(json.marshal(x), "\"root\":true")
	walk(x, [at, s])
	not "meta" in at
	not "literal" in at
	is_object(s)
	object.keys(s) == {"named_by_field", "root"}
	s.root == true
}

_has_root_field(x) if {
	contains(json.marshal(x), "\\u0003")
	walk(x, [at, s])
	not "meta" in at
	not "literal" in at
	_subject_keyed_step(s)
	object.keys(s) == {"named_by_field"}
}

_names_subject_in(req) if {
	contains(json.marshal(req), "\\\"of\\\":null")
	walk(req, [at, s])
	not "meta" in at
	not "literal" in at
	is_string(s)
	startswith(s, "${\"alias\":")
	contains(s, "\"of\":null")
	_subject_part([s])
}

_subjects_with_parts := {name | some name, parts in object.get(data.ergo_subject_sentences, "parts", {}); count(parts) > 0}

default _has_parts(_) := false

_has_parts(req) if {
	_has_fixed(req)
	req["ergo/fixed"].has_parts == true
}

_has_parts(req) if {
	not _has_fixed(req)
	_has_parts_of(req)
}

default _has_parts_of(_) := false

_has_parts_of(req) if {
	is_string(object.get(req, "subject", null))
	req.subject in _subjects_with_parts
}

_each_names(req, subj) := {_each_step(req).each_as: subj} if {
	_has_step(req)
	_from_well_formed(req)
}

_each_names(req, _) := {} if not _has_step(req)

default _parent_names := {}

_parent_names := data.ergo_parent if is_object(data.ergo_parent)

_scoped(req) if {
	_has_fixed(req)
	req["ergo/fixed"].scoped == true
}

_scoped(req) if {
	not _has_fixed(req)
	_scoped_of(req)
}

default _scoped_of(_) := false

_scoped_of(req) if _has_step(req)

_scoped_of(_) if _parent_names != {}

_scoped_of(req) if {
	_carries_subject(req)
	_reads_whole_subject(req)
}

_reads_whole_subject(req) if _has_old_marker(_applies_to_of(req))

_reads_whole_subject(req) if {
	is_object(req)
	is_object(req.checks)
	some c in req.checks
	_has_old_marker(c)
}

_reads_whole_subject(req) if _has_root_field(_applies_to_of(req))

_reads_whole_subject(req) if _has_root_check(req)

_reads_whole_subject(req) if _has_for_check(req)

_has_old_marker(x) if {
	walk(x, [at, s])
	not "meta" in at
	not "literal" in at
	is_string(s)
	startswith(s, "${\"alias\":")
	_part_start([s])
	_part_of([s]).old == true
}

_applies_evals(req, subj, flaws) := {name: _filter_eval(req, check, subj, flaws[name]) | some name, check in _applies_to_of(req)} if not _scoped(req)

else := evals if {
	_scoped(req)
	s := _scope_of(req, subj)
	evals := {name: _filter_eval(req, check, subj, flaws[name]) | some name, check in _applies_to_of(req)} with input as s
}

_filter_eval(req, check, subj, flaw) := object.union(
	{
		"passed": _filter_walk_passed(flaw, w),
		"cause": _filter_walk_cause(flaw, w),
		"assertion_cause": w.cause,
		"inputs": _tagged(_with_key_fields(subj, check, w.inputs), check, req, subj),
		"failed_items": w.failed,
	},
	_m_filter_walk(_named_check(check, req, subj), subj, _filter_walk_passed(flaw, w), _filter_walk_cause(flaw, w), w),
) if {
	_walks(check)
	w := _filter_walk(check, subj)
}

_filter_walk(check, subj) := _filter_walk_again(_walk_row(check, subj), check, subj)

_filter_walk_again(raw, check, subj) := again if {
	raw.cause == "satisfied"
	_may_hide_a_root({"inputs": raw.inputs}, check)
	again := _walk_row(check, subj) with _walk_roots_on as true
	again.cause != "satisfied"
} else := raw

_filter_eval(req, check, subj, flaw) := _m_filter(_named_check(check, req, subj), subj, {
	"passed": passed,
	"cause": _filter_cause(check, subj, flaw),
	"assertion_cause": _filter_assertion_cause(passed, check, subj, flaw),
	"inputs": _tagged(_row_inputs(subj, check), check, req, subj),
}) if {
	not _walks(check)
	passed := _check_passed(check, subj, flaw)
}

_filter_walk_passed("", w) := w.cause == "satisfied"

_filter_walk_passed(flaw, _) := false if flaw != ""

_filter_walk_cause("", w) := w.cause

_filter_walk_cause(flaw, _) := flaw if flaw != ""

_filter_assertion_cause(true, _, _, _) := "satisfied"

_filter_assertion_cause(false, check, subj, flaw) := _assertion_cause(check, subj, flaw)

_outcome(req, written, flaw, subj) := _tagged_outcome(_rooted_outcome(_walk_labelled(check, req, subj), subj, flaw, check, req), check, req, subj) if {
	not _scoped(req)
	check := _list_read(written, req, subj)
} else := o if {
	_scoped(req)
	check := _list_read(written, req, subj)
	s := _scope_of(req, subj)
	raw := _rooted_outcome(_walk_labelled(check, req, subj), subj, flaw, check, req) with input as s
	o := _tagged_failures(object.union(raw, {"inputs": _tagged(raw.inputs, check, req, subj)}), check, req, subj) with input as s
}

_rooted_outcome(c, subj, flaw, check, req) := _walk_rooted_outcome(_check_outcome(c, subj, flaw), c, subj, flaw, check, req)

_walk_rooted_outcome(raw, c, subj, flaw, check, req) := o if {
	_walk_read_again(raw, c)
	o := _messaged(_check_outcome(c, subj, flaw), check, req, subj) with _walk_roots_on as true
	o.passed == false
} else := _messaged(raw, check, req, subj)

_walk_read_again(raw, c) if {
	raw.passed == true
	_may_hide_a_root(raw, c)
}

_walk_read_again(raw, c) if {
	raw.passed == false
	c.op != "for"
	_may_hide_a_root(raw, c)
	_text_walk_rooted(c)
}

_walk_read_again(raw, c) if {
	raw.passed == false
	c.op == "for"
	some x in c.checks
	x.ignoring
	_text_walk_rooted(c)
}

_text_walk_rooted(c) if {
	walk(c, [_, x])
	is_object(x)
	x.ignoring
	_text_walked_paths(x) != set()
}

_may_hide_a_root(raw, _) if {
	some i in raw.inputs
	i.value == []
}

_may_hide_a_root(_, c) if {
	c.op == "for"
	some item in c.items
	item.if_any == true
}

_may_hide_a_root(_, c) if {
	c.op == "for"
	walk(c.checks, [_, x])
	is_object(x)
	_walks_in_a_sentence(x)
}

_walks_in_a_sentence(x) if x.op in _walk_ops

_walks_in_a_sentence(x) if {
	some f in _tally_forms
	f in object.keys(x)
}

_list_read(check, req, subj) := _ls_check(check, req.subject) if {
	is_array(subj)
	is_string(object.get(req, "subject", null))
	is_object(check)
	not _reads_root_field(check)
} else := check

_reads_root_field(check) if {
	walk(check, [_, s])
	_field_step(s)
	_from_root(s)
}

_ls_check(check, l) := object.union(check, {"checks": [_ls_unit(c, l) | some c in check.checks]}) if {
	check.op in _group_ops
	is_array(object.get(check, "checks", null))
} else := check if {
	_ls_plain_read(check)
} else := object.union(check, {"items": [_ls_item(it, l) | some it in check.items], "checks": [_ls_leaf(c, l) | some c in check.checks]}) if {
	check.op == "for"
	is_array(object.get(check, "items", null))
	is_array(object.get(check, "checks", null))
} else := _ls_leaf(check, l)

_ls_unit(c, l) := c if _ls_plain_read(c)

else := _ls_leaf(c, l)

_ls_plain_read(c) if {
	walk(c, [jp, x])
	_ls_root_read(x)
	not _ls_walk_pos(c, jp)
}

_ls_plain_read(c) if {
	c.op == "for"
	some s in c.checks
	walk(s, [jp, x])
	count(jp) == 1
	_ls_top_read(x)
	not _ls_walk_pos(s, jp)
}

_ls_root_read(x) if {
	is_array(x)
	count(x) > 1
	_part_start(x)
	_part_of(x).of == null
	not _index_step(x[1])
}

_ls_top_read(x) if {
	is_array(x)
	count(x) > 0
	not _named(x)
	not _index_step(x[0])
}

_ls_top_read(x) if {
	is_array(x)
	some step in x
	_field_step(step)
	not _from_root(step)
}

_ls_walk_pos(_, jp) if jp[count(jp) - 1] in _tally_forms

_ls_walk_pos(c, jp) if {
	jp[count(jp) - 1] == "right"
	parent := object.get(c, array.slice(jp, 0, count(jp) - 1), null)
	_list_cmp(parent)
	not _one_right(parent)
}

_ls_walk_pos(c, jp) if {
	jp[count(jp) - 1] == "path"
	parent := object.get(c, array.slice(jp, 0, count(jp) - 1), null)
	_ls_walker(parent)
}

_ls_walker(parent) if parent.op in _walk_ops

_ls_walker(parent) if is_string(object.get(parent, "as", null))

_ls_item(it, l) := object.union(it, {"path": _ls_path(it.path, l, false), "whose": [_ls_sides(w, l, true) | some w in it.whose]}) if {
	is_object(it)
	not "pick" in object.keys(it)
	is_array(object.get(it, "whose", null))
}

else := it

_ls_leaf(c, l) := object.union(c, {"path": _ls_path(c.path, l, false), "check": _ls_sides(c.check, l, true), "whose": [_ls_sides(w, l, true) | some w in c.whose]}) if {
	c.op in _walk_ops
	is_array(object.get(c, "whose", null))
} else := _ls_sides(c, l, false)

_ls_sides(c, l, rooted) := object.union(c, {"left": _ls_tally(c.left, l, rooted), "right": _ls_right(c, l, rooted)}) if {
	is_object(c)
	c.op == "compare"
} else := c

_ls_right(c, l, rooted) := _ls_path(c.right, l, rooted) if {
	_list_cmp(c)
	not _one_right(c)
} else := _ls_tally(c.right, l, rooted)

_ls_tally(side, l, rooted) := object.union(side, {"add": [_ls_operand(o, l, rooted) | some o in side.add]}) if {
	_side_form(side) == "add"
	is_array(object.get(side, "add", null))
} else := _ls_operand(side, l, rooted)

_ls_operand(side, l, rooted) := object.union(side, object.union({f: _ls_path(side[f], l, rooted) | some f in _tally_forms; is_array(object.get(side, f, null))}, {"whose": [_ls_cond(w, l) | some w in side.whose]})) if {
	_basic_form(side) in _tally_forms
} else := side

_ls_cond(c, l) := object.union(c, {"left": _ls_cond_tally(c.left, l), "right": _ls_right_flat(c, l)}) if {
	is_object(c)
	c.op == "compare"
} else := c

_ls_right_flat(c, l) := _ls_path(c.right, l, true) if {
	_list_cmp(c)
	not _one_right(c)
} else := _ls_cond_tally(c.right, l)

_ls_cond_tally(side, l) := object.union(side, {f: _ls_path(side[f], l, true) | some f in _tally_forms; is_array(object.get(side, f, null))}) if {
	_basic_form(side) in _tally_forms
} else := side

_ls_path(p, l, rooted) := array.concat([_p_marker(l, 0, null, false)], p) if {
	rooted == false
	is_array(p)
	count(p) > 0
	not _named(p)
	not _index_step(p[0])
	not _has_field_step(p)
} else := array.concat([_p_marker(l, 0, null, true)], array.slice(p, 1, count(p))) if {
	is_array(p)
	count(p) > 1
	p[0] == _root_marker
	not _index_step(p[1])
	not _has_field_step(p)
} else := array.concat([_p_marker(l, 0, null, m.old)], array.slice(p, 1, count(p))) if {
	is_array(p)
	count(p) > 1
	_subject_part(p)
	m := _part_of(p)
	m.n > 0
	m.old == rooted
	not _index_step(p[1])
	not _has_field_step(p)
} else := p

_labelled(check, req) := object.union(check, {"label": req.subject, "checks": [object.union(c, {"label": req.subject}) | some c in check.checks]}) if {
	is_string(object.get(req, "subject", null))
	is_array(object.get(check, "checks", null))
}

_labelled(check, req) := object.union(check, {"label": req.subject}) if {
	is_string(object.get(req, "subject", null))
	not is_array(object.get(check, "checks", null))
}

_labelled_for(check, req, subj) := _labelled(check, req) if not is_object(subj)

_labelled_for(check, _, subj) := check if is_object(subj)

_named_check(check, req, subj) := c if {
	c := _labelled_for(check, req, subj)
} else := check

_walk_labelled(check, req, subj) := _labelled(check, req) if {
	not is_object(subj)
	_walks(check)
}

_walk_labelled(check, req, subj) := _labelled(check, req) if {
	not is_object(subj)
	check.op == "for"
}

_walk_labelled(check, _, subj) := check if is_object(subj)

_walk_labelled(check, _, _) := check if {
	not _walks(check)
	object.get(check, "op", "") != "for"
}

_tagged_outcome(raw, _, req, _) := raw if not _tagging(req)

_tagged_outcome(raw, check, req, subj) := _tagged_failures(object.union(raw, {"inputs": _tagged(raw.inputs, check, req, subj)}), check, req, subj) if _tagging(req)

_tagged_failures(row, check, req, subj) := object.union(row, {"failed_items": [_tagged_failure(f, check, req, subj) | some f in row.failed_items]}) if "failed_items" in object.keys(row)

else := row

_tagged_failure(f, check, req, subj) := object.union(f, {"failed_assertions": [_tagged_line(l, check, req, subj) | some l in f.failed_assertions]}) if "failed_assertions" in object.keys(f)

else := f

_tagged_line(l, check, req, subj) := object.union(l, object.union(_tagged_line_inputs(l, check, req, subj), _tagged_line_items(l, check, req, subj)))

_tagged_line_inputs(l, check, req, subj) := {"inputs": _tagged(l.inputs, check, req, subj)} if "inputs" in object.keys(l)

else := {}

_tagged_line_items(l, check, req, subj) := {"items": [object.union(x, {"inputs": _tagged(x.inputs, check, req, subj)}) | some x in l.items]} if "items" in object.keys(l)

else := {}

_tagging(req) if {
	_has_fixed(req)
	req["ergo/fixed"].tagging == true
}

_tagging(req) if {
	not _has_fixed(req)
	_tagging_of(req)
}

default _tagging_of(_) := false

_tagging_of(req) if _has_parts(req)

_tagging_of(req) if {
	is_string(object.get(req, "subject", null))
	some a in _s_ancestors(req.subject, data.ergo_subject_sentences.chains)
	a in _subjects_with_parts
}

_tagged(inputs, _, req, _) := inputs if not _tagging(req)

_tagged(inputs, check, req, subj) := [_tagged_input(i, {{"name": p.name, "id": _part_id(p.ms, p.steps, p.read, subj)} | some p in parts; _mentions(_tag_source(i, check), p.patterns)}) | some i in inputs] if {
	_tagging(req)
	parts := _check_parts(check, req)
}

_tagged_input(i, matches) := object.union(i, {"part": tag}) if {
	count(matches) == 1
	some tag in matches
}

_tagged_input(i, matches) := i if count(matches) != 1

_check_parts(check, req) := [{"patterns": _check_patterns(m, ms, steps), "name": _tag_name(m), "ms": ms, "steps": steps, "read": read} |
	some ms in {x[0] | walk(check, [_, x]); is_array(x); _part_start(x)}
	m := json.unmarshal(substring(ms, 1, -1))
	read := data.ergo_subject_sentences.parts[_marker_owner(req, m)][m.alias]
	steps := read.from.path
]

_check_patterns(m, ms, steps) := [_mention_pattern(_steps_name([_p_marker(m.alias, m.n, m.of, false)])), _mention_pattern(_steps_name([ms])), _mention_pattern(_steps_name(array.concat([_p_marker(m.alias, -1, m.of, m.old)], steps)))]

_marker_owner(req, m) := req.subject if m.of == null

_marker_owner(_, m) := m.of if m.of != null

_tag_name(m) := m.alias if m.of == null

_tag_name(m) := concat("", [_s_parent_key(m.of), ".", m.alias]) if m.of != null

_part_id(ms, steps, read, subj) := _value_at(subj, array.concat(array.concat([ms], steps), path)) if path := _id_path(read)

_part_id(_, _, read, _) := null if not _id_path(read)

_id_path(read) := path if {
	is_object(read.identified_by)
	path := read.identified_by.path
}

_tag_source(i, check) := _path_name(check.path) if i.name == check.field.name

else := _value_source(i.name)

_value_source(name) := substring(name, 0, min(cuts)) if {
	regex.match(`^(count|sum) of `, name)
	cuts := [i |
		some word in [" whose ", " that "]
		i := indexof(name, word)
		i > 0
	]
	count(cuts) > 0
} else := name

_mentions(name, patterns) if {
	some pattern in patterns
	regex.match(pattern, replace(name, "[]", ""))
}

_mention_pattern(token) := concat("", [`(^|[^A-Za-z0-9_."$-])`, _quoted(replace(token, "[]", "")), `($|[^A-Za-z0-9_-])`])

_quoted(text) := strings.replace_n({`\`: `\\`, ".": `\.`, "+": `\+`, "*": `\*`, "?": `\?`, "(": `\(`, ")": `\)`, "|": `\|`, "[": `\[`, "]": `\]`, "{": `\{`, "}": `\}`, "^": `\^`, "$": `\$`}, text)

_fm_mark := {"ergo/member": true}

default _fm_any := false

_fm_any if some _ in data.ergo_subject_sentences.member

default _member_from(_) := false

_member_from(req) if {
	_fm_any
	is_object(req)
	is_string(object.get(req, "subject", null))
	some m in graph.reachable({n: object.get(object.get(data.ergo_subject_sentences, "narrowing", {}), n, []) | some n, _ in data.ergo_resolved}, [req.subject])
	m in object.get(data.ergo_subject_sentences, "member", set())
}

_fl_keys(req) := array.concat(_from_keys(req), [_fm_mark]) if _member_from(req)

else := _from_keys(req)

_fm_keyed(keys) if {
	_fm_any
	count(keys) > 0
	keys[count(keys) - 1] == _fm_mark
}

_fm_path(keys) := array.slice(keys, 0, count(keys) - 1)

_fm_walk(doc, keys) := r if {
	l0 := _fm_level([{"c": [], "i": [], "v": doc, "x": false}], keys, 0)
	l1 := _fm_level(l0.next, keys, 1)
	l2 := _fm_level(l1.next, keys, 2)
	l3 := _fm_level(l2.next, keys, 3)
	l4 := _fm_level(l3.next, keys, 4)
	l5 := _fm_level(l4.next, keys, 5)
	l6 := _fm_level(l5.next, keys, 6)
	l7 := _fm_level(l6.next, keys, 7)
	l8 := _fm_level(l7.next, keys, 8)
	l9 := _fm_level(l8.next, keys, 9)
	r := _fm_result(doc, keys, [l0, l1, l2, l3, l4, l5, l6, l7, l8, l9], l9.next)
}

_fm_level(es, keys, i) := {"next": es, "fails": [], "lists": false, "notes": []} if i >= count(keys)

else := _fl_level(es, keys, i)

_fm_result(doc, keys, levels, ends) := object.union(_every_walk(doc, keys), {"subjects": [], "notes": []}) if {
	not _fm_listed(levels)
	some e in ends
	_fl_gone(e.v)
} else := {"subjects": [{"subject": m.v, "at": _joined(_doc_at, m.c), "c": m.c, "key": m.k} | some m in members], "fails": [_fl_at(doc, f) | some f in fails], "notes": [_fl_note_at(doc, n) | some n in array.concat([n | some l in levels; some n in l.notes], _fl_type_note(members))]} if {
	members := [m | some e in ends; _fm_object(e.v); some k in sort(object.keys(e.v)); m := {"c": array.concat(e.c, [k]), "v": e.v[k], "k": k}]
	fails := array.concat([f | some l in levels; some f in l.fails], [_fm_end_fail(e) | some e in ends; not _fm_object(e.v)])
}

_fm_listed(levels) if {
	some l in levels
	l.lists
}

_fm_object(v) if {
	is_object(v)
	not _walk_marked(v)
}

_fm_entries_of(entries, req) := _fm_entries(entries, _id_of(req)) if _member_from(req)

else := entries

_fm_entries(entries, []) := entries

_fm_entries(entries, ids) := [object.remove(e, ["key"]) | some e in entries] if ids != []

_fm_end_fail(e) := _fl_fail(object.union({"w": null}, e), _walk_state(e.v)) if _fl_gone(e.v)

else := object.union(_fl_fail(object.union({"w": null}, e), "unusable"), {"why": {"path": e.c, "value": e.v, "kind": "an object"}})

_member_walk(start, keys, if_any) := {"items": items, "fails": fails, "walked": walked, "trail": trail, "members": true} if {
	r0 := _member_list_level([start], keys, 0, if_any, start)
	r1 := _member_list_level(r0.entries, keys, 1, if_any, start)
	r2 := _member_list_level(r1.entries, keys, 2, if_any, start)
	r3 := _member_list_level(r2.entries, keys, 3, if_any, start)
	r4 := _member_list_level(r3.entries, keys, 4, if_any, start)
	r5 := _member_list_level(r4.entries, keys, 5, if_any, start)
	r6 := _member_list_level(r5.entries, keys, 6, if_any, start)
	r7 := _member_list_level(r6.entries, keys, 7, if_any, start)
	r8 := _member_list_level(r7.entries, keys, 8, if_any, start)
	r9 := _member_list_level(r8.entries, keys, 9, if_any, start)
	levels := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9]
	lists := {i | some i, r in levels; r.walked}
	stops := _member_stops(lists, r9.entries)
	walked := lists | {"members" | not stops}
	fails := [object.union(f, {"at": _pointer(start.a, start.v, array.slice(f.path, count(start.c), count(f.path))), "lv": _list_levels(start, f.path)}) | some f in array.concat([f | some r in levels; some f in r.fails], [f | not stops; some e in r9.entries; some f in _member_fails(e, if_any)])]
	items := [m | not stops; some e in r9.entries; _fm_object(e.v); some k in sort(object.keys(e.v)); m := {"c": array.concat(e.c, [{"member": k}]), "v": e.v[k], "i": array.concat(e.c, [{"member": k}]), "iv": e.v[k], "r": []}]
	trail := array.concat([start], [r.entries[0] | some i, r in levels; i < count(keys) - 1; count(r.entries) == 1])
}

_member_list_level(entries, keys, i, if_any, start) := _walk_level(entries, keys, i, if_any, start) if i < count(keys) - 1

else := {"entries": entries, "fails": [], "walked": false}

default _member_stops(_, _) := false

_member_stops(set(), ends) if {
	some e in ends
	not _fm_object(e.v)
}

_member_fails(e, if_any) := [{"path": e.c, "item": e.c, "cause": _walk_state(e.v), "value": _walk_shown(e.v), "msg": "an object"}] if {
	_ = if_any
	not _fm_object(e.v)
} else := [{"path": e.c, "item": e.c, "cause": "value", "value": {}, "msg": ""}] if {
	e.v == {}
	if_any == false
} else := []

_root_read_flaw(subj, c) := _worst_of(states) if {
	states := _root_states(subj, c)
	count(states) > 0
} else := "value" if {
	"value" in _walked_root_states(c)
} else := ""

_plain_root_flaw(subj, c) := _worst_of(states) if {
	states := _plain_root_states(subj, c)
	count(states) > 0
} else := ""

_plain_root_states(subj, c) := {st |
	lists := _root_tally_lists(c)
	some p in _root_reads(c)
	st := _root_state(subj, c, p, lists)
	st in _failed_read_states
}

_root_tally_lists(c) := {y[_basic_form(y)] | walk(c, [_, y]); _basic_form(y) in _tally_forms}

_root_states(subj, c) := _named_root_states(subj, c) | (_walked_root_states(c) & _failed_read_states) if _walk_roots_on

else := _named_root_states(subj, c)

_walk_roots_on := false

_named_root_states(subj, c) := (_plain_root_states(subj, c) | {st |
	some y in (_walked_tallies(c) | _whose_sums(subj, c))
	some st in _walked_tally_states(subj, y)
	st in _failed_read_states
}) | {st |
	some y in _undecided_tallies(subj, c)
	some st in _undecided_states(subj, y)
}

_undecided_tallies(subj, c) := {y |
	some y in _line_tallies(c)
	object.get(y, "whose", []) != []
	p := y[_basic_form(y)]
	is_array(p)
	not _unbound_alias(p)
	not _unbound_name_step(p)
	_reads_unbound_alias(c)
	not _tally_root_failed(subj, c, p)
	not _whose_reads_unbound(y)
	_undecided_states(subj, y) != set()
}

_undecided_states(subj, y) := {cause |
	w := _tally_walk(subj, y)
	alone := _undecided_alone(subj, y)
	flaws := [_cond_flaw(c) | some c in alone.whose]
	some e in w.items
	not _tally_left_out(alone, e, flaws)
	some i, c in alone.whose
	cause := _tally_focus_cause(c, e, flaws[i])
	cause in _failed_read_states
} | _tally_keyed_root_states(subj, _undecided_alone(subj, y), [])

_undecided_alone(subj, y) := object.union(y, {"whose": [_undecided_cond(subj, c) | some c in y.whose]})

_undecided_cond(subj, c) := c if {
	every p in _root_reads(c) {
		_root_found(subj, p)
		not _root_kind(subj, c, p)
	}
} else := _root_stand_in(c)

_root_found(_, p) if {
	_builtin(p)
	_ref_state(p) == "value"
}

_root_found(subj, p) if {
	not _builtin(p)
	_read_state(subj, _as_subject_part(p)) == "value"
}

_undecided_paths(subj, c) := {y[_basic_form(y)] | some y in _undecided_tallies(subj, c)}

_undecided_root(subj, c, p) := _undecided_alone(subj, y) if {
	some y in _undecided_tallies(subj, c)
	y[_basic_form(y)] == p
}

_tally_root_failed(subj, c, p) if _tally_root_fault(subj, c, p).state != ""

_reads_unbound_alias(c) if {
	walk(c, [_, p])
	is_array(p)
	count(p) > 0
	_unbound_alias(p)
}

_reads_unbound_alias(c) if {
	walk(c, [_, p])
	is_array(p)
	_unbound_name_step(p)
}

_whose_reads_unbound(y) if {
	some c in y.whose
	_reads_unbound_alias(c)
}

_whose_sums(subj, c) := {y |
	some y in _line_tallies(c)
	_basic_form(y) == "sum_of"
	p := y.sum_of
	p in _root_reads(c)
	_sum_root_kind(y, _root_value(subj, [_tally_key(s) | some s in p]))
}

_sum_root_kind(y, v) if {
	object.get(y, "member", false) == true
	is_object(v)
}

_sum_root_kind(y, v) if {
	object.get(y, "member", false) != true
	is_array(v)
}

_walked_root_states(c) := {st |
	walk(c, [_, x])
	is_object(x)
	some p in _m_walked_roots(x)
	some st in _walked_root_states_at(x, p)
}

_walked_root_states_at(x, p) := ({st | st := _walked_root_state(x, _rwalk_run(object.get(input, ["ergo/names", "ergo/subject"], null), _dotted_root_part(p)))} | {st |
	_text_walked_ref(x, p)
	st := _text_ref_state(p)
	st in _failed_read_states
}) | {st |
	_text_list_root(x, p)
	st := _text_walk_state(object.get(input, ["ergo/names", "ergo/subject"], null), _dotted_root_part(p))
	st in _failed_read_states
}

_dotted_root_part(p) := rest if {
	p[0] == _root_marker
	rest := array.slice(p, 1, count(p))
	_literal_walk_path(rest)
} else := _as_subject_part(p)

_walked_root_shown(p) := _dotted_root_part(p) if _walk_roots_on

else := _as_subject_part(p)

_walked_root_state(x, w) := _walked_state_of(x, w, _rwalk_states(w))

_walked_state_of(_, _, states) := _worst_or_value(states) if count(states) > 0

_walked_state_of(x, w, states) := "unusable" if {
	count(states) == 0
	_m_leaf_needs(x, [_walk_value(e.v, e, w) | some e in w.items])
}

_walked_tally_states(subj, y) := (({x.cause | some x in w.fails} | {x.cause | some x in _walk_stop(w)}) | {st | some e in items; some st in _tally_mark(true, e)}) | _tally_number_states(f, _tally_distinct(y, [e.v | some e in items], subj, "read")) if {
	f := _basic_form(y)
	w := _tally_walk(subj, y)
	items := _walked_tally_items(subj, y, w)
}

_walked_tally_items(subj, y, w) := w.items if object.get(y, "whose", []) == []

else := w.items if _alias_key_root_unconfirmed(subj, y)

else := [] if _whose_reads_unbound(y)

else := [e | some e in w.items; _tally_judgement(y, e, [_cond_flaw(c) | some c in y.whose]).read]

_alias_key_root_unconfirmed(subj, y) if {
	some c in y.whose
	walk(c, [_, p])
	_has_name_step(p)
	not _alias_key_root_confirmed(subj, p)
}

_alias_key_root_confirmed(subj, p) if {
	not _alias_start(p)
	keys := [i | some i, step in p; not is_string(step)]
	count(keys) == 1
	i := keys[0]
	i > 0
	not p[i].named_by in object.keys(object.get(input, "ergo/names", {}))
	r := array.slice(p, 0, i)
	_root_found(subj, r)
	is_object(_root_value(subj, r))
}

_walked_tallies(c) := {y |
	some side in _derived_sides(c)
	some y in _tally_parts(side)
	p := y[_basic_form(y)]
	is_array(p)
	_m_off_path(p)
	not _m_key_ref_failed(p)
	not _unbound_alias(p)
	not _unbound_name_step(p)
	_root_walk_node(y, p)
}

_m_walked_tally_texts(subj, ys, st) := [x[1] |
	some y in sort(ys)
	_worst_of(_walked_tally_states(subj, y) & _failed_read_states) == st
	f := _basic_form(y)
	w := _tally_walk(subj, y)
	roots := _dotted_roots([y[f]])
	some x in array.concat([[z.cause, _m_fail(z, roots)] | some z in array.concat(w.fails, _walk_stop(w))], [z | some e in _walked_tally_items(subj, y, w); some z in _m_tally_item(f, e, roots)])
	x[0] == st
]

_m_cond_root_texts(subj, c) := _once([x[1] | some x in _m_cond_root_said(subj, c)])

_m_cond_root_said(subj, c) := _once([[st, m] |
	undecided := _undecided_paths(subj, c)
	ys := {y | some y in (_walked_tallies(c) | _whose_sums(subj, c)); not y[_basic_form(y)] in undecided}
	reads := [[p, _root_state(subj, c, p, set())] | some p in sort(_root_reads(c) | undecided)]
	some st in _cause_precedence
	some m in array.concat(
		[m | some [p, s] in reads; s == st; m := _m_for_root_text(subj, c, p, st)],
		_m_walked_tally_texts(subj, ys, st),
	)
]) if _tally_root_line(c)

else := _m_root_said_all(subj, c)

_m_root_said_all(subj, c) := [[st, m] |
	states := _named_root_states(subj, c)
	ys := _walked_tallies(c)
	some st in _cause_precedence
	st in states
	some m in array.concat(_m_root_texts(subj, c, st), _m_walked_tally_texts(subj, ys, st))
]

_m_for_root_text(subj, c, p, st) := f.msg if {
	f := _tally_root_fault(subj, c, p)
} else := _message({"op": "compare", "left": _undecided_root(subj, c, p), "cmp": "gte", "right": {"literal": 0}}, subj, st) if {
	_undecided_root(subj, c, p)
} else := _m_isnt(_root_written_label(p), _root_keyed_value(subj, p), k) if k := _root_kind(subj, c, p)

else := _m_isnt(_root_label(p), v, _text_items_kind) if {
	_text_list_root(c, p)
	v := _root_value(subj, p)
	_text_items_state(v) == st
}

else := _message({"op": "present", "path": _as_subject_part(p)}, subj, st)

_root_reads(c) := {x |
	walk(c, [_, x])
	_m_off_path(x)
	not _presence_path(c, x)
	not _m_key_ref_failed(x)
	not _unbound_alias(x)
	not _walking_root(c, x)
	not _unbound_name_step(x)
}

_unbound_name_step(p) if {
	some step in p
	_name_step(step)
	not step.named_by in object.keys(object.get(input, "ergo/names", {}))
}

_walking_root(_, p) if {
	_builtin(p)
	_ref_walks(p)
}

_walking_root(c, p) if {
	object.get(c, "ergo/for", false) == true
	_list_cmp(c)
	not _one_right(c)
	_rpath(c.right) == p
	p[0] == _root_marker
	_rwalks(object.get(input, ["ergo/names", "ergo/subject"], null), array.slice(p, 1, count(p)))
}

_walking_root(c, p) if {
	walk(c, [_, y])
	is_object(y)
	_root_walk_node(y, p)
}

_root_walk_node(y, p) if {
	_rpath(object.get(y, "right", null)) == p
	_list_cmp(y)
	not _one_right(y)
	_root_walks(p)
}

_root_walk_node(y, p) if {
	some f in _tally_forms
	object.get(y, f, null) == p
	_walks_list_start(p)
}

_root_walk_node(y, p) if {
	some f in _tally_forms
	object.get(y, f, null) == p
	_root_walks(p)
	not is_array(object.get(input, ["ergo/names", "ergo/subject"], null))
}

_root_walks(p) if _rwalks(null, p)

_root_walks(p) if {
	_part_start(p)
	_part_of(p).old == false
	_rwalks(object.get(input, ["ergo/names", "ergo/subject"], null), p)
}

_walks_list_start(p) if {
	_list_start(p, null)
	count(p) > 1
	not _index_step(p[1])
}

_unbound_alias(p) if {
	_alias_start(p)
	not substring(p[0], 1, -1) in object.keys(object.get(input, "ergo/names", {}))
}

_presence_path(c, x) if {
	object.get(c, "op", "") in {"present", "missing"}
	c.path == x
}

_root_state(subj, c, p, lists) := "not_an_object" if {
	_input_one_root(c, p)
	is_array(data.ergo_document)
} else := _worst_of(_undecided_states(subj, _undecided_root(subj, c, p))) if {
	_undecided_root(subj, c, p)
} else := f.state if {
	f := _tally_root_fault(subj, c, p)
} else := "unusable" if {
	_root_kind(subj, c, p)
} else := "null" if {
	_text_list_root(c, p)
	_text_items_state(_root_value(subj, p)) == "null"
} else := _any_read_state(subj, _as_subject_part(p)) if {
	object.get(c, "ergo/for", false) == true
	not _builtin(p)
} else := _any_read_state(subj, p) if {
	object.get(c, "ergo/for", false) == true
	_has_field_step(p)
} else := _root_list_state(subj, p, lists)

_root_kind(subj, c, p) := _text_list_kind(_root_value(subj, p)) if {
	_text_list_root(c, p)
} else := "text" if {
	c.ignoring
	not _text_list_root(c, p)
	_side_root(c, p)
	not is_string(_root_value(subj, p))
} else := _m_right_kind(cmp, v) if {
	some f in _list_argument_keys
	object.get(c, f, null) == {"ref": p}
	not _ref_walks(p)
	_ref_state(p) == "value"
	v := _ref_read(p)
	cmp := _m_ref_cmp(c.op, f)
	not _list_right_usable(cmp, v)
} else := _m_right_kind(c.cmp, v) if {
	_list_cmp(c)
	not _one_right(c)
	_rpath(c.right) == p
	not _rwalking(subj, c.right)
	shown := _as_subject_part(p)
	_read_state(subj, shown) == "value"
	v := _value_at(subj, shown)
	not _list_right_usable(c.cmp, v)
} else := k if {
	c.op in _two_sided_ops
	not _list_cmp(c)
	_side_root(c, p)
	k := _m_right_needs(c, _root_keyed_value(subj, p))
} else := "a number" if {
	object.get(c, "ergo/for", false) == true
	_added_root(c, p)
	v := _root_keyed_value(subj, p)
	not is_number(v)
} else := "text" if {
	object.get(c, "ergo/for", false) == true
	_builtin(p)
	_keys_by(c, p)
	_ref_state(p) == "value"
	not is_string(_ref_read(p))
} else := "text" if {
	p in object.get(c, "ergo/keys", [])
	not is_string(_root_value(subj, p))
} else := _m_kind(w) if {
	object.get(c, "ergo/for", false) == true
	c.op == "equals"
	c.path == p
	w := _arg(c.value)
	w != null
	type_name(_root_value(subj, p)) != type_name(w)
} else := "a number" if {
	object.get(c, "ergo/for", false) == true
	c.op == "compare"
	c.cmp in _equality_cmps
	"within" in object.keys(c)
	c.left == p
	not is_number(_root_value(subj, p))
} else := _m_kind(w) if {
	object.get(c, "ergo/for", false) == true
	c.op == "compare"
	c.cmp in _equality_cmps
	not "within" in object.keys(c)
	c.left == p
	w := c.right.literal
	w != null
	type_name(_root_value(subj, p)) != type_name(w)
}

_added_root(c, p) if {
	some f in _compare_sides
	side := object.get(c, f, null)
	is_object(side)
	p in object.get(side, "add", [])
}

_keys_by(c, p) if {
	walk(c, [_, x])
	is_array(x)
	some step in x
	step == {"ref": p}
}

_key_root_texts(c) := array.concat(
	[_key_isnt_text(named[0], v) |
		some named in sort({[_ref_name(step.ref), step.ref] |
			walk(c, [_, x])
			is_array(x)
			some step in x
			_is_ref(step)
			_builtin(step.ref)
		})
		p := named[1]
		not _ref_walks(p)
		_ref_state(p) == "value"
		v := _ref_read(p)
		not is_string(v)
	],
	[_key_isnt_text(x[0], x[1]) | some x in _root_keys_unread(c); not x[1] in {null, _absent}],
)

_key_isnt_text(name, v) := _m_isnt(name, v, "text")

_key_root_said(c) := array.concat(
	[["unusable", t] | some t in _key_root_texts(c)],
	[_name_key_said(x) | some x in _root_keys_unread(c); x[1] in {null, _absent}],
)

_name_key_said([n, null]) := ["null", concat("", [n, " is null"])]

_name_key_said([n, v]) := ["absent", concat("", [n, " is missing"])] if v == _absent

_name_key_said([n, v]) := ["unusable", _key_isnt_text(n, v)] if not v in {null, _absent}

_walk_key_texts(check, r) := _once([m |
	some c in _key_conds(check, r)
	some m in _key_root_texts(c)
])

_walk_key_said(check, r) := _once([x |
	some c in _key_conds(check, r)
	some x in _key_root_said(c)
])

_walk_key_msgs(check, subj, r) := _m_root_sorted(_once(array.concat(_walk_key_texts(check, r), _walk_root_msgs(check, subj))))

_walk_key_root_clauses(check, subj, r) := _m_said_clauses(_m_said_sorted(array.concat(_walk_key_said(check, r), _walk_root_said(check, subj))))

_key_beats_roots(check, subj) if {
	not _walk_root_flaw(check, subj) in _root_read_flaws
	not _leaf_root_flaw(check, subj) in _root_read_flaws
}

_key_conds(check, r) := array.concat(object.get(check, "whose", []), [x | x := object.get(check, "check", null); is_object(x)]) if {
	r.empty == true
} else := [c | some item in object.get(check, "items", []); some c in object.get(item, "whose", [])] if {
	not "empty" in object.keys(r)
} else := []

_text_leaf_flawed(check, subj) := [c | some c in _text_leaf_conds(check); _text_leaf_broken(subj, c)]

_text_leaf_broken(subj, c) if {
	some p in _root_reads(c)
	_text_list_root(c, p)
	v := _root_value(subj, p)
	is_array(v)
	_text_items_state(v)
}

_text_leaf_broken(_, c) if {
	_walk_roots_on
	some p in _text_walked_paths(c)
	_walked_root_states_at(c, p) & _failed_read_states != set()
}

_text_list_root(c, p) if {
	c.ignoring
	c.op in _membership_ops
	c.values == {"ref": p}
	not _ref_walks(p)
}

_text_list_root(c, p) if {
	c.ignoring
	_list_cmp(c)
	c.cmp in _membership_ops
	_rpath(c.right) == p
}

_text_walked_root(x, p) if _text_walked_ref(x, p)

_text_walked_paths(c) := {p |
	c.ignoring
	some p in array.concat([c.values.ref | _is_ref(object.get(c, "values", null))], [_rpath(c.right) | c.op == "compare"; c.cmp in _membership_ops; _rpath(c.right)])
	_walk_outside(p)
	_walking_root(c, p)
	_text_walked_root(c, p)
}

_side_root(c, p) if c.right == p

_side_root(c, p) if c.right == {"ref": p}

_side_root(c, p) if c.left == p

_side_root(c, p) if {
	c.op in _membership_ops
	c.path == p
}

_root_value(subj, p) := _ref_read(p) if {
	_builtin(p)
	_ref_state(p) == "value"
} else := _value_at(subj, shown) if {
	not _builtin(p)
	shown := _as_subject_part(p)
	_read_state(subj, shown) == "value"
}

_root_keyed_value(subj, p) := _root_value(subj, [_tally_key(s) | some s in p])

_root_label(p) := _ref_name(p) if _builtin(p)

else := _input_name(_as_subject_part(p))

_root_list_state(subj, p, lists) := _any_read_state(subj, array.slice(shown, 0, i)) if {
	p in lists
	not _builtin(p)
	shown := _as_subject_part(p)
	i := min({j | some j in numbers.range(1, count(shown)); _any_read_state(subj, array.slice(shown, 0, j)) in _failed_read_states})
} else := _root_read_state(subj, p)

_root_read_state(subj, p) := _worst_of(states) if {
	states := {_key_state(v) |
		some step in p
		_field_step(step)
		_from_root(step)
		v := object.get(_fb({}, step), _fk(step), _absent)
		not is_string(v)
	}
	count(states) > 0
} else := _root_keyed_state(resolved) if {
	some step in p
	_field_step(step)
	_from_root(step)
	resolved := [_root_key_seg(seg) | some seg in p]
	not _has_field_step(resolved)
} else := "" if {
	some step in p
	_field_step(step)
	_from_root(step)
} else := _ref_state([_ref_key_seg(seg) | some seg in p]) if {
	_builtin(p)
	some seg in p
	_keyed_ref_seg(seg)
} else := _ref_state(p) if _builtin(p)

else := _any_read_state(subj, _as_subject_part(p))

_ref_key_seg(seg) := _ref_read(seg.ref) if _is_ref(seg)

else := _bound_name_key(seg) if _bound_name_key(seg)

else := seg

_keyed_ref_seg(seg) if _is_ref(seg)

_keyed_ref_seg(seg) if _bound_name_key(seg)

_bound_name_key(seg) := v if {
	_name_step(seg)
	v := input["ergo/names"][seg.named_by]
	is_string(v)
}

_root_key_seg(seg) := _fb({}, seg)[_fk(seg)] if {
	_field_step(seg)
	_from_root(seg)
} else := _ref_key_seg(seg)

_root_keyed_state(p) := _ref_state(p) if _builtin(p)

else := _any_read_state(object.get(input, ["ergo/names", "ergo/subject"], null), _as_subject_part(p))

_walk_root_flaw(check, subj) := _worst_of(states) if {
	states := ({fl | some c in array.concat(_walk_root_conds(check), _text_leaf_flawed(check, subj)); fl := _root_read_flaw(subj, c); fl != ""} | {x[0] | some x in _for_root_keys_said(check)}) | {x[0] | some x in _for_keyed_roots_said(check, subj)}
	count(states) > 0
} else := "value" if {
	some c in _walk_whose_conds(check)
	_root_read_flaw(subj, c) == "value"
} else := "value" if {
	_walk_roots_on
	some c in _for_sentence_conds(check)
	_root_read_flaw(subj, c) == "value"
} else := ""

_walk_root_conds(check) := array.concat(_walk_whose_conds(check), _for_sentence_conds(check))

_text_leaf_conds(check) := [c] if {
	c := object.get(check, "check", null)
	is_object(c)
	c.ignoring
	some p in _root_reads(c)
	_text_list_root(c, p)
} else := [c] if {
	_walk_roots_on
	c := object.get(check, "check", null)
	is_object(c)
	c.ignoring
	_text_walked_paths(c) != set()
} else := []

_walk_whose_conds(check) := array.concat(array.concat(_marked_whose(object.get(check, "whose", [])), _for_line_whose_conds(check)), _for_nested_conds(check))

_for_line_whose_conds(check) := [object.union(c, {"ergo/whose": true}) | check.op == "for"; some item in check.items; some c in object.get(item, "whose", [])]

_for_nested_conds(check) := [c |
	check.op == "for"
	some sentence in check.checks
	walk(sentence, [path, cs])
	count(path) > 0
	path[count(path) - 1] == "whose"
	some c in cs
]

_for_sentence_conds(check) := [_for_root_form(x, path) |
	check.op == "for"
	some sentence in check.checks
	walk(sentence, [path, x])
	is_object(x)
	is_string(object.get(x, "op", null))
	not "whose" in path
	_for_read_once(x, path)
]

_for_read_once(x, path) if {
	not x.op in {"every", "some", "all_of", "sentence_any_of"}
	not "check" in path
}

_for_read_once(_, path) if {
	count(path) > 0
	path[count(path) - 1] == "check"
	not "check" in array.slice(path, 0, count(path) - 1)
}

_for_root_form(x, path) := object.union(x, {"ergo/for": true}) if "check" in path

else := object.union(r, {"ergo/keys": _for_root_keys(r)}) if {
	r := object.union(x, object.union(object.union({"ergo/for": true}, {f: _for_rooted_part(x[f]) | some f in _ref_fields; f in object.keys(x)}), {f: {"ref": _root_fields(x[f].ref)} | some f in _list_argument_keys; _is_ref(object.get(x, f, null))}))
}

_for_rooted_part(p) := object.union(p, {"add": [_for_rooted_add_term(t) | some t in p.add]}) if {
	is_object(p)
	is_array(object.get(p, "add", null))
}

else := _for_rooted_term(p)

_for_rooted_add_term(t) := object.union(t, _for_rooted_term(t)) if is_object(t)

else := _for_rooted_term(t)

_for_rooted_term(p) := _rooted_side(p) if is_array(p)

else := object.union(object.remove(p, ["whose"]), {f: _rooted_side(p[f]) | some f in _tally_forms; is_array(object.get(p, f, null))}) if is_object(p)

else := p

_for_root_keys(x) := sort({k |
	walk(x, [at, p])
	not "whose" in at
	is_array(p)
	_for_keyed_path(at, p)
	some step in p
	k := _for_root_key(step)
})

_for_keyed_path(_, p) if _alias_start(p)

_for_keyed_path(at, _) if at[count(at) - 1] in _tally_forms

_for_root_key(step) := [_root_marker, _fk(step)] if {
	_field_step(step)
	step.root == true
}

_for_root_key(step) := [concat("", ["$", step.named_by])] if {
	_name_step(step)
	not startswith(step.named_by, "$")
}

_tally_root(c, p) if {
	some y in _line_tallies(c)
	some g in _tally_forms
	object.get(y, g, null) == p
}

_tally_root_line(c) if object.get(c, "ergo/for", false) == true

_tally_root_line(c) if object.get(c, "ergo/whose", false) == true

_line_tallies(c) := [y |
	_tally_root_line(c)
	some f in _compare_sides
	side := object.get(c, f, null)
	is_object(side)
	some y in array.concat([side], [t | some t in object.get(side, "add", []); is_object(t)])
	is_object(y)
]

_tally_list_root(c, p) if {
	some y in _line_tallies(c)
	some g in _tally_forms
	object.get(y, g, null) == p
	object.get(y, "member", false) != true
}

_tally_ends_in_list(c, p) if _tally_list_root(c, p)

else := false

_tally_root_fault(subj, c, p) := [x | some x in _tally_steps(subj, _as_subject_part(p), _tally_ends_in_list(c, p)); not x.go][0] if {
	_tally_root(c, p)
	p[0] == _root_marker
} else := {"state": "unusable", "msg": _m_isnt(_tally_root_label(c, p, keyed), v, k)} if {
	_tally_root(c, p)
	keyed := [_tally_key(s) | some s in p]
	v := _root_value(subj, keyed)
	k := _tally_kind(v, true, _tally_ends_in_list(c, p))
}

_tally_root_label(c, p, keyed) := _root_written_label(p) if {
	object.get(c, "ergo/whose", false) == true
} else := _root_label(keyed)

_root_written_label(p) := concat("", array.concat([_root_label(array.slice(p, 0, i))], [_step_name(j, p[j]) | some j in numbers.range(i, count(p) - 1)])) if {
	i := min({j | some j, s in p; _tally_key(s) != s})
	i > 0
} else := _root_label(p)

_tally_steps(subj, shown, list_end) := [_tally_step(subj, array.slice(keyed, 0, j), list_end, j == count(keyed)) | some j in numbers.range(2, count(keyed))] if {
	keyed := [_tally_key(s) | some s in shown]
}

_tally_key(s) := k if {
	_is_ref(s)
	k := _ref_shown(s.ref)
	is_string(k)
} else := k if {
	_field_step(s)
	_from_root(s)
	k := _field_step_key(null, s)
} else := s

_tally_step(subj, pre, list_end, last) := {"state": "", "go": false} if {
	not type_name(pre[count(pre) - 1]) in {"string", "number"}
} else := {"state": st, "msg": concat("", [_input_name(pre), " is ", _m_state_word(st)]), "go": false} if {
	st := _any_read_state(subj, pre)
	st in _no_value_states
} else := {"state": "", "go": false} if {
	is_array(_value_at(subj, pre))
	_tally_walks_list(last, list_end)
} else := {"state": "unusable", "msg": _m_isnt(_input_name(pre), v, k), "go": false} if {
	v := _value_at(subj, pre)
	k := _tally_kind(v, last, list_end)
} else := {"state": "", "go": false} if last

else := {"state": "", "go": true}

_tally_walks_list(false, _)

_tally_walks_list(_, true)

_tally_kind(v, last, list_end) := "an object" if {
	list_end == false
	last == true
	not is_object(v)
} else := "a list or an object" if not type_name(v) in _list_or_object_types

else := "a list" if {
	is_object(v)
	last == true
	list_end == true
}

_walk_count_conds(check) := [c |
	check.op == "for"
	some sentence in check.checks
	walk(sentence, [_, x])
	is_object(x)
	_m_tally_side(x)
	some c in object.get(x, "whose", [])
]

_walk_root_msgs(check, subj) := _m_root_sorted(_once([x[1] | some x in _walk_root_said(check, subj)]))

_walk_root_clauses(check, subj) := _m_said_clauses(_m_said_sorted(_walk_root_said(check, subj)))

_for_root_keys_said(check) := _once([_name_key_said(x) | some c in array.concat(_for_nested_conds(check), _for_line_whose_conds(check)); some x in _root_keys_unread(c)])

_for_keyed_roots_said(check, subj) := [[f.cause, f.text] | some f in _keyed_root_faults(subj, _keyed_whose_conds(check))] if not _unreadable_input

else := []

_keyed_whose_conds(check) := array.concat(_for_line_whose_conds(check), [_keyed_walk_cond(c) | check.op in _walk_ops; some c in object.get(check, "whose", [])])

_keyed_walk_cond(c) := object.remove(c, ["right"])

_keyed_root_faults(subj, whose) := _once([x[2] | some x in sort([[i, f.text, f] |
	some c in whose
	some p in _keyed_cond_paths(c)
	_keyed_root_path(p)
	f := _keyed_root_fault(subj, p)
	some i, st in _cause_precedence
	st == f.cause
])])

_keyed_cond_paths(c) := [object.get(c, "left", null), object.get(c, "right", null)] if object.get(c, "op", null) in {"compare", "compare_time"}

else := [c.path] if is_array(object.get(c, "path", null))

else := []

_keyed_root_path(p) if {
	is_array(p)
	_keyed_off_start(p)
	k := _keyed_item_at(p)
	k > 1
	every step in array.slice(p, 1, k) {
		_keyed_read_before(step)
	}
}

_keyed_read_before(step) if is_string(step)

_keyed_read_before(step) if {
	_field_step(step)
	_from_root(step)
	is_string(object.get(_fb({}, step), _fk(step), null))
}

_keyed_read_before(step) if {
	_is_ref(step)
	_ref_state(step.ref) == "value"
	is_string(_ref_read(step.ref))
}

_keyed_read_before(step) if {
	_name_step(step)
	is_string(object.get(object.get(input, "ergo/names", {}), step.named_by, null))
}

_keyed_plain_end(p) := min({i | some i, step in p; i > 0; not is_string(step)})

_keyed_off_start(p) if _part_start(p)

_keyed_off_start(p) if _starts_at_name(p)

_keyed_off_start(p) if _builtin(p)

_keyed_root_fault(subj, p) := fs[0] if {
	k := _keyed_plain_end(p)
	fs := [f | some j in numbers.range(2, _keyed_item_at(p)); f := _keyed_prefix_fault(subj, p, j, k)]
	count(fs) > 0
}

_keyed_prefix_fault(subj, p, j, k) := {"cause": st, "text": _name_key_said([_input_name(_keyed_named(p, j, k, st)), _keyed_state_value[st]])[1]} if {
	shown := _as_subject_part(array.slice(p, 0, j))
	st := _any_read_state(subj, shown)
	st in {"absent", "null"}
} else := {"cause": "unusable", "text": _m_isnt(_input_name(shown), v, "an object")} if {
	shown := _as_subject_part(array.slice(p, 0, j))
	_any_read_state(subj, shown) == "value"
	v := _value_at(subj, shown)
	not is_object(v)
}

_keyed_state_value := {"absent": _absent, "null": null}

_keyed_named(p, j, k, st) := _as_subject_part(array.slice(p, 0, k)) if {
	st == "absent"
	j <= k
	_builtin(p)
} else := _as_subject_part(array.slice(p, 0, j))

_walk_root_said(check, subj) := _once(array.concat(
	array.concat(array.concat(_for_root_keys_said(check), _for_keyed_roots_said(check, subj)), [[y[1], y[0]] | some y in sort([[x[1], x[0]] | some c in _walk_count_conds(check); some x in array.concat(_m_root_said_all(subj, c), _m_cond_walked_said(c)); x[0] in _no_value_states; startswith(x[1], "$")])]),
	array.concat(
		[x |
			some c in array.concat(_walk_whose_conds(check), _text_leaf_flawed(check, subj))
			some x in array.concat(_m_cond_root_said(subj, c), _m_cond_walked_said(c))
		],
		[x |
			some c in _for_sentence_conds(check)
			some x in array.concat(_m_cond_root_said(subj, c), _m_walked_root_said(c))
		],
	),
))

_m_cond_walked_texts(c) := [x[1] | some x in _m_cond_walked_said(c)]

_m_cond_walked_said(c) := [[cause, t] |
	walk(c, [_, x])
	is_object(x)
	_list_phrase(x)
	some cause in array.concat(_value_fault_cause_list, ["value"])
	t := _m_walked_root_text(x, cause)
]

_m_walked_root_texts(c) := _m_cond_walked_texts(c) if _walk_roots_on

else := []

_m_walked_root_said(c) := _m_cond_walked_said(c) if _walk_roots_on

else := []

_leaf_root_flaw(check, subj) := fl if {
	check.op in _walk_ops
	is_object(object.get(check, "check", null))
	paths := [p | some p in _m_root_paths(check.check); not _walking_root(check.check, p)]
	count(paths) > 0
	fl := _root_read_flaw(subj, {"paths": paths})
	fl != ""
} else := "unusable" if {
	check.op in _walk_ops
	is_object(object.get(check, "check", null))
	check.check.op in {"compare", "compare_time", "in", "not_in", "includes", "excludes", "matches_any", "not_matches_any"}
	_leaf_may_root(check.check)
	some p in _root_reads(check.check)
	_root_kind(subj, check.check, p)
} else := _worst_or_value(states) if {
	_walk_roots_on
	check.op in _walk_ops
	is_object(object.get(check, "check", null))
	states := _walked_root_states(check.check)
	count(states) > 0
} else := ""

_leaf_may_root(c) if not _leaf_without_roots(c)

_leaf_without_roots(c) if {
	not _list_cmp(c)
	every f in ["right", "values", "patterns"] {
		not type_name(object.get(c, f, null)) in _list_or_object_types
	}
	object.get(c, "ergo/for", false) != true
}

_leaf_root_clauses(check, flaw) := _m_said_clauses([[flaw, m] | some m in _leaf_root_msgs(check, flaw)])

_leaf_root_msgs(check, flaw) := [m] if {
	m := _m_root_alone(check.check, flaw)
	is_string(m)
}

_rooted_row(check, subj, r) := object.union(object.remove(a, ["other_roots"]), {"cause": _worst_or_value({flaw, a.cause}), "inputs": r.inputs, "failed": a.failed, "root_msgs": _with_roots(ps, ms), "ergo/alone_items": [p | some p in ps; not p.text in {m.text | some m in ms}]}) if {
	check.op != "for"
	not _walk_keyed(check)
	_items_judged_alone(subj, check)
	not _walk_list_fails(r)
	flaw := _walk_root_flaw(check, subj)
	flaw != ""
	ms := _walk_root_clauses(check, subj)
	ms != []
	a := _alone_read(check, subj)
	ps := _walk_parts(check, subj, a, a)
} else := object.union(object.remove(_rooted_main(check, subj, r), ["other_roots"]), {"cause": _worst_or_value({flaw, r.cause}), "root_msgs": _with_roots(_walk_parts(check, subj, r, r), ms)}) if {
	check.op != "for"
	_walk_list_fails(r)
	not _empty_beside_text_leaf(check, subj, r)
	not _walk_keyed(check)
	flaw := _walk_root_flaw(check, subj)
	flaw != ""
	ms := _walk_root_clauses(check, subj)
	ms != []
} else := object.union(r, {"cause": _worst_or_value({flaw, r.cause}), "root_msgs": _with_roots(ps, ms), "ergo/alone_items": [_unrooted_text(t, ms) | some t in _walk_item_texts(ps, r)]}) if {
	r.cause in _value_fault_causes
	check.op != "for"
	not _walk_keyed(check)
	r.fails != []
	every f in r.fails {
		_path_through_item(f.item)
	}
	_walk_root_flaw(check, subj) == ""
	_step_refs(check.check) == set()
	not _walks_for_alias(check)
	flaw := _leaf_root_flaw(check, subj)
	flaw == "unusable"
	ms := _leaf_root_clauses(check, flaw)
	ms != []
	ps := _walk_parts(check, subj, r, r)
} else := object.union(m, {"root_msgs": _with_roots(_walk_parts(check, subj, r, r), m.root_msgs)}) if {
	_keys_beside_list(check, subj, r)
	m := _rooted_main(check, subj, r)
} else := _rooted_main(check, subj, r)

_walks_for_alias(check) if {
	is_string(check.path[0])
	_for_alias_step(check.path[0])
}

_unrooted_text(c, ms) := object.union(c, {"text": ""}) if c.text in {m.text | some m in ms}

else := c

_rooted_main(check, subj, r) := object.union(r, {"cause": _worst_of({x[0] | some x in said}), "failed": r.failed, "root_msgs": _walk_key_root_clauses(check, subj, r)}) if {
	r.cause in _not_failing_causes
	said := _walk_key_said(check, r)
	said != []
	_key_beats_roots(check, subj)
} else := object.union(r, object.union(object.union({"cause": flaw, "failed": _rooted_kept(check, subj, r)}, {"root_msgs": ms | ms := _m_said_clauses(_m_said_sorted(said.all)); ms != []}), said.kept)) if {
	flaw := _walk_root_flaw(check, subj)
	flaw != ""
	_rooted_cause_said(check, subj, r, flaw)
	said := _root_said_kept(check, subj)
} else := object.union(r, object.union({"cause": flaw, "failed": []}, {"root_msgs": ms | ms := _leaf_root_clauses(check, flaw); ms != []})) if {
	r.cause in _not_failing_causes
	flaw := _leaf_root_flaw(check, subj)
	flaw != ""
} else := object.union(r, object.union({"other_roots": ms | ms := _m_said_clauses(_m_said_sorted(said.all)); ms != []}, said.kept)) if {
	not r.cause in _not_failing_causes
	said := _root_said_kept(check, subj)
} else := r

_keys_beside_list(check, subj, r) if {
	r.cause == "value"
	_walk_key_said(check, r) != []
	_key_beats_roots(check, subj)
}

_rooted_cause_said(_, _, r, flaw) if r.cause in {"satisfied", "value", flaw}

_rooted_cause_said(check, subj, r, flaw) if {
	_worst_of({flaw, r.cause}) == flaw
	r.fails != []
	some c in array.concat(_walk_root_conds(check), [object.get(check, "check", {})])
	c.ignoring
	ms := _walk_root_msgs(check, subj)
	every f in r.fails {
		f.msg in ms
	}
}

_root_said_kept(check, subj) := {"all": parts.all, "kept": {"ergo/root_said": parts.said}} if {
	check.op == "for"
	parts := _for_said_parts(check, subj)
} else := {"all": _walk_root_said(check, subj), "kept": {}}

_parts_ahead(parts, r) := _with_roots(parts, r.other_roots) if "other_roots" in object.keys(r)

else := parts

_walk_list_fails(r) if {
	r.cause != "satisfied"
	r.failed != []
	r.fails != []
	every f in r.fails {
		not _path_through_item(f.item)
	}
}

_path_through_item(path) if {
	some step in path
	is_number(step)
}

_walk_keyed(check) if {
	some c in _walk_whose_conds(check)
	walk(c, [_, x])
	is_array(x)
	some step in x
	_key_step(step)
	not _subject_key_step(step)
}

_key_step(step) if _is_ref(step)

_key_step(step) if _name_step(step)

_key_step(step) if _field_step(step)

_rooted_failed(r) := [] if r.cause in _not_failing_causes

else := r.failed

_rooted_kept(check, subj, r) := [] if {
	_text_leaf_flawed(check, subj) != []
	_ = r
}

else := _rooted_failed(r)

_empty_beside_text_leaf(check, subj, r) if {
	_text_leaf_flawed(check, subj) != []
	every f in r.fails {
		f.cause == "value"
	}
}

_item_keyed(p) if {
	some step in p
	_field_step(step)
	not _from_root(step)
}

_items_judged_alone(subj, side) if {
	some c in object.get(side, "whose", [])
	flaw := _root_read_flaw(subj, c)
	flaw != ""
	_root_stand_in(c) != c
	not _root_said_alone(c, flaw)
}

_root_said_alone(c, flaw) if {
	flaw in _root_read_flaws
	not c.op in {"in", "compare", "compare_time"}
}

_items_judged_alone(subj, side) if _text_leaf_flawed(side, subj) != []

_whose_alone(subj, side) := object.union(side, {"whose": [_root_stand_in(c) | some c in side.whose]}) if {
	_items_judged_alone(subj, side)
	_text_leaf_flawed(side, subj) == []
} else := object.union(object.remove(side, ["check"]), {"whose": [_root_stand_in(c) | some c in side.whose], "check": _text_stand_in(side.check)}) if _items_judged_alone(subj, side)

else := side

_root_stand_in(c) := _typed_stand_in(c.cmp, c.left) if {
	c.op == "compare"
	c.cmp in (_all_cmps | _pattern_ops)
	is_array(c.right)
	_walk_outside(c.right)
	not _stand_in_keyed(c.right)
	is_array(c.left)
	not _walk_outside(c.left)
} else := object.union(c, {"cmp": "eq", f: c[g]}) if {
	c.op == "compare"
	some f in _compare_side_list
	_stand_in_side(c.cmp, f)
	is_array(c[f])
	_walk_outside(c[f])
	not _stand_in_keyed(c[f])
	some g in _compare_side_list
	g != f
	is_array(c[g])
	not _walk_outside(c[g])
} else := object.union(c, {f: {"literal": _stand_in_value[c.op]}}) if {
	c.op in {"compare", "compare_time"}
	c.cmp in {"gt", "gte", "lt", "lte"}
	some f in _compare_side_list
	is_array(c[f])
	_walk_outside(c[f])
	some g in _compare_side_list
	g != f
	is_array(c[g])
	not _walk_outside(c[g])
} else := _typed_stand_in(c.op, c.path) if {
	some f in ["values", "patterns"]
	_is_ref(object.get(c, f, null))
	c.op in (_contain_ops | _pattern_ops)
	is_array(c.path)
	not _walk_outside(c.path)
} else := object.union({"op": "compare", "cmp": "eq", "left": c.path, "right": c.path}, object.filter(c, {"ignoring"})) if {
	some f in ["values", "patterns"]
	_is_ref(object.get(c, f, null))
	c.op in (_list_phrase_ops | _single_contain_ops)
	is_array(c.path)
	not _walk_outside(c.path)
} else := c

_text_stand_in(c) := {"op": "in", "path": c.left, "values": [""], "ignoring": c.ignoring} if c.op == "compare"

else := {"op": "in", "path": c.path, "values": [""], "ignoring": c.ignoring}

_stand_in_side(cmp, _) if cmp in {"eq", "ne", "in", "includes"}

_stand_in_side(cmp, "right") if cmp in _list_cmps

_stand_in_keyed(p) if {
	some step in p
	_key_step(step)
	not _subject_key_step(step)
}

_subject_key_step(step) if {
	_field_step(step)
	_from_root(step)
	subject := _fb({}, step)
	is_object(subject)
	object.get(subject, _fk(step), _absent) != null
}

_alone_read(check, subj) := object.union(a, {
	"cause": _worst_of({f.cause | some f in failed}),
	"failed": failed,
	"fails": [f | some f in object.get(a, "fails", []); f.cause in _failed_read_states],
	"empty": false,
}) if {
	a := _walk_read_row(object.union(_whose_alone(subj, check), {"op": "every"}), subj)
	failed := [f | some f in a.failed; f.cause in _failed_read_states]
	failed != []
}

_walk_row(check, subj) := object.union(r, {"other_roots": _walk_parts(check, subj, {"ergo/key_texts": true}, r)}) if {
	r := _key_item_row(check, subj)
} else := object.union(r, {"cause": _worst_of(_key_item_flaws(check) | {r.cause}), "other_roots": _walk_parts(check, subj, {"ergo/key_texts": true}, r)}) if {
	r := _key_list_fail_row(check, subj)
} else := object.union(raw, {"cause": "unusable", "failed": a.failed, "root_msgs": _with_roots(ps, ms), "ergo/alone_items": [p | some p in ps; not p.text in {m.text | some m in ms}]}) if {
	_walk_flawed(check)
	not _unreadable_input
	not _walk_keyed(check)
	_m_walk_blocked(subj, check) == []
	_walk_root_flaw(check, subj) != ""
	ms := _walk_root_clauses(check, subj)
	ms != []
	_items_judged_alone(subj, check)
	raw := _walk_read_row(check, subj)
	not _walk_list_fails(raw)
	a := _alone_read(check, subj)
	ps := _walk_parts(check, subj, a, a)
} else := object.union(r, {"cause": "unusable", "failed": [], "root_msgs": _with_roots(_walk_parts(check, subj, raw, raw), ms)}) if {
	_walk_flawed(check)
	not _unreadable_input
	raw := _walk_read_row(check, subj)
	_walk_list_fails(raw)
	not _empty_beside_text_leaf(check, subj, raw)
	not _walk_keyed(check)
	_m_walk_blocked(subj, check) == []
	_walk_root_flaw(check, subj) != ""
	_walk_root_msgs(check, subj) != []
	r := object.union(raw, {"cause": "unusable", "failed": []})
	ms := _walk_message(check, subj, r, r)
	ms != []
} else := object.union(r, {"root_msgs": ms | ms := _walk_message(check, subj, r, r); ms != []}) if {
	_walk_flawed(check)
	r := object.union(_walk_read_row(check, subj), {"cause": "unusable", "failed": []})
} else := {"cause": "not_an_object", "inputs": [], "failed": []} if {
	not _off_subject(check.path)
	not _reads_subject(check.path)
	not _list_start(check.path, subj)
	not is_object(subj)
} else := _walk_rooted(check, subj, _walk_read_row(check, subj))

_list_start(path, subj) if {
	_subject_part(path)
	_part_of(path).n == 0
	is_array(_start_of(subj, path))
}

_walk_rooted(check, subj, r) := _rooted_row(check, subj, r) if _walk_keyed(check)

else := _worse_root(check, subj, _rooted_row(check, subj, r))

_walk_flawed(check) if _param_broken(check, set())

_walk_flawed(_) if _unreadable_input

_walk_read_row(check, subj) := _key_listed({"cause": state, "inputs": _merged_inputs(array.concat([{"name": _path_name(p), "value": [], "locations": [], "ergo/outcome": _outcome_word(state)}], _walk_side_inputs(subj, check))), "failed": _walk_failed(state, _null_prefix_fails({"path": p}, subj), p)}, subj, p, object.get(check, "if_any", false) == true) if {
	p := _walk_read_path(check)
	state := _walk_list_state(subj, p)
	not _walk_keys({"path": p}, subj)
}

_walk_field_source(check) := {"from": "alias", "path": [check.field.path[0]], "steps": array.slice(check.field.path, 1, count(check.field.path))} if {
	_named(check.field.path)
	not _builtin(check.field.path)
	not _part_start(check.field.path)
} else := {"from": "item", "path": check.path, "steps": check.field.path} if check.field

_walk_read_path(check) := array.concat(src.path, _s_steps_after(src.steps)) if {
	src := _walk_field_source(check)
	src.from == "item"
} else := check.path

_walk_read_row(check, subj) := {"cause": cause, "inputs": inputs, "failed": failed, "fails": fails, "empty": _walk_none(listed, cause)} if {
	keys := _walk_keys(check, subj)
	_walk_keys({"path": _walk_read_path(check)}, subj)
	listed := _walk(_walk_start(check, subj), keys, check.if_any == true)
	a := _walk_along(check, subj, listed)
	w := a.w
	judged := a.judged
	fails := array.concat(array.concat(w.fails, [j.failure | some j in judged; j.failure != null]), _walk_stop(w))
	cause := _walk_cause(check, w, judged, fails)
	failed := _walk_failed(cause, fails, check.path)
	inputs := _merged_inputs(_walk_row_inputs(check, subj, listed, w, judged))
}

_walk_row_inputs(check, subj, listed, _, _) := array.concat(_walk_inputs(check, listed), _walk_side_inputs(subj, check)) if not check.field

_walk_row_inputs(check, subj, listed, w, judged) := array.concat(array.concat(_walk_inputs(check, listed), _walk_side_inputs(subj, check)), _walk_field_inputs(check, w, _walk_copies_kept(check, w, judged))) if check.field

_walk_copies_kept(check, w, _) := _walk_judged(object.remove(check, ["distinct"]), w) if object.get(check, "distinct", false) == true

_walk_copies_kept(check, _, judged) := judged if object.get(check, "distinct", false) != true

_walk_along(check, subj, listed) := {"w": w, "judged": _walk_judged(check, w)} if {
	check.field
	n := max(listed.walked)
	j := _walk_judged(object.remove(check, ["distinct"]), listed)
	ks := {e.i | some k, e in listed.items; j[k].kept; j[k].decided}
	found := _walk_kept(_walk_start(check, subj), _walk_keys({"path": _walk_read_path(check)}, subj), check.if_any == true, n, ks)
	src := _walk_field_source(check)
	w := object.union(found, {"items": [x | some e in listed.items; some x in _walk_along_items(e, ks, found, _walk_along_from(src, subj))]})
} else := {"w": listed, "judged": _walk_judged(check, listed)}

_walk_along_items(e, ks, _, _) := [e] if not e.i in ks

_walk_along_items(e, ks, found, from) := [object.union(x, from) | some x in found.items; array.slice(x.i, 0, count(e.i)) == e.i] if e.i in ks

_walk_along_from(src, _) := {"along": true} if src.from == "item"

_walk_along_from(src, subj) := {"along": true, "r": p, "v": object.get({"v": _start_of(subj, p)}, array.concat(["v"], src.steps), _absent), "alias_at": _joined(_start_at(p), src.steps)} if {
	src.from == "alias"
	p := array.concat(src.path, src.steps)
}

default _walk_none(_, _) := false

_walk_none(w, cause) if {
	w.items == []
	cause in _not_failing_causes
}

_walk_side_inputs(subj, check) := array.concat(_conds_named_inputs(subj, array.concat([check.check], check.whose)), _input_ref_inputs(array.concat([check.check], check.whose))) if _walk_list_ref(check)

else := _conds_named_inputs(subj, array.concat([check.check], check.whose))

_conds_named_inputs(subj, conds) := _conds_named_inputs_but(subj, conds, set())

_conds_named_inputs_but(subj, conds, skip) := array.concat(array.concat(_named_inputs(subj, paths), _field_named_inputs(subj, paths)), [x[1] | some x in reads]) if {
	per := [_listed_reads(subj, [c]) | some c in conds]
	reads := {x | some xs in per; some x in xs; not x[0] in skip}
	paths := [p | some i, c in conds; listed := {x[0] | some x in per[i]}; some p in _condition_paths(c); not p in listed; not p in skip]
}

_listed_reads(subj, conds) := {[c.right, {"name": w.name, "value": w.value, "locations": w.locations}] |
	some c in conds
	_listed_right(subj, c)
	w := _rwalk(subj, c.right)
} | {[t[f], _tally_list_input(_tally(subj, t))] |
	some c in conds
	some side in _derived_sides(c)
	some t in _tally_parts(side)
	f := _basic_form(t)
	_listed_tally_path(subj, t[f])
}

_listed_tally_path(subj, p) if _listed_path(subj, p)

_listed_tally_path(subj, p) if {
	p[0] == "$$input"
	_rwalks(subj, p)
}

_listed_right(subj, c) if {
	_list_cmp(c)
	not _one_right(c)
	is_array(c.right)
	_listed_path(subj, c.right)
}

_listed_path(subj, p) if {
	_read_off_item(p)
	not _builtin(p)
	_rwalks(subj, p)
}

_walk_list_ref(check) if check.check.op in _right_ref_ops

_walk_list_ref(check) if {
	some c in check.whose
	c.op in _right_ref_ops
}

_walk_judged(check, w) := [_walk_judge(check, w, e, long) | some e in w.items] if {
	object.get(check, "distinct", false) != true
	long := _long_text(json.marshal([e.iv | some e in w.items]))
}

else := [_walk_copied(j, i, w, copies) | some i, j in judged; not i in copies.dropped] if {
	long := _long_text(json.marshal([e.iv | some e in w.items]))
	judged := [object.union({"decided": _walk_decided(check, e)}, _walk_judge(check, w, e, long)) | some e in w.items]
	vs := [e.v | some e in w.items]
	keys := _exact_keys(vs, json.marshal(vs))
	copies := _copies_of([[keys[i], i] | some i, j in judged; j.kept; j.decided; not _walk_marked(w.items[i].v)])
}

default _walk_decided(_, _) := false

_walk_decided(check, e) if {
	not check.field
	every c in check.whose {
		_focus_cause(c, e) in _not_failing_causes
	}
}

_copies_of(pairs) := {"dropped": {k | some g in groups; some k in array.slice(g, 1, count(g))}, "groups": {g[0]: g | some g in groups; count(g) > 1}} if {
	sorted := sort(pairs)
	starts := [j | some j, _ in sorted; _starts_group(sorted, j)]
	ends := array.concat([starts[g] | some g, _ in starts; g > 0], [count(sorted)])
	groups := [[x[1] | some x in array.slice(sorted, starts[g], ends[g])] | some g, _ in starts]
}

_walk_copied(j, i, w, copies) := object.union(j, {"failure": object.union(j.failure, {"ats": [_walk_at(w, w.items[k]) | some k in copies.groups[i]]})}) if {
	j.failure != null
	i in object.keys(copies.groups)
} else := j

_walk_condition_paths(check) := array.concat([p | some p in _condition_paths(check.check)], [p | some c in check.whose; some p in _condition_paths(c)])

_named_inputs(subj, paths) := [_path_input(subj, shown) |
	some p in paths
	_read_off_item(p)
	not _has_field_step(p)
	shown := _as_subject_part(p)
]

_field_named_inputs(subj, paths) := array.concat(
	[_path_input(subj, shown) |
		some p in paths
		_read_off_item(p)
		_has_field_step(p)
		not _root_read_fields(p)
		shown := _as_subject_part(_before_field_step(p))
		not _through_list(subj, shown)
	],
	[x |
		some p in paths
		_root_read_fields(p)
		some x in array.concat([_path_input(subj, _as_subject_part(p)) | not _alias_start(p); not _item_start(p)], [_path_input(subj, [f]) | some f in _own_key_fields(p)])
	],
)

_item_start(p) if {
	is_string(p[0])
	not startswith(p[0], "$")
}

_alias_start(p) if {
	is_string(p[0])
	startswith(p[0], "$")
	not startswith(p[0], "$$")
	not startswith(p[0], "${")
	not _parent_name(p[0])
}

_before_field_step(p) := array.slice(p, 0, min([j | some j, step in p; j > 0; _field_step(step)]))

_as_subject_part(p) := array.concat([_p_marker(m.alias, m.n, m.of, false)], array.slice(p, 1, count(p))) if {
	_part_start(p)
	m := _part_of(p)
	m.old == true
}

_as_subject_part(p) := p if not _old_part(p)

_old_part(p) if {
	_part_start(p)
	_part_of(p).old == true
}

_read_off_item(p) if _starts_at_name(p)

_read_off_item(p) if {
	_part_start(p)
	_part_of(p).of == null
}

_read_off_item(p) if p[0] == "$$input"

_walk_keys(check, subj) := _walk_member_keys(check, ks) if {
	_ := _start_of(subj, check.path)
	ks := _keys_in(subj, check.path)
}

_tally_walk(subj, side) := _walk(_walk_start({"path": p}, subj), _walk_keys(_tally_walked(side, p), subj), true) if {
	p := side[_basic_form(side)]
	not side.kept
}

_tally_walk(subj, side) := w if {
	side.kept
	p := side[_basic_form(side)]
	lw := _walk(_walk_start({"path": side.kept.path}, subj), _walk_keys({"path": side.kept.path}, subj), true)
	k := _tally_keep(side.kept, lw)
	w := _walk(object.union(_walk_start({"path": p}, subj), {"keep": [k.n, k.ks]}), _walk_keys(_tally_walked(side, p), subj), true)
}

_tally_walk(subj, side) := lw if {
	side.kept
	lw := _walk(_walk_start({"path": side.kept.path}, subj), _walk_keys({"path": side.kept.path}, subj), true)
	lw.walked == set()
}

_walk_member_keys(check, ks) := array.concat(ks, [_fm_mark]) if check.member == true

else := ks

_walk_start(check, subj) := {"c": _walk_root(check.path), "v": _walk_start_value(subj, check.path), "i": null, "iv": null, "r": [], "a": _walk_base(check.path)}

_walk_start_value(subj, path) := _start_of(subj, path) if not _params_null(path)

_walk_start_value(_, path) := _absent if _params_null(path)

_walk_base(path) := base if base := _start_at(path)

else := ""

_walk_at(w, e) := e.alias_at if "alias_at" in object.keys(e)

else := _joined(w.trail[0].a, array.slice(e.c, count(w.trail[0].c), count(e.c))) if not _walk_marked(e.v)

else := _pointer(w.trail[0].a, w.trail[0].v, array.slice(e.c, count(w.trail[0].c), count(e.c)))

_walk_locations(w) := [_walk_at(w, e) | some e in w.items]

_item_at(w, e) := _walk_at(w, e) if w.members == true

else := _pointer(w.trail[0].a, w.trail[0].v, array.slice(e.i, count(w.trail[0].c), count(e.i)))

_fail_locations(f) := f.ats if "ats" in object.keys(f)

else := [f.at] if "at" in object.keys(f)

else := []

_item_read_at(w, e, path) := _pointer(_item_at(w, e), e.iv, _resolved_prefix(e.iv, path))

_walk_root(path) := [path[0]] if _named(path)

_walk_root(path) := [] if not _named(path)

_walk(start, keys, if_any) := _walk_kept(object.remove(start, ["keep"]), keys, if_any, start.keep[0], start.keep[1]) if {
	start.keep
} else := _member_walk(start, keys, if_any) if {
	keys[count(keys) - 1] == _fm_mark
} else := _walk_kept(start, keys, if_any, -1, set())

_walk_kept(start, keys, if_any, n, ks) := {"items": items, "fails": fails, "walked": walked, "trail": trail} if {
	r0 := _walk_kept_level([start], keys, 0, if_any, start, n, ks)
	r1 := _walk_kept_level(r0.entries, keys, 1, if_any, start, n, ks)
	r2 := _walk_kept_level(r1.entries, keys, 2, if_any, start, n, ks)
	r3 := _walk_kept_level(r2.entries, keys, 3, if_any, start, n, ks)
	r4 := _walk_kept_level(r3.entries, keys, 4, if_any, start, n, ks)
	r5 := _walk_kept_level(r4.entries, keys, 5, if_any, start, n, ks)
	r6 := _walk_kept_level(r5.entries, keys, 6, if_any, start, n, ks)
	r7 := _walk_kept_level(r6.entries, keys, 7, if_any, start, n, ks)
	r8 := _walk_kept_level(r7.entries, keys, 8, if_any, start, n, ks)
	r9 := _walk_kept_level(r8.entries, keys, 9, if_any, start, n, ks)
	r10 := _walk_kept_level(r9.entries, keys, 10, if_any, start, n, ks)
	levels := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10]
	fails := [object.union(f, {"at": _pointer(start.a, start.v, array.slice(f.path, count(start.c), count(f.path))), "lv": _list_levels(start, f.path)}) | some r in levels; some f in r.fails]
	walked := {i | some i, r in levels; r.walked}
	items := [e | some e in r10.entries; e.i != null]
	trail := array.concat([start], [r.entries[0] | some i, r in levels; i < count(keys); count(r.entries) == 1])
}

_walk_kept_level(entries, keys, i, if_any, start, n, _) := _walk_level(entries, keys, i, if_any, start) if i != n

_walk_kept_level(entries, keys, i, if_any, start, n, ks) := object.union(r, {"entries": [e | some e in r.entries; e.i in ks]}) if {
	i == n
	r := _walk_level(entries, keys, i, if_any, start)
}

_walk_level(entries, keys, i, _, _) := {"entries": entries, "fails": [], "walked": false} if i > count(keys)

_walk_level(entries, keys, i, if_any, start) := {"entries": [_walk_step(e, keys, i, start) | some e in expanded], "fails": fails, "walked": walked} if {
	i <= count(keys)
	walked := _walks_here(entries, keys, i)
	expanded := [x | some e in entries; some x in _walk_expand(e, walked, i, start)]
	fails := [f | some e in entries; some f in _walk_expand_fail(e, walked, if_any, start)]
}

_walks_here(entries, keys, i) if {
	some e in entries
	is_array(e.v)
	i == count(keys)
} else if {
	some e in entries
	is_array(e.v)
	not is_number(keys[i])
} else := false

_walk_expand(e, false, _, _) := [e]

_walk_expand(e, true, i, start) := [{"c": array.concat(_walk_unaliased(e.c, i), [j]), "v": x, "i": array.concat(_walk_unaliased(e.c, i), [j]), "iv": x, "r": []} | some j, x in e.v] if {
	is_array(e.v)
	_ = start
}

_walk_expand(e, true, _, _) := [] if not is_array(e.v)

_walk_unaliased(c, i) := array.concat([_p_marker(m.alias, -1, m.of, m.old)], array.slice(c, 1, count(c))) if {
	_part_start(c)
	m := _part_of(c)
	m.n > 0
	i > 0
	i < m.n
}

_walk_unaliased(c, i) := c if not _walk_inside_part(c, i)

_walk_inside_part(c, i) if {
	_part_start(c)
	m := _part_of(c)
	m.n > 0
	i > 0
	i < m.n
}

_walk_expand_fail(_, false, _, _) := []

_walk_expand_fail(e, true, if_any, start) := [] if {
	_ = start
	is_array(e.v)
	_walk_empty_ok(e.v, if_any)
}

_walk_expand_fail(e, true, if_any, _) := [{"path": e.c, "item": e.c, "cause": "value", "value": [], "msg": ""}] if {
	e.v == []
	not _walk_empty_ok(e.v, if_any)
}

_walk_expand_fail(e, true, _, _) := [{"path": e.c, "item": e.c, "cause": _walk_state(e.v), "value": null, "msg": "a list"}] if {
	not is_array(e.v)
	_walk_marked(e.v)
}

_walk_expand_fail(e, true, _, _) := [{"path": e.c, "item": e.c, "cause": _walk_state(e.v), "value": e.v, "msg": "a list"}] if {
	not is_array(e.v)
	not _walk_marked(e.v)
}

_walk_empty_ok(v, _) if count(v) > 0

_walk_empty_ok(_, true)

_walk_step(e, keys, i, _) := e if i >= count(keys)

_walk_step(e, keys, i, start) := {"c": array.concat(e.c, [keys[i]]), "v": _walk_read(e.v, keys[i], e, start), "i": e.i, "iv": e.iv, "r": array.concat(e.r, [_walk_r_step(e.r, keys[i])])} if i < count(keys)

_walk_r_step(r, k) := {"literal": k} if {
	r == []
	is_string(k)
	startswith(k, "$")
} else := k

_walk_read(v, k, at, start) := object.get(v, k, _absent) if {
	_ = at
	_ = start
	is_object(v)
	is_string(k)
	v != _absent
	v != _unusable_mark
} else := v[k] if {
	is_array(v)
	is_number(k)
	k < count(v)
} else := _absent if {
	is_array(v)
	is_number(k)
} else := _absent if {
	_walk_gone(v)
} else := _unusable_mark

_walk_gone(v) if v == _absent

_walk_gone(null)

_walk_state(v) := "absent" if v == _absent

_walk_state(null) := "null"

_walk_state(v) := "unusable" if not _walk_gone(v)

_walk_shown(v) := null if _walk_marked(v)

_walk_shown(v) := v if not _walk_marked(v)

_walk_value(v, _, _) := null if _walk_marked(v)

_walk_value(v, e, w) := v if {
	not _walk_marked(v)
	_ = e
	_ = w
}

_walk_marked(v) if v == _absent

_walk_marked(v) if v == _unusable_mark

_walk_judge(check, w, e, true) := j if {
	_holds_numbers(e.iv)
	t := json.marshal(e.iv)
	_long_text(t)
	j := _walk_judgement(check, w, e) with data.ergo_item as t
} else := _walk_judgement(check, w, e)

_walk_judge(check, w, e, false) := _walk_judgement(check, w, e)

_walk_judgement(check, w, e) := {"kept": kept, "passed": passed, "failure": failure} if {
	not check.field
	causes := [_focus_cause(c, e) | some c in check.whose]
	undecided := [[c, causes[i]] | some i, c in check.whose; not causes[i] in _not_failing_causes; not _guarded_out(check.whose, causes)]
	kept := count([c | some c in check.whose; _focus_cause(c, e) == "value"]) == 0
	leaf := _walk_target(check.check, e.r)
	passed := _walk_passed(undecided, kept, leaf, e.iv)
	failure := _walk_failure(check.path, w, e, undecided, kept, leaf, passed)
}

_walk_judgement(check, w, e) := _walk_split_judgement(check, w, e, array.slice(check.whose, count(check.whose) - check.field.that, count(check.whose)), array.concat(src.path, src.steps)) if {
	src := _walk_field_source(check)
	e.along
}

_walk_judgement(check, w, e) := _walk_split_judgement(check, w, e, array.slice(check.whose, 0, count(check.whose) - check.field.that), check.path) if {
	check.field
	not e.along
}

_walk_split_judgement(check, w, e, conds, path) := {"kept": kept, "passed": passed, "failure": failure, "decided": undecided == []} if {
	causes := [_focus_cause(c, e) | some c in conds]
	undecided := [[c, causes[i]] | some i, c in conds; not causes[i] in _not_failing_causes; not _guarded_out(conds, causes)]
	kept := count([i | some i, _ in conds; causes[i] == "value"]) == 0
	leaf := _walk_target(check.check, e.r)
	passed := _walk_passed(undecided, kept, leaf, e.iv)
	failure := _walk_failure(path, w, e, undecided, kept, leaf, passed)
}

_walk_field_inputs(check, w, judged) := [{"name": check.field.name, "value": [_walk_value(f.v, f, w) | some f in kept], "locations": [_walk_at(w, f) | some f in kept]}] if {
	_walk_field_source(check).from == "item"
	kept := [e | some i, e in w.items; judged[i].kept; judged[i].decided]
} else := []

_focus_entry(e) := object.union(object.remove(e, ["i", "iv", "r"]), {"i": e.c, "iv": e.v, "r": []}) if {
	e.r != []
	not _walk_marked(e.v)
} else := e

_focus_cause(c, e) := _row_cause(c, e.iv, "") if e.r == []

else := "value" if {
	_present_on_focus(c)
	_focus_lost(e, c)
	_focus_lost_state(e) in _no_value_states
}

else := _focus_lost_state(e) if _focus_lost(e, c)

else := _row_cause(c, e.v, "")

_focus_lost_state(e) := [s | some s in _tally_mark(true, e)][0]

_focus_of(e, c) := _focus_entry(e) if _reads_focus(c)

else := e

_reads_focus(c) if {
	some p in _condition_paths(c)
	not _walk_outside(p)
}

_focus_lost(e, c) if {
	e.r != []
	_walk_marked(e.v)
	some p in _condition_paths(c)
	not _walk_outside(p)
}

default _walk_passed(_, _, _, _) := false

_walk_passed([], true, leaf, v) if _op_passed(leaf, v)

_walk_failure(path, w, e, [], true, leaf, false) := object.union({"path": e.c, "item": e.i, "cause": cause, "value": _walk_value(e.v, e, w), "at": _walk_at(w, e), "iv": e.iv, "iat": _item_at(w, e), "lv": _item_levels(w, e), "msg": _m_leaf_message(e, leaf, cause, path)}, _walk_absent_read(e, cause)) if cause := _row_cause(leaf, e.iv, "")

_walk_absent_read(e, cause) := {"read_outcome": "absent"} if {
	not cause in _failed_read_states
	e.v == _absent
} else := {}

_walk_failure(path, w, e, undecided, _, _, _) := {"path": e.c, "item": e.i, "cause": undecided[0][1], "value": null, "at": _walk_at(w, e), "iv": e.iv, "iat": _item_at(w, e), "lv": _item_levels(w, e), "msg": _m_walk_leaf(e, {"op": "present", "path": e.r}, undecided[0][1], _dotted_roots([path]))} if {
	undecided != []
	_focus_lost(e, undecided[0][0])
}

_walk_failure(path, w, e, undecided, _, _, _) := {"path": _walk_named_path(fe, p), "item": e.i, "cause": undecided[0][1], "value": _value_at(fe.iv, p), "at": _walk_named_at(w, fe, p), "iv": e.iv, "iat": _item_at(w, e), "lv": _item_levels(w, e), "msg": _m_walk_leaf(_key_row_marked(w, fe, undecided[0][0]), undecided[0][0], _m_undecided(undecided[0][1]), _dotted_roots([path]))} if {
	undecided != []
	not _focus_lost(e, undecided[0][0])
	fe := _focus_of(e, undecided[0][0])
	p := _walk_fail_path(w, fe, undecided[0][0], undecided[0][1])
}

_walk_fail_path(w, e, c, "unusable") := p if {
	_key_row_marked(w, e, c)["ergo/unclean"] == true
	p := [x[0] | some x in _key_base_reads(c); some seg in x[0]; _ref_step_flaw(seg) == "unusable"][0]
} else := _walk_first_path(c, e.iv)

_walk_fail_path(_, e, c, cause) := _walk_first_path(c, e.iv) if cause != "unusable"

_key_row_marked(w, e, c) := object.union(e, {"ergo/unclean": true}) if {
	count(_key_item_flaws({"whose": [c]})) > 0
	not _key_items_clean(w, [c])
} else := e

_walk_named_path(_, p) := _as_subject_part(p) if _walk_outside(p)

_walk_named_path(e, p) := array.concat(e.i, p) if not _walk_outside(p)

_walk_named_at(_, _, p) := _ref_at(p) if _walk_outside(p)

_walk_named_at(w, e, p) := _item_read_at(w, e, p) if not _walk_outside(p)

_walk_outside(p) if _read_off_item(p)

_walk_outside(p) if _builtin(p)

_walk_failure(_, _, _, [], false, _, _) := null

_walk_failure(_, _, _, [], true, _, true) := null

_walk_first_path(c, v) := array.concat([e[0] | some e in _walk_sides_paths(c); not _walk_side_read(v, e)], [e[0] | some e in _walk_sides_paths(c)])[0]

_walk_side_read(v, e) if {
	_read_state(v, e[0]) == "value"
	_walk_list_read(e[1], _value_at(v, e[0]))
}

_walk_list_read("value", _)

_walk_list_read("list", x) if is_array(x)

_walk_sides_paths(c) := [e | some f in _compare_side_list; some e in _walk_side_paths(c, c[f])] if _two_sided(c)

_walk_sides_paths(c) := [[p, "value"] | some p in _condition_paths(c)] if not _two_sided(c)

_walk_side_paths(_, side) := [[side, "value"]] if is_array(side)

_walk_side_paths(c, side) := [[p, _walk_side_needs(operand)] | some operand in _walk_operands(side); some p in _basic_paths(operand)] if {
	c.op == "compare"
	_derived(side)
}

_walk_operands(side) := side.add if _side_form(side) == "add"

else := [side]

_walk_side_needs(side) := "list" if _basic_form(side) in _tally_forms

else := "value"

_condition_paths(c) := array.concat(_leaf_paths(c), [p | some side in _derived_sides(c); some p in _side_paths(side)])

_walk_target(leaf, r) := object.union(leaf, {"left": r}) if _two_sided(leaf)

_walk_target(leaf, r) := object.union(leaf, {"path": r}) if not _two_sided(leaf)

_walk_cause(_, w, _, _) := _walk_stop(w)[0].cause if w.walked == set()

_walk_cause(check, w, judged, fails) := _walk_verdict(check.op, check.if_any == true, judged, fails) if w.walked != set()

_m_walk_kind(v) := "a list" if is_object(v)

else := "a list or an object"

_walk_stopped_at(trail) := [e | some e in trail; not _walk_container(e.v)][0] if {
	some e in trail
	not _walk_container(e.v)
} else := trail[count(trail) - 1]

_walk_container(v) if {
	is_object(v)
	not _walk_marked(v)
}

_walk_container(v) if is_array(v)

_walk_stop_state(v) := _walk_state(v) if _walk_gone(v)

_walk_stop_state(v) := "unusable" if not _walk_gone(v)

_walk_verdict("every", if_any, judged, []) := "satisfied" if {
	_walk_some_kept(judged, if_any)
} else := "value"

_walk_verdict("every", _, _, fails) := _walk_worst(fails) if fails != []

_walk_verdict("some", _, judged, fails) := "satisfied" if {
	some j in judged
	j.passed
} else := _walk_worst(fails) if {
	fails != []
} else := "value"

_walk_some_kept(_, true)

_walk_some_kept(judged, false) if {
	some j in judged
	j.kept
}

_walk_worst(fails) := [c | some c in array.concat(_cause_precedence, ["value"]); c in {f.cause | some f in fails}][0]

_walk_failed("satisfied", _, _) := []

_walk_failed(cause, fails, path) := [object.union({"path": _failed_name(f.path, _dotted_roots([path])), "item": _failed_name(f.item, _dotted_roots([path])), "cause": f.cause, "value": f.value, "locations": _fail_locations(f), "ergo/item": _fail_item(f)}, object.union(_plain_item_read(f, path), _fail_read_outcome(f))) |
	some p in sort({[f.item, f.path] | some f in fails})
	some f in fails
	[f.item, f.path] == p
] if cause != "satisfied"

_plain_item_read(f, path) := {"ergo/read": _failed_read_name(f.path, _dotted_roots([path]))} if f.path == f.item

else := {}

_fail_item(f) := {"value": f.iv, "locations": _item_locations(f), "levels": object.get(f, "lv", [])} if "iv" in object.keys(f)

else := {"levels": f.lv} if {
	"lv" in object.keys(f)
	f.lv != []
} else := null

_item_locations(f) := [f.iat] if not "ats" in object.keys(f)

else := [trim_suffix(a, trim_prefix(f.at, f.iat)) | some a in f.ats]

_walk_inputs(check, w) := [{"name": _walk_name(check.path, w.walked), "value": [], "locations": [], "ergo/outcome": _walk_stop_state(_walk_stopped_at(w.trail).v)}] if w.walked == set()

else := [{"name": _walk_name(check.path, w.walked), "value": [], "locations": [], "ergo/outcome": o}] if o := _stopped_list_outcome(w.items, w.fails)

else := [{"name": _walk_name(check.path, w.walked), "value": [_walk_value(e.v, e, w) | some e in w.items], "locations": _walk_locations(w)}]

_walk_name(path, walked) := _walk_shown_name(_walk_unaliased(path, _walk_crossed(path, walked)), walked)

_walk_crossed(path, walked) := min({i | some i in walked; i > 0; i < _part_of(path).n}) if _part_start(path)

_walk_crossed(path, walked) := 0 if not _walk_crosses(path, walked)

_walk_crosses(path, walked) if {
	_part_start(path)
	some i in walked
	i > 0
	i < _part_of(path).n
}

_walk_shown_name(path, walked) := concat("", array.concat(array.concat(_walk_root_name(path), _walk_shown_steps(path, walked)), [_walk_mark(count(_walk_steps(path)), walked)]))

_walk_shown_steps(path, walked) := [concat("", [_walk_mark(i + _walk_hidden(path), walked), _step_name(i + count(_walk_root_name(path)), step)]) | some i, step in array.slice(_walk_steps(path), _walk_hidden(path), count(_walk_steps(path)))]

_walk_hidden(path) := max([_part_of(path).n, 0]) if _part_start(path)

_walk_hidden(path) := 0 if not _part_start(path)

_walk_root_name(path) := [_plain_step_name(0, path[0])] if {
	_named(path)
	not _part_start(path)
}

_walk_root_name(path) := [_plain_step_name(0, root[0])] if {
	_part_start(path)
	root := _visible_root(_part_of(path))
	count(root) == 1
}

_walk_root_name(path) := [_plain_step_name(0, root[0]), _step_name(1, root[1])] if {
	_part_start(path)
	root := _visible_root(_part_of(path))
	count(root) == 2
}

_walk_root_name(path) := [] if {
	_part_start(path)
	count(_visible_root(_part_of(path))) == 0
}

_walk_root_name([]) := ["the subject"]

_walk_root_name(path) := [] if {
	not _named(path)
	not _reads_subject(path)
}

_walk_steps(path) := array.slice(path, count(_walk_root(path)), count(path))

_walk_mark(i, walked) := "[]" if i in walked

_walk_mark(i, walked) := "" if not i in walked

_s_check_for(lines, ftext, wording, problems, parts) := object.union(wording, {
	"op": "for",
	"items": [_s_for_item_model(item, {earlier.as | some earlier in array.slice(fl.items, 0, i)}) | some i, item in items],
	"checks": [_s_named_model_leaf(_s_model(a), names) | some a in marked],
	"assertions": texts,
	"expression": concat("", ["for ", _s_for_line_text({"items": items}), ": ", concat(" and ", texts)]),
}) if {
	count(problems) == 0
	fl := _for_line(ftext)
	"items" in object.keys(fl)
	names := {item.as | some item in fl.items}
	parsed := [_sentence(line) | some line in lines]
	every p in parsed {
		"assertions" in object.keys(p)
	}
	assertions := [a | some p in parsed; some a in p.assertions]
	count(_s_for_unsupported(fl, assertions)) == 0
	items := _s_marked_items(fl, parts)
	marked := [_s_aliased(a, _s_names(names, parts)) | some a in assertions]
	count(_s_self_problems(marked) | _s_whose_self_problems(items)) == 0
	texts := [_s_assertion_text(a) | some a in marked]
} else := object.union(wording, {"expression": _s_for_written_text(lines, ftext), "$sentence": sort(_s_or_unrunnable(((problems | _s_for_problems(lines, ftext)) | _s_for_self(lines, ftext, parts))))})

_item_levels(w, e) := [{"value": object.get({"v": w.trail[0].v}, array.concat(["v"], s), null), "locations": [_pointer(w.trail[0].a, w.trail[0].v, s)]} |
	some k, step in rel
	is_number(step)
	k < count(rel) - 1
	s := array.slice(rel, 0, k + 1)
] if {
	is_array(e.i)
	count(e.i) - count(w.trail[0].c) > 1
	rel := array.slice(e.i, count(w.trail[0].c), count(e.i))
} else := []

_list_levels(start, path) := [{"value": object.get({"v": start.v}, array.concat(["v"], s), null), "locations": [_pointer(start.a, start.v, s)]} |
	some k, step in rel
	is_number(step)
	s := array.slice(rel, 0, k + 1)
] if {
	is_array(path)
	count(path) - count(start.c) > 1
	rel := array.slice(path, count(start.c), count(path))
} else := []

_walk_key_ref_texts(path) := [concat("", [_ref_label(seg.ref), " is ", _key_ref_word[f]]) |
	some seg in path
	f := _ref_step_flaw(seg)
	f in _no_value_states
]

_key_ref_word := {"absent": "missing", "null": "null"}

_key_listed(r, subj, path, if_any) := object.union(r, {"ergo/key_lists": ls}) if {
	r.cause != "satisfied"
	ls := [object.union(f, {"input": _path_input(subj, f.prefix)}) | some f in _key_list_flaws(subj, path, if_any)]
	ls != []
} else := r

_key_list_value(v) := null if v == _absent

else := v

_key_item_conds(check) := object.get(check, "whose", [])

_key_item_flaws(check) := {f |
	some c in _key_item_conds(check)
	some [p, _] in _key_base_reads(c)
	not p[0] in _params_starts
	p[0] != "$$input"
	some seg in p
	f := _ref_step_flaw(seg)
	f in _value_fault_causes
}

_key_item_row(check, subj) := {"cause": cause, "inputs": raw.inputs, "failed": _walk_failed(cause, fails, check.path), "fails": fails, "ergo/key_items": true} if {
	check.op in {"every", "some"}
	flaws := _key_item_flaws(check)
	count(flaws) > 0
	not _unreadable_input
	w := _walk(_walk_start(check, subj), _walk_keys(check, subj), object.get(check, "if_any", false) == true)
	w.items != []
	w.fails == []
	_key_items_clean(w, _key_item_conds(check))
	fails := [{"path": array.concat(e.c, f.prefix), "item": e.i, "cause": f.cause, "value": _key_list_value(f.value), "at": _item_read_at(w, e, array.concat(object.get(e, "r", []), f.prefix)), "iv": e.iv, "iat": _item_at(w, e), "lv": _item_levels(w, e), "msg": "", "ergo/base": f, "read_outcome": _key_flaw_outcome(f, p)} |
		some e in w.items
		some c in _key_item_conds(check)
		some [p, mode] in _key_base_reads(c)
		not p[0] in _params_starts
		p[0] != "$$input"
		some f in _key_base_flaws(_key_focus(e), p, mode)
	]
	raw := _walk_read_row(check, subj)
	cause := _worst_of(flaws | {f.cause | some f in fails})
}

_key_flaw_outcome(f, p) := _worst_of({f.cause} | {x | some seg in p; x := _ref_step_flaw(seg); x in _value_fault_causes})

_key_list_fail_row(check, subj) := raw if {
	check.op in _walk_ops
	object.get(check, "whose", []) != []
	count(_key_item_flaws(check)) > 0
	not _unreadable_input
	raw := _walk_read_row(check, subj)
	raw.cause != "satisfied"
	_walk_list_fails(raw)
}

_fail_read_outcome(f) := {"ergo/read_outcome": f.read_outcome} if "read_outcome" in object.keys(f)

else := {}

_key_items_clean(w, conds) if {
	every e in w.items {
		is_object(_key_focus(e))
		not _walk_marked(_key_focus(e))
		every c in conds {
			every r in _key_base_reads(c) {
				_key_item_read_fine(_key_focus(e), r[0])
			}
		}
	}
}

_key_focus(e) := e.v if object.get(e, "r", []) != []

else := e.iv

_key_focus_text(path, item, prefix, t) := concat("", [_input_name(array.slice(path, count(item), count(path) - count(prefix))), ": ", t]) if count(path) > count(item) + count(prefix)

else := t

_key_item_read_fine(_, p) if p[0] in _params_starts

_key_item_read_fine(_, p) if p[0] == "$$input"

_key_item_read_fine(_, p) if {
	some seg in p
	_ref_step_flaw(seg)
}

_key_item_read_fine(iv, p) if _read_state(iv, p) == "value"

_m_print(v) := _m_text(v) if is_string(v)

_m_print(v) := _m_item(v) if {
	not is_string(v)
	not is_array(v)
}

_m_print_at(v, at, row) := _m_print(v) if {
	not _holds_numbers(v)
	_ = at
	_ = row
}

_m_print_at(v, _, _) := _m_item_of(v, [json.marshal(v)]) if is_object(v)

_m_print_at(v, _, _) := _m_number_text(v, json.marshal(v)) if is_number(v)

_m_print_at(v, _, _) := concat("", ["[", concat(", ", [_m_item_of(x, [json.marshal(x) | _holds_numbers(x)]) | some x in array.slice(v, 0, 3)]), ", and ", _literal_text(count(v) - 3), " more]"]) if {
	is_array(v)
	count(v) > 3
}

_m_print_at(v, _, _) := concat("", ["[", concat(", ", [_m_item_of(x, [json.marshal(x) | _holds_numbers(x)]) | some x in v]), "]"]) if {
	is_array(v)
	count(v) <= 3
}

_m_item_of(x, [t]) := _m_number_text(x, t) if is_number(x)

_m_item_of(x, [t]) := _m_item(x) if {
	not is_number(x)
	not _long_text(t)
}

_m_item_of(x, [t]) := s if {
	not is_number(x)
	_long_text(t)
	s := _m_item(x) with data.ergo_item as t
}

_m_item_of(x, []) := _m_item(x)

_m_number_text(v, _) := "<number out of range>" if _out_of_range(v)

_m_number_text(v, t) := _number_text(t) if not _out_of_range(v)

_m_item(v) := _m_text(v) if is_string(v)

_m_item(true) := "true"

_m_item(false) := "false"

_m_item(null) := "null"

_m_item(v) := _literal_text(v) if is_number(v)

_m_item(v) := _literal_text(v) if is_array(v)

_m_item(v) := _m_object_item(v) if is_object(v)

_m_object_item(v) := _m_keys_text(v) if _m_long_object(v)

else := _m_short_object(v, _m_object_text(v))

_m_long_object(v) if sum([n | some k, _ in v; is_string(k); n := count(k) + 5]) > 80

_m_short_object(_, t) := t if count(t) <= 80

_m_short_object(v, t) := _m_keys_text(v) if count(t) > 80

_m_keys_text(v) := concat("", ["an object with ", _literal_text(count(v)), " ", _m_keys_word(count(v))])

_m_keys_word(1) := "key"

_m_keys_word(n) := "keys" if n != 1

_m_object_text(v) := concat("", ["{", concat(", ", [concat("", [_m_quoted(k), ": ", _m_flat(v[k])]) | some k in sort(object.keys(v))]), "}"]) if _m_flat_object(v)

else := _literal_text(v)

_m_flat_object(v) if {
	every k, x in v {
		is_string(k)
		_m_flat_value(x)
	}
}

_m_flat_value(x) if is_string(x)

_m_flat_value(x) if is_boolean(x)

_m_flat_value(null)

_m_flat(x) := _m_quoted(x) if is_string(x)

_m_flat(true) := "true"

_m_flat(false) := "false"

_m_flat(null) := "null"

_m_text(s) := _m_quoted(s) if count(s) <= 60

_m_text(s) := concat("", [trim_suffix(_m_quoted(substring(s, 0, 60)), `"`), `…"`]) if count(s) > 60

_m_quoted(s) := _m_one_line(concat("", [`"`, s, `"`])) if not regex.match(`["\\\x00-\x1f\x7f]`, s)

_m_quoted(s) := _m_one_line(_json_text(s)) if regex.match(`["\\\x00-\x1f\x7f]`, s)

_m_one_line(t) := strings.replace_n({"\u2028": "\\u2028", "\u2029": "\\u2029", "\u0085": "\\u0085"}, t)

_m_kind(v) := "text" if is_string(v)

_m_kind(v) := "a number" if is_number(v)

_m_kind(v) := "true or false" if is_boolean(v)

_m_kind(v) := "a list" if is_array(v)

_m_kind(v) := "an object" if is_object(v)

_m_kind(null) := "null"

_m_kinds(vs) := concat(" or ", sort({_m_kind(v) | some v in vs; v != null}))

_m_list_of(vs) := concat("", ["a list of ", concat(" or ", sort({_m_plural(v) | some v in vs; v != null}))])

_m_plural(v) := "text" if is_string(v)

_m_plural(v) := "numbers" if is_number(v)

_m_plural(v) := "true or false values" if is_boolean(v)

_m_plural(v) := "lists" if is_array(v)

_m_plural(v) := "objects" if is_object(v)

_m_is(name, v) := concat("", [name, " is ", _m_print_at(v, name, null)])

_m_isnt(name, v, kind) := _m_text_items(name, v) if kind == _text_items_kind

else := concat("", [name, " is ", _m_print_at(v, name, null), ", which isn't ", kind])

_m_isnt_piece(name, v, kind, cause) := _m_clause(_m_isnt_kind(kind), name, cause, _m_isnt(name, v, kind))

_m_isnt_kind(kind) := "list" if kind == _text_items_kind

else := "root"

_m_text_items(name, v) := _m_joined([_m_text_item(concat("", ["item ", format_int(i + 1, 10), " of ", name]), x) |
	some i, x in v
	not is_string(x)
])

_m_text_item(name, null) := concat("", [name, " is null"])

_m_text_item(name, x) := concat("", [name, " is ", _m_print_at(x, name, null), ", which isn't text"]) if x != null

_m_text_list_said(subj, check, cause) := [_m_clause("list", s.name, _text_items_state(s.value), _m_text_items(s.name, s.value))] if {
	check.ignoring
	s := _m_shown(subj, _m_text_list_side(check))
	s.state == "value"
	is_array(s.value)
	_m_text_state_said(check, _text_items_state(s.value), cause)
} else := []

_m_text_state_said(_, st, cause) if st == cause

_m_text_state_said(check, st, cause) if {
	_m_says_all(check)
	st != cause
	st in _no_value_states
}

_m_says_all(check) if object.get(check, "ergo/row", false) == true

_m_says_all(check) if object.get(check, "ergo/line", false) == true

_m_text_side_said(subj, check) := [_m_state_piece(s)] if {
	check.ignoring
	_list_flawed(check, subj)
	s := _m_shown(subj, _m_text_side(check))
	s.state in _no_value_states
} else := []

_m_text_side(check) := check.left if check.op == "compare"

else := check.path

_m_text_list_side(check) := check.right if {
	_list_cmp(check)
	is_array(check.right)
}

_m_text_list_side(check) := check.values if _is_ref(check.values)

_m_state_word("absent") := "missing"

_m_state_word("null") := "null"

_m_sides(check) := check["$sides"] if _m_has_sides(check)

_m_sides(check) := _m_found_sides(check) if not _m_has_sides(check)

_m_has_sides(check) if is_array(check["$sides"])

_m_with_sides(check) := object.union(check, {"$sides": sides}) if {
	is_object(check)
	sides := _m_found_sides(check)
}

_message(check, subj, cause) := concat("; ", [_m_pieces_text(ps) | some ps in said]) if said := _message_said(check, subj, cause)

_message_said(check, subj, cause) := [[p] | some p in ps] if {
	cause in _value_fault_causes
	ps := _m_null_key_parts(subj, check)
	ps != []
} else := [_m_message_pieces(_m_with_sides(_m_walked(check, subj)), subj, cause)]

_m_message(check, subj, cause) := _m_pieces_text(_m_message_pieces(check, subj, cause))

_m_pieces_text(ps) := concat(", and ", [_m_piece_text(p) | some p in ps])

_m_piece_text(p) := p if is_string(p)

else := p.text if is_object(p)

else := _m_clauses_text(_m_clauses_shown(p))

_m_piece_string(p) := p if is_string(p)

else := p.text if is_object(p)

else := p

_m_pieces_once(ps) := [ps[i] | some i, t in ts; not t in array.slice(ts, 0, i)] if ts := [_m_piece_text(p) | some p in ps]

_m_null_key_parts(subj, check) := _m_pieces_once([x |
	some [p, mode] in _m_key_paths(check)
	some x in _m_path_said(subj, p, mode)
]) if {
	some [p, mode] in _m_key_paths(check)
	_key_step_later(p)
	_m_null_key_pair(subj, p, mode)
} else := []

_m_key_paths(check) := [[p, _key_base_mode(piece)] |
	some side in _m_key_sides(check)
	some piece in _side_pieces(side)
	some p in _m_side_paths(piece)
	is_array(p)
]

_m_path_said(subj, p, mode) := xs if {
	_key_step_later(p)
	xs := _m_null_key_pair(subj, p, mode)
} else := [_m_state_piece(s)] if {
	not _key_step_later(p)
	s := _m_shown(subj, p)
	s.state in _no_value_states
} else := []

_m_key_sides(check) := check["$sides"] if _m_has_sides(check)

_m_key_sides(check) := [check.left, check.right] if {
	not _m_has_sides(check)
	_two_sided(check)
}

_m_key_sides(check) := [check.path] if {
	not _m_has_sides(check)
	not _two_sided(check)
	is_array(check.path)
}

_key_step_later(p) if {
	some k, step in p
	k > 0
	is_object(step)
}

_m_null_key_pair(subj, p, mode) := _m_key_first(_m_clause("root", n, "null", concat("", [n, " is null"])), _m_key_piece(subj, p[i])) if {
	i := min({k | some k, step in p; _m_key_text(subj, step)})
	i > 0
	j := min({m | some m in numbers.range(1, i); _resolved(subj, array.slice(p, 0, m)) == null})
	n := _input_name(array.slice(p, 0, j))
	n != "$params"
} else := [_m_key_piece(subj, p[i]), _m_key_list_piece(_input_name(f.prefix), f)] if {
	i := min({k | some k, step in p; _m_key_text(subj, step)})
	some f in _key_base_flaws(subj, p, mode)
}

_m_key_first(base, key) := [key] if _m_aliased(base.text) == key.text

else := [x | some t in _m_root_sorted([key.text, base.text]); some x in [key, base]; x.text == t]

_m_key_text(subj, step) := _m_key_piece(subj, step).text

_m_key_list_piece(name, f) := _m_clause("root", name, f.cause, _m_key_list_text(name, f))

_m_key_piece(subj, step) := c if {
	c := _m_key_fault_piece(subj, step)
} else := _m_clause("root", _m_key_name(step), st, concat("", [_m_key_name(step), " is ", _m_state_word(st)])) if {
	st := _m_key_state(subj, step)
	st in _no_value_states
}

_m_walked(check, subj) := object.union(check, {"right": {"walked": check.right}}) if {
	_right_walks(check, subj)
} else := check

_m_found_sides(check) := [check.left, check.right] if _two_sided(check)

_m_found_sides(check) := array.concat([check.path], [{"ref": r} | some r in sort(_check_refs(check))]) if {
	not _two_sided(check)
	is_array(check.path)
}

_m_found_sides(check) := [{"ref": r} | some r in sort(_check_refs(check))] if {
	not _two_sided(check)
	not is_array(check.path)
}

_m_shown(subj, side) := {"name": w.name, "state": w.state, "value": w.value} if {
	_walked_side(side)
	w := _rwalk(subj, side.walked)
	not w.failed
}

_m_shown(subj, side) := {"name": w.name, "state": w.state, "value": w.value, "text": _rwalk_text(subj, side.walked)} if {
	_walked_side(side)
	w := _rwalk(subj, side.walked)
	w.failed
}

_m_shown(_, side) := {"name": _m_ref_null_name(side.ref), "state": _ref_state(side.ref), "value": _ref_shown(side.ref)} if {
	_is_ref(side)
	not _ref_failed_walk(side.ref)
}

_m_ref_null_name(r) := _ref_name(array.slice(r, 0, j)) if {
	_ref_state(r) == "null"
	j := min({i | some i, _ in r; i > 1; _ref_read(array.slice(r, 0, i)) == null})
} else := _ref_label(r)

_m_shown(_, side) := {"name": _ref_label(side.ref), "state": _ref_state(side.ref), "value": _ref_shown(side.ref), "text": _ref_walk_text(side.ref)} if {
	_is_ref(side)
	_ref_failed_walk(side.ref)
}

default _ref_failed_walk(_) := false

_ref_failed_walk(r) if {
	_ref_walks(r)
	_ref_walk(r).failed
}

_m_state_piece(s) := _m_clause("root", s.name, s.state, _m_state_clause(s))

_m_state_clause(s) := s.text if "text" in object.keys(s)

_m_state_clause(s) := concat("", [s.name, " is ", _m_state_word(s.state)]) if not "text" in object.keys(s)

_m_shown(subj, side) := {"name": _m_null_name(subj, side, state), "state": state, "value": object.get({"v": _value_at(subj, side)}, "v", null), "side": side} if {
	is_array(side)
	state := _side_state(subj, side)
}

_m_ref_read_state(subj, path) := s if {
	s := _unread_ref_state(path)
} else := _any_read_state(subj, path)

_m_side_said(s, cause, _) if s.state == cause

_m_side_said(s, "absent", check) if {
	object.get(check, "op", null) == "present"
	s.state == "null"
}

_m_side_said(s, cause, check) if {
	object.get(check, "ergo/row", false) == true
	s.state != cause
	s.state in _no_value_states
	is_array(object.get(s, "side", null))
	not _m_off_path(s.side)
}

_m_side_said(s, cause, check) if {
	object.get(check, "ergo/row", false) == true
	check.ignoring
	check.op in _membership_ops
	_is_ref(check.values)
	_text_ref_state(check.values.ref)
	s.state != cause
	s.state in _no_value_states
}

_m_side_said(s, cause, check) if {
	object.get(check, "ergo/row", false) == true
	check.ignoring
	check.cmp in _membership_ops
	_walked_side(check.right)
	s.state != cause
	s.state in _no_value_states
}

_m_null_name(subj, side, "null") := _input_name(array.slice(side, 0, j)) if {
	j := min({i | some i, _ in side; i > _first_key_at(side); _resolved(subj, array.slice(side, 0, i)) == null})
} else := _input_name(array.slice(side, 0, _first_key_at(side))) if {
	_position_first(side)
	_start_of(subj, side) == null
} else := _input_name(side)

_m_null_name(_, side, state) := _input_name(side) if state != "null"

_m_shown(subj, side) := {"name": side.text, "state": "value", "value": v} if {
	_side_form(side) in _derived_forms
	[v] := _side_eval(subj, side).v
}

_m_value_clauses(subj, side) := [c] if {
	s := _m_shown(subj, side)
	c := _m_value_piece(s, subj)
} else := [c | some p in [side.elapsed_from, side.elapsed_to]; c := _m_value_piece(_m_shown(subj, p), subj)] if _side_form(side) == "elapsed"

else := [c | some e in sort({x | walk(side, [_, x]); _side_form(x) == "elapsed"}); some p in [e.elapsed_from, e.elapsed_to]; c := _m_value_piece(_m_shown(subj, p), subj)] if _side_form(side) == "add"

else := []

_m_value_piece(s, subj) := _m_clause("root", s.name, s.state, _m_value_clause(s, subj))

_m_value_clause(s, subj) := concat("", [s.name, " is ", _m_print_at(s.value, s, subj)]) if {
	s.state == "value"
	not "text" in object.keys(s)
}

_m_value_clause(s, _) := s.text if {
	s.state == "value"
	"text" in object.keys(s)
}

_m_value_clause(s, _) := _m_state_clause(s) if s.state in _no_value_states

_m_sources(subj, check) := _once([x | some side in _m_sides(check); some x in _m_side_sources(subj, side)])

_m_side_sources(_, side) := [_m_shown(null, side)] if _is_ref(side)

_m_side_sources(subj, side) := [_m_shown(subj, side)] if is_array(side)

_m_side_sources(subj, side) := [_m_shown(subj, side)] if _walked_side(side)

_m_side_sources(subj, side) := [_m_shown(subj, p) | some p in _m_plain_paths(side)] if {
	not _is_ref(side)
	not is_array(side)
	not _walked_side(side)
	not _m_tally_side(side)
}

_m_side_sources(_, side) := [] if _m_tally_side(side)

_m_tally_side(side) if _basic_form(side) in _tally_forms

_m_message_pieces(check, subj, "value") := clauses if {
	clauses := _m_pieces_once([c | some side in _m_sides(check); some c in _m_value_clauses(subj, side)])
	count(clauses) > 0
} else := tallies if {
	tallies := _m_tally_lists(subj, check, "value")
	count(tallies) > 0
} else := _m_fallback(check)

_m_message_pieces(check, subj, cause) := ps if {
	cause in _no_value_states
	keys := _m_key_pieces(subj, check, cause)
	count(keys) > 0
	ps := _m_pieces_once(array.concat(keys, _m_unkeyed_said(subj, check, cause)))
} else := clauses if {
	cause in _no_value_states
	clauses := _m_pieces_once(array.concat(array.concat([_m_state_piece(s) | some s in _m_sources(subj, check); _m_side_said(s, cause, check)], _m_tally_lists(subj, check, cause)), _m_text_list_said(subj, check, cause)))
	count(clauses) > 0
} else := _m_fallback(check) if cause in _no_value_states

_m_unusable_before_faults(subj, check, kf) := array.concat(array.concat(array.concat(kf, _m_blocked_early(subj, check)), _m_params_faults_early(subj, check)), _m_text_side_said(subj, check))

_m_unusable_after_faults(subj, check) := array.concat(array.concat(array.concat(array.concat(_m_blocked_late(subj, check), _m_walk_ref_faults(subj, check)), _m_tally_lists(subj, check, "unusable")), _m_params_beside_input(check)), _m_text_list_said(subj, check, "null"))

_m_params_beside_input(check) := array.concat([_m_isnt_piece("$input", data.ergo_document, "an object", "unusable")], [x[1] | some x in sort({[c.text, c] | walk(check, [_, v]); some c in _m_params_break_pieces(v)})]) if {
	_reads_input_key(check)
	_m_params_unread(check)
} else := []

_m_unkeyed_said(subj, check, cause) := [] if {
	object.get(check, "ergo/row", false) != true
} else := array.concat(
	[_m_state_piece(s) | some s in _m_sources(subj, check); _m_side_said(s, cause, check); not _m_keyed_unread(subj, s.side)],
	[c |
		some side in _m_tally_parts(check)
		not _m_keyed_unread(subj, side[_basic_form(side)])
		c := _m_tally_said(subj, side, cause)
		count(c) > 0
	],
)

_m_keyed_unread(subj, side) if {
	is_array(side)
	some step in side
	_m_key_state(subj, step) in _no_value_states
}

_m_keyed_unread(subj, side) if {
	is_array(side)
	some step in side
	_m_key_fault(subj, step)
}

_m_unusable_beside_keys(_, _, []) := []

_m_unusable_beside_keys(subj, check, kf) := [_m_state_piece(s) |
	kf != []
	some s in _m_sources(subj, check)
	s.state in _no_value_states
	_m_side_said(s, "unusable", check)
	not _m_keyed_unread(subj, s.side)
]

_m_message_pieces(check, subj, "unusable") := clauses if {
	kf := _m_key_fault_pieces(subj, check)
	clauses := _m_pieces_once(array.concat(array.concat(array.concat(_m_unusable_before_faults(subj, check, kf), _m_faults(subj, check)), _m_unusable_after_faults(subj, check)), _m_unusable_beside_keys(subj, check, kf)))
	count(clauses) > 0
} else := clauses if {
	count(_m_tally_parts(check)) > 0
	clauses := _m_ref_blocked(check)
	count(clauses) > 0
} else := clauses if {
	clauses := [_m_clause("root", side.text, "unusable", concat("", [side.text, " needs more than 15 digits"])) |
		some side in _m_sides(check)
		_side_form(side) in {"add", "sum_of"}
		_side_eval(subj, side).v == []
		not _m_params_unread(check)
	]
	count(clauses) > 0
} else := _m_fallback(check)

_m_message_pieces(check, subj, "not_an_object") := [_m_isnt_piece(_m_label(check), subj, "an object", "not_an_object")] if {
	not is_object(subj)
	not _m_list_items(check, subj)
	_m_input_one_refs(check) == []
}

_m_message_pieces(check, subj, "not_an_object") := _m_input_one_refs(check) if {
	not is_object(subj)
	not _m_list_items(check, subj)
	_m_input_one_refs(check) != []
}

_m_message_pieces(check, subj, "not_an_object") := _m_tally_lists(subj, check, "not_an_object") if {
	_m_list_items(check, subj)
}

_m_message_pieces(check, subj, "not_an_object") := clauses if {
	is_object(subj)
	clauses := _m_pieces_once(array.concat(array.concat(_m_aliases_blocked(check), _m_input_one_refs(check)), _m_tally_lists(subj, check, "not_an_object")))
	count(clauses) > 0
} else := _m_fallback(check) if is_object(subj)

_m_list_names(check) := _m_tally_list_names(check) | _m_text_list_names(check)

_m_text_list_names(check) := {_input_name(check.right)} | {_input_name(_as_subject_part(array.slice(check.right, 0, i))) | _part_start(check.right); some i in numbers.range(1, count(check.right)); i < count(check.right)} if {
	check.ignoring
	_list_cmp(check)
	is_array(check.right)
} else := {_ref_name(array.slice(check.values.ref, 0, i)) | some i in numbers.range(1, count(check.values.ref) - 1)} | {_ref_label(check.values.ref)} if {
	check.ignoring
	_is_ref(check.values)
	_ref_walks(check.values.ref)
} else := {_ref_label(check.values.ref)} if {
	check.ignoring
	_is_ref(check.values)
} else := set()

_m_tally_list_names(check) := {_input_name(array.slice(p, 0, i)) |
	some side in _m_tally_parts(check)
	p := side[_basic_form(side)]
	is_array(p)
	some i in numbers.range(1, count(p))
}

_m_reads_params(check) if {
	walk(check, [_, v])
	is_array(v)
	v[0] in _params_starts
}

_m_params_break(path) := [c.text | some c in _m_params_break_pieces(path)]

_m_params_break_pieces(path) := [c |
	is_array(path)
	count(path) > 1
	path[0] in _params_starts
	i := min({j |
		some j in numbers.range(1, count(path) - 1)
		not _m_params_holds(path, j)
	})
	c := _m_params_isnt(path, i)
]

_m_params_holds(path, j) if {
	keys := [_m_step_key(null, step) | some step in array.slice(path, 1, j)]
	count(keys) == j - 1
	v := _read_from(data.ergo_params, keys)
	k := _m_step_key(null, path[j])
	_can_hold(v, k)
}

_m_params_isnt(path, i) := _m_isnt_piece(_ref_name(array.slice(path, 0, i)), v, _m_holder(k), "unusable") if {
	keys := [_m_step_key(null, step) | some step in array.slice(path, 1, i)]
	count(keys) == i - 1
	v := _read_from(data.ergo_params, keys)
	v != _absent
	v != null
	k := _m_step_key(null, path[i])
}

_m_params_unread(check) if {
	_m_reads_params(check)
	not is_object(data.ergo_params)
	data.ergo_params != null
}

_m_list_items(check, subj) if {
	is_array(subj)
	not _m_list_read_plain(check, subj)
	count(_m_tally_lists(subj, check, "not_an_object")) > 0
}

_m_list_read_plain(check, subj) if {
	some side in _m_sides(check)
	_basic_form(side) == "path"
	_read_state(subj, side) == "not_an_object"
}

_m_list_read_plain(check, subj) if {
	some side in _m_tally_parts(check)
	some c in side.whose
	_plain_root_flaw(subj, c) == "not_an_object"
}

_m_input_one_refs(check) := [_m_isnt_piece("$input", data.ergo_document, "an object", "not_an_object") |
	_reads_input_one(check)
	is_array(data.ergo_document)
]

_reads_input_one(check) if {
	some r in _check_refs(check)
	_one_input_ref(check, r)
}

_reads_input_one(check) if _reads_input_key(check)

_reads_input_one(check) if {
	_one_right(check)
	is_array(check.right)
	check.right[0] == "$$input"
	is_string(check.right[1])
}

_reads_input_one(check) if {
	some p in _m_sides(check)
	is_array(p)
	count(p) > 1
	p[0] == "$$input"
	not _index_step(p[1])
}

_reads_input_one(check) if {
	some side in _m_sides(check)
	_side_form(side) == "join"
	some p in _side_paths(side)
	count(p) > 1
	p[0] == "$$input"
	not _index_step(p[1])
}

_m_label(check) := check.label if {
	is_object(check)
	is_string(object.get(check, "label", null))
} else := "the subject"

_m_fallback(check) := [x[1] | some x in cs] if {
	_m_params_unread(check)
	cs := sort({[c.text, c] | walk(check, [_, v]); some c in _m_params_break_pieces(v)})
	cs != []
} else := [_m_isnt_piece("$params", data.ergo_params, "an object", "unusable")] if _m_params_unread(check)

else := [_m_clause("root", check.expression, "value", concat("", [check.expression, " is false"]))] if _written_expression(check)

else := [_m_clause("root", "the check", "value", "the check is false")]

_m_fallback_text(check) := _m_pieces_text(_m_fallback(check))

_m_key_faults(subj, check) := [c.text | some c in _m_key_fault_pieces(subj, check)]

_m_key_fault_pieces(subj, check) := [c |
	some side in _m_sides(check)
	some p in _m_side_paths(side)
	is_array(p)
	some step in p
	c := _m_key_fault_piece(subj, step)
]

_m_key_states(subj, check, cause) := [c.text | some c in _m_key_pieces(subj, check, cause)]

_m_key_pieces(subj, check, cause) := _once([c |
	some side in _m_sides(check)
	some p in _m_side_paths(side)
	is_array(p)
	some i, step in p
	not _null_stop_before(subj, p, i)
	_m_key_state(subj, step) == cause
	c := _m_clause("root", _m_key_name(step), cause, concat("", [_m_key_name(step), " is ", _m_state_word(cause)]))
])

_null_stop_before(subj, p, i) if {
	_null_stops(subj, p)
	_null_stop_at(subj, p) < i
}

_m_key_state(_, step) := _ref_state(step.ref) if _is_ref(step)

_m_key_state(_, step) := "null" if {
	is_object(step)
	object.keys(step) == {"named_by"}
	input["ergo/names"][step.named_by] == null
}

_m_key_state(subj, step) := "null" if {
	is_object(step)
	is_object(subj)
	_fb(subj, step)[_fk(step)] == null
}

_m_key_state(subj, step) := "absent" if {
	is_object(step)
	is_string(_fk(step))
	is_object(subj)
	not _fk(step) in object.keys(_fb(subj, step))
}

_m_key_name(step) := _ref_name(step.ref) if _is_ref(step)

_m_key_name(step) := step.named_by if object.keys(step) == {"named_by"}

_m_key_name(step) := _fk_text(step) if _field_step(step)

_m_key_fault(subj, step) := _m_key_fault_piece(subj, step).text

_m_key_fault_piece(_, step) := _m_isnt_piece(_ref_name(step.ref), v, "text", "unusable") if {
	_is_ref(step)
	_ref_state(step.ref) == "value"
	v := _ref_shown(step.ref)
	not is_string(v)
}

_m_key_fault_piece(_, step) := _m_isnt_piece(step.named_by, v, "text", "unusable") if {
	is_object(step)
	object.keys(step) == {"named_by"}
	is_string(step.named_by)
	v := input["ergo/names"][step.named_by]
	v != null
	not is_string(v)
}

_m_key_fault_piece(subj, step) := _m_isnt_piece(_fk_text(step), v, "text", "unusable") if {
	is_object(step)
	is_string(_fk(step))
	is_object(subj)
	v := _fb(subj, step)[_fk(step)]
	v != null
	not is_string(v)
}

_m_blocked(subj, check) := [c |
	some s in _m_sources(subj, check)
	s.state == "unusable"
	some c in _m_parent_pieces(subj, check, s.name)
]

_m_blocked_early(subj, check) := [c | some c in _m_blocked(subj, check); not c in _m_blocked_late(subj, check)]

_m_params_faults_early(subj, check) := [c | some c in _m_params_faults(subj, check); not c in _m_blocked_late(subj, check)]

_m_blocked_late(subj, check) := _once([c |
	some side in _m_sides(check)
	_m_late_side(check, side)
	some c in array.concat(_m_parent_pieces(subj, {"$sides": [side]}, _input_name(side)), _m_params_faults(subj, {"$sides": [side]}))
])

_m_late_side(check, side) if {
	check.op == "compare"
	check.cmp in _list_cmps
	side == check.right
	is_array(side)
	side[0] in _input_and_params_walk_roots
}

_m_params_faults(subj, check) := [_m_isnt_piece(_ref_name(prefix), v, _m_holder(k), "unusable") |
	some side in _m_sides(check)
	is_array(side)
	side[0] in _params_starts
	some i in numbers.range(count(side) - 1, 1)
	prefix := array.slice(side, 0, i)
	v := _m_resolved_prefix(subj, prefix)
	v != _absent
	v != null
	k := _m_step_key(subj, side[i])
	not _can_hold(v, k)
]

_m_parent_clause(subj, check, name) := [c.text | some c in _m_parent_pieces(subj, check, name)]

_m_parent_pieces(subj, check, name) := [c |
	some side in _m_paths_named(check, name)
	is_array(side)
	some i in numbers.range(count(side) - 1, 1)
	v := _m_resolved_prefix(subj, array.slice(side, 0, i))
	v != _absent
	v != null
	k := _m_step_key(subj, side[i])
	not _can_hold(v, k)
	c := _m_isnt_piece(_m_part_name(array.slice(side, 0, i)), v, _m_holder(k), "unusable")
]

_m_resolved_prefix(subj, prefix) := _resolved(subj, prefix) if not _params_prefix(prefix)

_m_resolved_prefix(subj, prefix) := _read_from(_start_of(subj, prefix), _keys_in(subj, prefix)) if _params_prefix(prefix)

_params_prefix(prefix) if prefix[0] in _params_starts

default _m_part_unreached(_) := false

_m_part_unreached(p) if {
	_part_start(p)
	count(p) > 1
	count(p) - 1 < _part_of(p).n
}

_m_part_name(p) := concat("", [_m_part_label(p), " can't be read: ", _m_part_prefix(_part_of(p)), _input_name(array.slice(p, 1, count(p)))]) if _m_part_unreached(p)

else := _input_name(p)

_m_part_label(p) := concat("", [_m_part_prefix(_part_of(p)), _part_of(p).alias])

_m_part_prefix(m) := "" if m.of == null

_m_part_prefix(m) := concat("", [_s_parent_key(m.of), "."]) if m.of != null

_m_paths_named(check, name) := [p | some side in _m_sides(check); some p in _m_side_paths(side); is_array(p); _input_name(p) == name]

_m_side_paths(side) := [side] if is_array(side)

_m_side_paths(side) := _side_paths(side) if not is_array(side)

_m_step_key(_, step) := step if is_string(step)

_m_step_key(_, step) := step if is_number(step)

_m_step_key(_, step) := k if {
	_is_ref(step)
	k := _ref_shown(step.ref)
	is_string(k)
}

_m_step_key(_, step) := k if {
	is_object(step)
	object.keys(step) == {"named_by"}
	is_string(step.named_by)
	k := input["ergo/names"][step.named_by]
	is_string(k)
}

_m_step_key(subj, step) := k if {
	is_object(step)
	is_object(subj)
	k := _fb(subj, step)[_fk(step)]
	is_string(k)
}

_m_holder(step) := "a list" if is_number(step)

_m_holder(step) := "an object" if not is_number(step)

_m_faults(subj, check) := [_m_isnt_piece(s.name, s.value, kind, "unusable") |
	some f in _m_fault(subj, check)
	s := _m_shown(subj, f[0])
	s.state == "value"
	kind := f[1]
]

_m_ref_blocked(check) := [m |
	some r in sort(_check_refs(check))
	_ref_state(r) in {"unusable", "not_an_object"}
	not _ref_walks(r)
	some m in _m_ref_break_pieces(r)
]

_m_ref_breaks(r) := [c.text | some c in _m_ref_break_pieces(r)]

_m_ref_break_pieces(r) := [_m_isnt_piece(_ref_name(prefix), v, _m_holder(k), "unusable") |
	some i in numbers.range(count(r) - 1, 1)
	prefix := array.slice(r, 0, i)
	v := _m_prefix_read(prefix)
	v != _absent
	v != null
	k := _key(r[i])
	not _can_hold(v, k)
]

_m_prefix_read(prefix) := _ref_read(prefix) if not _params_prefix(prefix)

_m_prefix_read(prefix) := _m_resolved_prefix(null, prefix) if _params_prefix(prefix)

_m_walk_ref_faults(subj, check) := [] if {
	count(_m_tally_parts(check)) > 0
} else := _m_walk_ref_faults_of(subj, check)

_m_walk_ref_faults_of(subj, check) := array.concat(array.concat(array.concat(array.concat(_m_ref_blocked(check), _m_unusable_ref_walks(check)), _m_unusable_side_walks(subj, check)), _m_text_ref_walks(check)), _m_text_side_walks(subj, check))

_m_text_ref_walks(check) := [_m_clause("list", _ref_label(r), _text_ref_state(r), _m_text_walk_text(null, r))] if {
	r := check.values.ref
	_text_walked_ref(check, r)
	_text_ref_state(r)
} else := []

_m_text_side_walks(subj, check) := [_m_clause("list", _input_name(p), _text_walk_state(subj, p), _m_text_walk_text(subj, p))] if {
	check.ignoring
	_list_cmp(check)
	check.cmp in _membership_ops
	_rwalking(subj, check.right)
	p := _rpath(check.right)
	_text_walk_state(subj, p)
} else := []

_m_text_walk_text(x, r) := _m_joined(_m_fail_parts("unusable", fails, roots)) if {
	roots := _dotted_roots([r])
	w := _rwalk_run(x, r)
	fails := array.concat(array.concat([_rwalk_broken(x, r, f) | some f in w.fails], [f | some e in w.items; some f in _m_text_item_fails(e, roots)]), _walk_stop(w))
}

_m_text_item_fails(e, roots) := [{"path": e.c, "item": e.i, "cause": "unusable", "value": e.v, "msg": _m_isnt(_m_item_name(e.c, roots), e.v, "text")}] if {
	not _walk_marked(e.v)
	e.v != null
	not is_string(e.v)
} else := _rwalk_item_fails(e, roots)

_m_unusable_ref_walks(check) := [_m_clause("root", _ref_label(r), "unusable", _ref_walk_text(r)) | some r in sort(_check_refs(check)); _ref_failed_walk(r); _ref_state(r) == "unusable"; not _text_walked_ref(check, r)]

_m_unusable_side_walks(subj, check) := [_m_clause("root", s.name, "unusable", s.text) | some side in _m_sides(check); _walked_side(side); s := _m_shown(subj, side); s.state == "unusable"]

_m_ref_list_fault(check) := [[check.values, k]] if {
	check.ignoring
	_is_ref(check.values)
	not _ref_walks(check.values.ref)
	_ref_state(check.values.ref) == "value"
	k := _text_list_kind(_ref_shown(check.values.ref))
} else := [[check[f], _m_right_kind(cmp, v)]] if {
	not check.ignoring
	some f in _list_argument_keys
	_is_ref(check[f])
	cmp := _m_ref_cmp(check.op, f)
	_ref_state(check[f].ref) == "value"
	v := _ref_shown(check[f].ref)
	not _list_right_usable(cmp, v)
} else := []

_m_ref_cmp(op, "values") := "includes_all" if op == "includes"

_m_ref_cmp(op, "values") := "excludes_all" if op == "excludes"

_m_ref_cmp(op, f) := op if {
	not op in _single_contain_ops
	f in _list_argument_keys
}

_m_fault(subj, check) := [f | some g in array.concat(_m_fault_groups_early(subj, check), _m_fault_groups_late(subj, check)); some f in g]

_m_fault_groups_early(subj, check) := [_m_fault_1(subj, check), _m_fault_2(subj, check), _m_fault_3(subj, check), _m_fault_4(subj, check), _m_fault_5(subj, check), _m_fault_6(subj, check)]

_m_fault_groups_late(subj, check) := [_m_fault_7(subj, check), _m_fault_8(subj, check), _m_fault_9(subj, check), _m_fault_10(subj, check), _m_fault_11(subj, check), _m_ref_list_fault(check)]

_m_fault_1(subj, check) := [[check.path, "a number"]] if {
	check.op in _range_ops
	not is_number(_found(subj, check.path))
} else := []

_m_fault_2(subj, check) := [[check.path, "text"]] if {
	check.op in _pattern_ops
	not is_string(_found(subj, check.path))
} else := []

_m_fault_3(subj, check) := [[check.path, "text or a list"]] if {
	check.op in _empty_list_ops
	not _string_or_list(_found(subj, check.path))
} else := []

_m_fault_4(subj, check) := [[check.path, "a list"]] if {
	check.op in _contain_ops
	not is_array(_found(subj, check.path))
} else := []

_m_fault_5(subj, check) := [[check.path, _m_list_of(_leaf_wants(check))]] if {
	check.op in _contain_ops
	v := _found(subj, check.path)
	is_array(v)
	not _items_fit(v, _leaf_wants(check))
} else := []

_m_fault_6(subj, check) := [[check.path, _m_kind(w)]] if {
	check.op == "equals"
	v := _found(subj, check.path)
	w := _arg(check.value)
	w != null
	type_name(v) != type_name(w)
} else := []

_m_fault_7(subj, check) := [[check.path, "text"]] if {
	check.op in _membership_ops
	check.ignoring
	not is_string(_found(subj, check.path))
} else := [[check.path, _m_kinds(vals)]] if {
	check.op in _membership_ops
	not check.ignoring
	v := _found(subj, check.path)
	vals := _wants(check.values)
	_value_list(vals)
	not _fits_list(v, vals)
} else := []

_m_fault_8(subj, check) := [f | some s in [check.left, check.right]; some f in _m_side_fault(subj, check, s)] if {
	check.op == "compare"
	not _list_cmp(check)
} else := []

_m_fault_9(subj, check) := fs if {
	_list_cmp(check)
	fs := array.concat(_m_list_left(subj, check), _m_list_right(subj, check))
	fs != []
} else := []

_m_list_right(subj, check) := [[check.right, k]] if {
	check.ignoring
	not _rwalking(subj, check.right)
	_lstate(check, subj) == "value"
	not _lfailed(check, subj)
	k := _text_list_kind(_lvalue(check, subj))
} else := [[check.right, _m_right_kind(check.cmp, r)]] if {
	not check.ignoring
	_lstate(check, subj) == "value"
	not _lfailed(check, subj)
	r := _lvalue(check, subj)
	not _list_right_usable(check.cmp, r)
} else := []

_m_right_kind(_, r) := "a list" if not is_array(r)

_m_right_kind(cmp, r) := "a list of patterns" if {
	is_array(r)
	cmp in _pattern_ops
}

_m_right_kind(cmp, r) := "a list with at least one value" if {
	r == []
	cmp in _all_cmps
}

_m_right_kind(cmp, r) := "a list of one kind of value" if {
	is_array(r)
	_mixed_types(r)
	cmp in (_membership_ops | _all_cmps)
}

_m_list_left(subj, check) := [[check.left, "text"]] if {
	check.ignoring
	v := _found(subj, check.left)
	not is_string(v)
} else := [] if {
	check.ignoring
} else := [[check.left, "text"]] if {
	check.cmp in _pattern_ops
	not is_string(_found(subj, check.left))
} else := [[check.left, "a list"]] if {
	check.cmp in _list_left_cmps
	not is_array(_found(subj, check.left))
} else := [[check.left, _m_kinds(r)]] if {
	check.cmp in _membership_ops
	r := _rfound(subj, check.right)
	is_array(r)
	not _mixed_types(r)
	not _fits_list(_found(subj, check.left), r)
} else := [[check.left, _m_list_of(r)]] if {
	check.cmp in _all_cmps
	l := _found(subj, check.left)
	r := _rfound(subj, check.right)
	is_array(l)
	_list_right_usable(check.cmp, r)
	not _items_fit(l, r)
} else := [[check.left, _m_list_of([r])]] if {
	check.cmp in _single_contain_ops
	l := _found(subj, check.left)
	r := _found(subj, check.right)
	is_array(l)
	not _items_fit(l, [r])
} else := []

_m_fault_10(subj, check) := fs if {
	check.op == "compare_time"
	fs := [[s, "a time"] | some s in [check.left, check.right]; v := _m_side_value(subj, s); not _m_time(v)]
	fs != []
} else := []

_m_fault_11(subj, check) := [[check.left, concat("", ["a time written like ", _m_print(r)])]] if {
	check.op == "compare_time"
	l := _m_side_value(subj, check.left)
	r := _m_side_value(subj, check.right)
	_m_time(l)
	_m_time(r)
	not _timestamps(l, r)
} else := []

_m_time(v) if _rfc3339_shaped(v)

_m_time(v) if is_number(v)

_m_time(v) if _date_shaped(v)

_m_side_value(subj, side) := _found(subj, side) if is_array(side)

_m_side_value(_, side) := v if {
	_basic_form(side) == "literal"
	v := _written(side)
}

_m_side_value(subj, side) := v if {
	_side_form(side) in _derived_forms
	[v] := _side_eval(subj, side).v
}

_m_side_fault(subj, check, side) := f if {
	f := _m_parts_fault(subj, side)
	f != []
} else := [[side, k]] if {
	k := _m_side_kind(subj, check, side)
	v := _m_side_value(subj, side)
	not _m_fits_kind(v, k)
}

_m_parts_fault(subj, side) := fs if {
	_side_form(side) == "elapsed"
	fs := [[p, "a time"] | some p in [side.elapsed_from, side.elapsed_to]; v := _found(subj, p); not _m_time(v)]
	fs != []
} else := [[side.elapsed_from, concat("", ["a time written like ", _m_print(r)])]] if {
	_side_form(side) == "elapsed"
	l := _found(subj, side.elapsed_from)
	r := _found(subj, side.elapsed_to)
	not _elapsed_times(l, r)
}

_m_parts_fault(subj, side) := [[p, "a number"] | some p in side.add; v := _found(subj, p); not is_number(v)] if _side_form(side) == "add"

_m_parts_fault(subj, side) := [[p, "text"] | some p in side.join; v := _found(subj, p); not is_string(v)] if _side_form(side) == "join"

_m_side_kind(_, check, _) := "a number" if "within" in object.keys(check)

_m_side_kind(_, check, _) := "text" if check.ignoring

_m_side_kind(_, check, _) := "text" if {
	not "within" in object.keys(check)
	check.cmp in _text_cmps
}

_m_side_kind(_, check, _) := "a number" if {
	not "within" in object.keys(check)
	not check.cmp in _text_cmps
	not check.cmp in {"eq", "ne", "includes", "excludes"}
}

_m_side_kind(subj, check, side) := _m_contain_kind(_m_side_value(subj, side)) if {
	check.cmp in _single_contain_ops
	side == check.left
}

_m_contain_kind(v) := "a list" if not is_array(v)

_m_contain_kind(v) := _m_list_of([""]) if {
	is_array(v)
	not _items_fit(v, [""])
}

_m_side_kind(subj, check, side) := _m_kind(o) if {
	not "within" in object.keys(check)
	not check.ignoring
	check.cmp in _equality_cmps
	side == check.left
	_basic_form(check.left) != "literal"
	o := _m_side_value(subj, check.right)
}

_m_side_kind(subj, check, side) := _m_kind(o) if {
	not "within" in object.keys(check)
	not check.ignoring
	check.cmp in _equality_cmps
	side == check.right
	_basic_form(check.left) == "literal"
	o := _m_side_value(subj, check.left)
}

_m_fits_kind(v, k) if _m_kind(v) == k

_for_is_free(item, names) if _for_free(item, names)

else := false

_for_free(item, names) if {
	aliases := {concat("", ["$", a]) | some a, _ in names; not startswith(a, "ergo/"); not a in object.keys(_for_names)}
	not _for_reads_alias(item, aliases)
}

_for_reads_alias(item, aliases) if {
	some c in item.whose
	walk(c, [_, x])
	is_array(x)
	count(x) > 0
	x[0] in aliases
}

_m_free_text(f, x, t) := t if object.get(x, "free", false) == true

else := concat("", [object.get(f, "said", f.item), ": ", t])

_m_root_why(f) := f.why if object.get(f, "root_why", false) == true

else := _m_unread_text(f)

_for_why(_, _, _, _, _, null) := null

_for_why(_, _, _, _, wh, failure) := failure if {
	failure != null
	wh.undecided == []
}

_for_counts_a_root(c) if {
	walk(c, [_, y])
	is_object(y)
	some f in _tally_forms
	p := object.get(y, f, null)
	is_array(p)
	_m_off_path(p)
}

_for_own_read_fails(c, e) if {
	fe := _focus_of(e, c)
	some x in _walk_sides_paths(c)
	is_array(x[0])
	not _walk_outside(x[0])
	_read_state(fe.iv, x[0]) in _failed_read_states
}

_for_root_why(c, cause, subj) := [t] if {
	t := _m_walked_root_text(c, cause)
} else := ts if {
	_for_counts_a_root(c)
	_root_read_flaw(subj, c) == cause
	ts := _m_cond_root_texts(subj, c)
	ts != []
} else := []

_for_why(first, item, e, names, wh, failure) := object.union(failure, {"why": []}) if {
	failure != null
	wh.undecided != []
	some c in item.whose
	_reads_input_key(c)
	_for_is_free({"whose": [c]}, names)
} else := object.union(failure, _for_own_why_of(first, e, own)) if {
	failure != null
	wh.undecided != []
	_for_root_fails(item, e, names)
	own := _for_own_texts(item, e, names)
	own != []
} else := object.union(failure, {"why": [ts[0]], "root_why": true, "free": true}) if {
	failure != null
	wh.undecided != []
	ts := [t |
		some c in item.whose
		cause := _for_focus_cause(c, e) with input as {"ergo/names": names}
		_for_cause_undecided(cause, c) with input as {"ergo/names": names}
		not _for_own_read_fails(c, e)
		said := _for_root_why(c, _m_undecided(cause), object.get(names, "ergo/subject", null)) with input as {"ergo/names": names}
		some t in said
	]
	count(ts) > 0
} else := object.union(failure, {"why": [_m_tally_item("count_of", e, set())[0][1]]}) if {
	failure != null
	wh.undecided != []
	some c in item.whose
	_focus_lost(e, c)
} else := object.union(failure, {"why": [ms[0][0]], "root_why": true, "free": ms[0][1]}) if {
	failure != null
	wh.undecided != []
	ms := [[m, _for_is_free({"whose": [c]}, names)] |
		some c in item.whose
		cause := _for_focus_cause(c, e) with input as {"ergo/names": names}
		_for_cause_undecided(cause, c) with input as {"ergo/names": names}
		off := [_m_aliased(t) | some t in _m_keyed_off(object.get(names, "ergo/subject", null), c, cause)] with input as {"ergo/names": names}
		some m in off
	]
	count(ms) > 0
	not _for_own_why(first, item, e, names)
} else := object.union(failure, {"why": [ms[0]]}) if {
	failure != null
	wh.undecided != []
	pairs := [[_m_why_text(_m_item_name(fe.i, set()), _m_aliased(said)), _m_own_said(said, roots)] |
		some c in item.whose
		fe := _focus_of(e, c)
		cause := _for_focus_cause(c, e) with input as {"ergo/names": names}
		_for_cause_undecided(cause, c) with input as {"ergo/names": names}
		said := _m_whose_said_in(item, names, c, fe.iv, cause)
		roots := _m_keyed_roots(object.get(names, "ergo/subject", null), c, cause)
	] with input as {"ergo/names": names}
	ms := _for_own_first(first, pairs)
	count(ms) > 0
} else := failure

_for_whose_item_clause(item, e, names, wh) := clause if {
	wh.undecided != []
	clause := _for_whose_own(item, e) with input as {"ergo/names": names}
}

_for_whose_own(_, e) := _m_clause("item", name, "not_an_object", _m_isnt(name, e.iv, "an object")) if {
	not is_object(e.iv)
	name := _m_item_name(e.i, set())
}

_for_whose_own(item, e) := clauses[0] if {
	is_object(e.iv)
	clauses := [x |
		some c in item.whose
		_for_focus_cause(c, e) != "satisfied"
		x := _for_cond_clause(c, e)
	]
}

_for_cond_clause(c, e) := _m_item_clause(_m_item_name(e.i, set()), cause, [_m_clause("root", m, cause, m)]) if {
	_focus_lost(e, c)
	p := {"op": "present", "path": e.r}
	cause := _row_cause(p, e.iv, "")
	m := _message(p, e.iv, cause)
} else := _m_clause("item", name, "not_an_object", _m_isnt(name, fe.iv, "an object")) if {
	e.r != []
	fe := _focus_of(e, c)
	fe.r == []
	not is_object(fe.iv)
	some p in _condition_paths(c)
	p != []
	not _walk_outside(p)
	name := _m_item_name(fe.i, set())
} else := _m_item_clause(_m_item_name(fe.i, set()), cause, said) if {
	fe := _focus_of(e, c)
	said := _once(_for_cond_own(c, fe, object.get(_for_names, "ergo/subject", null)))
	cause := _for_said_cause(said)
	cause != "satisfied"
}

_for_said_cause(said) := _worst_or_value({x.cause | some x in said}) if said != []

else := "satisfied"

_for_cond_own(c, fe, subj) := array.concat(bases, _for_own_said(c, fe, subj)) if {
	bases := [_m_clause("root", x[1], x[0], x[1]) | some x in _m_cond_base_said(fe.iv, c)]
	_for_base_first(c, subj)
} else := array.concat(_for_own_said(c, fe, subj), [_m_clause("root", x[1], x[0], x[1]) | some x in _m_cond_base_said(fe.iv, c)])

_for_base_first(c, subj) if {
	ps := _condition_paths(c)
	some i, p in ps
	_ref_step_flawed(p)
	every q in array.slice(ps, 0, i) {
		_for_blocked(c, q, subj)
	}
}

_for_own_said(c, fe, subj) := [_m_clause("root", m, cause, m) |
	s := _for_own_check(c, subj)
	cause := _focus_cause(s, fe)
	not cause in _not_failing_causes
	m := _message(s, fe.iv, cause)
]

_for_own_check(c, subj) := c if {
	not _for_blocks(c, subj)
} else := object.union(c, {"right": {"literal": []}}) if {
	c.op == "compare"
	c.cmp in {"in", "not_in"}
	not _for_side_blocked(c, c.left, subj)
	_for_side_blocked(c, c.right, subj)
} else := object.union(c, {"left": c[f], "right": c[f]}) if {
	c.op == "compare"
	some f in _compare_side_list
	not _for_side_blocked(c, c[f], subj)
	some g in _compare_side_list
	g != f
	_for_side_blocked(c, c[g], subj)
} else := object.union(c, {"left": c[f], "right": {"literal": "1970-01-01T00:00:00Z"}}) if {
	c.op == "compare_time"
	some f in _compare_side_list
	not _for_side_blocked(c, c[f], subj)
	some g in _compare_side_list
	g != f
	_for_side_blocked(c, c[g], subj)
} else := object.union(c, {f: stand_ins[f]}) if {
	stand_ins := _for_stand_ins[c.op]
	some f, _ in stand_ins
	_for_blocked(c, c[f].ref, subj)
	not _for_blocked(c, c.path, subj)
}

_for_stand_ins := {
	"includes": {"value": null, "values": [null]},
	"excludes": {"value": null, "values": [null]},
	"includes_some": {"values": [null]},
	"not_includes_all": {"values": [null]},
	"in": {"values": []},
	"not_in": {"values": []},
	"matches_any": {"patterns": ["x"]},
	"not_matches_any": {"patterns": ["x"]},
}

_for_blocks(c, subj) if {
	some p in array.concat(_condition_paths(c), [c[f].ref | some f in ["value", "values", "patterns"]; _is_ref(object.get(c, f, null))])
	_for_blocked(c, p, subj)
}

_for_side_blocked(c, side, subj) if {
	some p in _side_paths(side)
	_for_blocked(c, p, subj)
}

_for_blocked(_, p, _) if _ref_step_flawed(p)

_for_blocked(c, p, subj) if {
	_walk_outside(p)
	_root_read_flaw(subj, _marked_whose([c])[0]) != ""
}

_for_own_first(true, pairs) := array.concat([m | some [m, true] in pairs], [m | some [m, false] in pairs])

_for_own_first(false, pairs) := [m | some [m, _] in pairs]

_for_own_why(true, item, e, names) if {
	some c in item.whose
	fe := _focus_of(e, c) with input as {"ergo/names": names}
	cause := _for_focus_cause(c, e) with input as {"ergo/names": names}
	_for_cause_undecided(cause, c) with input as {"ergo/names": names}
	roots := _m_keyed_roots(object.get(names, "ergo/subject", null), c, cause) with input as {"ergo/names": names}
	_m_own_said(_m_whose_said_in(item, names, c, fe.iv, cause), roots) with input as {"ergo/names": names}
}

_for_own_why_of(true, e, own) := {"why": [_m_why_text(_m_item_name(e.i, set()), own[0])]}

_for_own_why_of(false, _, own) := {"own": own}

_for_root_fails(item, e, names) if {
	some c in item.whose
	cause := _for_focus_cause(c, e) with input as {"ergo/names": names}
	_for_cause_undecided(cause, c) with input as {"ergo/names": names}
	subj := object.get(names, "ergo/subject", null)
	count(array.concat(_for_root_why(c, _m_undecided(cause), subj), _m_keyed_off(subj, c, cause))) > 0 with input as {"ergo/names": names}
}

_for_root_fails(item, e, names) if {
	some c in item.whose
	cause := _for_focus_cause(c, e) with input as {"ergo/names": names}
	_for_cause_undecided(cause, c) with input as {"ergo/names": names}
	not _root_read_flaw(object.get(names, "ergo/subject", null), c) in _tolerated_root_flaws with input as {"ergo/names": names}
}

_for_own_texts(item, e, names) := [t |
	some c in item.whose
	cause := _for_focus_cause(c, e) with input as {"ergo/names": names}
	_for_cause_undecided(cause, c) with input as {"ergo/names": names}
	fe := _focus_of(e, c)
	some x in _walk_sides_paths(c)
	is_array(x[0])
	not _walk_outside(x[0])
	read := _for_own_read(c, fe.iv, x[0])
	own := read[0]
	own in _failed_read_states
	subj := object.get(names, "ergo/subject", null)
	roots := {piece | some r in array.concat(array.concat(_for_root_why(c, _m_undecided(own), subj), _m_keyed_off(subj, c, own)), _m_cond_root_texts(subj, c)); some piece in split(r, "; ")} with input as {"ergo/names": names}
	said := _m_whose_said_in(item, names, read[1], fe.iv, own) with input as {"ergo/names": names}
	parts := [y | some z in split(said, "; "); some y in split(z, ", and "); not y in roots; not regex.match(`^and [0-9]+ more$`, y)]
	parts != []
	t := _m_aliased(concat(", and ", parts))
]

_for_own_read(c, iv, p) := [s, st] if {
	st := _root_stand_in(c)
	st.op in (_contain_ops | _pattern_ops)
	st.path == p
	s := _row_cause(st, iv, "")
	s in _failed_read_states
} else := [_side_state(iv, p), c]

_m_whose_why(first, f) := _for_why(first, wo[0], wo[1], wo[2], wo[3], f) if {
	wo := f.whose_of
	_for_root_fails(wo[0], wo[1], wo[2])
} else := _for_why(first, wo[0], wo[1], wo[2], wo[3], f) if {
	wo := f.whose_of
	_for_own_texts(wo[0], wo[1], wo[2]) != []
} else := f

_m_inner_text(check, f) := _m_inner_text_of(check, _m_whose_why(false, f))

_m_inner_text_of(check, f) := [_m_why_text(_m_for_item_name(check, f.path), f.own[0])] if count(object.get(f, "own", [])) > 0

else := ts if {
	ts := _m_root_why(f)
	ts != []
} else := [concat("", [_m_for_item_name(check, f.path), ": ", substring(w, indexof(w, ": ") + 2, -1)]) |
	count(object.get(f, "rest", [])) == 0
	some w in object.get(f, "why", [])
	contains(w, ": ")
]

_m_inner_free(f) := _m_inner_free_of(_m_whose_why(false, f))

_m_inner_free_of(f) := false if count(object.get(f, "own", [])) > 0

else := object.get(f, "free", false)

_m_with_why(f) := object.union(f, {"msg": w.why}) if {
	w := _m_whose_why(true, f)
	"why" in object.keys(w)
} else := f

_m_own_said(said, roots) if {
	some x in split(said, "; ")
	some y in split(x, ", and ")
	not y in roots
}

default _m_own_said(_, _) := false

_m_keyed_roots(subj, c, cause) := ms if ms := _m_keyed_off(subj, c, cause)

else := []

_m_why_text(name, m) := concat("", [name, " ", trim_prefix(m, "the subject ")]) if startswith(m, "the subject ")

else := concat("", [name, ": ", m])

_m_strip(f) := object.union(object.remove(f, _failed_internal_keys), object.union({"failed_assertions": [_m_strip_line(l) | some l in f.failed_assertions]}, _m_strip_items(f))) if "failed_assertions" in object.keys(f)

else := object.remove(f, _failed_internal_keys)

_m_strip_items(f) := {"failed_items": [object.remove(x, ["msg", "text", "free"]) | some x in f.failed_items]} if "failed_items" in object.keys(f)

else := {}

_m_strip_line(l) := object.union(object.remove(l, _line_internal_keys), {"items": [object.remove(x, ["msg", "own"]) | some x in l.items]}) if "items" in object.keys(l)

else := object.remove(l, _line_internal_keys)

_for_message(check, subj, r) := _m_joined(_for_empty_texts(check, subj, r)) if r.failed == []

_m_for_empty(check, subj, cause) := cs if {
	ls := [t | some item in check.items; some t in _m_key_list_texts(subj, item.path, object.get(item, "if_any", false) == true)]
	ls != []
	cs := _once(array.concat([t | some item in check.items; some t in _m_key_texts(item.path)], ls))
} else := cs if {
	cause in _no_value_states
	cs := _once([c | some item in check.items; some c in _m_key_states(subj, _m_for_item(item), cause)])
	cs != []
} else := cs if {
	cause in _no_value_states
	cs := _once([concat("", [_m_unbound_name(check, s), " is ", _m_state_word(cause)]) | some item in check.items; some s in _m_sources(subj, _m_for_item(item)); s.state == cause])
	cs != []
} else := cs if {
	cause == "unusable"
	faults := _once([c | some item in check.items; some c in array.concat(_m_key_faults(subj, _m_for_item(item)), _m_whose_ref_faults(item))])
	faults != []
	cs := _once(array.concat(faults, [c | some item in check.items; _m_picked_none(subj, item); some c in _m_list_found(subj, item.path)]))
} else := cs if {
	cs := _once([c | some item in check.items; _m_narrows(subj, item); some c in _m_list_found(subj, item.path)])
	cs != []
} else := cs if {
	cs := _once([c | some item in check.items; some c in _m_list_found(subj, item.path)])
	cs != []
} else := [_m_fallback_text(check)]

_m_unbound_name(check, s) := _input_name(array.concat([{"plain": substring(s.side[0], 1, -1)}], array.slice(s.side, 1, count(s.side)))) if {
	s.state == "absent"
	s.side[0] in {concat("", ["$", item.as]) | some item in check.items}
} else := s.name

_m_narrows(_, item) if count(object.get(item, "whose", [])) > 0

_m_narrows(_, item) if "pick" in object.keys(item)

_m_narrows(subj, item) if _value_at(subj, item.path) == []

_m_picked_none(subj, item) if {
	"pick" in object.keys(item)
	_value_at(subj, item.path) == []
}

_m_whose_ref_faults(item) := [_m_isnt(_ref_label(f[0].ref), _ref_shown(f[0].ref), f[1]) |
	some c in object.get(item, "whose", [])
	some f in _m_ref_list_fault(c)
]

_m_ref_faults_text(check) := [_m_isnt(_ref_label(f[0].ref), _ref_shown(f[0].ref), f[1]) | some f in _m_ref_list_fault(check)]

_m_for_item(item) := {"op": "present", "path": item.path, "whose": object.get(item, "whose", [])}

_m_list_found(subj, path) := [_m_is(_input_name(p), _value_at(subj, p))] if {
	i := min({j | some j in numbers.range(1, count(path)); is_array(_value_at(subj, array.slice(path, 0, j)))})
	p := array.slice(path, 0, i)
} else := []

_for_message(check, _, r) := _m_for_joined(_for_ents(check, r)) if r.failed != []

_for_key_in_items(ks, ents) if {
	some e in ents
	some k in ks
	contains(e.t, concat("", [": ", k]))
}

_for_whose_key_faults(check) := _m_root_sorted(_once([_m_isnt(_ref_label(seg.ref), _ref_read(seg.ref), "text") |
	some item in check.items
	some c in object.get(item, "whose", [])
	some [p, _] in _key_base_reads(c)
	some seg in p
	_ref_step_flaw(seg) == "unusable"
]))

_for_message_parts(check, subj, r) := _once([e.t | some e in _for_ents(check, r)]) if r.failed != []

else := split(_for_message(check, subj, r), "; ")

_for_key_once(check, r) := [k | some k in ks; not _m_said_in(k, object.get(r, "root_msgs", object.get(r, "other_roots", [])))] if {
	r.failed != []
	ks := _for_whose_key_faults(check)
	ks != []
	not _for_key_in_items(ks, _for_ents(check, r))
} else := []

_for_ents(check, r) := array.concat(
	[{"i": i, "t": t, "x": _m_extra_part(f, j)} | some i, f in r.failed; object.get(f, "hoisted", false) == true; some j, p in _m_for_part(check, r.failed, i, f); some t in _m_for_unled(said, p)],
	[{"i": i, "t": t, "x": _m_extra_part(f, j)} | some i, f in r.failed; object.get(f, "hoisted", false) != true; some j, p in _m_for_part(check, r.failed, i, f); some t in _m_for_unled(said, p)],
) if said := _m_for_said(check) | _m_for_tally_said(check)

_m_for_tally_said(check) := {_m_joined(xs) | some xs in _m_for_tally_lists(check)}

_m_for_tally_lists(check) := {xs |
	subj := object.get(input, ["ergo/names", "ergo/subject"], null)
	walk(check, [_, c])
	is_object(c)
	ys := _walked_tallies(c)
	some cause in _value_fault_causes
	xs := _m_walked_tally_texts(subj, ys, cause)
	xs != []
}

_m_tally_grouped(check, once) := [t |
	lists := [xs | some xs in _m_for_tally_lists(check); count(xs) > 3; every x in xs { x in once }]
	some m in once
	not _m_later_piece(lists, m)
	t := _m_tally_unit(lists, m)
]

_m_later_piece(lists, m) if {
	some xs in lists
	some j, x in xs
	j > 0
	x == m
}

_m_tally_unit(lists, m) := _m_joined(xs) if {
	some xs in lists
	xs[0] == m
} else := m

_m_for_said(check) := {x[1] | some x in _m_for_said_pairs(check)}

_m_for_said_pairs(check) := {[cause, t] |
	walk(check, [_, c])
	is_object(c)
	_list_phrase(c)
	some cause in _value_fault_causes
	t := _m_walked_root_text(c, cause)
}

_m_for_unled(said, p) := [t] if {
	_walk_kind(p) == "item"
	some t in said
	endswith(p, concat("", [": ", t]))
} else := [t, substring(p, 0, count(p) - count(tail))] if {
	_walk_kind(p) == "item"
	some t in said
	tail := concat("", [", and ", t])
	endswith(p, tail)
} else := [t, concat("", [substring(p, 0, i + 2), substring(p, (i + count(t)) + 8, -1)])] if {
	_walk_kind(p) == "item"
	some t in said
	i := indexof(p, concat("", [": ", t, ", and "]))
	i > 0
} else := [t, concat("", [substring(p, 0, i), substring(p, (i + count(t)) + 6, -1)])] if {
	_walk_kind(p) == "item"
	some t in said
	i := indexof(p, concat("", [", and ", t, ", and "]))
	i > 0
} else := [p]

_m_for_joined(ents) := concat("; ", _once([e.t | some e in ents])) if count(ents) <= 3

_m_for_joined(ents) := concat("; ", _once([e.t | some e in ents])) if {
	count(ents) > 3
	count(_m_for_counted(ents)) <= 3
}

_m_for_joined(ents) := concat("; ", array.concat(_once([e.t | some e in ents; _m_kept(e, shown, ents)]), [concat("", ["and ", _literal_text(count(counted) - 3), " more"])])) if {
	count(ents) > 3
	counted := _m_for_counted(ents)
	count(counted) > 3
	shown := array.slice(counted, 0, 3)
}

_m_for_counted(ents) := _once([_m_item_lead(e.t) | some e in ents; e.x == false; _walk_kind(e.t) == "item"])

_m_item_lead(t) := concat(": ", [_m_item_head(p) | some i, p in ps; i < n]) if {
	ps := _m_quote_split(t, ": ")
	n := count([i | some i, _ in ps; _m_items_up_to(ps, i)])
}

_m_items_up_to(ps, i) if {
	every j in numbers.range(0, i) {
		_walk_kind(ps[j]) == "item"
	}
}

_m_item_head(p) := concat("", [x[0], " of ", split(x[1], " ")[0]]) if x := _member_parts(p)

else := substring(p, 0, o + s) if {
	o := indexof(p, " of ") + 4
	s := indexof(substring(p, o, -1), " ")
	s >= 0
} else := p

_m_kept(e, shown, _) if {
	e.x == false
	_m_kept_text(e.t, shown)
}

_m_kept(e, shown, ents) if {
	e.x == true
	some o in ents
	o.i == e.i
	o.x == false
	_m_kept_text(o.t, shown)
}

_m_kept_text(t, shown) if not _m_cut_item(t, shown)

_m_cut_item(t, shown) if {
	_walk_kind(t) == "item"
	not _m_item_lead(t) in shown
}

_m_for_part(_, _, _, f) := _m_for_fail(_m_with_why(f)) if f.cause != "ambiguous"

_m_for_part(check, _, _, f) := [concat("", [object.get(f, "said", f.item), ": ", _m_tie(check, 1, f.failed_items)])] if {
	f.cause == "ambiguous"
	_m_nested_tie(f)
}

_m_for_part(check, failed, i, f) := [_m_tie(check, 0, failed)] if {
	f.cause == "ambiguous"
	not _m_nested_tie(f)
	not _m_earlier_tie(failed, i)
}

_m_for_part(_, failed, i, f) := [] if {
	f.cause == "ambiguous"
	not _m_nested_tie(f)
	_m_earlier_tie(failed, i)
}

_m_nested_tie(f) if {
	some x in object.get(f, "failed_items", [])
	x.cause == "ambiguous"
}

_m_earlier_tie(failed, i) if {
	some j, g in failed
	j < i
	g.cause == "ambiguous"
	not _m_nested_tie(g)
}

_m_for_fail(f) := [q | some p in f.msg; q := _m_unskipped(p, object.get(f, "skip", [])); q != ""] if "msg" in object.keys(f)

_m_for_fail(f) := [_m_isnt(object.get(f, "bare", object.get(f, "said", f.item)), object.get(f, "raw", f.value), "an object")] if {
	not "msg" in object.keys(f)
	f.cause == "not_an_object"
	not is_object(object.get(f, "raw", f.value))
}

_m_for_fail(f) := array.concat([_m_under(object.get(f, "said", f.item), q) | some g in _m_for_groups(f); some q in _m_second_tally_pieces(f, _m_group_text(g))], [_m_free_text(f, x, t) | some x in object.get(f, "failed_items", []); some t in _m_inner_fail(x)]) if {
	not "msg" in object.keys(f)
	not _m_bare_item(f)
	f.failed_assertions != []
}

_m_for_groups(f) := array.concat(_m_groups([q | some q in qs; not _m_more_clause(q)], _m_two_list(f)), [[q] | some q in qs; _m_more_clause(q)]) if {
	lines := [_m_tally_pieces(l, _m_line_msg(l, f)) | some l in f.failed_assertions]
	qs := _once([q | some k, ps in lines; some p in ps; q := _m_unskipped(p, object.get(f.failed_assertions[k], "skip", object.get(f, "skip", []))); q != ""])
}

_m_tally_pieces(l, ps) := [q | some p in ps; some q in _m_top_split(p, "; ")] if {
	not "items" in object.keys(l)
	_m_tally_line(l.assertion)
} else := ps

_m_second_tally_pieces(f, t) := [_m_releaded(lead, q) | some q in _m_top_split(t, "; ")] if {
	_m_two_list(f)
	some l in f.failed_assertions
	"items" in object.keys(l)
	_m_tally_line(l.assertion)
	lead := _m_lead_of(t)
	lead != ""
} else := [t]

_m_releaded(lead, q) := concat("", [lead, ": ", q]) if {
	_walk_kind(q) == "item"
	not startswith(q, concat("", [lead, ": "]))
} else := q

_m_tally_line(a) if contains(a, "count of ")

_m_tally_line(a) if contains(a, "sum of ")

_m_unskipped(p, skip) := p if skip == []

else := concat("; ", [y |
	xs := split(p, "; ")
	some x in xs
	not _m_skipped(x, skip)
	not _m_more_of_skipped(x, xs, skip)
	y := concat(", and ", [z | some z in split(x, ", and "); not z in skip])
	y != ""
])

_m_skipped(x, skip) if x in skip

_m_skipped(x, skip) if _m_after_lead(_m_lead_of(x), x) in skip

_m_more_of_skipped(x, xs, skip) if {
	regex.match(`^and [0-9]+ more$`, x)
	some y in xs
	_m_skipped(y, skip)
}

default _m_extra_part(_, _) := false

_m_extra_part(f, j) if {
	f.cause != "ambiguous"
	not "msg" in object.keys(f)
	not _m_bare_item(f)
	f.failed_assertions != []
	not _m_two_list(f)
	gs := _m_for_groups(f)
	count(gs) > 1
	_m_lead_of(gs[j][0]) == ""
}

default _m_two_list(_) := false

_m_two_list(f) if {
	some l in f.failed_assertions
	"items" in object.keys(l)
}

_m_lead_of(t) := substring(t, 0, k) if {
	_walk_kind(t) == "item"
	cuts := [i | some i in array.concat(_m_cuts(t, ": "), _m_cuts(t, " is ")); i > 0; _m_outside_quotes(substring(t, 0, i))]
	count(cuts) > 0
	k := min(cuts)
	contains(substring(t, 0, k), " of ")
} else := ""

_m_cuts(t, sep) := [count(concat(sep, array.slice(ps, 0, k))) | some k in numbers.range(1, count(ps) - 1)] if ps := split(t, sep)

_m_outside_quotes(p) if count(split(replace(replace(p, "\\\\", ""), "\\\"", ""), "\"")) % 2 == 1

_m_groups(texts, two) := [texts] if count(texts) < 2

else := _m_grouped(texts, [_m_lead_of(t) | some t in texts], two)

_m_grouped(texts, ls, _) := [texts] if count(_m_leads(ls)) == 0

_m_grouped(texts, ls, true) := [[texts[j] | some j, l in ls; _m_in_group(l, lead, k, true)] | some k, lead in _m_pair_leads(ls)] if count(_m_leads(ls)) > 0

_m_grouped(texts, ls, false) := [[texts[j] | some j, l in ls; l == lead] | some lead in _m_list_leads(ls)] if count(_m_leads(ls)) > 0

_m_list_leads(ls) := [x[3] | some x in sort([[_m_list_at(ls, l), _m_lead_n(l), i, l] | some i, l in ls; not l in array.slice(ls, 0, i)])]

_m_list_at(ls, l) := min({i | some i, k in ls; _m_lead_list(k) == _m_lead_list(l)})

_m_lead_list(l) := p[1] if p := _item_parts(l)

else := l

_m_leads(ls) := [l | some i, l in ls; l != ""; not l in array.slice(ls, 0, i)]

_m_pair_leads(ls) := [x[2] | some x in sort([[_m_lead_n(l), i, l] | some i, l in ls; l != ""; not l in array.slice(ls, 0, i)])]

_m_lead_n(l) := to_number(tok) if {
	tok := split(substring(l, 5, -1), " ")[0]
	regex.match(`^[0-9]+$`, tok)
} else := 0

_m_in_group(l, lead, _, _) if l == lead

_m_in_group("", _, 0, true)

_m_after_lead(lead, x) := substring(x, count(prefix), -1) if {
	lead != ""
	prefix := concat("", [lead, ": "])
	startswith(x, prefix)
} else := x

_m_group_text(g) := g[0] if count(g) == 1

else := concat(", and ", _m_said_new(_m_first_marked(array.concat([g[0]], [_m_after_lead(_m_lead_of(g[0]), x) | some x in array.slice(g, 1, count(g))]))))

_m_for_fail(f) := [_m_free_text(f, x, t) | some x in f.failed_items; some t in _m_inner_fail(x)] if {
	not "msg" in object.keys(f)
	not _m_bare_item(f)
	f.failed_assertions == []
	count(object.get(f, "failed_items", [])) > 0
}

_m_for_fail(f) := [_m_named_item(f)] if {
	not "msg" in object.keys(f)
	not _m_bare_item(f)
	f.failed_assertions == []
	count(object.get(f, "failed_items", [])) == 0
}

_m_line_msg(l, f) := [p | some x in l.items; some p in _m_line_text(x, _m_pair_owns(f, x.item))] if "items" in object.keys(l)

_m_line_msg(l, f) := _m_pick_msg(l, _m_owns(f)) if not "items" in object.keys(l)

_m_pair_owns(f, item) if {
	every l in f.failed_assertions {
		_m_owned_for(l, item)
	}
}

else := false

_m_owned_for(l, item) if {
	"items" in object.keys(l)
	every x in l.items {
		_m_item_owned(x, item)
	}
}

_m_item_owned(x, item) if x.item != item

_m_item_owned(x, item) if {
	x.item == item
	is_array(x.own)
}

_m_line_text(x, false) := x.msg

_m_line_text(x, true) := x.own

_m_own_under(_, null) := null

_m_own_under(name, ms) := [_m_under(name, y) | some y in ms] if is_array(ms)

_m_pick_msg(l, false) := l.msg

_m_pick_msg(l, true) := l.own_msg

_m_all_owned(f) if {
	every l in f.failed_assertions {
		_m_owned(l)
	}
}

_m_owned(l) if {
	"items" in object.keys(l)
	every x in l.items {
		is_array(x.own)
	}
}

_m_owned(l) if {
	not "items" in object.keys(l)
	"own_msg" in object.keys(l)
}

_m_owns(f) if _m_all_owned(f)

else := false

_m_named_item(f) := _m_is(object.get(f, "said", f.item), f.value) if f.cause == "value"

_m_named_item(f) := concat("", [object.get(f, "bare", object.get(f, "said", f.item)), " is ", _m_state_word(f.cause)]) if f.cause in _no_value_states

_m_named_item(f) := _m_isnt(object.get(f, "bare", object.get(f, "said", f.item)), object.get(f, "raw", f.value), "an object") if f.cause == "not_an_object"

_m_named_item(f) := _m_isnt(object.get(f, "said", f.item), f.value, object.get(f, "wants", _m_walk_kind(f.value))) if f.cause == "unusable"

_m_tie(check, k, failed) := concat("", [_m_listed([f.item | some f in failed; f.cause == "ambiguous"]), " tie", _m_tie_on(check, k)])

_m_tie_on(check, k) := concat("", [" on ", _input_name(by)]) if {
	by := [item.pick.by | some j, item in check.items; j >= k; is_object(object.get(item, "pick", null)); "by" in object.keys(item.pick)][0]
	is_array(by)
} else := ""

_m_listed(names) := concat("", ["item ", concat(" and item ", [m[1] | some m in ms]), " of ", ms[0][2]]) if {
	ms := [m | some n in names; m := regex.find_all_string_submatch_n(`^item ([0-9]+) of (.+)$`, n, 1)[0]]
	count(ms) == count(names)
	count({m[2] | some m in ms}) == 1
} else := concat(" and ", names)

_m_walk_leaf(e, leaf, cause, roots) := t if {
	leaf != null
	t := _m_walked_root_text(leaf, cause)
} else := concat(", and ", off) if {
	leaf != null
	off := _m_keyed_off(object.get(input, ["ergo/names", "ergo/subject"], null), leaf, cause)
	off != []
} else := _m_leaf_in(e.i, concat("; ", bs), roots) if {
	leaf != null
	bs := _m_cond_base_texts(e.iv, leaf)
	bs != []
	not _key_item_unclean(e)
} else := _m_leaf_in(e.i, _m_unclean_said(leaf, e.iv, cause), roots) if {
	leaf != null
	_key_item_unclean(e)
} else := _m_leaf_in(e.i, _message(leaf, e.iv, cause), roots) if leaf != null

else := ""

_m_line(c, subj, cause) := _m_sentence(c, subj, cause)

_for_sentence_clauses(check, c, subj, cause) := _for_rooted_clauses(check, c, subj, cause, _for_sentence_roots(check, c, subj))

_for_rooted_clauses(_, _, _, "satisfied", _) := []

_for_rooted_clauses(_, c, _, cause, _) := [] if {
	cause != "satisfied"
	_m_params_unread(c)
}

_for_rooted_clauses(_, c, subj, cause, roots) := [x | some x in _m_walk_clauses(c, subj, cause, _walk_row(c, subj)); not _for_said_by_root(x, roots)] if {
	cause != "satisfied"
	not _m_params_unread(c)
	_walks(c)
}

_for_rooted_clauses(check, c, subj, cause, roots) := _once(_for_said_groups(c, said, roots, cause, whole)) if {
	cause != "satisfied"
	not _m_params_unread(c)
	not _walks(c)
	said := [[_m_piece_string(p) | some p in g] | some g in _message_said(c, subj, cause)]
	whole := _for_says_whole(check, c)
}

_for_said_groups(c, said, roots, cause, whole) := [_for_parts_clause(ts, cause) | ts := [p | some g in said; some p in g; not p in roots]; ts != []] if {
	count(said) > 1
	_ = whole
	not _for_tallies(c)
	every g in said {
		every p in g {
			is_string(p)
		}
	}
} else := [x | some g in said; some x in _for_group_clauses(g, roots, cause, whole)]

_for_tallies(c) if {
	some side in _m_sides(c)
	_m_tally_side(side)
}

_for_parts_clause([t], cause) := _m_clause("root", t, cause, t)

_for_parts_clause(ts, cause) := object.union(_m_clause("root", t, cause, t), {"parts": ts}) if {
	count(ts) > 1
	t := concat("; ", ts)
}

_for_says_whole(check, c) := false if _for_reads_an_alias(check, c)

else := true

_for_group_clauses(g, roots, cause, false) := [x | some p in g; some x in _for_piece_clauses(p, roots, cause)]

_for_group_clauses(g, roots, cause, true) := array.concat(
	[x | some p in g; not is_string(p); some x in _for_piece_clauses(p, roots, cause)],
	[_m_clause("root", t, cause, t) | ts := [p | some p in g; is_string(p); not p in roots]; ts != []; t := concat(", and ", ts)],
)

_for_piece_clauses(p, roots, cause) := [_m_clause("root", p, cause, p) | not p in roots] if is_string(p)

else := [x | some x in p; not _for_said_by_root(x, roots)]

_for_said_by_root(x, roots) if {
	x.kind != "item"
	x.text in roots
}

_for_item_clause(check, failed, k) := _for_item_clause_at(check, failed, k, _for_items_walked(check))

_for_item_clause_at(check, failed, k, walked) := _m_clause("item", t, "ambiguous", t) if {
	failed[k].cause == "ambiguous"
	not _m_nested_tie(failed[k])
	not _m_earlier_tie(failed, k)
	t := _m_tie(check, 0, failed)
	_ = walked
}

_for_item_clause_at(check, failed, k, walked) := _m_item_clause(f.said, "ambiguous", [_m_clause("item", t, "ambiguous", t)]) if {
	f := failed[k]
	f.cause == "ambiguous"
	_m_nested_tie(f)
	t := _m_tie(check, 1, f.failed_items)
	_ = walked
}

_for_item_clause_at(check, failed, k, walked) := c if {
	failed[k].cause != "ambiguous"
	c := _for_item_own(check, failed[k], walked)
}

_for_item_own(check, f, walked) := _for_whose_item_clause(check.items[0], e, _for_names, wh) if {
	e := walked.items[f.path]
	wh := _for_whose(check.items[0], e, _for_names)
	wh.undecided != []
	object.get(check.items[0], "whose", []) != []
	not _for_key_flawed(check)
}

_for_item_own(check, f, walked) := c if {
	not _for_whose_undecided(check, f, walked)
	c := _for_item_kept(check, f, walked)
}

_for_key_flawed(check) if _for_key_not_text(check)

_for_key_flawed(check) if _for_key_unread(check)

_for_whose_undecided(check, f, walked) if {
	not _for_key_flawed(check)
	object.get(check.items[0], "whose", []) != []
	_for_whose(check.items[0], walked.items[f.path], _for_names).undecided != []
}

_for_item_kept(check, f, walked) := _m_clause("item", f.said, f.cause, concat("; ", array.slice(f.msg, count(roots), count(f.msg)))) if {
	roots := f["ergo/why_roots"]
	_ = [check, walked]
}

else := _m_clause("item", f.said, f.cause, concat("; ", _m_for_fail(_m_with_why(f)))) if {
	_for_said_why(f)
	_ = [check, walked]
}

else := _m_clause("item", f.said, "not_an_object", _m_isnt(object.get(f, "bare", f.said), object.get(f, "raw", f.value), "an object")) if {
	f.cause == "not_an_object"
	not is_object(object.get(f, "raw", f.value))
}

else := _m_clause("item", f.said, f.cause, _m_named_item(f)) if {
	object.get(f, "failed_assertions", []) == []
	object.get(f, "failed_items", []) == []
}

else := object.union(_m_item_clause(f.said, _worst_or_value({own[0]} | {x.cause | some x in said}), said), {"text": own[1]}) if {
	count(check.items) == 1
	own := _for_owned_text(f)
	rest := [l | some l in array.slice(f.failed_assertions, 1, count(f.failed_assertions)); object.get(l, "own_msg", []) != f.failed_assertions[0].own_msg]
	said := _for_item_sentences(check, object.union(f, {"failed_assertions": rest}), _for_item_bound(check, f, walked), walked.roots)
}

else := _m_item_clause(f.said, _for_said_cause(said), said) if {
	f.failed_assertions != []
	count(check.items) == 1
	said := _for_item_sentences(check, f, _for_item_bound(check, f, walked), walked.roots)
	said != []
}

else := _m_item_clause(f.said, _for_said_cause(said), said) if {
	count(check.items) == 2
	said := _for_pairs_said(check, f, _for_item_bound(check, f, walked))
	said != []
}

_for_owned_text(f) := [l.cause, _m_under(f.said, l.own_msg[0])] if {
	_m_all_owned(f)
	l := f.failed_assertions[0]
	count(l.own_msg) == 1
	startswith(l.own_msg[0], "\u0001")
}

_for_pairs_said(check, f, names) := array.concat([x | firsts == []; some p in riders; some x in p[1]], [x[3] | some x in sort(array.concat(pairs, dead))]) if {
	w := _for_walk(check.items[1], object.get(names, "ergo/subject", null), names)
	own := [[j, _for_pair_parts(check, f, names, w, e)] | some j, e in w.items]
	firsts := [j | some [j, ps] in own; ps != []]
	riders := _for_rider_parts(check, f, names)
	pairs := [[j, 0, 0, _for_pair_clause(f, _for_item_name(check, w.items[j].i), said)] |
		some [j, ps] in own
		said := [x | some p in sort(array.concat(ps, [r | j == firsts[0]; some r in riders])); some x in p[1]]
		said != []
	]
	dead := [[_for_inner_at(check, w, x), 1, k, _m_clause("item", x.item, x.cause, t)] |
		some k, x in object.get(f, "failed_items", [])
		object.get(x, "free", false) != true
		some t in _m_inner_fail(x)
	]
}

_for_pair_clause(f, name, said) := _m_clause("item", name, _for_said_cause(said), concat(", and ", owns)) if {
	_m_pair_owns(f, name)
	owns := _once([t | some l in f.failed_assertions; some x in l.items; x.item == name; some t in x.own])
	owns != []
	every t in owns {
		not startswith(t, concat("", [name, ": "]))
	}
} else := _m_item_clause(name, _for_said_cause(said), said)

_for_pair_parts(check, f, names, w, e) := [[i, cs] |
	name := _for_item_name(check, e.i)
	some i, c in check.checks
	some l in f.failed_assertions
	l.assertion == check.assertions[i]
	some x in object.get(l, "items", [])
	x.item == name
	cs := _for_sentence_clauses(check, c, object.get(names, "ergo/subject", null), x.cause) with input as {"ergo/names": _bound(names, check.items[1].as, e.v, _walk_at(w, e))}
	cs != []
]

_for_rider_parts(check, f, names) := [[i, cs] |
	some i, c in check.checks
	_for_reads_an_alias(check, c)
	some l in f.failed_assertions
	l.assertion == check.assertions[i]
	not "items" in object.keys(l)
	cs := _for_sentence_clauses(check, c, object.get(names, "ergo/subject", null), l.cause) with input as {"ergo/names": names}
	cs != []
]

_for_inner_at(check, w, x) := min({j | some j, e in w.items; _for_item_name(check, e.i) == x.path} | {count(w.items)})

_for_items_walked(check) := object.union(_for_walked_items(check), {"roots": [_for_sentence_roots(check, c, object.get(_for_names, "ergo/subject", null)) | some c in check.checks]})

_for_walked_items(check) := {"w": w, "items": {_failed_name(e.i, d): e | some e in w.items}} if {
	w := _for_walk(check.items[0], object.get(_for_names, "ergo/subject", null), _for_names)
	d := _for_dotted(check)
}

_for_item_bound(check, f, walked) := _bound(_for_names, check.items[0].as, e.v, _walk_at(walked.w, e)) if e := walked.items[f.path]

_for_item_sentences(check, f, names, roots) := _for_in_list_order([y | some i, x in said; y := _for_new_parts(x, array.slice(said, 0, i))]) if {
	said := _once([_for_whole_list(x) |
		some i, c in check.checks
		_for_reads_an_alias(check, c)
		some l in f.failed_assertions
		l.assertion == check.assertions[i]
		some x in _for_rooted_clauses(check, c, object.get(names, "ergo/subject", null), l.cause, roots[i]) with input as {"ergo/names": names}
	])
}

_for_whole_list(x) := object.union(x, {"kind": "list"}) if {
	x.kind == "item"
	x.said == []
	is_string(x.name)
	_walk_kind(x.name) == "list"
} else := x

_for_new_parts(x, _) := x if x.kind == "item"

_for_new_parts(x, earlier) := x if {
	x.kind != "item"
	not "parts" in object.keys(x)
	not _m_aliased(x.text) in _for_texts_said(earlier)
}

_for_new_parts(x, earlier) := _for_parts_clause(ts, x.cause) if {
	x.kind != "item"
	"parts" in object.keys(x)
	ts := [t | some t in x.parts; not _m_aliased(t) in _for_texts_said(earlier)]
	ts != []
}

_for_texts_said(earlier) := {_m_aliased(t) | some e in earlier; e.kind != "item"; some t in array.concat([e.text], object.get(e, "parts", []))}

_for_in_list_order(said) := [_for_slot(said, sorted, i) | some i, _ in said] if {
	items := [c | some c in said; c.kind == "item"]
	lists := _once([_for_item_list(c) | some c in items])
	sorted := [x[3] | some x in sort([[_for_list_rank(lists, _for_item_list(c)), _for_item_number(c), j, c] | some j, c in items])]
}

_for_slot(said, sorted, i) := said[i] if {
	said[i].kind != "item"
	_ = sorted
}

else := sorted[count([j | some j, c in said; j < i; c.kind == "item"])]

_for_item_list(c) := array.slice(c.name, 0, count(c.name) - 1) if _for_numbered(c)

else := c.name

_for_item_number(c) := c.name[count(c.name) - 1] if _for_numbered(c)

else := 0

_for_numbered(c) if {
	is_array(c.name)
	is_number(c.name[count(c.name) - 1])
}

_for_list_rank(lists, l) := [i | some i, x in lists; x == l][0]

_for_row_clauses(check, subj, r) := array.concat(array.concat(array.concat(p.roots, p.free), p.items), p.lists) if p := _for_row_parts(check, subj, r)

_for_row_parts(check, subj, r) := {"roots": roots, "free": free, "items": items, "lists": array.concat(listed, line), "line": line, "said": ssaid, "own": {k: c.cause | some [k, c] in failed}} if {
	ssaid := _for_row_said(check, subj, r)
	keys := _for_whose_key_roots(check, r, ssaid)
	roots := array.concat(keys, [_for_root_item(c) | some c in array.concat(_for_row_roots(check, subj, r, ssaid), _for_why_roots(check, r)); not _for_subject_root(c, subj, r); not c.text in {k.text | some k in keys}])
	rooted := {c.text | some c in roots}
	sroots := {i: {x[1] | some x in xs} | some i, xs in ssaid}
	free := [x | some c in _for_free_clauses(check, subj, r, sroots); x := _for_free_unrooted(c, rooted)]
	said := {t | some c in array.concat(roots, free); some t in _m_clause_lines(c)}
	name := _input_name(check.items[0].path)
	after := (3 * count(check.checks)) + 2
	failed := _for_failed_clauses(check, r, sroots)
	items := [object.union(x, {"group": after}) | some [k, c] in failed; r.failed[k].path != name; x := _for_unrooted(_for_key_unsaid(check, c, rooted), said)]
	listed := [object.union(c, {"kind": "list", "group": after}) | some [k, c] in failed; r.failed[k].path == name]
	line := [object.union(_m_clause("list", t, r.cause, t), {"group": after}) | some t in _for_list_texts(check, subj, r)]
}

_for_whose_key_roots(check, r, said) := [_m_root_in(x.name, x.outcome, t, count(check.checks)) |
	some [x, t] in _for_whose_key_texts(check)
	not _for_key_said_by_an_item(r, t)
	not _for_key_said_by_a_sentence(check, said, t)
]

_for_key_said_by_a_sentence(check, said, t) if {
	some i, xs in said
	not _for_reads_an_alias(check, check.checks[i])
	some x in xs
	x[1] == t
}

_for_whose_key_texts(check) := [[x, _for_key_text(x, x.outcome)] |
	some x in _once([x | some item in check.items; some c in object.get(item, "whose", []); some [p, _] in _key_base_reads(c); some x in _key_flaw_entries(p)])
]

_for_key_unsaid(check, c, rooted) := object.union(c, {"text": _m_unskipped(c.text, ks)}) if {
	c.said == []
	ks := [t | some [_, t] in _for_whose_key_texts(check); t in rooted]
	ks != []
} else := c

_for_key_said_by_an_item(r, t) if {
	some f in r.failed
	_m_under(f.said, t) in object.get(f, "msg", [])
}

_key_flaw_entries(path) := [object.union(object.remove(x, _input_stash_keys), {"outcome": f}) |
	some seg in path
	f := _ref_step_flaw(seg)
	some x in _ref_read_entries({seg.ref})
]

_for_key_text(x, "unusable") := _m_isnt(x.name, x.value, "text")

_for_key_text(x, f) := concat("", [x.name, " is ", _key_ref_word[f]]) if f in _no_value_states

_for_why_roots(check, r) := [c | some i, c in cs; not c.text in {d.text | some d in array.slice(cs, 0, i)}] if {
	cs := [_m_root_in(_m_clause_name(x[1]), x[0], x[1], count(check.checks)) | some f in r.failed; some x in object.get(f, "ergo/why_roots", [])]
}

_for_failed_clauses(check, r, roots) := [] if {
	r.failed == []
	_ = [check, roots]
} else := [[k, _for_item_clause_at(check, r.failed, k, walked)] | some k, _ in r.failed] if {
	walked := object.union(_for_walked_items(check), {"roots": roots})
}

_for_failed_sentences(check, r) := {i |
	some f in r.failed
	some l in object.get(f, "failed_assertions", [])
	some i, a in check.assertions
	l.assertion == a
} | {i |
	some l in object.get(r, "free_lines", [])
	some i, a in check.assertions
	l.assertion == a
}

_for_free_clauses(check, subj, r, roots) := [object.union(x, {"group": i}) |
	some i, c in check.checks
	not _for_reads_an_alias(check, c)
	ls := array.concat([l | some f in r.failed; some l in object.get(f, "failed_assertions", []); l.assertion == check.assertions[i]], [l | some l in object.get(r, "free_lines", []); l.assertion == check.assertions[i]])
	ls != []
	some x in _for_rooted_clauses(check, c, subj, ls[0].cause, roots[i])
]

_for_row_said(check, subj, r) := _for_said_of(check, subj, r, {i | some i, _ in check.checks}) if _for_row_rooted(r, subj)

else := _for_said_of(check, subj, r, _for_failed_sentences(check, r))

_for_said_of(check, subj, r, is) := {i: r["ergo/root_said"][i] | some i in is} if {
	"ergo/root_said" in object.keys(r)
	_ = [check, subj]
}

else := {i: _walk_root_said(_for_one_sentence(check, check.checks[i]), subj) | some i in is}

_for_row_roots(check, subj, r, said) := _for_roots_of(check, subj, said) if _for_row_rooted(r, subj)

else := []

_for_row_rooted(r, _) if {
	some k in ["root_msgs", "other_roots"]
	k in object.keys(r)
}

_for_row_rooted(r, subj) if {
	r.cause == "not_an_object"
	r.failed == []
	not is_object(subj)
}

_for_root_item(c) := object.union(c, {"kind": "item"}) if _walk_kind(c.text) == "item"

else := c

_for_subject_root(c, subj, r) if {
	r.cause == "not_an_object"
	r.failed == []
	not is_object(subj)
	c.name == "the subject"
}

_for_free_unrooted(c, rooted) := c if {
	c.kind != "item"
	_ = rooted
} else := _for_unrooted(c, rooted)

_for_unrooted(c, said) := object.union(c, {"said": kept}) if {
	kept := [x | some x in c.said; not _for_said_by_row(x, said)]
	not _for_says_nothing(c.text, kept, said)
}

_for_says_nothing(text, [], said) if text in ({""} | said)

_for_says_nothing(text, kept, said) if {
	text in ({""} | said)
	kept != []
	every x in kept {
		x.said == []
	}
	concat(", and ", [x.text | some x in kept]) in said
}

_for_said_by_row(x, said) if {
	x.said == []
	x.text in said
}

_for_list_texts(check, subj, r) := [] if {
	r.failed != []
	_ = [check, subj]
} else := [] if "root_msgs" in object.keys(r)

else := _for_empty_texts(check, subj, r.unfreed) if "unfreed" in object.keys(r)

else := [] if "free_lines" in object.keys(r)

else := _for_empty_texts(check, subj, r)

_for_empty_texts(check, subj, r) := [_m_not_object(check, subj)] if r.cause == "not_an_object"

else := _m_for_empty(object.union(check, {"items": object.get(r, "said_items", check.items)}), subj, r.cause)

_m_leaf_message(_, leaf, cause, _) := _m_root_alone(leaf, cause)

_m_leaf_message(e, leaf, cause, path) := _m_clash_named(_m_walk_leaf(e, leaf, cause, _dotted_roots([path])), e, leaf, path) if not _m_root_alone(leaf, cause)

_m_root_paths(leaf) := array.concat([leaf.right | is_array(object.get(leaf, "right", null))], [leaf[f].ref | some f in ["values", "value", "patterns"]; _is_ref(object.get(leaf, f, null))])

_m_root_alone(leaf, cause) := [m |
	some p in _m_root_paths(leaf)
	_walk_outside(p)
	shown := _as_subject_part(p)
	subj := object.get(input, ["ergo/names", "ergo/subject"], null)
	m := _m_root_problem(leaf, shown, subj, cause)
][0]

_m_root_problem(leaf, shown, subj, cause) := _rwalk_text(subj, shown) if {
	_list_phrase(leaf)
	not _text_walked_ref(leaf, shown)
	_rfailed(subj, shown)
} else := _m_walked_root_fault(leaf, shown, subj, cause) if {
	_list_phrase(leaf)
	not _one_right(leaf)
	_rwalking(subj, shown)
}

else := concat("", [_input_name(shown), " is missing"]) if {
	not _m_walks_root(leaf, shown, subj)
	cause == "absent"
	_m_ref_read_state(subj, shown) == cause
	i := min({j | some j in numbers.range(1, count(shown)); _any_read_state(subj, array.slice(shown, 0, j)) == cause})
	i < count(shown)
	not _has_field_step(array.slice(shown, 0, i))
} else := _message({"op": "present", "path": shown}, subj, cause) if {
	not _m_walks_root(leaf, shown, subj)
	cause in _value_fault_causes
	_m_ref_read_state(subj, shown) == cause
} else := _m_isnt(_input_name(shown), v, kind) if {
	not _m_walks_root(leaf, shown, subj)
	cause == "unusable"
	_m_ref_read_state(subj, shown) == "value"
	v := _value_at(subj, shown)
	kind := _m_leaf_needs(leaf, v)
}

_m_walks_root(leaf, shown, subj) if {
	_list_phrase(leaf)
	not _one_right(leaf)
	_rwalking(subj, shown)
}

_m_leaf_needs(leaf, v) := k if {
	k := _m_right_needs(leaf, v)
} else := _m_right_kind(leaf.cmp, v) if {
	_list_cmp(leaf)
	not _list_right_usable(leaf.cmp, v)
} else := _m_right_kind(cmp, v) if {
	some f in _list_argument_keys
	_is_ref(object.get(leaf, f, null))
	cmp := _m_ref_cmp(leaf.op, f)
	not _list_right_usable(cmp, v)
}

_list_phrase(leaf) if _list_cmp(leaf)

_list_phrase(leaf) if leaf.op in _list_phrase_ops

_list_phrase(leaf) if {
	_walk_roots_on
	leaf.op in _single_contain_ops
}

_list_phrase(leaf) if {
	leaf.op in _single_contain_ops
	_is_ref(object.get(leaf, "values", null))
}

_m_right_needs(leaf, v) := "a number" if {
	leaf.op == "compare"
	leaf.cmp in {"gt", "gte", "lt", "lte"}
	not is_number(v)
} else := "a time" if {
	leaf.op == "compare_time"
	not _s_time_value(v)
} else := "text" if {
	leaf.op == "compare"
	leaf.cmp in _text_cmps
	not is_string(v)
} else := "a list" if {
	leaf.op == "compare"
	leaf.cmp in {"in", "not_in", "includes_all", "excludes_all", "includes_some", "not_includes_all", "matches_any", "not_matches_any"}
	not is_array(v)
} else := "a list" if {
	leaf.op in _list_phrase_ops
	not is_array(v)
}

_m_clash_named(m, e, leaf, path) := concat("", [substring(m, 0, at), ": ", _path_name(path), substring(m, (at + count(cut)) - 1, -1)]) if {
	rest := _path_name(e.r)
	e.r != []
	some p in _m_root_paths(leaf)
	_walk_outside(p)
	_input_name(_as_subject_part(p)) == rest
	cut := concat("", [": ", rest, " "])
	at := indexof(m, cut)
	at >= 0
} else := m

_m_aliases_blocked(check) := [_m_isnt_piece(_m_marked_alias(p[0]), v, _m_holder(p[1]), "not_an_object") |
	some side in _m_sides(check)
	some p in _m_side_paths(side)
	is_array(p)
	count(p) > 1
	is_string(p[0])
	startswith(p[0], "$")
	nm := substring(p[0], 1, -1)
	nm in object.keys(object.get(input, "ergo/names", {}))
	v := input["ergo/names"][nm]
	not _m_holds(v, p[1])
]

_m_marked_alias(step) := concat("", ["\u0002", substring(step, 1, -1)]) if _for_alias_step(step)

else := step

_m_holds(v, step) if {
	is_number(step)
	is_array(v)
}

_m_holds(v, step) if {
	not is_number(step)
	is_object(v)
}

_m_bare_item(f) if {
	f.cause == "not_an_object"
	not is_object(f.value)
}

_m_problems_row(row) := row if row.passed == true

else := object.union(row, {"message": concat("; ", ms)}) if {
	ms := [concat("", [i.name, ": ", p]) | some i in row.inputs; is_array(i.value); some p in i.value; is_string(p)]
	ms != []
}

else := object.union(row, {"message": "the policy isn't written correctly"})

_m_count_row(row) := row if row.passed == true

else := row if "message" in object.keys(row)

else := object.union(row, {"message": _m_joined([_m_named_fail(f) | some f in row.failed_items])}) if count(object.get(row, "failed_items", [])) > 0

else := object.union(row, {"message": _m_is(row.inputs[0].name, row.inputs[0].value)})

_m_from_message(_, _, true, _) := {}

_m_from_message(doc, req, false, cause) := {"message": m} if {
	_from_unreadable(req)
	ms := array.concat(_m_from_refs(req, cause), [_m_key_list_text(_m_from_item_name(req, f.prefix), f) | some f in _key_base_flaws(doc, _from_path(req), "list")])
	count(ms) > 0
	m := _m_joined(ms)
} else := {"message": m} if {
	m := _fl_plain_message(doc, req)
} else := {"message": _m_isnt(_m_from_root(req), doc, "an object")} if {
	cause == "not_an_object"
	_chained(req)
	not _walkable(doc)
	not _walk_gone(doc)
} else := {"message": _m_isnt(_m_from_root(req), doc, "an object")} if {
	cause == "not_an_object"
	_member_from(req)
	is_array(doc)
	_fl_parent_unread(doc, req)
} else := {"message": m} if {
	_every_from(req)
	w := _fl_broken(doc, _fl_keys(req))
	ms := array.concat([_fl_fail_text(req, f) | some p in sort({f.path | some f in w.fails}); some f in w.fails; f.path == p], _fl_notes_once([_fl_note_text(req, n) | some n in w.notes]))
	count(ms) > 0
	m := concat("; ", _once(ms))
} else := {"message": m} if {
	not _every_from(req)
	not _m_keyed_at_object(doc, req)
	fails := _every_walk(doc, _from_keys(req)).fails
	count(fails) > 0
	m := _m_joined([_m_named_fail(object.union(f, {"path": _m_from_item_name(req, f.path)})) | some p in sort({f.path | some f in fails}); some f in fails; f.path == p])
} else := {}

_m_keyed_at_object(doc, req) if {
	_keys_step(req)
	v := _target_read(doc, req)
	v != _absent
	is_object(v)
}

_fl_notes_once(ts) := [t |
	some k, x in ts
	before := {c | some j, y in ts; j < k; some c in split(y, ", ")}
	t := concat(", ", [c | some c in split(x, ", "); not c in before])
	t != ""
]

_m_from_root(req) := data.ergo_subject_sentences.chains[req.subject] if _chained(req)

else := "$input"

_m_from_item_name(req, []) := _m_from_root(req)

_m_from_item_name(req, path) := concat(": ", [_visible_path_name([path[0]], _m_from_root(req)), _m_item_name(array.slice(path, 1, count(path)), set())]) if {
	is_number(path[0])
	count(path) > 1
} else := _visible_path_name(path, _m_from_root(req)) if {
	is_number(path[0])
} else := _m_item_name(path, set()) if path != []

_m_from_refs(req, cause) := _once([m | some r in _m_from_ref_list(req); m := _m_from_ref_said(r)]) if {
	some r in _m_from_ref_list(req)
	_m_from_params_unread(r.ref)
} else := ms if {
	ms := [m | some r in _m_from_ref_list(req); m := _m_from_ref_text(r, cause)]
	count(ms) > 0
} else := [m | some r in _m_from_ref_list(req); m := _m_from_ref_text(r, _m_from_ref_cause(r))]

_m_from_ref_said(r) := _m_from_params_text(r) if _m_from_params_unread(r.ref)

_m_from_ref_said(r) := _m_from_ref_text(r, _m_from_ref_cause(r)) if not _m_from_params_unread(r.ref)

_m_from_params_unread(ref) if {
	ref[0] in _params_starts
	not is_object(data.ergo_params)
	data.ergo_params != null
}

_m_from_params_text(r) := _m_isnt(_ref_name(r.ref), v, r.kind) if {
	_ref_state(r.ref) == "value"
	v := _ref_read(r.ref)
	not _m_from_ref_fits(v, r.kind)
} else := c if {
	some c in _m_params_break(r.ref)
} else := _m_isnt("$params", data.ergo_params, "an object")

_m_from_ref_list(req) := array.concat(
	[{"ref": r, "kind": "text"} | some r in sort({seg.ref | some seg in _from_path(req); _is_ref(seg)})],
	[{"ref": r, "kind": "a list of text"} | some r in sort({r | some r in _keys_refs(_each_step(req))})],
)

_m_from_ref_cause(r) := _ref_state(r.ref)

_m_from_ref_text(r, state) := concat("", [_ref_name(r.ref), " is ", _m_state_word(state)]) if {
	state in _no_value_states
	_ref_state(r.ref) == state
}

_m_from_ref_text(r, "unusable") := _m_isnt(_ref_name(r.ref), v, r.kind) if {
	_ref_state(r.ref) == "value"
	v := _ref_read(r.ref)
	not _m_from_ref_fits(v, r.kind)
}

_m_from_ref_text(r, "unusable") := _m_ref_breaks(r.ref)[0] if {
	_ref_state(r.ref) == "unusable"
	is_object(_start_of(null, r.ref))
	not _ref_walks(r.ref)
}

_m_from_ref_fits(v, "text") if is_string(v)

_m_from_ref_fits(v, "a list of text") if {
	is_array(v)
	every k in v {
		is_string(k)
	}
}

_m_filter(_, _, row) := row if row.passed == true

_m_filter(check, subj, row) := object.union(row, _m_line_said(check, subj, "value")) if {
	row.passed == false
	row.cause == "missing"
}

_m_filter(check, subj, row) := object.union(row, _m_line_said(check, subj, row.cause)) if {
	row.passed == false
	row.cause != "missing"
	row.cause != "unusable"
}

_m_filter(check, subj, row) := object.union(object.union(row, _m_line_said(check, subj, row.cause)), _m_unusable_marks(check, subj, row)) if {
	row.passed == false
	row.cause == "unusable"
}

_m_filter_walk(_, _, true, _, _) := {}

_m_filter_walk(_, _, false, _, w) := _m_walk_said(w.root_msgs, object.get(w, "ergo/alone_items", [])) if "root_msgs" in object.keys(w)

_m_filter_walk(check, subj, false, cause, w) := _m_walk_said(parts, _walk_item_texts(parts, w)) if {
	not "root_msgs" in object.keys(w)
	parts := _walk_parts(check, subj, {"cause": cause}, w)
}

_m_applies(_, _, true) := {}

_m_applies(evals, req, false) := {"message": concat("; ", ms)} if {
	ms := _once([evals[n].message | some n in _applies_to_names(req); not evals[n].passed])
	ms != []
} else := {"message": concat("", [_text(object.get(req, "subject", null)), " doesn't match"])}

_for_said(raw) := object.union(object.remove(raw, ["ergo/for_raw"]), {
	"message": _m_aliased(_m_clauses_text(_m_clauses_shown(tree))),
	"cause": cause,
	"ergo/for_texts": object.union(_for_said_texts(s.check, s.subj, s.r, _m_clause_texts(array.concat(p.roots, p.free)), _m_clause_texts(p.line), p.said, set(), own.texts), {"own": own.items}),
}) if {
	s := raw["ergo/for_raw"]
	s.tree == true
	count(_m_for_said(s.check) | _m_for_tally_said(s.check)) == 0
	p := _for_row_parts(s.check, s.subj, s.r)
	tree := array.concat(array.concat(array.concat(p.roots, p.free), p.items), p.lists)
	cause := _worst_or_value({raw.cause} | {v.cause | walk(tree, [_, v]); is_object(v); "cause" in object.keys(v)})
	own := _for_own_causes(s, p, raw.cause, cause)
} else := object.union(object.remove(raw, ["ergo/for_raw"]), {"message": said.message, "ergo/for_texts": _for_texts(s.check, s.subj, s.r, said.once, said.line)}) if {
	s := raw["ergo/for_raw"]
	s.tree == true
	said := _for_row_text(s.check, s.subj, s.r)
} else := object.union(object.remove(raw, ["ergo/for_raw"]), {"ergo/for_texts": _for_texts(s.check, s.subj, s.r, s.once, s.line)}) if s := raw["ergo/for_raw"]

else := raw

_for_texts(check, subj, r, once, line) := _for_said_texts(check, subj, r, once, line, {}, _m_for_said(check) | _m_for_tally_said(check), {})

_for_said_texts(check, subj, r, once, line, ssaid, said, causes) := {
	"items": items,
	"said": [concat("; ", array.concat(_for_flaw_said(check, i, flaw), _for_grouped(check, owned[i]))) | some i, _ in check.assertions],
	"said_causes": [_for_texts_cause(causes, array.concat(_for_flaw_said(check, i, flaw), owned[i])) | some i, _ in check.assertions],
	"walk": array.concat(array.concat([["list", _for_list_label(check, m), m, _for_texts_cause(causes, [m])] | flaw == []; some m in line], [["list", _for_list_label(check, ""), concat("; ", _for_grouped(check, unowned)), _for_texts_cause(causes, unowned)] | unowned != []]), seconds),
	"free": [object.remove(l, ["msg", "own_msg"]) | some l in object.get(r, "free_lines", [])],
	"flawed": flaw != [],
} if {
	flaw := _for_flaw_line(check, line)
	rs := object.get(r, "root_msgs", object.get(r, "other_roots", []))
	second := {m | once != []; some x in _for_second_roots(check, _for_names); some m in x.ms}
	skip := _for_once_skip(check, once)
	free_as := {a | some i, a in check.assertions; not _for_reads_an_alias(check, check.checks[i])}
	items := [_for_item_texts(check, r.failed, k, skip, said, once, free_as) | some k, _ in r.failed]
	roots := _once(array.concat([m | once != []; some m in rs; not m in second], [t | some x in items; some t in x.roots]))
	frees := _for_free_said(r, rs, once, free_as)
	frees0 := _for_free_said(r, [], once, free_as)
	owners := {m: _for_root_owner(check, subj, m, frees0, ssaid) | some m in roots}
	unowned := _uncovered([m | some m in roots; -1 in owners[m]])
	owned := [_uncovered(array.concat([m | some m in roots; i in owners[m]], object.get(frees, a, []))) | some i, a in check.assertions]
	seconds := [["item", _m_lead_of(m), _m_after_lead(_m_lead_of(m), m), null] | once != []; some m in rs; m in second]
}

_for_texts_cause(causes, ts) := _worst_or_value({causes[t] | some t in ts}) if {
	ts != []
	every t in ts {
		_ = causes[t]
	}
} else := null

_for_own_causes(s, p, was, now) := {"texts": {c.text: _worst_or_value({d.cause | some d in cs; d.text == c.text}) | some c in cs}, "items": p.own} if {
	now != was
	_for_row_rooted(s.r, s.subj)
	cs := array.concat(p.roots, p.line)
} else := {"texts": {}, "items": {}}

_for_flaw_line(check, line) := line if {
	line != []
	_unreadable_input
	not _m_reads_params(check.items)
} else := []

_for_flaw_said(_, _, []) := []

_for_flaw_said(check, i, flaw) := flaw if {
	flaw != []
	_m_reads_params(check.checks[i])
} else := flaw if {
	flaw != []
	not _m_reads_params(check.checks)
} else := []

_for_grouped(check, ts) := _m_tally_grouped(check, ts) if count(ts) > 3

else := ts

_uncovered([]) := []

_uncovered([t]) := [t]

_uncovered(ts) := [t | some k, t in ts; not _covered(t, array.slice(ts, 0, k))] if count(ts) > 1

_covered(t, earlier) if {
	seen := {z | some e in earlier; some x in split(e, "; "); some z in split(x, ", and ")}
	every x in split(t, "; ") {
		every z in split(x, ", and ") {
			z in seen
		}
	}
}

_for_once_skip(_, []) := []

_for_once_skip(check, once) := array.concat(once, [m | some x in _for_second_roots(check, _for_names); some m in x.raw]) if once != []

_for_list_label(check, m) := name if {
	count(check.items) == 2
	name := _input_name(check.items[1].path)
	startswith(m, concat("", [name, " "]))
} else := _input_name(check.items[0].path)

_for_root_owner(check, subj, m, frees, ssaid) := free | {i | some i, _ in check.assertions; not i in free; _for_root_of(check, subj, i, m, ssaid)} if {
	free := {i | some i, a in check.assertions; _for_free_root(m, frees[a])}
	count(free) > 0
} else := {-1} if {
	some it in check.items
	count(object.get(it, "whose", [])) > 0
	_for_root_of(object.union(check, {"checks": [], "assertions": []}), subj, -1, m, {})
} else := {0} if count(check.checks) == 1

else := owners if {
	owners := {i | some i, _ in check.checks; _for_root_of(check, subj, i, m, ssaid)}
	count(owners) > 0
} else := {-1}

_for_sentence_root_texts(check, subj, i, ssaid) := [x[1] | some x in xs] if {
	xs := ssaid[i]
	_ = [check, subj]
} else := _walk_root_msgs(object.union(check, {"items": [object.remove(it, ["whose"]) | some it in check.items], "checks": [check.checks[i]], "assertions": [check.assertions[i]]}), subj)

_for_free_root(m, ts) if {
	every p in split(m, "; ") {
		p in ts
	}
}

_for_root_of(check, subj, -1, m, _) if {
	every p in split(m, "; ") {
		p in {x | some t in _walk_root_msgs(check, subj); some x in array.concat([t], split(t, "; "))}
	}
}

_for_root_of(check, subj, i, m, ssaid) if {
	i >= 0
	c := check.checks[i]
	texts := {p | some t in array.concat(_for_sentence_root_texts(check, subj, i, ssaid), [x | some x in (_m_for_said(c) | _m_for_tally_said(c))]); some p in array.concat([t], split(t, "; "))}
	every p in split(m, "; ") {
		p in texts
	}
}

_for_free_said(_, _, [], _) := {}

_for_free_said(r, rs, once, free_as) := {a: _once(ts) |
	some a in free_as
	ts := array.concat(
		[t |
			some [l, f] in array.slice([[l, f] | some f in r.failed; some l in object.get(f, "failed_assertions", []); l.assertion == a], 0, 1)
			some m in _m_line_msg(l, f)
			some p in split(m, "; ")
			t := _m_unskipped(p, _m_root_skip(rs))
			t != ""
		],
		[t |
			some l in object.get(r, "free_lines", [])
			l.assertion == a
			some m in l.msg
			some t in split(m, "; ")
		],
	)
	ts != []
} if once != []

_for_item_texts(check, failed, k, skip, said, once, free_as) := {"lines": lines, "roots": [t | some l in lines; some t in l.roots], "walk": [], "inner": _for_line_inner_texts(failed[k])} if {
	f := failed[k]
	f.cause != "ambiguous"
	not _for_hoisted(f)
	not _for_said_why(f)
	not _m_bare_item(f)
	f.failed_assertions != []
	lines := [_for_line_texts(f, l, said, skip, free_as) | some l in f.failed_assertions]
} else := {"walk": [t | some t in ts; not t in said; _for_own_text(t, once, f)], "inner": _for_inner_texts(f), "roots": [t | some t in ts; t in said]} if {
	f := failed[k]
	fs := [_for_skipping(g, skip) | some g in failed]
	ts := [t | some p in _m_for_part(check, fs, k, _for_hoisted_or(fs[k], f)); some t in _m_for_unled(said, p)]
}

_for_skipping(f, []) := f

_for_skipping(f, skip) := object.union(f, {"skip": skip}) if skip != []

_for_hoisted(f) if f.hoisted == true

_for_said_why(f) if _ = f.msg

_for_said_why(f) if {
	_ = f.whose_of
	_ = _m_with_why(f).msg
}

_for_own_text(_, _, f) if _for_hoisted(f)

_for_own_text(t, once, _) if not t in once

_for_hoisted_or(g, f) := f if _for_hoisted(f)

else := g

_for_inner_texts(f) := [[_m_unled(name, _m_free_text(f, x, t)) | some t in _m_inner_fail(x)] | some x in f.failed_items] if {
	f.cause != "ambiguous"
	not _for_said_why(f)
	not _m_bare_item(f)
	f.failed_assertions == []
	count(object.get(f, "failed_items", [])) > 0
	name := object.get(f, "said", f.item)
} else := []

_for_line_inner_texts(f) := [[_m_unled(name, _m_free_text(f, x, t)) | some t in _m_inner_fail(x)] | some x in f.failed_items] if {
	count(object.get(f, "failed_items", [])) > 0
	name := object.get(f, "said", f.item)
} else := []

_for_cut(said, q) := _m_for_unled(said, concat("", ["item \u0003: ", q]))

_for_unsaid(said, q) := [q] if count(said) == 0

else := [y | some x in _for_cut(said, q); not x in said; y := trim_prefix(x, "item \u0003: "); y != ""]

_for_said_in(said, q) := [] if count(said) == 0

else := [x | some x in _for_cut(said, q); x in said]

_for_line_texts(f, l, said, skip, free_as) := {"m": "", "xs": [], "roots": []} if l.assertion in free_as

else := {
	"m": "",
	"xs": [_m_and_joined([_m_after_lead(_m_lead_of(y), y) | some q in _for_line_pieces(_m_line_text(x, _m_pair_owns(f, x.item)), skip); some y in _for_unsaid(said, q)]) | some x in l.items],
	"roots": [y | some x in l.items; some q in _for_line_pieces(_m_line_text(x, _m_pair_owns(f, x.item)), skip); some y in _for_said_in(said, q)],
} if {
	_ = l.items
}

else := {
	"m": _for_rendered(object.get(f, "said", f.item), [y | some q in qs; some y in _for_unsaid(said, q)]),
	"xs": [],
	"roots": [y | some q in qs; some y in _for_said_in(said, q)],
} if {
	qs := _for_line_pieces(_m_line_msg(l, f), skip)
}

_for_line_pieces(ps, []) := [p | some p in ps; p != ""]

_for_line_pieces(ps, skip) := [q | some p in ps; q := _m_unskipped(p, skip); q != ""] if skip != []

_for_rendered(_, []) := ""

_for_rendered(_, [q]) := q if not startswith(q, "\u0001")

_for_rendered(name, qs) := concat("; ", [_m_unled(name, _m_under(name, _m_group_text(g))) | some g in _m_groups(_once(qs), false)]) if {
	qs != []
	not _for_plain_one(qs)
}

_for_plain_one([q]) if not startswith(q, "\u0001")

_m_and_joined(xs) := concat(", and ", xs)

_m_unled(name, t) := substring(t, count(name) + 2, -1) if startswith(t, concat("", [name, ": "]))

else := t

_m_whose_said_in(spec, names, c, iv, cause) := _m_unclean_said(c, iv, cause) if {
	count(_key_item_flaws({"whose": [c]})) > 0
	_for_list_unclean(spec, object.get(names, "ergo/subject", null), c)
} else := _m_whose_said(c, iv, cause)

_for_list_unclean(spec, subj, c) if {
	some x in _for_listed_values(spec, _value_at(subj, spec.path))
	not _key_items_clean({"items": [{"iv": x}]}, [c])
}

_for_listed_values(spec, xs) := xs if {
	object.get(spec, "member", false) != true
	is_array(xs)
}

_for_listed_values(spec, xs) := [v | some v in xs] if {
	spec.member == true
	is_object(xs)
}

_key_item_unclean(e) if object.get(e, "ergo/unclean", false) == true

_m_whose_said(c, item, cause) := concat("; ", _m_cond_base_texts(item, c)) if {
	count(_key_item_flaws({"whose": [c]})) > 0
	_key_items_clean({"items": [{"iv": item}]}, [c])
} else := _message(c, item, cause)

_m_unclean_said(c, item, cause) := concat("; ", ps) if {
	cause in _value_fault_causes
	ps := _once([x |
		some [p, _] in _m_key_paths(c)
		some x in _m_null_base_pair(item, p)
	])
	ps != []
} else := concat("; ", bs) if {
	_m_message(_m_with_sides(_m_walked(c, item)), item, cause) == _m_fallback_text(c)
	bs := _m_cond_base_texts(item, c)
	bs != []
} else := _m_message(_m_with_sides(_m_walked(c, item)), item, cause)

_m_null_base_pair(subj, p) := [concat("", [_input_name(array.slice(p, 0, j)), " is null"]), _m_key_text(subj, p[i])] if {
	_key_step_later(p)
	i := min({k | some k, step in p; _m_key_text(subj, step)})
	i > 0
	j := min({m | some m in numbers.range(1, i); _resolved(subj, array.slice(p, 0, m)) == null})
	_input_name(array.slice(p, 0, j)) != "$params"
}

_keyed_rooted(o, check, subj) := _keyed_said(o, k, fault, subj) if {
	o.passed == false
	k := _keyed_list(check)
	not _unreadable_input
	fault := _keyed_root_fault(subj, k.clause.right)
} else := o

_keyed_said(o, k, fault, subj) := object.union(object.union(o, {"cause": _worst_of(causes), "message": _m_joined(array.concat([fault.text], said)), "ergo/own": [fault.text], "ergo/texts": [_m_clause("item", f.item, f.cause, _keyed_said_text(said, f.item)) | some f in failed]}), {"failed_items": failed | "failed_items" in object.keys(o)}) if {
	w := _walk(_walk_start({"path": k.path}, subj), _walk_keys({"path": k.path}, subj), true)
	_keyed_list_read(w)
	items := [x | some e in w.items; x := _keyed_item(e, k)]
	count(items) == count(w.items)
	causes := {fault.cause} | {c | some x in items; some c in x.causes}
	said := [x.text | some x in items; x.text != ""]
	failed := [_keyed_failed(f, items) | some f in object.get(o, "failed_items", [])]
} else := object.union(o, {"cause": _worst_of({fault.cause, o.cause}), "message": _m_joined([fault.text, o.message]), "ergo/own": array.concat([fault.text], object.get(o, "ergo/own", [o.message]))}) if {
	object.get(k, "count", false) == false
	is_string(object.get(o, "message", null))
	w := _walk(_walk_start({"path": k.path}, subj), _walk_keys({"path": k.path}, subj), true)
	not _keyed_list_read(w)
} else := o

_keyed_failed(f, items) := object.union(f, {"cause": _worst_of(cs[0])}) if {
	cs := [x.causes | some x in items; x.text != ""; _names_item(x.text, f.item)]
	cs != []
} else := f

_keyed_said_text(said, name) := ts[0] if {
	ts := [t | some t in said; _names_item(t, name)]
	ts != []
} else := ""

_names_item(t, name) if startswith(t, concat("", [name, ": "]))

_names_item(t, name) if startswith(t, concat("", [name, " "]))

_keyed_list_read(w) if {
	w.fails == []
	count(w.items) > 0
}

_keyed_list(check) := {"path": check.path, "clause": c} if {
	check.op in {"every", "some"}
	is_array(object.get(check, "whose", null))
	object.get(check, "distinct", false) != true
	object.get(check, "check", null) == {"op": "present", "path": ["x"]}
	c := _keyed_clause(check.path, check.whose)
}

_keyed_list(check) := k if {
	check.op == "compare"
	k := _keyed_side(object.get(check, "left", null), object.get(check, "right", null))
}

_keyed_side(side, other) := {"path": side.count_of, "clause": c, "count": true} if {
	is_object(side)
	is_array(object.get(side, "whose", null))
	object.keys(side) == {"count_of", "text", "whose"}
	is_object(other)
	object.keys(other) == {"literal"}
	c := _keyed_clause(side.count_of, side.whose)
}

_keyed_clause(path, whose) := c if {
	c := _keyed_clause_of(path, whose)
	c.cmp in {"includes", "matches_any"}
}

_keyed_clause_of(path, whose) := c if {
	_keyed_plain(path)
	count(path) == 1
	is_array(whose)
	count(whose) == 1
	c := whose[0]
	c.op == "compare"
	is_array(c.left)
	count(c.left) == 1
	_keyed_plain(c.left)
	_keyed_root_path(c.right)
}

_keyed_plain(path) if {
	is_array(path)
	count(path) > 0
	every step in path {
		is_string(step)
		not startswith(step, "$")
	}
}

_keyed_item(e, k) := {"text": _m_isnt(_m_item_name(e.i, _dotted_roots([k.path])), e.iv, "an object"), "causes": {"not_an_object"}} if not is_object(e.iv)

_keyed_item(e, k) := {"text": _keyed_item_text(_m_item_name(e.i, _dotted_roots([k.path])), [p[1] | some p in own]), "causes": {p[0] | some p in own}} if {
	is_object(e.iv)
	operand := _keyed_operand(e.iv, k.clause)
	own := array.concat(operand, [p | p := _keyed_key(e.iv, _keyed_item_step(k.clause.right))])
}

_keyed_operand(item, c) := [] if {
	v := item[c.left[0]]
	_keyed_operand_fits(c.cmp, v)
} else := [["absent", concat("", [_path_name(c.left), " is missing"])]] if {
	not c.left[0] in object.keys(item)
} else := [["null", concat("", [_path_name(c.left), " is null"])]] if {
	item[c.left[0]] == null
} else := [["unusable", _m_isnt(_path_name(c.left), item[c.left[0]], _keyed_kind(c.cmp))]] if {
	not _keyed_operand_mixed(c.cmp, item[c.left[0]])
}

_keyed_operand_fits("includes", v) if {
	is_array(v)
	not _keyed_operand_mixed("includes", v)
}

_keyed_operand_fits("matches_any", v) if is_string(v)

_keyed_operand_mixed("includes", v) if {
	is_array(v)
	count({type_name(x) | some x in v}) > 1
}

_keyed_kind("includes") := "a list"

_keyed_kind("matches_any") := "text"

_keyed_item_text(_, []) := ""

_keyed_item_text(name, own) := concat("", [name, ": ", concat(", and ", own)]) if own != []

_keyed_key(item, step) := ["absent", concat("", [_fk_text(step), " is missing"])] if not _fk(step) in object.keys(item)

else := ["null", concat("", [_fk_text(step), " is null"])] if item[_fk(step)] == null

else := ["unusable", _m_isnt(_fk_text(step), item[_fk(step)], "text")] if not is_string(item[_fk(step)])

_messaged(raw, _, _, _) := raw if raw.passed == true

_messaged(raw, check, req, subj) := _keyed_rooted(object.union(raw, said), check, subj) if {
	raw.passed == false
	not "message" in object.keys(raw)
	not _m_marked_cause(raw.cause)
	said := _row_said(_labelled_for(check, req, subj), subj, raw)
}

_messaged(raw, check, req, subj) := _keyed_rooted(object.union(object.union(raw, _row_said(c, subj, raw)), _m_marks(c, subj, raw)), check, subj) if {
	raw.passed == false
	not "message" in object.keys(raw)
	_m_marked_cause(raw.cause)
	c := _labelled_for(check, req, subj)
}

_m_marked_cause("unusable")

_m_marked_cause("not_an_object")

_m_marked_cause("ambiguous")

_row_said(check, subj, raw) := _m_row_said(check, subj, raw.cause) if {
	not _all_of_run(check)
	not _any_of_run(check)
	not _walk_run(check)
}

_m_marks(check, subj, raw) := _m_all_of_marks(check, subj, raw) if _all_of_run(check)

else := _m_any_of_marks(check, subj, raw) if _any_of_run(check)

else := _m_unusable_marks(check, subj, raw)

_m_unusable_marks(check, subj, raw) := {"inputs": _m_marked(raw.inputs, names)} if {
	names := _m_unusable_names_of(check, subj, raw.cause)
	count(names) > 0
} else := {}

_m_unusable_names_of(check, subj, "unusable") := _m_unusable_names(_m_with_sides(_m_walked(check, subj)), subj) if not _walk_run(check)

else := set()

_m_unusable_names_of(_, _, cause) := set() if cause != "unusable"

_m_all_of_marks(check, subj, raw) := _m_parts_marks(raw, "failed_assertions", [_m_unusable_names_of(check.checks[fa.at], subj, fa.cause) | some fa in raw.failed_assertions]) if {
	some fa in raw.failed_assertions
	fa.cause == "unusable"
} else := {}

_m_any_of_marks(check, subj, raw) := _m_parts_marks(raw, "ergo/outs", [_m_unusable_names_of(check.checks[i], subj, o.cause) | some i, o in raw["ergo/outs"]]) if {
	some o in raw["ergo/outs"]
	o.cause == "unusable"
} else := {}

_m_parts_marks(raw, key, ns) := {key: [object.union(o, {"inputs": _m_marked(o.inputs, ns[k])}) | some k, o in raw[key]], "inputs": _m_marked(raw.inputs, names)} if {
	names := union({n | some n in ns})
	count(names) > 0
} else := {}

_m_unusable_names(check, subj) := {s.name |
	some f in _m_fault(subj, check)
	s := _m_shown(subj, f[0])
	s.state == "value"
} | _m_text_walked_names(check, subj)

_m_text_walked_names(check, subj) := {s.name |
	check.ignoring
	check.cmp in _membership_ops
	_walked_side(check.right)
	_text_walk_state(subj, _rpath(check.right))
	s := _m_shown(subj, check.right)
}

_m_marked(inputs, names) := [_m_marked_input(i, names) | some i in inputs]

_m_marked_input(i, names) := object.union(i, {"ergo/outcome": "unusable"}) if {
	i.name in names
	not i["ergo/worked"]
} else := i

_row_said(check, subj, raw) := {"message": concat("; ", ms), "ergo/texts": ts, "ergo/text_said": said} if {
	_all_of_run(check)
	said := [_m_line_said(check.checks[i], subj, fa.cause) |
		some fa in raw.failed_assertions
		i := min({j | some j, a in check.assertions; a == fa.assertion})
	]
	ts := [x.message | some x in said]
	ms := _m_said_new(ts)
	ms != []
} else := {"message": _m_fallback_text(check)} if _all_of_run(check)

_row_said(check, subj, _) := {"message": concat("; ", ms), "ergo/texts": [_or_blank(t) | some t in said], "ergo/text_said": [_said_or_blank(t, lines[i]) | some i, t in said]} if {
	_any_of_run(check)
	causes := [_m_undecided(_option_line_cause(c, _assertion_cause(c, subj, ""), subj)) | some c in check.checks]
	lines := [_option_said(c, subj, causes[i]) | some i, c in check.checks]
	said := [_option_message(x) | some x in lines]
	texts := [_option_first(check.option_of, said, i) | some i, _ in said]
	ms := [concat("", [nm, ": ", concat(", and ", _m_said_new(lines))]) |
		some k, nm in check.option_of
		not nm in array.slice(check.option_of, 0, k)
		lines := [t | some i, t in texts; check.option_of[i] == nm; t != null]
		lines != []
	]
	ms != []
} else := {"message": _m_fallback_text(check)} if _any_of_run(check)

_option_said(_, _, "satisfied") := null

_option_said(c, subj, cause) := _m_line_said(c, subj, cause) if cause != "satisfied"

_option_message(x) := x.message if x != null

else := null

_said_or_blank(t, x) := x if t != null

else := {"message": ""}

_option_first(option_of, said, i) := null if said[i] == null

else := null if {
	some j, _ in array.slice(said, 0, i)
	option_of[j] == option_of[i]
	said[j] == said[i]
}

else := said[i]

_or_blank(null) := ""

_or_blank(t) := t if t != null

_messaged(raw, check, _, subj) := _for_once_said(_keyed_rooted(_for_said(raw), check, subj), check) if {
	raw.passed == false
	"message" in object.keys(raw)
}

_for_once_said(o, check) := object.union(o, {"message": _for_deduped(o.message)}) if {
	check.op == "for"
	is_string(o.message)
} else := o

_m_row_text(check, subj, cause) := _m_row_said(check, subj, cause).message

_m_row_said(check, subj, cause) := _m_lines_said(_m_lines_sorted(_m_piece_lines(ps), _m_list_names(check)), "; ") if {
	cause in _value_fault_causes
	ps := _m_null_key_parts(subj, check)
	ps != []
} else := _m_ordered_row(ps) if {
	cause != "value"
	ps := _m_row_pieces(check, subj, cause)
} else := {"message": _m_pieces_text(ps), "ergo/clauses": _m_piece_lines(ps), "ergo/joint": _m_row_joint(ps)} if ps := _m_row_pieces(check, subj, cause)

_m_row_pieces(check, subj, cause) := _m_message_pieces(object.union(_m_with_sides(_m_walked(check, subj)), {"ergo/row": true}), subj, cause)

_m_lines_said(lines, joint) := {"message": concat(joint, [l.text | some l in lines]), "ergo/clauses": lines, "ergo/joint": joint}

_m_ordered_row(pieces) := _m_lines_said(_m_clause_lines_of(_m_clauses_order([c | some p in pieces; some c in _m_piece_shown(p)])), _m_row_joint(pieces))

_m_piece_lines(ps) := [l | some p in ps; some l in _m_clause_lines_of(_m_piece_shown(p))]

_m_clause_lines_of(clauses) := [_m_line_clause(c, t) | some c in clauses; some t in _m_clause_lines(c)]

_m_line_clause(c, t) := c if t == c.text

else := object.union(c, {"text": t, "said": []})

_m_lines_sorted(lines, lists) := array.concat(
	array.concat(
		[x[3] | some x in sort([[_m_clause_rank(l.text), _m_clause_name(l.text), l.text, l] | some l in lines; _m_root_clause(l.text, lists); not _m_clause_name(l.text) in lists])],
		[l | some l in lines; _m_root_clause(l.text, lists); _m_clause_name(l.text) in lists],
	),
	[l | some l in lines; not _m_root_clause(l.text, lists)],
)

_m_line_said(c, subj, cause) := _m_lines_said(_m_lines_sorted(_m_said_lines(said), _m_list_names(c)), _m_said_joint(said)) if {
	not _walks(c)
	cause != "value"
	said := _message_said(object.union(c, {"ergo/line": true}), subj, cause)
} else := {"message": concat("; ", [_m_pieces_text(ps) | some ps in said]), "ergo/clauses": _m_said_lines(said), "ergo/joint": _m_said_joint(said)} if {
	not _walks(c)
	said := _message_said(c, subj, cause)
} else := {"message": _m_joined(_m_line(c, subj, cause)), "ergo/clauses": [], "ergo/joint": "; "}

_m_said_lines(said) := [l | some ps in said; some l in _m_piece_lines(ps)]

_m_said_joint(said) := "; " if count(said) > 1

else := _m_row_joint(said[0])

_m_piece_shown(p) := _m_clauses_shown(p) if is_array(p)

else := [p]

_m_row_joint(pieces) := "; " if {
	some p in pieces
	is_array(p)
	count(_m_clause_texts(_m_clauses_shown(p))) > 1
} else := ", and "

_walk_message(check, subj, raw, r) := _with_roots(_m_clauses_shown(_walk_parts(check, subj, raw, r)), roots) if {
	walked := _m_for_said_pairs(check)
	roots := _walk_flawed_roots(check, subj, walked)
	some m in roots
	not m.text in {x[1] | some x in walked}
} else := roots if {
	roots := _walk_flawed_roots(check, subj, _m_for_said_pairs(check))
	roots != []
} else := []

_walk_flawed_roots(check, subj, walked) := _m_said_clauses(_once(array.concat(_walk_root_said(check, subj), [[y[1], y[0]] | some y in sort([[x[1], x[0]] | some x in walked])])))

_walk_parts(check, subj, raw, r) := _m_said_clauses(_once([x |
	some c in _key_item_conds(check)
	some [p, _] in _key_base_reads(c)
	some x in _m_key_said(p)
])) if {
	raw["ergo/key_texts"] == true
	_ = [subj, r]
} else := [_m_clause("item", name, f.cause, _m_leaf_named(name, _key_focus_text(f.path, f.item, f["ergo/base"].prefix, _m_key_list_text(_input_name(f["ergo/base"].prefix), f["ergo/base"])))) |
	some p in sort({f.path | some f in r.fails})
	some f in r.fails
	f.path == p
	name := _m_item_name(f.item, roots)
] if {
	r["ergo/key_items"] == true
	roots := _dotted_roots([check.path])
} else := array.concat(_m_said_clauses(_once(array.concat(_m_key_said(check.path), _walk_phrase_said(check)))), ls) if {
	r.failed == []
	ls := [_m_clause("list", n, f.cause, _m_key_list_text(n, f)) | some f in _key_list_flaws(subj, check.path, object.get(check, "if_any", false) == true); n := _input_name(f.prefix)]
	ls != []
} else := _walk_parts_of(check, subj, raw, r)

_m_part_clause(name, cause, text, check) := _m_clause("item", name, cause, text) if _walk_kind(text) == "item"

else := _m_clause("list", _m_clause_name(text), cause, text) if _m_clause_name(text) in _walk_list_names(check)

else := _m_clause("root", _m_clause_name(text), cause, text)

_m_fail_clause(f, roots, check) := _m_part_clause(f.item, f.cause, _m_fail(f, roots), check)

_m_key_texts(path) := [x[1] | some x in _m_key_said(path)]

_m_key_said(path) := array.concat(
	[[f, concat("", [_ref_label(seg.ref), " is ", _key_ref_word[f]])] | some seg in path; f := _ref_step_flaw(seg); f in _no_value_states],
	[["unusable", _m_isnt(_ref_label(seg.ref), _ref_read(seg.ref), "text")] | some seg in path; _ref_step_flaw(seg) == "unusable"],
)

_m_key_list_texts(subj, path, if_any) := [_m_key_list_text(_input_name(f.prefix), f) | some f in _key_list_flaws(subj, path, if_any)]

_m_key_list_text(name, f) := concat("", [name, " is ", _m_state_word(f.cause)]) if f.cause in _no_value_states

_m_key_list_text(name, f) := concat("", [name, " is []"]) if f.cause == "value"

_m_key_list_text(name, f) := _m_isnt(name, f.value, f.kind) if f.cause == "unusable"

_walk_parts_of(check, _, _, r) := ms if {
	r.failed != []
	r.cause != "satisfied"
	fails := object.get(r, "fails", [])
	roots := _dotted_roots([check.path])
	ms := [_m_fail_clause(f, roots, check) | some p in sort({[f.item, f.path] | some f in fails}); some f in fails; [f.item, f.path] == p]
	ms != []
} else := [_m_part_clause(object.get(f, "item", f.path), f.cause, _m_named_fail(f), check) | some f in r.failed] if r.failed != []

_walk_parts_of(check, subj, raw, r) := [_m_clause("root", _m_clause_name(t), "not_an_object", t)] if {
	r.failed == []
	raw.cause == "not_an_object"
	t := _m_not_object(check, subj)
}

_walk_parts_of(check, _, raw, r) := _m_said_clauses(_once(array.concat(ks, _walk_phrase_said(check)))) if {
	r.failed == []
	raw.cause in _no_value_states
	ks := [x | some x in _m_key_said(check.path); x[0] in _no_value_states]
	ks != []
}

_walk_parts_of(check, _, raw, r) := array.concat(_m_said_clauses(_once(_walk_phrase_said(check))), [_m_clause("list", n, raw.cause, concat("", [n, " is ", _m_state_word(raw.cause)]))]) if {
	r.failed == []
	raw.cause in _no_value_states
	_walk_key_ref_texts(check.path) == []
	n := _path_name(check.path)
}

_walk_phrase_said(check) := [[cause, m] |
	is_object(object.get(check, "check", null))
	some cause in _value_fault_cause_list
	m := _m_root_alone(check.check, cause)
]

_walk_parts_of(check, subj, raw, r) := fs if {
	r.failed == []
	raw.cause == "unusable"
	fs := _m_walk_faults(subj, check)
	fs != []
}

_walk_parts_of(check, subj, raw, r) := ms if {
	r.failed == []
	raw.cause == "unusable"
	_m_walk_faults(subj, check) == []
	ms := _m_empty_walk_roots(check, subj, r)
	ms != []
}

_walk_parts_of(check, subj, raw, r) := [_m_clause("root", _m_clause_name(t), "unusable", t)] if {
	r.failed == []
	raw.cause == "unusable"
	_m_walk_faults(subj, check) == []
	_m_empty_walk_roots(check, subj, r) == []
	t := _m_fallback_text(check)
}

_m_empty_walk_roots(check, subj, r) := _walk_key_root_clauses(check, subj, r) if {
	_m_params_only_flaw(check, r)
	_walk_key_texts(check, r) != []
	_key_beats_roots(check, subj)
} else := ms if {
	_m_params_only_flaw(check, r)
	ms := _walk_root_clauses(check, subj)
	ms != []
} else := ms if {
	_m_params_only_flaw(check, r)
	ms := _m_said_clauses([["unusable", t] | some t in _walk_key_texts(check, r)])
	ms != []
} else := _m_said_clauses(_walk_phrase_said(check)) if _m_params_only_flaw(check, r)

else := []

_m_params_only_flaw(check, r) if {
	r.empty == true
	_params_shape_only_unreadable(check)
}

_m_walk_faults(subj, check) := array.concat(
	_m_said_clauses([["unusable", t] | some t in _once(array.concat(array.concat(_m_key_faults(subj, check), _m_whose_ref_faults(check)), _m_assertion_ref_faults(check)))]),
	[_m_clause("list", _m_clause_name(t), "unusable", t) | some t in _once(_m_walk_blocked(subj, check))],
)

_m_whose_ref_faults(check) := [f | some c in object.get(check, "whose", []); some f in _m_ref_faults_text(c)]

_m_assertion_ref_faults(check) := [f | is_object(object.get(check, "check", null)); some f in _m_ref_faults_text(check.check)]

_m_walk_blocked(subj, check) := [c.text |
	some c in _m_blocked(subj, {"op": "present", "path": check.path})
	not _m_walk_through_list(subj, check.path)
] if is_array(check.path)

else := []

_m_walk_through_list(subj, path) if {
	some i in numbers.range(1, count(path))
	is_array(_m_resolved_prefix(subj, array.slice(path, 0, i)))
}

_walk_parts_of(check, subj, raw, r) := [_m_clause("list", _m_clause_name(t), raw.cause, t) | some t in fs] if {
	r.failed == []
	not raw.cause in _failed_read_states
	fs := _m_list_found(subj, check.path)
	fs != []
}

_walk_parts_of(check, subj, raw, r) := [_m_clause("root", _m_clause_name(t), raw.cause, t)] if {
	r.failed == []
	not raw.cause in _failed_read_states
	_m_list_found(subj, check.path) == []
	t := _m_fallback_text(check)
}

_m_not_object(check, subj) := _m_message(check, subj, "not_an_object")

_m_named_fail(f) := _m_is(f.path, f.value) if f.cause == "value"

_m_named_fail(f) := concat("", [f.path, " is ", _m_state_word(f.cause)]) if f.cause in _no_value_states

_m_named_fail(f) := _m_isnt(f.path, f.value, object.get(f, "wants", _m_walk_kind(f.value))) if f.cause == "unusable"

_m_named_fail(f) := _m_isnt(f.path, f.value, "an object") if f.cause == "not_an_object"

_for_rest(e) := e.r if is_object(e.iv)

else := []

_m_rest_named(name, f) := concat("", [name, ": ", _plain_steps_name(f.rest)]) if count(object.get(f, "rest", [])) > 0

else := name

_m_undecided("missing") := "absent"

_m_undecided(c) := c if c != "missing"

_m_leaf(item, m) := _m_leaf_in(item, m, set())

_m_leaf_in(item, m, roots) := _m_leaf_named(_m_item_name(item, roots), m)

_m_leaf_named(name, m) := concat("", [name, substring(m, 11, -1)]) if startswith(m, "the subject ")

_m_leaf_named(name, m) := concat("", [name, ": ", m]) if not startswith(m, "the subject ")

_m_item_name(path, _) := _input_name(_as_subject_part(array.slice(path, k, count(path)))) if {
	k := min({k | some k, step in path; _subject_part([step])})
	k > 0
}

_m_item_name(path, roots) := _m_unreached_or(path, roots) if {
	count([j | some j, step in path; _item_step(step)]) == 0
	not _m_off_item_path(path)
}

_m_unreached_or(path, roots) := _m_part_name(path) if _m_part_unreached(path)

else := _failed_name(path, roots)

_m_item_name(path, roots) := concat(": ", array.concat(
	array.concat([_failed_name(array.slice(path, 0, idx[0] + 1), roots)], [_m_position_name(path[idx[k]], _m_inner_name(array.slice(path, idx[k - 1] + 1, idx[k]))) | some k in numbers.range(1, count(idx) - 1)]),
	[_plain_steps_name(tail) | tail := array.slice(path, idx[count(idx) - 1] + 1, count(path)); tail != []],
)) if {
	idx := [j | some j, step in path; _item_step(step)]
	count(idx) > 0
	not _m_off_item_path(path)
}

_m_position_name(step, list) := concat("", ["member ", _s_key_text(step.member), " of ", list]) if _member_step(step)

else := concat("", ["item ", _literal_text(step + 1), " of ", list])

_m_inner_name([]) := "it"

_m_inner_name(steps) := _plain_steps_name(steps) if steps != []

_m_off_item_path(path) if {
	some k, step in path
	k > 0
	_subject_part([step])
}

_m_fail(f, _) := f.msg if {
	f.msg != ""
	not f.msg in _list_expected_msgs
}

_m_fail(f, roots) := _m_is(_m_item_name(f.path, roots), f.value) if {
	f.cause == "value"
	object.get(f, "msg", "") in _blank_or_list_expected_msgs
}

_m_fail(f, roots) := concat("", [_m_item_name(f.path, roots), " is ", _m_state_word(f.cause)]) if {
	f.cause in _no_value_states
	object.get(f, "msg", "") in _blank_or_list_expected_msgs
}

_m_fail(f, roots) := _m_isnt(_m_item_name(f.path, roots), object.get(f, "raw", f.value), object.get(f, "msg", _m_walk_kind(object.get(f, "raw", f.value)))) if {
	f.cause == "unusable"
	object.get(f, "msg", "") in _list_expected_msgs
}

_m_fail_parts("satisfied", _, _) := []

_m_fail_parts(cause, fails, roots) := [_m_fail(f, roots) |
	some p in sort({f.path | some f in fails})
	some f in fails
	f.path == p
] if cause != "satisfied"

_m_joined(parts) := _m_joined_once(_once(parts))

_m_said_new(texts) := [t |
	some k, x in texts
	before := {c | some j, y in texts; j < k; some p in _m_text_parts(y); some c in p}
	t := concat("; ", [concat(", and ", cs) | some p in _m_text_parts(x); cs := [c | some c in p; not c in before]; cs != []])
	t != ""
]

_m_text_parts(x) := [_m_quote_split(p, ", and ") | some p in _m_quote_split(x, "; ")]

_m_quote_split(t, sep) := [concat(sep, array.slice(ps, cuts[g], cuts[g + 1])) | some g in numbers.range(0, count(cuts) - 2)] if {
	ps := split(t, sep)
	ends := [e | some i, _ in ps; e := i + 1; _m_shut(concat(sep, array.slice(ps, 0, e)))]
	cuts := array.concat([0], _m_last_cut(ends, count(ps)))
}

_m_last_cut(ends, n) := ends if ends[count(ends) - 1] == n

else := array.concat(ends, [n])

_m_shut(s) if count(split(replace(replace(s, "\\\\", ""), "\\\"", ""), "\"")) % 2 == 1

_m_joined_once(ms) := concat("; ", ms) if count(ms) <= 3

_m_joined_once(ms) := concat("; ", ms) if {
	count(ms) > 3
	count(_m_item_leads(ms)) <= 3
}

_m_joined_once(ms) := concat("; ", array.concat([m | some m in ms; _m_shown_clause(m, shown)], [concat("", ["and ", _literal_text(count(leads) - 3), " more"])])) if {
	count(ms) > 3
	leads := _m_item_leads(ms)
	count(leads) > 3
	shown := array.slice(leads, 0, 3)
}

_m_item_leads(ms) := _once([_m_item_lead(m) | some m in ms; _walk_kind(m) == "item"])

_m_shown_clause(m, _) if _walk_kind(m) == "list"

_m_shown_clause(m, shown) if _m_item_lead(m) in shown

_m_tally_shown(state, cause) if state == cause

_m_tally_shown(state, _) if startswith(state, "root ")

_m_tally_shown(state, _) if startswith(state, "list ")

_m_tally_shown(state, _) if startswith(state, "focus ")

_m_tally_lists(subj, check, cause) := [cs |
	some side in _m_tally_parts(check)
	cs := _m_tally_said(subj, side, cause)
	count(cs) > 0
]

_m_tally_said(subj, side, cause) := [_m_record_clause(x, side) | some x in _m_tally_records(subj, side, cause)]

_m_tally_records(subj, side, cause) := [x | some x in _m_tally(subj, side); _m_record_shown(x, cause); not _m_tally_dropped(subj, side, cause, x)]

_m_record_clause([state, text], _) := _m_clause("root", _m_clause_name(text), substring(state, 5, -1), text) if startswith(state, "root ")

_m_record_clause([state, text], _) := _m_clause("list", _m_list_name(text), substring(state, 5, -1), text) if startswith(state, "list ")

_m_record_clause([state, text], _) := _m_clause("list", _m_list_name(text), state, text) if state in _failed_read_states

_m_record_clause([state, text, src], side) := _m_record_item(_m_src_path(src), side, _m_src_cause(state), text)

_m_record_item(path, side, cause, text) := _m_clause("item", _m_part_label(path), cause, text) if {
	_m_part_unreached(path)
	count([j | some j, step in path; _item_step(step)]) == 0
	not _m_off_item_path(path)
} else := _m_item_text_clause(_m_item_name(path, _dotted_roots([side[_basic_form(side)]])), cause, text)

_m_src_path(src) := src.item.i

_m_src_path(src) := src.fail.path

_m_src_path(src) := src.key.i

_m_src_cause(state) := substring(state, 5, -1) if startswith(state, "root ")

else := substring(state, 6, -1) if startswith(state, "focus ")

else := state

_m_item_text_clause(name, cause, text) := _m_item_clause(name, cause, [_m_clause("root", _m_clause_name(rest), cause, rest)]) if {
	lead := concat("", [name, ": "])
	startswith(text, lead)
	rest := substring(text, count(lead), -1)
} else := _m_clause("item", name, cause, text) if startswith(text, concat("", [name, " "]))

else := _m_clause("root", _m_clause_name(text), cause, text)

_m_key_flawed(c) if {
	some r in _step_refs(c)
	_ref_state(r) != "value"
}

_m_record_shown(x, cause) if _m_tally_shown(x[0], cause)

_m_record_shown(x, _) if {
	count(x) == 3
	x[0] in _failed_read_states
	not _m_params_item(x[2])
}

_m_params_item(src) if src.item.i[0] in _params_starts

_m_tally_dropped(subj, side, cause, x) if {
	roots := {m | some c in object.get(side, "whose", []); _root_read_flaw(subj, c) == cause; not _m_key_flawed(c); some m in array.concat(_m_root_texts(subj, c, cause), _m_walked_tally_texts(subj, _walked_tallies(c), cause))}
	roots != set()
	not x[1] in roots
	not _items_judged_alone(subj, side)
	x in _m_tally_items(subj, side)
}

_m_tally_parts(check) := [p | some side in _m_sides(check); some p in _m_side_tallies(side)]

_m_side_tallies(side) := [side] if _m_tally_side(side)

else := [p | some p in side.add; _m_tally_side(p)] if _side_form(side) == "add"

else := []

_m_plain_paths(side) := [p | some operand in side.add; not _m_tally_side(operand); some p in _basic_paths(operand)] if _side_form(side) == "add"

else := _side_paths(side)

_m_tally(subj, side) := [[s, concat("", [_path_name(path), " is ", _m_state_word(s)])]] if {
	path := side[_basic_form(side)]
	not side.kept
	not _walk_keys({"path": path}, subj)
	s := _walk_read_state(subj, path)
	s in _no_value_states
}

_m_tally(subj, side) := [["unusable", c] | some c in _m_parent_clause(subj, {"op": "present", "path": path}, _input_name(path)); not _m_walk_through_list(subj, path)] if {
	path := side[_basic_form(side)]
	not side.kept
	not _walk_keys({"path": path}, subj)
	_walk_read_state(subj, path) == "unusable"
}

_m_tally(subj, side) := ts if {
	ts := _m_tally_key_items(subj, side)
} else := array.concat(_m_tally_keyed_root(subj, side), _m_tally_walked_side(subj, side))

_m_tally_keyed_root(subj, side) := [[concat("", ["root ", f.cause]), f.text] | some f in b.faults] if {
	b := _m_tally_keyed_base(subj, side)
} else := []

_m_tally_keyed_base(subj, side) := {"faults": fs, "paths": _m_keyed_fault_paths(subj, whose)} if {
	not _unreadable_input
	whose := object.get(side, "whose", null)
	is_array(whose)
	_whose_reads_keyed_root(whose)
	fs := _keyed_root_faults(subj, whose)
	fs != []
}

_m_keyed_fault_paths(subj, whose) := {p |
	some c in whose
	some p in _keyed_cond_paths(c)
	_keyed_root_path(p)
	_keyed_root_fault(subj, p)
}

_whose_reads_keyed_root(whose) if {
	some c in whose
	some p in _keyed_cond_paths(c)
	_keyed_root_path(p)
}

_m_tally_fail_state(side, x) := concat("", ["root ", x.cause]) if {
	count(_key_item_flaws(side)) > 0
	not _path_through_item(x.item)
} else := x.cause

_m_tally_key_items(subj, side) := array.concat(
	[[concat("", ["root ", x[0]]), x[1]] | some x in _once([x | some c in side.whose; some [p, _] in _key_base_reads(c); some x in _m_key_said(p)])],
	[[concat("", ["root ", f.cause]), _m_leaf_in(e.i, _key_focus_text(array.concat(e.c, f.prefix), e.i, f.prefix, _m_key_list_text(_input_name(f.prefix), f)), roots), {"key": e, "flaw": f, "steps": p}] |
		some e in w.items
		some c in side.whose
		some [p, mode] in _key_base_reads(c)
		not p[0] in _params_starts
		p[0] != "$$input"
		some f in _key_base_flaws(_key_focus(e), p, mode)
	],
) if {
	f := _basic_form(side)
	count(_key_item_flaws(side)) > 0
	not _unreadable_input
	w := _tally_walk(subj, side)
	w.items != []
	w.fails == []
	_key_items_clean(w, side.whose)
	roots := _dotted_roots([side[f]])
}

_m_tally_walked_side(subj, side) := array.concat(
	array.concat(
		_m_tally_heads(said, side, w),
		[[concat("", ["list ", x.cause]), _m_fail(x, roots)] | some x in fs; _m_tally_list_said(side, said, x)],
	),
	[x[2] | some x in sort(array.concat(
		[[_m_positions(x.path), 0, [_m_tally_fail_state(side, x), _m_fail(x, roots), {"fail": x}]] | some x in fs; not _m_tally_list_said(side, said, x)],
		_m_tally_items_at(subj, side),
	))],
) if {
	f := _basic_form(side)
	w := _tally_walk(subj, side)
	roots := _dotted_roots([side[f]])
	fs := array.concat(w.fails, _walk_stop(w))
	said := _m_said_once([[concat("", ["root ", x[0]]), x[1]] | some c in _marked_whose(side.whose); some x in array.concat(_m_root_said_all(subj, c), _m_tally_walked(c, w))])
}

_m_said_once(xs) := [x | some i, x in xs; not x[1] in {y[1] | some y in array.slice(xs, 0, i)}]

_m_tally_heads(said, side, w) := said if {
	w.items != []
} else := said if {
	_m_tally_key_heads(side) == []
} else := _m_said_once(array.concat(said, _m_tally_key_heads(side)))

_m_tally_key_heads(side) := [[concat("", ["root ", x[0]]), x[1]] | some c in side.whose; some x in _key_root_said(c)]

_m_tally_list_said(side, said, x) if {
	said != []
	not _unreadable_input
	not _m_tally_keyed(side)
	not _path_through_item(x.path)
}

_m_tally_keyed(side) if {
	some c in side.whose
	walk(c, [_, y])
	is_array(y)
	some step in y
	_key_step(step)
}

_m_tally_walked(c, w) := _m_cond_walked_said(c) if array.concat(w.fails, _walk_stop(w)) == []

else := array.concat([x | some x in _m_cond_walked_said(c); x[0] == "value"], _m_text_walked_said(c))

_m_text_walked_said(c) := [[cause, t] |
	walk(c, [_, x])
	is_object(x)
	x.ignoring
	some p in _m_walked_roots(x)
	_text_walked_root(x, p)
	some cause in _value_fault_cause_list
	t := _m_walked_root_text(x, cause)
]

_m_positions(path) := [_m_position(x) | some x in path; _item_step(x)]

_m_position(x) := x.member if _member_step(x)

else := x

_m_tally_items(subj, side) := [x[2] | some x in _m_tally_items_at(subj, side)]

_m_tally_items_at(subj, side) := [[_m_positions(e.i), [1, k], array.concat(x, [{"item": e}])] | some e in w.items; not _tally_left_out(alone, e, flaws); some k, x in array.concat(_m_whose_undecided(subj, alone, e, flaws, roots, paths), [y | _tally_judge(side, e, flaws, w, long).read; some y in _m_tally_item(f, e, roots)])] if {
	f := _basic_form(side)
	w := _tally_walk(subj, side)
	alone := _whose_alone(subj, side)
	flaws := [_cond_flaw(c) | some c in alone.whose]
	roots := _dotted_roots([side[f]])
	long := _long_text(json.marshal([e.iv | some e in w.items]))
	paths := _m_keyed_paths(subj, side)
}

_m_keyed_paths(subj, side) := b.paths if {
	b := _m_tally_keyed_base(subj, side)
} else := set()

_m_whose_undecided(subj, side, e, flaws, roots, paths) := _once([x |
	some i, c in side.whose
	some x in _m_undecided_said(subj, c, e, flaws[i], roots, paths)
])

_m_undecided_said(subj, c, e, flaw, roots, paths) := _m_keyed_said_item(c, e, o, roots) if {
	o := _keyed_own(c, e, paths)
	is_object(_keyed_focus_value(e))
} else := [[_m_focus_state(e, c, cause), _m_focus_text(subj, c, e, cause, roots)]] if {
	cause := _tally_focus_cause(c, e, flaw)
	not cause in _tally_decided_causes
} else := []

_m_keyed_said_item(c, e, o, roots) := [[_m_focus_state(e, c, _worst_of({t[0] | some t in ts})), _m_leaf_in(_focus_of(e, c).i, concat(", and ", [t[1] | some t in ts]), roots)]] if {
	ts := _m_keyed_own_parts(c, o, _keyed_focus_value(e))
	ts != []
} else := []

_m_keyed_own_parts(c, o, item) := _once(array.concat(array.concat(_m_keyed_key_part(c, o, item, "left"), _m_keyed_operand_part(o, item)), _m_keyed_key_part(c, o, item, "right")))

_m_keyed_operand_part(o, item) := [[o.operand, _m_cond_message(o.stand, item, o.operand)]] if not o.operand in _tally_decided_causes

else := []

_m_keyed_key_part(c, o, item, f) := [_keyed_key(item, _keyed_item_step(c[f]))] if {
	some i, g in o.sides
	g == f
	o.keys[i] != "satisfied"
}

else := []

_m_focus_state(e, c, cause) := concat("", ["focus ", cause]) if {
	e.r != []
	_reads_focus(c)
} else := cause

_m_focus_text(_, c, e, _, roots) := _m_tally_item("count_of", e, roots)[0][1] if _focus_lost(e, c)

_m_focus_text(subj, c, e, cause, roots) := _m_undecided_text(subj, c, _focus_of(e, c), cause, roots) if not _focus_lost(e, c)

_m_undecided_text(subj, c, e, cause, roots) := _m_isnt(_m_item_name(e.i, roots), e.iv, "an object") if {
	cause == "not_an_object"
	not is_object(e.iv)
	not _reads_input_key(c)
} else := t if {
	t := _m_walked_root_text(c, cause)
} else := _m_leaf_in(e.i, concat(", and ", own), roots) if {
	cause in _no_value_states
	not _m_list_read_first(c)
	_m_keyed_off(subj, c, cause) != []
	own := _m_own_clauses(c, e.iv, cause)
	own != []
} else := concat(", and ", off) if {
	off := _m_keyed_off(subj, c, cause)
	off != []
} else := concat(", and ", off) if {
	cause == "not_an_object"
	off := [x.text | some x in _m_input_one_refs(c)]
	off != []
} else := _m_leaf_in(e.i, _m_cond_message(c, e.iv, cause), roots)

_m_own_clauses(c, item, cause) := _once([_m_state_clause(s) |
	some s in _m_sources(item, c)
	s.state == cause
	not _reads_unreadable_ref(c, s.side)
	not _m_keyed_from_root(s.side)
])

_m_keyed_from_root(p) if {
	is_array(p)
	some step in p
	_field_step(step)
	_from_root(step)
}

_m_list_read_first(c) if {
	_list_cmp(c)
	_reads_unreadable_ref(c, c.right)
}

_m_off_path(p) if {
	_part_start(p)
	not _item_keyed(p)
}

_m_off_path(p) if {
	_starts_at_name(p)
	not _part_start(p)
	not _item_keyed(p)
}

_m_off_path(p) if {
	is_array(p)
	_builtin(p)
	not _item_keyed(p)
}

_m_said_in(m, parts) if {
	some p in parts
	contains(p, m)
}

_m_root_texts(subj, c, cause) := [_m_isnt("$input", data.ergo_document, "an object")] if {
	cause == "not_an_object"
	some p in _root_reads(c)
	_input_one_root(c, p)
	is_array(data.ergo_document)
} else := _m_keyed_off(subj, c, cause) if count(_m_keyed_off(subj, c, cause)) > 0

else := [concat("", [_input_name(_as_subject_part(p)), " is ", _m_state_word(cause)]) | some p in sort(_root_reads(c)); _root_state(subj, c, p, _root_tally_lists(c)) == cause]

_m_key_ref_failed(p) if {
	some seg in p
	_ref_step_flaw(seg)
}

_m_keyed_off(subj, c, cause) := ks if {
	ks := _once([_m_root_key_text(step, cause) |
		some side in _m_sides(c)
		some p in _m_side_paths(side)
		is_array(p)
		some step in p
		_field_step(step)
		_from_root(step)
		_m_root_key_text(step, cause)
	])
	ks != []
} else := _m_off_item(subj, c, cause)

_m_root_key_text(step, cause) := concat("", [_fk_text(step), " is ", _m_state_word(cause)]) if {
	cause in _no_value_states
	_key_state(object.get(_fb({}, step), _fk(step), _absent)) == cause
} else := _m_isnt(_fk_text(step), v, "text") if {
	cause == "unusable"
	v := _fb({}, step)[_fk(step)]
	v != null
	not is_string(v)
}

_m_off_item(subj, c, "unusable") := _once(array.concat(
	array.concat(
		[m |
			some side in _m_tally_sides(c)
			p := side[_basic_form(side)]
			_m_off_path(p)
			some m in _m_off_tally(subj, c, p)
		],
		_m_off_right(subj, c),
	),
	[m |
		some p in sort({x | walk(c, [_, x]); _m_off_path(x)})
		not _walking_root(c, p)
		shown := _as_subject_part(p)
		some m in _m_parent_clause(subj, {"op": "present", "path": shown}, _input_name(shown))
	],
))

_m_off_tally(subj, c, p) := [f.msg] if {
	f := _tally_root_fault(subj, _marked_whose([c])[0], p)
	f.state == "unusable"
} else := [] if _tally_root(_marked_whose([c])[0], p)

else := [_m_isnt(_input_name(shown), v, "a list")] if {
	shown := _as_subject_part(p)
	v := _value_at(subj, shown)
	not is_array(v)
	v != null
}

_m_walked_root_text(c, cause) := ts[0] if {
	ts := [t |
		some p in _m_walked_roots(c)
		t := _m_walked_root_fault(c, _walked_root_shown(p), object.get(input, ["ergo/names", "ergo/subject"], null), cause)
	]
	count(ts) > 0
}

_m_walked_roots(c) := [p |
	_list_phrase(c)
	not _one_right(c)
	some p in _m_root_paths(c)
	_walk_outside(p)
	_walking_root(c, p)
]

_m_walked_root_fault(c, shown, x, cause) := _m_text_walk_text(null, shown) if {
	_text_walked_ref(c, shown)
	_text_ref_state(shown) == cause
} else := _m_text_walk_text(x, shown) if {
	_text_walked_side(c, shown)
	_text_walk_state(x, shown) == cause
} else := _rwalk_text(x, shown) if {
	not _text_walk_flawed(c, shown, x)
	w := _rwalk(x, shown)
	w.failed
	w.state == cause
} else := _m_isnt(w.name, w.value, k) if {
	cause == "unusable"
	w := _rwalk(x, shown)
	not w.failed
	k := _m_leaf_needs(c, w.value)
}

_text_walk_flawed(c, shown, _) if {
	_text_walked_ref(c, shown)
	_text_ref_state(shown)
}

_text_walk_flawed(c, shown, x) if {
	_text_walked_side(c, shown)
	_text_walk_state(x, shown)
}

_text_walked_side(c, shown) if {
	p := _rpath(c.right)
	_text_list_root(c, p)
	_walked_root_shown(p) == shown
}

_m_off_right(subj, c) := [_m_isnt(_root_label(p), _root_value(subj, p), k) |
	some p in _root_reads(c)
	k := _root_kind(subj, c, p)
]

_m_off_item(subj, c, cause) := _once([m |
	some p in sort({x | walk(c, [_, x]); _m_off_path(x)})
	not _m_key_ref_failed(p)
	some m in _m_off_item_texts(subj, c, p, cause)
]) if cause in _no_value_states

_m_off_item_texts(subj, c, p, cause) := [_m_text_items(_root_label(p), v)] if {
	_text_list_root(c, p)
	v := _root_value(subj, p)
	_text_items_state(v) == cause
} else := [concat("", [_input_name(_m_shown_at(shown, i, cause)), " is ", _m_state_word(cause)])] if {
	shown := _as_subject_part(p)
	i := min({j | some j in numbers.range(1, count(shown)); _read_state(subj, array.slice(shown, 0, j)) == cause})
} else := []

_m_off_item(_, c, "not_an_object") := [_m_isnt("$input", data.ergo_document, "an object")] if {
	some r in _step_refs(c)
	_input_key_ref(r)
}

_m_shown_at(shown, _, "absent") := shown

_m_shown_at(shown, i, "null") := array.slice(shown, 0, i)

_m_cond_message(c, item, cause) := concat("; ", array.concat(_m_null_before_key(item, c), [concat(", and ", cs)])) if {
	cause in _no_value_states
	cs := _m_key_states(item, c, cause)
	cs != []
} else := concat(", and ", cs) if {
	cause in _no_value_states
	cs := _once(array.concat([_m_state_clause(s) | some s in _m_sources(item, c); s.state == cause], _m_item_tallies(item, c, cause)))
	cs != []
} else := concat(", and ", cs) if {
	cause == "unusable"
	wc := _m_walked(c, item)
	cs := _once([_m_piece_string(x) | some x in array.concat(array.concat(array.concat(array.concat(array.concat(_m_key_faults(item, wc), _m_blocked_early(item, wc)), _m_faults(item, wc)), _m_blocked_late(item, wc)), _m_walk_ref_faults(item, c)), _m_item_tallies(item, c, cause))])
	cs != []
} else := _m_fallback_text(c)

_m_cond_base_texts(item, c) := [x[1] | some x in _m_cond_base_said(item, c)]

_m_cond_base_said(item, c) := _once([[f.cause, _m_key_list_text(_input_name(f.prefix), f)] |
	some [p, mode] in _key_base_reads(c)
	not p[0] in _params_starts
	not p[0] == "$$input"
	some f in _key_base_flaws(item, p, mode)
])

_m_item_tallies(item, c, "unusable") := [_m_isnt(_input_name(p), v, _m_tally_wants(side)) |
	some side in _m_tally_sides(c)
	p := side[_basic_form(side)]
	not _m_off_path(p)
	v := _value_at(item, p)
	not _m_tally_fits(side, v)
	v != null
]

_m_tally_wants(side) := "an object" if side.member == true

else := "a list"

_m_tally_fits(side, v) if {
	side.member == true
	is_object(v)
}

_m_tally_fits(side, v) if {
	not side.member
	is_array(v)
}

_m_item_tallies(item, c, cause) := [concat("", [_input_name(array.slice(p, 0, i)), " is ", _m_state_word(cause)]) |
	some side in _m_tally_sides(c)
	p := side[_basic_form(side)]
	not _m_off_path(p)
	i := min({j | some j in numbers.range(1, count(p)); _read_state(item, array.slice(p, 0, j)) == cause})
] if cause in _no_value_states

_m_tally_sides(c) := sort({y | walk(c, [_, y]); _basic_form(y) in _tally_forms})

_m_tally_item(_, e, roots) := [["not_an_object", _m_isnt(_m_item_name(e.i, roots), e.iv, "an object")]] if {
	e.v == _absent
	not is_object(e.iv)
}

_m_tally_item(_, e, roots) := [["absent", concat("", [_m_item_name(e.c, roots), " is missing"])]] if {
	e.v == _absent
	is_object(e.iv)
	not _tally_null_step(e)
}

_m_tally_item(_, e, roots) := [["null", concat("", [_m_item_name(array.slice(e.c, 0, (count(e.c) - count(e.r)) + j), roots), " is null"])]] if {
	e.v == _absent
	is_object(e.iv)
	j := _tally_null_step(e)
}

_m_tally_item(_, e, roots) := [["unusable", _m_leaf_in(e.i, c, roots)] | some c in _m_parent_clause(e.iv, {"op": "present", "path": e.r}, _input_name(e.r))] if {
	e.v == _unusable_mark
	_read_state(e.iv, e.r) != "not_an_object"
}

_m_tally_item(_, e, roots) := [["not_an_object", _m_isnt(_m_item_name(e.i, roots), e.iv, "an object")]] if {
	e.v == _unusable_mark
	_read_state(e.iv, e.r) == "not_an_object"
}

_m_tally_item("sum_of", e, roots) := [["null", concat("", [_m_item_name(e.c, roots), " is null"])]] if e.v == null

_m_tally_item("sum_of", e, roots) := [["unusable", _m_isnt(_m_item_name(e.c, roots), e.v, "a number")]] if {
	not _walk_marked(e.v)
	e.v != null
	not is_number(e.v)
}

_m_sentence(c, subj, cause) := [_message(c, subj, cause)] if not _walks(c)

_m_sentence(c, subj, cause) := _m_walk_sentence(c, subj, cause, _walk_row(c, subj)) if _walks(c)

_m_walk_sentence(c, subj, cause, r) := _m_clause_texts(_m_walk_clauses(c, subj, cause, r))

_m_walk_clauses(c, subj, cause, r) := _m_clauses_order(r.root_msgs) if "root_msgs" in object.keys(r)

else := _m_clauses_order(_parts_ahead(_walk_parts(c, subj, {"cause": cause}, r), r))

_m_own_msg(check, c, m, [read, subj, cause]) := object.union(_m_own_part(check, c, m, count(read) == 1), {"read": _m_marked(read, _m_unusable_names_of(c, subj, cause))})

_m_own_part(check, c, m, one) := {"own_msg": [_m_aliased(_m_unalias(a, one, x)) | some x in m]} if {
	a := check.items[count(check.items) - 1].as
	_reads_name(c, a)
	not _m_reads_other(c, a)
} else := {}

_m_reads_other(c, a) if {
	walk(c, [at, x])
	not _under_data(at)
	not _under_literal(c, at)
	_m_other_name(x, a)
}

_m_reads_other(c, a) if {
	walk(c, [at, x])
	not _under_data(at)
	not _under_literal(c, at)
	not _m_relative(at)
	_m_other_path(x, a)
}

_m_reads_other(c, a) if {
	some r in _check_refs(c)
	not r[0] in {concat("", ["$", a]), concat("", ["$$", a])}
}

_m_relative(at) if {
	some k in at
	k in {"check", "whose"}
}

_m_other_path(x, a) if {
	is_array(x)
	count(x) > 0
	is_string(x[0])
	x[0] != concat("", ["$", a])
}

_m_other_path(x, _) if {
	is_array(x)
	count(x) > 0
	_string_literal(x[0])
}

_m_other_name(x, _) if {
	is_object(x)
	"text" in object.keys(x)
}

_m_other_name(x, _) if {
	is_object(x)
	"named_by_field" in object.keys(x)
}

_m_other_name(x, a) if {
	is_object(x)
	"named_by" in object.keys(x)
	x.named_by != a
}

_m_unalias(a, one, x) := _m_lead_alias(a, one, x)

_m_lead_alias(a, one, y) := concat("", ["\u0001", a, "\u0001", substring(y, count(a) + 1, -1)]) if {
	one == true
	startswith(y, concat("", ["\u0002", a, " is "]))
}

else := y

_m_under(name, x) := concat("", [name, substring(substring(x, 1, -1), indexof(substring(x, 1, -1), "\u0001") + 1, -1)]) if startswith(x, "\u0001")

else := concat("", [name, ": ", x])

_m_first_marked(xs) := array.concat([xs[0]], [_m_unmarked(x) | some x in array.slice(xs, 1, count(xs))])

_m_unmarked(x) := strings.replace_n({"\u0001": ""}, x)

_m_aliased(m) := strings.replace_n({"\u0002": ""}, m)

_m_null_before_key(item, c) := _once([concat("", [_input_name(prefix), " is null"]) |
	some side in _m_sides(c)
	some p in _m_side_paths(side)
	is_array(p)
	_m_rooted_path(p)
	some i, step in p
	i > 0
	_m_key_state(item, step) in _no_value_states
	prefix := array.slice(p, 0, i)
	_m_resolved_prefix(item, prefix) == null
])

_m_rooted_path(p) if _part_start(p)

_m_rooted_path(p) if _starts_at_name(p)

_m_rooted_path(p) if _builtin(p)

compile(policy) := policy if _compiled(policy)

else := policy if _stale_compiled(policy)

else := {"ergo/compiled": object.union({"policy": policy, "engine": _engine}, _to_compiled(rd))} if rd := _read_ahead(policy)

else := policy

_read(policy) := {"subjects": subjects, "subject_sentences": subject_sentences, "reqs": reqs, "sentences": sentences, "resolved": resolved, "ahead": {}} if {
	raw := _section(policy, "requirements")
	written_subjects := _section(policy, "subjects")
	parts := _p_parts(written_subjects)
	reads := _s_from_reads(written_subjects, parts)
	subjects := _s_subjects(_s_new_subjects(written_subjects), reads, parts)
	subject_sentences := _s_subject_sentences(written_subjects, reads, parts)
	reqs := _p_requirements(_object_or_empty(raw), subject_sentences.chains, parts)
	sentences := _s_sentences(raw, reqs)
	resolved := _resolved_subjects with data.ergo_subjects as subjects with data.ergo_subject_sentences as subject_sentences
}

_s_new_subjects(subjects) := {name: _s_new_subject(def) | some name, def in subjects} if is_object(subjects)

else := subjects

_s_new_subject(def) := object.union(object.remove(def, _subject_def_keys), {f: _s_new_field(def[f]) | some f in _subject_field_keys; f in object.keys(def)}) if is_object(def)

else := def

_s_new_field(v) := v if is_string(v)

else := false

_read_ahead(policy) := object.union(rd, {"ahead": ahead}) if {
	rd := _read(policy)
	ahead := {
		"policy_problems": _policy_problem_inputs(policy),
		"listed": _reported_subjects(_section(policy, "subjects"), rd.reqs),
		"requirements": {name: {"well_formed": _well_formed_row_of(req, name), "defs": _requirement_check_defs(req)} | some name, req in rd.reqs},
	}
		with data.ergo_policy_problems as _policy_problem_inputs(policy)
		with data.ergo_document as {}
		with data.ergo_params as {}
		with data.ergo_subjects as rd.subjects
		with data.ergo_resolved as rd.resolved
		with data.ergo_reading as true
		with data.ergo_unreadable as []
		with data.ergo_sentences as rd.sentences
		with data.ergo_subject_sentences as rd.subject_sentences
		with input as {"ergo/names": {}}
}

_to_compiled(rd) := {
	"subjects": rd.subjects,
	"subject_sentences": object.union(object.remove(rd.subject_sentences, ["lines", "distinct", "member"]), object.union(object.union({"distinct": sort(rd.subject_sentences.distinct) | count(rd.subject_sentences.distinct) > 0}, {"member": sort(rd.subject_sentences.member) | count(rd.subject_sentences.member) > 0}), {
		"every": sort(rd.subject_sentences.every),
		"narrowed": sort(rd.subject_sentences.narrowed),
		"filters": sort(rd.subject_sentences.filters),
		"has_problems": {n: sort(ps) | some n, ps in rd.subject_sentences.has_problems},
	})),
	"requirements": rd.reqs,
	"sentences": sort(rd.sentences),
	"resolved": {n: object.union(r, {"members": sort(r.members), "problems": sort(r.problems)}) | some n, r in rd.resolved},
	"ahead": rd.ahead,
}

_from_compiled(c) := {
	"subjects": c.subjects,
	"subject_sentences": object.union(c.subject_sentences, {
		"every": {x | some x in c.subject_sentences.every},
		"distinct": {x | some x in object.get(c.subject_sentences, "distinct", [])},
		"member": {x | some x in object.get(c.subject_sentences, "member", [])},
		"narrowed": {x | some x in c.subject_sentences.narrowed},
		"filters": {x | some x in c.subject_sentences.filters},
		"has_problems": {n: {p | some p in ps} | some n, ps in c.subject_sentences.has_problems},
	}),
	"reqs": c.requirements,
	"sentences": {x | some x in c.sentences},
	"resolved": {n: object.union(r, {"members": {m | some m in r.members}, "problems": {p | some p in r.problems}}) | some n, r in c.resolved},
	"ahead": c.ahead,
}

_stale_compiled(x) := c if {
	is_object(x)
	object.keys(x) == {"ergo/compiled"}
	c := x["ergo/compiled"]
	is_object(c)
	"policy" in object.keys(c)
	object.get(c, "engine", null) != _engine
}

_stale_read(c) := object.union(_read(c.policy), {"ahead": {"policy_problems": array.concat([_engine_problem(object.get(c, "engine", null))], _policy_problem_inputs(c.policy))}})

_engine_problem(null) := {"name": "ergo/compiled engine", "value": ["missing"], "locations": []}

_engine_problem(e) := {"name": "ergo/compiled engine", "value": [concat("", ["compiled by another engine, expected ", _engine.name, " ", _engine.version])], "locations": []} if e != null

_compiled(x) := c if {
	is_object(x)
	object.keys(x) == {"ergo/compiled"}
	c := x["ergo/compiled"]
	is_object(c)
	c.engine == _engine
	every f in ["policy", "subjects", "requirements"] {
		f in object.keys(c)
	}
	every f in ["resolved", "subject_sentences", "ahead"] {
		is_object(object.get(c, f, null))
	}
	is_array(object.get(c, "sentences", null))
	every f in ["every", "narrowed", "filters"] {
		is_array(object.get(c.subject_sentences, f, null))
	}
	is_object(object.get(c.subject_sentences, "has_problems", null))
	every f in ["listed", "requirements"] {
		is_object(object.get(c.ahead, f, null))
	}
	is_array(object.get(c.ahead, "policy_problems", null))
}

_listed_of(policy, rd) := v if {
	v := rd.ahead.listed
} else := _reported_subjects(_section(policy, "subjects"), rd.reqs)

_policy_problems_of(policy, rd) := v if {
	v := rd.ahead.policy_problems
} else := _policy_problem_inputs(policy)

_json_problems(v) := {"holds a key that isn't a string" |
	walk(v, [_, x])
	is_object(x)
	some k in object.keys(x)
	not is_string(k)
} | {"holds a set" |
	walk(v, [_, x])
	is_set(x)
}

_meta_problems(m) := _json_problems(m) | _number_flaws(m)

_meta_shaped(v) if {
	is_object(v)
	count(_meta_problems(v)) == 0
}

_req_meta_problems(req) := {["meta", p] |
	is_object(req)
	is_object(object.get(req, "meta", null))
	some p in _meta_problems(req.meta)
}

_reported_description(x) := object.get(x, "description", "") if {
	is_object(x)
	is_string(object.get(x, "description", ""))
} else := ""

_reported_meta(x) := json.unmarshal(_json_text(x.meta)) if {
	is_object(x)
	_meta_shaped(object.get(x, "meta", null))
} else := {}

_typed(req) if {
	is_object(req)
	_wrong_typed_fields(req) == []
}

_unknown_req_fields(req) := sort([f |
	some f in object.keys(req)
	not f in (object.keys(_wrong_type_problems) | {"require"})
]) if is_object(req)

_unknown_subject_fields(def) := sort([f |
	some f in object.keys(def)
	not f in (object.keys(_subject_wrong_type_problems) | {"has"})
])

_unknown_req_fields(req) := [] if not is_object(req)

_not_an_object_inputs(req) := [{"name": "requirement", "value": req, "locations": []}] if not is_object(req)

_not_an_object_inputs(req) := [] if is_object(req)

_wrong_type_problems := {
	"checks": "not an object",
	"min_subjects": "not a whole number from 0 to 1000000",
	"subject": "empty or not a string",
	"description": "not a string",
	"meta": "not an object",
}

_subject_wrong_type_problems := {
	"applies_to": "not an object",
	"from": "not a string",
	"identified_by": "not a string",
	"description": "not a string",
	"of": "empty or not a string",
}

_req_problems(req) := union({_req_meta_problems(req), _type_problems(req), _range_problems(req), _unknown_problems(req), _checks_problems(req), _require_problems(req), _req_json_problems(req), _subject_problems(req)})

_subject_problems(req) := (_subject_ref_problems(req) | _resolution_problems(req)) | _parent_problems(req)

_parent_problems(req) := union({_resolution_problems({"subject": a}) | some a in _s_ancestors(req.subject, data.ergo_subject_sentences.chains)}) if _chained(req)

_parent_problems(req) := set() if not _chained(req)

_resolution_problems(req) := r.problems if {
	r := _resolution_of(req)
} else := set()

_member_problems(members) := union({
	{[array.concat(["subjects", m], [p[0]]), p[1]] |
		some m in members
		some p in _def_problems(_raw_subject(m))
	},
	{[["subjects", m, "of"], "not in subjects"] |
		some m in members
		of := object.get(_raw_subject(m), "of", null)
		_has_type("of", of)
		not of in object.keys(data.ergo_subjects)
	},
	{[["subjects", m], "not an object"] |
		some m in members
		not _raw_subject(m)
	},
	{[["subjects", m], p] |
		some m in members
		_bad_name(m)
		some p in _written_name_problems(m)
	},
	{[["subjects", m, f], p] |
		some m in members
		some f, ps in object.get(data.ergo_subject_sentences.problems, m, {})
		some p in ps
	},
	{[array.concat(["subjects", m], p[0]), p[1]] |
		some m in members
		some p in object.get(object.get(data.ergo_subject_sentences, "has_problems", {}), m, set())
	},
	{[["subjects", m, "applies_to", n], "also a filter of a subject it builds on"] |
		some m in members
		some n in object.keys(_object_or_empty(_filters_of(m)))
		some other in graph.reachable(_of_graph, [m])
		other != m
		n in object.keys(_object_or_empty(_filters_of(other)))
	},
})

_subject_ref_problems(req) := (({["subject", "missing"] |
	is_object(req)
	not "subject" in object.keys(req)
} | {[["subjects"], "not an object"] |
	_names_a_subject(req)
	not is_object(data.ergo_subjects)
}) | {["subject", "not in subjects"] |
	_names_a_subject(req)
	is_object(data.ergo_subjects)
	not req.subject in object.keys(data.ergo_subjects)
}) | {[["subjects", req.subject], "not an object"] |
	_names_a_subject(req)
	is_object(data.ergo_subjects)
	req.subject in object.keys(data.ergo_subjects)
	not is_object(data.ergo_subjects[req.subject])
}

_def_problems(def) := union({
	{[f, _subject_wrong_type_problems[f]] | some f in _wrong_typed(def, _subject_wrong_type_problems)},
	{[f, "unknown field"] | some f in _unknown_subject_fields(def)},
	{["identified_by", "not allowed on a subject that narrows another"] | "of" in object.keys(def); "identified_by" in object.keys(def)},
	_path_problems(def, "from"),
	_path_problems(def, "identified_by"),
	_def_json_problems(def),
})

_req_json_problems(req) := {["checks", "holds a key that isn't a string"] |
	v := _req_field(req, "checks", null)
	is_object(v)
	some k in object.keys(v)
	not is_string(k)
}

_def_json_problems(def) := {[f, p] |
	some f in _subject_field_keys
	v := object.get(def, f, null)
	is_array(v)
	some p in _json_problems(v)
} | {["applies_to", "holds a key that isn't a string"] |
	v := object.get(def, "applies_to", null)
	is_object(v)
	some k in object.keys(v)
	not is_string(k)
}

_type_problems(req) := {[f, _wrong_type_problems[f]] |
	some f in _wrong_typed_fields(req)
	not _min_subjects_out_of_range(req, f)
}

_min_subjects_out_of_range(req, "min_subjects") if {
	is_number(req.min_subjects)
	_out_of_range(req.min_subjects)
}

_min_subjects_out_of_range(req, "min_subjects") if {
	is_number(req.min_subjects)
	_number_flaw(req.min_subjects, json.marshal(req.min_subjects)) == _too_long_problem
}

_range_problems(req) := {["min_subjects", "number out of range"] |
	is_number(_min_subjects_of(req))
	_out_of_range(_min_subjects_of(req))
} | {["min_subjects", _too_long_problem] |
	m := _req_field(req, "min_subjects", null)
	is_number(m)
	_number_flaw(m, json.marshal(m)) == _too_long_problem
}

_unknown_problems(req) := {[f, "unknown field"] | some f in _unknown_req_fields(req)}

_checks_problems(req) := {["checks", "missing"] | is_object(req); not "checks" in object.keys(req)} | {["checks", "empty"] | req.checks == {}}

_reserved_name_problems(req) := {[_field_path_name(["checks", name]), p] |
	some name, _ in _checks_of(req)
	_bad_name(name)
	some p in _written_name_problems(name)
}

_dollar_name_problem := "a name can't start with $"

_edge_name_problem := "a name can't start or end with a space or an invisible character"

_empty_name_problem := "a name can't be empty"

_dollar_name(name) if {
	is_string(name)
	startswith(name, "$")
}

_empty_name(name) if name == ""

_edge_name(name) if {
	is_string(name)
	name != ""
	not _plain_start(name)
	_edge_char(substring(name, 0, 1))
}

_edge_name(name) if {
	is_string(name)
	name != ""
	not _plain_end(name)
	_edge_char(substring(name, count(name) - 1, 1))
}

_plain_start(name) if {
	name >= "0"
	name < "{"
}

_plain_end(name) if regex.match(`[0-9A-Za-z_-]$`, name)

_edge_char(c) if {
	c < "0"
	c in _edge_chars
}

_edge_char(c) if {
	c > "z"
	c in _edge_chars
}

_written_name_problems(name) := ({_dollar_name_problem | _dollar_name(name)} | {_edge_name_problem | _edge_name(name)}) | {_empty_name_problem | _empty_name(name)}

_edge_chars := ((_edge_space_chars | _edge_format_chars) | _edge_astral_format_chars) | _edge_tag_chars

_edge_space_chars := {
	"\u0009", "\u000a", "\u000b", "\u000c", "\u000d", "\u0020", "\u0085", "\u00a0", "\u1680", "\u2000",
	"\u2001", "\u2002", "\u2003", "\u2004", "\u2005", "\u2006", "\u2007", "\u2008", "\u2009", "\u200a",
	"\u2028", "\u2029", "\u202f", "\u205f", "\u3000",
}

_edge_format_chars := {
	"\u00ad", "\u0600", "\u0601", "\u0602", "\u0603", "\u0604", "\u0605", "\u061c", "\u06dd", "\u070f",
	"\u0890", "\u0891", "\u08e2", "\u180e", "\u200b", "\u200c", "\u200d", "\u200e", "\u200f", "\u202a",
	"\u202b", "\u202c", "\u202d", "\u202e", "\u2060", "\u2061", "\u2062", "\u2063", "\u2064", "\u2066",
	"\u2067", "\u2068", "\u2069", "\u206a", "\u206b", "\u206c", "\u206d", "\u206e", "\u206f", "\ufeff",
	"\ufff9", "\ufffa", "\ufffb",
}

_edge_astral_format_chars := {
	"\ud804\udcbd", "\ud804\udccd", "\ud80d\udc30", "\ud80d\udc31", "\ud80d\udc32", "\ud80d\udc33", "\ud80d\udc34", "\ud80d\udc35", "\ud80d\udc36",
	"\ud80d\udc37", "\ud80d\udc38", "\ud80d\udc39", "\ud80d\udc3a", "\ud80d\udc3b", "\ud80d\udc3c", "\ud80d\udc3d", "\ud80d\udc3e", "\ud80d\udc3f", "\ud82f\udca0",
	"\ud82f\udca1", "\ud82f\udca2", "\ud82f\udca3", "\ud834\udd73", "\ud834\udd74", "\ud834\udd75", "\ud834\udd76", "\ud834\udd77", "\ud834\udd78", "\ud834\udd79",
	"\ud834\udd7a",
}

_edge_tag_chars := {
	"\udb40\udc01", "\udb40\udc20", "\udb40\udc21", "\udb40\udc22", "\udb40\udc23", "\udb40\udc24", "\udb40\udc25", "\udb40\udc26", "\udb40\udc27", "\udb40\udc28",
	"\udb40\udc29", "\udb40\udc2a", "\udb40\udc2b", "\udb40\udc2c", "\udb40\udc2d", "\udb40\udc2e", "\udb40\udc2f", "\udb40\udc30", "\udb40\udc31", "\udb40\udc32",
	"\udb40\udc33", "\udb40\udc34", "\udb40\udc35", "\udb40\udc36", "\udb40\udc37", "\udb40\udc38", "\udb40\udc39", "\udb40\udc3a", "\udb40\udc3b", "\udb40\udc3c",
	"\udb40\udc3d", "\udb40\udc3e", "\udb40\udc3f", "\udb40\udc40", "\udb40\udc41", "\udb40\udc42", "\udb40\udc43", "\udb40\udc44", "\udb40\udc45", "\udb40\udc46",
	"\udb40\udc47", "\udb40\udc48", "\udb40\udc49", "\udb40\udc4a", "\udb40\udc4b", "\udb40\udc4c", "\udb40\udc4d", "\udb40\udc4e", "\udb40\udc4f", "\udb40\udc50",
	"\udb40\udc51", "\udb40\udc52", "\udb40\udc53", "\udb40\udc54", "\udb40\udc55", "\udb40\udc56", "\udb40\udc57", "\udb40\udc58", "\udb40\udc59", "\udb40\udc5a",
	"\udb40\udc5b", "\udb40\udc5c", "\udb40\udc5d", "\udb40\udc5e", "\udb40\udc5f", "\udb40\udc60", "\udb40\udc61", "\udb40\udc62", "\udb40\udc63", "\udb40\udc64",
	"\udb40\udc65", "\udb40\udc66", "\udb40\udc67", "\udb40\udc68", "\udb40\udc69", "\udb40\udc6a", "\udb40\udc6b", "\udb40\udc6c", "\udb40\udc6d", "\udb40\udc6e",
	"\udb40\udc6f", "\udb40\udc70", "\udb40\udc71", "\udb40\udc72", "\udb40\udc73", "\udb40\udc74", "\udb40\udc75", "\udb40\udc76", "\udb40\udc77", "\udb40\udc78",
	"\udb40\udc79", "\udb40\udc7a", "\udb40\udc7b", "\udb40\udc7c", "\udb40\udc7d", "\udb40\udc7e", "\udb40\udc7f",
}

_require_problems(req) := {["require", "neither every nor some"] | is_object(req); not _require_of(req) in _require_modes}

_path_problems(req, f) := {[f, "number out of range"] | is_array(_req_field(req, f, null)); _out_of_range(req[f])}

_field_problem_inputs(req) := [{"name": _field_key_name(k), "value": sort({p[1] | some p in problems; _field_sort_key(p[0]) == k}), "locations": []} | some k in sort({_field_sort_key(p[0]) | some p in problems; p[0] != "require"})] if {
	problems := _req_problems(req)
}

_field_sort_key(f) := [1, _field_name(f)] if is_string(f)

_field_sort_key(f) := [2, _field_name(f)] if is_array(f)

_field_sort_key(f) := [0, f] if {
	not is_string(f)
	not is_array(f)
}

_field_key_name([1, name]) := name

_field_key_name([2, name]) := name

_field_key_name([0, f]) := _field_name(f)

_field_name(f) := _field_path_name([f]) if is_string(f)

_field_name(f) := _field_path_name(f) if {
	is_array(f)
	is_string(f[count(f) - 1])
}

_field_name(f) := concat(".", [_field_path_name(array.slice(f, 0, count(f) - 1)), _invalid_key_name(f[count(f) - 1])]) if {
	is_array(f)
	not is_string(f[count(f) - 1])
}

_field_name(f) := _invalid_key_name(f) if {
	not is_string(f)
	not is_array(f)
}

_invalid_key_name(k) := concat("", ["<invalid key ", _literal_text(k), ">"])

_has_problems(req, f) if {
	some p in _req_problems(req)
	p[0] == f
}

_required_fields := {
	"range": {"path", "min", "max"},
	"outside_range": {"path", "min", "max"},
	"includes_some": {"path"},
	"not_includes_all": {"path"},
	"lacks_type": {"path", "type"},
	"not_non_empty_string": {"path"},
	"excludes": {"path"},
	"includes": {"path"},
	"in": {"path", "values"},
	"equals": {"path", "value"},
	"present": {"path"},
	"missing": {"path"},
	"non_empty_string": {"path"},
	"empty_string_or_list": {"path"},
	"not_in": {"path", "values"},
	"has_type": {"path", "type"},
	"all_of": {"checks", "assertions"},
	"sentence_any_of": {"checks", "assertions", "option_of"},
	"every": {"path", "check", "whose", "if_any"},
	"for": {"items", "checks", "assertions"},
	"some": {"path", "check", "whose", "if_any"},
	"not_empty_string_or_list": {"path"},
	"matches_any": {"path", "patterns"},
	"not_matches_any": {"path", "patterns"},
	"compare": {"left", "right", "cmp"},
	"compare_time": {"left", "right", "cmp"},
	"all": {"path", "check"},
	"any": {"path", "check"},
	"any_of": {"options"},
}

_flaw(check, names) := "unusable" if {
	_param_broken(check, names)
} else := "unusable" if {
	_unreadable_input
} else := ""

_unreadable_input if data.ergo_unreadable != []

_check_problems(check, names, here) := {[node[1], msg] |
	some node in _static_nodes(check, names)
	some msg in _node_problems(node[0], node[2], node[3], here)
}

_static_nodes(check, names) := _walk_nodes([[check, [], [], names]])

_walk_nodes(l0) := nodes if {
	l1 := _descend(l0)
	l2 := _descend(l1)
	l3 := _descend(l2)
	l4 := _descend(l3)
	l5 := _descend(l4)
	nodes := array.concat(array.concat(array.concat(l0, l1), array.concat(l2, l3)), array.concat(l4, l5))
}

_descend(level) := [[child[0], array.concat(node[1], child[1]), array.concat(node[2], [child[2]]), child[3]] |
	some node in level
	some child in _children(node[0], node[3])
]

_children(node, names) := array.concat(_where_children(node, names), _assertion_children(node, names))

default _assertion_children(_, _) := []

_assertion_children(node, names) := [[c, ["checks", i], "assertion", names] | some i, c in node.checks] if {
	node.op in _group_ops
	is_array(node.checks)
}

_assertion_children(node, names) := array.concat([[node.check, ["check"], "assertion", names]], [[c, ["whose", i], "assertion", names] | some i, c in node.whose]) if {
	_walks(node)
	is_object(node.check)
	is_array(node.whose)
}

_assertion_check_children(node, names) := [[c, ["checks", i], "assertion", (names | _for_item_names(node.items, count(node.items)))] | some i, c in node.checks]

_assertion_whose_children(node, names) := [[c, ["items", i, "whose", j], "assertion", (names | _for_item_names(node.items, i))] | some i, item in node.items; some j, c in item.whose]

_assertion_children(node, names) := array.concat(_assertion_check_children(node, names), _assertion_whose_children(node, names)) if {
	node.op == "for"
	is_array(node.checks)
	is_array(node.items)
}

_for_item_names(items, n) := {item.as | some item in array.slice(items, 0, n); _valid_name(object.get(item, "as", null))}

_walks(check) if check.op in _walk_ops

_node_problems(node, _, _, _) := {"invalid check"} if not is_object(node)

_node_problems(node, kinds, names, here) := (_field_problems(node, here) | _name_problems(node, names)) | _derived_placement_problem(node, kinds, here) if {
	is_object(node)
	not _s_unread(node, here)
}

_node_problems(node, _, _, here) := {p | some p in node["$sentence"]} | _wording_problem(node) if _s_unread(node, here)

_field_problems(node, here) := _field_shape_problems(node, here) | _field_value_problems(node, here)

_field_shape_problems(node, here) := union({_side_problem(node, here), _within_problem(node), _wording_problem(node), _unknown_fields_problem(node, here), _compare_max_problem(node), _missing_fields_problem(node), _range_bounds_problem(node), _range_order_problem(node)})

_field_value_problems(node, here) := union({_values_problem(node), _value_or_values_problem(node), _patterns_problem(node), _nested_wrapper_problem(node), _cmp_problem(node, here), _out_of_range_problem(node), _refs_problem(node), _json_problem(node)})

_json_problem(node) := _json_problems(object.remove(_own_fields(node), ["meta"]))

_missing_fields_problem(node) := {concat("", ["missing ", f]) |
	is_string(node.op)
	some f in object.get(_required_fields, node.op, set())
	not f in object.keys(node)
}

_value_or_values_problem(node) := {"missing value or values" |
	node.op in _contain_ops
	count(_value_keys & object.keys(node)) == 0
} | {"both value and values" |
	node.op in _contain_ops
	count(_value_keys & object.keys(node)) == 2
}

_unknown_fields_problem(node, here) := {concat("", ["unknown field ", _text(f)]) |
	node.op in object.keys(_op_fields)
	some f in object.keys(node)
	not f in _op_fields[node.op]
	not f in {"op", "description", "meta", "expression", "inputs"}
	not _sentence_max(f, node, here)
}

_sentence_max("max", node, here) if {
	node.op == "compare"
	_s_read(node, here)
}

_compare_max_problem(node) := ({"invalid max" |
	node.op == "compare"
	"max" in object.keys(node)
	not is_number(node.max)
} | {"max needs cmp gte" |
	node.op == "compare"
	"max" in object.keys(node)
	not object.get(node, "cmp", null) in {"gte", "outside"}
}) | {"max can't go with within" |
	node.op == "compare"
	"max" in object.keys(node)
	"within" in object.keys(node)
}

_wording_problem(node) := (({"invalid description" |
	"description" in object.keys(node)
	not _has_type("description", node.description)
} | {"invalid meta" |
	"meta" in object.keys(node)
	not _has_type("meta", node.meta)
}) | {concat("", ["meta ", p]) |
	"meta" in object.keys(node)
	is_object(node.meta)
	some p in (_meta_problems(node.meta) - {"number out of range", _too_long_problem})
}) | {_too_long_problem |
	"meta" in object.keys(node)
	is_object(node.meta)
	_too_long_problem in _meta_problems(node.meta)
}

_op_fields := object.union(_required_fields, {
	"compare": {"left", "right", "cmp", "within", "ignoring"},
	"in": {"path", "values", "ignoring"},
	"not_in": {"path", "values", "ignoring"},
	"excludes": {"path", "value", "values"},
	"includes": {"path", "value", "values"},
	"includes_some": {"path", "values"},
	"not_includes_all": {"path", "values"},
	"all": {"path", "check", "each", "as"},
	"any": {"path", "check", "each", "as"},
	"every": {"path", "check", "whose", "if_any", "distinct", "member", "field"},
	"some": {"path", "check", "whose", "if_any", "distinct", "member", "field"},
})

_range_bounds_problem(node) := {concat("", ["invalid ", f]) |
	node.op == "range"
	some f in ["min", "max"]
	f in object.keys(node)
	v := _written(node[f])
	not is_number(v)
}

_range_order_problem(node) := {"min above max" |
	node.op == "range"
	lo := _written(node.min)
	hi := _written(node.max)
	is_number(lo)
	is_number(hi)
	lo > hi
}

_values_problem(node) := ({"invalid values" |
	node.op in _list_values_ops
	"values" in object.keys(node)
	not _value_list(_written(node.values))
	not is_set(_written(node.values))
	not _is_ref(node.values)
} | {"values of mixed types" |
	node.op in _list_values_ops
	vals := _written(node.values)
	_value_list(vals)
	_mixed_types([_written(w) | some w in vals; not _is_ref(w)])
}) | {"empty values" |
	node.op in _contain_ops
	_value_list(_written(node.values))
	count(_written(node.values)) == 0
}

_patterns_problem(node) := {"invalid patterns" |
	node.op in _pattern_ops
	"patterns" in object.keys(node)
	not _is_ref(node.patterns)
	not is_set(_written(node.patterns))
	not _written_patterns(_written(node.patterns))
}

_written_patterns(v) if {
	_value_list(v)
	every p in v {
		_written_pattern(p)
	}
}

_written_pattern(p) if _valid_pattern(_written(p))

_nested_wrapper_problem(node) := {concat("", [_wrapper(x), " inside ", f]) |
	node.op in _leaf_ops
	some f in _check_argument_keys
	f in object.keys(node)
	walk(node[f], [p, x])
	_wrapper(x)
	p != []
	not _under_literal(node[f], p)
} | {concat("", [kind, " inside where"]) |
	some f in ["path", "left", "right", "each", "inputs"]
	some path in _own_paths(node, f)
	some kind in _wrapped_in_where(path)
}

_wrapped_in_where(path) := {_wrapper(x) |
	is_array(path)
	some seg in path
	is_object(seg)
	is_object(object.get(seg, "where", null))
	some w in seg.where
	walk(w, [p, x])
	p != []
	_wrapper(x)
	not _under_literal(w, p)
}

_wrapper(x) := "ref" if _is_ref(x)

_cmp_problem(node, here) := {"invalid cmp" |
	_two_sided(node)
	"cmp" in object.keys(node)
	not node.cmp in {"eq", "ne", "gt", "gte", "lt", "lte"}
	not _sentence_cmp(node, here)
}

_sentence_cmp(node, here) if {
	node.op == "compare"
	node.cmp in ((_text_cmps | _list_cmps) | {"outside"})
	_s_read(node, here)
}

_out_of_range_problem(node) := {"number out of range" | _out_of_range(_own_fields(node))}

_refs_problem(node) := {"invalid ref" |
	some r in _check_refs(_own_fields(node))
	not _known_ref(r)
}

_known_ref(r) if {
	is_array(r)
	r[0] in _input_and_params_walk_roots
	every seg in array.slice(r, 1, count(r)) {
		_is_key(seg)
	}
}

_valid_patterns(v) if {
	_value_list(v)
	every p in v {
		_valid_pattern(p)
	}
}

_own_fields(node) := object.remove(node, ["check", "options"])

_own_paths(node, f) := [node[f]] if {
	f != "inputs"
	f in object.keys(node)
	not _side_field(node, f)
	is_array(node[f])
}

_own_paths(node, f) := _side_paths(node[f]) if _side_field(node, f)

_side_field(node, f) if {
	node.op == "compare"
	f in _compare_sides
	f in object.keys(node)
}

_own_paths(node, "inputs") := [p | some spec in node.inputs; some p in _input_paths(spec)] if is_array(node.inputs)

default _own_paths(_, _) := []

_input_paths(spec) := [spec] if not is_object(spec)

_name_problems(node, names) := _unknown_name_problem(node, names)

_unknown_name_problem(node, names) := {concat("", ["unknown alias ", p[0]]) |
	some f in ["path", "left", "right", "each", "inputs"]
	some p in _own_paths(node, f)
	_named(p)
	not _name_known(p[0], names)
}

_name_known(start, _) if start in _input_and_params_walk_roots

_name_known(start, _) if start == _root_marker

_name_known(start, names) if {
	_part_start([start])
	_part_of([start]).of == null
	_part_of([start]).alias in names
}

_name_known(start, names) if {
	_part_start([start])
	_part_of([start]).of != null
	_part_of([start]).of in names
}

_name_known(start, names) if {
	not start in _input_and_params_walk_roots
	substring(start, 1, -1) in names
}

default _param_broken(_, _) := false

_param_broken(check, names) if {
	some node in _static_nodes(check, names)
	_node_param_broken(node[0])
}

_node_param_broken(node) if {
	node.op in _membership_ops
	_is_ref(node.values)
	v := _arg(node.values)
	not _value_list(v)
}

_node_param_broken(node) if {
	node.op in _list_values_ops
	not node.ignoring
	vals := _wants(node.values)
	_value_list(vals)
	_mixed_types(vals)
}

_node_param_broken(node) if {
	node.op in _contain_ops
	_is_ref(node.values)
	v := _arg(node.values)
	not _wanted(v)
}

_node_param_broken(node) if {
	node.op in _pattern_ops
	_is_ref(node.patterns)
	v := _arg(node.patterns)
	not _valid_patterns(v)
}

_valid_pattern(p) if {
	is_string(p)
	regex.is_valid(p)
}

default _op_passed(_, _) := false

_op_passed(check, subj) if {
	_leaf_passed(check, subj)
}

_op_passed(check, subj) if {
	_derived_sides(check) != []
	l := _side_value(subj, check.left)
	r := _side_value(subj, check.right)
	_compared(check, l, r, subj)
}

_raw_subject(name) := def if {
	is_object(data.ergo_subjects)
	def := object.get(data.ergo_subjects, name, null)
	is_object(def)
}

_of_graph := {name: _of_edges(def, data.ergo_subjects) | some name, def in data.ergo_subjects} if is_object(data.ergo_subjects)

_of_edges(def, subjects) := [def.of] if {
	is_object(def)
	_has_type("of", object.get(def, "of", null))
	def.of in object.keys(subjects)
} else := []

default _is_root(_) := false

_is_root(name) if {
	def := _raw_subject(name)
	not "of" in object.keys(def)
}

_filters_of(name) := object.get(_raw_subject(name), "applies_to", {})

_built_on_count(name) := count(graph.reachable(_of_graph, [name]))

_resolved_subjects := {name: _resolution(name) | some name, _ in data.ergo_subjects} if is_object(data.ergo_subjects)

default _resolved_subjects := {}

_resolution(name) := object.union({"members": members, "problems": problems}, resolved) if {
	members := {m | some m in graph.reachable(_of_graph, [name])}
	resolved := _resolved_def(members)
	problems := _member_problems(members)
}

_resolved_def(members) := {"def": def, "filter_owners": owners} if {
	some r in members
	_is_root(r)
	root := _raw_subject(r)
	owners := {n: _filter_owner_in(members, n) | some m in members; some n, _ in _object_or_empty(_filters_of(m))}
	def := object.union(
		{f: root[f] | some f in _subject_field_keys; f in object.keys(root)},
		{"applies_to": _merged_filters(members, owners)},
	)
} else := {}

_merged_filters(members, owners) := {n: _filters_of(owner)[n] | some n, owner in owners} if {
	every m in members {
		is_object(_filters_of(m))
	}
}

_filter_owner_in(members, n) := owners[count(owners) - 1][1] if {
	owners := sort([[_built_on_count(m), m] |
		some m in members
		n in object.keys(_object_or_empty(_filters_of(m)))
	])
	count(owners) > 0
}

_resolution_of(req) := data.ergo_resolved[req.subject] if _names_a_subject(req)

_subject_def(req) := _resolution_of(req).def

default _resolves(_) := false

_resolves(req) if _subject_def(req)

default _names_a_subject(_) := false

_names_a_subject(req) if {
	is_object(req)
	_has_type("subject", object.get(req, "subject", null))
}

_subject_field(req, f, d) := object.get(_subject_def(req), f, d)

_applies_to_of(req) := _object_or_empty(_subject_field(req, "applies_to", {})) if _resolves(req)

_applies_to_of(req) := {} if not _resolves(req)

_from_of(req) := _subject_field(req, "from", []) if _resolves(req)

_from_of(req) := null if not _resolves(req)

_id_of(req) := _subject_field(req, "identified_by", []) if _resolves(req)

_id_of(req) := [] if not _resolves(req)

_subject_type_of(req) := _req_field(req, "subject", "subject")

_min_subjects_of(req) := _req_field(req, "min_subjects", 1)

_require_of(req) := _req_field(req, "require", "every")

_wrong_typed_fields(req) := _wrong_typed(req, _wrong_type_problems)

_wrong_typed(x, problems) := [f |
	is_object(x)
	some f in sort(object.keys(problems))
	f in object.keys(x)
	not _has_type(f, x[f])
]

default _check_passed(_, _, _) := false

_check_passed(check, subj, "") if _op_passed(check, subj)

_read_paths(check) := [side | some side in [check.left, check.right]; is_array(side)] if _two_sided(check)

_read_paths(check) := [check.path] if {
	not _two_sided(check)
	check.path
}

_read_state(subj, path) := _plain_read_state(subj, path, object.get(subj, _plain_keys(path), _absent)) if {
	is_object(subj)
	_plain_path(path)
} else := _any_read_state(subj, path)

_side_state(subj, side) := s if {
	s := _unread_ref_state(side)
} else := _read_state(subj, side)

_unread_ref_state(path) := _worst_of({_ref_state(x.ref) | some x in path; _is_ref(x)} & _no_value_states) if {
	some x in path
	_is_ref(x)
}

_plain_read_state(subj, path, v) := "value" if {
	v != _absent
	v != null
}

else := "null" if v == null

else := "null" if {
	count(path) > 1
	keys := _plain_keys(path)
	some j, _ in keys
	j > 0
	object.get(subj, array.slice(keys, 0, j), _absent) == null
}

else := "unusable" if _blocked(subj, path)

else := "absent"

default _path_read_state(_, _) := "absent"

_path_read_state(subj, path) := "not_an_object" if _starts_at_non_object(subj, path)

_starts_at_non_object(subj, path) if {
	start := _start_of(subj, path)
	not is_object(start)
	not _reads_itself(path)
	not _position_first(path)
	not _params_not_given(path)
	not _field_unusable_after_read(subj, path)
}

_field_unusable_after_read(subj, path) if {
	is_object(subj)
	some i, seg in path
	_field_step(seg)
	_read_before_field(_resolved(subj, array.slice(path, 0, i)))
	not is_string(object.get(_fb(subj, seg), _fk(seg), null))
}

_reads_itself(path) if _keys_of(path) == []

_reads_subject(path) if path == []

_reads_subject(path) if {
	_subject_part(path)
	_part_of(path).n == 0
	array.slice(path, 1, count(path)) == []
}

_reads_subject(path) if {
	_subject_part(path)
	_part_of(path).n == 0
	_index_step(path[1])
}

_position_first(path) if _index_step(_keys_of(path)[0])

_position_first(path) if {
	not _builtin(path)
	_has_field_step(path)
	_index_step(_step_key(_path_steps(path)[0]))
}

_any_read_state(subj, path) := s if {
	s := _name_step_state(path)
} else := s if {
	s := _path_read_state(subj, path)
	s != "absent"
} else := _null_or_absent(subj, path)

_null_or_absent(subj, path) := "null" if {
	_null_stops(subj, path)
	not _starts_at_non_object(subj, path)
} else := "null" if {
	some step in path
	is_number(step)
	_position_first(path)
	not path[0] in _params_starts
	_start_of(subj, path) == null
	not _ref_step_flawed(path)
} else := "absent"

_null_stops(subj, path) if {
	j := _null_stop_at(subj, path)
	_field_step_key(subj, path[j])
	not _ref_step_flawed(path)
}

_null_stop_at(subj, path) := min({i | some i, _ in path; i > k; _resolved(subj, array.slice(path, 0, i)) == null}) if k := _first_key_at(path)

_ref_step_flawed(path) if {
	some seg in path
	_ref_step_flaw(seg)
}

_path_read_state(subj, path) := _field_step_state(subj, path)

_field_step_state(subj, path) := "not_an_object" if {
	_has_field_step(path)
	not is_object(_fb(subj, path[_first_field_step(path)]))
} else := s if {
	prefix := array.slice(path, 0, _first_field_step(path))
	not _read_before_field(_resolved(subj, prefix))
	not _starts_at_non_object(subj, path)
	s := _state_before_field(subj, prefix)
} else := "null" if {
	some i, seg in path
	_field_step(seg)
	_read_before_field(_resolved(subj, array.slice(path, 0, i)))
	_fb(subj, seg)[_fk(seg)] == null
} else := "unusable" if {
	some i, seg in path
	_field_step(seg)
	_read_before_field(_resolved(subj, array.slice(path, 0, i)))
	v := _fb(subj, seg)[_fk(seg)]
	not is_string(v)
}

_first_field_step(path) := min({i | some i, seg in path; _field_step(seg)})

_state_before_field(subj, prefix) := "unusable" if {
	start := _start_of(subj, prefix)
	is_object(start)
	_blocked(start, _keys_in(subj, prefix))
}

else := "unusable" if {
	not _builtin(prefix)
	_position_first(prefix)
	start := _start_of(subj, prefix)
	is_array(start)
	_blocked(start, _keys_in(subj, prefix))
}

else := "absent"

_read_before_field(v) if v != _absent

_walk_list_state(subj, path) := _worst_of({_walk_read_state(subj, path)} | {f.cause | some f in fs}) if {
	fs := _key_list_flaws(subj, path, false)
	fs != []
} else := _walk_read_state(subj, path)

_tally_list_state(subj, path) := _worst_of({_walk_read_state(subj, path)} | bases) if {
	bases := _key_base_causes(subj, path, "tally")
	bases != set()
} else := _walk_read_state(subj, path)

_walk_read_state(subj, path) := _worst_of(flaws) if {
	flaws := {f | some seg in path; f := _ref_step_flaw(seg)}
	flaws != set()
} else := _key_state(object.get(_fb(subj, path[i]), _fk(path[i]), _absent)) if {
	i := _bad_field_at(subj, path)
	is_object(_fb(subj, path[i]))
	_walks_before_field(subj, array.slice(path, 0, i))
} else := "null" if {
	i := _bad_field_at(subj, path)
	is_object(_fb(subj, path[i]))
	_null_before_field(subj, array.slice(path, 0, i))
} else := _read_state(subj, path)

_ref_step_flaw(seg) := "unusable" if {
	_is_ref(seg)
	_ref_state(seg.ref) == "value"
	not is_string(_ref_read(seg.ref))
} else := s if {
	_is_ref(seg)
	s := _ref_state(seg.ref)
	s != "value"
}

_bad_field_at(subj, path) := min({j | some j, seg in path; _field_step(seg); not is_string(object.get(_fb(subj, seg), _fk(seg), null))})

_null_prefix_fails(item, subj) := array.concat(w.fails, _walk_stop(w)) if {
	is_object(subj)
	prefix := array.slice(item.path, 0, _bad_field_at(subj, item.path))
	_null_before_field(subj, prefix)
	p := object.union(item, {"path": prefix})
	w := _walk(_walk_start(p, subj), _walk_keys(p, subj), false)
} else := []

_for_null_fails(item, subj, names) := fails if {
	fails := _null_prefix_fails(item, subj) with input as {"ergo/names": names}
}

_null_before_field(subj, prefix) if {
	some j, _ in prefix
	j > _first_key_at(prefix)
	_resolved(subj, array.slice(prefix, 0, j)) == null
}

_first_key_at(path) := 1 if _named(path)

else := 0

_walks_before_field(subj, prefix) if {
	some i, seg in prefix
	is_string(seg)
	is_array(_resolved(subj, array.slice(prefix, 0, i)))
}

_key_state(v) := "absent" if v == _absent

else := "null" if v == null

else := "unusable"

_name_step_state(path) := "null" if {
	_has_name_step(path)
	some step in path
	_name_step(step)
	input["ergo/names"][step.named_by] == null
} else := "unusable" if {
	_has_name_step(path)
	some step in path
	_name_step(step)
	not is_string(input["ergo/names"][step.named_by])
}

_path_read_state(subj, path) := "null" if {
	_resolved(subj, path) == null
	not _params_null(path)
}

_path_read_state(subj, path) := "unusable" if {
	start := _start_of(subj, path)
	is_object(start)
	_blocked(start, _keys_in(subj, path))
}

_path_read_state(subj, path) := "unusable" if {
	not _builtin(path)
	_position_first(path)
	start := _start_of(subj, path)
	is_array(start)
	_blocked(start, _keys_in(subj, path))
}

_path_read_state(_, path) := "unusable" if {
	path[0] == "$$input"
	_position_first(path)
	is_array(data.ergo_document)
	_blocked(data.ergo_document, _keys_of(path))
}

_path_read_state(subj, path) := "unusable" if {
	_position_first(path)
	start := _start_of(subj, path)
	start != null
	not is_array(start)
	not is_object(start)
}

_path_read_state(subj, path) := "value" if {
	v := _resolved(subj, path)
	v != _absent
	v != null
}

_is_collection(v) if is_array(v)

_is_collection(v) if is_object(v)

_cause_precedence := ["not_an_object", "ambiguous", "unusable", "absent", "null"]

_worst_read(subj, check) := _read_cause(subj, check, refs, {_used_ref_state(check, r) | some r in refs}) if refs := _check_refs(check)

_read_cause(subj, check, _, states) := _worst_of(states | _clear_path_states(subj, check)) if {
	some state in states
	state != "value"
}

_clear_path_states(subj, check) := set() if {
	_list_cmp(check)
	_reads_unreadable_ref(check, check.right)
} else := _list_flaw(check, subj) - {"value"} if {
	_list_cmp(check)
	_list_flawed(check, subj)
} else := _list_flaw(check, subj) if {
	check.op in _membership_ops
	check.ignoring
	_list_flawed(check, subj)
} else := {s |
	_two_sided(check)
	some p in _read_paths(check)
	not _reads_unreadable_ref(check, p)
	s := _state_at(check, subj, p)
	s != "value"
} | _key_base_states(subj, check)

_key_base_states(subj, check) := {s |
	some p in _read_paths(check)
	_reads_unreadable_ref(check, p)
	some s in _key_base_causes(subj, p, "object")
}

_reads_unreadable_ref(check, p) if {
	walk(p, [_, x])
	_is_ref(x)
	_used_ref_state(check, x.ref) != "value"
}

_read_cause(_, _, refs, states) := "value" if {
	states - {"value"} == set()
	some r in refs
	_ref_failed_walk(r)
}

_read_cause(subj, check, refs, states) := _worst_or_value(_check_states(check, subj)) if {
	states - {"value"} == set()
	not _any_failed_walk(refs)
}

_any_failed_walk(refs) if {
	some r in refs
	_ref_failed_walk(r)
}

_worst_or_value(states) := c if {
	c := _worst_of(states)
} else := "value"

_check_states(check, subj) := _answered(check, subj, {_state_at(check, subj, p) | some p in _read_paths(check)}) | _unusable_states(check, subj) if {
	not _list_flawed(check, subj)
}

_check_states(check, subj) := _list_flaw(check, subj) if {
	_list_flawed(check, subj)
}

_group_cause(causes) := "value" if {
	"missing" in causes
} else := _worst_or_value(causes)

_leaf_cause(leaf, x) := "satisfied" if {
	_leaf_passed(leaf, x)
} else := "missing" if {
	_asks_presence(leaf, x)
	_read_state(x, leaf.path) in _no_value_states
} else := _worst_or_value(_list_flaw(leaf, x)) if {
	_list_flawed(leaf, x)
} else := _worst_or_value({_state_at(leaf, x, p) | some p in _leaf_paths(leaf)} | _unusable_states(leaf, x))

_answered(check, x, states) := {_presence_state(s) | some s in states} if _asks_presence(check, x)

_answered(check, x, states) := states if not _asks_presence(check, x)

default _asks_presence(_, _) := false

_asks_presence(check, x) if {
	check.op == "present"
	_keys_in(x, check.path)
	_ := _start_of(x, check.path)
	not _params_not_given(check.path)
}

_params_not_given(path) if {
	path[0] in _params_starts
	not is_object(data.ergo_params)
}

_presence_state(s) := "missing" if s in _no_value_states

_presence_state(s) := s if not s in _no_value_states

default _unreadable_ref(_) := false

_unreadable_ref(check) if {
	some r in _check_refs(check)
	_used_ref_state(check, r) != "value"
}

_worst_of(states) := _cause_precedence[i] if {
	i := min([j |
		some j, c in _cause_precedence
		c in states
	])
}

_stopped_list_outcome(items, fails) := _worst_of(states) if {
	items == []
	every f in fails {
		f.cause != "value"
	}
	states := {f.cause | some f in fails; f.cause in _failed_read_states}
	states != set()
}

_row_cause(_, _, flaw) := flaw if flaw != ""

_row_cause(check, subj, "") := c if {
	_derived_once(check)
	c := _derived_eval(check, subj).cause
} else := _readable_cause(check, subj)

_readable_cause(check, subj) := "satisfied" if _op_passed(check, subj)

else := _worst_read(subj, check)

_check_refs(check) := {x.ref |
	walk(check, [p, x])
	_is_ref(x)
	not _under_literal(check, p)
}

_listed_refs(check) := _check_refs(check) | {piece |
	walk(check, [p, x])
	_side_form(x) == "join"
	not _under_literal(check, p)
	some piece in x.join
	_whole_ref(piece)
} if _applies_wrap(check)

else := _read_refs(_read_part(check))

_read_part(check) := object.remove(check, _check_note_fields) if is_object(check)

else := check

_read_refs(check) := _check_refs(check) | {r |
	walk(check, [p, x])
	not _under_literal(check, p)
	some r in _refs_at(check, p, x)
}

_refs_at(check, p, x) := {_listed_ref(check, p, x)} if _whole_ref(x)

else := {_named_prefix(x)} if _named_ref(x)

else := set()

_named_ref(x) if {
	is_array(x)
	count(x) > 1
	x[0] in _reserved_ref_roots
	i := _first_name_step(x)
	every s in array.slice(x, 1, i) {
		_is_key(s)
	}
}

_first_name_step(x) := min({j |
	some j, s in x
	j > 0
	not _is_key(s)
})

_named_prefix(x) := array.slice(x, 0, _first_name_step(x))

_listed_ref(check, p, x) := _s_walked(x) if _walked_at(check, p)

else := x

_walked_at(_, p) if p[count(p) - 1] in _tally_forms

_walked_at(check, p) if {
	p[count(p) - 1] == "path"
	_walk_holder(object.get(check, array.slice(p, 0, count(p) - 1), null))
}

_walk_holder(x) if x.op in _walk_ops

_walk_holder(x) if {
	is_object(x)
	"q" in object.keys(x)
}

_applies_wrap(check) if {
	is_object(check)
	object.keys(check) == {"$applies"}
}

_whole_ref(x) if {
	is_array(x)
	count(x) > 0
	x[0] in _reserved_ref_roots
	every s in array.slice(x, 1, count(x)) {
		_is_key(s)
	}
}

_step_refs(check) := {x.ref |
	walk(check, [p, x])
	_is_ref(x)
	not _under_literal(check, p)
	count(p) >= 2
	is_number(p[count(p) - 1])
}

_used_ref_state(check, r) := "not_an_object" if {
	_key_of_list_input_path(check, r)
} else := "unusable" if {
	_wrong_step(check, r)
} else := "not_an_object" if {
	_one_input_ref(check, r)
	is_array(data.ergo_document)
} else := "not_an_object" if {
	_input_key_ref(r)
	r in _step_refs(check)
	_plain_check(check)
} else := "unusable" if {
	_text_walked_ref(check, r)
	_text_ref_state(r) == "unusable"
} else := _ref_state(r)

_text_walked_ref(check, r) if {
	check.ignoring
	check.op in _membership_ops
	check.values == {"ref": r}
	_ref_walks(r)
}

_text_walked_ref(check, r) if {
	check.ignoring
	check.op == "compare"
	check.cmp in _membership_ops
	p := _rpath(check.right)
	_part_start(p)
	_part_start(r)
	object.remove(_part_of(p), ["old"]) == object.remove(_part_of(r), ["old"])
	array.slice(p, 1, count(p)) == array.slice(r, 1, count(r))
}

_text_ref_state(r) := _text_walk_state(null, r) if {
	_ref_walks(r)
} else := _list_text_state(_ref_read(r)) if {
	not _ref_walks(r)
	_ref_state(r) == "value"
}

_text_walk_state(x, p) := _worst_of(states) if {
	states := _text_walk_states(x, p)
	count(states) > 0
}

_text_walk_states(x, p) := {w.state | w.failed} | {"unusable" | _text_items_state(w.value) == "unusable"} if w := _rwalk(x, p)

_list_text_state(r) := "unusable" if not is_array(r)

else := _text_items_state(r)

_text_items_state(r) := "unusable" if {
	some v in r
	v != null
	not is_string(v)
} else := "null" if {
	some v in r
	v == null
}

_key_of_list_input_path(check, r) if {
	is_array(data.ergo_document)
	_key_of_input_path(check, r)
}

_key_of_input_path(check, r) if {
	walk(check, [q, p])
	is_array(p)
	count(p) > 1
	p[0] == "$$input"
	not _index_step(p[1])
	{"ref": r} in p
	not _under_literal(check, q)
	_plain_check(check)
}

_plain_check(check) if {
	is_object(check)
	check["$plain"] == true
}

_input_one_root(c, p) if _one_input_ref(c, p)

_input_one_root(_, p) if {
	is_array(p)
	count(p) > 1
	p[0] == "$$input"
	not _index_step(p[1])
}

_one_input_ref(check, r) if {
	check.op in _single_contain_ops
	_is_ref(object.get(check, "value", null))
	check.value.ref == r
	r[0] == "$$input"
	is_string(r[1])
}

_wrong_step(check, r) if {
	r in _step_refs(check)
	_ref_state(r) == "value"
	not is_string(_ref_read(r))
}

_under_literal(check, p) if {
	some i, seg in p
	seg == "literal"
	walk(check, [q, w])
	q == array.slice(p, 0, i)
	_is_literal(w)
}

default _ref_state(_) := "absent"

_ref_state(r) := _ref_state_read(r) if not _params_null(r)

_input_key_ref(r) if {
	r[0] == "$$input"
	is_array(data.ergo_document)
	count(r) > 1
	is_string(r[1])
}

_reads_input_key(check) if {
	some r in _check_refs(check)
	_input_key_ref(r)
}

_params_null(r) if {
	r[0] in _params_starts
	data.ergo_params == null
}

_ref_state_read(r) := "null" if _ref_read(r) == null

_ref_state_read(r) := "null" if {
	_ref_read(r) == _absent
	not _ref_walks(r)
	_ref_null_partway(r)
}

_ref_null_partway(r) if {
	some j, _ in r
	j > 1
	_ref_read(array.slice(r, 0, j)) == null
}

_ref_state_read(r) := "not_an_object" if _input_key_ref(r)

_ref_state_read(r) := "unusable" if {
	_ref_read(r) == _absent
	not _ref_walks(r)
	not _input_key_ref(r)
	_blocked(_start_of(null, r), [seg | some seg in array.slice(r, 1, count(r))])
}

_ref_state_read(r) := _ref_walk(r).state if {
	_ref_walks(r)
	_ref_walk(r).failed
}

_ref_state_read(r) := "value" if {
	v := _ref_read(r)
	v != _absent
	v != null
}

default _ref_shown(_) := null

_ref_shown(r) := v if {
	v := _ref_read(r)
	v != _absent
}

_ref_shown(r) := _ref_walk(r).value if {
	_ref_walks(r)
	_ref_walk(r).failed
}

_ref_label(r) := _ref_walk(r).name if _ref_walks(r)

_ref_label(r) := _ref_name(r) if not _ref_walks(r)

_ref_inputs(check) := _ref_read_entries(_check_refs(check))

_ref_read_entries(refs) := [_ref_entry(t) | some t in sort({[_ref_label(r), _ref_shown(r), _ref_locations(r), _ref_outcome(r)] | some r in refs})]

_ref_entry(t) := {"name": t[0], "value": t[1], "locations": t[2]} if t[3] == ""

else := {"name": t[0], "value": t[1], "locations": t[2], "ergo/outcome": t[3]}

_ref_outcome(r) := _outcome_word(_ref_state(r)) if _ref_shown(r) == null

else := ""

_input_ref_inputs(conds) := _ref_read_entries({r |
	some c in conds
	c.op in _right_ref_ops
	some r in _check_refs(object.remove(c, ["path"]))
	r[0] in {"$$input", "$$input[]"}
})

_ref_locations(r) := [_ref_at(r)] if {
	_builtin(r)
	not _ref_walks(r)
}

_ref_locations(r) := _ref_walk(r).locations if _ref_walks(r)

_ref_locations(r) := [] if not _builtin(r)

_ref_at(r) := _pointer(_start_at(r), start, [_key(seg) | some seg in array.slice(r, 1, count(r))]) if {
	start := _start_of(null, r)
}

_verdict_cause(passed) := "satisfied" if passed

_verdict_cause(passed) := "value" if not passed

_applies_cause(_, true) := "satisfied"

_applies_cause(evals, false) := _scope_cause({e.cause | some e in evals; not e.passed})

_scope_cause(causes) := "value" if {
	"missing" in causes
} else := "value" if {
	causes == {"value"}
} else := _worst_of(causes)

_filter_cause(check, subj, flaw) := "missing" if _answers_presence(check, subj, flaw)

_filter_cause(check, subj, flaw) := _row_cause(check, subj, flaw) if not _answers_presence(check, subj, flaw)

default _answers_presence(_, _, _) := false

_answers_presence(check, subj, "") if {
	check.op == "present"
	_keys_in(subj, check.path)
	_ := _start_of(subj, check.path)
	not _unreadable_ref(check)
	not _params_not_given(check.path)
	_read_state(subj, check.path) in _no_value_states
}

_key_list_flaws(subj, path, if_any) := _key_base_flaws(subj, path, _key_list_mode(if_any))

_key_list_mode(true) := "if_any"

_key_list_mode(false) := "list"

_key_base_flaws(subj, path, mode) := [{"cause": c, "prefix": at, "value": _resolved(subj, at), "kind": _key_base_kind(mode, at, prefix)} |
	i := min({j | some j, seg in path; _ref_step_flaw(seg)})
	not _ref_step_off(path)
	i > 0
	prefix := array.slice(path, 0, i)
	every seg in prefix {
		is_string(seg)
	}
	c := _key_base_cause(subj, prefix, mode)
	_key_base_kept(c, mode)
	at := _key_base_at(subj, prefix, c)
]

_key_base_causes(subj, path, mode) := {f.cause | some f in _key_base_flaws(subj, path, mode)}

_ref_step_off(path) if {
	some seg in path
	_ref_step_flaw(seg) == "not_an_object"
}

_key_base_kept(c, _) if c != "value"

_key_base_kept("value", "list")

_key_base_cause(subj, prefix, mode) := s if {
	s := _read_state(subj, prefix)
	s in _value_fault_causes
} else := "value" if {
	_resolved(subj, prefix) == []
	mode != "object"
} else := "unusable" if {
	v := _resolved(subj, prefix)
	not is_object(v)
	_key_base_needs_object(mode, v)
}

_key_base_needs_object("object", _)

_key_base_needs_object(mode, v) if {
	mode != "object"
	not is_array(v)
}

_key_base_at(subj, prefix, c) := array.slice(prefix, 0, min(cuts)) if {
	cuts := _key_base_cuts(subj, prefix, c)
	cuts != set()
} else := prefix

_key_base_cuts(subj, prefix, "null") := {k | some k in numbers.range(1, count(prefix)); _resolved(subj, array.slice(prefix, 0, k)) == null}

_key_base_cuts(subj, prefix, "unusable") := {k |
	some k in numbers.range(1, count(prefix) - 1)
	v := _resolved(subj, array.slice(prefix, 0, k))
	v != _absent
	not is_object(v)
}

_key_base_cuts(_, _, c) := set() if not c in {"null", "unusable"}

_key_base_kind("object", _, _) := "an object"

_key_base_kind(mode, at, prefix) := "an object" if {
	mode != "object"
	count(at) < count(prefix)
}

_key_base_kind(mode, at, prefix) := "a list or an object" if {
	mode != "object"
	count(at) == count(prefix)
}

_ref_read(path) := v if {
	_builtin(path)
	start := _start_of(null, path)
	is_object(start)
	v := object.get(start, [_key(seg) | some seg in array.slice(path, 1, count(path))], _absent)
	v != _absent
} else := v if {
	_builtin(path)
	start := _start_of(null, path)
	v := _read_from(start, [_key(seg) | some seg in array.slice(path, 1, count(path))])
	v != _absent
} else := w.value if {
	_ref_walks(path)
	w := _ref_walk(path)
	not w.failed
} else := _absent if {
	_builtin(path)
	start := _start_of(null, path)
	start != null
}

_unnamed_root(path) if {
	_part_start(path)
	_part_of(path).alias == ""
}

_ref_walks(path) if {
	path[0] in {"$$input[]", "$$params[]"}
	_rwalks(null, path)
}

_params_starts := {"$$params", "$$params[]"}

_ref_walk(path) := _rwalk(null, path)

_ref_walk_text(path) := _rwalk_text(null, path)

_rkeys(path) := _plain_keys(path) if _plain_path(path)

_rkeys(path) := [_key(seg) | some seg in array.slice(path, 1, count(path))] if {
	_builtin(path)
	every seg in array.slice(path, 1, count(path)) {
		not is_object(seg)
	}
}

_rkeys(path) := [_key(seg) | some seg in array.slice(path, 1, count(path))] if {
	_named_walk_path(path)
	every seg in array.slice(path, 1, count(path)) {
		not is_object(seg)
	}
}

_rstart(x, path) := x if {
	_plain_path(path)
	is_object(x)
}

_rstart(_, path) := _start_of(null, path) if _builtin(path)

_rstart(x, path) := _start_of(x, path) if _named_walk_path(path)

_rstart(x, path) := x if {
	_literal_walk_path(path)
	is_object(x)
}

_literal_walk_path(path) if {
	is_array(path)
	_is_literal(path[0])
	every seg in array.slice(path, 1, count(path)) {
		not is_object(seg)
	}
}

_rkeys(path) := array.concat([_key(path[0].literal)], [_key(seg) | some seg in array.slice(path, 1, count(path))]) if _literal_walk_path(path)

_named_walk_path(path) if {
	_named(path)
	not _builtin(path)
	not _has_field_step(path)
}

_rwalks(x, path) if {
	is_array(path)
	start := _rstart(x, path)
	is_object(start)
	keys := _rkeys(path)
	object.get(start, keys, _absent) == _absent
	some i, k in keys
	is_string(k)
	is_array(object.get(start, array.slice(keys, 0, i), _absent))
}

_rwalks(x, path) if {
	is_array(path)
	_named_walk_path(path)
	not _unnamed_root(path)
	is_array(_rstart(x, path))
	keys := _rkeys(path)
	count(keys) > 0
	is_string(keys[0])
}

_rwalks(_, path) if {
	path[0] == "$$input[]"
	is_array(data.ergo_document)
	keys := _rkeys(path)
	doc := {"start": data.ergo_document}
	object.get(doc, array.concat(["start"], keys), _absent) == _absent
	some i, k in keys
	is_string(k)
	is_array(object.get(doc, array.concat(["start"], array.slice(keys, 0, i)), _absent))
}

_rwalk_run(x, path) := _walk(_walk_start({"path": path}, x), _rkeys(path), false)

_rwalk_item_states(e) := {"unusable"} if {
	e.v in {_absent, _unusable_mark}
	not is_object(e.iv)
}

_rwalk_item_states(e) := {"absent"} if {
	e.v == _absent
	is_object(e.iv)
}

_rwalk_item_states(e) := {"null"} if e.v == null

_rwalk_item_states(e) := {"unusable"} if {
	e.v == _unusable_mark
	is_object(e.iv)
}

_rwalk(x, path) := {"state": _worst_or_value(states), "failed": count(states) > 0, "name": _walk_name(path, w.walked), "value": [_walk_value(e.v, e, w) | some e in w.items], "locations": _walk_locations(w)} if {
	w := _rwalk_run(x, path)
	states := _rwalk_states(w)
}

_rwalk_states(w) := ({f.cause | some f in w.fails} | {f.cause | some f in _walk_stop(w)}) | {s | some e in w.items; some s in _rwalk_item_states(e)}

_rwalk_text(x, path) := _m_joined(_m_fail_parts("unusable", fails, _dotted_roots([path]))) if {
	w := _rwalk_run(x, path)
	fails := array.concat(array.concat([_rwalk_broken(x, path, f) | some f in w.fails], [f | some e in w.items; some f in _rwalk_item_fails(e, _dotted_roots([path]))]), _walk_stop(w))
}

_rwalk_broken(x, path, f) := {"path": broken, "item": broken, "cause": "unusable", "value": v, "msg": _m_isnt(_m_item_name(broken, _dotted_roots([path])), v, _rwalk_wants(rest[j]))} if {
	f.cause == "unusable"
	f.value == null
	start := _walk_start({"path": path}, x)
	n := count(start.c)
	array.slice(f.path, 0, n) == start.c
	rest := array.slice(f.path, n, count(f.path))
	j := min({i |
		some i, k in rest
		v := object.get({"v": start.v}, array.concat(["v"], array.slice(rest, 0, i)), _absent)
		v != _absent
		v != null
		not _rwalk_holds(v, k)
	})
	v := object.get({"v": start.v}, array.concat(["v"], array.slice(rest, 0, j)), null)
	broken := array.slice(f.path, 0, n + j)
} else := f

_rwalk_item_fails(e, _) := [{"path": e.c, "item": e.i, "cause": state, "value": null, "msg": ""} | some state in _rwalk_item_states(e)] if {
	e.v != _unusable_mark
	is_object(e.iv)
}

_rwalk_item_fails(e, _) := [{"path": e.c, "item": e.i, "cause": "null", "value": null, "msg": ""}] if {
	e.v == null
	not is_object(e.iv)
}

_rwalk_item_fails(e, roots) := [{"path": e.i, "item": e.i, "cause": "unusable", "value": e.iv, "msg": _m_isnt(_m_item_name(e.i, roots), e.iv, "an object")}] if {
	e.v in {_absent, _unusable_mark}
	not is_object(e.iv)
}

_rwalk_item_fails(e, roots) := [{"path": broken, "item": e.i, "cause": "unusable", "value": v, "msg": _m_isnt(_m_item_name(broken, roots), v, _rwalk_wants(e.r[i]))}] if {
	e.v == _unusable_mark
	is_object(e.iv)
	i := _rwalk_break(e)
	v := object.get(e.iv, array.slice(e.r, 0, i), null)
	broken := array.concat(e.i, array.slice(e.r, 0, i))
}

_rwalk_break(e) := min({i |
	some i, k in e.r
	v := object.get(e.iv, array.slice(e.r, 0, i), _absent)
	v != _absent
	v != null
	not _rwalk_holds(v, k)
})

_rwalk_holds(v, k) if {
	is_string(k)
	is_object(v)
}

_rwalk_holds(v, k) if {
	is_number(k)
	is_array(v)
}

_rwalk_wants(k) := "an object" if is_string(k)

_rwalk_wants(k) := "a list" if is_number(k)

_walked_side(r) if {
	is_object(r)
	object.keys(r) == {"walked"}
}

_rpath(r) := r.walked if _walked_side(r)

_rpath(r) := r if is_array(r)

_rwalking(_, r) if _walked_side(r)

_rwalking(x, r) if _rwalks(x, r)

_rfailed(x, r) if {
	_rwalking(x, r)
	_rwalk(x, _rpath(r)).failed
}

_rstate(x, r) := _rwalk(x, _rpath(r)).state if _rfailed(x, r)

_rstate(x, r) := "value" if {
	_rwalking(x, r)
	not _rfailed(x, r)
}

_rstate(x, r) := _read_state(x, r) if not _rwalking(x, r)

_rvalue(x, r) := _rwalk(x, _rpath(r)).value if _rwalking(x, r)

_rvalue(x, r) := _value_at(x, r) if not _rwalking(x, r)

_rfound(x, r) := _rwalk(x, _rpath(r)).value if {
	_rwalking(x, r)
	not _rfailed(x, r)
}

_rfound(x, r) := _found(x, r) if not _rwalking(x, r)

_right_walks(check, x) if {
	check.op == "compare"
	_list_cmp(check)
	not _one_right(check)
	is_array(check.right)
	_rwalks(x, check.right)
}

_state_at(check, x, p) := _lstate(check, x) if {
	_list_cmp(check)
	p == check.right
	p != check.left
} else := _read_state(x, p)

default _one_right(_) := false

_one_right(leaf) if leaf.cmp in _single_contain_ops

_lfailed(leaf, x) if {
	not _one_right(leaf)
	_rfailed(x, leaf.right)
}

_lstate(leaf, x) := _rstate(x, leaf.right) if not _one_right(leaf)

_lstate(leaf, x) := _read_state(x, leaf.right) if _one_right(leaf)

_lvalue(leaf, x) := _rvalue(x, leaf.right) if not _one_right(leaf)

_lvalue(leaf, x) := _value_at(x, leaf.right) if _one_right(leaf)

_entry_ref_of(entry, req) := {"type": _subject_type_of(req), "id": entry.key} if "key" in object.keys(entry)

_entry_ref_of(entry, req) := _subject_ref(entry.subject, req) if {
	not "key" in object.keys(entry)
	not _scoped(req)
}

_entry_ref_of(entry, req) := r if {
	not "key" in object.keys(entry)
	_scoped(req)
	s := _scope_of(req, entry.subject)
	r := _subject_ref(entry.subject, req) with input as s
}

_subject_ref(subj, req) := {
	"type": _subject_type_of(req),
	"id": _subject_id(subj, req),
}

_subject_id(subj, req) := _value_at(subj, _id_of(req)) if {
	is_object(subj)
	is_array(_id_of(req))
	_id_of(req) != []
} else := null

_absent := {"ergo/absent": set()}

default _value_at(_, _) := null

_value_at(subj, path) := v if {
	is_object(subj)
	_plain_path(path)
	v := object.get(subj, _plain_keys(path), null)
	not is_object(v)
} else := v if {
	v := _resolved(subj, path)
	v != _absent
}

_field(subj, path) := v if {
	is_object(subj)
	_plain_path(path)
	v := object.get(subj, _plain_keys(path), _absent)
	not is_object(v)
} else := v if {
	v := _resolved(subj, path)
	v != _absent
}

_resolved(subj, path) := object.get(subj, _plain_keys(path), _absent) if {
	is_object(subj)
	_plain_path(path)
} else := _read_from(_start_of(subj, path), _keys_in(subj, path))

_plain_keys(path) := [_key(seg) | some seg in path]

_plain_path(path) if {
	is_array(path)
	not _named(path)
	every seg in path {
		not is_object(seg)
	}
}

_read_from(start, keys) := _read_at(start, keys, [i | some i, seg in keys; is_object(seg)]) if is_object(start)

_read_from(start, []) := start

_read_from(start, keys) := object.get({"start": start}, array.concat(["start"], keys), _absent) if {
	is_array(start)
	count(keys) > 0
	every seg in keys {
		not is_object(seg)
	}
}

_read_at(start, keys, []) := object.get(start, keys, _absent)

default _named(_) := false

_named(path) if {
	is_array(path)
	is_string(path[0])
	startswith(path[0], "$")
}

default _builtin(_) := false

_builtin(path) if {
	is_array(path)
	is_string(path[0])
	startswith(path[0], "$$")
	not _parent_name(path[0])
}

_start_of(subj, path) := subj if not _named(path)

else := data.ergo_document if path[0] == "$$input"

else := data.ergo_document if path[0] == "$$input[]"

else := data.ergo_params if path[0] in _params_starts

else := input["ergo/names"][substring(path[0], 1, -1)] if {
	not _builtin(path)
	not _part_start(path)
}

else := subj if {
	_subject_part(path)
	_part_of(path).old == false
}

else := input["ergo/names"]["ergo/subject"] if {
	_subject_part(path)
	_part_of(path).old == true
}

else := input["ergo/names"][_part_of(path).of] if {
	_part_start(path)
	not _subject_part(path)
}

default _part_start(_) := false

_part_start(path) if {
	is_array(path)
	is_string(path[0])
	startswith(path[0], "${\"alias\":")
	json.is_valid(substring(path[0], 1, -1))
	m := json.unmarshal(substring(path[0], 1, -1))
	is_object(m)
	object.keys(m) == {"alias", "n", "of", "old"}
}

_part_of(path) := json.unmarshal(substring(path[0], 1, -1))

default _subject_part(_) := false

_subject_part(path) if {
	_part_start(path)
	_part_of(path).of == null
}

default _old_subject_part(_) := false

_old_subject_part(path) if {
	_subject_part(path)
	_part_of(path).old == true
}

default _at_ctx := {}

_at_ctx := input["ergo/names"]["$at"] if is_object(input["ergo/names"]["$at"])

default _doc_at := ""

_doc_at := _at_ctx.doc if is_string(_at_ctx.doc)

default _subject_at := "~~"

_subject_at := _at_ctx.subject if is_string(_at_ctx.subject)

default _parent_ats := {}

_parent_ats := _at_ctx.names if is_object(_at_ctx.names)

_name_at(name) := _parent_ats[name]

_row_input(at) := {"ergo/names": {"$at": {"names": _parent_ats, "subject": at}}}

_start_at(path) := _subject_at if not _named(path)

else := "" if path[0] == "$$input"

else := "" if path[0] == "$$input[]"

else := "$params:" if path[0] in _params_starts

else := _name_at(substring(path[0], 1, -1)) if {
	not _builtin(path)
	not _part_start(path)
}

else := _subject_at if _subject_part(path)

else := _name_at(_part_of(path).of) if {
	_part_start(path)
	not _subject_part(path)
}

_escaped(k) := replace(replace(k, "~", "~0"), "/", "~1") if is_string(k)

_escaped(k) := format_int(k, 10) if is_number(k)

_escaped(k) := replace(replace(k.member, "~", "~0"), "/", "~1") if {
	is_object(k)
	is_string(k.member)
}

_probe(start, keys) := object.get(start, keys, _absent) if is_object(start)

_probe(start, keys) := object.get({"v": start}, array.concat(["v"], keys), _absent) if not is_object(start)

_reached(start, keys) := max({0} | {i |
	count(keys) > 0
	some i in numbers.range(1, count(keys))
	_probe(start, array.slice(keys, 0, i)) != _absent
})

_pointer(base, start, keys) := _joined(base, keys) if _probe(start, keys) != _absent

else := _joined(base, array.slice(keys, 0, _reached(start, keys)))

_resolved_prefix(subj, steps) := ks if {
	read := {i: k | some i, seg in steps; k := _field_step_key(subj, seg)}
	missing := {i | some i, _ in steps; not i in object.keys(read)}
	n := min(missing | {count(steps)})
	ks := [read[i] | some i in numbers.range(0, n - 1); n > 0]
}

_leading_keys(subj, path) := _resolved_prefix(subj, _path_steps(path))

_starts_group(_, 0)

_starts_group(sorted, j) if {
	j > 0
	sorted[j][0] != sorted[j - 1][0]
}

_number_input(name, value, inputs) := {"name": name, "value": value, "locations": _first_seen([l | some i in inputs; some l in i.locations]), "ergo/worked": true}

_locations_of(subj, path) := [at] if at := _at(subj, path)

else := []

_at(subj, path) := _joined(_subject_at, keys) if {
	is_object(subj)
	_plain_path(path)
	keys := _plain_keys(path)
	object.get(subj, keys, _absent) != _absent
} else := _pointer(_subject_at, subj, _plain_keys(path)) if {
	is_object(subj)
	_plain_path(path)
} else := _pointer(_start_at(path), start, _leading_keys(subj, path)) if {
	start := _start_of(subj, path)
}

_path_input(subj, path) := _read_outcome(subj, path, {"name": _input_name(path), "value": _value_at(subj, path), "locations": [at]}) if at := _at(subj, path)

else := _read_outcome(subj, path, {"name": _input_name(path), "value": _value_at(subj, path), "locations": []})

_read_outcome(subj, path, i) := object.union(i, {"ergo/outcome": _outcome_word(_input_state(subj, path))}) if i.value == null

else := i

_input_state(subj, path) := _input_state_of(path, _read_state(subj, path), _key_base_causes(subj, path, "object"))

_input_state_of(path, state, bases) := state if state == "not_an_object"

else := s if {
	s := _worst_of({_ref_step_state(path)} | bases)
} else := _ref_state(path) if {
	path[0] in _params_starts
	_params_not_given(path)
	data.ergo_params != null
} else := state

_ref_step_state(path) := _worst_of({_ref_step_flaw(x) | some x in path; _is_ref(x)})

_outcome_word("value") := "usable"

_outcome_word(s) := s if s != "value"

_input_name(path) := _path_name(path) if not _has_parents

_input_name(path) := _with_dot(_path_name(path), _dot_kept(path)) if _has_parents

default _has_parents := false

_has_parents if count(_parent_names) > 0

_with_dot(name, false) := name

_with_dot(name, true) := concat("", [at, ".", trim_prefix(substring(name, count(at), -1), ".")]) if at := regex.find_all_string_submatch_n(`^(?:item [1-9][0-9]* of )?`, name, 1)[0][0]

default _dot_kept(_) := false

_dot_kept(path) if {
	is_string(path[0])
	_ := _parent_names[path[0]]
}

_dot_kept(path) if {
	_string_literal(path[0])
	_ := _parent_names[path[0].literal]
}

_merged_inputs(inputs) := [object.union(_with_part({"name": t[0], "value": t[1]}, t[2]), {"locations": t[3]}) | some t in sort({[i.name, i.value, object.get(i, "part", null), i.locations] | some i in inputs})] if not _some_stashed(inputs)

else := [object.union(object.union(_with_part({"name": t[0], "value": t[1]}, t[2]), {"locations": t[3]}), object.union(_merged_worked(t[4]), _merged_outcome({o | some i in inputs; _merged_key(i) == t; o := i["ergo/outcome"]}))) | some t in sort({_merged_key(i) | some i in inputs})]

_merged_key(i) := [i.name, i.value, object.get(i, "part", null), i.locations, object.get(i, "ergo/worked", null)]

_merged_worked(null) := {}

_merged_worked(w) := {"ergo/worked": w} if w != null

_merged_outcome(outcomes) := {"ergo/outcome": _worst_of(outcomes)} if {
	some o in outcomes
	o in _cause_precedence
} else := {"ergo/outcome": "usable"} if "usable" in outcomes

else := {}

_some_stashed(inputs) if {
	some i in inputs
	some k in _input_stash_keys
	_ = i[k]
}

_input_stash_keys := {"ergo/outcome", "ergo/worked"}

_with_part(entry, null) := entry

_with_part(entry, part) := object.union(entry, {"part": part}) if part != null

default _off_subject(_) := false

_off_subject(path) if {
	_named(path)
	not _subject_part(path)
}

_visible(path) := array.concat(_visible_root(_part_of(path)), array.slice(path, 1 + max([_part_of(path).n, 0]), count(path))) if _part_start(path)

_visible(path) := path if not _part_start(path)

_visible_root(m) := [m.alias] if {
	m.of == null
	m.n > 0
}

_visible_root(m) := [{"plain": m.alias}] if {
	m.of == null
	m.n == 0
}

_visible_root(m) := [] if {
	m.of == null
	m.n < 0
}

_visible_root(m) := [concat("", ["$", m.of]), m.alias] if {
	m.of != null
	m.n >= 0
}

_visible_root(m) := [concat("", ["$", m.of])] if {
	m.of != null
	m.n < 0
}

_unusable_mark := {"ergo/unusable": set()}

_walk_stop(w) := [] if w.walked != set()

_walk_stop(w) := [{"path": e.c, "item": e.c, "cause": _walk_stop_state(e.v), "value": _walk_value(e.v, e, w), "at": _walk_at(w, e), "msg": _walk_stop_wants(w, e, _m_walk_kind(e.v))} | e := _walk_stopped_at(w.trail)] if w.walked == set()

_walk_stop_wants(w, e, kind) := "an object" if {
	_ = kind
	w.members == true
	e.c == w.trail[count(w.trail) - 1].c
} else := kind

_evaluated(doc, req, name, parts) := object.union(e, {"unique_ancestor_ids": []}) if {
	not _chained(req)
	e := _evaluation(doc, req, name, parts)
}

_evaluated(doc, req, name, parts) := object.union(_chain_evaluation(req, name, pick, parts), {"unique_ancestor_ids": [_ancestor_ids_row(pick, data.ergo_subject_sentences.chains[req.subject], name)]}) if {
	_chained(req)
	not _grand_chained(req)
	pick := _parent_pick(doc, req)
}

_evaluated(doc, req, name, parts) := _grand_evaluation(req, name, _parent_pick_of(doc, {"subject": grand, "checks": {}}), parent, grand, _fixed(req, name), parts) if {
	_grand_chained(req)
	parent := data.ergo_subject_sentences.chains[req.subject]
	grand := data.ergo_subject_sentences.chains[parent]
}

_grand_chained(req) if {
	_chained(req)
	data.ergo_subject_sentences.chains[req.subject] in object.keys(data.ergo_subject_sentences.chains)
}

_grand_evaluation(req, name, gpick, _, grand, _, parts) := object.union(_no_parent_evaluation(req, name, gpick.cause, parts), {"unique_ancestor_ids": [_ancestor_ids_row(gpick, grand, name)]}) if "cause" in object.keys(gpick)

_grand_evaluation(req, name, gpick, parent, grand, fixed, parts) := object.union(_grand_branches(req, name, [e | some b in branches; some e in b.es], parts), {"unique_ancestor_ids": array.concat([_ancestor_ids_row(gpick, grand, name)], [r | some b in branches; some r in b.rows])}) if {
	"parents" in object.keys(gpick)
	branches := [_grand_branch(req, name, parent, grand, g, fixed) | some g in gpick.parents]
}

_grand_branches(req, name, es, parts) := _parents_evaluation(req, name, es, parts) if count(es) > 0

else := _no_parent_evaluation(req, name, "none", parts)

_grand_branch(req, name, _, grand, g, fixed) := {"es": [_parent_evaluation(req, name, grand, g, fixed)], "rows": []} if "cause" in object.keys(g)

_grand_branch(req, name, parent, grand, g, fixed) := {"es": _grand_children(req, name, parent, grand, g, pick, fixed), "rows": [_copied_ancestor_row(row, g)]} if {
	"subject" in object.keys(g)
	pick := _parent_pick_of(g.subject, {"subject": parent, "checks": {}}) with data.ergo_in as {grand: g.id} with data.ergo_parent as {grand: g.subject} with input as {"ergo/names": {"$at": _grand_at_ctx(grand, g)}}
	row := _ancestor_ids_row(pick, parent, name) with data.ergo_in as {grand: g.id} with data.ergo_parent as {grand: g.subject} with input as {"ergo/names": {"$at": _grand_at_ctx(grand, g)}}
}

_grand_at_ctx(grand, g) := {"doc": gat, "names": {grand: gat}, "firsts": {"~g": g.at}} if gat := _copy_base(g, "~g")

_copied_ancestor_row(row, g) := row if object.get(g, "ats", null) == null

else := _copied_row(row, {"from": "~g", "to": g.ats})

_ancestor_ids_row(pick, ancestor, name) := object.union(_unique_ids_row(pick.doc, pick.raw, pick.refs, {"subject": ancestor, "checks": {}}, name), {"check": "$unique_ancestor_ids"}) if "raw" in object.keys(pick)

else := object.union(_unique_ids_row(null, [], {}, {"subject": ancestor, "checks": {}}, name), {"check": "$unique_ancestor_ids"})

_grand_children(req, name, _, grand, g, pick, fixed) := [_parent_evaluation(req, name, grand, {"id": g.id, "cause": pick.cause}, fixed)] if "cause" in object.keys(pick)

_grand_children(req, name, parent, grand, g, pick, fixed) := [_grandchild_evaluation(req, name, parent, grand, g, p, fixed) | some p in pick.parents] if "parents" in object.keys(pick)

_grandchild_evaluation(req, name, parent, grand, g, p, fixed) := _copied_evaluation(_copied_evaluation(e, p, "~p"), g, "~g") if {
	"subject" in object.keys(p)
	e := _evaluation_with(p.subject, req, name, fixed) with data.ergo_in as {grand: g.id, parent: p.id} with data.ergo_parent as {grand: g.subject, parent: p.subject} with input as {"ergo/names": {"$at": _grandchild_at_ctx(grand, parent, g, p)}}
}

_grandchild_at_ctx(grand, parent, g, p) := {"doc": pat, "names": {grand: gat, parent: pat}, "firsts": {"~g": g.at, "~p": _unplaced(p.at, "~g", g.at)}} if {
	gat := _copy_base(g, "~g")
	pat := _copy_base(p, "~p")
}

_unplaced(at, token, first) := concat("", [first, substring(at, count(token), -1)]) if startswith(at, token)

else := at

_grandchild_evaluation(req, name, parent, grand, g, p, _) := {
	"min_subjects": [row],
	"unique_ids": [],
	"applies": [],
	"subject_rows": [],
	"total": 0,
	"matching": 0,
	"scope_readable": true,
	"rows_complete": true,
} if {
	"cause" in object.keys(p)
	row := _parent_min_subjects_row(req, name, p.cause) with data.ergo_in as {grand: g.id, parent: p.id}
}

_chain_evaluation(req, name, pick, parts) := _parents_evaluation(req, name, [_parent_evaluation(req, name, pick.parent, p, fixed) | some p in pick.parents], parts) if {
	fixed := _fixed(req, name)
	"parents" in object.keys(pick)
	count(pick.parents) > 0
}

_chain_evaluation(req, name, pick, parts) := _no_parent_evaluation(req, name, "none", parts) if {
	"parents" in object.keys(pick)
	count(pick.parents) == 0
}

_chain_evaluation(req, name, pick, parts) := _no_parent_evaluation(req, name, pick.cause, parts) if "cause" in object.keys(pick)

_no_parent_evaluation(req, name, cause, parts) := object.union(_evaluation({}, req, name, parts), {
	"min_subjects": [_parent_min_subjects_row(req, name, cause)],
	"applies": [],
	"subject_rows": [],
	"total": 0,
	"matching": 0,
	"scope_readable": true,
	"rows_complete": true,
})

_parent_evaluation(req, name, parent, p, fixed) := _copied_evaluation(e, p, "~p") if {
	"subject" in object.keys(p)
	e := _evaluation_with(p.subject, req, name, fixed) with data.ergo_in as {parent: p.id} with data.ergo_parent as {parent: p.subject} with input as {"ergo/names": {"$at": _parent_at_ctx(parent, p)}}
}

_parent_at_ctx(parent, p) := {"doc": pat, "names": {parent: pat}, "firsts": {"~p": p.at}} if pat := _copy_base(p, "~p")

_copy_base(p, token) := p.at if object.get(p, "ats", null) == null

else := token

_parent_evaluation(req, name, parent, p, _) := {
	"min_subjects": [row],
	"unique_ids": [],
	"applies": [],
	"subject_rows": [],
	"total": 0,
	"matching": 0,
	"scope_readable": true,
	"rows_complete": true,
} if {
	"cause" in object.keys(p)
	row := _parent_min_subjects_row(req, name, p.cause) with data.ergo_in as {parent: p.id}
}

_copied_evaluation(e, p, token) := e if object.get(p, "ats", null) == null

else := object.union(e, {
	"min_subjects": [_copied_row(r, c) | some r in e.min_subjects],
	"unique_ids": [_copied_row(r, c) | some r in e.unique_ids],
	"applies": [_copied_row(r, c) | some r in e.applies],
	"subject_rows": [[_copied_row(r, c) | some r in group] | some group in e.subject_rows],
}) if {
	c := {"from": token, "to": p.ats}
}

_copied_row(row, c) := object.union(row, object.union(object.union({"inputs": _copied_inputs(row.inputs, c)}, {"failed_items": [_copied_failed(f, c) | some f in row.failed_items] | "failed_items" in object.keys(row)}), {"failures": [_copied_e1(e, c) | some e in row.failures] | "failures" in object.keys(row)}))

_copied_e1(e, c) := object.union(_copied_leaf(e, c), {"failures": [_copied_e2(x, c) | some x in e.failures]})

_copied_e2(e, c) := object.union(_copied_leaf(e, c), {"failures": [_copied_e3(x, c) | some x in e.failures]})

_copied_e3(e, c) := object.union(_copied_leaf(e, c), {"failures": [_copied_leaf(x, c) | some x in e.failures]})

_copied_leaf(e, c) := object.union(e, object.union({"inputs": _copied_inputs(e.inputs, c)}, {"locations": _copied_locations(e.locations, c) | "locations" in object.keys(e)}))

_copied_failed(f, c) := object.union(f, object.union(
	{"locations": _copied_locations(f.locations, c)},
	{"failed_items": _copied_inputs(f.failed_items, c) | "failed_items" in object.keys(f)},
))

_parents_evaluation(req, name, es, parts) := {
	"well_formed": _well_formed_row(req, name, parts),
	"min_subjects": [row | some e in es; some row in e.min_subjects],
	"unique_ids": [row | some e in es; some row in e.unique_ids],
	"applies": [row | some e in es; some row in e.applies],
	"subject_rows": [group | some e in es; some group in e.subject_rows],
	"total": sum([e.total | some e in es]),
	"matching": sum([e.matching | some e in es]),
	"scope_readable": every_readable,
	"rows_complete": every_complete,
} if {
	every_readable := count([e | some e in es; not e.scope_readable]) == 0
	every_complete := count([e | some e in es; not e.rows_complete]) == 0
}

_chained(req) if {
	is_object(req)
	is_string(object.get(req, "subject", null))
	req.subject in object.keys(object.get(data.ergo_subject_sentences, "chains", {}))
}

_parent_pick(doc, req) := pick if {
	parent := data.ergo_subject_sentences.chains[req.subject]
	preq := {"subject": parent, "checks": {}}
	pick := _parent_pick_of(doc, preq)
}

_parent_pick_of(doc, preq) := {"cause": c} if {
	c := _target_cause(doc, preq)
	not _fl_typed_only(doc, preq)
} else := {"cause": _from_cause(doc, preq)} if {
	_from_well_formed(preq)
	_from_unreadable(preq)
} else := r if {
	raw := _raw_entries(doc, preq)
	flaws := {n: flaw |
		some n, check in _applies_to_of(preq)
		here := _s_written_here(preq, "applies_to", n)
		flaw := _flaw(check, _from_names(preq, here))
	}
	form := _id_form_of(preq)
	refs := {i: _entry_subject_ref(entry, preq, form) | some i, entry in raw}
	evals := {i: _applies_evals(preq, entry.subject, flaws) | some i, entry in raw}
	applies := {i: {"passed": matched, "cause": _applies_cause(evals[i], matched)} |
		some i, _ in raw
		matched := _subject_matches(evals[i], preq)
	}
	r := object.union(_parent_pick_from(raw, refs, applies, preq), {"doc": doc})
}

_parent_pick_from(raw, refs, applies, preq) := {"parent": preq.subject, "raw": raw, "refs": refs, "parents": [p |
	some i, entry in raw
	some p in _parent_of(entry, refs[i], applies, i, preq)
]}

_parent_of(entry, ref, _, _, preq) := [_parent_ref(entry, ref)] if _size(_applies_to_of(preq)) == 0

_parent_of(entry, ref, applies, i, preq) := [_parent_ref(entry, ref)] if {
	_size(_applies_to_of(preq)) > 0
	applies[i].passed
}

_parent_of(_, ref, applies, i, preq) := [{"id": ref.id, "cause": applies[i].cause}] if {
	_size(_applies_to_of(preq)) > 0
	not applies[i].cause in _not_failing_causes
}

_parent_of(_, _, applies, i, preq) := [] if {
	_size(_applies_to_of(preq)) > 0
	applies[i].cause == "value"
}

_parent_ref(entry, ref) := {"subject": entry.subject, "id": ref.id, "at": entry.at} if object.get(entry, "ats", null) == null

else := {"subject": entry.subject, "id": ref.id, "at": entry.at, "ats": entry.ats}

_parent_min_subjects_row(req, name, "none") := object.union(
	{
		"requirement": name,
		"subject": _req_subject_ref(req),
		"check": "$min_subjects",
		"inputs": array.concat([{"name": _subject_count_name(req), "value": 0, "locations": []}], data.ergo_unreadable),
		"passed": _min_subjects_of(req) == 0,
		"cause": _verdict_cause(_min_subjects_of(req) == 0),
	},
	_no_items(_min_subjects_of(req) == 0),
)

_parent_min_subjects_row(req, name, cause) := object.union(
	{
		"requirement": name,
		"subject": _req_subject_ref(req),
		"check": "$min_subjects",
		"inputs": array.concat([{"name": _subject_count_name(req), "value": 0, "locations": []}], data.ergo_unreadable),
		"passed": false,
		"cause": cause,
	},
	_no_items(false),
) if cause != "none"

_no_items(true) := {}

_no_items(false) := {"failures": []}

report(doc, policy, params) := _run(doc, c.policy, _from_compiled(c), params) if {
	c := _compiled(policy)
} else := _run(doc, c.policy, _stale_read(c), params) if {
	c := _stale_compiled(policy)
} else := _run(doc, policy, _read(policy), params)

_run(doc, policy, rd, params) := r if {
	raw := _section(policy, "requirements")
	reqs := rd.reqs
	unreadable := _unreadable_inputs(doc, params)
	written := object.union(_report_of(doc, reqs, object.get(rd.ahead, "requirements", {})), {"description": _reported_description(policy), "meta": _reported_meta(policy), "subjects": _listed_of(policy, rd)})
		with data.ergo_reading as false
		with data.ergo_policy_problems as _policy_problems_of(policy, rd)
		with data.ergo_document as doc
		with data.ergo_written as raw
		with data.ergo_params as params
		with data.ergo_subjects as rd.subjects
		with data.ergo_resolved as rd.resolved
		with data.ergo_unreadable as unreadable
		with data.ergo_sentences as rd.sentences
		with data.ergo_subject_sentences as rd.subject_sentences
		with input as {"ergo/names": {}}
	used := _used_subjects(reqs, rd.subjects, rd.resolved)
	r := _with_policy_row(object.union(_reported(written, unreadable, [raw, used]), {"ergo": _spec, "engine": _engine}), policy)
}

_with_policy_row(report, _) := report if count(report.requirements) > 0

_with_policy_row(report, policy) := object.union(report, {
	"requirements": {"$policy": _policy_requirement},
	"results": array.concat(report.results, [_m_problems_row(_policy_row(policy))]),
}) if count(report.requirements) == 0

_policy_requirement := {
	"description": "",
	"meta": {},
	"require": "every",
	"subject": "$policy",
	"status": "not_met",
	"subjects": {"matching": 0, "total": 0},
	"checks": {"$well_formed": {
		"description": "The policy is written correctly",
		"expression": "count(problems) == 0",
		"meta": {},
	}},
	"causes": [{"cause": "value", "rows": 1}],
}

_policy_row(policy) := {
	"requirement": "$policy",
	"subject": {"type": "$policy", "id": "$policy"},
	"check": "$well_formed",
	"passed": false,
	"cause": "value",
	"inputs": [i | some i in sort(array.concat(_policy_problem_inputs(policy), _requirements_input(policy)))],
}

_requirements_input(policy) := [{"name": "policy", "value": ["not an object"], "locations": []}] if not is_object(policy)

_requirements_input(policy) := [{"name": "requirements", "value": [_requirements_problem(policy)], "locations": []}] if is_object(policy)

_requirements_problem(policy) := "missing" if not _has_requirements(policy)

_requirements_problem(policy) := "not an object" if {
	_has_requirements(policy)
	not is_object(policy.requirements)
}

_requirements_problem(policy) := "empty" if {
	_has_requirements(policy)
	is_object(policy.requirements)
	count(policy.requirements) == 0
}

default _has_requirements(_) := false

_has_requirements(policy) if {
	is_object(policy)
	policy.requirements != null
}

_used_subjects(reqs, subjects, resolved) := {name: subjects[name] |
	some req in reqs
	_names_a_subject(req)
	some name in resolved[req.subject].members
}

_reported_subject_name(req) := req.subject if {
	_names_a_subject(req)
	is_object(data.ergo_subjects)
	req.subject in object.keys(data.ergo_subjects)
} else := null

_listed_subject_graph := {name: array.concat(array.concat(_of_edges(def, data.ergo_subjects), [chains[name] | name in object.keys(chains)]), [follows[name] | name in object.keys(follows)]) |
	some name, def in data.ergo_subjects
	chains := object.get(data.ergo_subject_sentences, "listed", {})
	follows := object.get(data.ergo_subject_sentences, "follows", {})
}

_listed_subject_names(reqs) := graph.reachable(_listed_subject_graph, {req.subject |
	some req in reqs
	_reported_subject_name(req) != null
})

_reported_subjects(written, reqs) := {name: _reported_subject(name, written[name], flagged) | some name in names} if {
	is_object(written)
	names := _listed_subject_names(reqs)
	flagged := {name | some name in names; _from_check_problem(name)}
}

_reported_subjects(written, _) := {} if not is_object(written)

_reported_subject(name, def, flagged) := {
	"description": _reported_description(def),
	"from": _subject_from_text(name, def, flagged),
	"identified_by": _subject_id_text(name),
	"parts": _reported_parts(name),
}

_reported_parts(name) := {alias: {"from": _part_from_text(read.from), "identified_by": _part_id_text(read.identified_by)} |
	some alias, read in object.get(object.get(data.ergo_subject_sentences, "parts", {}), name, {})
	is_string(alias)
}

_part_from_text(read) := read.text if "text" in object.keys(read)

_part_from_text(read) := "<invalid from>" if not "text" in object.keys(read)

_part_id_text(null) := null

_part_id_text(read) := read.text if {
	read != null
	"text" in object.keys(read)
}

_part_id_text(read) := "<invalid identified_by>" if {
	read != null
	not "text" in object.keys(read)
}

_subject_from_text(name, null, _) := _path_name([_subject_step(name)])

_subject_step(name) := {"literal": name} if startswith(name, "$")

_subject_step(name) := name if not startswith(name, "$")

_parent_step(name) := {"parent": name}

_subject_from_text(_, def, _) := "<invalid from>" if {
	def != null
	not is_object(def)
}

_subject_from_text(name, def, flagged) := "<invalid from>" if {
	is_object(def)
	_subject_from_unreadable(name, def, flagged)
} else := _subject_text(name, def) if is_object(def)

default _subject_from_invalid(_, _) := false

_subject_from_invalid(name, _) if {
	some p in data.ergo_resolved[name].problems
	some f in ["from", "of"]
	p[0] == ["subjects", name, f]
}

_subject_from_invalid(name, flagged) if name in flagged

_from_check_problem(name) if {
	some p in _own_check_problems({"subject": name, "checks": {}})
	p[0] == _field_path_name(["subjects", name, "from"])
}

_subject_from_unreadable(name, _, flagged) if _subject_from_invalid(name, flagged)

_subject_from_unreadable(name, def, _) if not _subject_readable(name, def)

_subject_readable(name, def) if _subject_text(name, def)

_subject_text(name, def) := _s_from_line_text(_s_marked_line(name, _s_dotted_line(name, data.ergo_subject_sentences.lines[name]))) if {
	is_string(object.get(def, "from", null))
	object.keys(def) & _subject_scope_keys == set()
}

_subject_text(name, def) := _path_name([_subject_step(name)]) if {
	not "from" in object.keys(def)
	object.keys(def) & _subject_scope_keys == set()
}

_s_marked_line(name, line) := object.union(line, {"where": [_s_from_cond(c, set(), ancestors | object.keys(object.get(data.ergo_subject_sentences.parts, name, {}))) | some c in line.where]}) if {
	is_array(object.get(line, "where", null))
	wrap := {n: [p] | some n, p in object.get(data.ergo_subject_sentences, "chains", {})}
	ancestors := {m | some m in graph.reachable(object.union({n: object.get(wrap, n, []) | some n, _ in data.ergo_resolved}, {p: [] | some _, ps in wrap; some p in ps; not p in object.keys(wrap)}), [name]); m != name}
} else := line

_subject_id_text(name) := _top_id_text(tops[0]) if {
	narrowing := object.get(data.ergo_subject_sentences, "narrowing", {})
	tops := [m |
		some m in graph.reachable({n: object.get(narrowing, n, []) | some n, _ in data.ergo_resolved}, [name])
		m != name
		object.get(narrowing, m, []) == []
	]
	count(tops) == 1
} else := "<invalid identified_by>" if {
	object.get(object.get(data.ergo_subject_sentences, "narrowing", {}), name, []) != []
	"identified_by" in object.keys(data.ergo_resolved[name].def)
} else := _id_text(data.ergo_resolved[name].def.identified_by) if {
	"identified_by" in object.keys(data.ergo_resolved[name].def)
} else := null

_top_id_text(top) := _id_text(data.ergo_resolved[top].def.identified_by) if {
	"identified_by" in object.keys(data.ergo_resolved[top].def)
} else := null

_id_text(p) := _path_name(p) if {
	is_array(p)
	count(p) > 0
}

_id_text(p) := concat(" ", ["its", _id_form(p)]) if _id_form(p)

_id_text(p) := "<invalid identified_by>" if {
	not is_array(p)
	not _id_form(p)
}

_section(policy, name) := object.get(policy, name, {}) if is_object(policy)

_section(policy, _) := null if not is_object(policy)

_policy_problem_inputs(policy) := [{"name": p[0], "value": sort(p[1]), "locations": []} | some p in sort(_policy_problem_pairs(policy))]

_policy_problem_pairs(policy) := {[concat(" ", ["policy", f]), problems] |
	is_object(policy)
	some f in ["description", "ergo_spec", "meta"]
	problems := _policy_problems_at(f, policy)
	count(problems) > 0
} | {[concat(" ", ["policy", _field_name(f)]), {"unknown field"}] |
	is_object(policy)
	some f in object.keys(policy)
	not f in _policy_fields
}

_policy_fields := {"ergo_spec", "subjects", "requirements", "description", "meta", "tests"}

_policy_problems_at("ergo_spec", policy) := _spec_problems(object.get(policy, "ergo_spec", null))

_policy_problems_at(f, policy) := _policy_field_problems(f, policy[f]) if f in {"description", "meta"}

_spec_problems(v) := {"missing"} if v == null

else := {"not a string"} if not is_string(v)

else := {concat("", ["not a version ", v])} if not _is_version(v)

else := {concat("", ["unsupported version ", v, ", expected ", _spec])} if v != _spec

else := set()

_policy_field_problems(f, v) := {_wrong_type_problems[f]} if not _has_type(f, v)

else := _meta_problems(v) if is_object(v)

else := set()

default _policy_problems := []

_policy_problems := data.ergo_policy_problems

_reported(written, unreadable, sections) := _plain_numbers(written) if {
	count(unreadable) == 0
	is_object(sections[0])
	count(_json_problems(sections)) == 0
} else := written

_unreadable_inputs(doc, params) := [{"name": name, "value": sort(problems), "locations": []} |
	some [name, problems] in [["$input", _json_problems(doc)], ["$params", (_json_problems(params) | _params_shape_problems(params))]]
	count(problems) > 0
]

_params_shape_problems(params) := set() if is_object(params)

else := set() if params == null

else := {"not an object"}

_report_of(doc, policy, compiled) := {
	"compliant": _policy_compliant(policy, evaluations),
	"requirements": {name: {
		"description": _reported_description(req),
		"meta": _reported_meta(req),
		"require": _require_of(req),
		"subject": _reported_subject_name(req),
		"status": status,
		"causes": _causes(status, evaluations[name], req),
		"subjects": {"total": evaluations[name].total, "matching": evaluations[name].matching},
		"checks": _ahead_check_defs(req, object.get(compiled, name, {})),
	} |
		some name, req in policy
		status := _status(req, evaluations[name])
	},
	"results": _results(policy, evaluations),
} if {
	evaluations := {name: _checked(doc, policy[name], name, object.get(compiled, name, {})) | some name in _names(policy)}
}

_checked(doc, req, name, parts) := _checked_with(doc, req, name, parts, _well_formed_row(req, name, parts))

_checked_with(_, _, _, _, row) := _written_wrong(row) if not row.passed

_checked_with(doc, req, name, parts, row) := _evaluated(doc, req, name, object.union(parts, {"well_formed": row})) if row.passed

_written_wrong(row) := {
	"well_formed": row,
	"min_subjects": [],
	"unique_ids": [],
	"unique_ancestor_ids": [],
	"applies": [],
	"subject_rows": [],
	"total": 0,
	"matching": 0,
	"scope_readable": true,
	"rows_complete": true,
}

_expression_of(check) := check.expression if _written_expression(check)

_written_expression(check) if is_string(check.expression)

_expression_of(check) := "<invalid check>" if not is_object(check)

_one_of(parts) := "one of: <empty options>" if count(parts) == 0

_one_of(parts) := concat("", ["one of: ", concat(" | ", [p[1] | some p in sort(parts)])]) if count(parts) > 0

_option_text(nm, group, texts) := concat("", [_text(nm), "(", _option_body(group, texts), ")"])

_option_body(group, _) := "<invalid option>" if not is_array(group)

_option_body([], _) := "<empty option>"

_option_body(group, texts) := concat(" and ", texts) if {
	is_array(group)
	count(group) > 0
}

_check_inputs(subj, check) := [_echoed(subj, check.inputs[k]) | some k in _names(check.inputs)] if {
	check.inputs
}

_echoed(subj, spec) := _path_input(subj, spec) if is_array(spec)

_check_inputs(subj, check) := [
	_path_input(subj, check.left),
	_path_input(subj, check.right),
] if {
	not check.inputs
	check.op == "compare_time"
	is_array(check.left)
	is_array(check.right)
}

_check_inputs(subj, check) := [_path_input(subj, check.left)] if {
	not check.inputs
	check.op == "compare_time"
	is_array(check.left)
	_basic_form(check.right) == "literal"
}

_check_inputs(subj, check) := array.concat(_side_inputs(subj, object.get(check, "left", null)), _side_inputs(subj, object.get(check, "right", null))) if {
	not check.inputs
	check.op == "compare"
	every f in _compare_sides {
		_side_form(object.get(check, f, null))
	}
	not _derived_once(check)
	not _right_walks(check, subj)
}

_check_inputs(subj, check) := array.concat(_side_inputs(subj, object.get(check, "left", null)), [{"name": w.name, "value": w.value, "locations": w.locations}]) if {
	not check.inputs
	check.op == "compare"
	every f in _compare_sides {
		_side_form(object.get(check, f, null))
	}
	not _derived_once(check)
	_right_walks(check, subj)
	w := _rwalk(subj, check.right)
}

_check_inputs(subj, check) := _derived_eval(check, subj).inputs if {
	_derived_once(check)
}

_check_inputs(subj, check) := array.concat([_path_input(subj, check.path)], _right_ref_inputs(check)) if {
	not check.inputs
	not _two_sided(check)
	is_array(check.path)
}

_right_ref_ops := {"in", "not_in", "includes", "excludes", "includes_some", "not_includes_all", "matches_any", "not_matches_any"}

_right_ref_inputs(check) := _ref_inputs(object.remove(check, ["path"])) if check.op in _right_ref_ops

_right_ref_inputs(check) := [] if not check.op in _right_ref_ops

_leaf_paths(leaf) := [side | some side in [leaf.left, leaf.right]; is_array(side)] if _two_sided(leaf)

_leaf_paths(leaf) := [leaf.path] if {
	not _two_sided(leaf)
	leaf.path
}

_row_inputs(subj, check) := _with_key_fields(subj, check, _check_inputs(subj, check))

_with_key_fields(subj, check, inputs) := inputs if count(_key_fields(check)) == 0

else := [i | some n in sort({x.name | some x in with_keys}); some i in with_keys; i.name == n] if {
	check.field
	with_keys := _once(array.concat(inputs, [_path_input(subj, [f]) | some f in _key_fields(check)]))
} else := _once(array.concat(
	[x |
		some entry in inputs
		some x in array.concat([entry], [_path_input(subj, [f]) | some p in _field_paths(check); _names_path(entry, p); some f in _own_key_fields(p)])
	],
	[_path_input(subj, [f]) | some f in _key_fields(check)],
))

_names_path(entry, path) if entry.name == _input_name(path)

_names_path(entry, path) if entry.name == concat("", [_input_name(path), "[]"])

_field_paths(check) := [p |
	is_object(check)
	some p in array.concat([object.get(check, "path", [])], array.concat(_side_paths(object.get(check, "left", null)), _side_paths(object.get(check, "right", null))))
	is_array(p)
	count(_own_key_fields(p)) > 0
]

_own_key_fields(path) := [_fk(seg) |
	some seg in path
	_field_step(seg)
]

_key_fields(check) := sort({_fk(seg) |
	is_object(check)
	some p in array.concat([object.get(check, "path", []), object.get(object.get(check, "field", {}), "path", [])], array.concat(_side_paths(object.get(check, "left", null)), _side_paths(object.get(check, "right", null))))
	is_array(p)
	some seg in p
	_field_step(seg)
})

_check_def(check, here) := _with_refs({"description": _reported_description(check), "meta": _reported_meta(check), "expression": check.expression}, check) if _s_read(check, here)

_check_def(check, here) := _with_refs(object.union(object.remove(_described(check), _check_note_fields), {"description": _reported_description(check), "meta": _reported_meta(check)}), check) if not _s_read(check, here)

_with_refs(def, checked) := _with_listed(def, checked, _listed_refs(checked))

_with_listed(def, checked, refs) := object.union(def, {"$refs_of": checked}) if {
	data.ergo_reading == true
	count(refs) > 0
} else := object.union(def, {"$refs": _ref_entries_in(refs, checked)}) if count(refs) > 0

_with_listed(def, _, refs) := def if count(refs) == 0

_evaluation(doc, req, name, parts) := object.union({"well_formed": _well_formed_row(req, name, parts)}, _evaluation_with(doc, req, name, _fixed(req, name)))

_fixed(req, name) := object.union(f, {
	"wheres": {n: _where(name, n, c) | some n, c in f.prepared},
	"conditions": {n: _condition_of(req, n, c) | some n, c in _applies_to_of(req)},
}) if f := _fixed_of(req)

_fixed_of(req) := {
	"filter_flaws": {n: _flaw(check, _from_names(req, here)) |
		some n, check in _applies_to_of(req)
		here := _s_written_here(req, "applies_to", n)
	},
	"check_flaws": {n: _flaw(check, _from_names(req, here)) |
		some n, check in _checks_of(req)
		here := _s_written_here(req, "checks", n)
	},
	"prepared": {n: _with_ref_answer(_as_plain(req, check)) | some n, check in _checks_of(req)},
}

_as_plain(req, check) := object.union(check, {"$plain": true, "checks": [object.union(c, {"$plain": true}) | some c in check.checks]}) if {
	_plain_shaped(req, check)
	is_array(check.checks)
} else := object.union(check, {"$plain": true}) if {
	_plain_shaped(req, check)
} else := check

_plain_shaped(req, check) if {
	is_array(data.ergo_document)
	is_object(check)
	not _chained(req)
	not _reads_by_item(check)
	every c in object.get(check, "checks", []) {
		is_object(c)
		not _reads_by_item(c)
	}
}

_reads_by_item(c) if _walks(c)

_reads_by_item(c) if c.op == "for"

_reads_by_item(c) if {
	walk(c, [_, x])
	is_object(x)
	some k in ["whose", "count_of", "sum_of"]
	k in object.keys(x)
}

_evaluation_with(doc, written, name, fixed) := {
	"min_subjects": [_min_subjects_row(doc, req, name, count(matching), _matching_ats(matching, req))],
	"unique_ids": [_unique_ids_row(doc, raw, refs, req, name)],
	"applies": applies,
	"subject_rows": groups,
	"total": count(raw),
	"matching": count(matching),
	"scope_readable": _scope_readable(raw, applies, req),
	"rows_complete": _rows_complete(groups, matching, req),
} if {
	req := _with_fixed(written)
	raw := _raw_entries(doc, req)
	longs := _long_subjects(raw)
	form := _id_form_of(req)
	refs := {i: _entry_ref_alone(entry, req, form, i in longs) | some i, entry in raw}
	evals := {i: _applies_evals_alone(req, entry, fixed.filter_flaws, i in longs) | some i, entry in raw}
	matches := {i: _subject_matches(evals[i], req) | some i, _ in raw}
	applies := _applies_rows(raw, refs, evals, req, name, fixed.conditions)
	matching := [raw[i] | some i, _ in raw; matches[i]]
	groups := [rows |
		some i, entry in raw
		matches[i]
		rows := _subject_rows_alone(entry, refs[i], req, name, fixed, i in longs)
	]
}

_long_subjects(raw) := set() if count({entry.subject | some entry in raw}) == count(raw)

else := set() if [s | some s in {entry.subject | some entry in raw}; _has_number(s)] == []

else := {i | some i, entry in raw; _has_number(entry.subject); _long_text(json.marshal(entry.subject))}

_entry_ref_alone(entry, req, form, false) := object.union(_entry_subject_ref(entry, req, form), _row_in)

_entry_ref_alone(entry, req, form, true) := r if r := object.union(_entry_subject_ref(entry, req, form), _row_in) with data.ergo_item as entry

_applies_evals_alone(req, entry, flaws, false) := _applies_evals(req, entry.subject, flaws)

_applies_evals_alone(req, entry, flaws, true) := r if r := _applies_evals(req, entry.subject, flaws) with data.ergo_item as entry

_subject_rows_alone(entry, ref, req, name, fixed, false) := _subject_rows(entry, ref, req, name, fixed)

_subject_rows_alone(entry, ref, req, name, fixed, true) := r if r := _subject_rows(entry, ref, req, name, fixed) with data.ergo_item as entry

_with_ref_answer(check) := _ref_answered_compare(check) if {
	is_object(check)
	check.op == "compare"
} else := object.union(check, {"checks": [_ref_answered_compare(c) | some c in check.checks]}) if {
	is_object(check)
	check.op in _non_leaf_ops
	is_array(check.checks)
} else := check

_ref_answered_compare(c) := object.union(c, {"$ref_cause": _ref_cause(c), "$once": true}) if {
	is_object(c)
	_once_shaped(c)
} else := object.union(c, {"$once": false}) if {
	is_object(c)
	c.op == "compare"
} else := c

default _scope_readable(_, _, _) := false

_scope_readable(_, _, req) if {
	_size(_applies_to_of(req)) == 0
}

_scope_readable(raw, applies, _) if count([row | some row in applies; row.cause in _not_failing_causes]) == count(raw)

default _rows_complete(_, _, _) := false

_rows_complete(groups, matching, req) if {
	count(groups) == count(matching)
	every group in groups {
		count(group) == count(_checks_of(req))
	}
}

default _holds(_, _) := false

_holds(req, e) if {
	e.well_formed.passed
	_all_passed(e.unique_ids)
	_all_passed(e.unique_ancestor_ids)
	_all_passed(e.min_subjects)
	e.scope_readable
	e.rows_complete
	_required(_require_of(req), e.subject_rows)
}

_required("every", groups) if {
	every group in groups {
		_all_passed(group)
	}
}

_required("some", groups) if {
	pairs := _parent_passes(groups)
	count({parent | some [parent, _] in pairs} - {parent | some [parent, true] in pairs}) == 0
}

_group_parent(group) := object.get(group[0].subject, "in", {})

_parent_passes(groups) := {[_group_parent(group), _group_passed(group)] | some group in groups; count(group) > 0}

_group_passed(group) if _all_passed(group)

else := false

_shadowing_parents(req, e) := {parent | some [parent, true] in _parent_passes(e.subject_rows)} - {{}} if _require_of(req) == "some"

else := set()

_all_passed(rows) if {
	every row in rows {
		row.passed
	}
}

_status(req, e) := "met" if {
	_holds(req, e)
	e.matching > 0
}

_status(req, e) := "not_applicable" if {
	_holds(req, e)
	e.matching == 0
}

_status(req, e) := "not_met" if not _holds(req, e)

_causes(status, _, _) := [] if status in _holding_statuses

_causes("not_met", e, req) := _counted_causes(e, _shadowing_parents(req, e))

_counted_causes(e, shadowing) := _cause_counts([row.cause | some row in _failing_rows(e, shadowing)])

_cause_counts(causes) := [{"cause": cause, "rows": n} |
	some cause in array.concat(_cause_precedence, ["value"])
	n := count([found | some found in causes; found == cause])
	n > 0
]

_failing_rows(e, shadowing) := [row |
	some row in _requirement_rows(e)
	row.passed == false
	not _out_of_scope_row(row)
] if count(shadowing) == 0

else := [row |
	some row in _requirement_rows(e)
	row.passed == false
	not _out_of_scope_row(row)
	not _shadowed(row, shadowing)
]

_shadowed(row, shadowing) if {
	count(shadowing) > 0
	not startswith(row.check, "$")
	object.get(row.subject, "in", {}) in shadowing
}

_requirement_rows(e) := array.concat(
	array.concat(array.concat([e.well_formed], array.concat(e.min_subjects, array.concat(e.unique_ids, e.unique_ancestor_ids))), e.applies),
	[row | some group in e.subject_rows; some row in group],
)

default _policy_compliant(_, _) := false

_policy_compliant(policy, evaluations) if {
	is_object(policy)
	_size(policy) > 0
	every name, req in policy {
		_holds(req, evaluations[name])
	}
}

_results(policy, evaluations) := [_m_row_one_line(row) | some row in rows] if {
	rows := array.concat(
		array.concat(
			[_m_problems_row(evaluations[name].well_formed) | some name in _names(policy)],
			array.concat(
				[_m_count_row(row) | some name in _names(policy); some row in evaluations[name].min_subjects],
				array.concat(
					[_m_count_row(row) | some name in _names(policy); some row in evaluations[name].unique_ids],
					[_m_count_row(row) | some name in _names(policy); some row in evaluations[name].unique_ancestor_ids],
				),
			),
		),
		array.concat(
			[_inputs_once(row) | some name in _names(policy); some row in evaluations[name].applies],
			[_inputs_once(row) | some name in _names(policy); some group in evaluations[name].subject_rows; some row in group],
		),
	)
}

_m_row_one_line(row) := object.union(row, object.union({"message": _m_one_line(row.message)}, {"failures": [_m_entry_one_line(e) | some e in row.failures] | "failures" in object.keys(row)})) if {
	is_string(object.get(row, "message", null))
	_m_separator_in(row.message)
}

else := row

_m_entry_one_line(e) := object.union(e, {"message": _m_one_line(e.message), "failures": [_m_inner_one_line(x) | some x in e.failures]})

_m_inner_one_line(e) := object.union(e, {"message": _m_one_line(e.message), "failures": [object.union(x, {"message": _m_one_line(x.message)}) | some x in e.failures]})

_m_separator_in(m) if contains(m, "\u2028")

_m_separator_in(m) if contains(m, "\u2029")

_m_separator_in(m) if contains(m, "\u0085")

_inputs_once(row) := object.union(row, {"inputs": _once(row.inputs)})

_names(x) := sort(object.keys(x)) if is_object(x)

_names(x) := [i | some i, _ in x] if is_array(x)

_ahead_check_defs(req, parts) := {n: _ahead_refs(def) | some n, def in parts.defs} if {
	parts.defs
} else := _requirement_check_defs(req)

_ahead_refs(def) := object.union(object.remove(def, ["$refs_of"]), {"$refs": _ref_entries_in(_listed_refs(def["$refs_of"]), def["$refs_of"])}) if "$refs_of" in object.keys(def)

else := def

_ref_entries_in(refs, check) := [{"name": t[0], "value": t[1], "locations": t[2], "outcome": t[3]} | some t in sort({[_ref_label(r), _ref_shown(r), _ref_locations(r), _ref_use(check, r)] | some r in refs})]

_ref_use(check, r) := "unusable" if {
	_ref_state(r) == "value"
	_ref_unfit(check, r, _ref_shown(r))
} else := "unusable" if {
	_ref_state(r) == "null"
	_ref_walks(r)
	_walk_read_whole(r)
	walk(check, [p, x])
	not _under_literal(check, p)
	_text_listed(x, r)
} else := _outcome_word(_ref_state(r))

_text_listed(x, r) if {
	x.ignoring
	x.op in _membership_ops
	x.values == {"ref": r}
}

_walk_read_whole(r) if {
	w := _rwalk_run(null, r)
	count(w.fails) == 0
	count(_walk_stop(w)) == 0
	every e in w.items {
		not _rwalk_item_unread(e)
	}
}

_rwalk_item_unread(e) if e.v in {_absent, _unusable_mark}

_rwalk_item_unread(e) if {
	e.v == null
	is_object(e.iv)
}

_ref_unfit(check, r, _) if _wrong_step(check, r)

_ref_unfit(check, r, v) if {
	walk(check, [p, x])
	not _under_literal(check, p)
	_ref_node_unfit(x, r, v)
}

_ref_node_unfit(x, r, v) if {
	x.op == "compare"
	not _list_cmp(x)
	some f in _compare_sides
	x[f] == r
	k := _ref_side_kind(x)
	not _m_fits_kind(v, k)
}

_ref_node_unfit(x, r, v) if {
	_list_cmp(x)
	x.right == r
	not _list_right_usable(x.cmp, v)
}

_ref_node_unfit(x, r, v) if {
	x.op == "compare_time"
	some f in _compare_sides
	x[f] == r
	not _m_time(v)
}

_ref_node_unfit(x, r, v) if {
	_side_form(x) == "add"
	r in x.add
	not is_number(v)
}

_ref_node_unfit(x, r, v) if {
	_side_form(x) == "join"
	r in x.join
	not is_string(v)
}

_ref_node_unfit(x, r, _) if {
	some f in ["values", "patterns"]
	x[f] == {"ref": r}
	_node_param_broken(x)
}

_ref_node_unfit(x, r, v) if {
	x.ignoring
	x.op in _membership_ops
	x.values == {"ref": r}
	_text_list_unfit(r, v)
}

_text_list_unfit(r, v) if {
	not _ref_walks(r)
	is_array(v)
	_text_items_state(v)
}

_text_list_unfit(r, _) if {
	_ref_walks(r)
	_text_items_state(_ref_walk(r).value)
}

_ref_side_kind(x) := "text" if x.ignoring

else := "a number" if "within" in object.keys(x)

else := "text" if x.cmp in _text_cmps

else := "a number" if not x.cmp in {"eq", "excludes", "includes", "ne"}

_id_form_of(req) := f if f := _id_form(_id_of(req))

else := ""

_entry_subject_ref(entry, req, "") := _entry_ref_of(entry, req)

_entry_subject_ref(entry, req, f) := {"type": _subject_type_of(req), "id": _form_id(entry, req, f)} if {
	f != ""
	not "key" in object.keys(entry)
} else := _entry_ref_of(entry, req) if f != ""

_form_id(entry, _, "location") := _first_located(entry.at)

_form_id(entry, req, "position") := _position_id(_entry_position(entry, req))

_form_id(entry, _, "value") := entry.subject if {
	not is_object(entry.subject)
	not is_array(entry.subject)
	entry.subject != null
} else := null

_first_located(at) := concat("", [first, substring(at, count(token), -1)]) if {
	some token, first in object.get(_at_ctx, "firsts", {})
	startswith(at, token)
} else := at

_position_id(parts) := parts[0] if count(parts) == 1

else := parts

_entry_position(entry, req) := _c_position(entry.c, _id_keys(req)) if "c" in object.keys(entry)

else := [entry.i + 1] if "i" in object.keys(entry)

else := []

_c_position(c, keys) := [_position_part(x) | some t, x in c; not _position_written(c, keys, t)]

_position_part(x) := x + 1 if is_number(x)

_position_part(x) := x if is_string(x)

_position_written(c, keys, t) if {
	is_string(c[t])
	_strings_before(c, t) < count(_line_names(keys))
}

_position_written(c, keys, t) if {
	is_number(c[t])
	t - _last_string_before(c, t) <= _written_after(keys, _strings_before(c, t))
}

_strings_before(c, t) := count([x | some x in array.slice(c, 0, t); is_string(x)])

_last_string_before(c, t) := max({u | some u, x in array.slice(c, 0, t); is_string(x)} | {-1})

_line_names(keys) := [u | some u, k in keys; is_string(k)]

_written_after(keys, s) := count([k | some k in array.slice(keys, _names_start(keys, s), _names_end(keys, s)); is_number(k)])

_names_start(_, 0) := 0

_names_start(keys, s) := _line_names(keys)[s - 1] + 1 if s > 0

_names_end(keys, s) := _line_names(keys)[s] if s < count(_line_names(keys))

else := count(keys)

_row_stash_keys := ["failed_items", "failed_assertions", "ergo/texts", "ergo/own", "ergo/heads", "ergo/outs", "ergo/for_texts", "ergo/key_lists", "ergo/key_bases", "ergo/subj", "ergo/req", "ergo/clauses", "ergo/joint", "ergo/text_said"]

_parted(row, _, _) := _passed_row(row) if row.passed == true

_parted(row, at, where) := object.union(object.remove(row, _row_stash_keys), {
	"inputs": _for_row_inputs(row, where),
	"failures": _for_failures(row, at, where, t),
}) if {
	row.passed == false
	t := row["ergo/for_texts"]
}

_parted(row, at, where) := object.union(object.remove(row, _row_stash_keys), {
	"inputs": ins,
	"failures": _row_failures(row, at, where, ins),
}) if {
	row.passed == false
	not _for_texted(row)
	ins := _tally_outcomes(_with_outcomes(row.inputs), row, where.check)
}

_tally_outcomes(ins, row, check) := [_tally_outcome(i, said) | some i in ins] if {
	not _walks(check)
	check.op != "for"
	lists := _tally_list_names(check)
	count(lists) > 0
	said := {c.name: _tally_clause_cause(c) | some c in _tally_said_lists(row, lists)}
} else := ins

_tally_outcome(i, said) := object.union(i, {"outcome": said[i.name]}) if _ = said[i.name]

else := i

_for_texted(row) if _ = row["ergo/for_texts"]

_for_failures(row, at, where, t) := [_own_caused(e) | some e in _for_failures_raw(row, at, where, t)]

_own_caused(e) := _with_own_cause(e, [_own_caused_2(k) | some k in e.failures])

_own_caused_2(e) := _with_own_cause(e, [_own_caused_3(k) | some k in e.failures])

_own_caused_3(e) := _with_own_cause(e, [_with_own_cause(k, k.failures) | some k in e.failures])

_with_own_cause(e, kids) := object.union(e, {"failures": kids, "cause": c}) if {
	e.kind in {"item", "list"}
	own := {_cause_of_outcome(i.outcome) | some i in e.inputs; not object.get(i, "outcome", "usable") in {"usable", "value"}} | {k.cause | some k in kids}
	own != set()
	c := _worst_of(own)
	_worst_of({c, e.cause}) == e.cause
	not contains(e.message, ", and ")
	not contains(e.message, "; ")
} else := object.union(e, {"failures": kids})

_cause_of_outcome("missing") := "absent"

_cause_of_outcome(o) := o if o != "missing"

_for_failures_raw(row, at, where, t) := _for_failures_of(row, at, where, t, array.concat([x[1] | some x in _for_key_flaws(where.check); not _key_said_in_item(row, x[1])], [e.message | some e in _key_list_parts(row, at)]))

_key_said_in_item(row, k) if contains(row.message, concat("", [": ", k]))

_for_failures_of(row, at, where, t, ks) := array.concat(
	array.concat(
		asserted,
		_nested_items([p | some kind in ["list", "item"]; some e in _for_row_breaks(row, t, at, where); _leveled_kind(e) == kind; not _for_said_under(e, asserted); some p in _for_key_pruned(e, ks)]),
	),
	_key_list_parts(row, at),
) if asserted := [e | some i, a in where.check.assertions; e := _for_assertion_entry(row, at, where, t, i, a)]

_for_said_under(e, asserted) if {
	e.kind == "list"
	said := {concat(": ", [x.name, x.message]) | some a in asserted; some x in a.failures; x.message != ""}
	every m in split(e.message, "; ") {
		m in said
	}
}

_key_list_parts(row, at) := [_entry("list", x.input.name, x.cause, _anchored_all([object.union(object.remove(x.input, _input_stash_keys), {"outcome": _key_list_outcome(x.cause)})], at), [], _m_key_list_text(x.input.name, x)) | some x in object.get(row, "ergo/key_lists", [])]

_key_list_outcome("value") := "usable"

_key_list_outcome(c) := c if c != "value"

_for_key_flaws(check) := _once(array.concat(
	[[x, _for_key_text(x, x.outcome)] | some item in check.items; some x in _key_flaw_entries(item.path)],
	array.concat(
		[[x, _for_key_text(x, x.outcome)] | some item in check.items; some c in object.get(item, "whose", []); some [p, _] in _key_base_reads(c); some x in _key_flaw_entries(p)],
		[[x, _for_key_text(x, x.outcome)] | some item in check.items; by := object.get(item, ["pick", "by"], null); is_array(by); some x in _key_flaw_entries(by)],
	),
))

_for_row_inputs(row, where) := _once(array.concat(_with_outcomes(row.inputs), [x[0] | some x in _for_key_flaws(where.check)]))

_for_key_pruned(e, ks) := [] if _for_key_leaf(e, ks)

else := [object.union(e, {"failures": kept})] if {
	e.message == ""
	count(e.failures) > 0
	kept := [f | some f in e.failures; not _for_key_leaf(f, ks)]
	kept != []
} else := [] if {
	e.message == ""
	count(e.failures) > 0
} else := [e]

_for_key_leaf(e, ks) if {
	e.failures == []
	every x in split(e.message, "; ") {
		x in ks
	}
}

_leveled_kind(e) := "item" if _has_levels(e)

else := e.kind

_for_row_breaks(row, t, at, where) := array.concat(
	[_entry(w[0], w[1], _for_entry_cause(w[3], row.cause), [i | some i in _with_outcomes(row.inputs); _list_read_of(i.name, w[1])], [], w[2]) | some w in t.walk],
	[object.union(e, {"cause": _for_entry_cause(object.get(t, ["own", k], null), e.cause)}) | some k, f in row.failed_items; rec := t.items[k]; "walk" in object.keys(rec); e := _for_walk_entry(f, _tie_texts(row, t, f, rec), at, where)],
)

_for_entry_cause(own, _) := own if own != null

_for_entry_cause(null, cause) := cause

_list_read_of(name, list) if name == list

_list_read_of(name, list) if name == concat("", [list, "[]"])

_tie_texts(row, t, f, rec) := t.items[j] if {
	f.cause == "ambiguous"
	rec.walk == []
	rec.inner == []
	j := min({j | some j, g in row.failed_items; g.cause == "ambiguous"; t.items[j].walk != []})
} else := rec

_for_assertion_entry(row, at, where, t, i, a) := _for_free_entry(_for_assertion_base(row, at, where, t, i, a), row, at, where, i)

_for_free_entry(e, row, at, where, i) := _tallied_entry(e, _for_text_said(e.message), where.check.checks[i], {"cause": e.cause}, at, where, row) if {
	_ = row["ergo/subj"]
	_for_entry_alone(e, where, i)
} else := e

_for_entry_alone(_, where, i) if not _reads_alias_of(where.check.checks[i], {item.as | some item in where.check.items})

_for_entry_alone(e, where, i) if {
	e.failures == []
	not _walks(where.check.checks[i])
	not _reads_a_key(where.check.checks[i])
}

_reads_a_key(c) if {
	walk(c, [_, x])
	is_array(x)
	some s in x
	_key_step(s)
}

_reads_alias_of(c, aliases) if {
	some a in aliases
	_reads_name(c, a)
}

_for_assertion_base(row, at, where, t, i, a) := _policy_entry(
	"assertion",
	a,
	_worst_or_value(causes),
	_once(array.concat(
		array.concat(
			array.concat(
				[x | lines == []; not a in {l.assertion | some l in t.free}; some name in _for_tally_texts(where.check.checks[i]); some x in row.inputs; x.name == name],
				[x | some [_, _, l] in lines; some x in _with_outcomes(object.get(l, "inputs", [])); not _alias_named(x.name, aliases); not _sentence_walked_read(x, where.check.checks[i])],
			),
			[_with_row_part(x, row.inputs) | some l in t.free; l.assertion == a; some x in _with_outcomes(_anchored_inputs(l.inputs, at))],
		),
		[x | not a in {l.assertion | some l in t.free}; some x in _with_outcomes(row.inputs); _for_root_failed(x, lines); _for_sentence_read(x.name, where.check.checks[i]); not _alias_named(x.name, aliases); not x.name in {y.name | some [_, _, l] in lines; some y in object.get(l, "inputs", [])}],
	)),
	items,
	t.said[i],
	[_assertion_at(where, null, i)],
) if {
	i == min({j | some j, b in where.check.assertions; b == a})
	aliases := {item.as | some item in where.check.items}
	lines := [[k, j, l] | some k, f in row.failed_items; "lines" in object.keys(t.items[k]); some j, l in f.failed_assertions; l.assertion == a]
	items := _nested_items([_for_item_of(row, where, i, row.failed_items[k], l, t.items[k].lines[j], aliases, at) | some [k, j, l] in lines; _for_item_said(t.items[k].lines[j])])
	causes := ({l.cause | some [_, _, l] in lines} | {l.cause | some l in t.free; l.assertion == a}) | {_for_entry_cause(object.get(t, ["said_causes", i], null), row.cause) | lines == []; not a in {l.assertion | some l in t.free}}
	_for_assertion_said(t.said[i], items)
}

_for_tally_texts(c) := [y.text |
	not _params_not_an_object
	walk(c, [_, y])
	is_object(y)
	some k in {"count_of", "sum_of", "add"}
	k in object.keys(y)
	is_string(object.get(y, "text", null))
]

_for_root_failed(_, lines) if lines == []

_for_root_failed(x, lines) if {
	lines != []
	object.get(x, "outcome", "usable") != "usable"
}

_for_assertion_said(said, _) if said != ""

_for_assertion_said(_, items) if items != []

_for_item_said(x) if x.m != ""

_for_item_said(x) if {
	some m in x.xs
	m != ""
}

_for_sentence_read(name, c) if {
	some p in _for_read_paths(c)
	name == _input_name(p)
}

_for_sentence_read(name, c) if {
	some r in _check_refs(c)
	name == _ref_label(r)
}

_alias_named(name, aliases) if {
	some a in aliases
	some w in split(name, " ")
	_alias_name_start(w, a)
}

_alias_name_start(name, a) if name == a

_alias_name_start(name, a) if startswith(name, concat("", [a, "."]))

_alias_name_start(name, a) if startswith(name, concat("", [a, "["]))

_for_bindable(v, _, _) if is_object(v)

_for_bindable(v, c, a) if {
	is_array(v)
	_for_walks_alias(c, a)
}

_for_walks_alias(c, a) if {
	_walks(c)
	c.path[0] == concat("", ["$", a])
}

_for_walks_alias(c, a) if {
	some k in ["left", "right"]
	side := object.get(c, k, null)
	is_object(side)
	p := side[_basic_form(side)]
	is_array(p)
	p[0] == concat("", ["$", a])
}

_for_item_of(row, where, i, f, l, x, aliases, at) := _leveled_by(object.union(e, {"value": f.value, "locations": f.locations}), object.get(f, "ergo/levels", []), at) if {
	count(where.check.items) == 1
	_for_bindable(f.value, where.check.checks[i], where.check.items[0].as)
	bound := _bound(_for_names, where.check.items[0].as, f.value, f.locations[0])
	e := _for_sentence_part(row, where, i, f.item, l.cause, [y | some y in _with_outcomes(object.get(l, "inputs", [])); _alias_named(y.name, aliases)], x.m, at, bound)
} else := _for_item_entry(f, l, x, aliases, at, row, where, i)

_for_second_of(row, where, i, f, y, text, at) := object.union(e, object.filter(y, {"value", "locations"})) if {
	count(where.check.items) == 2
	_for_bindable(f.value, where.check.checks[i], where.check.items[0].as)
	_for_bindable(y.value, where.check.checks[i], where.check.items[1].as)
	bound := _bound(_bound(_for_names, where.check.items[0].as, f.value, f.locations[0]), where.check.items[1].as, y.value, y.locations[0])
	e := _for_sentence_part(row, where, i, y.item, y.cause, _with_outcomes(y.inputs), text, at, bound)
} else := object.union(_entry(_walk_kind(y.item), y.item, y.cause, _with_outcomes(y.inputs), [], text), object.filter(y, {"value", "locations"}))

_for_sentence_part(row, where, i, name, cause, ins, text, at, bound) := _entry("item", name, cause, [y | some y in w.inputs; _alias_named(y.name, {it.as | some it in where.check.items})], w.failures, "") if {
	c := where.check.checks[i]
	_walks(c)
	c.op != "for"
	w := _for_walk_part(c, row["ergo/subj"], row["ergo/req"], at, where, i) with input as {"ergo/names": bound}
	w.message == ""
} else := _entry("item", name, cause, w.inputs, _unmarked_entries(w.failures), w.message) if {
	c := where.check.checks[i]
	not _walks(c)
	_tally_worded({"expression": where.check.assertions[i]})
	w := _tallied_entry(_entry("assertion", where.check.assertions[i], cause, ins, [], text), _for_text_said(text), c, {"cause": cause}, at, where, row) with input as {"ergo/names": bound}
	w.failures != []
}

_unmarked_entries(es) := [_unmarked_entry(e, [_unmarked_entry(g, [_unmarked_entry(h, h.failures) | some h in g.failures]) | some g in e.failures]) | some e in es]

_unmarked_entry(e, failures) := object.union(e, {"name": _m_aliased(e.name), "message": _m_aliased(e.message), "inputs": [object.union(y, {"name": _m_aliased(y.name)}) | some y in e.inputs], "failures": failures})

_for_walk_part(c, subj, req, at, where, i) := _walk_assertion_entry(wrow, at, object.union(where, {"check": object.union(c, {"expression": where.check.assertions[i]}), "ats": {"": [""]}}), _with_outcomes(wrow.inputs)) if {
	raw := _check_outcome(c, subj, "")
	raw.passed == false
	wrow := object.union(_anchored(_alias_unmarked(_keyed_rooted(_for_said(raw), c, subj)), at), {"ergo/subj": subj, "ergo/req": req})
}

_alias_unmarked(o) := object.union(o, object.filter(
	{
		"message": _m_aliased(o.message),
		"inputs": [object.union(x, {"name": _m_aliased(x.name)}) | some x in o.inputs],
		"failed_items": [object.union(f, object.filter({"item": _m_aliased(f.item), "path": _m_aliased(f.path), "ergo/read": _m_aliased(object.get(f, "ergo/read", ""))}, object.keys(f))) | some f in object.get(o, "failed_items", [])],
		"ergo/texts": [object.union(c, {"text": _m_aliased(c.text)}) | some c in object.get(o, "ergo/texts", [])],
		"ergo/own": [_m_aliased(t) | some t in object.get(o, "ergo/own", [])],
	},
	object.keys(o),
))

_for_item_entry(f, l, x, aliases, at, row, where, i) := _leveled_by(
	object.union(
		_entry(
			_walk_kind(f.item),
			f.item,
			l.cause,
			[y | some y in _with_outcomes(object.get(l, "inputs", [])); _alias_named(y.name, aliases)],
			_nested_items([_leveled_by(_for_second_of(row, where, i, f, y, x.xs[n], at), object.get(y, "ergo/levels", []), at) | some n, y in object.get(l, "items", []); x.xs[n] != ""]),
			x.m,
		),
		{"value": f.value, "locations": f.locations},
	),
	object.get(f, "ergo/levels", []),
	at,
)

_for_walk_entry(f, rec, at, where) := _leveled_by(_for_walk_entry_of(f, rec, at, _for_item_whose(where.check.items, f), object.get(where.check.items[count(where.check.items) - 1], "whose", []), where), object.get(f, "ergo/levels", []), at)

_key_cut_name(name, where) := substring(name, 0, indexof(name, " named by ")) if {
	contains(name, " named by ")
	some item in where.check.items
	by := object.get(item, ["pick", "by"], null)
	is_array(by)
	count(_key_flaw_entries(by)) > 0
} else := name

_for_item_whose(items, f) := object.get(items[1], "whose", []) if {
	count(items) == 2
	_list_base(f.item) == _path_name(items[1].path)
	_list_base(f.item) != _path_name(items[0].path)
} else := object.get(items[0], "whose", [])

_for_walk_entry_of(f, rec, at, first_whose, whose, where) := object.union(
	_entry("item", f.item, f.cause, [], [_for_sorted_entry(x, x["ergo/sorted"], concat("; ", [_entry_text(m, f.item) | some m in rec.walk]), at) | some x in f.failed_items; x.cause == "ambiguous"], ""),
	{"value": f.value, "locations": f.locations},
) if {
	rec.walk != []
	some x in object.get(f, "failed_items", [])
	_ = x["ergo/sorted"]
} else := object.union(
	_entry("item", f.item, f.cause, [{"name": _key_cut_name(x.name, where), "value": f.value, "locations": f.locations, "outcome": x.outcome}], [], _sorted_item_text(rec.walk, f.item)),
	{"value": x.value, "locations": _anchored_all([{"locations": [x.at]}], at)[0].locations},
) if {
	x := f["ergo/sorted"]
	rec.walk != []
} else := object.union(
	_entry(_walk_kind(f.item), f.item, f.cause, [], [_for_inner_entry(x, rec.inner[n], whose) | some n, x in f.failed_items; rec.inner[n] != []], ""),
	{"value": f.value, "locations": f.locations},
) if {
	rec.inner != []
}

else := object.union(
	_entry(_walk_kind(f.item), f.item, _whose_own_cause(first_whose, f, rec.walk), array.concat([_item_read(f) | _walk_kind(f.item) == "list"], _whose_reads(first_whose, f)), [], concat("; ", [_entry_text(m, f.item) | some m in rec.walk])),
	{"value": f.value, "locations": f.locations},
) if {
	rec.walk != []
	_walk_kind(f.item) == "item"
} else := _entry("list", f.item, f.cause, [_item_read(f)], [], concat("; ", rec.walk)) if rec.walk != []

_whose_read_name(p, f) := concat("", [_whose_item_name(f), ".", _path_name(array.slice(p, 0, i))]) if {
	i := min({j | some j, seg in p; _ref_step_flaw(seg)})
	i > 0
} else := concat("", [_whose_item_name(f), ".", _path_name(p)]) if p != []

else := _whose_item_name(f)

_whose_item_name(f) := concat("", [p[1], ".", substring(p[0], 7, -1)]) if p := _member_parts(f.item)

else := concat("", [_list_base(f.item), "[", format_int(to_number(substring(f.item, 5, indexof(f.item, " of ") - 5)) - 1, 10), "]"])

_whose_read(_, p, f, st) := {"name": _whose_read_name(p, f), "value": null, "locations": f.locations, "outcome": _worst_of({st} | {x | some seg in p; x := _ref_step_flaw(seg); x in _value_fault_causes})} if st in _no_value_states

_whose_read(c, p, f, "value") := {"name": _whose_read_name(p, f), "value": object.get(f.value, _plain_keys(p), null), "locations": [_joined(f.locations[0], _plain_keys(p))], "outcome": "unusable"} if {
	_plain_path(p)
	_row_cause(c, f.value, "") == "unusable"
	not "unusable" in _key_item_flaws({"whose": [c]})
}

_whose_own_cause(whose, f, texts) := _worst_of(causes) if {
	count(_key_item_flaws({"whose": whose})) > 0
	not _texts_name_key(whose, texts)
	is_object(f.value)
	causes := {b.cause | some c in whose; some [p, mode] in _key_base_reads(c); not p[0] in _params_starts; p[0] != "$$input"; some b in _key_base_flaws(f.value, p, mode)}
	count(causes) > 0
} else := f.cause

_texts_name_key(whose, texts) if {
	some c in whose
	some [p, _] in _key_base_reads(c)
	some k in _m_key_texts(p)
	some t in texts
	contains(t, k)
}

_for_sorted_entry(x, s, text, at) := object.union(
	_entry("item", x.item, x.cause, [{"name": s.name, "value": x.value, "locations": x.locations, "outcome": s.outcome}], [], _entry_text(text, x.item)),
	{"value": s.value, "locations": _anchored_all([{"locations": [s.at]}], at)[0].locations},
)

_for_inner_entry(x, ts, whose) := object.union(_entry("item", x.item, x.cause, _whose_reads(whose, x), [], concat("; ", [_entry_text(t, x.item) | some t in ts])), {"value": x.value, "locations": x.locations}) if _walk_kind(x.item) == "item"

else := _entry("list", x.item, x.cause, [_item_read(x)], [], concat("; ", ts)) if _ = whose

_passed_row(row) := row if {
	not _row_stashed(row)
	_inputs_clean(row.inputs)
} else := object.union(object.remove(row, _row_stash_keys), {"inputs": [object.remove(i, _input_stash_keys) | some i in row.inputs]})

_row_stashed(row) if {
	some k in _row_stash_keys
	_ = row[k]
}

_inputs_clean(inputs) if {
	every i in inputs {
		not _input_stashed(i)
	}
}

_input_stashed(i) if {
	some k in _input_stash_keys
	_ = i[k]
}

_with_outcomes(inputs) := [_with_outcome(i) | some i in inputs]

_with_outcome(i) := object.union(object.remove(i, _input_stash_keys), {"outcome": i["ergo/outcome"]}) if _ = i["ergo/outcome"]

else := object.remove(i, _input_stash_keys) if i["ergo/worked"] == true

else := object.union(i, {"outcome": "unusable"}) if {
	i.value != null
	i.name in data.ergo_unfit
} else := object.union(i, {"outcome": "unusable"}) if {
	_text_list_input(i.name)
	is_array(i.value)
	_text_items_state(i.value)
} else := object.union(i, {"outcome": "usable"}) if i.value != null

else := i

_text_list_input(name) if name in data.ergo_text_lists

_text_list_input(name) if replace(name, "[]", "") in data.ergo_text_lists

_text_list_input(name) if {
	parts := split(name, "[].")
	count(parts) > 1
	replace(concat("[].", array.slice(parts, 1, count(parts))), "[]", "") in data.ergo_text_lists
}

_entry(kind, name, cause, inputs, failures, message) := {
	"kind": kind,
	"name": name,
	"cause": cause,
	"inputs": inputs,
	"failures": failures,
	"message": message,
}

_policy_entry(kind, name, cause, inputs, failures, message, locations) := object.union(_entry(kind, name, cause, inputs, failures, message), {"locations": locations})

_row_failures(row, at, where, ins) := [_policy_entry("assertion", where.check.expression, row.cause, [i | some i in _with_key_bases(array.concat(ins, _check_key_ref_entries(where.check, ins, row.cause, row.message)), object.get(row, "ergo/key_bases", []), at); not i.name in names; not _item_input(i, lists); not _tally_own_read(i, where.check, names, items)], array.concat(ls, items), _tally_rest_of(row, names, texts), [_assertion_at(where, null, 0)])] if {
	not _walks(where.check)
	not _all_of_run(where.check)
	not _any_of_run(where.check)
	not where.check.op == "for"
	lists := (_tally_list_names(where.check) | _tally_keyed_list_names(where.check, object.get(row, "ergo/subj", null))) | _tally_unkeyed_lists(where.check, object.get(row, "ergo/subj", null))
	ls := _plain_tally_lists(row, at, lists, ins, where.check)
	names := {e.name | some e in ls}
	items := _tally_item_parts_of(row, where.check, at)
	texts := _tally_item_texts_of(row, where.check)
}

_row_mcheck(row, c) := _labelled_for(_list_read(c, row["ergo/req"], row["ergo/subj"]), row["ergo/req"], row["ergo/subj"])

_plain_tally_lists(row, at, lists, ins, c) := [] if count(lists) == 0

else := _tally_list_entries(object.union(row, {"ergo/check": _row_mcheck(row, c)}), at, lists, ins)

_tally_worded(c) if contains(object.get(c, "expression", ""), "count of ")

_tally_worded(c) if contains(object.get(c, "expression", ""), "sum of ")

_subj_tally_lists(row, at, lists, ins, subj, c) := [] if count(lists) == 0

else := _tally_list_entries(object.union(row, {"ergo/subj": subj, "ergo/check": c}), at, lists, ins)

_gated_tally_parts(c, expr, subj, cause, at, said) := _tally_item_parts(c, subj, cause, at, said) if _tally_worded({"expression": expr})

else := []

_gated_tally_texts(c, expr, subj, cause, said) := _tally_item_texts(c, subj, cause, said) if _tally_worded({"expression": expr})

else := set()

_tally_item_parts_of(row, c, at) := [] if not _tally_worded(c)

else := _tally_item_parts(_row_mcheck(row, c), row["ergo/subj"], row.cause, at, row)

_tally_item_texts_of(row, c) := set() if not _tally_worded(c)

else := _tally_item_texts(_row_mcheck(row, c), row["ergo/subj"], row.cause, row)

_sub_mcheck(where, c, row) := m if {
	some i, x in where.check.checks
	x == c
	m := _row_mcheck(row, where.check).checks[i]
} else := c

_tally_said_texts(said) := {c.text | some c in _said_clauses(said)}

_tally_said_parts(said) := _tally_said_texts(said) | {p | some c in _said_clauses(said); some p in object.get(c, "ergo/parts", [])}

_tally_cut(said) if {
	some c in _said_clauses(said)
	c.kind == "more"
} else := false

_tally_said_in(t, texts, _) if t in texts

_tally_said_in(_, _, true)

_tally_item_texts(c, subj, cause, said) := _tally_record_texts(c, subj, cause, said) | {f.clause.text | some f in _tally_keyed_found(c, subj, said)}

_tally_record_texts(c, subj, cause, said) := {_m_aliased(r[1]) |
	is_object(c)
	texts := _tally_said_texts(said)
	parts := _tally_said_parts(said)
	cut := _tally_cut(said)
	mc := object.union(_m_with_sides(_m_walked(c, subj)), {"ergo/row": true})
	some side in _m_tally_parts(mc)
	rs := _m_tally_records(subj, side, cause)
	some r0 in rs
	count(r0) == 3
	not _tally_root_said(r0, rs)
	r := _tally_unrooted(r0, texts)
	r != null
	_tally_record_listed(r[2])
	_tally_said_in(_m_aliased(r[1]), parts, cut)
}

_tally_root_said(r, rs) if {
	some x in rs
	count(x) == 2
	x[1] == r[1]
}

_tally_record_listed(src) if _m_positions(src.item.i) != []

_tally_record_listed(src) if _m_positions(src.key.i) != []

_tally_record_listed(src) if _m_positions(src.fail.path) != []

_tally_rest_of(row, names, texts) := _tally_said_rest(row, names) if count(texts) == 0

else := concat(_said_joint(row), [t | some c in _said_clauses(row); not c.text in texts; t := _tally_clause_rest(c, names, texts); t != ""])

_tally_clause_rest(c, names, texts) := concat(", and ", [p | some p in ps; not p in texts; not _m_list_name(p) in names; not _m_more_clause(p)]) if ps := c["ergo/parts"]

else := "" if c.name in names

else := "" if c.kind == "more"

else := c.text

_tally_own_read(i, c, _, _) if {
	contains(i.name, "[]")
	some side in _m_tally_parts(c)
	p := side[_basic_form(side)]
	is_array(p)
	_walked_path_read({"name": _m_aliased(i.name)}, _m_aliased(_input_name(p)))
}

_tally_own_read(i, c, _, _) if {
	contains(i.name, " of ")
	some side in _m_sides(c)
	i.name == side.kept.name
}

_tally_own_read(i, c, _, items) if {
	items != []
	some side in _m_tally_parts(c)
	not side.member
	p := side[_basic_form(side)]
	is_array(p)
	_m_aliased(i.name) == _m_aliased(_input_name(p))
}

_tally_own_read(i, c, _, _) if {
	is_array(i.value)
	not contains(i.name, "[]")
	some side in _m_tally_parts(c)
	side.member == true
	p := side[_basic_form(side)]
	is_array(p)
	_m_aliased(i.name) == _m_aliased(_input_name(p))
}

_sentence_walked_read(x, c) if {
	_walks(c)
	c.op != "for"
	_walked_path_read(x, _m_aliased(_walked_name(c.path)))
}

_sentence_walked_read(x, c) if {
	contains(x.name, "[]")
	some side in _m_tally_parts(c)
	p := side[_basic_form(side)]
	is_array(p)
	_walked_path_read(x, _m_aliased(_input_name(p)))
}

_tally_own_read(i, c, _, _) if {
	contains(i.name, " named by ")
	i.value == []
	some side in _m_tally_parts(c)
	p := side[_basic_form(side)]
	is_array(p)
	_m_aliased(i.name) == _m_aliased(_input_name(p))
}

_tally_own_read(i, c, names, _) if {
	names != set()
	i.value == []
	some side in _m_tally_parts(c)
	p := side[_basic_form(side)]
	is_array(p)
	_m_aliased(i.name) == _m_aliased(_input_name(p))
}

_tally_said_rest(said, names) := said.message if count(names) == 0

else := concat(_said_joint(said), [c.text | some c in _said_clauses(said); not c.name in names])

_tally_list_names(check) := {_m_aliased(_input_name(array.slice(p, 0, i))) |
	some side in _m_tally_parts(check)
	p := side[_basic_form(side)]
	is_array(p)
	some i in numbers.range(1, count(p))
	every seg in array.slice(p, 0, i) {
		is_string(seg)
	}
}

_tally_list_entries(row, at, lists, ins) := [] if count(lists) == 0

else := [_entry("list", c.name, cause, _tally_list_read(c.name, cause, row, ins, at), [], c.text) |
	some c in _tally_said_lists(row, lists)
	cause := _tally_clause_cause(c)
]

_tally_said_lists(said, lists) := [c | some c in _said_clauses(said); c.name in lists]

_said_clauses(said) := object.get(said, "ergo/clauses", [])

_said_joint(said) := object.get(said, "ergo/joint", "; ")

_said_of(x) := {"message": x.message, "ergo/clauses": _said_clauses(x), "ergo/joint": _said_joint(x)}

_for_text_said(m) := {"message": m, "ergo/clauses": [_for_text_clause(c, _m_and_parts(c)) | some c in cs.clauses], "ergo/joint": cs.joint} if cs := _tally_clauses(m)

_for_text_clause(c, ps) := {"kind": _for_clause_kind(ps), "name": _m_list_name(c), "cause": _clause_cause(c), "text": c, "said": [], "ergo/parts": ps}

_for_clause_kind(ps) := "more" if {
	some p in ps
	_m_more_clause(p)
} else := "list"

_tally_clauses(m) := {"clauses": ps, "joint": "; "} if {
	ps := _m_top_split(m, "; ")
	count(ps) > 1
} else := {"clauses": _m_and_parts(m), "joint": ", and "}

_m_and_parts(t) := _m_top_split(t, ", and ")

_clause_cause(c) := "absent" if endswith(c, " is missing")

_clause_cause(c) := "null" if endswith(c, " is null")

_clause_cause(c) := "unusable" if {
	not endswith(c, " is missing")
	not endswith(c, " is null")
}

_tally_clause_cause(c) := c.cause if c.cause in {"absent", "null"}

else := "unusable"

_tally_keyed_list_names(check, subj) := {_m_aliased(_input_name(array.concat(array.slice(p, 0, i), [k]))) |
	some side in _m_tally_parts(check)
	p := side[_basic_form(side)]
	is_array(p)
	some i, seg in p
	i > 0
	is_object(seg)
	every s in array.slice(p, 0, i) {
		is_string(s)
	}
	k := _m_step_key(subj, seg)
}

_tally_list_read(n, cause, row, ins, at) := [object.union(x, {"outcome": cause}) | some x in _key_base_entries(object.get(row, "ergo/key_bases", []), at); x.name == n] if {
	some b in object.get(row, "ergo/key_bases", [])
	b.input.name == n
} else := [object.union(object.remove(x, _input_stash_keys), {"outcome": cause, "value": _list_stop_value(row["ergo/subj"], p, cause, x.value)}) | some x in _anchored_all([_path_input(row["ergo/subj"], p)], at)] if {
	ps := _tally_list_paths(object.get(row, "ergo/check", null), n)
	count(ps) > 0
	p := ps[count(ps) - 1]
} else := [object.union(object.remove(x, _input_stash_keys), {"outcome": cause}) | some x in _anchored_all([_path_input(row["ergo/subj"], p)], at)] if {
	some p in _tally_keyed_list_paths(object.get(row, "ergo/check", null), row["ergo/subj"], n)
} else := [object.union(x, {"outcome": cause}) | some x in ins; x.name == n]

_list_stop_value(subj, p, cause, v) := vs[count(vs) - 1] if {
	cause == "unusable"
	v == null
	vs := [x | some i in numbers.range(1, count(p) - 1); x := _value_at(subj, array.slice(p, 0, i)); x != null]
	count(vs) > 0
} else := v

_tally_keyed_list_paths(check, subj, n) := [q |
	some side in _m_tally_parts(check)
	p := side[_basic_form(side)]
	is_array(p)
	some i, seg in p
	i > 0
	is_object(seg)
	k := _m_step_key(subj, seg)
	q := array.concat(array.slice(p, 0, i), [k])
	_m_aliased(_input_name(q)) == n
]

_tally_unkeyed_lists(check, subj) := _tally_unkeyed_list_names(check, subj) if contains(object.get(check, "expression", ""), " named by ")

else := set()

_tally_unkeyed_list_names(check, subj) := {_m_aliased(_input_name(p)) |
	some side in _m_tally_parts(check)
	p := side[_basic_form(side)]
	_tally_unkeyed_field(p, subj)
}

_tally_unkeyed_field(p, subj) if {
	is_array(p)
	some i, seg in p
	i > 0
	_field_step(seg)
	every s in array.slice(p, 0, i) {
		is_string(s)
	}
	not _m_step_key(subj, seg)
}

_tally_list_paths(c, n) := [q |
	some side in _m_tally_parts(c)
	path := side[_basic_form(side)]
	is_array(path)
	some i in numbers.range(1, count(path))
	q := array.slice(path, 0, i)
	_m_aliased(_input_name(q)) == n
]

_row_failures(row, at, where, _) := [_tallied_entry(
	_policy_entry(
		"assertion",
		fa.assertion,
		fa.cause,
		_sentence_inputs(where.check.checks[fa.at], fa, at, row["ergo/texts"][k]),
		[],
		row["ergo/texts"][k],
		[_assertion_at(where, null, fa.at)],
	),
	row["ergo/text_said"][k], where.check.checks[fa.at], fa, at, where, row,
) |
	some k, fa in row.failed_assertions
] if _all_of_run(where.check)

_scoped_walk_outcome(c, req, subj, op) := o if {
	op != "for"
	_scoped(req)
	s := _scope_of(req, subj)
	r := _keyed_rooted(_for_said(_check_outcome(c, subj, "")), c, subj) with input as s
	o := object.union(r, {"inputs": _tagged(r.inputs, c, req, subj)}) with input as s
} else := _keyed_rooted(_for_said(_check_outcome(c, subj, "")), c, subj)

_tallied_entry(e, said, c, o, at, where, row) := object.union(e, {"inputs": x.inputs, "failures": x.failures, "message": x.message}) if {
	_walks(c)
	c.op != "for"
	_ = [o, said]
	raw := _scoped_walk_outcome(c, row["ergo/req"], row["ergo/subj"], where.check.op)
	raw.passed == false
	wrow := object.union(_anchored(raw, at), {"ergo/subj": row["ergo/subj"], "ergo/req": row["ergo/req"]})
	x := _walk_assertion_entry(wrow, at, object.union(where, {"check": object.union(c, {"expression": e.name}), "ats": {"": e.locations}}), _with_outcomes(wrow.inputs))
} else := object.union(e, {"inputs": [i | some i in e.inputs; not i.name in names; not _item_input(i, lists); not _tally_own_read(i, c, names, items)], "failures": array.concat(ls, items), "message": _tally_rest_of(said, names, texts)}) if {
	not _walks(c)
	count(_m_tally_parts(c)) > 0
	subj := row["ergo/subj"]
	mc := _sub_mcheck(where, c, row)
	lists := _tally_list_names(c) | _tally_keyed_list_names(c, subj)
	ls := _tally_list_entries(object.union(_said_of(said), {"ergo/key_bases": object.get(o, "key_bases", []), "ergo/subj": subj, "ergo/req": row["ergo/req"], "ergo/check": mc}), at, lists, e.inputs)
	names := {x.name | some x in ls}
	items := _tally_item_parts(mc, subj, o.cause, at, said)
	texts := _tally_item_texts(mc, subj, o.cause, said)
	count(names) + count(items) > 0
} else := object.union(e, {"inputs": [i | some i in e.inputs; not _item_input(i, lists); not _tally_own_read(i, c, set(), [])]}) if {
	not _walks(c)
	count(_m_tally_parts(c)) > 0
	lists := _tally_list_names(c)
}

else := e

_row_failures(row, at, where, _) := [_policy_entry(
	"option",
	nm,
	_group_cause({row["ergo/outs"][i].line | some i, n in where.check.option_of; n == nm}),
	[],
	[_option_assertion(row, at, where, nm, i) | some i, n in where.check.option_of; n == nm; row["ergo/outs"][i].line != "satisfied"],
	"",
	[where.option_ats[nm]],
) |
	some nm in sort({n | some n in where.check.option_of})
] if _any_of_run(where.check)

_option_assertion(row, at, where, nm, i) := _tallied_entry(
	_policy_entry(
		"assertion",
		where.check.assertions[i],
		row["ergo/outs"][i].cause,
		_sentence_inputs(where.check.checks[i], row["ergo/outs"][i], at, row["ergo/texts"][i]),
		[],
		row["ergo/texts"][i],
		[_assertion_at(where, nm, count([j | some j, n in array.slice(where.check.option_of, 0, i); n == nm]))],
	),
	row["ergo/text_said"][i], where.check.checks[i], row["ergo/outs"][i], at, where, row,
)

_row_failures(row, at, where, ins) := [_walk_assertion_entry(row, at, where, ins)] if {
	_walks(where.check)
	where.check.op != "for"
}

_walk_assertion_entry(row, at, where, ins) := _policy_entry(
	"assertion",
	where.check.expression,
	row.cause,
	_once(array.concat(array.concat(array.concat([ins[j] | some j, i in row.inputs; not _item_input(i, lists); not _walked_path_read(i, wname); not _kept_field_input(i, where.check)], _key_flaw_entries(where.check.path)), _walk_cond_ref_entries(_walk_cond_refs(where.check), row.inputs)), _walk_param_entries(where.check, row.inputs))),
	array.concat([_keyed_walk_entry(x, where.check, row) | some x in entries], flaws),
	_walk_rest([m | some m in _once(array.concat(object.get(row, "ergo/own", [row.message]), _walk_root_texts(row, clauses))); not m in {e.message | some e in kls}], {e.name | some e in flaws}),
	[_assertion_at(where, null, 0)],
) if {
	clauses := object.get(row, "ergo/texts", [])
	lists := {_list_base(f.item) | some f in row.failed_items}
	kls := _key_list_parts(row, at)
	entries := array.concat(_walk_entries(row, _walk_owned_texts(row, clauses), at), kls)
	wname := _m_aliased(_walked_name(where.check.path))
	flaws := _walk_flaw_lists(row, at, where.check, entries)
}

_walk_rest(texts, names) := concat("; ", [t | some t in texts; not _m_list_name(t) in names])

_keyed_walk_entry(x, check, row) := object.union(x, {"inputs": reads}) if {
	x.kind == "item"
	x.failures == []
	some c in object.get(check, "whose", [])
	some s in _walk_sides_paths(c)
	is_array(s[0])
	_walk_outside(s[0])
	_item_keyed(s[0])
	every seg in check.path {
		is_string(seg)
	}
	some i in x.inputs
	i.name == _input_name(_as_subject_part(s[0]))
	_keyed_base_fine(s[0], row["ergo/subj"])
	n := to_number(trim_prefix(split(x.name, " of ")[0], "item "))
	ip := array.concat(check.path, [n - 1])
	reads := [r | some d in check.whose; some y in _walk_sides_paths(d); is_array(y[0]); some r in _keyed_walk_side_reads(x, y[0], ip)]
} else := x

_keyed_walk_side_reads(x, p, ip) := array.concat([i | some i in x.inputs; i.name == _input_name(_as_subject_part(p))], [_walk_item_read(x, [_fk(seg)], ip, true) | some seg in p; _item_key_step(seg)]) if {
	_walk_outside(p)
	_item_keyed(p)
} else := [] if _walk_outside(p)

else := [_walk_item_read(x, q, ip, false) | some q in _tally_item_paths(p)]

_walk_item_read(x, q, ip, key) := {"name": _input_name(array.concat(ip, q)), "value": _tally_read_value(x.value, q), "locations": [_pointer(x.locations[0], x.value, q)], "outcome": _walk_item_outcome(x.value, q, key)}

_walk_item_outcome(v, q, true) := _key_read_outcome(_probe(v, q))

_walk_item_outcome(v, q, false) := _tally_read_outcome(v, q, "usable")

_walk_flaw_lists(row, at, check, entries) := [_entry("list", n, cause, [object.union(object.remove(x, _input_stash_keys), {"value": _flaw_list_value(cause, x.value), "outcome": _key_list_outcome(cause)}) | some x in _anchored_all([_path_input(subj, p)], at)], [], c) |
	some h in object.get(row, "ergo/heads", [])
	is_string(h.name)
	n := _m_aliased(h.name)
	some k in numbers.range(1, count(check.path))
	p := array.slice(check.path, 0, k)
	every seg in p {
		_plain_or_field_step(seg)
	}
	_m_aliased(_input_name(p)) == n
	cause := h.cause
	c := _m_aliased(h.text)
] if {
	entries == []
	is_array(check.path)
	subj := _flaw_list_subject(row, check.path)
} else := []

_plain_or_field_step(seg) if is_string(seg)

_plain_or_field_step(seg) if _field_step(seg)

_flaw_list_subject(row, path) := row["ergo/subj"] if _ = path

else := null if path[0] in {"$$input", "$$params"}

_flaw_list_value(cause, _) := null if cause in _no_value_states

_flaw_list_value(cause, v) := v if not cause in _no_value_states

_walked_name(path) := _input_name(path) if is_array(path)

else := ""

_walked_path_read(i, name) if replace(i.name, "[]", "") == name

_kept_field_input(i, check) if i.name == check.field.name

_walk_param_entries(check, inputs) := [x |
	some x in _with_outcomes(_once([_path_input(null, p) | walk(object.get(check, "check", {}), [_, p]); is_array(p); count(p) > 0; p[0] == "$$params"]))
	not x.name in {i.name | some i in inputs}
]

_check_key_ref_entries(check, inputs, cause, said) := _check_key_refs(check, inputs) if {
	cause in _value_fault_causes
} else := [x | some x in _check_key_refs(check, inputs); contains(said, _for_key_text(x, x.outcome))] if {
	cause == "not_an_object"
} else := []

_check_key_refs(check, inputs) := [x |
	some x in _key_flaw_entries(_once([seg |
		walk(check, [_, p])
		is_array(p)
		count(p) > 1
		is_string(p[0])
		some k, seg in p
		k > 0
		_is_ref(seg)
	]))
	not x.name in {i.name | some i in inputs}
]

_key_base_entries(bases, at) := _anchored_all([object.union(object.remove(x.input, _input_stash_keys), {"outcome": _key_list_outcome(x.cause)}) | some x in bases], at)

_sentence_inputs(c, o, at, said) := _with_key_bases(array.concat(array.concat(_with_outcomes(_anchored_inputs(o.inputs, at)), _sentence_ref_entries(c, o.inputs)), _sentence_key_entries(c, o, said)), o.key_bases, at)

_with_key_bases(ins, bases, at) := array.concat(ins, [x | some x in _key_base_entries(bases, at); not x.name in {i.name | some i in ins}])

_sentence_key_entries(c, o, said) := _check_key_ref_entries(c, o.inputs, o.cause, said) if not _walks(c)

else := []

_sentence_ref_entries(c, inputs) := _walk_cond_ref_entries(_walk_cond_refs(c), inputs) if {
	_walks(c)
	c.op != "for"
} else := []

_walk_cond_refs(c) := _check_refs(conds) if {
	conds := array.concat([c.check], c.whose)
	some d in conds
	_cond_may_ref(d)
} else := set()

_cond_may_ref(d) if {
	some k, v in d
	k != "path"
	is_object(v)
}

_cond_may_ref(d) if {
	some k, v in d
	k != "path"
	is_array(v)
}

_walk_cond_ref_entries(refs, inputs) := [] if count(refs) == 0

else := [x |
	some x in _with_outcomes(_ref_read_entries(refs))
	not x.name in {i.name | some i in inputs}
]

_item_input(i, lists) if {
	contains(i.name, "[]")
	substring(i.name, 0, indexof(i.name, "[]")) in lists
}

_list_base(name) := substring(n, 0, indexof(n, "[")) if {
	n := _unitemed(name)
	contains(n, "[")
} else := _unitemed(name)

_unitemed(name) := p[1] if p := _item_parts(name)

else := name

_walk_entries(_, [], _) := []

_walk_owned_texts(row, clauses) := [_walk_owned_text(row, k, c) | some k, c in clauses]

_walk_owned_text(row, k, c) := "" if _walk_root_clause(row, k, c)

else := c.text

_walk_root_texts(row, clauses) := [c.text | some k, c in clauses; _walk_root_clause(row, k, c)]

_walk_root_clause(row, k, c) if {
	c.text != ""
	c.kind != "item"
	_walk_kind(row.failed_items[k].item) == "item"
}

_walk_entries(row, texts, at) := _nested_items([_leveled(_walk_entry(row, texts, name, at), row, name, at) |
	some k, f in row.failed_items
	name := f.item
	not name in [g.item | some g in array.slice(row.failed_items, 0, k)]
	_said_for(row, texts, name)
]) if texts != []

_said_for(row, texts, name) if {
	some k, f in row.failed_items
	f.item == name
	texts[k] != ""
}

_leveled(e, row, name, at) := _leveled_by(e, _item_levels_of(row, name), at)

_leveled_by(e, levels, at) := object.union(e, {
	"name": names[count(levels)],
	"message": _level_text(e.message, _level_said(e.kind, names)),
	"ergo/levels": [object.union(_anchored_all([lv], at)[0], {"name": names[j]}) | some j, lv in levels],
}) if {
	count(levels) > 0
	count(levels) < 4
	names := _level_names(e.name, count(levels))
	count(names) == count(levels) + 1
} else := e

_level_said("item", names) := names

_level_said("list", names) := array.slice(names, 0, count(names) - 1)

_level_text(text, names) := substring(text, count(p) + 2, -1) if {
	p := concat(": ", names)
	startswith(text, concat("", [p, ": "]))
} else := substring(text, count(p) + 2, -1) if {
	p := concat(": ", array.slice(names, 0, count(names) - 1))
	startswith(text, concat("", [p, ": "]))
} else := _entry_text(text, names[count(names) - 1])

_item_levels_of(row, name) := ls[0] if {
	ls := [x | some f in row.failed_items; f.item == name; x := f["ergo/item"].levels]
	count(ls) > 0
} else := []

_level_names(name, m) := array.concat(_outer_level_names(b, m), [concat("", [p[0], " of ", _level_field(b.fields[m])])]) if {
	p := _item_parts(name)
	b := _level_bits(p[1], m)
}

_level_names(name, m) := array.concat(_outer_level_names(b, m), [b.fields[m]]) if {
	_walk_kind(name) == "list"
	b := _level_bits(name, m)
}

_outer_level_names(b, m) := [concat("", ["item ", format_int(to_number(b.idx[j + 1]) + 1, 10), " of ", _level_field(b.fields[j])]) | some j in numbers.range(0, m - 1)]

_level_field(field) := "it" if field == ""

else := field

_level_bits(path, m) := {"idx": idx, "fields": fields} if {
	pieces := split(path, "[")
	count(pieces) == m + 1
	idx := array.concat([""], [substring(p, 0, indexof(p, "]")) | some p in array.slice(pieces, 1, count(pieces))])
	every j in numbers.range(1, m) {
		regex.match(`^[0-9]+$`, idx[j])
	}
	fields := array.concat([pieces[0]], [trim_prefix(substring(p, indexof(p, "]") + 1, -1), ".") | some p in array.slice(pieces, 1, count(pieces))])
}

_nested_items(es) := es if {
	every e in es {
		not _has_levels(e)
	}
} else := _nest_at0(es)

_has_levels(e) if _ = e["ergo/levels"]

_level_key(e, j) := e["ergo/levels"][j].name if count(object.get(e, "ergo/levels", [])) > j

else := concat("", ["\u0000", e.name])

_first_of_key(es, k, j) if {
	key := _level_key(es[k], j)
	not key in [_level_key(x, j) | some x in array.slice(es, 0, k)]
}

_level_group(lv, kids) := {"kind": "item", "name": lv.name, "cause": _worst_or_value({c.cause | some c in kids}), "inputs": [], "failures": kids, "message": "", "value": lv.value, "locations": lv.locations}

_level_leaf(e) := object.remove(e, ["ergo/levels"])

_nest_at0(es) := [_nest_node0(es, k) | some k, _ in es; _first_of_key(es, k, 0)]

_nest_node0(es, k) := _level_group(es[k]["ergo/levels"][0], _nest_at1([x | some x in es; _level_key(x, 0) == _level_key(es[k], 0)])) if count(object.get(es[k], "ergo/levels", [])) > 0

else := _level_leaf(es[k])

_nest_at1(es) := [_nest_node1(es, k) | some k, _ in es; _first_of_key(es, k, 1)]

_nest_node1(es, k) := _level_group(es[k]["ergo/levels"][1], _nest_at2([x | some x in es; _level_key(x, 1) == _level_key(es[k], 1)])) if count(object.get(es[k], "ergo/levels", [])) > 1

else := _level_leaf(es[k])

_nest_at2(es) := [_nest_node2(es, k) | some k, _ in es; _first_of_key(es, k, 2)]

_nest_node2(es, k) := _level_group(es[k]["ergo/levels"][2], [_level_leaf(x) | some x in es; _level_key(x, 2) == _level_key(es[k], 2)]) if count(object.get(es[k], "ergo/levels", [])) > 2

else := _level_leaf(es[k])

_walk_entry(row, texts, name, at) := object.union(
	_entry(
		_walk_kind(name),
		name,
		_worst_or_value({f.cause | some f in row.failed_items; f.item == name}),
		[r | some f in row.failed_items; f.item == name; some r in _walk_reads(f, name)],
		[],
		concat("; ", _once([_entry_text(texts[k], name) | some k, f in row.failed_items; f.item == name; texts[k] != ""])),
	),
	_item_seen(row, name, at),
)

_walk_reads(f, name) := [_item_read(f)] if _reads_inside(f, name)

else := [object.union(_item_read(f), {"name": n})] if n := f["ergo/read"]

else := []

_reads_inside(f, name) if f.path != name

_reads_inside(_, name) if _walk_kind(name) == "list"

_item_seen(row, name, at) := {"value": item.value, "locations": _anchored_all([item], at)[0].locations} if {
	_walk_kind(name) == "item"
	some f in row.failed_items
	f.item == name
	item := f["ergo/item"]
	is_object(item)
} else := {"value": f.value, "locations": _anchored_all([f], at)[0].locations} if {
	_walk_kind(name) == "item"
	f := [g | some g in row.failed_items; g.item == name][0]
} else := {}

_item_read(f) := {"name": f.path, "value": f.value, "locations": f.locations, "outcome": object.get(f, "ergo/read_outcome", _item_outcome(f.cause, f.value))}

_item_outcome(cause, value) := cause if cause in _failed_read_states

else := "usable" if value != null

else := "null"

_sorted_item_text(texts, name) := concat("; ", [_entry_text(m, name) | some m in texts; startswith(m, concat("", [name, ": "]))]) if {
	some m in texts
	startswith(m, concat("", [name, ": "]))
} else := concat("; ", texts)

_entry_text(text, name) := substring(text, count(name) + 2, -1) if startswith(text, concat("", [name, ": "]))

else := text

_where(req_name, name, check) := object.union(w, {
	"ats": object.union({"": a | a := _assertion_ats(w, null)}, {nm: a | some nm in _option_names(check); a := _assertion_ats(w, nm)}),
	"option_ats": {nm: _option_at(w, nm) | some nm in _option_names(check)},
	"unfit": _unfit_refs(check),
	"text_lists": _text_list_names(check),
}) if w := {"check": check, "req": req_name, "name": name}

_text_list_names(check) := ({n |
	walk(check, [_, x])
	is_object(x)
	x.ignoring
	n := _text_list_name(x)
} | {n |
	walk(check, [_, x])
	is_object(x)
	x.ignoring
	n := _text_part_list_name(x)
}) | {trim_prefix(n, "$") |
	walk(check, [_, x])
	is_object(x)
	x.ignoring
	_alias_start(x.right)
	n := _text_list_name(x)
}

_text_list_name(x) := _ref_label(x.values.ref) if {
	x.op in _membership_ops
	_is_ref(x.values)
}

_text_list_name(x) := _input_name(_as_subject_part(x.right)) if {
	x.op == "compare"
	x.cmp in _membership_ops
	is_array(x.right)
}

_text_part_list_name(x) := n if {
	x.op == "compare"
	x.cmp in _membership_ops
	_part_start(x.right)
	count(x.right) > 1
	n := _input_name(array.slice(x.right, 1, count(x.right)))
	shown := _input_name(_as_subject_part(x.right))
	shown != n
	not endswith(shown, concat("", [".", n]))
}

_option_names(check) := {n | some n in check.option_of}

_assertion_ats(where, option) := [concat("", [x]) | some x in _lines_at(lines, n)] if {
	lines := _written_lines(where, option)
	n := _assertion_count(where, option)
}

_assertion_at(where, null, k) := where.ats[""][k]

_assertion_at(where, option, k) := where.ats[option][k] if option != null

_condition_of(req, name, c) := object.union({"expression": e | e := _expression_of(c)}, object.union({"at": a | a := _condition_at(req, name)}, {"unfit": _unfit_refs(c), "text_lists": _text_list_names(c)}))

_option_at(where, nm) := _joined("$policy:", ["requirements", where.req, "checks", where.name, "any_of", nm])

_written_check(where) := object.get(_written_requirements, [where.req, "checks", where.name], null)

default _written_requirements := {}

_written_requirements := data.ergo_written

_written_lines(where, null) := {"at": _joined("$policy:", ["requirements", where.req, "checks", where.name]), "lines": w, "list": false} if {
	w := _written_check(where)
	is_string(w)
}

_written_lines(where, null) := {"at": _joined("$policy:", ["requirements", where.req, "checks", where.name, "assert"]), "lines": w.assert, "list": is_array(w.assert)} if {
	w := _written_check(where)
	is_object(w)
}

_written_lines(where, nm) := {"at": _joined("$policy:", ["requirements", where.req, "checks", where.name, "any_of", nm]), "lines": w.any_of[nm], "list": is_array(w.any_of[nm])} if {
	nm != null
	w := _written_check(where)
}

_assertion_count(where, null) := count(where.check.assertions) if "assertions" in object.keys(where.check)

else := 1

_assertion_count(where, nm) := count([n | some n in where.check.option_of; n == nm]) if nm != null

_lines_at(lines, n) := [lines.at | some _ in numbers.range(1, n)] if {
	not lines.list
	n == 1
}

_lines_at(lines, n) := [concat("", [lines.at, "#", format_int(k, 10)]) | some k in numbers.range(1, n)] if {
	not lines.list
	n > 1
}

_lines_at(lines, n) := [_joined(lines.at, [j]) | some j, _ in lines.lines] if {
	lines.list
	count(lines.lines) == n
}

_lines_at(lines, n) := [_line_mark(lines.at, j, counts[j], k) | some j, _ in lines.lines; some k in numbers.range(1, counts[j])] if {
	lines.list
	count(lines.lines) != n
	counts := [count(object.get(_sentence(line), "assertions", [line])) | some line in lines.lines]
}

_line_mark(at, j, 1, _) := _joined(at, [j])

_line_mark(at, j, c, k) := concat("", [_joined(at, [j]), "#", format_int(k, 10)]) if c > 1

_parted_applies(row, _, _, _, _, _) := _passed_row(row) if row.passed == true

_parted_applies(row, at, evals, req, conds, subj) := object.union(object.remove(row, _row_stash_keys), {
	"inputs": ins,
	"failures": _applies_entries(row, at, evals, req, conds, ins, subj),
}) if {
	row.passed == false
	ins := _applies_outcomes(_with_outcomes(row.inputs), _applies_said(row, evals), req)
}

_applies_said(row, evals) := object.union(row, object.remove(_said_of(e), ["message"])) if {
	count(evals) == 1
	some e in evals
} else := row

_applies_outcomes(ins, row, req) := _tally_outcomes(ins, row, c) if {
	not "failed_items" in object.keys(row)
	cs := [x | some _, x in _applies_to_of(req)]
	count(cs) == 1
	c := cs[0]
} else := ins

_applies_entries(row, at, evals, req, conds, ins, subj) := [_walk_assertion_entry(
	object.union(row, {"cause": e.assertion_cause, "ergo/own": object.get(e, "ergo/own", [row.message]), "ergo/texts": object.get(e, "ergo/texts", []), "ergo/heads": object.get(e, "ergo/heads", [])}),
	at,
	{"check": object.union(_applies_to_of(req)[name], {"expression": conds[name].expression}), "ats": {"": [conds[name].at]}, "subj": subj},
	ins,
)] if {
	count(evals) == 1
	some name, e in evals
	"failed_items" in object.keys(row)
}

_applies_entries(row, at, evals, req, conds, ins, subj) := [_policy_entry(
	"assertion",
	conds[name].expression,
	e.assertion_cause,
	[i | some i in ins; not i.name in names; not _item_input(i, lists); not _tally_own_read(i, c, names, items)],
	array.concat(ls, items),
	_tally_rest_of(said, names, texts),
	[conds[name].at],
)] if {
	count(evals) == 1
	some name, e in evals
	not "failed_items" in object.keys(row)
	c := _applies_to_of(req)[name]
	lists := _tally_list_names(c)
	said := object.union(row, object.remove(_said_of(e), ["message"]))
	ls := _subj_tally_lists(said, at, lists, ins, subj, c)
	names := {x.name | some x in ls}
	items := _gated_tally_parts(c, conds[name].expression, subj, e.assertion_cause, at, said)
	texts := _gated_tally_texts(c, conds[name].expression, subj, e.assertion_cause, said)
}

_applies_entries(_, at, evals, req, conds, _, subj) := [_applies_cond_entry(evals[name], _applies_to_of(req)[name], conds[name], texts[k], at, subj) |
	some k, name in failed
] if {
	count(evals) > 1
	failed := [n | some n in _applies_to_names(req); evals[n].assertion_cause != "satisfied"]
	texts := [evals[n].message | some n in failed]
}

_applies_cond_entry(e, c, cond, text, at, subj) := _walk_assertion_entry(
	{"inputs": _anchored_all(e.inputs, at), "failed_items": [_anchored_failed(f, at) | some f in e.failed_items], "message": text, "cause": e.assertion_cause, "ergo/own": object.get(e, "ergo/own", [text]), "ergo/texts": object.get(e, "ergo/texts", []), "ergo/heads": object.get(e, "ergo/heads", [])},
	at,
	{"check": object.union(c, {"expression": cond.expression}), "ats": {"": [cond.at]}, "subj": subj},
	_with_outcomes(_anchored_all(e.inputs, at)),
) if {
	"failed_items" in object.keys(e)
	_walks(c)
} else := _policy_entry(
	"assertion",
	cond.expression,
	e.assertion_cause,
	[i | some i in _with_outcomes(_anchored_inputs(e.inputs, at)); not _item_input(i, _tally_list_names(c)); not i.name in names; not _tally_own_read(i, c, names, items)],
	array.concat(ls, items),
	_tally_rest_of(said, names, texts),
	[cond.at],
) if {
	lists := _tally_list_names(c)
	said := object.union(_said_of(e), {"message": text})
	ls := _subj_tally_lists(said, at, lists, _with_outcomes(_anchored_inputs(e.inputs, at)), subj, c)
	names := {x.name | some x in ls}
	items := _gated_tally_parts(c, cond.expression, subj, e.assertion_cause, at, said)
	texts := _gated_tally_texts(c, cond.expression, subj, e.assertion_cause, said)
}

_condition_at(req, name) := _joined("$policy:", ["subjects", owner, "from"]) if {
	owner := _resolution_of(req).filter_owners[name]
	count([n | some n, o in _resolution_of(req).filter_owners; o == owner]) == 1
} else := concat("", [_joined("$policy:", ["subjects", owner, "from"]), "#", format_int(k + 1, 10)]) if {
	owner := _resolution_of(req).filter_owners[name]
	some k, n in sort([n | some n, o in _resolution_of(req).filter_owners; o == owner])
	n == name
}

_whose_reads(whose, f) := [r |
	is_object(f.value)
	some c in whose
	some x in _walk_sides_paths(c)
	p := x[0]
	is_array(p)
	not _walk_outside(p)
	r := _whose_read(c, p, f, _read_state(f.value, p))
] if _walk_kind(f.item) == "item"

_parted_in(raw, at, where) := _said_outcomes(_parted_in_of(raw, at, where))

_parted_in_of(raw, at, where) := p if {
	raw.passed == false
	count(where.unfit) + count(where.text_lists) > 0
	p := _parted(raw, at, where) with data.ergo_unfit as where.unfit with data.ergo_text_lists as where.text_lists
} else := _parted(raw, at, where)

_said_outcomes(row) := row if row.passed == true

else := _said_outcomes_of(_unled_dropped(row))

_said_outcomes_of(row) := object.union(row, {
	"inputs": [_unfit_on_entry(i, unfit) | some i in _said_unusable(row.inputs, row.message)],
	"failures": fs,
}) if {
	fs := [_said_entry(e) | some e in row.failures]
	unfit := _entries_unfit(fs)
}

_entries_unfit(entries) := {[i.name, i.value, i.locations] |
	some e in entries
	some a in _entry_assertions(e)
	some i in a.inputs
	i.outcome == "unusable"
}

_entry_assertions(e) := [e] if e.kind == "assertion"

else := [a | some a in e.failures; a.kind == "assertion"] if e.kind == "option"

else := []

_unfit_on_entry(i, unfit) := object.union(i, {"outcome": "unusable"}) if {
	i.outcome == "usable"
	[i.name, i.value, i.locations] in unfit
} else := i

_unled_dropped(row) := object.union(row, {
	"message": concat("; ", [x | some x in ps; not endswith(x, ": ")]),
	"failures": [e | some e in row.failures; not _blank_item(e)],
}) if {
	_unled_said(row.message)
	ps := _m_top_split(row.message, "; ")
	some x in ps
	endswith(x, ": ")
} else := row

_unled_said(m) if contains(m, ": ; ")

_unled_said(m) if endswith(m, ": ")

_blank_item(e) if {
	e.kind == "item"
	e.message == ""
	e.failures == []
}

_said_entry(e) := object.union(e, {"failures": [_said_assertion(f) | some f in e.failures]}) if e.kind == "option"

else := _said_assertion(e)

_said_assertion(e) := object.union(e, {"inputs": _said_unusable(e.inputs, e.message)}) if e.kind == "assertion"

else := e

_said_unusable(ins, message) := ins if not contains(message, ", which isn't ")

else := [_said_input(i, names) | some i in ins] if {
	names := {_m_clause_name(c) | some p in _m_top_split(message, "; "); some c in _m_top_split(p, ", and "); _m_isnt_clause(c)}
}

_m_isnt_clause(c) if {
	ps := split(c, ", which isn't ")
	count(ps) > 1
	some k in numbers.range(1, count(ps) - 1)
	_clause_quotes_shut(concat(", which isn't ", array.slice(ps, 0, k)))
}

_said_input(i, names) := object.union(i, {"outcome": "unusable"}) if {
	i.outcome == "usable"
	i.name in names
} else := i

_unfit_refs(check) := {_ref_label(r) | some r in _listed_refs(check); _ref_use(check, r) == "unusable"}

_parted_applies_in(raw, at, evals, req, conds, subj) := p if {
	raw.passed == false
	unfit := {u | some n, _ in evals; some u in conds[n].unfit}
	lists := {u | some n, _ in evals; some u in conds[n].text_lists}
	count(unfit) + count(lists) > 0
	p := _parted_applies(raw, at, evals, req, conds, subj) with data.ergo_unfit as unfit with data.ergo_text_lists as lists
} else := _parted_applies(raw, at, evals, req, conds, subj)

_tally_item_parts(c, subj, cause, at, said) := _nested_items(_tally_one_per_item(array.concat(xs, _tally_keyed_extra(c, subj, at, said, xs)))) if {
	xs := _tally_item_records(c, subj, cause, at, said)
}

_tally_one_per_item(es) := [_tally_joined_item(e, [y | some y in es; _tally_same_item(y, e)]) |
	some k, e in es
	not _tally_item_before(es, k, e)
]

_tally_item_before(es, k, e) if {
	some j, y in es
	j < k
	_tally_same_item(y, e)
}

_tally_same_item(a, b) if {
	a.kind == "item"
	object.remove(a, ["message", "cause"]) == object.remove(b, ["message", "cause"])
}

_tally_joined_item(e, same) := e if count(same) < 2

else := object.union(e, {"message": concat("; ", _once([y.message | some y in same; y.message != ""])), "cause": _worst_of({y.cause | some y in same})})

_tally_keyed_extra(c, subj, at, said, xs) := [x |
	some f in _tally_keyed_found(c, subj, said)
	not f.clause.name in {y.name | some y in xs}
	x := _tally_leveled(_tally_item_entry(f.e, _tally_clause_cause(f.clause), f.clause.text, f.side, f.w, f.roots, subj), f.e.i, f.w, at)
]

_tally_keyed_found(c, subj, said) := [{"side": side, "w": w, "roots": roots, "e": e, "clause": clause} |
	is_object(c)
	mc := object.union(_m_with_sides(_m_walked(c, subj)), {"ergo/row": true})
	some side in _m_tally_parts(mc)
	_tally_outside_keyed(side, subj)
	f := _basic_form(side)
	every seg in side[f] {
		is_string(seg)
	}
	w := _tally_walk(subj, side)
	roots := _dotted_roots([side[f]])
	some clause in _said_clauses(said)
	clause.kind == "item"
	some e in w.items
	_m_item_name(e.i, roots) == clause.name
]

_tally_outside_keyed(side, subj) if {
	some d in object.get(side, "whose", [])
	some s in _walk_sides_paths(d)
	is_array(s[0])
	_walk_outside(s[0])
	_item_keyed(s[0])
	_keyed_base_fine(s[0], subj)
}

_tally_item_records(c, subj, cause, at, said) := [x |
	is_object(c)
	texts := _tally_said_texts(said)
	parts := _tally_said_parts(said)
	cut := _tally_cut(said)
	mc := object.union(_m_with_sides(_m_walked(c, subj)), {"ergo/row": true})
	some side in _m_tally_parts(mc)
	f := _basic_form(side)
	w := _tally_walk(subj, side)
	roots := _dotted_roots([side[f]])
	rs := _m_tally_records(subj, side, cause)
	some r0 in rs
	count(r0) == 3
	not _tally_root_said(r0, rs)
	r := _tally_unrooted(r0, texts)
	r != null
	_tally_said_in(_m_aliased(r[1]), parts, cut)
	x := _tally_record_entry(r, side, w, roots, at, subj)
]

_tally_unrooted(r, texts) := _tally_kept(r, lead, ps, [p | some p in ps; not p in texts]) if {
	head := _m_lead_of(r[1])
	head != ""
	lead := concat("", [head, ": "])
	startswith(r[1], lead)
	ps := _m_top_split(substring(r[1], count(lead), -1), "; ")
} else := r

_tally_kept(r, lead, ps, kept) := r if count(kept) == count(ps)

else := null if kept == []

else := [r[0], concat("", [lead, concat("; ", kept)]), r[2]]

_tally_record_entry([state, text, src], side, w, roots, at, subj) := _tally_leveled(_tally_item_entry(e, _m_src_cause(state), text, side, w, roots, subj), e.i, w, at) if {
	e := src.item
	_m_positions(e.i) != []
}

_tally_record_entry([state, text, src], _, w, roots, at, _) := _tally_leveled(object.union(_entry("item", _m_item_name(e.i, roots), _m_src_cause(state), [_tally_key_read(src, w)], [], text), {"value": e.iv, "locations": [_item_at(w, e)]}), e.i, w, at) if {
	e := src.key
	_m_positions(e.i) != []
}

_tally_record_entry([state, text, src], _, w, roots, at, _) := _tally_leveled(_entry("list", _m_item_name(x.path, roots), x.cause, [{"name": _input_name(x.path), "value": x.value, "locations": [x.at], "outcome": x.cause}], [], text), x.path, w, at) if {
	x := src.fail
	_m_positions(x.path) != []
	_ = state
}

_tally_key_read(src, w) := {"name": _input_name(array.concat(src.key.c, src.flaw.prefix)), "value": _key_list_value(src.flaw.value), "locations": [_item_read_at(w, src.key, array.concat(object.get(src.key, "r", []), src.flaw.prefix))], "outcome": _key_flaw_outcome(src.flaw, src.steps)}

_tally_item_entry(e, cause, text, side, w, roots, subj) := object.union(
	_entry("item", _m_item_name(e.i, roots), cause, _tally_item_reads(e, cause, side, w, text, subj), [], text),
	{"value": e.iv, "locations": [_item_at(w, e)]},
)

_tally_item_reads(e, cause, side, w, text, subj) := [{"name": _input_name(array.concat(e.c, ps[0])), "value": null, "locations": [_item_read_at(w, e, e.r)], "outcome": "not_an_object"}] if {
	e.r != []
	not _read_state(e.iv, e.r) in {"absent", "unusable"}
	not is_object(e.v)
	ps := _once([p | some c in object.get(side, "whose", []); some x in _walk_sides_paths(c); is_array(x[0]); some p in _tally_item_paths(x[0]); p != []; every step in p { is_string(step) }])
	ps != []
	_ = [cause, text, subj]
} else := [{"name": _input_name(e.c), "value": _walk_value(e.v, e, w), "locations": [_item_read_at(w, e, e.r)], "outcome": _tally_read_outcome(e.iv, e.r, cause)}] if {
	e.r != []
} else := rs if {
	rs := _keyed_item_reads(e, side, w, subj)
	rs != []
}

else := [{"name": _input_name(array.concat(e.i, p)), "value": _tally_read_value(e.iv, p), "locations": [_item_read_at(w, e, p)], "outcome": _tally_read_outcome(e.iv, p, _tally_said_cause(cause, ps, p, text))} |
	some p in ps
	not _tally_path_skipped(e, p, side)
] if {
	ps := _once([p | some c in object.get(side, "whose", []); some x in _walk_sides_paths(c); is_array(x[0]); some p in _tally_item_paths(x[0])])
	ps != []
	_ = text
} else := [{"name": _item_input_name(e.i), "value": e.iv, "locations": [_item_read_at(w, e, [])], "outcome": _tally_read_outcome(e.iv, [], cause)}]

_keyed_item_reads(e, side, w, subj) := [r |
	some c in object.get(side, "whose", [])
	some x in _walk_sides_paths(c)
	is_array(x[0])
	some r in _keyed_side_reads(e, x[0], w, subj)
] if {
	some c in object.get(side, "whose", [])
	some x in _walk_sides_paths(c)
	is_array(x[0])
	_walk_outside(x[0])
	_item_keyed(x[0])
	_keyed_base_fine(x[0], subj)
}

_keyed_base_fine(p, subj) if {
	shown := _as_subject_part(p)
	i := min({j | some j, seg in shown; _item_key_step(seg)})
	is_object(_value_at(subj, array.slice(shown, 0, i)))
}

_keyed_side_reads(e, p, w, subj) := array.concat([_keyed_outside_read(e, p, subj)], [_key_step_read(e, seg, w) | some seg in p; _item_key_step(seg)]) if {
	_walk_outside(p)
	_item_keyed(p)
} else := [] if _walk_outside(p)

else := [_plain_item_read_of(e, q, w) | some q in _tally_item_paths(p)]

_plain_item_read_of(e, q, w) := {"name": _input_name(array.concat(e.i, q)), "value": _tally_read_value(e.iv, q), "locations": [_item_read_at(w, e, q)], "outcome": _tally_read_outcome(e.iv, q, "usable")}

_key_step_read(e, seg, w) := {"name": _input_name(array.concat(e.i, [_fk(seg)])), "value": _tally_read_value(e.iv, [_fk(seg)]), "locations": [_item_read_at(w, e, [_fk(seg)])], "outcome": _key_read_outcome(_probe(e.iv, [_fk(seg)]))}

_key_read_outcome(v) := "usable" if is_string(v)

else := _key_state(v)

_keyed_outside_read(e, p, subj) := {"name": _input_name(_as_subject_part(p)), "value": null, "locations": [_unread_pointer(subj, base)], "outcome": _key_read_outcome(bad[0])} if {
	shown := _as_subject_part(p)
	bad := [v | some seg in shown; _item_key_step(seg); v := _probe(e.iv, [_fk(seg)]); not is_string(v)]
	bad != []
	i := min({j | some j, seg in shown; _item_key_step(seg)})
	base := array.slice(shown, 0, i)
} else := {"name": _input_name(_as_subject_part(p)), "value": _tally_read_value(_start_of(subj, resolved), array.slice(resolved, 1, count(resolved))), "locations": [_unread_pointer(subj, resolved)], "outcome": _outcome_word(_read_state(subj, resolved))} if {
	resolved := [_keyed_step(e, seg) | some seg in _as_subject_part(p)]
}

_keyed_step(e, seg) := _probe(e.iv, [_fk(seg)]) if _item_key_step(seg)

else := seg

_tally_item_paths(p) := array.concat([p | not _walk_outside(p)], [[_fk(seg)] | some seg in p; _item_key_step(seg)])

_item_key_step(seg) if {
	is_object(seg)
	object.keys(seg) == {"named_by_field"}
	not _from_root(seg)
}

_tally_read_value(v, p) := null if _probe(v, p) == _absent

else := _probe(v, p)

_tally_read_outcome(v, p, cause) := _outcome_word(s) if {
	s := _read_state(v, p)
	s != "value"
} else := _tally_value_outcome(cause)

_tally_path_skipped(e, p, side) if {
	some c in object.get(side, "whose", [])
	qs := [q | some x in _walk_sides_paths(c); is_array(x[0]); some q in _tally_item_paths(x[0])]
	some i, q in qs
	q == p
	some j, r in qs
	j < i
	_read_state(e.iv, r) in {"absent", "null", "not_an_object"}
}

_tally_said_cause(cause, ps, p, text) := cause if {
	count(ps) == 1
	_ = p
	_ = text
}

else := cause if {
	cause == "unusable"
	some c in _m_top_split(text, "; ")
	some d in _m_top_split(c, ", and ")
	_m_isnt_clause(d)
	_m_clause_name(_m_after_lead(_m_lead_of(d), d)) == _input_name(p)
} else := "usable"

_tally_value_outcome("unusable") := "unusable"

_tally_value_outcome(cause) := "usable" if cause != "unusable"

_tally_leveled(e, path, w, at) := object.union(e, object.union(
	{
		"name": names[count(names) - 1],
		"message": _tally_level_text(e.message, names),
		"inputs": _anchored_all(e.inputs, at),
	},
	_levels_key([_tally_level(path, idx[j], names[j], w, at) | some j, _ in array.slice(names, 0, count(names) - 1)]),
)) if {
	e.kind == "list"
	names := _m_quote_split(e.name, ": ")
	idx := [j | some j, step in path; is_number(step)]
} else := object.union(e, object.union(
	{
		"name": names[count(names) - 1],
		"message": _tally_level_text(e.message, names),
		"locations": _anchored_all([e], at)[0].locations,
		"inputs": _anchored_all(e.inputs, at),
	},
	_levels_key([_tally_level(path, idx[j], names[j], w, at) | some j, _ in array.slice(names, 0, count(names) - 1)]),
)) if {
	names := _m_quote_split(e.name, ": ")
	idx := [j | some j, step in path; is_number(step)]
}

_levels_key([]) := {}

_levels_key(lv) := {"ergo/levels": lv} if lv != []

_tally_level(path, k, name, w, at) := {"name": name, "value": _tally_read_value(w.trail[0].v, keys), "locations": _anchored_all([{"locations": [_pointer(w.trail[0].a, w.trail[0].v, keys)]}], at)[0].locations} if {
	keys := array.slice(path, count(w.trail[0].c), k + 1)
}

_tally_level_text(text, names) := _entry_text(rest, names[count(names) - 1]) if {
	count(names) > 1
	p := concat("", [concat(": ", array.slice(names, 0, count(names) - 1)), ": "])
	startswith(text, p)
	rest := substring(text, count(p), -1)
} else := _entry_text(text, names[0])

_item_input_name(p) := _with_dot(_steps_name(p), _dot_kept(p)) if _has_parents

else := _steps_name(p)

_with_row_part(x, ins) := object.union(x, {"part": ps[0]}) if {
	not x.part
	ps := [i.part | some i in ins; i.name == x.name; i.part]
	count(ps) > 0
} else := x

_described(check) := {"expression": _expression_of(check)} if not is_object(check)

_chain_part(req) if data.ergo_subject_sentences.from_parts[req.subject]

_chain_part_name(req) := concat("", [_s_parent_key(data.ergo_subject_sentences.chains[req.subject]), ".", _s_key_text(alias), _tail_after_part(req, alias)]) if alias := data.ergo_subject_sentences.from_parts[req.subject]

_tail_after_part(req, alias) := concat("", [_step_name(i + 2, rest[i]) | some i in _names(rest)]) if {
	rest := array.slice(_from_of(req), count(data.ergo_subject_sentences.parts[data.ergo_subject_sentences.chains[req.subject]][alias].from.path), count(_from_of(req)))
}

_matching_count_name(req) := concat("", ["count(matching(", _from_text(req), "))"])

_from_text(req) := concat("", [_every_word(req), _with_from_dot(req, _from_name(_from_path(req)))]) if {
	_from_well_formed(req)
	_from_path(req) != []
	not _chained(req)
	not _chain_part(req)
}

_with_from_dot(req, name) := concat("", [at, _from_dot(substring(name, count(at), -1)), substring(name, count(at), -1)]) if {
	object.get(object.get(data.ergo_subject_sentences, "dotted", {}), req.subject, false) == true
	at := regex.find_all_string_submatch_n(`^(?:(?:item [1-9][0-9]*(?: from last)?|first|last) of )?`, name, 1)[0][0]
} else := name

_from_dot(rest) := "" if startswith(rest, ".")

else := "."

_every_word(req) := "every distinct " if _distinct_from(req)

else := "every member of " if _member_from(req)

else := "every " if _every_from(req)

else := ""

_from_text(req) := concat("", [_every_word(req), _chain_part_name(req)]) if {
	_from_well_formed(req)
	_from_path(req) != []
	_chain_part(req)
}

_from_text(req) := concat("", [_every_word(req), _path_name(array.concat([_parent_step(data.ergo_subject_sentences.chains[req.subject])], _from_path(req)))]) if {
	_from_well_formed(req)
	_chained(req)
	not _chain_part(req)
}

_from_text(req) := concat("", [_every_word(req), "$input"]) if {
	_from_well_formed(req)
	_from_path(req) == []
	not _chained(req)
}

_from_text(req) := "<invalid from>" if not _from_well_formed(req)

_from_name(p) := concat("", ["item ", _literal_text(p[count(p) - 1] + 1), " of ", _ref_steps_name(array.slice(p, 0, count(p) - 1))]) if {
	_ref_start(p)
	count(p) > 1
	_index_step(p[count(p) - 1])
}

_from_name(p) := _ref_steps_name(p) if {
	_ref_start(p)
	not _ends_with_index(p)
}

_ends_with_index(p) if {
	count(p) > 1
	_index_step(p[count(p) - 1])
}

_ref_steps_name(p) := concat("", array.concat(["$input"], [_ref_step_name(i + 1, p[i]) | some i in _names(p)]))

_ref_step_name(_, p) := concat("", [" named by ", _ref_name(p.ref)]) if _is_ref(p)

_ref_step_name(i, p) := _step_name(i, p) if not _is_ref(p)

_from_name(p) := _input_path_name(_from_steps(p)) if not _ref_start(p)

_ref_start(p) if _is_ref(p[0])

_from_steps(p) := array.concat([{"literal": p[0]}], array.slice(p, 1, count(p))) if _starts_with_dollar_key(p)

_from_steps(p) := p if not _starts_with_dollar_key(p)

_starts_with_dollar_key(p) if _first_dollar_key(0, p[0])

_min_subjects_def(req) := {"$min_subjects": _with_refs(
	{
		"description": _min_subjects_description(req),
		"expression": _min_subjects_expression(req),
	},
	{"from": _listed_from(req)},
)}

_min_subjects_expression(req) := concat("", [_matching_count_name(req), " >= ", _literal_text(_min_subjects_of(req))]) if not _only_reads_from(req)

_min_subjects_expression(req) := concat("", [_from_text(req), " can be read"]) if _only_reads_from(req)

_only_reads_from(req) if {
	_min_subjects_of(req) == 0
	not _keys_step(req)
}

_listed_from(req) := _from_of(req) if is_array(_from_of(req))

_listed_from(req) := [] if not is_array(_from_of(req))

_min_subjects_description(req) := concat("", ["The ", _subject_count_name(req), " is at least ", _literal_text(_min_subjects_of(req))]) if not _only_reads_from(req)

_min_subjects_description(req) := concat("", ["The ", _text(_subject_type_of(req)), " list can be read"]) if _only_reads_from(req)

_subject_count_name(req) := concat(" ", ["in-scope", _text(_subject_type_of(req)), "count"])

_unique_ids_def(req) := {"$unique_ids": _with_refs(
	{
		"description": _unique_ancestor_description(0, _subject_type_of(req)),
		"expression": _ids_expression(_from_text(req)),
	},
	{"from": _listed_from(req), "id": _id_of(req)},
)}

_unique_ancestor_ids_def(req) := {"$unique_ancestor_ids": _with_refs(
	{
		"description": concat(" and ", [_unique_ancestor_description(i, a) | some i, a in levels]),
		"expression": concat(" and ", [_ids_expression(_from_text({"subject": a, "checks": {}})) | some a in levels]),
	},
	[{"from": _listed_from({"subject": a, "checks": {}}), "id": _id_of({"subject": a, "checks": {}})} | some a in levels],
)} if {
	levels := array.reverse(_ancestors_of(req))
	count(levels) > 0
} else := {}

_unique_ancestor_description(0, a) := concat("", ["Every ", _text(a), " has a unique id"])

_unique_ancestor_description(i, a) := concat("", ["every ", _text(a), " has a unique id"]) if i > 0

_ids_expression(f) := concat("", ["count(missing(ids(", f, "))) + count(repeated(ids(", f, "))) == 0"])

_repeated_ids_name(req) := concat(" ", ["repeated", _text(_subject_type_of(req)), "ids"])

_well_formed_def := {"$well_formed": {
	"description": "The requirement is written correctly",
	"expression": "count(problems) == 0",
}}

default _well_formed_with(_, _) := false

_well_formed_with(req, name_inputs) if {
	count(name_inputs) == 0
	_well_formed(req)
}

_name_problem_inputs(name) := [{"name": "requirement name", "value": ["not a string"], "locations": []}] if not is_string(name)

else := [] if not _bad_name(name)

else := [{"name": "requirement name", "value": sort(_written_name_problems(name)), "locations": []}]

_bad_name(name) if _dollar_name(name)

_bad_name(name) if _edge_name(name)

_bad_name(name) if _empty_name(name)

default _well_formed(_) := false

_well_formed(req) if {
	_typed(req)
	_subject_problems(req) == set()
	_req_meta_problems(req) == set()
	_unknown_req_fields(req) == []
	count(_checks_of(req)) > 0
	_require_of(req) in _require_modes
	_from_well_formed(req)
	not _out_of_range([_from_of(req), _id_of(req), _min_subjects_of(req)])
	_wrapped_in_where(_id_of(req)) == set()
	_req_json_problems(req) == set()
	_check_problem_inputs(req) == []
	_policy_problems == []
}

_check_problem_inputs(req) := [{"name": name, "value": sort({p[1] | some p in problems; p[0] == name}), "locations": []} | some name in sort({p[0] | some p in problems})] if {
	problems := (_own_check_problems(req) | _reserved_name_problems(req)) | {p | some a in _ancestors_of(req); some p in _own_check_problems({"subject": a, "checks": {}})}
}

_own_check_problems(req) := {[_field_path_name(_problem_at(req, f, n, p[0])), p[1]] |
	some f in ["applies_to", "checks"]
	some n, check in _req_checks(req, f)
	here := _s_written_here(req, f, n)
	found := _check_problems(check, _from_names(req, here), here)
	some p in found
	not _own_name_problem(req, f, n, p[1])
}

_own_name_problem(req, "applies_to", n, problem) if {
	owner := _resolution_of(req).filter_owners[n]
	_dollar_name(owner)
	problem == concat("", ["unknown alias ", owner])
}

_ancestors_of(req) := _s_ancestors(req.subject, data.ergo_subject_sentences.chains) if _chained(req)

else := []

_req_checks(req, "applies_to") := _applies_to_of(req)

_req_checks(req, "checks") := _checks_of(req)

_problem_at(req, "applies_to", n, _) := ["subjects", _resolution_of(req).filter_owners[n], "from"]

_problem_at(_, "checks", n, at) := array.concat(["checks", n], at)

_from_names(req, here) := ((({n |
	_from_well_formed(req)
	n := _each_step(req).each_as
} | {a | _chained(req); here; some a in _s_ancestors(req.subject, data.ergo_subject_sentences.chains)}) | {a |
	here
	_resolves(req)
	some a in data.ergo_resolved[req.subject].members
}) | {a |
	is_string(object.get(req, "subject", null))
	a := req.subject
}) | {a |
	is_string(object.get(req, "subject", null))
	some a, _ in object.get(object.get(data.ergo_subject_sentences, "parts", {}), req.subject, {})
}

_well_formed_inputs(req) := array.concat(
	array.concat(
		[{"name": "count(checks)", "value": count(_checks_of(req)), "locations": []}],
		_require_input(req),
	),
	array.concat(array.concat(array.concat(_not_an_object_inputs(req), _field_problem_inputs(req)), _check_problem_inputs(req)), _policy_problems),
)

_require_input(req) := [{"name": "require", "value": _require_of(req), "locations": []}] if not _has_problems(req, "require")

_require_input(req) := [{"name": "require", "value": sort({p[1] | some p in _req_problems(req); p[0] == "require"}), "locations": []}] if _has_problems(req, "require")

_applies_description(req) := concat("", ["The ", _text(_subject_type_of(req)), " is in scope"])

_applies_def(req) := {"$applies": _with_refs(
	{
		"description": _applies_description(req),
		"expression": concat(" and ", [_expression_of(_applies_to_of(req)[name]) | some name in _applies_to_names(req)]),
	},
	{"$applies": _applies_to_of(req)},
)} if _size(_applies_to_of(req)) > 0

_applies_def(req) := {} if {
	_size(_applies_to_of(req)) == 0
}

_applies_to_names(req) := sort(object.keys(_applies_to_of(req))) if is_object(_applies_to_of(req))

_requirement_check_defs(req) := {name: object.union({"meta": {}}, def) | some name, def in _requirement_checks_written_or_added(req)}

_requirement_checks_written_or_added(req) := object.union(
	object.union(
		{name: def |
			some name, check in _checks_of(req)
			not _dollar_name(name)
			def := _check_def(check, _s_written_here(req, "checks", name))
		},
		object.union(object.union(_min_subjects_def(req), _unique_ids_def(req)), _unique_ancestor_ids_def(req)),
	),
	object.union(_applies_def(req), _well_formed_def),
)

_anchored(row, at) := object.union(row, {"inputs": _tie_sorted(_anchored_all(row.inputs, at))}) if not "failed_items" in object.keys(row)

else := object.union(row, {"inputs": _tie_sorted(_anchored_all(row.inputs, at)), "failed_items": [_anchored_failed(f, at) | some f in row.failed_items]})

_anchored_row(row, at, subj, req, check) := object.union(_anchored(row, at), {"ergo/subj": subj, "ergo/req": req}) if {
	row.passed == false
	_reads_items_later(check)
} else := _anchored(row, at)

_reads_items_later(check) if _all_of_run(check)

_reads_items_later(check) if _any_of_run(check)

_reads_items_later(check) if _tally_worded(check)

_reads_items_later(check) if check.op == "for"

_reads_items_later(check) if {
	check.op in _walk_ops
	object.get(check, "whose", []) != []
}

_reads_items_later(check) if {
	check.op in _walk_ops
	is_array(check.path)
	some seg in check.path
	_field_step(seg)
}

_anchored_failed(f, at) := object.union(_anchored_all([f], at)[0], object.union(_anchored_inner(f, at), _anchored_lines(f, at)))

_anchored_inner(f, at) := {"failed_items": _anchored_all(f.failed_items, at)} if "failed_items" in object.keys(f)

else := {}

_anchored_lines(f, at) := {"failed_assertions": [_anchored_line(l, at) | some l in f.failed_assertions]} if "failed_assertions" in object.keys(f)

else := {}

_anchored_line(l, at) := object.union(l, object.union(_anchored_line_inputs(l, at), _anchored_line_items(l, at)))

_anchored_line_inputs(l, at) := {"inputs": _anchored_inputs(l.inputs, at)} if "inputs" in object.keys(l)

else := {}

_anchored_line_items(l, at) := {"items": [object.union(_anchored_all([x], at)[0], {"inputs": _anchored_inputs(x.inputs, at)}) | some x in l.items]} if "items" in object.keys(l)

else := {}

_tie_sorted(xs) := xs if count(xs) < 2

else := xs if count({x.name | some x in xs}) == count(xs)

else := [xs[t[2]] | some t in sort([[_first_read(xs, xs[i]), xs[i].locations, i] | some i, _ in xs])]

_first_read(xs, x) := min({j | some j, y in xs; y.name == x.name; y.value == x.value; object.get(y, "part", null) == object.get(x, "part", null)})

_anchored_inputs(xs, at) := _once(_tie_sorted(_anchored_all(xs, at)))

_anchored_all(xs, at) := [object.union(x, {"locations": [replace(l, "~~", at) | some l in x.locations]}) | some x in xs] if is_string(at)

else := [object.union(x, {"locations": [m | some l in x.locations; some m in _anchored_copies(l, at)]}) | some x in xs]

_anchored_copies(l, ats) := [replace(l, "~~", a) | some a in ats] if contains(l, "~~")

else := [l]

_entry_anchor(entry) := entry.at if object.get(entry, "ats", null) == null

else := entry.ats

_subject_rows(entry, ref, req, req_name, fixed) := [row |
	anchor := _entry_anchor(entry)
	some check_name in _names(fixed.prepared)
	row := object.union(
		{
			"requirement": req_name,
			"subject": ref,
			"check": check_name,
		},
		_parted_in(_anchored_row(_outcome(req, fixed.prepared[check_name], fixed.check_flaws[check_name], entry.subject), anchor, entry.subject, req, fixed.prepared[check_name]), anchor, fixed.wheres[check_name]),
	)
]

_well_formed_row(req, name, parts) := v if {
	v := parts.well_formed
} else := _well_formed_row_of(req, name)

_well_formed_row_of(req, req_name) := row if {
	name_inputs := _name_problem_inputs(req_name)
	passed := _well_formed_with(req, name_inputs)
	row := {
		"requirement": req_name,
		"subject": _req_subject_ref(req),
		"check": "$well_formed",
		"inputs": array.concat(name_inputs, _well_formed_inputs(req)),
		"passed": passed,
		"cause": _verdict_cause(passed),
	}
}

_min_subjects_row(doc, req, req_name, matching, at) := _ms_parted(doc, req, _m_from_row(doc, req, {
	"requirement": req_name,
	"subject": _req_subject_ref(req),
	"check": "$min_subjects",
	"inputs": array.concat([{"name": _subject_count_name(req), "value": matching, "locations": at}], data.ergo_unreadable),
	"passed": _enough_subjects(doc, req, matching),
	"cause": _min_subjects_cause(doc, req, matching),
}))

_m_from_row(doc, req, row) := object.union(row, _m_from_message(doc, req, row.passed, row.cause))

_ms_parted(_, _, row) := row if row.passed == true

_ms_parted(doc, req, row) := object.union(row, {
	"inputs": _once(array.concat(array.concat(row.inputs, _ms_key_reads(req)), array.concat([x | some e in es; e.kind == "list"; some x in e.inputs], _ms_path_reads(doc, req)))),
	"failures": es,
}) if {
	row.passed == false
	es := _ms_entries(doc, req)
}

_ms_target_cause(doc, req) := c if {
	c := _target_cause(doc, req)
} else := c if {
	_keys_step(req)
	c := _target_state(doc, req)
	c != "value"
}

_ms_rooted(req, name, p) := replace(name, "the subject", _m_from_root(req)) if contains(name, "the subject")

else := concat("", [_m_from_root(req), " named by ", _ref_label(p[0].ref)]) if {
	_chained(req)
	name == ""
	count(p) == 1
	_is_ref(p[0])
} else := concat("", [m[1], _m_from_root(req), ".", m[2]]) if {
	_chained(req)
	m := regex.find_all_string_submatch_n(`^(item [0-9]+ of )(.*)$`, name, 1)[0]
} else := concat(".", [_m_from_root(req), name]) if _chained(req)

else := name

_ms_key_reads(req) := _key_flaw_entries(p) if {
	p := _from_path(req)
	is_array(p)
} else := []

_ms_path_reads(doc, req) := [object.union(object.remove(i, _input_stash_keys), {"name": _ms_rooted(req, i.name, p), "outcome": object.get(i, "ergo/outcome", _key_list_outcome(c)), "locations": [replace(l, "~~", _doc_at) | some l in i.locations]})] if {
	not _every_from(req)
	not _fl_plain_typed(doc, req)
	c := _ms_target_cause(doc, req)
	p := _from_path(req)
	p != []
	_key_flaw_entries(p) == []
	i := _path_input(doc, p)
} else := [{"name": "$input", "value": doc, "locations": [""], "outcome": _key_list_outcome(c)}] if {
	not _every_from(req)
	c := _ms_target_cause(doc, req)
	_from_path(req) == []
	not _chained(req)
	not _keys_step(req)
	_m_from_root(req) == "$input"
} else := []

_ms_entries(doc, req) := [_entry("list", _m_from_root(req), row_cause, [{"name": _ms_read_name(req, _from_keys(req)), "value": null, "locations": [_doc_at], "outcome": _key_list_outcome(row_cause)}], [], text)] if {
	_every_from(req)
	_chained(req)
	_starts_at_position(req)
	_fl_parent_unread(doc, req)
	_from_well_formed(req)
	not _from_unreadable(req)
	row_cause := _target_cause(doc, req)
	text := _m_from_message(doc, req, false, row_cause).message
} else := _ms_tree(req, doc, _ms_places(req, w), _from_keys(req)) if {
	_every_from(req)
	not _fl_parent_unread(doc, req)
	_from_well_formed(req)
	not _from_unreadable(req)
	w := _fl_broken(doc, _fl_keys(req))
} else := _ms_tree(req, doc, _ms_note_places(req, n), _from_keys(req)) if {
	not _every_from(req)
	n := _fl_plain_typed(doc, req)
} else := []

_ms_flat(req, _, p, keys) := {"levels": [], "entry": object.union(_entry("item", _fl_type_name(req, {"plain": true}, p.c), p.cause, [_ms_item_read(req, p, keys)], [], p.text), {"value": p.value, "locations": [p.at]}), "key": [1, [x | some x in p.c; is_number(x)], 1]} if p.plain

_ms_places(req, w) := array.concat(
	[{"c": f.path, "at": f.at, "cause": f.cause, "value": f.value, "text": _fl_fail_text(req, f), "note": false, "plain": false} | some p in sort({f.path | some f in w.fails}); some f in w.fails; f.path == p],
	[x | some n in w.notes; some x in _ms_note_places(req, n)],
)

_ms_note_places(req, n) := [{"c": it.path, "at": it.at, "cause": "unusable", "value": it.value, "text": t, "note": true, "plain": object.get(n, "plain", false)} |
	some k, it in n.items
	t := _fl_note_clauses(req, n)[k]
]

_ms_walked(c, keys, i) if {
	is_number(c[i])
	s := count([x | some x in array.slice(c, 0, i); is_string(x)])
	cs := [j | some j, x in c; is_string(x)]
	ks := [j | some j, x in keys; is_string(x)]
	seg := _ms_seg_start(cs, s)
	kseg := _ms_seg_start(ks, s)
	kend := _ms_seg_end(ks, s, count(keys))
	i - seg >= kend - kseg
}

_ms_seg_start(_, 0) := 0

_ms_seg_start(starts, s) := starts[s - 1] + 1 if s > 0

_ms_seg_end(starts, s, n) := starts[s] if s < count(starts)

else := n

_ms_level_name(req, c, prev, i) := concat(": ", array.slice(segs, count(before), count(segs))) if {
	segs := split(_m_from_item_name(req, array.slice(c, 0, i + 1)), ": ")
	before := _ms_before_segs(req, c, prev)
}

_ms_before_segs(_, _, -1) := []

_ms_before_segs(req, c, prev) := split(_m_from_item_name(req, array.slice(c, 0, prev + 1)), ": ") if prev >= 0

_ms_read_name(req, path) := _rooted_steps_name(path, _m_from_root(req)) if path != []

else := _m_from_root(req)

_ms_place_name(req, p) := name if name := p.name

else := _ms_read_name(req, p.c)

_ms_flat(req, doc, p, keys) := {"levels": [], "entry": _entry("list", _m_from_item_name(req, p.c), p.cause, [{"name": _ms_list_name(req, p.c, keys), "value": _ms_list_value(doc, p, keys), "locations": [p.at], "outcome": _ms_list_outcome(p)}], [], p.text), "key": [0, [], 0]} if {
	not p.plain
	ws := [i | some i, _ in p.c; _ms_walked(p.c, keys, i)]
	ws == []
}

_ms_flat(req, doc, p, keys) := {"levels": [_ms_level(req, doc, p.c, ws, j) | some j, _ in ws; j < count(ws) - 1], "entry": e, "key": [1, [x | some x in p.c; is_number(x)], 1]} if {
	not p.plain
	ws := [i | some i, _ in p.c; _ms_walked(p.c, keys, i)]
	ws != []
	i := ws[count(ws) - 1]
	name := _ms_level_name(req, p.c, _ms_prev(ws, count(ws) - 1), i)
	outer := [_ms_level_name(req, p.c, _ms_prev(ws, j), ws[j]) | some j, _ in ws; j < count(ws) - 1]
	e := _ms_item_entry(req, doc, p, i, name, outer, keys)
}

_ms_prev(_, 0) := -1

_ms_prev(ws, j) := ws[j - 1] if j > 0

_ms_level(req, doc, c, ws, j) := {"name": _ms_level_name(req, c, _ms_prev(ws, j), ws[j]), "value": _tally_read_value(doc, array.slice(c, 0, ws[j] + 1)), "locations": [_pointer(_doc_at, doc, array.slice(c, 0, ws[j] + 1))]}

_ms_item_entry(req, doc, p, i, name, outer, keys) := object.union(_entry("item", name, p.cause, [_ms_item_read(req, p, keys)], [], _ms_text_after(p.text, outer, name, true)), {"value": p.value, "locations": [p.at]}) if i == count(p.c) - 1

else := object.union(_entry("item", name, p.cause, [_ms_item_read(req, p, keys)], [], _ms_text_after(p.text, outer, name, false)), {"value": _tally_read_value(doc, array.slice(p.c, 0, i + 1)), "locations": [_pointer(_doc_at, doc, array.slice(p.c, 0, i + 1))]})

_ms_item_read(req, p, keys) := {"name": _ms_read_name(req, array.concat(p.c, [k])), "value": null, "locations": [p.at], "outcome": "not_an_object"} if {
	not p.note
	_ms_walked(p.c, keys, count(p.c) - 1)
	ks := [x | some x in keys; is_string(x)]
	k := ks[count([x | some x in p.c; is_string(x)])]
} else := {"name": _ms_place_name(req, p), "value": p.value, "locations": [p.at], "outcome": _ms_read_outcome(p)}

_ms_list_outcome(p) := "usable" if p.note

else := _key_list_outcome(p.cause)

_ms_read_outcome(p) := "usable" if p.note

else := _key_list_outcome(p.cause)

_ms_list_name(req, c, keys) := _ms_read_name(req, keys) if is_number(c[count(c) - 1])

else := _ms_read_name(req, c)

_ms_list_value(doc, p, keys) := _ms_value_at(doc, p) if p.c == keys

else := _ms_value_at(doc, p) if not is_number(p.c[count(p.c) - 1])

else := null

_ms_value_at(doc, p) := p.value if p.value != null

else := _tally_read_value(doc, p.c)

_ms_text_after(text, outer, name, own) := _ms_cut(_ms_cut(text, concat("", [concat(": ", outer), ": "])), concat("", [name, ": "])) if not own

else := _ms_cut(text, concat("", [concat(": ", outer), ": "]))

_ms_cut(text, p) := substring(text, count(p), -1) if {
	p != ": "
	startswith(text, p)
} else := text

_ms_tree(req, doc, places, keys) := _ms_sorted_group([_ms_flat(req, doc, p, keys) | some p in places])

_ms_sorted_group(flat) := _ms_group([x | some t in sort([[f.key[0], f.key[1], k] | some k, f in flat]); x := flat[t[2]]])

_ms_group(fs) := [_ms_node([fs[j] | some j in run]) | some run in _ms_runs(fs)]

_ms_head(f) := f.levels[0].name if count(f.levels) > 0

else := f.entry.name

_ms_runs(fs) := [runs[x[1]] | some x in sort([[run[0], r] | some r, run in runs])] if {
	s := sort([[_ms_head(f), k] | some k, f in fs])
	starts := [i | some i, _ in s; _ms_run_start(s, i)]
	runs := [[t[1] | some t in array.slice(s, at, _ms_run_end(starts, r, count(s)))] | some r, at in starts]
}

_ms_run_start(_, 0)

_ms_run_start(s, i) if {
	i > 0
	s[i - 1][0] != s[i][0]
}

_ms_run_end(starts, r, n) := starts[r + 1] if r + 1 < count(starts)

else := n

_ms_node(same) := _ms_join(own, kids, lv) if {
	own := [f.entry | some f in same; count(f.levels) == 0]
	kids := [{"levels": array.slice(f.levels, 1, count(f.levels)), "entry": f.entry, "key": f.key} | some f in same; count(f.levels) > 0]
	lv := [f.levels[0] | some f in same; count(f.levels) > 0]
}

_ms_join(own, kids, lv) := object.union(own[0], {
	"cause": _worst_or_value({e.cause | some e in own} | {e.cause | some e in under}),
	"inputs": _once([i | some e in own; some i in e.inputs]),
	"message": concat("; ", _once([e.message | some e in own; e.message != ""])),
	"failures": under,
}) if {
	count(own) > 0
	under := _ms_group2(kids)
} else := {"kind": "item", "name": lv[0].name, "cause": _worst_or_value({e.cause | some e in under}), "inputs": [], "failures": under, "message": "", "value": lv[0].value, "locations": lv[0].locations} if {
	under := _ms_group2(kids)
}

_ms_group2(fs) := [_ms_node2([fs[j] | some j in run]) | some run in _ms_runs(fs)]

_ms_node2(same) := _ms_join2(own, [f.levels[0] | some f in same; count(f.levels) > 0], [f.entry | some f in same; count(f.levels) > 0]) if {
	own := [f.entry | some f in same; count(f.levels) == 0]
}

_ms_join2(own, lv, deeper) := object.union(own[0], {
	"cause": _worst_or_value({e.cause | some e in own} | {e.cause | some e in deeper}),
	"inputs": _once([i | some e in own; some i in e.inputs]),
	"message": concat("; ", _once([e.message | some e in own; e.message != ""])),
	"failures": deeper,
}) if {
	count(own) > 0
	_ = lv
} else := {"kind": "item", "name": lv[0].name, "cause": _worst_or_value({e.cause | some e in deeper}), "inputs": [], "failures": deeper, "message": "", "value": lv[0].value, "locations": lv[0].locations}

default _enough_subjects(_, _, _) := false

_enough_subjects(doc, req, matching) if {
	not _from_unreadable(req)
	not _target_cause(doc, req)
	is_number(_min_subjects_of(req))
	matching >= _min_subjects_of(req)
}

_min_subjects_cause(doc, req, matching) := _verdict_cause(_enough_subjects(doc, req, matching)) if {
	not _from_unreadable(req)
	not _target_cause(doc, req)
}

_min_subjects_cause(doc, req, _) := _target_cause(doc, req)

_min_subjects_cause(doc, req, _) := _from_cause(doc, req) if {
	_from_well_formed(req)
	_from_unreadable(req)
}

_unique_ids_row(doc, raw, refs, req, req_name) := _with_id_faults(_unique_ids_base(raw, refs, req, req_name), _id_fault_places(doc, raw, refs, req), doc, req)

_unique_ids_base(raw, refs, req, req_name) := {
	"requirement": req_name,
	"subject": _req_subject_ref(req),
	"check": "$unique_ids",
	"inputs": [{"name": _repeated_ids_name(req), "value": [p[1] | some p in repeated], "locations": [l |
		some p in repeated
		some i, entry in raw
		refs[i].id == p[1]
		_exact_key(refs[i].id, [json.marshal(refs[i].id) | p[2]; _has_number(refs[i].id)]) == p[0]
		some l in _copied_id_locations(entry, req)
	]}],
	"passed": count(repeated) == 0,
	"cause": _verdict_cause(count(repeated) == 0),
} if {
	repeated := _repeated_ids(refs)
}

_with_id_faults(row, [], _, _) := row if row.passed == true

_with_id_faults(row, [], _, _) := object.union(row, {"failures": []}) if row.passed == false

_with_id_faults(row, places, doc, req) := object.union(row, {
	"passed": false,
	"cause": _worst_of({p.cause | some p in places} | {row.cause | row.passed == false}),
	"message": _id_joined(array.concat([_m_is(row.inputs[0].name, row.inputs[0].value) | row.passed == false], [p.text | some p in places])),
	"inputs": array.concat(row.inputs, [{"name": _ms_place_name(req, p), "value": p.value, "locations": [p.at], "outcome": p.cause} | some p in places; not p.listed]),
	"failures": _id_failures(req, doc, places, [k | some k in _id_keys(req); is_string(k)]),
}) if {
	places != []
}

_id_failures(req, doc, places, keys) := _ms_sorted_group([object.union(f, {"entry": _id_copies(f.entry, copies)}) | some p in places; p.listed; f := _ms_flat(req, doc, p, keys)]) if {
	copies := {p.item_at: p.ats | some p in places; p.listed; count(p.ats) > 1}
}

_id_joined(texts) := concat("; ", array.concat([m | some m in ms; _m_shown_clause(m, array.slice(leads, 0, 3))], [concat("", ["and ", _literal_text(count(leads) - 3), " more"]) | count(leads) > 3])) if {
	ms := _sorted_once(texts)
	leads := _sorted_once([_m_item_lead(m) | some m in ms; startswith(m, "item ")])
}

_sorted_once(xs) := [xs[i] | some i in sort({t[1] | some k, t in s; _ms_run_start(s, k)})] if s := sort([[x, i] | some i, x in xs])

_id_copies(e, copies) := object.union(e, {"locations": ats}) if ats := copies[e.locations[0]]

else := e

_entry_c(entry, req) := entry.c if "c" in object.keys(entry)

else := array.concat(_id_keys(req), [entry.i]) if "i" in object.keys(entry)

else := _id_keys(req)

_id_fault_places(doc, raw, refs, req) := [p |
	some i, entry in raw
	refs[i].id == null
	not "key" in object.keys(entry)
	p := _id_fault_place(entry, req, doc)
]

default _id_listed(_) := false

_id_listed(c) if {
	some x in c
	is_number(x)
}

_id_item_len(c) := max({j | some i, x in c; is_number(x); j := i + 1}) if _id_listed(c)

else := count(c)

_id_tail(c) := array.slice(c, _id_item_len(c), count(c))

_id_item_at(at, n) := at if n == 0

else := concat("/", array.slice(parts, 0, count(parts) - n)) if parts := split(at, "/")

_id_place(entry, req, doc) := {"listed": _id_listed(ec), "item_at": _id_item_at(entry.at, n), "ats": [_id_item_at(a, n) | some a in object.get(entry, "ats", [entry.at])], "item": _tally_read_value(doc, array.slice(ec, 0, _id_item_len(ec)))} if {
	ec := _entry_c(entry, req)
	n := count(_id_tail(ec))
}

_id_present(value, path) := _message({"op": "present", "path": path}, value, _row_cause({"op": "present", "path": path}, value, ""))

_id_fault_place(entry, req, doc) := object.union(object.remove(place, ["item"]), {"c": c, "at": at, "cause": cause, "value": null, "text": text, "note": false, "plain": false, "name": _id_read_name(req, ec, c)}) if {
	_id_read_inside(entry.subject, _entry_c(entry, req))
	not _by_value(req)
	id := _id_of(req)
	ec := _entry_c(entry, req)
	c := array.concat(ec, _plain_keys(id))
	place := _id_place(entry, req, doc)
	cause := _read_state(entry.subject, id) with input as _id_input(entry, req)
	at := _id_stop(entry, req)
	said := _id_said_on(req, ec, entry.subject, place.item, id, doc) with input as _id_input(entry, req)
	text := _id_said(req, ec, said)
}

_id_fault_place(entry, req, doc) := object.union(object.remove(place, ["item"]), {"c": ec, "at": entry.at, "cause": "null", "value": null, "text": text, "note": false, "plain": false}) if {
	entry.subject == null
	ec := _entry_c(entry, req)
	_id_listed(ec)
	place := _id_place(entry, req, doc)
	text := concat("", [_m_from_item_name(req, ec), " is null"])
}

_id_fault_place(entry, req, doc) := object.union(object.remove(place, ["item"]), {"c": ec, "at": entry.at, "cause": "null", "value": null, "text": concat("", [_ms_read_name(req, ec), " is null"]), "note": false, "plain": false}) if {
	entry.subject == null
	ec := _entry_c(entry, req)
	not _id_listed(ec)
	place := _id_place(entry, req, doc)
}

_id_fault_place(entry, req, doc) := object.union(object.remove(place, ["item"]), {"c": ec, "at": entry.at, "cause": "unusable", "value": entry.subject, "text": _m_isnt(_id_subject_name(req, ec), entry.subject, "text, a number or true or false"), "note": false, "plain": false}) if {
	_by_value(req)
	_whole_value(entry.subject)
	ec := _entry_c(entry, req)
	place := _id_place(entry, req, doc)
}

_id_fault_place(entry, req, doc) := object.union(object.remove(place, ["item"]), {"c": c, "at": entry.at, "cause": "not_an_object", "value": null, "text": _m_isnt(_id_subject_name(req, ec), entry.subject, "an object"), "note": false, "plain": false, "name": _id_read_name(req, ec, c)}) if {
	entry.subject != null
	not is_object(entry.subject)
	id := _id_of(req)
	is_array(id)
	ec := _entry_c(entry, req)
	_id_tail(ec) == []
	c := array.concat(ec, _plain_keys(id))
	place := _id_place(entry, req, doc)
}

_id_read_inside(subject, _) if is_object(subject)

_id_read_inside(subject, ec) if {
	subject != null
	not is_object(subject)
	_id_tail(ec) != []
}

_by_value(req) if _id_form(_id_of(req)) == "value"

_whole_value(v) if is_object(v)

_whole_value(v) if is_array(v)

_id_subject_name(req, ec) := _m_from_item_name(req, ec) if _id_listed(ec)

else := _ms_read_name(req, ec)

_id_said_on(req, ec, subject, item, id, doc) := _id_present(item, array.concat(_id_tail(ec), id)) if _id_listed(ec)

else := _id_present(subject, array.concat(["$$input"], id)) if {
	ec == []
	not _chained(req)
}

else := _id_present(doc, array.concat(ec, id)) if ec != []

else := _id_present(subject, id)

_id_read_name(req, ec, c) := _input_name(array.concat(["$$input"], c)) if {
	ec == []
	not _chained(req)
}

else := _visible_path_name(_visible(c), _m_from_root(req))

_id_stop(entry, req) := array.concat(_id_locations(entry, req), [entry.at])[0]

_id_said(req, c, said) := concat(": ", [_m_from_item_name(req, array.slice(c, 0, _id_item_len(c))), said]) if _id_listed(c)

else := said

_copied_id_locations(entry, req) := _id_locations(entry, req) if object.get(entry, "ats", null) == null

else := [l | some a in entry.ats; some l in _id_locations(object.union(entry, {"at": a}), req)]

_id_locations(entry, req) := ls if ls := _locations_of(entry.subject, _id_of(req)) with input as _id_input(entry, req)

_id_input(entry, req) := scope if {
	_scoped(req)
	scope := _scope_of(req, entry.subject) with input as _row_input(entry.at)
} else := _row_input(entry.at)

_repeated_ids(given) := _repeated_of([ref | some ref in given; ref.id != null])

_repeated_of(refs) := [] if count({ref.id | some ref in refs}) == count(refs)

else := _repeated_keys(refs, [x | some x in {ref.id | some ref in refs}; _has_number(x)] != [])

_repeated_keys(refs, exact) := [[t[1], t[2], exact] | some t in sort({[_literal_text(p[1]), p[0], p[1]] | some p in _repeats(sort([[_exact_key(ref.id, [json.marshal(ref.id) | exact; _has_number(ref.id)]), ref.id] | some ref in refs]))})]

_repeats(sorted) := {x |
	some i, x in sorted
	i > 0
	x[0] == sorted[i - 1][0]
}

_applies_rows(raw, refs, evals, req, req_name, conds) := [row |
	some i, entry in raw
	row := _applies_row(refs[i], entry, evals[i], req, req_name, conds)
] if {
	_size(_applies_to_of(req)) > 0
}

_applies_rows(_, _, _, req, _, _) := [] if {
	_size(_applies_to_of(req)) == 0
}

_applies_row(ref, entry, evals, req, req_name, conds) := _parted_applies_in(_applies_raw_row(ref, entry, evals, req, req_name), _entry_anchor(entry), evals, req, conds, entry.subject)

_applies_raw_row(ref, entry, evals, req, req_name) := object.union(
	{
		"requirement": req_name,
		"subject": ref,
		"check": "$applies",
		"inputs": _tie_sorted(_anchored_all(_applies_inputs(evals, req), _entry_anchor(entry))),
		"passed": matched,
		"cause": _applies_cause(evals, matched),
	},
	object.union(_applies_failures(evals, req, _entry_anchor(entry)), _m_applies(evals, req, matched)),
) if {
	matched := _subject_matches(evals, req)
}

_applies_failures(evals, req, at) := {"failed_items": [_anchored_failed(f, at) | some f in e.failed_items]} if {
	count(evals) == 1
	some e in evals
	"failed_items" in object.keys(e)
} else := {"failed_assertions": [{"assertion": _expression_of(_applies_to_of(req)[name]), "cause": evals[name].assertion_cause} |
	some name in _applies_to_names(req)
	evals[name].assertion_cause != "satisfied"
]} if {
	count(evals) > 1
} else := {}

_applies_inputs(evals, req) := _merged_inputs([inp |
	some name in _applies_to_names(req)
	some inp in evals[name].inputs
]) if count(evals) != 1

_applies_inputs(evals, _) := [inputs[t[4]] | some t in sort([[i.name, i.value, object.get(i, "part", null), i.locations, idx] | some idx, i in inputs])] if {
	count(evals) == 1
	some e in evals
	inputs := e.inputs
}

violations(report) := _violations(report, _shadowing_report_parents(report))

_shadowing_report_parents(report) := _shadowing_in(report, _some_requirements(report))

_shadowing_in(report, some_requirements) := set() if count(some_requirements) == 0

else := {[requirement, subject.in] | some [requirement, subject] in (_child_check_subjects(report, some_requirements) - _failed_child_check_subjects(report, some_requirements))}

_some_requirements(report) := {name | some name, req in report.requirements; req.require == "some"}

_child_check_subjects(report, some_requirements) := {[row.requirement, row.subject] |
	some row in report.results
	_child_check_row(some_requirements, row)
}

_failed_child_check_subjects(report, some_requirements) := {[row.requirement, row.subject] |
	some row in report.results
	_child_check_row(some_requirements, row)
	row.passed == false
}

_child_check_row(some_requirements, row) if {
	row.requirement in some_requirements
	not startswith(row.check, "$")
	object.get(row.subject, "in", {}) != {}
}

_violations(report, shadowing) := [object.union(
	{
		"requirement": row.requirement,
		"subject": row.subject,
		"check": row.check,
		"description": _definition_field(report.requirements, row, "description"),
		"expression": _definition_field(report.requirements, row, "expression"),
		"inputs": array.concat(row.inputs, [r | some r in _recorded_refs(report.requirements, row); not object.remove(r, ["outcome"]) in [object.remove(i, ["outcome"]) | some i in row.inputs]]),
		"cause": row.cause,
	},
	object.filter(row, {"failures", "failed_items", "message"}),
) |
	some row in _unshadowed_results(report, shadowing)
	_is_violation(report.requirements, row)
]

_unshadowed_results(report, shadowing) := report.results if count(shadowing) == 0

else := [row | some row in report.results; not _shadowed_in_report(row, shadowing)]

_shadowed_in_report(row, shadowing) if {
	count(shadowing) > 0
	not startswith(row.check, "$")
	[row.requirement, object.get(row.subject, "in", {})] in shadowing
}

default _recorded_refs(_, _) := []

_recorded_refs(requirements, row) := refs if {
	refs := requirements[row.requirement].checks[row.check]["$refs"]
	is_array(refs)
}

default _is_violation(_, _) := false

_is_violation(requirements, row) if {
	row.passed == false
	not _out_of_scope_row(row)
	not _reported_as_holding(requirements, row.requirement)
}

_reported_as_holding(requirements, name) if requirements[name].status in _holding_statuses

_out_of_scope_row(row) if {
	row.check == "$applies"
	row.cause == "value"
}

_definition_field(requirements, row, key) := object.get(
	requirements,
	[row.requirement, "checks", row.check, key],
	"",
)

_s_requirements(reqs, chains) := _p_requirements(reqs, chains, _p_no_parts)

_p_requirements(reqs, chains, parts) := {name: _p_requirement(req, chains, parts) | some name, req in reqs} if is_object(reqs)

_p_requirements(reqs, _, _) := reqs if not is_object(reqs)

_p_requirement(req, chains, parts) := object.union(object.remove(req, ["checks"]), {"checks": {name: _p_marked_check(req, check, chains, aliases, pc) | some name, check in req.checks}}) if {
	is_object(req)
	is_object(object.get(req, "checks", null))
	aliases := _p_aliases(req, parts)
	pc := _p_context(req, chains, parts)
} else := req

_p_marked_check(req, check, chains, aliases, pc) := _subject_marked(req, _rooted(_p_applied_to(check, _s_parent_named(check, _p_written(check, _p_check_aliases(check, aliases, req), _s_parents_of(req, chains), pc), _s_parents_of(req, chains)), pc)))

_root_marker := _p_marker("", -1, null, true)

_subject_marked(req, m) := object.union(m, {"$sentence": [_s_with_subject(p, req) | some p in m["$sentence"]]}) if {
	is_object(m)
	is_array(object.get(m, "$sentence", null))
} else := m

_s_with_subject(p, req) := replace(p, _s_subject_mark, written) if {
	contains(p, _s_subject_mark)
	is_string(object.get(req, "subject", null))
	written := _s_path_text({"steps": [req.subject], "quoted": true}, "left")
	not startswith(written, "\"")
} else := substring(p, 0, indexof(p, ": to read the subject's ")) if contains(p, _s_subject_mark)

else := p

_rooted(m) := object.union(m, {"checks": [_rooted_leaf(c) | some c in m.checks]}) if {
	is_object(m)
	object.get(m, "op", "") in _non_leaf_ops
	is_array(object.get(m, "checks", null))
} else := _rooted_leaf(m)

_rooted_leaf(m) := object.union(m, {"check": object.union(m.check, {"right": _rooted_side(m.check.right)})}) if {
	is_object(m)
	object.get(m, "op", "") in _walk_ops
	is_object(object.get(m, "check", null))
	is_array(object.get(m.check, "right", null))
} else := m

_rooted_side(p) := array.concat([_root_marker], _root_fields(p)) if {
	count(p) > 0
	is_string(p[0])
	not startswith(p[0], "$")
} else := array.concat([_root_marker], _root_fields(p)) if {
	count(p) > 0
	_is_literal(p[0])
	is_string(p[0].literal)
} else := _root_fields(p)

_root_fields(p) := [_root_keyed_step(step) | some step in p]

_root_keyed_step(step) := {"named_by_field": step.named_by_field, "root": true} if _field_step(step)

else := step

_root_read_fields(p) if {
	some step in p
	_field_step(step)
	_from_root(step)
}

_p_check_aliases(check, aliases, req) := aliases | {req.subject} if {
	is_string(object.get(req, "subject", null))
	_s_text_has(json.marshal(check), req.subject)
}

else := aliases

_s_parents_of(req, chains) := {a | some a in _s_ancestors(req.subject, chains)} if {
	is_string(object.get(req, "subject", null))
	req.subject in object.keys(chains)
} else := set()

_s_parent_named(_, model, names) := model if names == set()

_s_parent_named(written, model, _) := model if not _s_written_as_sentence(written)

_s_parent_named(written, model, names) := model if {
	names != set()
	_s_written_as_sentence(written)
	"$sentence" in object.keys(model)
}

_s_parent_named(written, model, names) := _s_named_model(model, names) if {
	names != set()
	_s_written_as_sentence(written)
	not "$sentence" in object.keys(model)
}

_s_named_model(m, names) := object.union(m, {"checks": [_s_named_model_leaf(c, names) | some c in m.checks]}) if m.op in _group_ops

_s_named_model(m, names) := object.union(m, {
	"checks": [_s_named_model_leaf(c, names) | some c in m.checks],
	"items": [object.union(item, {"path": _s_named_path(item.path, names), "whose": [_s_named(c, names) | some c in item.whose]}) | some item in m.items],
}) if m.op == "for"

_s_named_model(m, names) := _s_named_model_leaf(m, names) if not m.op in _non_leaf_ops

_s_named_model_leaf(m, names) := object.union(
	object.union(m, {
		"path": _s_named_path(m.path, names),
		"whose": [_s_named(c, names) | some c in m.whose],
		"check": object.union(_s_named(m.check, names), object.filter(m.check, {"path", "left"})),
	}),
	{"field": object.union(m.field, {"path": _s_named_key_path(m.field.path, names)}) | is_object(object.get(m, "field", null))},
) if m.op in _walk_ops

_s_named_model_leaf(m, names) := _s_named(m, names) if not m.op in _walk_ops

_s_written_check(check) := _p_written(check, set(), set(), _p_context({}, {}, _p_no_parts))

_p_plain_check_problems(check, aliases, pc) := ((_s_form_problems(check) | _p_named_by_problems(_s_lines(check.assert), "", aliases, object.get(pc, "subject", null))) | _p_part_walk_problems(_s_lines(check.assert), "", pc)) | _p_subject_follow_problems(check, _s_lines(check.assert), "", pc)

_p_for_check_problems(check, aliases, pc) := (_p_for_form_problems(check, aliases, pc) | _p_part_walk_problems(_s_lines(check.assert), check.for, pc)) | _p_subject_follow_problems(check, _s_lines(check.assert), check.for, pc)

_p_for_form_problems(check, aliases, pc) := (_s_form_problems(check) | _p_for_clash(check, pc)) | _p_named_by_problems(_s_lines(check.assert), object.get(check, "for", ""), aliases, object.get(pc, "subject", null))

_p_written(check, aliases, parents, pc) := _s_check_mixed([check], {}, ((_p_named_by_problems([check], "", aliases, object.get(pc, "subject", null)) | _p_part_walk_problems([check], "", pc)) | _p_subject_follow_problems(check, [check], "", pc)), aliases | parents) if is_string(check)

_p_written(check, aliases, parents, pc) := _s_check_mixed(_s_lines(check.assert), object.filter(check, _check_note_fields), _p_plain_check_problems(check, aliases, pc), aliases | parents) if {
	_s_assert_form(check)
	"assert" in object.keys(check)
	not "for" in object.keys(check)
}

_p_written(check, aliases, parents, pc) := _s_check_for_mixed(_s_lines(check.assert), check.for, object.filter(check, _check_note_fields), _p_for_check_problems(check, aliases, pc), aliases | parents) if {
	_s_assert_form(check)
	"assert" in object.keys(check)
	"for" in object.keys(check)
}

_p_written(check, _, _, _) := object.union(object.filter(check, _check_note_fields), {"expression": "<missing assert>", "$sentence": sort(_s_form_problems(check))}) if {
	_s_assert_form(check)
	not "assert" in object.keys(check)
}

_p_written(check, aliases, parents, pc) := _s_any_of(check, aliases, aliases | parents, pc) if _s_any_of_form(check)

_s_lines(a) := a if is_array(a)

_s_lines(a) := [a] if not is_array(a)

_p_written(check, _, _, _) := check if not _s_written_as_sentence(check)

_s_written_as_sentence(check) if is_string(check)

_s_written_as_sentence(check) if _s_assert_form(check)

_s_written_as_sentence(check) if _s_any_of_form(check)

_s_any_of_form(check) if {
	is_object(check)
	"any_of" in object.keys(check)
	not "assert" in object.keys(check)
}

_s_any_of(check, aliases, names, pc) := object.union(object.filter(check, _check_note_fields), {
	"op": "sentence_any_of",
	"checks": [object.remove(p[0], ["expression"]) | some p in pairs],
	"assertions": [p[1] | some p in pairs],
	"option_of": [p[2] | some p in pairs],
	"expression": _one_of([[_text(nm), _option_text(nm, texts, texts)] | some nm in _names(options); texts := [p[1] | some p in pairs; p[2] == nm]]),
}) if {
	count(_s_any_of_problems(check)) == 0
	options := {nm: _s_check_mixed(_s_lines(o), {}, ((_p_named_by_problems(_s_lines(o), "", aliases, object.get(pc, "subject", null)) | _p_part_walk_problems(_s_lines(o), "", pc)) | _p_subject_follow_problems(o, _s_lines(o), "", pc)), names) | some nm, o in check.any_of}
	every m in options {
		not "$sentence" in object.keys(m)
	}
	pairs := [p | some nm in _names(options); some p in _s_option_lines(options[nm], nm)]
} else := object.union(object.filter(check, _check_note_fields), {
	"expression": _s_any_of_written(check.any_of),
	"$sentence": sort(_s_or_unrunnable(_s_any_of_problems(check) | _s_options_problems(check.any_of, aliases, names, pc))),
})

_s_option_lines(m, nm) := [[c, m.assertions[i], nm] | some i, c in m.checks] if m.op == "all_of"

_s_option_lines(m, nm) := [[m, m.expression, nm]] if m.op != "all_of"

_s_any_of_problems(check) := {concat("", ["unknown field ", _text(f)]) | some f in object.keys(check); not f in {"any_of", "description", "meta"}} | _s_options_shape(check.any_of)

_s_options_shape(options) := {"invalid any_of"} if not is_object(options)

_s_options_shape({}) := {"empty any_of"}

_s_options_shape(options) := {m | some nm, o in options; some m in _s_option_messages(nm, o)} if {
	is_object(options)
	options != {}
}

_s_option_messages(nm, _) := {concat("", ["option ", _text(nm), ": ", p]) | some p in _written_name_problems(nm)} if count(_written_name_problems(nm)) > 0

_s_option_messages(nm, o) := {_s_option_shape(nm, o)} if {
	count(_written_name_problems(nm)) == 0
	_s_option_shape(nm, o) != ""
}

_s_option_messages(nm, o) := set() if {
	count(_written_name_problems(nm)) == 0
	_s_option_shape(nm, o) == ""
}

_s_option_shape(nm, o) := concat("", ["empty option ", _text(nm)]) if o == []

else := concat("", ["invalid option ", _text(nm)]) if not _s_option_written(o)

else := ""

_s_option_written(o) if is_string(o)

_s_option_written(o) if {
	is_array(o)
	every line in o {
		is_string(line)
	}
}

_s_options_problems(options, aliases, names, pc) := {concat("", ["option ", _text(nm), ": ", p]) |
	some nm, o in options
	_s_option_written(o)
	o != []
	m := _s_check_mixed(_s_lines(o), {}, ((_p_named_by_problems(_s_lines(o), "", aliases, object.get(pc, "subject", null)) | _p_part_walk_problems(_s_lines(o), "", pc)) | _p_subject_follow_problems(o, _s_lines(o), "", pc)), names)
	some p in object.get(m, "$sentence", [])
} if is_object(options)

else := set()

_s_any_of_written(options) := _one_of([[_text(nm), _s_option_written_text(nm, o)] | some nm, o in options]) if is_object(options)

else := "<invalid any_of>"

_s_option_written_text(nm, o) := _option_text(nm, texts, texts) if {
	_s_option_written(o)
	texts := [_s_written_text(line) | some line in _s_lines(o)]
} else := _option_text(nm, null, [])

_s_assert_form(check) if {
	is_object(check)
	not _s_any_of_form(check)
}

_s_sentences(raw, reqs) := {[reqs[name], c] |
	some name, req in raw
	is_object(req)
	checks := object.get(req, "checks", {})
	is_object(checks)
	some c, check in checks
	_s_written_as_sentence(check)
} if is_object(raw)

else := set()

_s_form_problems(check) := ({concat("", ["unknown field ", _text(f)]) | some f in object.keys(check); not f in {"assert", "description", "meta", "for"}} | _s_assert_problems(check)) | _s_for_problem(check)

_s_assert_problems(check) := _s_assert_problem(check.assert) if "assert" in object.keys(check)

_s_assert_problems(check) := {"missing assert"} if not "assert" in object.keys(check)

_s_for_problem(check) := {"invalid for" | "for" in object.keys(check); not is_string(check.for)}

_s_assert_problem(a) := set() if is_string(a)

_s_assert_problem(a) := {"empty assert"} if a == []

_s_assert_problem(a) := {"invalid assert" | some line in a; not is_string(line)} if {
	is_array(a)
	a != []
}

_s_assert_problem(a) := {"invalid assert"} if {
	not is_string(a)
	not is_array(a)
}

_s_check(lines, wording, problems, parts) := object.union(wording, object.union(model, {"expression": _s_check_text({"assertions": marked})})) if {
	count(problems) == 0
	parsed := [_sentence(line) | some line in lines]
	every p in parsed {
		"assertions" in object.keys(p)
	}
	assertions := [a | some p in parsed; some a in p.assertions]
	count({u | some a in assertions; some u in _s_assertion_unsupported(a)}) == 0
	marked := [_s_aliased(a, _s_names(set(), parts)) | some a in assertions]
	count(_s_self_problems(marked)) == 0
	model := _s_model_of(marked)
} else := object.union(wording, {"expression": concat(" and ", [_s_written_text(line) | some line in lines]), "$sentence": sort(_s_or_unrunnable(((problems | _s_lines_problems(lines)) | _s_lines_self(lines, _s_names(set(), parts)))))})

_s_check_mixed(lines, wording, problems, parts) := m if {
	m := _s_check(lines, wording, problems, parts)
	not "$sentence" in object.keys(m)
	not _s_has_mixed([m])
} else := _s_check(lines, wording, problems | _s_mixed_lines(lines, _s_names(set(), parts)), parts)

_s_check_for_mixed(lines, ftext, wording, problems, parts) := m if {
	m := _s_check_for(lines, ftext, wording, problems, parts)
	not "$sentence" in object.keys(m)
	not _s_has_mixed(array.concat(object.get(m, "checks", []), [c | some item in object.get(m, "items", []); some c in item.whose]))
} else := _s_check_for(lines, ftext, wording, problems | _s_mixed_for(lines, ftext, parts), parts)

_s_has_mixed(models) if {
	some node in _walk_nodes([[m, [], [], set()] | some m in models])
	"values of mixed types" in _values_problem(node[0])
}

_s_lines_self([line], names) := _s_line_self(line, names)

_s_lines_self(lines, names) := {concat("", ["line ", _literal_text(i + 1), ": ", p]) | some i, line in lines; some p in _s_line_self(line, names)} if count(lines) > 1

_s_lines_self([], _) := set()

_s_line_self(line, names) := _s_self_problems([_s_aliased(a, names) | some a in parsed.assertions]) if {
	is_string(line)
	parsed := _sentence(line)
	"assertions" in object.keys(parsed)
} else := _s_self_problems([_s_aliased(a, names) | some a in anyway.assertions]) if {
	is_string(line)
	parsed := _sentence(line)
	count(parsed.problems) > 0
	every p in parsed.problems {
		startswith(p, "unknown name ")
	}
	anyway := _s_parsed_anyway(trim_space(line), _s_patterns_for(line))
	"assertions" in object.keys(anyway)
} else := set()

_s_model_of([a]) := _s_model(a)

_s_model_of(assertions) := {"op": "all_of", "checks": models, "assertions": [_s_assertion_text(a) | some a in assertions]} if {
	count(assertions) > 1
	models := [_s_model(a) | some a in assertions]
	count(models) == count(assertions)
}

_s_mixed_lines([line], names) := _s_line_mixed(line, names)

_s_mixed_lines(lines, names) := {concat("", ["line ", _literal_text(i + 1), ": ", p]) | some i, line in lines; some p in _s_line_mixed(line, names)} if count(lines) > 1

_s_mixed_lines([], _) := set()

_s_line_mixed(line, names) := {"values of mixed types" |
	some a in parsed.assertions
	some node in _walk_nodes([[_s_model(_s_aliased(a, names)), [], [], set()]])
	"values of mixed types" in _values_problem(node[0])
} if {
	is_string(line)
	parsed := _sentence(line)
	"assertions" in object.keys(parsed)
} else := set()

_s_mixed_for(lines, ftext, parts) := _s_mixed_lines(lines, _s_names({item.as | some item in fl.items}, parts)) | {"for: values of mixed types" |
	some i, item in _s_marked_items(fl, parts)
	some c in _s_for_item_model(item, {earlier.as | some earlier in array.slice(fl.items, 0, i)}).whose
	some node in _walk_nodes([[c, [], [], set()]])
	"values of mixed types" in _values_problem(node[0])
} if {
	is_string(ftext)
	fl := _for_line(ftext)
	"items" in object.keys(fl)
} else := _s_mixed_lines(lines, _s_names(set(), parts))

_s_lines_problems([line]) := _s_unread_problems(line)

_s_lines_problems(lines) := {concat("", ["line ", _literal_text(i + 1), ": ", p]) | some i, line in lines; some p in _s_unread_problems(line)} if count(lines) > 1

_s_lines_problems([]) := set()

_s_or_unrunnable(problems) := problems if count(problems) > 0

_s_or_unrunnable(problems) := {"can't be run"} if count(problems) == 0

_s_written_text(text) := trim_space(text) if is_string(text)

_s_written_text(text) := "<invalid assert>" if not is_string(text)

_s_unread_problems(text) := set() if not is_string(text)

_s_unread_problems(text) := {p | some p in object.get(parsed, "problems", [])} | _s_unsupported(parsed) if {
	is_string(text)
	parsed := _sentence(text)
}

_s_unread(node, here) if {
	_s_read(node, here)
	count(object.get(node, "$sentence", [])) > 0
}

_s_read(node, true) if is_object(node)

_s_written_here(req, "checks", n) if {
	[req, n] in data.ergo_sentences
} else := false

_s_written_here(req, "applies_to", n) if {
	some m in data.ergo_resolved[req.subject].members
	[m, n] in data.ergo_subject_sentences.filters
} else := false

_s_unsupported(parsed) := set() if not "assertions" in object.keys(parsed)

_s_unsupported(parsed) := {u | some a in parsed.assertions; some u in _s_assertion_unsupported(a)} if "assertions" in object.keys(parsed)

_s_assertion_unsupported(a) := _s_kind_unsupported(a)

_s_kind_unsupported(a) := ((((_s_paths_unsupported(a) | _s_argument_unsupported(a.phrase)) | {u | some c in object.get(a, "where", []); some u in _s_cond_unsupported(c)}) | _s_walk_too_long(a)) | _s_derived_too_long(a)) | {"count of, sum of and plus after every or some aren't supported yet" |
	terms := object.get(a.phrase, "terms", [])
	terms != []
	not _s_one_path(terms)
} if object.keys(a) & _quantifier_keys != set()

_s_cond_unsupported(c) := _s_derived_unsupported(c) if "terms" in object.keys(c)

_s_cond_unsupported(c) := _s_argument_unsupported(c.phrase) | _s_derived_too_long(c) if not "terms" in object.keys(c)

_s_walk_too_long(a) := {"every and some over more than ten steps aren't supported yet" | count(_walk_steps(_s_model_path(a[_s_quantifier_of(a)]))) + _s_field_of_steps(a) > 10}

_s_field_of_steps(node) := count(_s_model_path(node.field_of)) if "field_of" in object.keys(node)

else := 0

_s_kind_unsupported(a) := _s_derived_unsupported(a) if "terms" in object.keys(a)

_s_derived_unsupported(a) := (_s_paths_unsupported(a) | {u | some c in array.concat(object.get(a, "where", []), _s_field_of_thats(a)); some u in _s_tally_cond_unsupported(c)}) | _s_derived_too_long(a)

_s_field_of_thats(a) := object.get(a.terms[0], "field_of_where", []) if {
	count(a.terms) == 1
	is_object(a.terms[0])
} else := []

_s_derived_too_long(a) := {"every and some over more than ten steps aren't supported yet" |
	some t in _s_nodes(a)
	_s_derived_term(t)
	count(_walk_steps(_s_model_path(object.get(t, "count", object.get(t, "sum", null))))) + _s_field_of_steps(t) > 10
}

_s_tally_cond_unsupported(c) := ({"a sum of or a plus in the whose of a count of or a sum of isn't supported yet" |
	"terms" in object.keys(c)
	not _s_one_elapsed(c.terms)
	not _s_one_count(c.terms)
} | {"a sum of or a plus in the whose of a count of or a sum of isn't supported yet" |
	terms := object.get(c.phrase, "terms", [])
	terms != []
	not _s_one_path(terms)
	not _s_one_elapsed(terms)
	not _s_one_count(terms)
}) | _s_argument_unsupported(c.phrase)

_s_one_count(terms) if {
	count(terms) == 1
	is_object(terms[0])
	"count" in object.keys(terms[0])
}

_s_one_elapsed(terms) if {
	count(terms) == 1
	is_object(terms[0])
	"elapsed_from" in object.keys(terms[0])
}

_s_kind_unsupported(a) := (_s_paths_unsupported(a) | _s_argument_unsupported(a.phrase)) | _s_derived_too_long(a) if object.keys(a) & {"every", "some", "terms"} == set()

_s_model(a) := _s_leaf_model(a) if _s_quantifier_of(a) == ""

_s_model(a) := _s_walk_model(a) if {
	_s_quantifier_of(a) != ""
	not "field_of" in object.keys(a)
}

_s_walk_model(a) := object.union(
	{
		"op": q,
		"path": _s_model_path(a[q]),
		"check": _s_leaf_model(object.union(object.remove(a, ["every", "some", "where", "if_any"]), {"path": {"steps": ["x"]}})),
		"whose": [_s_leaf_model(c) | some c in object.get(a, "where", [])],
		"if_any": object.get(a, "if_any", false),
	},
	_s_list_words_of_node(a),
) if {
	q := _s_quantifier_of(a)
	q != ""
}

_s_model(a) := object.union(_s_walk_model(_s_kept_items(a)), {"field": {"path": _s_model_path(a.field_of), "name": concat("", [_s_field_text(a), _s_path_text(a[_s_quantifier_of(a)], "left"), _s_where_text(a)]), "that": count(object.get(a, "field_of_where", []))}}) if {
	_s_quantifier_of(a) != ""
	"field_of" in object.keys(a)
}

_s_steps_after(p) := array.concat([p[0].literal], array.slice(p, 1, count(p))) if {
	is_object(p[0])
	object.keys(p[0]) == {"literal"}
} else := p

_s_kept_items(a) := object.union(object.remove(a, ["field_of", "field_of_where", "where"]), {"where": array.concat(object.get(a, "where", []), object.get(a, "field_of_where", []))})

_s_paths_unsupported(a) := ({`last of isn't supported yet here: pick the item on a for line, like "for: last of commits as commit"` |
	some node in _s_nodes(a)
	is_object(node)
	_s_from_last(node)
} | _s_elapsed_unsupported(a)) | _s_join_unsupported(a)

_s_join_unsupported(a) := set() if not _s_joins(a)

_s_join_unsupported(a) := {`"followed by" isn't supported yet after every or some, or in a whose` |
	_s_joins(a)
	some node in _s_nodes(a)
	is_object(node)
	"join" in object.keys(node)
	_s_join_misplaced(a, node)
}

_s_join_misplaced(a, _) if object.keys(a) & _quantifier_keys != set()

_s_join_misplaced(a, node) if node in _s_nodes(object.get(a, "where", []))

_s_from_last(node) if object.get(node, "position", null) == "last"

_s_from_last(node) if object.get(node, "from_last", false) == true

_s_elapsed_unsupported(a) := _s_elapsed_flaw(_s_whose_stripped(_s_without_terms(a)))

_s_elapsed_flaw(x) := {"an elapsed time isn't supported yet after every or some, or in a from line" |
	some node in _s_nodes(x)
	is_object(node)
	"elapsed_from" in object.keys(node)
}

_s_whose_stripped(a) := object.union(object.remove(a, ["where"]), {"where": [_s_cond_stripped(c) | some c in a.where]}) if "where" in object.keys(a)

_s_whose_stripped(a) := a if not "where" in object.keys(a)

_s_cond_stripped(c) := object.union(object.remove(c, _assertion_phrase_keys), {"phrase": object.remove(c.phrase, ["terms"])})

_s_without_terms(a) := object.union(object.remove(a, _assertion_phrase_keys), {"phrase": object.remove(a.phrase, ["terms"])}) if {
	"phrase" in object.keys(a)
	object.keys(a) & _quantifier_keys == set()
}

_s_without_terms(a) := a if not _s_stripped(a)

_s_stripped(a) if {
	"phrase" in object.keys(a)
	object.keys(a) & _quantifier_keys == set()
}

_s_from_paths_unsupported(a) := _s_paths_unsupported(a) | {concat("", ["unknown alias ", ref.steps[0]]) |
	some node in _s_nodes(a)
	is_object(node)
	ref := object.get(node, "named_by", {"start": ""})
	not "start" in object.keys(ref)
}

_s_argument_unsupported(ph) := {concat("", [`"`, _s_phrase_words(ph), `" can't take a count of, a sum of or a plus`])} if {
	terms := object.get(ph, "terms", [])
	terms != []
	not _s_one_path(terms)
	not ph.op in object.keys(_s_derived_cmps)
}

default _s_argument_unsupported(_) := set()

_s_one_path(terms) if {
	count(terms) == 1
	is_object(terms[0])
	"steps" in object.keys(terms[0])
}

_s_list_ops := {"is one of", "is not one of", "contains", "does not contain", "contains all of", "contains none of", "contains some of", "does not contain all of", "matches", "does not match"}

_s_list_path(ph) := ph.path if "path" in object.keys(ph)

_s_list_path(ph) := ph.terms[0] if {
	"terms" in object.keys(ph)
	_s_one_path(ph.terms)
}

_s_takes := object.union({op: "a time or a number" | some op, _ in _s_time_cmps}, {op: "a number" | some op, _ in _s_order_cmps})

_s_takes_value(op, v) if {
	op in object.keys(_s_time_cmps)
	_s_time_value(v)
}

_s_takes_value(op, v) if {
	op in object.keys(_s_order_cmps)
	is_number(v)
}

_s_takes_value(_, v) if {
	is_object(v)
	"out_of_range" in object.keys(v)
}

_s_time_value(v) if is_number(v)

_s_time_value(v) if _rfc3339_shaped(v)

_s_time_value(v) if _date_shaped(v)

_s_time_cmps := {"is before": "lt", "is after": "gt", "is on or after": "gte", "is on or before": "lte"}

_s_order_cmps := {"is at least": "gte", "is at most": "lte", "is more than": "gt", "is less than": "lt"}

_s_leaf_model(a) := object.union({"op": "compare", "left": _s_left_side(a.terms, object.get(a, "where", [])), "cmp": _s_derived_cmps[a.phrase.op], "right": _s_side(a.phrase)}, object.filter(a.phrase, _within_keys)) if "terms" in object.keys(a)

_s_leaf_model(a) := _s_plain_model(a) if not "terms" in object.keys(a)

_s_cond_model(c) := _s_plain_model(c) if not "terms" in object.keys(c)

_s_cond_model(c) := object.union({"op": "compare", "left": _s_bare_side(c.terms), "cmp": _s_derived_cmps[c.phrase.op], "right": _s_side(c.phrase)}, object.filter(c.phrase, _within_keys)) if "terms" in object.keys(c)

_s_derived_cmps := {"is between": "gte", "is not between": "outside", "is": "eq", "is not": "ne", "is at least": "gte", "is at most": "lte", "is more than": "gt", "is less than": "lt"}

_s_plain_model(a) := {"op": "equals", "path": _s_model_path(a.path), "value": a.phrase.value} if {
	a.phrase.op == "is"
	"value" in object.keys(a.phrase)
	not "within" in object.keys(a.phrase)
	not a.phrase.ignoring
}

_s_plain_model(a) := object.union({"op": "compare", "left": _s_model_path(a.path), "cmp": "eq", "right": _s_side(a.phrase)}, object.filter(a.phrase, {"within", "ignoring"})) if {
	a.phrase.op == "is"
	_s_side_given(a.phrase)
}

_s_plain_model(a) := object.union({"op": "compare", "left": _s_model_path(a.path), "cmp": "ne", "right": _s_side(a.phrase)}, object.filter(a.phrase, {"within", "ignoring"})) if a.phrase.op == "is not"

_s_plain_model(a) := {"op": _s_compare_ops[a.phrase.op][0], "left": _s_model_path(a.path), "cmp": _s_compare_ops[a.phrase.op][1], "right": _s_side(a.phrase)} if a.phrase.op in object.keys(_s_compare_ops)

_s_plain_model(a) := object.union({"op": "in", "path": _s_model_path(a.path), "values": _s_list(a.phrase)}, object.filter(a.phrase, {"ignoring"})) if {
	a.phrase.op == "is one of"
	not _s_field_arg(a.phrase)
}

_s_plain_model(a) := {"op": "has_type", "path": _s_model_path(a.path), "type": a.phrase.type} if a.phrase.op == "is a"

_s_plain_model(a) := {"op": "lacks_type", "path": _s_model_path(a.path), "type": a.phrase.type} if a.phrase.op == "is not a"

_s_plain_model(a) := {"op": "not_non_empty_string", "path": _s_model_path(a.path)} if a.phrase.op == "is not a non-empty string"

_s_plain_model(a) := object.union({"op": "not_in", "path": _s_model_path(a.path), "values": _s_list(a.phrase)}, object.filter(a.phrase, {"ignoring"})) if {
	a.phrase.op == "is not one of"
	not _s_field_arg(a.phrase)
}

_s_plain_model(a) := {"op": "present", "path": _s_model_path(a.path)} if a.phrase.op == "exists"

_s_plain_model(a) := {"op": "missing", "path": _s_model_path(a.path)} if a.phrase.op == "does not exist"

_s_plain_model(a) := {"op": "non_empty_string", "path": _s_model_path(a.path)} if a.phrase.op == "is a non-empty string"

_s_plain_model(a) := {"op": "empty_string_or_list", "path": _s_model_path(a.path)} if a.phrase.op == "is empty"

_s_plain_model(a) := {"op": "not_empty_string_or_list", "path": _s_model_path(a.path)} if a.phrase.op == "is not empty"

_s_plain_model(a) := {"op": _s_contains_ops[a.phrase.op], "path": _s_model_path(a.path), "value": _s_one(a.phrase)} if {
	a.phrase.op in _contains_phrases
	not _s_field_arg(a.phrase)
}

_s_plain_model(a) := {"op": "compare", "left": _s_model_path(a.path), "cmp": _s_list_cmps[a.phrase.op], "right": _s_side(a.phrase)} if {
	a.phrase.op in _contains_phrases
	"join" in object.keys(a.phrase)
}

_s_plain_model(a) := {"op": _s_contains_ops[a.phrase.op], "path": _s_model_path(a.path), "values": _s_list(a.phrase)} if {
	a.phrase.op in {"contains all of", "contains none of", "contains some of", "does not contain all of"}
	not _s_field_arg(a.phrase)
}

_s_plain_model(a) := {"op": _s_contains_ops[a.phrase.op], "path": _s_model_path(a.path), "patterns": _s_list(a.phrase)} if {
	a.phrase.op in _matches_phrases
	not _s_field_arg(a.phrase)
}

_s_plain_model(a) := object.union({"op": "compare", "left": _s_model_path(a.path), "cmp": _s_list_cmps[a.phrase.op], "right": _s_model_path(_s_list_path(a.phrase))}, object.filter(a.phrase, {"ignoring"})) if _s_field_arg(a.phrase)

_s_field_arg(ph) if {
	ph.op in _s_list_ops
	p := _s_list_path(ph)
	not "start" in object.keys(p)
}

_s_field_arg(ph) if _s_named_arg(ph)

_s_named_arg(ph) if {
	ph.op in _s_list_ops
	p := _s_list_path(ph)
	"start" in object.keys(p)
	some s in p.steps
	is_object(s)
	"named_by" in object.keys(s)
}

_s_list_cmps := {
	"is one of": "in",
	"is not one of": "not_in",
	"contains": "includes",
	"does not contain": "excludes",
	"contains all of": "includes_all",
	"contains none of": "excludes_all",
	"contains some of": "includes_some",
	"does not contain all of": "not_includes_all",
	"matches": "matches_any",
	"does not match": "not_matches_any",
}

_s_plain_model(a) := {"op": "range", "path": _s_model_path(a.path), "min": a.phrase.min, "max": a.phrase.max} if a.phrase.op == "is between"

_s_plain_model(a) := {"op": "outside_range", "path": _s_model_path(a.path), "min": a.phrase.min, "max": a.phrase.max} if a.phrase.op == "is not between"

_s_text_compare_ops := {"starts with": ["compare", "starts_with"], "ends with": ["compare", "ends_with"], "does not start with": ["compare", "not_starts_with"], "does not end with": ["compare", "not_ends_with"]}

_s_alphabetical_compare_ops := {"is alphabetically before": ["compare", "alphabetically_before"], "is alphabetically after": ["compare", "alphabetically_after"], "is alphabetically on or before": ["compare", "alphabetically_lte"], "is alphabetically on or after": ["compare", "alphabetically_gte"]}

_s_compare_ops := object.union(
	object.union({op: ["compare", cmp] | some op, cmp in _s_order_cmps}, {op: ["compare_time", cmp] | some op, cmp in _s_time_cmps}),
	object.union(_s_text_compare_ops, _s_alphabetical_compare_ops),
)

_s_contains_ops := {
	"contains": "includes",
	"does not contain": "excludes",
	"contains all of": "includes",
	"contains none of": "excludes",
	"contains some of": "includes_some",
	"does not contain all of": "not_includes_all",
	"matches": "matches_any",
	"does not match": "not_matches_any",
}

_s_side_given(ph) if "terms" in object.keys(ph)

_s_side_given(ph) if "within" in object.keys(ph)

_s_side_given(ph) if ph.ignoring

_s_side_given(ph) if "join" in object.keys(ph)

_s_side(ph) := {"literal": ph.value} if "value" in object.keys(ph)

_s_side(ph) := {"literal": ph.min} if ph.op in _between_phrases

_s_side(ph) := _s_bare_side(ph.terms) if "terms" in object.keys(ph)

_s_side(ph) := {"join": [_s_piece_side(piece) | some piece in ph.join], "text": _s_operand_text(ph)} if "join" in object.keys(ph)

_s_piece_side(piece) := {"literal": piece.value} if "value" in object.keys(piece)

_s_piece_side(piece) := _s_bare_side(piece.terms) if "terms" in object.keys(piece)

_s_bare_side([t]) := _s_term_side(t)

_s_bare_side(terms) := {"add": [_s_term_side(t) | some t in terms], "text": _s_terms_text(terms)} if count(terms) > 1

_s_left_side(terms, []) := _s_bare_side(terms)

_s_left_side(terms, where) := _s_whose_side(terms[0], where) if {
	where != []
	count(terms) == 1
	not "field_of" in object.keys(terms[0])
}

_s_left_side([t], where) := object.union(object.union(_s_list_words_of_node(t), _s_tally_alias(k, t)), {
	concat("", [k, "_of"]): _s_tally_path(k, t),
	"whose": [_s_cond_model(c) | some c in object.get(t, "field_of_where", [])],
	"kept": {"path": _s_model_path(t[k]), "whose": [_s_cond_model(c) | some c in where], "name": name},
	"text": concat("", [k, " of ", _s_distinct_text(t), name]),
}) if {
	"field_of" in object.keys(t)
	some k in _term_tally_keys
	k in object.keys(t)
	name := concat("", [_s_field_text(t), _s_path_text(t[k], "left"), _s_where_text({"where": where})])
}

_s_tally_path(k, t) := _s_model_path(t[k]) if t.field_of.alias == true

else := array.concat(_s_model_path(t[k]), _s_steps_after(_s_model_path(t.field_of)))

_s_tally_alias(k, t) := {"alias_of": _s_model_path(t.field_of)} if {
	k == "sum"
	t.field_of.alias == true
}

else := {}

_s_left_side(terms, where) := {"add": array.concat([_s_term_side(t) | some t in array.slice(terms, 0, count(terms) - 1)], [_s_whose_side(terms[count(terms) - 1], where)]), "text": concat("", [_s_terms_text(terms), _s_where_text({"where": where})])} if {
	where != []
	count(terms) > 1
}

_s_whose_side(t, where) := object.union(_s_term_side(t), {"whose": [_s_cond_model(c) | some c in where], "text": concat("", [_s_term_text(t), _s_where_text({"where": where})])})

_s_term_side(t) := {"literal": t} if is_number(t)

_s_term_side(t) := {"unit": t.unit, "elapsed_from": _s_model_path(t.elapsed_from), "elapsed_to": _s_model_path(t.elapsed_to), "text": _s_term_text(t)} if {
	is_object(t)
	"elapsed_from" in object.keys(t)
}

_s_term_side(t) := _s_model_path(t) if {
	is_object(t)
	"steps" in object.keys(t)
}

_s_term_side(t) := object.union({concat("", [k, "_of"]): _s_model_path(t[k]), "whose": [], "text": _s_term_text(t)}, _s_list_words_of_node(t)) if {
	is_object(t)
	some k in _term_tally_keys
	k in object.keys(t)
}

_s_one(ph) := ph.value if "value" in object.keys(ph)

_s_one(ph) := {"ref": _s_model_path(ph.terms[0])} if "terms" in object.keys(ph)

_s_list(ph) := ph.values if "values" in object.keys(ph)

_s_list(ph) := {"ref": _s_walked(_s_model_path(ph.path))} if "path" in object.keys(ph)

_s_walked(p) := array.concat(["$$input[]"], array.slice(p, 1, count(p))) if p[0] == "$$input"

else := array.concat(["$$params[]"], array.slice(p, 1, count(p))) if p[0] == "$$params"

else := p

_s_model_path(p) := array.concat(array.concat(_s_model_start(p), [_s_model_step(s) | some s in array.slice(p.steps, _s_first_step(p), count(p.steps))]), _s_model_position(p))

_s_model_start(p) := [concat("", ["$$", p.start])] if "start" in object.keys(p)

_s_model_start(p) := [] if {
	not "start" in object.keys(p)
	_s_itself(p)
}

_s_model_start(p) := [concat("", ["$", p.steps[0]])] if {
	not "start" in object.keys(p)
	not _s_itself(p)
	object.get(p, "alias", false) == true
}

_s_model_start(p) := [{"literal": p.steps[0]}] if {
	not "start" in object.keys(p)
	not _s_itself(p)
	object.get(p, "alias", false) != true
	_s_literal_start(p)
}

_s_model_start(p) := [p.steps[0]] if {
	not "start" in object.keys(p)
	not _s_itself(p)
	object.get(p, "alias", false) != true
	not _s_literal_start(p)
}

_s_literal_start(p) if {
	startswith(p.steps[0], "$")
	object.get(p, "part", false) != true
}

_s_literal_start(p) if object.get(p, "field", false) == true

_s_model_step(s) := s if is_string(s)

_s_model_step(s) := s.index if {
	is_object(s)
	is_number(object.get(s, "index", null))
}

_s_model_step(s) := {"ref": [concat("", ["$$", s.named_by.start]), s.named_by.steps[0]]} if {
	is_object(s)
	"named_by" in object.keys(s)
	"start" in object.keys(s.named_by)
}

_s_model_step(s) := {"named_by_field": s.named_by.steps[0]} if {
	is_object(s)
	"named_by" in object.keys(s)
	not "start" in object.keys(s.named_by)
}

_s_model_position(p) := [p.position - 1] if is_number(object.get(p, "position", null))

_s_model_position(p) := [0] if object.get(p, "position", null) == "first"

_s_model_position(p) := [0] if object.get(p, "position", null) == "last"

_s_model_position(p) := [] if not "position" in object.keys(p)

_s_marked_items(fl, parts) := [_s_sort_marked(_s_aliased_item(item, _s_names({earlier.as | some earlier in array.slice(fl.items, 0, i)}, parts)), _s_names({i.as | some i in fl.items}, parts)) | some i, item in fl.items]

_s_sort_marked(item, names) := object.union(object.remove(item, ["sorted_by"]), {"sorted_by": _s_marked(item.sorted_by, names, false)}) if "sorted_by" in object.keys(item)

else := item

_s_for_self(lines, ftext, parts) := _s_lines_self(lines, _s_names({item.as | some item in fl.items}, parts)) | {concat("", ["for: ", p]) | some p in _s_whose_self_problems(_s_marked_items(fl, parts))} if {
	is_string(ftext)
	fl := _for_line(ftext)
	"items" in object.keys(fl)
} else := set()

_s_for_written_text(lines, ftext) := concat("", ["for ", trim_space(ftext), ": ", concat(" and ", [_s_written_text(line) | some line in lines])]) if is_string(ftext)

_s_for_written_text(lines, ftext) := concat(" and ", [_s_written_text(line) | some line in lines]) if not is_string(ftext)

_s_for_problems(lines, ftext) := {concat("", ["for: ", p]) | some p in object.get(_for_line(ftext), "problems", [])} | _s_for_line_unsupported(lines, ftext) if is_string(ftext)

_s_for_problems(lines, ftext) := _s_lines_problems(lines) if not is_string(ftext)

_s_for_line_unsupported(lines, ftext) := _s_lines_problems(lines) if not "items" in object.keys(_for_line(ftext))

_s_for_line_unsupported(lines, ftext) := {concat("", ["for: ", u]) | some u in _s_for_unsupported(fl, [])} | _s_lines_problems(lines) if {
	fl := _for_line(ftext)
	"items" in object.keys(fl)
}

_s_for_unsupported(fl, assertions) := (_s_for_items_unsupported(fl) | _s_for_assertions_unsupported(assertions)) | _s_for_later_names_unsupported(fl)

_s_for_items_unsupported(fl) := {u | some item in fl.items; some u in _s_item_unsupported(item)}

_s_for_assertions_unsupported(assertions) := {u | some a in assertions; some u in _s_assertion_unsupported(a)}

_s_for_later_names_unsupported(fl) := {u | some i, item in fl.items; some u in _s_names_not_given(item, {later.as | some later in array.slice(fl.items, i, count(fl.items))})}

_s_names_not_given(x, later) := {concat("", ["unknown alias ", ref.steps[0]]) |
	some node in _s_nodes(x)
	is_object(node)
	ref := object.get(node, "named_by", {"start": ""})
	not "start" in object.keys(ref)
	ref.steps[0] in later
}

_s_item_unsupported(item) := (_s_paths_unsupported(_s_unpicked(item)) | {u | some c in object.get(item, "where", []); some u in _s_cond_unsupported(c)}) | _s_walk_too_long(_s_unpicked(item))

_s_unpicked(item) := object.union(object.remove(item, ["pick"]), {"pick": object.remove(item.pick, ["position", "from_last"])}) if "pick" in object.keys(item)

else := item

_s_for_item_model(item, names) := object.union(
	{
		"q": q,
		"path": _s_named_path(_s_model_path(item[q]), names),
		"whose": [_s_named(_s_leaf_model(c), names) | some c in object.get(item, "where", [])],
		"if_any": object.get(item, "if_any", false),
		"as": item.as,
	},
	_s_list_words_of_node(item),
) if {
	q := _s_quantifier_of(item)
	q != "pick"
}

_s_for_item_model(item, names) := {
	"q": "every",
	"path": _s_named_path(_s_model_path(_s_unpicked(item).pick), names),
	"whose": [_s_named(_s_leaf_model(c), names) | some c in object.get(item, "where", [])],
	"if_any": false,
	"as": item.as,
	"pick": object.union({"at": _s_pick_at(item.pick.position), "from_last": _s_picks_from_last(item.pick)}, object.union({"by": _s_named_key_path(_s_model_path(item.sorted_by), names) | "sorted_by" in object.keys(item)}, {"alphabetically": true | object.get(item, "alphabetically", false) == true})),
} if "pick" in object.keys(item)

_s_pick_at(n) := n if is_number(n)

_s_pick_at(n) := 1 if n in {"first", "last"}

_s_picks_from_last(p) if p.position == "last"

else := object.get(p, "from_last", false)

_s_named(m, names) := object.union(object.union(m, {f: _s_named_side(m[f], names) | some f in _ref_fields; f in object.keys(m)}), {"inputs": [_s_named_side(i, names) | some i in m.inputs] | is_array(object.get(m, "inputs", null))})

_s_named_side(side, names) := _s_named_path(side, names) if is_array(side)

_s_named_side(side, names) := object.union(side, {"add": [_s_named_tally(o, names) | some o in side.add]}) if {
	is_object(side)
	"add" in object.keys(side)
}

_s_named_side(side, names) := object.union(side, {"join": [_s_named_tally(o, names) | some o in side.join]}) if {
	is_object(side)
	"join" in object.keys(side)
}

_s_named_side(side, names) := _s_named_tally(side, names) if {
	is_object(side)
	not "add" in object.keys(side)
	not "join" in object.keys(side)
}

_s_named_tally(side, names) := _s_named_path(side, names) if is_array(side)

_s_named_tally(side, names) := object.union(side, {f: _s_named_path(side[f], names), "whose": [_s_named_cond(c, names) | some c in side.whose]}) if {
	is_object(side)
	some f in _tally_forms
	f in object.keys(side)
}

_s_named_tally(side, names) := object.union(side, {f: _s_named_path(side[f], names) | some f in ["elapsed_from", "elapsed_to"]}) if {
	is_object(side)
	"elapsed_from" in object.keys(side)
}

_s_named_tally(side, _) := side if {
	is_object(side)
	object.keys(side) & {"count_of", "sum_of", "elapsed_from"} == set()
}

_s_named_cond(c, names) := object.union(object.union(c, {f: _s_named_path(c[f], names) | some f in _ref_fields; is_array(object.get(c, f, null))}), {"right": _s_named_right(c.right, names) | is_object(object.get(c, "right", null))})

_s_named_right(side, names) := object.union(side, {f: _s_named_path(side[f], names) | some f in _tally_path_keys; is_array(object.get(side, f, null))})

_s_named_path(p, names) := [_s_named_step(i, step, names) | some i, step in p]

_s_named_key_path(p, names) := [_s_named_step(1, step, names) | some step in p]

_s_named_step(i, step, names) := concat("", ["$", step]) if {
	i == 0
	is_string(step)
	step in names
} else := {"named_by": step.named_by_field} if {
	_field_step(step)
	step.named_by_field in names
} else := step

_s_sentence_problems(parsed, pat) := ((_s_base_problems(parsed) | _s_join_problems(parsed)) | _s_ignoring_problems(parsed)) | _s_that_of_problems(parsed) if pat.ignoring

else := (_s_base_problems(parsed) | _s_join_problems(parsed)) | _s_that_of_problems(parsed)

_s_that_of_problems(parsed) := {"a that in front of the list can't have of on its right side: put the list on a for line" |
	some a in object.get(parsed, "assertions", [])
	some node in _s_kept_places(a)
	some c in object.get(node, "field_of_where", [])
	_s_holds_of(c)
}

_s_kept_places(a) := [a, a.terms[0]] if _s_kept_term(a)

else := [a]

_s_ignoring_problems(parsed) := (({concat("", [`"ignoring surrounding spaces and case" is written "ignoring case and surrounding spaces"`]) |
	some node in _s_nodes(parsed)
	is_object(node)
	object.get(node, "ignoring", "") == "surrounding spaces and case"
} | {concat("", [`"`, _s_ignoring_op(node), `" can't take ignoring `, node.ignoring]) |
	some node in _s_nodes(parsed)
	_s_ignoring_node(node)
	not _s_takes_ignoring(node)
}) | {concat("", [`"`, _s_ignoring_list_op[node.op], `" can't take ignoring `, node.ignoring, ` yet`]) |
	some node in _s_nodes(parsed)
	_s_ignoring_node(node)
	_s_ignoring_long_list_path(node)
}) | {_s_ignoring_flaw(holder, node) |
	some holder in _s_nodes(parsed)
	is_object(holder)
	node := object.get(holder, "phrase", null)
	_s_ignoring_node(node)
	_s_takes_ignoring(node)
	not _s_ignoring_long_list_path(node)
}

_s_ignoring_node(node) if {
	is_object(node)
	"op" in object.keys(node)
	is_string(object.get(node, "ignoring", null))
}

_s_takes_ignoring(node) if {
	node.op in {"is", "is not"}
	not "within" in object.keys(node)
}

_s_takes_ignoring(node) if node.op in {"is one of", "is not one of"}

_s_ignoring_list_op := {"is one of": "is in", "is not one of": "is not in"}

_s_ignoring_long_list_path(node) if {
	node.op in object.keys(_s_ignoring_list_op)
	count(node.path.steps) + count([1 | "position" in object.keys(node.path)]) > 1
}

_s_ignoring_op(node) := "within" if "within" in object.keys(node)

else := node.op

_s_ignoring_flaw(holder, node) := concat("", [`"ignoring `, node.ignoring, `" can't follow a count of, a sum of or a plus`]) if {
	"terms" in object.keys(holder)
} else := concat("", [`"ignoring `, node.ignoring, `" takes text`]) if {
	_s_not_text_written(node)
} else := concat("", [`"ignoring `, node.ignoring, `" can't take a count of, a sum of or a plus`]) if {
	terms := object.get(node, "terms", [])
	terms != []
	not _s_one_path(terms)
}

_s_not_text_written(node) if {
	"value" in object.keys(node)
	not is_string(node.value)
}

_s_not_text_written(node) if {
	some v in object.get(node, "values", [])
	not is_string(v)
}

_s_join_problems(parsed) := set() if not _s_joins(parsed)

_s_join_problems(parsed) := _s_join_flaws([node |
	_s_joins(parsed)
	some node in _s_nodes(parsed)
	is_object(node)
	_s_has_join(node)
])

_s_joins(x) if contains(json.marshal(x), `"join":`)

_s_has_join(node) if "join" in object.keys(node)

_s_has_join(node) if {
	"terms" in object.keys(node)
	"phrase" in object.keys(node)
	"join" in object.keys(node.phrase)
}

_s_join_flaws(nodes) := ((({`"followed by" takes text` |
	some node in nodes
	some piece in object.get(node, "join", [])
	"value" in object.keys(piece)
	not is_string(piece.value)
} | {`"followed by" can't take a count of, a sum of or a plus` |
	some node in nodes
	some piece in object.get(node, "join", [])
	"terms" in object.keys(piece)
	not _s_one_path(piece.terms)
}) | {concat("", [`"`, node.op, `" can't take followed by`]) |
	some node in nodes
	"join" in object.keys(node)
	node.op in object.keys(_s_takes)
}) | {`"within" can't take followed by` |
	some node in nodes
	"join" in object.keys(node)
	"within" in object.keys(node)
}) | {`"followed by" can't follow a count of, a sum of or a plus` |
	some node in nodes
	"terms" in object.keys(node)
	"join" in object.keys(object.get(node, "phrase", {}))
}

_s_text_names(text) := {concat("", ["unknown name ", m[1]]) |
	some m in regex.find_all_string_submatch_n(concat("", [_s_patterns.strings, `|(?:^|[ ,\[])(\$[A-Za-z_]\w*)`]), text, -1)
	not m[1] in {"", "$params", "$input"}
} if contains(text, "$")

else := set()

_s_base_problems(parsed) := (((((((((((((((((({concat("", [node.bare_word, " is a word of the grammar: write .", node.bare_word]) |
	some node in nodes
	is_object(node)
	"bare_word" in object.keys(node)
} | {"distinct can't go with every member of" |
	some node in nodes
	is_object(node)
	object.get(node, "member", false) == true
	object.get(node, "distinct", false) == true
	some k in {"every", "some", "count", "sum"}
	is_object(object.get(node, k, null))
}) | {concat("", [node.bad_name, " can't be an alias"]) |
	some node in nodes
	is_object(node)
	"bad_name" in object.keys(node)
}) | {concat("", [node.as, " can't be an alias"]) |
	some node in nodes
	is_object(node)
	_s_bad_name(object.get(node, "as", ""))
}) | {concat("", [name, " is given twice"]) |
	some i, item in object.get(parsed, "items", [])
	name := item.as
	parsed.items[j].as == name
	j < i
}) | _s_pick_problems(parsed)) | {"if any can't go with some" |
	some node in nodes
	is_object(node)
	"some" in object.keys(node)
	object.get(node, "if_any", false) == true
}) | {concat("", ["a ", _s_place_word(node), " goes after every, some, count of or sum of"]) |
	some node in nodes
	node != parsed
	is_object(node)
	"where" in object.keys(node)
	object.keys(node) & _item_quantifier_keys == set()
	not _s_derived_term(object.get(node, "terms", [null])[count(object.get(node, "terms", [null])) - 1])
}) | {concat("", [node.phrase.op, " can't follow a count of, a sum of or a plus"]) |
	some node in nodes
	is_object(node)
	"terms" in object.keys(node)
	not node.phrase.op in {"is", "is not", "is at least", "is at most", "is more than", "is less than", "is between", "is not between"}
}) | {"a number can't start a sentence" |
	some node in nodes
	is_object(node)
	node.terms == [node.terms[0]]
	is_number(node.terms[0])
}) | {"min above max" |
	some node in nodes
	is_object(node)
	node.op in _between_phrases
	is_number(node.min)
	is_number(node.max)
	node.min > node.max
}) | {concat("", [node.bad_index, " can't be a list position"]) |
	some node in nodes
	is_object(node)
	"bad_index" in object.keys(node)
}) | {concat("", [_s_number_problem(object.get(node, "too_long", false)), node.out_of_range]) |
	some node in nodes
	is_object(node)
	"out_of_range" in object.keys(node)
}) | {concat("", ["invalid pattern ", _json_text(v)]) |
	some node in nodes
	is_object(node)
	node.op in _matches_phrases
	some v in object.get(node, "values", [])
	not is_object(v)
	not _s_valid_pattern(v)
}) | {`"is not null" is written "exists"` |
	some node in nodes
	is_object(node)
	node.op == "is not"
	"value" in object.keys(node)
	node.value == null
}) | {concat("", [`"`, node.op, `" takes text`]) |
	some node in nodes
	is_object(node)
	node.op in _s_text_ops
	"value" in object.keys(node)
	not is_string(node.value)
}) | {concat("", [`"`, node.op, `" takes `, _s_takes[node.op]]) |
	some node in nodes
	is_object(node)
	node.op in object.keys(_s_takes)
	"value" in object.keys(node)
	not _s_takes_value(node.op, node.value)
}) | {concat("", [`"`, node.phrase.op, `" after every or some would check each item of the last list, not the list: put the walk on a for line`]) |
	some node in nodes
	is_object(node)
	object.keys(node) & _quantifier_keys != set()
	node.phrase.op in {"contains", "does not contain", "contains all of", "contains none of", "contains some of", "does not contain all of"}
}) | {`"within" only compares numbers` |
	some node in nodes
	is_object(node)
	"within" in object.keys(node)
	"value" in object.keys(node)
	not is_number(node.value)
}) | {`"within" needs a number of 0 or more` |
	some node in nodes
	is_object(node)
	is_number(node.within)
	node.within < 0
} if nodes := _s_nodes(parsed)

_s_valid_pattern(v) if {
	is_string(v)
	regex.is_valid(v)
}

_s_derived_term(t) if {
	is_object(t)
	object.keys(t) & _term_tally_keys != set()
}

_s_bad_name(name) if _s_word(name)

_s_bad_name(name) if name in _reserved_names

_s_nodes(x) := {y | walk(x, [_, y])}

_s_text_ops := {"starts with", "ends with", "does not start with", "does not end with", "is alphabetically before", "is alphabetically after", "is alphabetically on or before", "is alphabetically on or after"}

_s_self_ops := {"is", "is not", "is at least", "is at most", "is more than", "is less than", "is before", "is after", "is on or after", "is on or before"} | _s_text_ops

_s_self_term(node) := node.phrase.terms[0] if {
	node.phrase.op in _s_self_ops
	count(node.phrase.terms) == 1
	is_object(node.phrase.terms[0])
	"steps" in object.keys(node.phrase.terms[0])
}

_s_self_compared(node) if {
	is_object(node.path)
	object.remove(node.path, _term_mark_keys) == object.remove(_s_self_term(node), _term_mark_keys)
}

_s_self_problems(assertions) := ({concat("", [_s_path_text(a.path, "left"), " is compared with itself"]) |
	some a in assertions
	_s_self_compared(a)
} | _s_whose_self_problems(assertions)) | _s_sum_whose_problems(assertions)

_s_sum_whose_problems(assertions) := {concat("", ["whose ", names[0], ": sum of adds up numbers, which have no fields: to keep numbers by their value, write that instead of whose"]) |
	some a in assertions
	_s_sums(a)
	names := [n | some c in object.get(a, "where", []); not _s_that(c); some n in _s_focus_names(c)]
	count(names) > 0
} | {concat("", ["that ", names[0], ": sum of adds up numbers, which have no fields, so ", names[0], " can't be read from one: to read the subject's ", names[0], ", write ", _s_subject_mark, ".", names[0]]) |
	some a in assertions
	some conds in _s_sum_thats(a)
	names := [n | some c in conds; _s_that(c); some n in _s_focus_names(c)]
	count(names) > 0
}

_s_sum_thats(a) := [object.get(a, "where", [])] if _s_sums(a)

else := [object.get(t, "field_of_where", [])] if {
	terms := object.get(a, "terms", [])
	count(terms) == 1
	t := terms[0]
	is_object(t)
	"sum" in object.keys(t)
	"field_of" in object.keys(t)
}

_s_sums(a) if {
	terms := object.get(a, "terms", [])
	count(terms) > 0
	is_object(terms[count(terms) - 1])
	"sum" in object.keys(terms[count(terms) - 1])
	not "field_of" in object.keys(terms[count(terms) - 1])
}

_s_focus_names(c) := array.concat(
	array.concat(
		[_s_unmarked_text(c.path) | is_object(object.get(c, "path", null)); not _s_that(c); not "start" in object.keys(c.path)],
		[_s_unmarked_text(t[k]) | some t in object.get(c, "terms", []); is_object(t); some k in _term_keys; is_object(object.get(t, k, null)); not "start" in object.keys(t[k])],
	),
	array.concat(
		[_s_unmarked_text(p) | some p in _s_cond_right_paths(c.phrase); _s_focus_read(p)],
		[_s_unmarked_text(s.named_by) |
			some p in _s_cond_paths(c)
			some s in object.get(p, "steps", [])
			is_object(s)
			is_object(object.get(s, "named_by", null))
			_s_focus_read(s.named_by)
			not _s_named_key(s.named_by, object.get(c, "names", set()))
		],
	),
)

_s_named_key(key, names) if {
	is_array(object.get(key, "steps", null))
	key.steps[0] in names
	object.get(key, "dot", false) != true
}

_s_cond_paths(c) := array.concat(
	array.concat(
		[c.path | is_object(object.get(c, "path", null))],
		[t[k] | some t in object.get(c, "terms", []); is_object(t); some k in _term_keys; is_object(object.get(t, k, null))],
	),
	_s_cond_right_paths(object.get(c, "phrase", {})),
)

_s_cond_right_paths(ph) := array.concat(array.concat(_s_cond_step_terms(ph), _s_cond_count_terms(ph)), _s_cond_own_path(ph))

_s_cond_step_terms(ph) := [t | some t in object.get(ph, "terms", []); is_object(t); "steps" in object.keys(t)]

_s_cond_count_terms(ph) := [t[k] | some t in object.get(ph, "terms", []); is_object(t); some k in _term_keys; is_object(object.get(t, k, null))]

_s_cond_own_path(ph) := [ph.path | is_object(object.get(ph, "path", null))]

_s_focus_read(p) if {
	not "start" in object.keys(p)
	not _s_itself(p)
	object.get(p, "alias", false) != true
	object.get(p, "part", false) != true
}

_s_unmarked_text(p) := _s_path_text(object.remove(p, ["dot", "field", "own", "part", "alias"]), "left")

_s_whose_self_problems(holders) := {concat("", [_s_unmarked_text(w.path), " is compared with itself, because in a whose it's read from the item", _s_whose_advice(w)]) |
	some h in holders
	some w in object.get(h, "where", [])
	is_object(w)
	_s_self_compared(w)
}

_s_whose_advice(w) := concat("", [": to read the subject's ", _s_unmarked_text(w.path), ", write ", _s_subject_mark, ".", _s_unmarked_text(w.path)])

_s_subject_mark := "\u0001"

_s_marked(p, names, own) := object.union(p, {"field": true, "own": own}) if {
	_s_markable(p, names.all)
	_s_own_field(p, names.all, own)
} else := object.union(p, {"alias": true}) if {
	_s_markable(p, names.for)
	object.get(p, "dot", false) != true
} else := object.union(p, {"part": true}) if {
	own == false
	_s_markable(p, names.all)
	object.get(p, "dot", false) != true
} else := p

_s_markable(p, keys) if {
	is_object(p)
	not _s_itself(p)
	is_array(p.steps)
	not "start" in object.keys(p)
	p.steps[0] in keys
}

_s_own_field(p, aliases, true) if p.steps[0] in aliases

_s_own_field(p, _, _) if object.get(p, "dot", false) == true

_s_marked_term(t, names) := object.union(t, {f: _s_marked(t[f], names, false) |
	some f in _term_keys
	f in object.keys(t)
}) if {
	is_object(t)
	not "steps" in object.keys(t)
} else := _s_marked(t, names, false)

_s_marked_phrase(ph, names) := object.union(ph, {"terms": [_s_marked_term(t, names) | some t in ph.terms]}) if is_array(object.get(ph, "terms", null))

else := object.union(ph, {"path": _s_marked(ph.path, names, false)}) if is_object(object.get(ph, "path", null))

else := ph

_s_marked_cond(c, names) := object.union(c, {"path": _s_marked(c.path, names, true), "phrase": _s_marked_phrase(c.phrase, names), "names": names.all}) if "path" in object.keys(c)

else := object.union(c, {"terms": [_s_own_term(t, names) | some t in c.terms], "phrase": _s_marked_phrase(c.phrase, names), "names": names.all})

_s_own_term(t, names) := object.union(t, {f: _s_marked(t[f], names, true) |
	some f in _term_keys
	f in object.keys(t)
})

_s_aliased(a, names) := object.union(object.union(a, {k: _s_marked(a[k], names, false) | some k in _path_quantifier_keys; k in object.keys(a)}), object.union(
	{"phrase": _s_marked_phrase(a.phrase, names)},
	object.union(
		{"terms": [_s_marked_kept_term(t, names) | some t in a.terms] | is_array(object.get(a, "terms", null))},
		object.union(
			{"where": [_s_marked_cond(c, names) | some c in a.where] | is_array(object.get(a, "where", null))},
			{"field_of": _s_aliased_field_of(a.field_of, names) | is_object(object.get(a, "field_of", null))},
		),
	),
))

_s_aliased_field_of(p, names) := object.union(p, {"alias": true}) if {
	_s_markable(p, names.for)
	object.get(p, "dot", false) != true
} else := p

_s_marked_kept_term(t, names) := object.union(_s_marked_term(t, names), object.union(
	{"field_of_where": [_s_marked_cond(c, names) | some c in t.field_of_where] | is_array(object.get(t, "field_of_where", null))},
	{"field_of": _s_aliased_field_of(t.field_of, names) | is_object(object.get(t, "field_of", null))},
)) if is_object(t)

else := _s_marked_term(t, names)

_s_names(aliases, parts) := {"for": aliases, "all": (aliases | parts)}

_s_aliased_item(item, names) := object.union(object.union(item, {q: _s_marked(item[q], names, false) | some q in _item_quantifier_keys; q in object.keys(item)}), {"where": [_s_marked_cond(c, names) | some c in item.where] | is_array(object.get(item, "where", null))})

_s_problems(text, pat) := [concat("", ["unclosed quote at column ", _json_text(count(closed) + 1)])] if {
	closed := regex.find_all_string_submatch_n(pat.quotes, text, 1)[0][0]
	count(closed) < count(text)
} else := invalid if {
	tokens := [m[0] | some m in regex.find_all_string_submatch_n(concat("", [pat.strings, `|[^"']+`]), text, -1)]
	invalid := [concat("", ["invalid string at column ", _json_text(count(concat("", array.slice(tokens, 0, i))) + 1)]) |
		some i, token in tokens
		regex.match(`^["']`, token)
		not regex.match(pat.string, token)
	]
	count(invalid) > 0
} else := sort(problems) if {
	problems := _s_sentence_problems(_s_parsed_anyway(text, pat), pat) | _s_text_names(text)
	count(problems) > 0
} else := ["two quantifiers in one sentence: put them on a for line"] if {
	regex.match(`^(?:every|some) +\S+ +(?:every|some) `, text)
} else := [`"within" needs a number after it`] if {
	regex.match(` within$`, text)
} else := ["doesn't parse"] if {
	regex.match(`(?: named +by +|\[)\$(?:params|input)(?:[^.A-Za-z0-9_]|$)`, text)
} else := [concat("", ["nothing after the path at column ", _json_text(count(text) + 1), `: expected a phrase, like "is" or "exists"`])] if {
	regex.match(pat.quantified_path, text)
} else := sort(((_s_sentence_problems({"assertions": [pick]}, pat) | _s_text_names(text)) | {_s_pick_place})) if {
	pick := _s_pick_field_in(text, pat)
} else := [_s_bare_and] if {
	_s_bare_and_in(text, pat)
} else := [_s_distinct_misplaced] if {
	_s_distinct_misplaced_in(text, pat)
} else := ["doesn't parse"]

_s_pick_place := `a pick goes on a for line, like "for: first of items whose ok is true as x"`

_s_pick_start(text) if startswith(text, "first ")

_s_pick_start(text) if startswith(text, "last ")

_s_pick_start(text) if substring(text, 0, 5) == "item "

_s_pick_field_in(text, pat) := a if {
	_s_pick_start(text)
	m := regex.find_all_string_submatch_n(`^(?:first|last|item +[1-9][0-9]*(?: +from +last)?) +of +(\S.*)$`, text, 1)[0]
	a := _s_assertion_of(concat(" ", ["every", m[1]]), pat)
	"field_of" in object.keys(a)
	"where" in object.keys(a)
}

_s_distinct_misplaced := "distinct goes after every, some, count of or sum of"

_s_distinct_misplaced_in(text, pat) if {
	tokens := [m[0] | some m in regex.find_all_string_submatch_n(concat("", [`(?:`, pat.strings, `|[^ ])+`]), trim_space(text), -1)]
	some i, word in tokens
	word == "distinct"
	i > 0
	i + 1 < count(tokens)
	not _s_distinct_after(array.slice(tokens, max([0, i - 2]), i))
}

_s_distinct_after(before) if before[count(before) - 1] in _quantifier_words

_s_distinct_after(before) if {
	count(before) == 2
	before[0] in _term_tally_keys
	before[1] == "of"
}

_s_bare_and := "a condition after and starts with whose or that"

_s_bare_and_in(text, pat) if {
	tokens := [m[0] | some m in regex.find_all_string_submatch_n(concat("", [`(?:`, pat.strings, `|[^ ])+`]), trim_space(text), -1)]
	some i, word in tokens
	word in {"whose", "that"}
	some j, token in tokens
	j > i
	token == "and"
	before := array.slice(tokens, 0, j)
	count([1 | some t in before; t == "between"]) <= count([1 | some t in before; t == "and"])
	next := tokens[j + 1]
	not next in {"whose", "that", "every", "some", "count", "sum", "first", "last", "item"}
	not regex.match(`^["'$0-9-]`, next)
}

_s_parsed_anyway(text, pat) := {"assertions": assertions} if {
	pieces := _s_assertion_pieces(text, pat)
	assertions := [_s_assertion_of(a, pat) | some a in pieces]
	count(assertions) == count(pieces)
	count(pieces) > 0
} else := {"items": items} if {
	pieces := _s_pieces(pat.for_items, text)
	items := [_s_for_item_of(a, pat) | some a in pieces]
	count(items) == count(pieces)
	count(pieces) in {1, 2}
} else := _s_from_plain(text, pat)

_s_number_problem(false) := "number out of range: "

_s_number_problem(true) := concat("", [_too_long_problem, ": "])

_assertion_kinds(kinds) if {
	every k in kinds {
		k == "assertion"
	}
}

_s_patterns := _s_pattern_set("")

_s_ignoring_words := `case(?: +and +surrounding +spaces)?|surrounding +spaces(?: +and +case)?`

_s_ignoring_patterns := object.union(
	_s_pattern_set(concat("", [`(?: +ignoring +(?:`, _s_ignoring_words, `))?`])),
	{"ignoring": concat("", [`^(.*\S) +ignoring +(`, _s_ignoring_words, `)$`])},
)

_s_patterns_for(raw) := _s_ignoring_patterns if contains(raw, "ignoring")

else := _s_patterns

_s_pattern_set(tail) := {
	"assertions": concat("", [`(`, assertion, `)(?: +and +|$)`]),
	"assertion": concat("", [`^(?:(every|some) +(`, qpath, `)|(`, left, `))(?: +(`, conds, `))?(, +if +any,)? +(`, phrase, `)$`]),
	"for_items": concat("", [`(`, for_item, `)(?:, +|$)`]),
	"for_item": concat("", [`^(?:(every|some) +)?(`, qpath, `)(?: +(`, conds, `))?(?: +sorted +by +(`, path, `)( +alphabetically)?)?(, +if +any,)? +as +(`, key, `)$`]),
	"from": concat("", [`^(`, qpath, `)(?: +named +by +each +of +(`, rpath, `))?(?: +(`, from_conds, `))?$`]),
	"from_conds": concat("", [`(`, from_cond, `)(?: +and +|$)`]),
	"from_cond": concat("", [`^(?:whose +(?:(every|some) +(`, qpath, `)(, +if +any,)?|(`, left, `)) +|that +)(`, phrase, `)$`]),
	"conds": concat("", [`(`, cond, `)(?: +and +|$)`]),
	"cond": concat("", [`^(?:whose +(`, left, `) +|that +)(`, phrase, `)$`]),
	"phrases": phrases,
	"kinds": object.union({kind[0]: concat("", [`^(?:`, kind[1], `)$`]) | some kind in kinds}, {"operand": concat("", [`^(?:`, joined, `)$`]), "operand_within": concat("", [`^(?:`, joined, `(?: +within +`, num, `)?)$`])}),
	"plain": concat("", [`^(`, path, `) +(\S.*)$`]),
	"quantified": concat("", [`^(every|some) +(`, qpath, `) +(\S.*)$`]),
	"path": concat("", [`^`, path, `$`]),
	"path_parts": concat("", [`^(?:(item +([1-9][0-9]*)( +from +last)?|first|last) +of +)?(`, start, `)((?:`, step, `)*)$`]),
	"steps": concat("", [`\.(`, key, `|`, dq, `)| +named +by +(`, ref, `)|\[(`, ref, `)\]|\[(`, dq, `)\]|\[(0|[1-9][0-9]*)\]`]),
	"terms": concat("", [`(`, term, `)(?: +plus +|$)`]),
	"number": concat("", [`^`, num, `$`]),
	"derived": concat("", [`^(count|sum) +of +(`, qpath, `)$`]),
	"elapsed": concat("", [`^(seconds|minutes|hours|days|weeks) +elapsed +from +(`, path, `) +to +(`, path, `)$`]),
	"value": concat("", [`^`, value, `$`]),
	"values": concat("", [`^`, values, `$`]),
	"each_value": value,
	"range": concat("", [`^(`, num, `) +and +(`, num, `)$`]),
	"operand_within": concat("", [`^(`, joined, `)(?: +within +(`, num, `))?$`]),
	"join": concat("", [`^(`, single, `)((?:`, later, `)+)$`]),
	"join_rest": concat("", [` +followed +by +(`, value, `|`, rpath, `)`]),
	"quotes": `^(?:"(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*'|[^"']+)*`,
	"strings": `"(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*'`,
	"string": concat("", [`^(?:`, dq, `|`, sq, `)$`]),
	"quantified_path": concat("", [`^(?:(?:every|some) +)?`, qpath, `$`]),
	"pieces": {"key": key, "dq": dq, "step": step, "path": path, "qpath": qpath, "left": left, "phrase": phrase, "conds": conds},
} if {
	key := `[A-Za-z_][A-Za-z0-9_-]*`
	dq := `"(?:[^"\\\x00-\x1f]|\\["\\/bfnrt]|\\u[0-9a-fA-F]{4})*"`
	sq := `'(?:[^'\\\x00-\x1f]|\\[^\x00-\x1f])*'`
	num := `-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?`
	name := `\$[A-Za-z_]\w*`
	ref := concat("", [name, `(?:\.(?:`, key, `|`, dq, `))?|`, key])
	step := concat("", [`\.(?:`, key, `|`, dq, `)| +named +by +(?:`, ref, `)|\[(?:`, ref, `|`, dq, `|0|[1-9][0-9]*)\]`])
	start := concat("", [name, `|\.?(?:`, key, `|`, dq, `)`])
	rstart := concat("", [name, `|`, key, `|\.(?:`, key, `|`, dq, `)`])
	pos := `(?:item +[1-9][0-9]*(?: +from +last)?|first|last) +of +`
	plain := concat("", [`(?:`, start, `)(?:`, step, `)*`])
	path := concat("", [`(?:`, pos, `)?`, plain])
	qpath := concat("", [`(?:distinct +)?(?:member +of +)?`, path])
	rpath := concat("", [`(?:`, pos, `)?(?:`, rstart, `)(?:`, step, `)*`])
	elapsed := concat("", [`(?:seconds|minutes|hours|days|weeks) +elapsed +from +`, path, ` +to +`, path])
	derived := concat("", [`(?:(?:count|sum) +of +`, qpath, `|`, elapsed, `)`])
	term := concat("", [`(?:`, derived, `|`, rpath, `|`, num, `)`])
	terms := concat("", [term, `(?: +plus +`, term, `)*`])
	left := concat("", [`(?:`, path, `|`, terms, `)`])
	value := concat("", [`(?:`, dq, `|`, sq, `|`, num, `|true|false|null)`])
	values := concat("", [value, `(?:, *`, value, `)*`])
	single := concat("", [`(?:`, num, `(?: +plus +`, term, `)+|`, value, `|(?:`, derived, `|`, rpath, `)(?: +plus +`, term, `)*)`])
	later := concat("", [` +followed +by +(?:`, value, `|`, rpath, `)`])
	bit := `(?:[^\s"'\\]|"(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*'|\\.)+`
	roughly := concat("", [` +followed +by +(?:`, pos, `)?`, bit, `(?: +named +by +`, bit, `)*`])
	operand := single
	joined := concat("", [single, `(?:`, later, `)*`])
	list := concat("", [`(?:`, values, `|`, rpath, `)`])
	type := `(?:list|string|number|boolean|object)`
	phrases := [
		["is not one of", `is +not +(?:one +of|in) +`, list, "list"],
		["is one of", `is +(?:one +of|in) +`, list, "list"],
		["is a non-empty string", `is +(?:not +)?a +non-empty +string`, ``, "none", [["not", "is not a non-empty string"]]],
		["is a", `is +(?:not +)?an? +`, type, "type", [["not", "is not a"]]],
		["is not empty", `is +not +empty`, ``, "none"],
		["is empty", `is +empty`, ``, "none"],
		["does not exist", `does +not +exist`, ``, "none"],
		["exists", `exists`, ``, "none"],
		["contains all of", `(?:contains|does +not +contain) +all +of +`, list, "list", [["not", "does not contain all of"]]],
		["contains none of", `contains +(?:none|some) +of +`, list, "list", [["some", "contains some of"]]],
		["does not contain", `does +not +contain +`, operand, "operand"],
		["contains", `contains +`, operand, "operand"],
		["does not match", `does +not +match +`, list, "list"],
		["matches", `matches +`, list, "list"],
		["starts with", `(?:starts|does +not +start) +with +`, operand, "operand", [["not", "does not start with"]]],
		["ends with", `(?:ends|does +not +end) +with +`, operand, "operand", [["not", "does not end with"]]],
		["is alphabetically before", `is +alphabetically +(?:on +or +)?before +`, operand, "operand", [["on", "is alphabetically on or before"]]],
		["is alphabetically after", `is +alphabetically +(?:on +or +)?after +`, operand, "operand", [["on", "is alphabetically on or after"]]],
		["is at least", `is +at +least +`, operand, "operand"],
		["is at most", `is +at +most +`, operand, "operand"],
		["is more than", `is +more +than +`, operand, "operand"],
		["is less than", `is +less +than +`, operand, "operand"],
		["is between", `is +(?:not +)?between +`, concat("", [num, ` +and +`, num]), "range", [["not", "is not between"]]],
		["is on or after", `is +on +or +after +`, operand, "operand"],
		["is on or before", `is +on +or +before +`, operand, "operand"],
		["is before", `is +before +`, operand, "operand"],
		["is after", `is +after +`, operand, "operand"],
		["is not", `(?:is +not|does +not +equal) +`, concat("", [operand, `(?: +within +`, num, `)?`]), "operand_within"],
		["is", `(?:is +equal +to|equals|is) +`, concat("", [operand, `(?: +within +`, num, `)?`]), "operand_within"],
	]
	kinds := [
		["none", ``],
		["type", type],
		["range", concat("", [num, ` +and +`, num])],
		["list", list],
		["operand", operand],
		["operand_within", concat("", [operand, `(?:`, roughly, `)*(?: +within +`, num, `)?`])],
	]
	phrase := concat("", [`(?:`, concat("|", [concat("", [`(?:`, concat("|", [ph[1] | some ph in phrases; ph[3] == kind[0]]), `)`, kind[1]]) | some kind in kinds]), `)(?:`, roughly, `)*`, tail])
	cond := concat("", [`(?:whose +(?:`, derived, `|`, path, `) +|that +)(?:`, phrase, `)`])
	conds := concat("", [cond, `(?: +and +`, cond, `)*`])
	from_cond := concat("", [`(?:whose +(?:(?:every|some) +`, qpath, `(?:, +if +any,)?|(?:`, derived, `|`, path, `)) +|that +)(?:`, phrase, `)`])
	from_conds := concat("", [from_cond, `(?: +and +`, from_cond, `)*`])
	assertion := concat("", [`(?:(?:every|some) +`, qpath, `|`, left, `)(?: +`, conds, `)?(?:, +if +any,)? +(?:`, phrase, `)`])
	for_item := concat("", [`(?:(?:every|some) +)?`, qpath, `(?: +`, conds, `)?(?: +sorted +by +`, path, `(?: +alphabetically)?)?(?:, +if +any,)? +as +`, key])
}

_s_kept_patterns := _s_kept_pattern_set(_s_patterns.pieces)

_s_kept_ignoring_patterns := _s_kept_pattern_set(_s_ignoring_patterns.pieces)

_s_kept_patterns_for(pat) := _s_kept_ignoring_patterns if pat.ignoring

else := _s_kept_patterns

_s_kept_pattern_set(p) := {
	"assertions": concat("", [`((?:(?:every|some) +`, p.qpath, `|`, p.left, `|(?:every|some|count +of|sum +of) +`, field_of, `)(?: +`, p.conds, `)?(?:, +if +any,)? +(?:`, p.phrase, `))(?: +and +|$)`]),
	"assertion": concat("", [`^(every|some|count +of|sum +of) +(`, field_of, `)(?: +(`, p.conds, `))?(, +if +any,)? +(`, p.phrase, `)$`]),
	"field_of": concat("", [`^(?:(distinct) +)?(`, xpath, `)((?: +`, fronts, `)?) +of +(`, p.path, `)$`]),
} if {
	xpath := concat("", [`\.?(?:`, p.key, `|`, p.dq, `)(?:`, p.step, `)*`])
	fronts := concat("", [`that +(?:`, p.phrase, `)(?: +and +that +(?:`, p.phrase, `))*`])
	field_of := concat("", [`(?:distinct +)?`, xpath, `(?: +`, fronts, `)? +of +`, p.path])
}

_s_may_keep(text) if {
	contains(text, " of ")
	some word in ["every ", "some ", "count ", "sum "]
	contains(text, word)
}

_s_word(key) if key in _s_words

_s_word("ignoring")

_s_words := {
	"a", "after", "alphabetically", "an", "and", "as", "at", "before", "between", "count", "days", "distinct",
	"each", "empty", "equal", "every", "false", "first", "hours", "in", "item", "last", "less", "minutes",
	"more", "named", "not", "null", "of", "on", "one", "or", "plus", "seconds", "some", "sorted",
	"sum", "that", "to", "true", "weeks", "whose", "within",
}

_s_assertion_pieces(text, pat) := pieces if {
	pieces := _s_pieces(pat.assertions, text)
} else := _s_pieces(_s_kept_patterns_for(pat).assertions, text) if _s_may_keep(text)

_s_pieces(pattern, text) := [m[1] | some m in matches] if {
	matches := regex.find_all_string_submatch_n(pattern, text, -1)
	concat("", [m[0] | some m in matches]) == text
}

_sentence(raw) := {"assertions": [assertion]} if {
	pat := _s_patterns_for(raw)
	m := regex.find_all_string_submatch_n(pat.plain, trim_space(raw), 1)[0]
	assertion := {"path": _s_path_of(m[1], pat), "phrase": _s_phrase_of(m[2], pat)}
	count(_s_sentence_problems({"assertions": [assertion]}, pat)) == 0
	count(_s_text_names(trim_space(raw))) == 0
} else := {"assertions": [assertion]} if {
	pat := _s_patterns_for(raw)
	m := regex.find_all_string_submatch_n(pat.quantified, trim_space(raw), 1)[0]
	assertion := object.union({m[1]: _s_qpath_of(m[2], pat), "phrase": _s_phrase_of(m[3], pat)}, _s_list_words_of(m[2]))
	count(_s_sentence_problems({"assertions": [assertion]}, pat)) == 0
	count(_s_text_names(trim_space(raw))) == 0
} else := {"assertions": assertions} if {
	pat := _s_patterns_for(raw)
	text := trim_space(raw)
	pieces := _s_assertion_pieces(text, pat)
	assertions := [_s_assertion_of(a, pat) | some a in pieces]
	count(assertions) == count(pieces)
	count(pieces) > 0
	count(_s_sentence_problems({"assertions": assertions}, pat)) == 0
	count(_s_text_names(text)) == 0
} else := {"problems": _s_problems(trim_space(raw), _s_patterns_for(raw))}

_for_line(raw) := {"items": items} if {
	pat := _s_patterns_for(raw)
	text := trim_space(raw)
	pieces := _s_pieces(pat.for_items, text)
	items := [_s_for_item_of(a, pat) | some a in pieces]
	count(items) == count(pieces)
	count(pieces) in {1, 2}
	count(_s_sentence_problems({"items": items}, pat)) == 0
	count(_s_text_names(text)) == 0
} else := {"problems": sort(names)} if {
	pat := _s_patterns_for(raw)
	text := trim_space(raw)
	names := _s_text_names(text)
	count(names) > 0
	pieces := _s_pieces(pat.for_items, text)
	items := [_s_for_item_of(a, pat) | some a in pieces]
	count(items) == count(pieces)
	count(pieces) in {1, 2}
	count(_s_sentence_problems({"items": items}, pat)) == 0
} else := {"problems": _for_line_problems(trim_space(raw), _s_patterns_for(raw))}

_for_line_problems(text, pat) := ["a for line holds two items at most"] if {
	pieces := _s_pieces(pat.for_items, text)
	count(pieces) > 2
	count([a | some a in pieces; _s_for_item_of(a, pat)]) == count(pieces)
} else := [`an item starts with "every", "some" or a position, like "last of"`] if {
	not regex.match(`^(?:every|some|first|last|item) `, text)
} else := [`an item ends with "as" and a name, like "every pull_requests as pr"`] if {
	not regex.match(` as +[^ ,]+$`, text)
} else := _s_problems(text, pat)

_from_line(raw) := line if {
	pat := _s_patterns_for(raw)
	line := _s_from_of(trim_space(raw), pat)
	count(_s_sentence_problems(line, pat)) == 0
	count(_s_text_names(trim_space(raw))) == 0
} else := {"problems": sort(names), "parsed": line} if {
	pat := _s_patterns_for(raw)
	line := _s_from_of(trim_space(raw), pat)
	count(_s_sentence_problems(line, pat)) == 0
	names := _s_text_names(trim_space(raw))
	count(names) > 0
} else := {"problems": _from_problems(_s_after_every(trim_space(raw)), _s_patterns_for(raw))}

_from_problems(text, pat) := ["a condition after whose can't have a whose of its own"] if {
	_s_problems(text, pat) in [["doesn't parse"], [_s_bare_and]]
	regex.match(` +whose +(?:.* +and +whose +)?(?:(?:every|some) +|(?:count|sum) +of +)\S+ +whose +`, text)
} else := _s_problems(text, pat)

_s_pick_problems(parsed) := (((({_s_distinct_misplaced |
	some item in object.get(parsed, "items", [])
	"pick" in object.keys(item)
	object.get(item, "distinct", false) == true
} | {`an item starts with "every", "some" or a position, like "last of"` |
	some item in object.get(parsed, "items", [])
	not "position" in object.keys(object.get(item, "pick", {"position": 1}))
}) | {`"sorted by" goes after a position, like "last of", not after every or some` |
	some item in object.get(parsed, "items", [])
	"sorted_by" in object.keys(item)
	not "pick" in object.keys(item)
}) | {"if any can't go with a position" |
	some item in object.get(parsed, "items", [])
	"pick" in object.keys(item)
	object.get(item, "if_any", false) == true
}) | {`"sorted by" reads a field of each item` |
	some item in object.get(parsed, "items", [])
	object.keys(item.sorted_by) & _sort_keys != set()
}) | {concat("", [`"sorted by" reads a field of the item, not `, name, ": write .", name]) |
	some item in object.get(parsed, "items", [])
	object.keys(item.sorted_by) & _sort_keys == set()
	object.get(item.sorted_by, "dot", false) != true
	name := item.sorted_by.steps[0]
	name in {i.as | some i in parsed.items}
}

_s_after_every(text) := m[1] if {
	m := regex.find_all_string_submatch_n(`^every +(\S.*)$`, text, 1)[0]
} else := text

_s_from_of(text, pat) := object.union(_s_from_plain(m[1], pat), {"every": true}) if {
	m := regex.find_all_string_submatch_n(`^every +(\S.*)$`, text, 1)[0]
} else := _s_from_plain(text, pat)

_s_from_plain(text, pat) := object.union(_s_from_path_line(rest, pat), {"member": true}) if {
	contains(text, "member ")
	rest := _s_member_rest(text)
} else := _s_from_path_line(text, pat)

_s_member_rest(text) := concat("", ["distinct ", _s_after_member(trim_left(substring(text, 9, -1), " "))]) if startswith(text, "distinct ")

else := _s_after_member(text)

_s_after_member(text) := rest if {
	startswith(text, "member ")
	after := trim_left(substring(text, 7, -1), " ")
	startswith(after, "of ")
	rest := trim_left(substring(after, 3, -1), " ")
	rest != ""
}

_s_from_path_line(text, pat) := object.union(object.union({"path": _s_qpath_of(m[1], pat)}, _s_list_words_of(m[1])), object.union(_s_each_of(m[2], pat), _s_from_where_of(m[3], pat))) if {
	m := regex.find_all_string_submatch_n(pat.from, text, 1)[0]
}

_s_member_text(a) := "member of " if object.get(a, "member", false) == true

else := ""

_s_each_of("", _) := {}

_s_each_of(text, pat) := {"named_by_each_of": _s_path_of(text, pat)} if text != ""

_s_assertion_of(text, pat) := _s_assertion_at(regex.find_all_string_submatch_n(pat.assertion, text, 1), text, pat)

_s_assertion_at([m], _, pat) := object.union(
	object.union({m[1]: _s_qpath_of(m[2], pat), "phrase": _s_phrase_of(m[6], pat)}, _s_list_words_of(m[2])),
	object.union(_s_where_of(m[4], pat), _s_if_any(m[5])),
) if m[1] != ""

_s_assertion_at([m], _, pat) := object.union(_s_left_of(m[3], pat), object.union(_s_where_of(m[4], pat), {"phrase": _s_phrase_of(m[6], pat)})) if {
	m[1] == ""
	m[5] == ""
}

_s_assertion_at([], text, pat) := _s_kept_assertion(regex.find_all_string_submatch_n(_s_kept_patterns_for(pat).assertion, text, 1)[0], pat) if _s_may_keep(text)

_s_kept_assertion(m, pat) := object.union(
	object.union(_s_kept_list(m[1], m[2], m[3], pat), {"phrase": _s_phrase_of(m[5], pat)}),
	_s_if_any(m[4]),
) if m[1] in {"every", "some"}

_s_kept_assertion(m, pat) := object.union({"terms": [object.remove(kept, ["where"])], "phrase": _s_phrase_of(m[5], pat)}, object.filter(kept, {"where"})) if {
	word := split(m[1], " ")[0]
	word in {"count", "sum"}
	m[4] == ""
	kept := _s_kept_list(word, m[2], m[3], pat)
}

_s_kept_list(word, text, conds, pat) := object.union(object.union({word: list, "field_of": field}, distinct), object.union(fronts, _s_where_of(conds, pat))) if {
	m := regex.find_all_string_submatch_n(_s_kept_patterns_for(pat).field_of, text, 1)[0]
	_s_field_name(m[2])
	not regex.match(`^(?:item +[1-9][0-9]*(?: +from +last)?|first|last) +of +`, m[4])
	list := _s_path_of(m[4], pat)
	field := _s_unlifted_path_of(m[2], pat)
	distinct := {"distinct": true | m[1] != ""}
	fronts := {"field_of_where": w | some w in _s_where_of(trim_left(m[3], " "), pat)}
	_s_kept_whose(conds, object.get(fronts, "field_of_where", []), field)
} else := object.union(object.union({word: _s_path_of(concat(".", [m[4], trim_prefix(m[2], ".")]), pat)}, {"distinct": true | m[1] != ""}), _s_where_of(trim_left(m[3], " "), pat)) if {
	conds == ""
	m := regex.find_all_string_submatch_n(_s_kept_patterns_for(pat).field_of, text, 1)[0]
	_s_field_name(m[2])
	not regex.match(`^(?:item +[1-9][0-9]*(?: +from +last)?|first|last) +of +`, m[4])
}

_s_field_name(text) if not regex.match(`^member(?:[.\[ ]|$)`, text)

_s_kept_whose(conds, _, _) if conds != ""

_s_kept_whose("", fronts, _) if {
	some c in fronts
	_s_holds_of(c)
}

_s_kept_whose("", _, field) if "bare_word" in object.keys(field)

_s_holds_of(c) if {
	walk(c.phrase, [_, node])
	is_object(node)
	_s_of_node(node)
}

_s_of_node(node) if "count" in object.keys(node)

_s_of_node(node) if "sum" in object.keys(node)

_s_of_node(node) if {
	"position" in object.keys(node)
	object.get(node, "bracketed", false) != true
}

_s_for_item_of(text, pat) := out if {
	m := regex.find_all_string_submatch_n(pat.for_item, text, 1)[0]
	out := object.union(
		object.union({_s_item_word(m[1]): _s_item_path_of(m[1], _s_unmember(_s_undistinct(m[2])), pat), "as": m[7]}, _s_list_words_of(m[2])),
		object.union(object.union(_s_where_of(m[3], pat), _s_if_any(m[6])), _s_sorted_by(m[4], m[5], pat)),
	)
}

_s_item_path_of("", text, pat) := _s_unlifted_path_of(text, pat)

_s_item_path_of(q, text, pat) := _s_path_of(text, pat) if q != ""

_s_item_word("") := "pick"

_s_item_word(q) := q if q != ""

_s_sorted_by("", _, _) := {}

_s_sorted_by(text, "", pat) := {"sorted_by": _s_unlifted_path_of(text, pat)} if text != ""

_s_sorted_by(text, alphabetically, pat) := {"sorted_by": _s_unlifted_path_of(text, pat), "alphabetically": true} if {
	text != ""
	alphabetically != ""
}

_s_alphabetically_text(item) := " alphabetically" if object.get(item, "alphabetically", false) == true

else := ""

_s_if_any("") := {}

_s_if_any(text) := {"if_any": true} if text != ""

_s_where_of("", _) := {}

_s_where_of(text, pat) := {"where": conds} if {
	text != ""
	pieces := _s_pieces(pat.conds, text)
	conds := [_s_cond_of(c, pat) | some c in pieces]
	count(conds) == count(pieces)
}

_s_from_where_of("", _) := {}

_s_from_where_of(text, pat) := {"where": conds} if {
	text != ""
	pieces := _s_pieces(pat.from_conds, text)
	conds := [_s_from_cond_of(c, pat) | some c in pieces]
	count(conds) == count(pieces)
}

_s_from_cond_of(text, pat) := object.union(object.union({m[1]: _s_qpath_of(m[2], pat), "phrase": _s_phrase_of(m[5], pat)}, _s_list_words_of(m[2])), _s_if_any(m[3])) if {
	m := regex.find_all_string_submatch_n(pat.from_cond, text, 1)[0]
	m[1] != ""
}

_s_from_cond_of(text, pat) := object.union(_s_left_of(m[4], pat), {"phrase": _s_phrase_of(m[5], pat)}) if {
	m := regex.find_all_string_submatch_n(pat.from_cond, text, 1)[0]
	m[1] == ""
	m[4] != ""
}

_s_from_cond_of(text, pat) := {"path": _s_that_path, "phrase": _s_phrase_of(m[5], pat)} if {
	m := regex.find_all_string_submatch_n(pat.from_cond, text, 1)[0]
	m[1] == ""
	m[4] == ""
}

_s_that_path := {"steps": ["that"], "that": true}

_s_place_word(node) := "that" if object.get(node.where[0], ["path", "that"], false) == true

else := "whose"

_s_cond_of(text, pat) := object.union(_s_left_of(m[1], pat), {"phrase": _s_phrase_of(m[2], pat)}) if {
	m := regex.find_all_string_submatch_n(pat.cond, text, 1)[0]
	m[1] != ""
}

_s_cond_of(text, pat) := {"path": _s_that_path, "phrase": _s_phrase_of(m[2], pat)} if {
	m := regex.find_all_string_submatch_n(pat.cond, text, 1)[0]
	m[1] == ""
}

_s_left_of(text, pat) := {"path": _s_path_of(text, pat)} if {
	regex.match(pat.path, text)
} else := {"terms": _s_terms_of(text, pat)}

_s_terms_of(text, pat) := terms if {
	pieces := _s_pieces(pat.terms, text)
	terms := [_s_term_of(t, pat) | some t in pieces]
	count(terms) == count(pieces)
}

_s_term_of(text, pat) := _s_number(text) if {
	regex.match(pat.number, text)
} else := object.union({m[1]: _s_qpath_of(m[2], pat)}, _s_list_words_of(m[2])) if {
	m := regex.find_all_string_submatch_n(pat.derived, text, 1)[0]
} else := {"unit": m[1], "elapsed_from": _s_path_of(m[2], pat), "elapsed_to": _s_path_of(m[3], pat)} if {
	m := regex.find_all_string_submatch_n(pat.elapsed, text, 1)[0]
} else := _s_path_of(text, pat)

_s_path_of(text, pat) := _s_lifted(_s_unlifted_path_of(text, pat))

_s_qpath_of(text, pat) := _s_path_of(_s_unmember(_s_undistinct(text)), pat)

_s_unmember(text) := m[1] if {
	startswith(text, "member ")
	m := regex.find_all_string_submatch_n(`^member +of +(\S.*)$`, text, 1)[0]
} else := text

_s_list_words_of(text) := object.union(_s_distinct_of(text), {"member": true}) if {
	contains(text, "member ")
	_s_unmember(_s_undistinct(text)) != _s_undistinct(text)
} else := _s_distinct_of(text)

_s_undistinct(text) := m[1] if {
	m := regex.find_all_string_submatch_n(`^distinct +(\S.*)$`, text, 1)[0]
} else := text

_s_distinct_of(text) := {"distinct": true} if _s_undistinct(text) != text

else := {}

_s_distinct_of_node(a) := {"distinct": true} if object.get(a, "distinct", false) == true

else := {}

_s_list_words_of_node(a) := object.union(_s_distinct_of_node(a), {"member": true | object.get(a, "member", false) == true})

_s_distinct_text(a) := "distinct " if object.get(a, "distinct", false) == true

else := ""

_s_unlifted_path_of(text, pat) := object.union(_s_position_of(m[1], m[2], m[3]), _s_start_of(m[4], _s_steps_of(m[5], pat))) if {
	m := regex.find_all_string_submatch_n(pat.path_parts, text, 1)[0]
}

_s_lifted(path) := object.union(object.union(object.remove(path, ["steps"]), object.remove(last, ["index"])), {"bracketed": true, "position": last.index + 1, "steps": array.slice(path.steps, 0, count(path.steps) - 1)}) if {
	not "position" in object.keys(path)
	not _s_itself(path)
	last := path.steps[count(path.steps) - 1]
	is_object(last)
	"index" in object.keys(last)
} else := path

_s_position_of("", _, _) := {}

_s_position_of(word, "", _) := {"position": word} if word != ""

_s_position_of(_, digits, "") := _s_counted("position", digits) if digits != ""

_s_position_of(_, digits, from_last) := object.union(_s_counted("position", digits), {"from_last": true}) if {
	digits != ""
	from_last != ""
}

_s_start_of("$params", steps) := {"start": "params", "steps": steps}

_s_start_of("$input", steps) := {"start": "input", "steps": steps}

_s_start_of(key, steps) := {"start": key, "steps": steps} if {
	startswith(key, "$")
	not key in _reserved_name_markers
}

_s_start_of(key, steps) := {"steps": array.concat([key], steps), "bare_word": key} if {
	_s_word(key)
}

_s_start_of(key, steps) := {"steps": array.concat([_s_key_of(key)], steps)} if {
	not _s_word(key)
	not startswith(key, "$")
	not startswith(key, ".")
}

_s_start_of(key, steps) := {"steps": array.concat([_s_key_of(substring(key, 1, -1))], steps), "dot": true} if startswith(key, ".")

_s_key_of(text) := json.unmarshal(text) if startswith(text, `"`)

_s_key_of(text) := text if not startswith(text, `"`)

_s_steps_of(text, pat) := steps if {
	matches := regex.find_all_string_submatch_n(pat.steps, text, -1)
	concat("", [m[0] | some m in matches]) == text
	steps := [_s_step_of(m) | some m in matches]
	count(steps) == count(matches)
}

_s_step_of(m) := _s_key_of(m[1]) if m[1] != ""

_s_step_of(m) := {"named_by": _s_ref_of(m[2])} if m[2] != ""

_s_step_of(m) := {"named_by": _s_ref_of(m[3])} if m[3] != ""

_s_step_of(m) := _s_key_of(m[4]) if m[4] != ""

_s_step_of(m) := _s_counted("index", m[5]) if m[5] != ""

_s_counted(f, digits) := {f: to_number(digits)} if to_number(digits) <= 9007199254740991

_s_counted(f, digits) := {f: to_number(digits), "bad_index": digits} if to_number(digits) > 9007199254740991

_s_ref_of(text) := {"start": "params", "steps": [_s_key_of(substring(text, 8, -1))]} if startswith(text, "$params.")

_s_ref_of(text) := {"start": "input", "steps": [_s_key_of(substring(text, 7, -1))]} if startswith(text, "$input.")

_s_ref_of(text) := {"start": name, "steps": steps} if {
	m := regex.find_all_string_submatch_n(`^(\$[A-Za-z_][A-Za-z0-9_]*)(?:\.(.*))?$`, text, 1)[0]
	name := m[1]
	not name in _reserved_name_markers
	steps := [_s_key_of(m[2]) | m[2] != ""]
}

_s_ref_of(text) := {"steps": [text]} if {
	not startswith(text, "$")
	not _s_bad_name(text)
}

_s_ref_of(text) := {"steps": [text], "bad_name": text} if _s_bad_name(text)

_s_phrase_of(text, pat) := object.union(bare, {"ignoring": concat(" ", [w | some w in split(m[2], " "); w != ""])}) if {
	contains(text, " ignoring ")
	m := regex.find_all_string_submatch_n(pat.ignoring, text, 1)[0]
	bare := _s_bare_phrase_of(m[1], pat)
	not bare.op in _s_text_phrase_ops
} else := _s_bare_phrase_of(text, pat)

_s_text_phrase_ops := {
	"contains", "does not contain", "contains all of", "contains none of", "contains some of", "does not contain all of",
	"starts with", "ends with", "does not start with", "does not end with",
	"is alphabetically before", "is alphabetically after", "is alphabetically on or before", "is alphabetically on or after",
}

_s_bare_phrase_of(text, pat) := object.union({"op": _s_op_of(pat.phrases[hit[0]], text, hit[1])}, _s_args_of(pat.phrases[hit[0]][3], hit[1], pat)) if {
	hits := [[i, m[1]] |
		some i, ph in pat.phrases
		m := regex.find_all_string_submatch_n(concat("", [`^(?:`, ph[1], `)(.*)$`]), text, 1)[0]
		regex.match(pat.kinds[ph[3]], m[1])
	]
	hit := hits[0]
}

_s_op_of(phrase, _, _) := phrase[0] if count(phrase) == 4

_s_op_of(phrase, text, rest) := phrase[0] if {
	count(phrase) == 5
	prefix := substring(text, 0, count(text) - count(rest))
	every choice in phrase[4] {
		not contains(prefix, choice[0])
	}
}

_s_op_of(phrase, text, rest) := choice[1] if {
	count(phrase) == 5
	some choice in phrase[4]
	contains(substring(text, 0, count(text) - count(rest)), choice[0])
}

_s_args_of("none", _, _) := {}

_s_args_of("type", text, _) := {"type": text}

_s_args_of("list", text, pat) := {"values": _s_values_of(text, pat)} if {
	regex.match(pat.values, text)
} else := {"path": _s_path_of(text, pat)}

_s_args_of("operand", text, pat) := _s_operand_of(text, pat)

_s_args_of("range", text, pat) := {"min": _s_number(m[1]), "max": _s_number(m[2])} if {
	m := regex.find_all_string_submatch_n(pat.range, text, 1)[0]
}

_s_args_of("operand_within", text, pat) := object.union(_s_operand_of(m[1], pat), _s_within_of(m[2])) if {
	m := regex.find_all_string_submatch_n(pat.operand_within, text, 1)[0]
}

_s_within_of("") := {}

_s_within_of(number) := {"within": _s_number(number)} if number != ""

_s_operand_of(text, pat) := {"value": _s_value_of(text)} if {
	regex.match(pat.value, text)
} else := {"join": array.concat([_s_piece_of(first, pat)], [_s_piece_of(m[1], pat) | some m in rest])} if {
	joined := regex.find_all_string_submatch_n(pat.join, text, 1)[0]
	first := joined[1]
	rest := regex.find_all_string_submatch_n(pat.join_rest, joined[2], -1)
	concat("", [m[0] | some m in rest]) == joined[2]
} else := {"terms": _s_terms_of(text, pat)}

_s_piece_of(text, pat) := {"value": _s_value_of(text)} if regex.match(pat.value, text)

_s_piece_of(text, pat) := {"terms": _s_terms_of(text, pat)} if not regex.match(pat.value, text)

_s_values_of(text, pat) := [_s_value_of(m[0]) | some m in regex.find_all_string_submatch_n(pat.each_value, text, -1)]

_s_value_of(text) := _s_number(text) if regex.match(`^-?[0-9]`, text)

_s_value_of(text) := json.unmarshal(text) if {
	not startswith(text, "'")
	not regex.match(`^-?[0-9]`, text)
}

_s_value_of(text) := concat("", [_s_sq_char(m[0]) | some m in regex.find_all_string_submatch_n(`\\'|\\\\|\\.|[^\\]`, substring(text, 1, count(text) - 2), -1)]) if startswith(text, "'")

_s_number(text) := 0 if {
	regex.match(`^-?[0.]+[eE]`, text)
} else := n if {
	not _s_above_max(text)
	not _s_below_min(text)
	count(_s_significant(text)) <= 15
	n := to_number(text)
	_fits_a_float(n)
} else := {"out_of_range": text, "too_long": true} if {
	not _s_above_max(text)
	not _s_below_min(text)
	count(_s_significant(text)) > 15
} else := {"out_of_range": text}

_s_magnitude(text) := (count(m[1]) + _exponent(m[3])) - (count(digits) - count(trim_left(digits, "0"))) if {
	m := regex.find_all_string_submatch_n(`^-?([0-9]+)(?:\.([0-9]*))?(?:[eE]([+-]?[0-9]+))?$`, text, 1)[0]
	digits := concat("", [m[1], m[2]])
}

_s_above_max(text) if _s_magnitude(text) > 309

_s_above_max(text) if {
	_s_magnitude(text) == 309
	digits := _s_significant(text)
	width := max({count(digits), 17})
	_s_padded(digits, width) > _s_padded("17976931348623157", width)
}

_s_below_min(text) if {
	_s_significant(text) != ""
	_s_magnitude(text) < -307
}

_s_below_min(text) if {
	_s_magnitude(text) == -307
	digits := _s_significant(text)
	width := max({count(digits), 17})
	_s_padded(digits, width) < _s_padded("22250738585072014", width)
}

_s_significant(text) := trim_right(trim_left(concat("", [m[1], m[2]]), "0"), "0") if {
	m := regex.find_all_string_submatch_n(`^-?([0-9]+)(?:\.([0-9]*))?`, text, 1)[0]
}

_s_padded(digits, width) := concat("", array.concat([digits], ["0" | some i in numbers.range(count(digits), width); i < width]))

_s_sq_char(`\'`) := "'"

_s_sq_char(`\\`) := `\`

_s_sq_char(c) := c if not c in {`\'`, `\\`}

_p_alias_ok(alias) if {
	is_string(alias)
	regex.match(`^[A-Za-z_][A-Za-z0-9_-]*$`, alias)
	not _s_bad_name(alias)
}

_p_own_reads(subjects) := {name: {alias: _p_part_read(alias, entry) | some alias, entry in def.has} |
	some name, def in subjects
	is_object(def)
	is_object(object.get(def, "has", null))
} if is_object(subjects)

_p_part_read(alias, entry) := {"from": from, "identified_by": id, "problems": sort(problems)} if {
	from := _p_field_read(entry, "from")
	id := _p_field_read(entry, "identified_by")
	problems := ((_p_alias_problems(alias) | _p_shape_problems(entry)) | _p_prefixed("from", from)) | _p_prefixed("identified_by", id)
}

_p_alias_problems(alias) := _written_name_problems(alias) if count(_written_name_problems(alias)) > 0

_p_alias_problems(alias) := {"invalid alias" | not _p_alias_ok(alias)} if count(_written_name_problems(alias)) == 0

_p_shape_problems(entry) := {"not a string or an object"} if {
	not is_string(entry)
	not is_object(entry)
}

_p_shape_problems(entry) := (_p_unknown_entry_fields(entry) | _p_missing_from(entry)) | _p_invalid_entry_fields(entry) if is_object(entry)

_p_unknown_entry_fields(entry) := {concat("", ["unknown field ", _text(f)]) | some f in object.keys(entry); not f in _subject_field_keys}

_p_missing_from(entry) := {"missing from" | not "from" in object.keys(entry)}

_p_invalid_entry_fields(entry) := {concat("", ["invalid ", f]) | some f in _subject_field_keys; f in object.keys(entry); not is_string(entry[f])}

_p_shape_problems(entry) := set() if is_string(entry)

_p_prefixed(f, read) := {concat("", [f, ": ", p]) |
	is_object(read)
	some p in object.get(read, "problems", [])
}

_p_field_read(entry, "from") := _p_path_read(entry) if is_string(entry)

_p_field_read(entry, f) := _p_path_read(entry[f]) if {
	is_object(entry)
	is_string(object.get(entry, f, null))
}

_p_field_read(entry, f) := {} if {
	is_object(entry)
	f in object.keys(entry)
	not is_string(entry[f])
}

_p_field_read(entry, "identified_by") := null if {
	is_object(entry)
	not "identified_by" in object.keys(entry)
}

_p_field_read(entry, "identified_by") := null if is_string(entry)

_p_field_read(entry, "from") := {} if {
	not is_string(entry)
	not is_object(entry)
}

_p_field_read(entry, "identified_by") := null if {
	not is_string(entry)
	not is_object(entry)
}

_p_field_read(entry, "from") := {} if {
	is_object(entry)
	not "from" in object.keys(entry)
}

_p_path_read(text) := {"path": path, "text": _path_name(path)} if {
	fl := _from_line(text)
	count(_p_path_problems(fl)) == 0
	path := _s_model_path(fl.path)
}

_p_path_read(text) := {"problems": sort(_p_path_problems(_from_line(text)))} if count(_p_path_problems(_from_line(text))) > 0

_p_path_problems(fl) := {p | some p in object.get(fl, "problems", ["doesn't parse"])} if not "path" in object.keys(fl)

_p_path_problems(fl) := (_p_path_extras(fl) | _p_path_start_params(fl)) | _s_from_paths_unsupported({"path": fl.path}) if "path" in object.keys(fl)

_p_path_extras(fl) := {"a part is a path: whose and named by each of can't go in it" | object.keys(fl) != {"path"}}

_p_path_start_params(fl) := {"a part reads inside its subject, so it can't start at $params or $input" | "start" in object.keys(fl.path)}

_p_valid(read) if {
	read.problems == []
	"path" in object.keys(read.from)
}

_p_lines(subjects) := {name: _from_line(def.from) | some name, def in subjects; is_object(def); is_string(def.from)}

_p_narrow(subjects, lines) := {name: _s_chain_parent(name, lines, subjects) | some name, _ in subjects}

_p_descend(subjects, lines, narrow) := object.union(direct, {name: direct[root] |
	some name, _ in subjects
	not name in object.keys(direct)
	some root in graph.reachable(narrow, [name])
	root in object.keys(direct)
}) if {
	direct := {name: lines[name].path.steps[0] | some name, _ in lines; "path" in object.keys(lines[name]); _s_descends(name, lines[name], subjects)}
}

_p_parts(subjects) := {"own": own, "effective": {name: _p_merged(name, own, narrow) | some name, _ in subjects}, "problems": _p_problems(subjects, own, narrow, descend), "lines": lines, "narrow": narrow, "descend": descend} if {
	is_object(subjects)
	lines := _p_lines(subjects)
	read := {name: object.get(line, "parsed", line) | some name, line in lines}
	narrow := _p_narrow(subjects, read)
	descend := _p_descend(subjects, read, narrow)
	own := _p_own_reads(subjects)
}

_p_parts(subjects) := _p_no_parts if not is_object(subjects)

_p_members(name, narrow) := graph.reachable(narrow, [name])

_p_merged(name, own, narrow) := {a: own[_p_owner(a, members, own)][a] | some a in {a | some m in members; some a, _ in object.get(own, m, {})}} if members := sort(_p_members(name, narrow))

_p_owner(a, members, own) := [m | some m in members; a in object.keys(object.get(own, m, {}))][0]

_p_problems(subjects, own, narrow, descend) := {name: probs |
	some name, def in subjects
	is_object(def)
	probs := _p_subject_problems(name, def, own, narrow, descend, subjects)
	count(probs) > 0
}

_p_subject_problems(name, def, own, narrow, descend, subjects) := ((_p_has_not_object(def) | _p_read_alias_problems(name, own)) | _p_alias_is_subject(name, own, subjects)) | _p_alias_is_part(name, own, narrow, descend)

_p_has_not_object(def) := {[["has"], "not an object"] | "has" in object.keys(def); not is_object(def.has)}

_p_read_alias_problems(name, own) := {[["has", alias], p] | some alias, read in object.get(own, name, {}); some p in read.problems}

_p_alias_is_subject(name, own, subjects) := {[["has", alias], concat("", [alias, " can't be an alias: it's a subject's name"])] |
	some alias, _ in object.get(own, name, {})
	alias in object.keys(subjects)
}

_p_alias_is_part(name, own, narrow, descend) := {[["has", alias], concat("", [alias, " can't be an alias: it's a part of ", _p_name_text(declarer)])] |
	some alias, _ in object.get(own, name, {})
	some owner in _p_part_owners(name, narrow, descend)
	some declarer in _p_members(owner, narrow)
	alias in object.keys(object.get(own, declarer, {}))
}

_p_name_text(name) := _s_key_text(name)

_p_part_owners(name, narrow, descend) := ({m | some m in _p_members(name, narrow); m != name} | {a | a := descend[name]}) | {a | a := descend[descend[name]]}

_s_subjects(subjects, reads, parts) := {name: _s_subject(name, def, reads, parts) | some name, def in subjects} if is_object(subjects)

_s_subjects(subjects, _, _) := subjects if not is_object(subjects)

_s_subject(name, null, _, _) := {"from": [name]}

_s_subject(name, def, reads, parts) := object.union(_s_without_narrowed_from(_p_old_filters(def, _p_own_context(name, parts.effective)), reads[name]), object.union(_s_from_fields(name, def, reads), _s_id_field(reads[name]))) if is_object(def)

_s_without_narrowed_from(def, read) := object.remove(def, ["from"]) if {
	"of" in object.keys(object.get(read, "fields", {}))
	_s_from_used(def, read)
} else := def

_s_subject(_, def, _, _) := def if {
	def != null
	not is_object(def)
}

_s_from_fields(name, def, reads) := {"from": [name]} if {
	not "from" in object.keys(def)
	not "of" in object.keys(def)
} else := reads[name].fields if {
	_s_from_used(def, reads[name])
} else := {}

_s_from_used(def, read) if {
	is_string(def.from)
	read.problems == []
	not "applies_to" in object.keys(def)
	not "of" in object.keys(def)
}

_s_from_read(name, fl, subjects, chains) := _s_from_read_of(name, fl, subjects, chains) if "path" in object.keys(fl)

else := object.union(r, {"problems": sort(names | ({p | some p in r.problems} - {concat("", ["whose: ", n]) | some n in names}))}) if {
	r := _s_from_read_of(name, fl.parsed, subjects, chains)
	"parent" in object.keys(r)
	names := {n | some n in fl.problems}
}

else := {"problems": object.get(fl, "problems", ["doesn't parse"]), "fields": {}}

_s_from_read_of(name, fl, subjects, chains) := object.union(
	object.union(
		{
			"problems": problems,
			"fields": fields,
			"parent": parent,
			"every": every_list,
			"distinct": object.get(fl, "distinct", false) == true,
			"member": object.get(fl, "member", false) == true,
		},
		_p_from_part(name, fl, subjects, chains.parts),
	),
	_s_follows(name, fl, subjects, chains),
) if {
	"path" in object.keys(fl)
	names := {a | some a in _s_ancestors(name, chains.descend)}
	keep := names | object.keys(object.get(chains.parts, name, {}))
	pc := {"own": _p_steps_of(object.get(chains.parts, name, {})), "ancestors": {a: _p_steps_of(object.get(chains.parts, a, {})) | some a in names}}
	conds := [_s_from_filter(name, c, names, keep, pc) | some c in object.get(fl, "where", [])]
	structure_problems := ((_s_chain_unsupported(name, fl, subjects, chains) | _s_loop(name, fl, subjects, chains)) | _s_blank_start(fl, subjects)) | _s_every_unsupported(name, fl, subjects)
	path_problems := (_s_from_start_problems(fl) | _s_from_paths_unsupported({"path": fl.path})) | _s_elapsed_flaw({"where": object.get(fl, "where", [])})
	whose_problems := {_whose_problem(p) | some c in conds; some p in object.get(c, "$sentence", [])} | {"whose: a condition can't be read" | count(conds) != count(object.get(fl, "where", []))}
	problems := sort((((structure_problems | path_problems) | whose_problems) | _s_join_unsupported({"where": object.get(fl, "where", [])})))
	fields := object.union(_s_source(name, fl, subjects, chains.parts), _s_whose_filters(_s_filter_prefix(name, chains.narrow), conds))
	parent := _s_descend_parent(name, fl, subjects)
	every_list := object.get(fl, "every", false) == true
}

_s_from_filter(name, c, names, keep, pc) := object.union(_rooted(_p_applied(_s_parent_named(t, _s_check([t], {}, _p_part_walk_problems([t], "", pc_named), keep_named), names), pc_named)), {"expression": _s_cond_body(_s_from_cond(c, names, keep_named))}) if {
	not _s_that(c)
	keep_named := keep | {name}
	pc_named := _s_whose_context(name, c, pc)
	t := _s_cond_body(_s_from_cond(_s_left_dotted(_s_brackets_kept(c), name), names, keep_named))
}

_s_from_filter(name, c, names, keep, pc) := _p_applied(_s_parent_named(t, _s_check([t], {}, _p_part_walk_problems([t], "", pc_named), keep_named), names), pc_named) if {
	_s_that(c)
	keep_named := keep | {name}
	pc_named := object.union(pc, {"own": object.union(pc.own, {name: []})})
	t := concat(" ", [_s_path_text({"steps": [name], "quoted": true}, "left"), _s_phrase_text(_s_phrase_brackets_kept(c.phrase))])
}

_s_brackets_kept(c) := object.union(object.remove(c, ["path", "every", "some", "phrase"]), object.union(
	{f: _p_as_written(c[f]) | some f in _path_quantifier_keys; is_object(object.get(c, f, null))},
	object.union(
		{"terms": [_s_term_brackets_kept(t) | some t in c.terms] | is_array(object.get(c, "terms", null))},
		{"phrase": _s_phrase_brackets_kept(c.phrase) | is_object(object.get(c, "phrase", null))},
	),
))

_s_phrase_brackets_kept(ph) := object.union(object.remove(ph, ["path"]), object.union(
	{"path": _p_as_written(ph.path) | is_object(object.get(ph, "path", null))},
	object.union(
		{"terms": [_s_term_brackets_kept(t) | some t in ph.terms] | is_array(object.get(ph, "terms", null))},
		{"join": [_s_piece_brackets_kept(piece) | some piece in ph.join] | is_array(object.get(ph, "join", null))},
	),
))

_s_piece_brackets_kept(piece) := object.union(piece, {"terms": [_s_term_brackets_kept(t) | some t in piece.terms]}) if is_array(object.get(piece, "terms", null))

else := piece

_s_term_brackets_kept(t) := object.union(object.remove(t, _term_keys), {f: _p_as_written(t[f]) |
	some f in _term_keys
	is_object(object.get(t, f, null))
}) if {
	is_object(t)
	not "steps" in object.keys(t)
} else := _p_as_written(t) if is_object(t)

else := t

_s_left_dotted(c, name) := object.union(c, object.union(
	{k: _s_name_dotted(c[k], name) | some k in _path_quantifier_keys; is_object(object.get(c, k, null))},
	{"terms": [_s_term_dotted(t, name) | some t in c.terms] | is_array(object.get(c, "terms", null))},
))

_s_term_dotted(t, name) := _s_name_dotted(
	object.union(t, {f: _s_name_dotted(t[f], name) |
		some f in _term_keys
		is_object(object.get(t, f, null))
	}),
	name,
)

_s_name_dotted(p, name) := object.union(p, {"dot": true}) if {
	is_object(p)
	is_array(object.get(p, "steps", null))
	p.steps[0] == name
	not "start" in object.keys(p)
	not _s_itself(p)
} else := p

_s_whose_context(name, c, pc) := object.union(pc, {"own": object.union(pc.own, {name: []})}) if _s_text_has(json.marshal(c), name)

_s_whose_context(name, c, pc) := pc if not _s_text_has(json.marshal(c), name)

_s_text_has(text, name) if {
	is_string(name)
	quoted := json.marshal(name)
	contains(text, substring(quoted, 1, count(quoted) - 2))
}

_s_text_has(text, name) if {
	is_string(name)
	contains(text, "\\\\")
}

_whose_problem(p) := p if p == "every and some over more than ten steps aren't supported yet"

else := concat("", ["whose: ", substring(p, 0, indexof(p, " is compared with itself") + count(" is compared with itself"))]) if contains(p, " is compared with itself")

else := concat("", ["whose: ", p])

_s_from_cond(c, names, keep) := object.union(c, object.union(
	{q: _s_from_dot(c[q], names, keep) | some q in _quantifier_keys; is_object(object.get(c, q, null))},
	object.union(
		{"path": _s_from_dot(c.path, names, keep) | is_object(object.get(c, "path", null))},
		object.union(
			{"terms": [_s_from_term(t, names, keep) | some t in c.terms] | is_array(object.get(c, "terms", null))},
			{"phrase": _s_from_phrase(c.phrase, keep) | is_object(object.get(c, "phrase", null))},
		),
	),
))

_s_from_phrase(ph, keep) := object.union(ph, object.union(
	{"path": _s_from_dot(ph.path, set(), keep) | is_object(object.get(ph, "path", null))},
	{"terms": [_s_from_term(t, set(), keep) | some t in ph.terms] | is_array(object.get(ph, "terms", null))},
))

_s_from_term(t, names, keep) := object.union(t, {f: _s_from_dot(t[f], names, keep) |
	some f in _term_keys
	f in object.keys(t)
}) if {
	is_object(t)
	not "steps" in object.keys(t)
} else := _s_from_dot(t, names, keep)

_s_from_dot(p, names, keep) := object.union(p, {"field": true, "own": false}) if {
	_s_markable(p, keep)
	object.get(p, "dot", false) == true
} else := object.union(p, {"field": true, "own": false}) if {
	_s_markable(p, names)
} else := p

_p_from_part(name, fl, subjects, eff) := {"part": rest[0]} if {
	_s_descends(name, fl, subjects)
	rest := array.slice(_s_model_path(fl.path), 1, count(_s_model_path(fl.path)))
	count(rest) > 0
	is_string(rest[0])
	rest[0] in object.keys(_p_steps_of(object.get(eff, fl.path.steps[0], {})))
} else := {}

_s_source(name, fl, subjects, eff) := {"of": fl.path.steps[0]} if {
	_s_narrows(name, fl, subjects)
} else := {"from": array.concat(_s_from_steps(_p_descend_steps(array.slice(_s_model_path(fl.path), 1, count(_s_model_path(fl.path))), object.get(eff, fl.path.steps[0], {}))), _s_each_step(fl))} if {
	_s_descends(name, fl, subjects)
} else := {"from": array.concat(_s_from_steps(_s_model_path(fl.path)), _s_each_step(fl))}

_s_descend_parent(name, fl, subjects) := fl.path.steps[0] if _s_descends(name, fl, subjects)

else := null

_s_descends(name, fl, subjects) if {
	not "start" in object.keys(fl.path)
	object.get(fl.path, "dot", false) != true
	count(fl.path.steps) > 1
	is_string(fl.path.steps[0])
	fl.path.steps[0] != name
	fl.path.steps[0] in object.keys(subjects)
}

_s_descends(name, fl, subjects) if {
	not "start" in object.keys(fl.path)
	object.get(fl.path, "dot", false) != true
	fl.path.steps == [fl.path.steps[0]]
	is_string(fl.path.steps[0])
	fl.path.steps[0] != name
	fl.path.steps[0] in object.keys(subjects)
	"named_by_each_of" in object.keys(fl)
}

_s_descends(name, fl, subjects) if {
	not "start" in object.keys(fl.path)
	object.get(fl.path, "dot", false) != true
	fl.path.steps == [fl.path.steps[0]]
	is_string(fl.path.steps[0])
	fl.path.steps[0] != name
	fl.path.steps[0] in object.keys(subjects)
	"position" in object.keys(fl.path)
}

_s_descends(name, fl, subjects) if {
	object.get(fl, "member", false) == true
	not "start" in object.keys(fl.path)
	object.get(fl.path, "dot", false) != true
	fl.path.steps == [fl.path.steps[0]]
	is_string(fl.path.steps[0])
	fl.path.steps[0] != name
	fl.path.steps[0] in object.keys(subjects)
}

_s_narrows(name, fl, subjects) if {
	not "start" in object.keys(fl.path)
	not "position" in object.keys(fl.path)
	object.get(fl.path, "dot", false) != true
	fl.path.steps == [fl.path.steps[0]]
	is_string(fl.path.steps[0])
	fl.path.steps[0] != name
	fl.path.steps[0] in object.keys(subjects)
	not "named_by_each_of" in object.keys(fl)
	object.get(fl, "member", false) != true
}

_s_from_steps(path) := [_s_plain_from_step(st) | some st in array.slice(path, 1, count(path))] if {
	count(path) > 0
	path[0] == "$$input"
} else := [_s_plain_from_step(st) | some st in path]

_s_plain_from_step(st) := st.literal if {
	is_object(st)
	object.keys(st) == {"literal"}
} else := st

_s_from_start_problems(fl) := {"a from reads the input, so it can't start at $params" | object.get(fl.path, "start", "") == "params"} | {"named by each of takes a list from $params or $input, so it can't start at a field or a subject" | _s_each_starts_elsewhere(fl)}

_s_each_starts_elsewhere(fl) if {
	"named_by_each_of" in object.keys(fl)
	not "start" in object.keys(fl.named_by_each_of)
}

_s_each_step(fl) := [{"each_as": "subject", "keys": {"ref": _s_model_path(fl.named_by_each_of)}}] if "named_by_each_of" in object.keys(fl)

_s_each_step(fl) := [] if not "named_by_each_of" in object.keys(fl)

_s_whose_filters(_, []) := {}

_s_whose_filters(prefix, conds) := {"applies_to": {concat("", [prefix, _s_filter_name(i, count(conds))]): c | some i, c in conds}} if conds != []

_s_filter_prefix(name, chain) := concat("", [_s_pad(count(graph.reachable(chain, [name])) - 1), " ", _text(name), " "])

_s_pad(i) := concat("", [substring("         ", 0, 9 - count(format_int(i, 10))), format_int(i, 10)])

_s_chain_parent(n, lines, subjects) := [lines[n].path.steps[0]] if {
	"path" in object.keys(object.get(lines, n, {}))
	_s_narrows(n, lines[n], subjects)
} else := [subjects[n].of] if {
	is_object(subjects[n])
	is_string(object.get(subjects[n], "of", null))
} else := []

_s_filter_name(i, n) := concat("", ["whose ", strings.replace_n({" ": "0"}, sprintf_pad)]) if {
	width := count(format_int(n - 1, 10))
	digits := format_int(i, 10)
	sprintf_pad := concat("", [substring("                    ", 0, width - count(digits)), digits])
}

_s_every_unsupported(_, fl, _) := ({_s_distinct_on_from | object.get(fl, "distinct", false) == true} | {_s_member_on_from | object.get(fl, "member", false) == true}) | _s_member_with_distinct(fl) if object.get(fl, "every", false) != true

_s_distinct_on_from := `on a from line, distinct goes after every, like "every distinct sbom.components"`

_s_member_on_from := `on a from line, member of goes after every, like "every member of record.evidence"`

_s_every_unsupported(name, fl, subjects) := ((_s_every_over_subject(name, fl, subjects) | _s_every_with_each_of(fl)) | _s_every_too_long(fl)) | _s_member_with_distinct(fl) if object.get(fl, "every", false) == true

_s_member_with_distinct(fl) := {"distinct can't go with every member of" | object.get(fl, "member", false) == true; object.get(fl, "distinct", false) == true}

_s_every_over_subject(name, fl, subjects) := {concat("", [t, " is a subject: write ", t, " whose … to narrow it, without every"]) |
	_s_narrows(name, fl, subjects)
	t := _s_path_text({"steps": [fl.path.steps[0]], "quoted": true}, "left")
}

_s_every_with_each_of(fl) := {"every can't go with named by each of: start the from line at a subject to read its names one subject at a time" | "named_by_each_of" in object.keys(fl)}

_s_every_too_long(fl) := {"every over more than ten steps isn't supported yet" | count(_walk_steps(_s_model_path(fl.path))) > 10}

_s_chain_unsupported(name, fl, subjects, chains) := {"a chain of more than three subjects isn't supported yet" |
	_s_descends(name, fl, subjects)
	parent := fl.path.steps[0]
	parent in object.keys(chains.descend)
	chains.descend[parent] in object.keys(chains.descend)
	not _s_in_loop(name, fl, subjects, chains)
}

_s_loop(name, fl, subjects, chains) := {"leads to a loop" | _s_in_loop(name, fl, subjects, chains)}

_s_in_loop(name, fl, subjects, chains) if {
	_s_starts_at_subject(name, fl, subjects)
	links := {n: array.concat(object.get(chains.narrow, n, []), [p | some p in [object.get(chains.descend, n, null)]; p != null]) | some n, _ in subjects}
	some m in graph.reachable(links, [fl.path.steps[0]])
	m in graph.reachable(links, links[m])
}

_s_follows(name, fl, subjects, chains) := {"follows": fl.path.steps[0]} if {
	_s_in_loop(name, fl, subjects, chains)
} else := {"follows": fl.path.steps[0]} if {
	_s_blank_start(fl, subjects) != set()
} else := {}

_s_starts_at_subject(name, fl, subjects) if _s_descends(name, fl, subjects)

_s_starts_at_subject(name, fl, subjects) if _s_narrows(name, fl, subjects)

_s_blank_start(fl, subjects) := {concat("", ["\"", fl.path.steps[0], "\" isn't a subject name"]) |
	not "start" in object.keys(fl.path)
	is_string(fl.path.steps[0])
	fl.path.steps[0] in object.keys(subjects)
	trim_space(fl.path.steps[0]) == ""
}

_s_id_field(read) := {"identified_by": read.identified_by.path} if "path" in object.keys(object.get(read, "identified_by", {}))

else := {"identified_by": read.identified_by} if "form" in object.keys(object.get(read, "identified_by", {}))

else := {}

_s_dotted_line(name, line) := object.union(line, {"path": object.union(line.path, {"kept_dot": true})}) if object.get(data.ergo_subject_sentences, "dotted", {})[name] == true

else := object.union(line, {"path": object.union(line.path, {"quoted": true})}) if {
	is_object(object.get(line, "path", null))
	not "start" in object.keys(line.path)
	object.get(line.path, "dot", false) != true
	is_string(line.path.steps[0])
	line.path.steps[0] != name
	line.path.steps[0] in object.keys(data.ergo_resolved)
} else := line

_s_dotted(subjects, lines) := {name: true |
	some name, l in lines
	is_object(object.get(l, "path", null))
	l.path.dot == true
	not "start" in object.keys(l.path)
	is_string(l.path.steps[0])
	l.path.steps[0] != name
	l.path.steps[0] in object.keys(subjects)
}

_s_subject_sentences(subjects, reads, parts) := {
	"dotted": _s_dotted(subjects, parts.lines),
	"from_parts": {name: r.part | some name, r in reads; _s_from_used(subjects[name], r)},
	"lines": parts.lines,
	"parts": parts.effective,
	"has_problems": parts.problems,
	"chains": _s_chains(subjects, reads),
	"listed": {name: _s_listed_parent(r) | some name, r in reads; _s_listed_parent(r) != null},
	"narrowing": _s_narrowing_of(reads),
	"rooted": _s_rooted(subjects, reads, parts.lines),
	"every_text": _s_every_texts(subjects, reads, parts.lines),
	"every": {name | some name, r in reads; _s_from_used(subjects[name], r); object.get(r, "every", false) == true},
	"distinct": {name | some name, r in reads; _s_from_used(subjects[name], r); object.get(r, "every", false) == true; object.get(r, "distinct", false) == true},
	"member": {name | some name, r in reads; _s_from_used(subjects[name], r); object.get(r, "every", false) == true; object.get(r, "member", false) == true},
	"narrowed": {name | some name, r in reads; _s_from_used(subjects[name], r); "of" in object.keys(r.fields)},
	"filters": {[name, n] | some name, r in reads; _s_from_used(subjects[name], r); some n, _ in object.get(r.fields, "applies_to", {})},
	"problems": {name: probs | some name, def in subjects; probs := _s_with_missing_id(_s_subject_problems(name, def, reads, parts.lines), _s_missing_id_problem(name, def, subjects, parts.lines)); probs != {}},
	"follows": {name: r.follows | some name, r in reads; "follows" in object.keys(r)},
} if is_object(subjects)

_s_chains(subjects, reads) := object.union(direct, {name: direct[root] |
	some name, r in reads
	_s_from_used(subjects[name], r)
	not name in object.keys(direct)
	some root in graph.reachable(narrowing, [name])
	root in object.keys(direct)
}) if {
	direct := {name: p | some name, r in reads; _s_from_used(subjects[name], r); p := object.get(r, "parent", null); p != null}
	narrowing := {n: object.get(_s_narrowing_of(reads), n, []) | some n, _ in reads}
}

_s_narrowing_of(reads) := {name: [parent] | some name, r in reads; parent := _s_narrowed_parent(r); is_string(parent); trim_space(parent) != ""}

_s_root_line(name, reads, lines) := [lines[m] | some m in graph.reachable({n: object.get(narrowing, n, []) | some n, _ in reads}, [name]); not m in object.keys(narrowing); m in object.keys(lines)][0] if narrowing := _s_narrowing_of(reads)

_s_rooted(subjects, reads, lines) := {name: true |
	some name, _ in subjects
	line := _s_root_line(name, reads, lines)
	object.get(object.get(line, "path", {}), "start", "") == "input"
}

_s_every_texts(subjects, reads, lines) := {name: concat("", ["every ", _s_path_text(line.path, "left")]) |
	some name, _ in subjects
	line := _s_root_line(name, reads, lines)
	is_object(object.get(line, "path", null))
}

_s_listed_parent(r) := object.get(r, "parent", null) if object.get(r, "parent", null) != null

else := _s_narrowed_parent(r) if _s_narrowed_parent(r) != null

else := null

_s_narrowed_parent(r) := object.get(object.get(r, "fields", {}), "of", null)

_s_subject_sentences(subjects, _, _) := {
	"from_parts": {},
	"lines": {},
	"parts": {},
	"has_problems": {},
	"chains": {},
	"listed": {},
	"narrowing": {},
	"every": set(),
	"distinct": set(),
	"member": set(),
	"narrowed": set(),
	"filters": set(),
	"problems": {},
	"follows": {},
	"dotted": {},
	"rooted": {},
	"every_text": {},
} if not is_object(subjects)

_s_subject_problems(name, def, reads, lines) := {f: ps | some f in _subject_def_keys; ps := _s_field_problems(name, def, f, reads, lines); ps != []} if is_object(def)

_s_subject_problems(_, def, _, _) := {} if not is_object(def)

_s_field_problems(name, def, "from", reads, _) := reads[name].problems if is_string(object.get(def, "from", null))

_s_field_problems(name, def, "identified_by", reads, lines) := sort(array.concat(object.get(reads[name].identified_by, "problems", []), [p | some p in (_s_keyed_id_problem(object.get(lines, name, {})) | _s_position_id_problem(object.get(lines, name, {}), reads[name].identified_by))])) if is_string(object.get(def, "identified_by", null))

_s_position_id_problem(line, read) := {"its position needs a from line that reads a list: write its location"} if {
	read == {"form": "position"}
	not object.get(line, "every", false)
	not "named_by_each_of" in object.keys(line)
	_s_from_names(object.get(line, "path", {})) > 1
}

else := set()

_s_from_names(path) := count([s | some s in object.get(path, "steps", []); not _s_index_step(s)]) + count({1 | object.get(path, "start", null) == "input"})

_s_index_step(s) if {
	is_object(s)
	"index" in object.keys(s)
}

_s_with_missing_id(probs, missing) := probs if missing == set()

else := object.union(probs, {"identified_by": sort(missing)})

_s_missing_id := `missing: write a path, like "id" or "build.number", or its location, its position or its value`

_s_missing_id_problem(name, def, subjects, lines) := {_s_missing_id} if {
	not _s_has_id(def)
	_s_is_object_or_null(def)
	fl := _s_known_line(name, def, lines)
	not "named_by_each_of" in object.keys(fl)
	object.get(fl, "member", false) != true
	not _s_narrows(name, fl, subjects)
} else := set()

_s_is_object_or_null(def) if is_object(def)

_s_is_object_or_null(def) if def == null

_s_has_id(def) if {
	is_object(def)
	"identified_by" in object.keys(def)
}

_s_known_line(name, def, lines) := {"path": {"steps": [name]}} if not _s_has_from(def)

else := lines[name] if "path" in object.keys(object.get(lines, name, {}))

else := lines[name].parsed if "path" in object.keys(object.get(object.get(lines, name, {}), "parsed", {}))

_s_has_from(def) if {
	is_object(def)
	"from" in object.keys(def)
}

_s_keyed_id_problem(line) := {"not allowed with named by each of: the key is the id"} if "named_by_each_of" in object.keys(line)

_s_keyed_id_problem(line) := set() if not "named_by_each_of" in object.keys(line)

_s_field_problems(_, def, "from", _, _) := ["not a string"] if {
	"from" in object.keys(def)
	not is_string(def.from)
}

_s_field_problems(name, def, "identified_by", _, lines) := sort(array.concat(["not a string"], [p | some p in _s_keyed_id_problem(object.get(lines, name, {}))])) if {
	"identified_by" in object.keys(def)
	not is_string(def.identified_by)
}

_s_field_problems(_, def, f, _, _) := [] if {
	f in _subject_field_keys
	not f in object.keys(def)
}

_s_field_problems(_, def, f, _, _) := ["unknown field"] if {
	f in _subject_scope_keys
	f in object.keys(def)
}

_s_field_problems(_, def, f, _, _) := [] if {
	f in _subject_scope_keys
	not f in object.keys(def)
}

_p_no_parts := {"own": {}, "effective": {}, "problems": {}, "lines": {}, "narrow": {}, "descend": {}}

_p_aliases(req, parts) := {alias | some alias, _ in object.get(parts.effective, req.subject, {})} if is_string(object.get(req, "subject", null))

_p_aliases(req, _) := set() if not is_string(object.get(req, "subject", null))

_p_named_by_problems(lines, ftext, aliases, subject) := {_p_named_by_message(ref.steps[0], subject) |
	aliases != set()
	some tree in array.concat([_sentence(line) | some line in lines; is_string(line)], [_for_line(ftext) | is_string(ftext)])
	walk(tree, [at, node])
	is_object(node)
	ref := object.get(node, "named_by", {"start": ""})
	not "start" in object.keys(ref)
	ref.steps[0] in aliases
	not _p_subject_keyed(tree, at, ref, subject)
}

_p_subject_keyed(tree, at, ref, subject) if {
	ref.steps[0] == subject
	_p_in_clause(at)
	count(at) > 0
	is_number(at[count(at) - 1])
	steps := object.get(tree, array.slice(at, 0, count(at) - 1), [])
	is_string(steps[at[count(at) - 1] + 1])
}

_p_in_clause(at) if "where" in at

_p_in_clause(at) if "field_of_where" in at

_p_named_by_message(name, subject) := concat("", ["named by ", name, ": ", name, " is the whole subject, so it can't name a key"]) if name == subject

_p_named_by_message(name, subject) := concat("", ["named by ", name, " reads a part, which isn't supported yet"]) if name != subject

_p_named_by_problems(_, _, aliases, _) := set() if aliases == set()

_p_for_clash(check, pc) := {concat("", [item.as, " can't be an alias: it's a subject's name"]) |
	some item in _p_for_items(check)
	item.as in pc.subjects
} | {concat("", [item.as, " can't be an alias: it's a part of ", _p_name_text(declarer)]) |
	some item in _p_for_items(check)
	some _, owned in pc.part_owners
	some declarer in object.get(owned, item.as, set())
}

_p_for_clash(check, _) := set() if not is_string(object.get(check, "for", ""))

_p_for_items(check) := object.get(_for_line(check.for), "items", []) if is_string(check.for)

_p_subject_follow_problems(check, lines, ftext, pc) := {_p_follow_text(written, pc) |
	_s_text_has(json.marshal(check), pc.subject)
	some node in _p_subject_nodes(lines, ftext)
	node.steps[0] == pc.subject
	_p_followed(node)
	object.get(node, "dot", false) != true
	not "start" in object.keys(node)
	written := _p_as_written(node)
} if is_string(object.get(pc, "subject", null))

_p_follow_text(written, pc) := concat("", [_s_path_text(object.union(written, {"quoted": true}), "left"), ": nothing can follow ", pc.subject, ", which means the subject: for a field called ", pc.subject, ", write ", concat("", [_s_step_text(st) | some st in written.steps])])

_p_followed(node) if count(node.steps) > 1

_p_followed(node) if object.get(node, "bracketed", false) == true

_p_as_written(node) := object.union(object.remove(node, ["bracketed", "position"]), {"steps": array.concat(node.steps, [{"index": node.position - 1}])}) if object.get(node, "bracketed", false) == true

_p_as_written(node) := node if object.get(node, "bracketed", false) != true

_p_subject_follow_problems(_, _, _, pc) := set() if not is_string(object.get(pc, "subject", null))

_p_subject_nodes(lines, ftext) := {n |
	some line in lines
	is_string(line)
	walk(_sentence(line), [at, n])
	_p_subject_read(at, n)
} | {n |
	is_string(ftext)
	walk(_for_line(ftext), [at, n])
	_p_subject_read(at, n)
}

_p_subject_read(at, n) if {
	is_object(n)
	is_array(object.get(n, "steps", null))
	not _p_read_on_item(at)
}

_p_read_on_item(at) if "sorted_by" in at

_p_read_on_item(at) if "where" in at

_p_read_on_item(at) if "field_of_where" in at

_p_part_walk_problems(_, _, pc) := set() if _p_idle(pc)

_p_part_walk_problems(lines, ftext, pc) := {concat("", [prefix, "every and some over more than ten steps aren't supported yet"]) |
	some [prefix, p] in _p_part_walks(lines, ftext, pc)
	_p_part_walk_steps(p, pc) > 10
} if not _p_idle(pc)

_p_part_walks(lines, ftext, pc) := {["", p] |
	some line in lines
	is_string(line)
	some a in object.get(_sentence(line), "assertions", [])
	some p in _p_walk_paths(_s_aliased(a, _s_names(set(), _p_unaliased(ftext, object.keys(pc.own)) | object.keys(pc.ancestors))))
} | {["for: ", p] |
	is_string(ftext)
	fl := _for_line(ftext)
	some item in _s_marked_items(fl, object.keys(pc.own) | object.keys(pc.ancestors))
	some p in _p_walk_paths(_s_unpicked(item))
}

_p_unaliased(ftext, names) := names - {item.as |
	is_string(ftext)
	some item in object.get(_for_line(ftext), "items", [])
}

_p_walk_paths(x) := ({x[q] | some q in _item_quantifier_keys; is_object(object.get(x, q, null))} | {t[k] | some t in _s_nodes(object.remove(x, _p_item_keys(x))); some k in _p_derived_keys(t)}) | {t[k] | some t in _s_nodes(object.filter(x, _p_item_keys(x))); some k in _p_derived_keys(t)}

_p_derived_keys(t) := {k |
	_s_derived_term(t)
	some k in _term_tally_keys
	is_object(object.get(t, k, null))
}

_p_item_keys(x) := ["where", "phrase"] if object.keys(x) & _item_quantifier_keys != set()

else := ["where"]

_p_part_walk_steps(p, pc) := (count(_walk_steps(_s_model_path(p))) - 1) + count(pc.own[p.steps[0]]) if {
	object.get(p, "part", false) == true
	p.steps[0] in object.keys(pc.own)
} else := _p_parent_walk_steps(p, pc)

_p_parent_walk_steps(p, pc) := (count(_walk_steps(_s_model_path(p))) - 2) + count(pc.ancestors[p.steps[0]][p.steps[1]]) if {
	object.get(p, "part", false) == true
	p.steps[1] in object.keys(pc.ancestors[p.steps[0]])
} else := 0

_p_steps_of(parts) := {alias: read.from.path | some alias, read in parts; _p_valid(read)}

_p_own_context(name, eff) := {"own": _p_steps_of(object.get(eff, name, {})), "ancestors": {}}

_p_context(req, chains, parts) := {"own": _p_steps_of(object.get(parts.effective, req.subject, {})), "subject": req.subject, "ancestors": _p_ancestor_steps(req, chains, parts), "subjects": object.keys(parts.effective), "part_owners": _p_part_owners_of(req, chains, parts)} if {
	is_string(object.get(req, "subject", null))
} else := {"own": {}, "ancestors": {}, "subjects": object.keys(parts.effective), "part_owners": {}}

_p_ancestor_steps(req, chains, parts) := {a: _p_steps_of(object.get(parts.effective, a, {})) | some a in _s_ancestors(req.subject, chains)}

_p_part_owners_of(req, chains, parts) := {s: {a: {m | some m in _p_members(s, parts.narrow); a in object.keys(object.get(parts.own, m, {}))} | some a, _ in object.get(parts.effective, s, {})} | some s in array.concat([req.subject], _s_ancestors(req.subject, chains))}

_s_ancestors(name, chains) := array.concat([chains[name]], [chains[chains[name]] | chains[name] in object.keys(chains)]) if name in object.keys(chains)

else := []

_p_idle(pc) if {
	pc.own == {}
	every _, steps in pc.ancestors {
		steps == {}
	}
}

_p_mentions(x, pc) if contains(json.marshal(x), json.marshal(pc.subject))

_p_quiet(x, pc) if {
	_p_idle(pc)
	not _p_mentions(x, pc)
}

_p_full(pc) := object.union(pc, {"own": object.union(pc.own, {pc.subject: []})}) if is_string(object.get(pc, "subject", null))

else := pc

_p_applied(m, pc) := m if _p_quiet(m, pc)

_p_applied(m, pc) := m if {
	not _p_quiet(m, pc)
	"$sentence" in object.keys(m)
}

_p_applied(m, pc) := _p_smodel(m, _p_full(pc)) if {
	not _p_quiet(m, pc)
	not "$sentence" in object.keys(m)
}

_p_applied_to(_, model, pc) := model if _p_quiet(model, pc)

_p_applied_to(written, model, pc) := model if {
	not _p_quiet(model, pc)
	not _s_written_as_sentence(written)
}

_p_applied_to(written, model, pc) := _p_applied(model, pc) if {
	not _p_quiet(model, pc)
	_s_written_as_sentence(written)
}

_p_old_filters(def, pc) := def if _p_idle(pc)

_p_old_filters(def, pc) := def if {
	not _p_idle(pc)
	not is_object(object.get(def, "applies_to", null))
}

_p_descend_steps(rest, parts) := array.concat(_p_steps_of(parts)[rest[0]], array.slice(rest, 1, count(rest))) if {
	count(rest) > 0
	is_string(rest[0])
	rest[0] in object.keys(_p_steps_of(parts))
} else := rest

_p_marker(alias, n, of, old) := concat("", ["${\"alias\":", json.marshal(alias), ",\"n\":", format_int(n, 10), ",\"of\":", json.marshal(of), ",\"old\":", json.marshal(old), "}"])

_p_item_mode(mode) := "i" if mode != "o"

_p_path(path, pc, "s") := array.concat(array.concat([_p_marker(path[0], count(pc.own[path[0]]), null, false)], pc.own[path[0]]), array.slice(path, 1, count(path))) if {
	is_array(path)
	count(path) > 0
	is_string(path[0])
	not startswith(path[0], "$")
	path[0] in object.keys(pc.own)
} else := _p_parent_path(path, pc)

_p_path(path, pc, "i") := _p_parent_path(path, pc)

_p_path(path, pc, "o") := array.concat(array.concat([_p_marker(alias, count(pc.own[alias]), null, true)], pc.own[alias]), array.slice(path, 1, count(path))) if {
	is_array(path)
	count(path) > 0
	is_string(path[0])
	startswith(path[0], "$")
	not startswith(path[0], "$$")
	alias := substring(path[0], 1, -1)
	alias in object.keys(pc.own)
}

_p_parent_path(path, pc) := array.concat(array.concat([_p_marker(path[1], count(pc.ancestors[a][path[1]]), a, false)], pc.ancestors[a][path[1]]), array.slice(path, 2, count(path))) if {
	is_array(path)
	count(path) > 1
	is_string(path[0])
	a := substring(path[0], 1, -1)
	path[0] == concat("", ["$", a])
	a in object.keys(pc.ancestors)
	is_string(path[1])
	path[1] in object.keys(pc.ancestors[a])
} else := path

_p_smodel(m, pc) := object.union(m, {"checks": [_p_sleaf(c, pc) | some c in m.checks]}) if m.op in _group_ops

_p_smodel(m, pc) := object.union(m, {
	"checks": [_p_sleaf(c, pc) | some c in m.checks],
	"items": [object.union(item, {"path": _p_path(item.path, pc, "s"), "whose": [_p_leaf(c, pc, "i") | some c in item.whose]}) | some item in m.items],
}) if m.op == "for"

_p_smodel(m, pc) := _p_sleaf(m, pc) if not m.op in _non_leaf_ops

_p_sleaf(m, pc) := object.union(m, {
	"path": _p_path(m.path, pc, "s"),
	"whose": [_p_leaf(c, pc, "i") | some c in m.whose],
	"check": _p_leaf(m.check, pc, "i"),
}) if m.op in _walk_ops

_p_sleaf(m, pc) := _p_leaf(m, pc, "s") if not m.op in _walk_ops

_p_leaf(m, pc, mode) := object.union(object.union(m, {f: _p_item_side(f, m[f], pc, mode) | some f in _ref_fields; f in object.keys(m)}), {"inputs": [_p_side(i, pc, mode) | some i in m.inputs] | is_array(object.get(m, "inputs", null))})

_p_item_side(f, side, pc, mode) := _p_item_path(side, pc) if {
	f == "right"
	mode == "i"
	is_array(side)
} else := _p_item_right(side, pc) if {
	f == "right"
	mode == "i"
	is_object(side)
} else := _p_subject_key(_p_path(side, pc, mode), pc) if {
	mode == "i"
	is_array(side)
} else := _p_side(side, pc, mode)

_p_item_path(path, pc) := _p_subject_key(_p_path(_p_own_named(path), pc, "o"), pc) if {
	count(path) > 0
	is_string(path[0])
	not startswith(path[0], "$")
	path[0] in object.keys(pc.own)
} else := _p_subject_key(_p_path(path, pc, "i"), pc)

_p_subject_key(p, pc) := [_p_subject_key_step(p, j, pc.subject) | some j, _ in p; not _p_subject_key_at(p, j - 1, pc.subject)] if {
	is_string(object.get(pc, "subject", null))
} else := p

_p_subject_key_at(p, j, subject) if {
	p[j] == {"named_by_field": subject}
	is_string(p[j + 1])
}

_p_subject_key_step(p, j, subject) := {"named_by_field": concat("", [_subject_key, subject, _subject_key, p[j + 1]])} if _p_subject_key_at(p, j, subject)

else := p[j]

_p_item_right(side, pc) := object.union(side, {"add": [_p_item_right_one(o, pc) | some o in side.add]}) if is_array(object.get(side, "add", null))

else := object.union(side, {"join": [_p_item_right_one(o, pc) | some o in side.join]}) if is_array(object.get(side, "join", null))

else := _p_item_right_one(side, pc)

_p_flat_item_paths(side, pc) := {f: _p_item_path(side[f], pc) | some f in _tally_path_keys; is_array(object.get(side, f, null))}

_p_flat_whose(side, pc) := {"whose": [_p_cond_flat(c, pc, "i") | some c in side.whose] | is_array(object.get(side, "whose", null))}

_p_flat_where(side, pc) := {"where": _p_cond_flat(side.where, pc, "i") | is_object(object.get(side, "where", null))}

_p_item_right_one(side, pc) := _p_item_path(side, pc) if is_array(side)

else := object.union(side, object.union(_p_flat_item_paths(side, pc), object.union(_p_flat_whose(side, pc), _p_flat_where(side, pc)))) if is_object(side)

else := side

_p_own_named(side) := array.concat([concat("", ["$", side[0]])], array.slice(side, 1, count(side)))

_p_side(side, pc, mode) := _p_path(side, pc, mode) if is_array(side)

_p_side(side, pc, mode) := object.union(side, {"add": [_p_side_one(o, pc, mode) | some o in side.add]}) if {
	is_object(side)
	is_array(object.get(side, "add", null))
}

_p_side(side, pc, mode) := object.union(side, {"join": [_p_side_one(o, pc, mode) | some o in side.join]}) if {
	is_object(side)
	is_array(object.get(side, "join", null))
}

_p_side(side, pc, mode) := _p_side_one(side, pc, mode) if {
	is_object(side)
	not "add" in object.keys(side)
	not "join" in object.keys(side)
}

_p_side_one(side, pc, mode) := _p_path(side, pc, mode) if is_array(side)

_p_side_one(side, pc, mode) := object.union(object.union(_p_tally(side, pc, mode), object.union(_p_side_whose(side, pc, mode), _p_side_where(side, pc, mode))), _p_side_kept(side, pc, mode)) if is_object(side)

_p_side_kept(side, pc, mode) := {"kept": object.union(side.kept, {"path": _p_path(side.kept.path, pc, mode), "whose": [_p_cond(c, pc, _p_item_mode(mode)) | some c in side.kept.whose]})} if {
	is_array(object.get(object.get(side, "kept", {}), "path", null))
	is_array(object.get(side.kept, "whose", null))
} else := {}

_p_side_whose(side, pc, mode) := {"whose": [_p_cond(c, pc, _p_item_mode(mode)) | some c in side.whose] | is_array(object.get(side, "whose", null))}

_p_side_where(side, pc, mode) := {"where": _p_cond(side.where, pc, _p_item_mode(mode)) | is_object(object.get(side, "where", null))}

_p_tally(side, pc, mode) := object.union(side, {f: _p_path(side[f], pc, mode) | some f in _tally_path_keys; is_array(object.get(side, f, null))})

_p_cond(c, pc, mode) := object.union(_p_cond_flat(c, pc, mode), {"right": _p_item_right(c.right, pc)}) if {
	is_object(c)
	mode == "i"
	is_object(object.get(c, "right", null))
} else := _p_cond_flat(c, pc, mode)

_p_cond_flat(c, pc, mode) := object.union(c, {f: _p_cond_side(f, c[f], pc, mode) | some f in _ref_fields; is_array(object.get(c, f, null))}) if is_object(c)

_p_cond_side(f, side, pc, mode) := _p_item_path(side, pc) if {
	f == "right"
	mode == "i"
} else := _p_subject_key(_p_path(side, pc, mode), pc)

_s_check_text(parsed) := concat(" and ", [_s_assertion_text(a) | some a in parsed.assertions])

_s_for_line_text(parsed) := concat(", ", [_s_for_item_text(a) | some a in parsed.items])

_s_from_line_text(parsed) := concat("", [_s_every_text(parsed), _s_distinct_text(parsed), _s_member_text(parsed), _s_path_text(parsed.path, "left"), _s_each_text(parsed), _s_where_text(parsed)])

_s_every_text(parsed) := "every " if object.get(parsed, "every", false) == true

else := ""

_s_each_text(parsed) := concat("", [" named by each of ", _s_path_text(parsed.named_by_each_of, "right")]) if "named_by_each_of" in object.keys(parsed)

_s_each_text(parsed) := "" if not "named_by_each_of" in object.keys(parsed)

_s_for_item_text(item) := concat("", [_s_quantified_text(item), " as ", item.as]) if not "pick" in object.keys(item)

_s_for_item_text(item) := concat("", [_s_distinct_text(item), _s_path_text(item.pick, "left"), _s_where_text(item), _s_sorted_by_text(item), " as ", item.as]) if "pick" in object.keys(item)

_s_sorted_by_text(item) := concat("", [" sorted by ", _s_path_text(item.sorted_by, "left"), _s_alphabetically_text(item)]) if "sorted_by" in object.keys(item)

else := ""

_s_assertion_text(a) := concat(" ", [_s_quantified_text(a), _s_phrase_text(a.phrase)]) if _s_quantifier_of(a) != ""

_s_assertion_text(a) := concat(" ", [concat("", [_s_left_text(a), _s_where_text(a)]), _s_phrase_text(a.phrase)]) if {
	_s_quantifier_of(a) == ""
	not _s_kept_term(a)
}

_s_assertion_text(a) := concat(" ", [concat("", [word, " of ", _s_distinct_text(t), _s_field_text(t), _s_path_text(t[word], "left"), _s_where_text(a)]), _s_phrase_text(a.phrase)]) if {
	_s_kept_term(a)
	t := a.terms[0]
	some word in ({"count", "sum"} & object.keys(t))
}

_s_kept_term(a) if {
	t := object.get(a, "terms", [])[0]
	is_object(t)
	"field_of" in object.keys(t)
}

_s_quantified_text(a) := concat("", [_s_quantifier_of(a), " ", _s_distinct_text(a), _s_member_text(a), _s_field_text(a), _s_path_text(a[_s_quantifier_of(a)], "left"), _s_where_text(a), _s_if_any_text(a)])

_s_field_text(a) := concat("", [_s_path_text(a.field_of, "left"), _s_where_text({"where": a.field_of_where}), " of "]) if "field_of_where" in object.keys(a)

_s_field_text(a) := concat("", [_s_path_text(a.field_of, "left"), " of "]) if {
	"field_of" in object.keys(a)
	not "field_of_where" in object.keys(a)
}

_s_field_text(a) := "" if not "field_of" in object.keys(a)

_s_quantifier_of(a) := "every" if "every" in object.keys(a)

_s_quantifier_of(a) := "some" if "some" in object.keys(a)

_s_quantifier_of(a) := "pick" if "pick" in object.keys(a)

_s_quantifier_of(a) := "" if object.keys(a) & _item_quantifier_keys == set()

_s_if_any_text(a) := ", if any," if object.get(a, "if_any", false) == true

_s_if_any_text(a) := "" if not object.get(a, "if_any", false)

_s_where_text(a) := concat("", [" ", concat(" and ", [_s_cond_text(c) | some c in a.where])]) if "where" in object.keys(a)

_s_where_text(a) := "" if not "where" in object.keys(a)

_s_cond_text(c) := concat(" ", ["that", _s_phrase_text(c.phrase)]) if _s_that(c)

_s_cond_text(c) := concat(" ", ["whose", _s_cond_body(c)]) if not _s_that(c)

_s_that(c) if object.get(object.get(c, "path", {}), "that", false) == true

_s_itself(p) if object.get(p, "that", false) == true

_s_cond_body(c) := concat(" ", [_s_left_text(c), _s_phrase_text(c.phrase)]) if _s_quantifier_of(c) == ""

_s_cond_body(c) := concat(" ", [concat("", [_s_quantifier_of(c), " ", _s_distinct_text(c), _s_member_text(c), _s_path_text(c[_s_quantifier_of(c)], "left"), _s_if_any_text(c)]), _s_phrase_text(c.phrase)]) if _s_quantifier_of(c) in _quantifier_words

_s_left_text(c) := _s_path_text(c.path, "left") if "path" in object.keys(c)

_s_left_text(c) := _s_terms_text(c.terms) if "terms" in object.keys(c)

_s_terms_text(terms) := concat(" plus ", [_s_term_text(t) | some t in terms])

_s_term_text(t) := _json_text(t) if is_number(t)

_s_term_text(t) := concat("", ["count of ", _s_distinct_text(t), _s_member_text(t), _s_path_text(t.count, "left")]) if {
	is_object(t)
	"count" in object.keys(t)
}

_s_term_text(t) := concat("", ["sum of ", _s_distinct_text(t), _s_member_text(t), _s_path_text(t.sum, "left")]) if {
	is_object(t)
	"sum" in object.keys(t)
}

_s_term_text(t) := concat("", [t.unit, " elapsed from ", _s_path_text(t.elapsed_from, "left"), " to ", _s_path_text(t.elapsed_to, "left")]) if {
	is_object(t)
	"elapsed_from" in object.keys(t)
}

_s_term_text(t) := _s_path_text(t, "right") if {
	is_object(t)
	"steps" in object.keys(t)
}

_s_path_text(p, side) := concat("", [_s_position_text(p), _s_start_text(p, side), concat("", [_s_step_text(s) | some s in array.slice(p.steps, _s_first_step(p), count(p.steps))])])

_s_position_text(p) := concat("", ["item ", _json_text(p.position), _s_from_last_text(p), " of "]) if is_number(object.get(p, "position", null))

_s_position_text(p) := concat("", [p.position, " of "]) if is_string(object.get(p, "position", null))

_s_position_text(p) := "" if not "position" in object.keys(p)

_s_from_last_text(p) := " from last" if object.get(p, "from_last", false) == true

else := ""

_s_first_step(p) := 0 if "start" in object.keys(p)

_s_first_step(p) := 1 if not "start" in object.keys(p)

_s_start_text(p, _) := "$params" if object.get(p, "start", "") == "params"

_s_start_text(p, _) := "$input" if object.get(p, "start", "") == "input"

_s_start_text(p, _) := p.start if startswith(object.get(p, "start", ""), "$")

_s_start_text(p, side) := concat("", [_s_start_dot(p, side), _s_start_key(p)]) if not "start" in object.keys(p)

_s_start_key(p) := _json_text(p.steps[0]) if _s_quoted_start(p)

else := _s_key_text(p.steps[0])

_s_quoted_start(p) if {
	_s_word(p.steps[0])
	object.get(p, "dot", false) != true
	object.get(p, "field", false) != true
	not _s_itself(p)
	object.get(p, "part", false) == true
}

_s_quoted_start(p) if {
	_s_word(p.steps[0])
	object.get(p, "dot", false) != true
	object.get(p, "quoted", false) == true
}

_s_quoted_start(p) if {
	_s_word(p.steps[0])
	object.get(p, "dot", false) != true
	object.get(p, "field", false) == true
	object.get(p, "own", false) == true
}

_s_start_dot(p, side) := "." if {
	object.get(p, "field", false) == true
	object.get(p, "own", false) != true
}

else := "." if object.get(p, "kept_dot", false) == true

else := "" if _s_itself(p)

else := "" if _s_quoted_start(p)

else := _s_dot(p.steps[0], side)

_s_dot(key, side) := "." if {
	_s_needs_dot(key, side)
} else := ""

_s_needs_dot(key, _) if _s_word(key)

_s_needs_dot(key, "right") if not _s_bare_key(key)

_s_bare_key(key) if regex.match(`^[A-Za-z_][A-Za-z0-9_-]*$`, key)

_s_key_text(key) := key if _s_bare_key(key)

_s_key_text(key) := _json_text(key) if not _s_bare_key(key)

_s_step_text(s) := concat("", [".", _s_key_text(s)]) if is_string(s)

_s_step_text(s) := concat("", [" named by ", _s_ref_text(s.named_by)]) if {
	is_object(s)
	"named_by" in object.keys(s)
}

_s_step_text(s) := concat("", ["[", _json_text(s.index), "]"]) if {
	is_object(s)
	"index" in object.keys(s)
}

_s_ref_text(r) := concat("", ["$", r.start, ".", _s_key_text(r.steps[0])]) if "start" in object.keys(r)

_s_ref_text(r) := r.steps[0] if not "start" in object.keys(r)

_s_phrase_text(ph) := concat(" ", [_s_bare_phrase_text(ph), "ignoring", ph.ignoring]) if ph.ignoring

else := _s_bare_phrase_text(ph)

_s_bare_phrase_text(ph) := concat(" ", [_s_phrase_words(ph), _s_args_text(ph)]) if _s_args_text(ph) != ""

_s_bare_phrase_text(ph) := _s_phrase_words(ph) if _s_args_text(ph) == ""

_s_phrase_words(ph) := "equals" if {
	ph.op == "is"
	"terms" in object.keys(ph)
}

_s_phrase_words(ph) := "is" if {
	ph.op == "is"
	object.keys(ph) & _phrase_argument_keys != set()
}

_s_phrase_words(ph) := "does not equal" if {
	ph.op == "is not"
	"terms" in object.keys(ph)
}

_s_phrase_words(ph) := "is not" if {
	ph.op == "is not"
	object.keys(ph) & _phrase_argument_keys != set()
}

_s_phrase_words(ph) := "is one of" if {
	ph.op == "is one of"
	"values" in object.keys(ph)
}

_s_phrase_words(ph) := "is in" if {
	ph.op == "is one of"
	"path" in object.keys(ph)
}

_s_phrase_words(ph) := "is not one of" if {
	ph.op == "is not one of"
	"values" in object.keys(ph)
}

_s_phrase_words(ph) := "is not in" if {
	ph.op == "is not one of"
	"path" in object.keys(ph)
}

_s_phrase_words(ph) := "is an" if {
	ph.op == "is a"
	ph.type == "object"
}

_s_phrase_words(ph) := "is a" if {
	ph.op == "is a"
	ph.type != "object"
}

_s_phrase_words(ph) := "is not an" if {
	ph.op == "is not a"
	ph.type == "object"
}

_s_phrase_words(ph) := "is not a" if {
	ph.op == "is not a"
	ph.type != "object"
}

_s_phrase_words(ph) := ph.op if not ph.op in {"is", "is not", "is one of", "is not one of", "is a", "is not a"}

_s_args_text(ph) := ph.type if ph.op in {"is a", "is not a"}

_s_args_text(ph) := concat(" and ", [_json_text(ph.min), _json_text(ph.max)]) if ph.op in _between_phrases

_s_args_text(ph) := concat(" within ", [_s_operand_text(ph), _json_text(ph.within)]) if "within" in object.keys(ph)

_s_args_text(ph) := _s_operand_text(ph) if {
	not ph.op in {"is a", "is not a", "is between", "is not between"}
	not "within" in object.keys(ph)
}

_s_operand_text(ph) := _s_value_text(ph.value) if "value" in object.keys(ph)

_s_operand_text(ph) := _s_terms_text(ph.terms) if "terms" in object.keys(ph)

_s_operand_text(ph) := concat(" followed by ", [_s_piece_text(piece) | some piece in ph.join]) if "join" in object.keys(ph)

_s_piece_text(piece) := _s_value_text(piece.value) if "value" in object.keys(piece)

_s_piece_text(piece) := _s_terms_text(piece.terms) if "terms" in object.keys(piece)

_s_operand_text(ph) := concat(", ", [_s_value_text(v) | some v in ph.values]) if "values" in object.keys(ph)

_s_operand_text(ph) := _s_path_text(ph.path, "right") if "path" in object.keys(ph)

_s_operand_text(ph) := "" if object.keys(ph) & {"value", "terms", "values", "path", "join"} == set()

_s_value_text(v) := concat("", ["'", v, "'"]) if {
	_s_single_quoted(v)
} else := _json_text(v)

_s_single_quoted(v) if {
	is_string(v)
	contains(v, `\`)
	not contains(v, "'")
	not contains(v, `\\`)
	not endswith(v, `\`)
	regex.match(`^[^\x00-\x1f]*$`, v)
}

_s_from_reads(subjects, parts) := {name: object.union(_s_from_part(name, parts.lines, subjects, {"narrow": parts.narrow, "descend": parts.descend, "parts": parts.effective}), _s_id_part(def)) | some name, def in subjects; is_object(def)} if is_object(subjects)

_s_from_part(name, lines, subjects, chains) := _s_from_read(name, lines[name], subjects, chains) if name in object.keys(lines)

_s_from_part(name, lines, _, _) := {} if not name in object.keys(lines)

_s_id_part(def) := {"identified_by": _s_id_read(def.identified_by)} if is_string(object.get(def, "identified_by", null))

_s_id_part(def) := {} if not is_string(object.get(def, "identified_by", null))

_s_id_read(text) := {"form": _s_id_form(text)} if {
	_s_id_form(text)
} else := {"path": _s_model_path(fl.path)} if {
	fl := _from_line(text)
	object.keys(fl) == {"path"}
	not "start" in object.keys(fl.path)
	count(_s_from_paths_unsupported({"path": fl.path})) == 0
} else := {"problems": [`identified_by is a path, like "id" or "build.number", or its location, its position or its value`]}

_s_id_form(text) := words[0] if {
	parts := split(trim_space(text), " ")
	parts[0] == "its"
	words := [w | some w in array.slice(parts, 1, count(parts)); w != ""]
	count(words) == 1
	words[0] in {"location", "position", "value"}
}

_s_from_reads(subjects, _) := {} if not is_object(subjects)

as_sentences(policy) := object.union(object.remove(policy, _policy_sections), object.union(_c_sections(policy), {"ergo_spec": _spec})) if is_object(policy)

as_sentences(policy) := policy if not is_object(policy)

_c_sections(policy) := {f: _c_section(f, policy[f], {"chains": _c_chains(policy), "aliases": _c_aliases(policy)}) | some f in _policy_sections; f in object.keys(policy)}

_c_aliases(policy) := {name: {a | some a, _ in parts} | some name, parts in _p_parts(policy.subjects).effective} if is_object(object.get(policy, "subjects", null))

_c_aliases(policy) := {} if not is_object(object.get(policy, "subjects", null))

_c_chains(policy) := _s_subject_sentences(policy.subjects, _s_from_reads(policy.subjects, _p_parts(policy.subjects)), _p_no_parts).chains if is_object(object.get(policy, "subjects", null))

_c_chains(policy) := {} if not is_object(object.get(policy, "subjects", null))

_c_section("subjects", section, _) := _c_subjects(section) if is_object(section)

_c_section("requirements", section, ctx) := _c_requirements(section, ctx) if is_object(section)

_c_section(_, section, _) := section if not is_object(section)

_c_requirements(reqs, ctx) := {name: _c_requirement(req, ctx) | some name, req in reqs}

_c_requirement(req, ctx) := object.union(object.remove(req, ["checks"]), {"checks": {name: _c_check_of(check, _c_names(req, ctx)) | some name, check in req.checks}}) if {
	is_object(req)
	is_object(object.get(req, "checks", null))
	not object.get(req, "subject", null) in object.keys(ctx.chains)
} else := req

_c_names(req, ctx) := object.get(ctx.aliases, object.get(req, "subject", null), set()) | {x | x := object.get(req, "subject", null); is_string(x)}

_c_check_of(check, aliases) := check if {
	aliases & {x | walk(check, [_, x]); is_string(x)} != set()
} else := _c_check(check)

_c_check(check) := _c_written(check, text) if {
	text := _c_sentence(_c_bare(check))
} else := check

_c_bare(check) := object.remove(check, _check_note_fields) if is_object(check)

_c_written(check, text) := text if object.keys(check) & _check_note_fields == set()

_c_written(check, text) := object.union(object.filter(check, _check_note_fields), {"assert": text}) if object.keys(check) & _check_note_fields != set()

_c_sentence(model) := [t | some t in _c_candidates(model); _c_reads_back(t, model)][0]

_c_reads_back(text, model) if {
	parsed := _sentence(text)
	count(parsed.assertions) == 1
	count(_s_unsupported(parsed)) == 0
	_s_line_self(text, set()) == set()
	_s_model(parsed.assertions[0]) == _c_params_walked(model)
}

_c_params_walked(model) := object.union(model, {f: {"ref": array.concat(["$$params[]"], array.slice(model[f].ref, 1, count(model[f].ref)))} |
	some f in _list_argument_keys
	_is_ref(object.get(model, f, null))
	model[f].ref[0] == "$$params"
})

_c_path(p) := _path_name(p) if is_array(p)

_c_values(vs) := concat(", ", [_json_text(v) | some v in vs]) if is_array(vs)

_c_values(vs) := _ref_name(vs.ref) if _is_ref(vs)

_c_candidates(m) := [concat("", [_c_path(m.path), " exists"])] if m.op == "present"

_c_candidates(m) := [concat("", [_c_path(m.path), " does not exist"])] if m.op == "missing"

_c_candidates(m) := [concat("", [_c_path(m.path), " is ", _json_text(m.value)])] if m.op == "equals"

_c_candidates(m) := [concat("", [_c_path(m.path), " is a non-empty string"])] if m.op == "non_empty_string"

_c_candidates(m) := [concat("", [_c_path(m.path), " is one of ", _c_values(m.values)]), concat("", [_c_path(m.path), " is in ", _c_values(m.values)])] if m.op == "in"

_c_candidates(m) := [concat("", [_c_path(m.path), " is between ", _json_text(m.min), " and ", _json_text(m.max)])] if m.op == "range"

_c_candidates(m) := [concat("", [_c_path(m.path), " matches ", _c_values(m.patterns)])] if m.op == "matches_any"

_c_candidates(m) := [concat("", [_c_path(m.path), " does not match ", _c_values(m.patterns)])] if m.op == "not_matches_any"

_c_candidates(m) := [concat("", [_c_path(m.path), " contains ", _c_one(m.value)])] if {
	m.op == "includes"
	"value" in object.keys(m)
	not "values" in object.keys(m)
}

_c_candidates(m) := [concat("", [_c_path(m.path), " contains all of ", _c_values(m.values)])] if {
	m.op == "includes"
	"values" in object.keys(m)
	not "value" in object.keys(m)
}

_c_candidates(m) := [concat("", [_c_path(m.path), " does not contain ", _c_one(m.value)])] if {
	m.op == "excludes"
	"value" in object.keys(m)
	not "values" in object.keys(m)
}

_c_candidates(m) := [concat("", [_c_path(m.path), " contains none of ", _c_values(m.values)])] if {
	m.op == "excludes"
	"values" in object.keys(m)
	not "value" in object.keys(m)
}

_c_candidates(m) := [concat("", [_c_path(m.left), " ", _c_compare_words[m.cmp], " ", _c_side(m.right), _c_within(m)])] if {
	m.op == "compare"
	m.cmp in object.keys(_c_compare_words)
}

_c_candidates(m) := [concat("", [_c_path(m.left), " ", _c_time_words[m.cmp], " ", _c_path(m.right)])] if {
	m.op == "compare_time"
	m.cmp in object.keys(_c_time_words)
}

_c_one(v) := _ref_name(v.ref) if _is_ref(v)

_c_one(v) := _json_text(v) if not _is_ref(v)

_c_side(s) := _c_path(s) if is_array(s)

_c_side(s) := _json_text(s.literal) if _basic_form(s) == "literal"

_c_within(m) := concat("", [" within ", _json_text(m.within)]) if "within" in object.keys(m)

_c_within(m) := "" if not "within" in object.keys(m)

_c_compare_words := {"eq": "equals", "ne": "does not equal", "gt": "is more than", "gte": "is at least", "lt": "is less than", "lte": "is at most"}

_c_time_words := {"gt": "is after", "lt": "is before", "gte": "is on or after", "lte": "is on or before"}

_c_subjects(subjects) := {name: _c_subject(name, def, subjects) | some name, def in subjects}

_c_subject(name, def, subjects) := object.union(object.remove(def, ["from", "applies_to", "of"]), object.union({"from": from}, _c_id(def))) if {
	is_object(def)
	from := _c_from_line(name, def, subjects)
} else := def

_c_id(def) := {"identified_by": text} if {
	is_array(object.get(def, "identified_by", null))
	text := _path_name(def.identified_by)
	object.get(_s_id_read(text), "path", null) == def.identified_by
} else := {"identified_by": concat(" ", ["its", _id_form(def.identified_by)])} if {
	_id_form(object.get(def, "identified_by", null))
} else := {}

_c_from_line(name, def, subjects) := concat("", [source, _c_whose(conds)]) if {
	not "of" in object.keys(def)
	is_array(def.from)
	source := _c_source(name, def.from, subjects)
	conds := _c_conditions(def)
}

_c_from_line(name, def, subjects) := concat("", [parent, _c_whose(conds)]) if {
	is_string(object.get(def, "of", null))
	not "from" in object.keys(def)
	not "identified_by" in object.keys(def)
	def.of != name
	def.of in object.keys(subjects)
	not startswith(def.of, "$")
	parent := _path_name([def.of])
	fl := _from_line(parent)
	object.keys(fl) == {"path"}
	_s_narrows(name, fl, subjects)
	fl.path.steps == [def.of]
	conds := _c_conditions(def)
}

_c_whose([]) := ""

_c_whose(conds) := concat("", [" ", concat(" and ", [concat(" ", ["whose", c]) | some c in conds])]) if conds != []

_c_conditions(def) := [] if not "applies_to" in object.keys(def)

_c_conditions(def) := conds if {
	is_object(def.applies_to)
	conds := [text |
		some n in sort(object.keys(def.applies_to))
		f := def.applies_to[n]
		is_object(f)
		object.keys(f) & _check_note_fields == set()
		text := _c_sentence(f)
	]
	count(conds) == count(def.applies_to)
}

_c_source(_, [], _) := "$input"

_c_source(name, from, subjects) := text if {
	count(from) > 0
	not _c_naming(from[count(from) - 1])
	text := _c_from_path(name, from, subjects)
	_c_from_reads_back(text, from)
}

_c_source(name, from, subjects) := text if {
	count(from) > 1
	step := from[count(from) - 1]
	is_object(step)
	object.keys(step) == {"each_as", "keys"}
	step.each_as == "subject"
	_is_ref(step.keys)
	text := concat("", [_c_from_path(name, array.slice(from, 0, count(from) - 1), subjects), " named by each of ", _ref_name(step.keys.ref)])
	_c_from_reads_back(text, from)
}

_c_naming(step) if {
	is_object(step)
	not _is_ref(step)
}

_c_from_path(name, steps, subjects) := concat("", ["$input.", _steps_name(_from_steps(steps))]) if {
	is_string(steps[0])
	steps[0] != name
	steps[0] in object.keys(subjects)
} else := _steps_name(_from_steps(steps))

_c_from_reads_back(text, from) if {
	fl := _from_line(text)
	object.keys(fl) - {"named_by_each_of"} == {"path"}
	array.concat(_s_from_steps(_s_model_path(fl.path)), _c_each_back(fl, from)) == from
}

_c_each_back(fl, from) := [object.union(from[count(from) - 1], {"keys": {"ref": _s_model_path(fl.named_by_each_of)}})] if "named_by_each_of" in object.keys(fl)

_c_each_back(fl, _) := [] if not "named_by_each_of" in object.keys(fl)

_req_field(req, f, d) := object.get(req, f, d) if is_object(req)

_req_field(req, _, d) := d if not is_object(req)

_object_or_empty(x) := x if is_object(x)

_object_or_empty(x) := {} if not is_object(x)

_checks_of(req) := _object_or_empty(_req_field(req, "checks", {}))

_has_type("applies_to", v) if is_object(v)

_has_type("checks", v) if is_object(v)

_has_type("from", v) if is_array(v)

_has_type("from", v) if is_string(v)

_has_type("identified_by", v) if is_array(v)

_has_type("identified_by", v) if is_string(v)

_has_type("identified_by", v) if _id_form(v)

_id_form(v) := v.form if {
	is_object(v)
	object.keys(v) == {"form"}
	v.form in {"location", "position", "value"}
}

_has_type("min_subjects", v) if {
	is_number(v)
	v >= 0
	v <= 1000000
	v == floor(v)
}

_has_type("subject", v) if {
	is_string(v)
	trim_space(v) != ""
}

_has_type("of", v) if {
	is_string(v)
	trim_space(v) != ""
}

_has_type("description", v) if is_string(v)

_has_type("description", null)

_has_type("meta", v) if is_object(v)

_has_type("meta", null)

_first_or_null([x]) := x

_first_or_null([]) := null

_joined(base, []) := base

_joined(base, keys) := concat("", [base, "/", concat("/", [_escaped(k) | some k in keys])]) if count(keys) > 0

_first_seen(xs) := [p[1] | some p in sort([[s[1], s[0]] | some j, s in sorted; _starts_group(sorted, j)])] if sorted := sort([[x, i] | some i, x in xs])

_once(xs) := [x | some i, x in xs; not x in array.slice(xs, 0, i)]

version := "0.9.0"

_engine := {"name": "ergo-rego", "version": version}

_spec := "v0.9"

_is_version(v) if regex.match(`^v[0-9]+\.[0-9]+(-dev)?$`, v)

_m_root_sorted(clauses) := _roots_then_lists(clauses, set())

_roots_then_lists(clauses, lists) := _roots_then_lists_of([[_m_root_clause(c, lists), c] | some c in clauses], lists)

_roots_then_lists_of(tagged, lists) := array.concat(
	array.concat(
		[x[2] | some x in sort([[_m_clause_rank(t[1]), _m_clause_name(t[1]), t[1]] | some t in tagged; t[0]; not _m_clause_name(t[1]) in lists])],
		[t[1] | some t in tagged; t[0]; _m_clause_name(t[1]) in lists],
	),
	[t[1] | some t in tagged; not t[0]],
)

_m_root_clause(c, lists) := false if {
	_m_more_clause(c)
	_ = lists
}

else := false if _m_list_item_clause(c, lists)

else := true

_m_more_clause(c) if {
	startswith(c, "and ")
	endswith(c, " more")
	not contains(c, " is ")
}

_m_list_item_clause(c, lists) if {
	rest := _item_parts(c)[1]
	some l in lists
	_m_names_list(rest, l)
}

_m_names_list(rest, l) if startswith(rest, concat("", [l, ":"]))

_m_names_list(rest, l) if startswith(rest, concat("", [l, " "]))

_m_top_split(t, sep) := [concat(sep, array.slice(ps, cuts[g], cuts[g + 1])) | some g in numbers.range(0, count(cuts) - 2)] if {
	ps := split(t, sep)
	ends := [e | some i, _ in ps; e := i + 1; _m_top_shut(concat(sep, array.slice(ps, 0, e)))]
	cuts := array.concat([0], _clause_last_cut(ends, count(ps)))
}

_m_top_shut(s) if {
	_clause_quotes_shut(s)
	count(split(s, "[")) == count(split(s, "]"))
	count(split(s, "{")) == count(split(s, "}"))
}

_m_clause_rank(c) := 4 if endswith(c, " is missing")

else := 5 if endswith(c, " is null")

else := 3 if contains(c, ", which isn't ")

else := 3 if endswith(c, " needs more than 15 digits")

else := 6

_m_clause_name(c) := _cut_before(c, " is ")

_m_list_name(c) := _cut_before(c, " can't be read: ") if contains(c, " can't be read: ")

else := _m_clause_name(c)

_cut_before(c, sep) := substring(c, 0, indexof(c, sep)) if {
	contains(c, sep)
	not contains(c, "\"")
} else := concat(sep, array.slice(parts, 0, min(js))) if {
	contains(c, "\"")
	parts := split(c, sep)
	js := [j | some j in numbers.range(1, count(parts) - 1); _clause_quotes_shut(concat(sep, array.slice(parts, 0, j)))]
	count(js) > 0
} else := c

_clause_quotes_shut(s) if count(split(replace(replace(s, "\\\\", ""), "\\\"", ""), "\"")) % 2 == 1

_clause_last_cut(ends, n) := ends if ends[count(ends) - 1] == n

else := array.concat(ends, [n])

_m_clause(kind, name, cause, text) := {"kind": kind, "name": name, "cause": cause, "text": text, "said": []}

_m_root_in(name, cause, text, group) := {"kind": "root", "name": name, "cause": cause, "text": text, "said": [], "group": group}

_m_item_clause(name, cause, said) := {"kind": "item", "name": name, "cause": cause, "text": "", "said": said}

_m_clause_more(n) := {"kind": "more", "count": n, "name": "", "cause": "value", "text": "", "said": []}

_m_said_clauses(said) := [_m_clause("root", _m_clause_name(x[1]), x[0], x[1]) | some x in said]

_m_said_sorted(said) := [x[3] | some i, x in ys; not x[2] in {y[2] | some y in array.slice(ys, 0, i)}] if {
	ys := sort([[_m_clause_rank(x[1]), _m_clause_name(x[1]), x[1], x] | some x in said])
}

_clause_text(x) := x.text if is_object(x)

else := x

_m_row_texts(rr) := object.union(rr, {k: [_clause_text(c) | some c in rr[k]] | some k in ["root_msgs", "other_roots"]; is_array(object.get(rr, k, null))}) if {
	some k in ["root_msgs", "other_roots"]
	k in object.keys(rr)
} else := rr

_m_clause_texts(clauses) := [t | some c in clauses; some t in _m_clause_lines(c)]

_m_clauses_shown(clauses) := _m_clauses_cut(_m_clauses_order(clauses))

_m_clauses_order(clauses) := [c | some i, c in sorted; not _m_said_before(c, array.slice(sorted, 0, i))] if {
	sorted := [x[5] | some x in sort([_m_clause_place(i, c) | some i, c in clauses; _m_clause_first(c, array.slice(clauses, 0, i))])]
}

_m_clause_first(c, _) if c.kind == "more"

_m_clause_first(c, earlier) if {
	c.kind != "more"
	not c in earlier
}

_m_clause_place(i, c) := [object.get(c, "group", 0), 0, object.get(_m_clause_ranks, c.cause, 6), c.name, c.text, c] if {
	c.kind == "root"
	_ = i
}

else := [object.get(c, "group", 0), object.get(_m_clause_kind_ranks, c.kind, 3), 0, "", i, c]

_m_clause_kind_ranks := {"list": 1, "item": 2, "more": 2}

_m_said_before(c, earlier) if {
	c.kind in {"root", "list"}
	some e in earlier
	e.kind in {"root", "list"}
	e.text == c.text
}

_m_said_before(c, earlier) if {
	c.kind == "item"
	c.said == []
	c.text != ""
	some e in earlier
	e.kind == "item"
	e.said == []
	e.text == c.text
}

_m_walk_said(clauses, items) := {
	"message": concat("; ", ts),
	"ergo/own": [t | some t in ts; not t in said],
	"ergo/texts": items,
	"ergo/heads": [],
} if {
	count(clauses) <= 3
	every c in clauses {
		c.kind == "item"
		c.said == []
	}
	ts := _once([c.text | some c in clauses])
	said := {c.text | some c in items}
} else := {
	"message": _m_clauses_text(_m_clauses_cut(ordered)),
	"ergo/own": [t | some t in _m_clause_texts(ordered); not t in said],
	"ergo/texts": items,
	"ergo/heads": [c | some c in ordered; c.kind != "item"],
} if {
	ordered := _m_clauses_order(clauses)
	said := {c.text | some c in items}
}

_m_clauses_cut(ordered) := ordered if count(_m_clause_counted_names(_m_clause_units_in(ordered))) <= 3

_m_clauses_cut(ordered) := array.concat([x[1] | some x in sort(array.concat([[[i], c] | some i, c in ordered; c.kind != "item"], [[u.key, u.clause] | some u in pieces; _m_clause_kept(u, pieces, kept)]))], [_m_clause_more(count(names) - 3)]) if {
	pieces := _m_clause_units_in(ordered)
	names := _m_clause_counted_names(pieces)
	count(names) > 3
	kept := {n | some n in array.slice(names, 0, 3)}
}

_m_clause_units_in(ordered) := [x[1] | some x in sort([[u.key, u] | some t, c in ordered; c.kind == "item"; some u in _m_clause_item_units(t, c)])]

_m_clause_counted_names(pieces) := _once([u.clause.name | some u in pieces; u.counted])

_m_clause_kept(u, _, kept) if {
	u.counted
	u.clause.name in kept
}

_m_clause_kept(u, pieces, kept) if {
	not u.counted
	under := array.slice(u.key, 0, count(u.key) - 1)
	some p in pieces
	p.counted
	p.clause.name in kept
	array.slice(p.key, 0, count(under)) == under
}

_m_clause_ranks := {"not_an_object": 1, "ambiguous": 2, "unusable": 3, "absent": 4, "null": 5}

_m_clauses_text(clauses) := concat("; ", _m_clause_texts(clauses))

_m_clause_lines(c) := [c.text] if {
	c.kind != "more"
	c.said == []
	c.text != ""
}

_m_clause_lines(c) := [concat("", ["and ", _literal_text(c.count), " more"])] if c.kind == "more"

_m_clause_lines(c) := [_m_clause_unit_text(u.clause) | some u in _m_clause_units([c])] if {
	c.kind == "item"
	c.said != []
}

_m_clause_unit_text(c) := c.text if c.said == []

_m_clause_unit_text(c) := concat(": ", [c.name, concat(", and ", [s.text | some s in c.said])]) if c.said != []

_m_clause_units(items) := [x[1] | some x in sort([[u.key, u] | some t, c in items; some u in _m_clause_item_units(t, c)])]

_m_clause_item_units(t, c) := {{"key": [t], "counted": true, "clause": c} | c.text != ""} if c.said == []

else := {u |
	nodes := {p: v | walk(c, [p, v]); _m_clause_item_node(v)}
	some p, n in nodes
	some u in _m_clause_node_units(array.concat([t], p), [nodes[q].name | some k in numbers.range(0, count(p)); k < count(p); k % 2 == 0; q := array.slice(p, 0, k)], n)
}

_m_clause_item_node(v) if {
	is_object(v)
	v.kind == "item"
}

_m_clause_node_units(key, lead, n) := array.concat(
	[{"key": key, "counted": true, "clause": _m_clause("item", name, n.cause, concat(": ", array.concat(lead, [n.text])))} | n.text != ""],
	[{"key": array.concat(key, ["said", i]), "counted": _m_clause_leaf(n), "clause": _m_item_clause(name, n.cause, run)} | some [i, run] in _m_clause_runs(n.said)],
) if name := _m_clause_unit_name(lead, n.name)

_m_clause_unit_name(lead, name) := concat(": ", array.concat(lead, [name])) if is_string(name)

else := array.concat(lead, [name])

_m_clause_leaf(n) := false if {
	some c in n.said
	c.kind == "item"
} else := true

_m_clause_runs(said) := [[i, array.slice(said, i, _m_clause_run_end(said, i))] | some i, c in said; c.kind != "item"; _m_clause_run_start(said, i)]

_m_clause_run_start(_, 0)

_m_clause_run_start(said, i) if said[i - 1].kind == "item"

_m_clause_run_end(said, i) := min({j | some j, c in said; j > i; c.kind == "item"} | {count(said)})

_json_text(v) := concat("", [_json_token(t) | some m in regex.find_all_string_submatch_n(`"(?:[^"\\]|\\.)*"|-?[0-9][0-9.eE+-]*|[^"0-9-]+`, _sorted_json(v), -1); t := m[0]])

_sorted_json(v) := concat("", [_node_json(paths, index, i) | some i, _ in paths]) if {
	index := {p: x | walk(v, [p, x])}
	paths := [pair[1] | some pair in sort([[_written_path(index, p), p] | some p, _ in index])]
}

_written_path(index, p) := [_written_step(index, p, i) | some i, _ in p]

_written_step(index, p, i) := _key_text(p[i]) if is_object(index[array.slice(p, 0, i)])

_written_step(index, p, i) := p[i] if not is_object(index[array.slice(p, 0, i)])

_key_text(k) := k if is_string(k)

_node_json(paths, index, i) := concat("", [
	_node_separator(paths, i),
	_node_key(index, paths[i]),
	_node_body(index[paths[i]]),
	_node_closers(paths, index, i),
])

_node_separator(_, 0) := ""

_node_separator(paths, i) := "" if {
	i > 0
	paths[i - 1] == _parent(paths[i])
}

_node_separator(paths, i) := "," if {
	i > 0
	paths[i - 1] != _parent(paths[i])
}

_parent(p) := array.slice(p, 0, count(p) - 1)

_node_key(index, p) := concat("", [_key_json(p[count(p) - 1]), ":"]) if {
	count(p) > 0
	is_object(index[_parent(p)])
}

_node_key(_, p) := "" if count(p) == 0

_node_key(index, p) := "" if {
	count(p) > 0
	not is_object(index[_parent(p)])
}

_key_json(k) := json.marshal(_key_text(k))

_node_body(x) := "{" if {
	_opens(x)
	is_object(x)
}

_node_body(x) := "[" if {
	_opens(x)
	not is_object(x)
}

_node_body(x) := "{}" if {
	is_object(x)
	count(x) == 0
}

_node_body(x) := "[]" if {
	type_name(x) in {"array", "set"}
	count(x) == 0
}

_node_body(x) := json.marshal(x) if not type_name(x) in _collection_types

_opens(x) if {
	type_name(x) in _collection_types
	count(x) > 0
}

_node_closers(paths, index, i) := "" if _opens(index[paths[i]])

_node_closers(paths, index, i) := concat("", [_closer(index[array.slice(paths[i], 0, k)]) | some k in _closed_depths(paths, i)]) if not _opens(index[paths[i]])

_closed_depths(paths, i) := numbers.range(count(paths[i]) - 1, _next_depth(paths, i)) if count(paths[i]) > _next_depth(paths, i)

_closed_depths(paths, i) := [] if count(paths[i]) <= _next_depth(paths, i)

_next_depth(paths, i) := count(paths[i + 1]) if i + 1 < count(paths)

_next_depth(paths, i) := 0 if i + 1 == count(paths)

_closer(x) := "}" if is_object(x)

_closer(x) := "]" if not is_object(x)

_json_token(t) := concat("", [object.get(_standard_escapes, e, e) | some m in regex.find_all_string_submatch_n(`\\u[0-9a-f]{4}|\\.|[^\\]+`, t, -1); e := m[0]]) if startswith(t, `"`)

_json_token(t) := _number_text(t) if regex.match(`^-?[0-9]`, t)

_json_token(t) := strings.replace_n({",": ", ", ":": ": "}, t) if {
	not startswith(t, `"`)
	not regex.match(`^-?[0-9]`, t)
}

_standard_escapes := {`\u003c`: "<", `\u003e`: ">", `\u0026`: "&", `\u2028`: "\u2028", `\u2029`: "\u2029", `\u0008`: `\b`, `\u000c`: `\f`}

_number_text(t) := _signed(m[1], _decimal(concat("", [m[2], m[3]]), count(m[2]) + _exponent(m[4]))) if {
	m := regex.find_all_string_submatch_n(`^(-?)([0-9]+)(?:\.([0-9]*))?(?:[eE]([+-]?[0-9]+))?$`, t, 1)[0]
}

_exponent("") := 0

_exponent(e) := to_number(trim_prefix(e, "+")) if e != ""

_decimal(digits, point) := _decimal_text(whole, frac) if {
	left := max([0, 1 - point])
	padded := concat("", [_zeros(left), digits, _zeros(point - count(digits))])
	whole := trim_left(substring(padded, 0, point + left), "0")
	frac := trim_right(substring(padded, point + left, -1), "0")
}

_decimal_text("", "") := "0"

_decimal_text(whole, "") := whole if whole != ""

_decimal_text("", frac) := concat("", ["0.", frac]) if frac != ""

_decimal_text(whole, frac) := concat(".", [whole, frac]) if {
	whole != ""
	frac != ""
}

_signed(_, "0") := "0"

_signed(sign, n) := concat("", [sign, n]) if n != "0"

_zeros(n) := concat("", ["0" | some _ in numbers.range(1, n)]) if n > 0

_zeros(n) := "" if n <= 0

_value_text(x) := _ref_name(x.ref) if _is_ref(x)

_value_text(x) := _literal_text(_written(x)) if {
	not _is_ref(x)
}

_literal_text(v) := "<number out of range>" if _out_of_range(v)

_literal_text(v) := _json_text(v) if not _out_of_range(v)

_text(x) := x if is_string(x)

_text(x) := _literal_text(x) if not is_string(x)

_ref_name(path) := "<invalid ref>" if not _builtin(path)

_written(x) := x.literal if _is_literal(x)

_written(x) := x if {
	not _is_ref(x)
	not _is_literal(x)
}

_field_path_name(path) := concat(".", [_segment_name(path[i]) | some i in _names(path)])

_path_name([]) := "the subject"

_path_name(path) := _visible_path_name(_visible(path), "the subject") if path != []

_input_path_name([]) := "$input"

_input_path_name(path) := _visible_path_name(_visible(path), "$input") if path != []

_visible_path_name(path, root) := n if {
	is_array(path)
	count(path) > 1
	n := _last_step_path_name(path, path[count(path) - 1], root)
} else := concat("", ["item ", _literal_text(path[0] + 1), " of ", root]) if {
	is_array(path)
	count(path) == 1
	_index_step(path[0])
} else := _rooted_steps_name(path, root)

_last_step_path_name(path, last, root) := concat("", ["item ", _literal_text(last + 1), " of ", _rooted_steps_name(array.slice(path, 0, count(path) - 1), root)]) if {
	_index_step(last)
} else := concat("", ["member ", substring(_plain_step_name(1, last), 1, -1), " of ", _rooted_steps_name(array.slice(path, 0, count(path) - 1), root)]) if {
	is_string(last.member)
}

_ref_name(path) := concat("", ["item ", _literal_text(path[count(path) - 1] + 1), " of ", _plain_steps_name(array.slice(path, 0, count(path) - 1))]) if {
	_builtin(path)
	count(path) > 1
	_index_step(path[count(path) - 1])
} else := _plain_steps_name(path) if _builtin(path)

_index_step(s) if {
	is_number(s)
	_is_key(s)
}

_steps_name(path) := _rooted_steps_name(path, "the subject")

_rooted_steps_name(path, root) := concat("", array.concat(_it_root(visible, root), [_step_name(i, visible[i]) | some i in _names(visible)])) if visible := _visible(path)

_it_root(visible, root) := [root] if _index_step(visible[0])

_it_root(visible, _) := [] if not _index_step(visible[0])

_plain_steps_name(path) := concat("", [_plain_step_name(i, path[i]) | some i in _names(path)])

_step_name(i, p) := _plain_step_name(i, p) if _nameable_step(p)

_step_name(i, p) := concat("", [" named by ", _ref_name(p.ref)]) if {
	i > 0
	_named_by(p)
}

_step_name(i, p) := concat("", [" named by ", _s_key_text(p.named_by)]) if {
	i > 0
	_name_step(p)
}

_step_name(i, p) := concat("", [" named by ", _fk_text(p)]) if {
	i > 0
	_field_step(p)
}

_step_name(i, p) := concat("", [_step_dot(i), _segment_name(p)]) if {
	not _nameable_step(p)
	not _is_ref(p)
	not _name_step_after(i, p)
}

_name_step_after(i, p) if {
	i > 0
	_name_step(p)
}

_name_step_after(i, p) if {
	i > 0
	_field_step(p)
}

_nameable_step(p) if is_string(p)

_nameable_step(p) if _index_step(p)

_nameable_step(p) if _parent_step_form(p)

_nameable_step(p) if _plain_step_form(p)

_nameable_step(p) if is_string(p.member)

_nameable_step(p) if {
	_is_literal(p)
	is_string(p.literal)
}

_plain_step_name(0, "$$input") := "$input"

_plain_step_name(0, "$$input[]") := "$input"

_plain_step_name(0, "$$params") := "$params"

_plain_step_name(0, "$$params[]") := "$params"

_plain_step_name(0, step) := step if {
	is_string(step)
	startswith(step, "$")
	not step in {"$$input", "$$input[]", "$$params", "$$params[]", "$input", "$params"}
	not _parent_name(step)
	not _for_alias_step(step)
}

_plain_step_name(0, step) := concat("", ["\u0002", substring(step, 1, -1)]) if {
	is_string(step)
	_for_alias_step(step)
	not _parent_name(step)
}

_for_alias_step(step) if {
	startswith(step, "$")
	input["ergo/names"]["$at"].names[substring(step, 1, -1)]
}

_plain_step_name(0, step) := _s_parent_key(substring(step, 1, -1)) if _parent_name(step)

_plain_step_name(0, step) := step.plain if _plain_step_form(step)

_plain_step_form(p) if {
	is_object(p)
	object.keys(p) == {"plain"}
	is_string(p.plain)
}

_s_parent_key(key) := _json_text(key) if _s_word(key)

else := _s_key_text(key)

_parent_name(step) if {
	is_string(step)
	startswith(step, "$")
	some p, _ in _parent_names
	step == concat("", ["$", p])
}

_plain_step_name(0, step) := concat("", [_s_dot(step, "left"), _s_key_text(step)]) if {
	is_string(step)
	not startswith(step, "$")
}

_plain_step_name(i, step) := concat("", [".", _s_key_text(step)]) if {
	i > 0
	is_string(step)
}

_plain_step_name(0, step) := concat("", [_literal_dot(step.literal), _s_key_text(step.literal)]) if _string_literal(step)

_literal_dot(key) := "." if not startswith(key, "$")

_literal_dot(key) := _s_dot(key, "left") if startswith(key, "$")

_plain_step_name(0, step) := _s_parent_key(step.parent) if _parent_step_form(step)

_parent_step_form(p) if {
	is_object(p)
	object.keys(p) == {"parent"}
	is_string(p.parent)
}

_plain_step_name(i, step) := concat("", [".", _s_key_text(step.literal)]) if {
	i > 0
	_string_literal(step)
}

_plain_step_name(_, step) := concat("", ["[", _literal_text(step), "]"]) if _index_step(step)

_plain_step_name(i, step) := concat("", [".", _s_key_text(step.member)]) if {
	is_string(step.member)
	i > 0
}

_step_dot(i) := "." if i > 0

_string_literal(p) if {
	_is_literal(p)
	is_string(p.literal)
}

_named_by(p) if {
	_is_ref(p)
	_builtin(p.ref)
	count(p.ref) == 2
	is_string(p.ref[1])
}

_segment_name(p) := _key_name(p) if not is_object(p)

_segment_name(p) := _key_name(p.literal) if _is_literal(p)

_segment_name(p) := concat("", ["[", concat(" and ", sort([concat("", [_key_name(k), "==", _value_text(v)]) | some k, v in p.where])), "]"]) if {
	is_object(p)
	not _is_literal(p)
	not _is_ref(p)
}

_first_dollar_key(0, k) if {
	is_string(k)
	startswith(k, "$")
}

_key_name(k) := k if _plain_key(k)

_key_name(k) := _json_text(k) if {
	is_string(k)
	not _plain_key(k)
}

_key_name(k) := _literal_text(k) if {
	is_number(k)
	_is_key(k)
}

_key_name(k) := "<invalid step>" if {
	not is_string(k)
	not _is_key(k)
}

_plain_key(k) if {
	is_string(k)
	regex.match(`^[A-Za-z_$][A-Za-z0-9_$-]*$`, k)
}

_plain_numbers(v) := _plain_json(v, json.marshal(v))

_plain_json(v, text) := v if not regex.match(`[:,\[]\s*(?:-?[0-9]+(?:\.[0-9]+)?[eE]|-?[0-9]+\.[0-9]*0\s*[,\]}]|-0\s*[,\]}])`, text)

else := json.unmarshal(concat("", [_plain_part(m) | some m in regex.find_all_string_submatch_n(`(-?[0-9][0-9.eE+-]*)|(?:"(?:[^"\\]|\\.)*"|[^"0-9-])+`, text, -1)]))

_plain_part(m) := m[0] if m[1] == ""

_plain_part(m) := _plain_number(m[1]) if m[1] != ""

_plain_number(t) := t if regex.match(`^(?:0|-?[1-9][0-9]*|-?(?:0|[1-9][0-9]*)\.[0-9]*[1-9])$`, t)

else := t if not _fits_a_float(json.unmarshal(t))

else := _number_text(t)

_walk_kind(name) := "item" if startswith(name, "item ")

else := "item" if _member_parts(name)

else := "list"

_item_parts(name) := [ps[0], concat(" of ", array.slice(ps, 1, count(ps)))] if {
	startswith(name, "item ")
	ps := split(name, " of ")
	count(ps) > 1
} else := _member_parts(name)

_member_parts(name) := [m[1], m[2]] if {
	startswith(name, "member ")
	m := regex.find_all_string_submatch_n(`(?s)^(member (?:[A-Za-z_][A-Za-z0-9_-]*|"(?:[^"\\]|\\.)*")) of (.*)$`, name, 1)[0]
}

_keys_of(path) := ks if {
	is_array(path)
	not _named(path)
	ks := [_step_key(seg) | some seg in path]
	count(ks) == count(path)
}

_keys_of(path) := ks if {
	_named(path)
	rest := array.slice(path, 1, count(path))
	ks := [_step_key(seg) | some seg in rest]
	count(ks) == count(rest)
}

_step_key(seg) := _key(seg.literal) if _is_literal(seg)

_step_key(seg) := _key(v) if {
	_is_ref(seg)
	v := _ref_read(seg.ref)
	is_string(v)
}

_step_key(seg) := _key(seg) if {
	not _is_literal(seg)
	not _is_ref(seg)
	not _name_step(seg)
	not _field_step(seg)
}

_step_key(seg) := v if {
	_name_step(seg)
	v := input["ergo/names"][seg.named_by]
	is_string(v)
}

_name_step(seg) if {
	is_object(seg)
	object.keys(seg) == {"named_by"}
	is_string(seg.named_by)
}

_field_step(seg) if {
	is_object(seg)
	object.keys(seg) in {{"named_by_field"}, {"named_by_field", "root"}}
	is_string(seg.named_by_field)
}

_has_field_step(path) if {
	is_array(path)
	some seg in path
	_field_step(seg)
}

_keys_in(_, path) := _keys_of(path) if not _has_field_step(path)

_keys_in(subj, path) := ks if {
	_has_field_step(path)
	steps := _path_steps(path)
	ks := [k | some seg in steps; k := _field_step_key(subj, seg)]
	count(ks) == count(steps)
}

_subject_key := "\u0003"

_fk(seg) := seg.named_by_field if seg.root == true

else := split(seg.named_by_field, _subject_key)[2] if startswith(seg.named_by_field, _subject_key)

else := seg.named_by_field

_fk_text(seg) := concat(".", [_s_key_text(split(seg.named_by_field, _subject_key)[1]), _s_key_text(_fk(seg))]) if startswith(seg.named_by_field, _subject_key)

else := _s_key_text(_fk(seg))

_from_root(seg) if seg.root == true

_from_root(seg) if startswith(seg.named_by_field, _subject_key)

_fb(_, seg) := input["ergo/names"]["ergo/subject"] if _from_root(seg)

_fb(subj, seg) := subj if not _from_root(seg)

_path_steps(path) := array.slice(path, 1, count(path)) if _named(path)

_path_steps(path) := path if not _named(path)

_field_step_key(subj, seg) := v if {
	_field_step(seg)
	is_object(_fb(subj, seg))
	v := _fb(subj, seg)[_fk(seg)]
	is_string(v)
}

_field_step_key(_, seg) := _step_key(seg) if not _field_step(seg)

_is_key(v) if is_string(v)

_is_key(v) if {
	is_number(v)
	not _out_of_range(v)
	v >= 0
	v <= 9007199254740991
	v == floor(v)
}

_key(v) := floor(v) if {
	is_number(v)
	_is_key(v)
} else := v

default _is_ref(_) := false

_is_ref(x) if {
	is_object(x)
	object.keys(x) == {"ref"}
}

default _is_literal(_) := false

_is_literal(x) if {
	is_object(x)
	object.keys(x) == {"literal"}
}

_arg(x) := v if {
	_is_ref(x)
	v := _ref_read(x.ref)
	v != _absent
	v != null
}

_arg(x) := x if {
	not _is_ref(x)
	not _is_literal(x)
}

_member_step(p) if {
	is_object(p)
	object.keys(p) == {"member"}
	is_string(p.member)
}

_item_step(p) if is_number(p)

_item_step(p) if _member_step(p)

_no_value_states := {"absent", "null"}

_no_read_fault_causes := {"", "absent", "null"}

_value_fault_causes := {"absent", "null", "unusable"}

_value_fault_cause_list := ["absent", "null", "unusable"]

_failed_read_states := {"absent", "null", "unusable", "not_an_object"}

_root_read_flaws := {"not_an_object", "ambiguous", "unusable"}

_tolerated_root_flaws := {"", "not_an_object"}

_not_failing_causes := {"satisfied", "value"}

_stand_in_value := {"compare": 0, "compare_time": "1970-01-01T00:00:00Z"}

_tally_decided_causes := {"satisfied", "value", "missing"}

_holding_statuses := {"met", "not_applicable"}

_list_expected_msgs := {"a list", "a list or an object", "an object"}

_blank_or_list_expected_msgs := {"", "a list", "a list or an object", "an object"}

_list_or_object_types := {"array", "object"}

_collection_types := {"object", "array", "set"}

_walk_ops := {"every", "some"}

_require_modes := {"every", "some"}

_group_ops := {"all_of", "sentence_any_of"}

_non_leaf_ops := {"all_of", "sentence_any_of", "for"}

_two_sided_ops := {"compare", "compare_time"}

_single_contain_ops := {"includes", "excludes"}

_membership_ops := {"in", "not_in"}

_pattern_ops := {"matches_any", "not_matches_any"}

_equality_cmps := {"eq", "ne"}

_range_ops := {"range", "outside_range"}

_empty_list_ops := {"empty_string_or_list", "not_empty_string_or_list"}

_contain_ops := {"includes", "excludes", "includes_some", "not_includes_all"}

_all_cmps := {"includes_all", "excludes_all", "includes_some", "not_includes_all"}

_list_values_ops := _membership_ops | _contain_ops

_list_left_cmps := _single_contain_ops | _all_cmps

_list_cmps := ((_membership_ops | _single_contain_ops) | _pattern_ops) | _all_cmps

_list_phrase_ops := {"in", "not_in", "includes_some", "not_includes_all", "matches_any", "not_matches_any"}

_text_cmps := {"starts_with", "ends_with", "not_starts_with", "not_ends_with", "alphabetically_before", "alphabetically_after", "alphabetically_lte", "alphabetically_gte"}

_tally_forms := {"count_of", "sum_of"}

_derived_forms := {"count_of", "sum_of", "elapsed", "add", "join"}

_tally_path_keys := {"count_of", "sum_of", "elapsed_from", "elapsed_to"}

_term_keys := ["count", "sum", "elapsed_from", "elapsed_to"]

_term_tally_keys := {"count", "sum"}

_compare_sides := {"left", "right"}

_compare_side_list := ["left", "right"]

_ref_fields := {"path", "left", "right"}

_between_phrases := {"is between", "is not between"}

_contains_phrases := {"contains", "does not contain"}

_matches_phrases := {"matches", "does not match"}

_quantifier_words := {"every", "some"}

_quantifier_keys := {"every", "some"}

_item_quantifier_keys := {"every", "some", "pick"}

_path_quantifier_keys := {"path", "every", "some"}

_subject_field_keys := {"from", "identified_by"}

_subject_scope_keys := {"applies_to", "of"}

_subject_def_keys := {"applies_to", "of", "from", "identified_by"}

_list_argument_keys := ["values", "patterns"]

_check_argument_keys := ["value", "values", "patterns", "min", "max"]

_value_keys := {"value", "values"}

_phrase_argument_keys := {"value", "join"}

_within_keys := {"within", "max"}

_sort_keys := {"start", "position"}

_check_note_fields := {"description", "meta"}

_policy_sections := ["subjects", "requirements"]

_assertion_phrase_keys := ["terms", "phrase"]

_term_mark_keys := ["dot", "own"]

_row_extra_keys := ["root_msgs", "other_roots", "natural", "unfreed"]

_failed_internal_keys := ["msg", "said", "raw", "bare", "hoisted", "whose_of", "ergo/why_roots"]

_line_internal_keys := ["msg", "own_msg"]

_reserved_names := {"params", "input"}

_reserved_name_markers := {"$params", "$input"}

_reserved_ref_roots := {"$$params", "$$input"}

_input_and_params_walk_roots := {"$$input", "$$input[]", "$$params", "$$params[]"}

default _two_sided(_) := false

_two_sided(check) if check.op in _two_sided_ops

_marked_whose(cs) := [object.union(c, {"ergo/whose": true}) | some c in cs]

_basic_form(side) := "path" if is_array(side)

_basic_form(side) := "literal" if {
	is_object(side)
	object.keys(side) == {"literal"}
}

_basic_form(side) := f if {
	is_object(side)
	some f in _tally_forms
	object.keys(side) == {f, "whose", "text"}
	is_array(side[f])
	is_array(side.whose)
	is_string(side.text)
}

_basic_form(side) := f if {
	is_object(side)
	side.distinct == true
	some f in _tally_forms
	object.keys(side) == {f, "whose", "text", "distinct"}
	is_array(side[f])
	is_array(side.whose)
	is_string(side.text)
}

_basic_form(side) := f if {
	is_object(side.kept)
	object.get(side, "distinct", true) == true
	some f in _tally_forms
	object.keys(side) - {"distinct", "alias_of"} == {f, "whose", "text", "kept"}
	is_array(object.get(side, "alias_of", []))
	is_array(side[f])
	is_array(side.whose)
	is_string(side.text)
	is_object(side.kept)
}

_basic_form(side) := f if {
	is_object(side)
	side.member == true
	some f in _tally_forms
	object.keys(side) == {f, "whose", "text", "member"}
	is_array(side[f])
	is_array(side.whose)
	is_string(side.text)
}

_basic_form(side) := "elapsed" if {
	is_object(side)
	object.keys(side) == {"unit", "elapsed_from", "elapsed_to", "text"}
	side.unit in object.keys(_elapsed_seconds)
	is_array(side.elapsed_from)
	is_array(side.elapsed_to)
	is_string(side.text)
}

_side_form(side) := _basic_form(side)

_side_form(side) := "add" if {
	is_object(side)
	object.keys(side) - {"text"} == {"add"}
	is_string(object.get(side, "text", ""))
	is_array(side.add)
	count(side.add) > 0
	every operand in side.add {
		_operand(operand)
	}
}

_side_form(side) := "join" if {
	is_object(side)
	object.keys(side) - {"text"} == {"join"}
	is_string(object.get(side, "text", ""))
	is_array(side.join)
	count(side.join) > 0
	every piece in side.join {
		_join_piece(piece)
	}
}

default _derived_sides(_) := []

_derived_sides(check) := [check[f] | some f in _compare_side_list; f in object.keys(check); _derived(check[f])] if check.op == "compare"

_basic_paths(side) := [side] if _basic_form(side) == "path"

_basic_paths(side) := [] if _basic_form(side) == "literal"

_basic_paths(side) := [side.elapsed_from, side.elapsed_to] if _basic_form(side) == "elapsed"

_basic_paths(side) := [side[f]] if {
	f := _basic_form(side)
	f in _tally_forms
}

_side_paths(side) := _basic_paths(side) if _basic_form(side)

_side_paths(side) := [p | some operand in side.add; some p in _basic_paths(operand)] if _side_form(side) == "add"

_side_paths(side) := [p | some piece in side.join; some p in _basic_paths(piece)] if _side_form(side) == "join"

_side_paths(side) := [] if not _side_form(side)
