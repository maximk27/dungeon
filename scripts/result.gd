class_name Result

var ok: bool
var reason: String # non empty if not ok

static func success() -> Result:
	var r := Result.new()
	r.ok = true
	return r

static func fail(p_reason: String) -> Result:
	var r := Result.new()
	r.ok = false
	r.reason = p_reason
	return r
