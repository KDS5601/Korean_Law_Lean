import KoreanLaw.Source.Types

-- 국가법령정보센터 시행본에서 scripts/import_laws.py로 생성한 자료입니다.
namespace KoreanLaw.Source.Michuhol

private def part0 : Array Article := #[
  ⟨⟨0, 0⟩, false, "", "본문", #[
    ⟨.body, "인천광역시 “남구(南區)”를 “미추홀구(彌鄒忽區)”로 한다."⟩]⟩
]

def edition : Edition where
  code := .michuhol
  seq := 202767
  effective := "20180701"
  description := "[시행 2018. 7. 1.] [법률 제15499호, 2018. 3. 20., 제정]"
  preamble := ""
  articles := part0
  addenda := #[
    "부 칙 <법률 제15499호, 2018. 3. 20.>\n제1조(시행일) 이 법은 2018년 7월 1일부터 시행한다.\n제2조(다른 법령과의 관계) 이 법 시행 당시 다른 법령에서 이 법에 따라 명칭이 변경되는 인천광역시 “남구”를 인용한 경우에는 이 법에 따른 “미추홀구”를 인용한 것으로 본다."
  ]

end KoreanLaw.Source.Michuhol
