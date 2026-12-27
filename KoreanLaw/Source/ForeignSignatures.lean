import KoreanLaw.Source.Types

-- 국가법령정보센터 시행본에서 scripts/import_laws.py로 생성한 자료입니다.
namespace KoreanLaw.Source.ForeignSignatures

private def part0 : Array Article := #[
  ⟨⟨0, 0⟩, false, "", "본문", #[
    ⟨.body, "법령의 규정에 따라 서명날인[기명날인(記名捺印)도 포함한다. 이하 같다]하여야 할 경우 또는 날인만 하여야 할 경우에 외국인은 서명만으로 이를 대신할 수 있다. 다만, 그 외국인이 서명날인 제도가 있는 국가에 속하는 경우에는 이 법을 적용하지 아니한다."⟩]⟩
]

def edition : Edition where
  code := .foreignSignatures
  seq := 105295
  effective := "20100520"
  description := "[시행 2010. 5. 20.] [법률 제10307호, 2010. 5. 20., 전부개정]"
  preamble := ""
  articles := part0
  addenda := #[
    "부 칙 <법률 제10307호, 2010. 5. 20.>\n이 법은 공포한 날부터 시행한다."
  ]

end KoreanLaw.Source.ForeignSignatures
