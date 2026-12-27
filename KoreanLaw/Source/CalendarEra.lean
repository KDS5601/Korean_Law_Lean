import KoreanLaw.Source.Types

-- 국가법령정보센터 시행본에서 scripts/import_laws.py로 생성한 자료입니다.
namespace KoreanLaw.Source.CalendarEra

private def part0 : Array Article := #[
  ⟨⟨0, 0⟩, false, "", "본문", #[
    ⟨.body, "대한민국의 공용(公用) 연호(年號)는 서력기원(西曆紀元)으로 한다. <개정 2014. 1. 7.>"⟩]⟩
]

def edition : Edition where
  code := .calendarEra
  seq := 149585
  effective := "20140107"
  description := "[시행 2014. 1. 7.] [법률 제12209호, 2014. 1. 7., 일부개정]"
  preamble := ""
  articles := part0
  addenda := #[
    "부 칙 <법률 제775호, 1961. 12. 2.>\n①본법은 단기 4295년 1월 1일부터 시행한다.\n②법률 제4호 연호에관한법률은 이를 폐지한다.\n③본법 시행당시의 공문서중 단기로 표시된 연대는 당해 단기연대에서 2333년을 감하여 이를 서력연대로 간주한다.\n④연대 정정에 있어서는 공문서정정에 관한 타 법령의 규정에 불구하고 당해 공문서의 서식에 적합하도록 연대 정정인을 사용하여 정정할 수 있다.",
    "부 칙 <법률 제12209호, 2014. 1. 7.>\n이 법은 공포한 날부터 시행한다."
  ]

end KoreanLaw.Source.CalendarEra
