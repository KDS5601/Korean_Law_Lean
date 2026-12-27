import KoreanLaw.Source.Types

-- 국가법령정보센터 시행본에서 scripts/import_laws.py로 생성한 자료입니다.
namespace KoreanLaw.Source.StandardTime

private def part0 : Array Article := #[
  ⟨⟨0, 0⟩, false, "", "본문", #[
    ⟨.body, "표준시(標準時)는 동경 135도의 자오선(子午線)을 표준자오선으로 하여 정한다. 다만, 대통령령으로 정하는 바에 따라 일광절약시간제(日光節約時間制)를 실시하기 위하여 연중 일정 기간의 시간을 조정할 수 있다."⟩]⟩
]

def edition : Edition where
  code := .standardTime
  seq := 113175
  effective := "20110519"
  description := "[시행 2011. 5. 19.] [법률 제10640호, 2011. 5. 19., 전부개정]"
  preamble := ""
  articles := part0
  addenda := #[
    "부 칙 <법률 제10640호, 2011. 5. 19.>\n이 법은 공포한 날부터 시행한다."
  ]

end KoreanLaw.Source.StandardTime
