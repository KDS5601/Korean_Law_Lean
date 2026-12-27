import KoreanLaw.Source.Types

-- 국가법령정보센터 시행본에서 scripts/import_laws.py로 생성한 자료입니다.
namespace KoreanLaw.Source.SeoguName

private def part0 : Array Article := #[
  ⟨⟨0, 0⟩, false, "", "본문", #[
    ⟨.body, "인천광역시 “서구(西區)”를 “서해구(西海區)”로 한다."⟩]⟩
]

def edition : Edition where
  code := .seoguName
  seq := 286453
  effective := "20260701"
  description := "[시행 2026. 7. 1.] [법률 제21734호, 2026. 6. 2., 제정]"
  preamble := ""
  articles := part0
  addenda := #[
    "부 칙 <법률 제21734호, 2026. 6. 2.>\n제1조(시행일) 이 법은 2026년 7월 1일부터 시행한다. 다만, 부칙 제2조는 2028년 3월 1일부터 시행한다.\n제2조(다른 법률의 개정) 법률 제20605호 각급 법원의 설치와 관할구역에 관한 법률 일부를 다음과 같이 개정한다.\n별표 3의 인천지방법원 북부지원의 관할구역란 중 “서구”를 “서해구”로 한다.\n제3조(다른 법령과의 관계) 이 법 시행 당시 다른 법령에서 이 법에 따라 명칭이 변경되는 인천광역시 “서구”를 인용한 경우에는 이 법에 따른 “서해구”를 인용한 것으로 본다."
  ]

end KoreanLaw.Source.SeoguName
