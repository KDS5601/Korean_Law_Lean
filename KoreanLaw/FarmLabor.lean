import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어업고용인력 지원 특별법 -/

namespace KoreanLaw.FarmLabor

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농어업» : LegalTerm .farmLabor :=
  ⟨"농어업", "제2조제1호", "“농어업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업 및 「수산업ㆍ어촌 발전 기본법」 제3조제1호에 따른 수산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농어업경영체» : LegalTerm .farmLabor :=
  ⟨"농어업경영체", "제2조제2호", "“농어업경영체”란 「농어업경영체 육성 및 지원에 관한 법률」 제2조제7호에 따른 농어업경영체를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농어업고용인력» : LegalTerm .farmLabor :=
  ⟨"농어업고용인력", "제2조제3호", "“농어업고용인력”이란 임금을 받고 농어업경영체에 근로를 제공하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외국인 계절근로자» : LegalTerm .farmLabor :=
  ⟨"외국인 계절근로자", "제2조제4호", "“외국인 계절근로자”란 「출입국관리법」 제19조의5에 따라 국내에 있는 농어업 분야 사업장에서 임금을 목적으로 근로를 제공하고 있거나 제공하려는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조의2제7항. 외국인 계절근로자 귀국 전 고용주의 금품관계 청산. -/
abbrev settlement (returning settledBeforeReturn : Prop) : Prop :=
  returning → settledBeforeReturn

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 농어업고용인력 지원 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제4항. 농어업고용인력 지원 기본계획의 수립ㆍ시행 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제6항. 농어업고용인력 지원 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p6 (years : Nat) : Prop :=
  years = 5

/-- 제5조제7항. 농어업고용인력 지원 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p7 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 농어업고용인력 실태조사 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제3항. 농어업고용인력 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제3항. 공공형 계절근로 운영기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제4항. 농어업고용인력지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제4항. 농어업고용인력지원센터의 지정 등 중 ‘6개월 이내’. -/
abbrev bound12p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제4항제2호. 농어업고용인력지원센터의 지정 등 중 ‘1년 이상’. -/
abbrev bound12p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조제2항. 농어업 일자리의 인식개선 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제3항. 통합정보시스템 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제4항. 농어업고용인력지원전문기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제4항. 농어업고용인력지원전문기관 중 ‘6개월 이내’. -/
abbrev bound21p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제4항제2호. 농어업고용인력지원전문기관 중 ‘1년 이상’. -/
abbrev bound21p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.FarmLabor
