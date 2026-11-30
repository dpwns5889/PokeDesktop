class_name VersionCheck
extends RefCounted
## 업데이트 알림의 버전 비교 (순수 함수, 기획서 6.2 v0.107)

const LATEST_URL := "https://api.github.com/repos/dpwns5889/PokeDesktop/releases/latest"


## tag("v0.107")가 current("0.106")보다 높은가. 점으로 나눈 각 자리를 정수로 비교한다(0.100 > 0.99)
static func is_newer(tag: String, current: String) -> bool:
	var a := tag.strip_edges().trim_prefix("v").split(".")
	var b := current.strip_edges().trim_prefix("v").split(".")
	for i in maxi(a.size(), b.size()):
		var x: int = a[i].to_int() if i < a.size() else 0
		var y: int = b[i].to_int() if i < b.size() else 0
		if x != y:
			return x > y
	return false
