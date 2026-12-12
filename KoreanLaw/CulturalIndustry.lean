import KoreanLaw.Core

/-! 문화산업진흥 기본법 -/

namespace KoreanLaw.CulturalIndustry

/-- 제3조제1항. 국가와 지방자치단체의 책임. -/
abbrev culturalPolicy (state localGov adopted implemented : Prop) : Prop :=
  (state ∨ localGov) → adopted ∧ implemented

/-- 제4조제1항. 문화산업의 중ㆍ장기 기본계획 수립 등. -/
abbrev coordination (cultureMinister overseesIndustryPolicy : Prop) : Prop :=
  cultureMinister → overseesIndustryPolicy

/-- 제5조. 연차 보고 중 주기 ‘매년’. -/
def intervalYears5 : Nat := 1

/-- 제11조의2제1항. 독립제작사의 폐업 및 직권말소 중 수치 기준 ‘14일 이내’. -/
abbrev bound11s2p1 (days : Nat) : Prop := days ≤ 14

/-- 제11조의3제1항. 영업의 승계 중 수치 기준 ‘30일 이내’. -/
abbrev bound11s3p1 (days : Nat) : Prop := days ≤ 30

/-- 제11조의3제4항. 영업의 승계 중 수치 기준 ‘1년 이내’. -/
abbrev bound11s3p4 (years : Nat) : Prop := years ≤ 1

/-- 제14조제2항. 유통전문회사의 설립ㆍ지원 중 수치 기준 ‘10일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop := days ≤ 10

/-- 제15조의3제1항. 우수문화프로젝트 등의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev items15s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev items16p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4제1항. 평가기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev items16s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 기술 및 문화콘텐츠 개발의 촉진 중 각 호의 결합(어느 하나). -/
abbrev items17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의3제4항. 기업부설창작연구소 등 중 각 호의 결합(어느 하나). -/
abbrev items17s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의2제5항. 문화산업진흥지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev items28s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제1항. 업무의 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev items51p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제2항. 업무의 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev items51p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 등록 등 중 수치 기준 ‘3개월 이내’. -/
abbrev bound52p1 (months : Nat) : Prop := months ≤ 3

/-- 제53조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev items53p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제2항. 해산 중 수치 기준 ‘30일 이내’. -/
abbrev bound53p2 (days : Nat) : Prop := days ≤ 30

/-- 제55조제1항. 감독ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev items55p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조. 등록취소 중 각 호의 결합(어느 하나). -/
abbrev items56 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조의2제1항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev items58s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조의2제1항. 영업정지 등 중 수치 기준 ‘6개월 이내’. -/
abbrev bound58s2p1 (months : Nat) : Prop := months ≤ 6

/-- 제59조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items59p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조제1항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound59p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제59조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items59p2 (item1 item1s2 item1s3 item1s4 item1s5 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제59조제2항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound59p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

end KoreanLaw.CulturalIndustry
