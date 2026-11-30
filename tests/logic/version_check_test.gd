extends GdUnitTestSuite
## VersionCheck 단위 테스트 (기획서 6.2 v0.107).


func test_is_newer() -> void:
	assert_bool(VersionCheck.is_newer("v0.107", "0.106")).is_true()
	assert_bool(VersionCheck.is_newer("v0.100", "0.99")).is_true()   # 소수로 읽으면 틀린다
	assert_bool(VersionCheck.is_newer("v1.0", "0.106")).is_true()
	assert_bool(VersionCheck.is_newer("v0.106", "0.106")).is_false()
	assert_bool(VersionCheck.is_newer("v0.99", "0.106")).is_false()
	assert_bool(VersionCheck.is_newer("", "0.106")).is_false()
