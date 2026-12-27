import KoreanLaw.Source.Types

-- 국가법령정보센터 시행본에서 scripts/import_laws.py로 생성한 자료입니다.
namespace KoreanLaw.Source.NationalDays

private def part0 : Array Article := #[
  ⟨⟨1, 0⟩, false, "", "제1조(국경일의 지정)", #[
    ⟨.body, "국가의 경사로운 날을 기념하기 위하여 국경일(國慶日)을 정한다."⟩,
    ⟨.note, "[전문개정 2014. 12. 30.]"⟩]⟩,
  ⟨⟨2, 0⟩, false, "", "제2조(국경일의 종류)", #[
    ⟨.body, "국경일은 다음 각 호와 같다."⟩,
    ⟨.item ⟨1, 0⟩, "1. 3·1절: 3월 1일"⟩,
    ⟨.item ⟨2, 0⟩, "2. 제헌절: 7월 17일"⟩,
    ⟨.item ⟨3, 0⟩, "3. 광복절: 8월 15일"⟩,
    ⟨.item ⟨4, 0⟩, "4. 개천절: 10월 3일"⟩,
    ⟨.item ⟨5, 0⟩, "5. 한글날: 10월 9일"⟩,
    ⟨.note, "[전문개정 2014. 12. 30.]"⟩]⟩,
  ⟨⟨3, 0⟩, true, "", "제3조", #[
    ⟨.body, "삭제 <2014. 12. 30.>"⟩]⟩
]

def edition : Edition where
  code := .nationalDays
  seq := 165523
  effective := "20141230"
  description := "[시행 2014. 12. 30.] [법률 제12915호, 2014. 12. 30., 일부개정]"
  preamble := ""
  articles := part0
  addenda := #[
    "부 칙 <법률 제53호, 1949. 10. 1.>\n본법은 공포한 날로부터 시행한다.",
    "부 칙 <법률 제7771호, 2005. 12. 29.>\n이 법은 공포한 날부터 시행한다.",
    "부 칙 <법률 제12915호, 2014. 12. 30.>\n이 법은 공포한 날부터 시행한다."
  ]

end KoreanLaw.Source.NationalDays
