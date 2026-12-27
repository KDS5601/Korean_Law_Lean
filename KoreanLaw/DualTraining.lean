import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업현장 일학습병행 지원에 관한 법률 -/

namespace KoreanLaw.DualTraining

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«일학습병행» : LegalTerm .dualTraining :=
  ⟨"일학습병행", "제3조제1호", "“일학습병행”이란 사업주가 근로자를 고용하여 해당 근로자가 담당 직무를 수행하도록 하면서 다음 각 목의 교육훈련을 모두 제공하고, 해당 근로자는 교육훈련의 평가에 따라 자격을 인정받도록 하는 직업교육훈련을 말한다.\n가. 해당 기업의 생산시설ㆍ장비를 활용하여 사업장 내의 전문적인 기술ㆍ지식이 있는 사람 등이 해당 근로자의 직무수행에 필요한 지식, 기술 및 소양 등을 전수하는 교육훈련(이하 “도제식 현장 교육훈련”이라 한다)\n나. 해당 기업의 근로장소 또는 생산시설과 분리된 직업능력개발시설이나 교육훈련기관에서 실시되는 교육훈련(이하 “사업장 외 교육훈련”이라 한다)"⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«학습기업» : LegalTerm .dualTraining :=
  ⟨"학습기업", "제3조제2호", "“학습기업”이란 제15조제1항에 따른 일학습병행과정에 따라 일학습병행을 실시하는 기업으로 제13조에 따라 지정받은 기업을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«학습근로자» : LegalTerm .dualTraining :=
  ⟨"학습근로자", "제3조제3호", "“학습근로자”란 「근로기준법」 제2조제1항제1호의 근로자로서 학습기업의 사업주에게 일학습병행을 제공받는 사람을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«학습근로계약» : LegalTerm .dualTraining :=
  ⟨"학습근로계약", "제3조제4호", "“학습근로계약”이란 학습근로자는 근로를 제공하면서 제15조제1항에 따른 일학습병행 과정에 따라 교육훈련을 받고, 학습기업의 사업주는 학습근로자에게 임금을 지급하면서 일학습병행과정을 개설하여 교육훈련을 제공하는 것을 목적으로 학습근로자와 학습기업의 사업주가 체결한 계약을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«기업현장교사» : LegalTerm .dualTraining :=
  ⟨"기업현장교사", "제3조제5호", "“기업현장교사”란 「국민 평생 직업능력 개발법」 제33조에 따른 직업능력개발훈련교사 또는 해당 분야에 전문지식 및 기술을 갖춘 사람으로서 학습기업의 사업주로부터 해당 학습기업의 학습근로자에게 직무수행에 필요한 지식, 기술 및 소양 등을 전수하도록 제19조에 따라 지정받은 사람을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«일학습병행자격» : LegalTerm .dualTraining :=
  ⟨"일학습병행자격", "제3조제6호", "“일학습병행자격”이란 일학습병행에 따라 인정받은 기술, 기능 및 서비스 분야 등의 자격을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조제1항. 학위 취득에 필요한 과정 외의 학습근로계약 기간과 근로조건 기재. -/
abbrev trainingContract (degreeCourse termsIncluded contracted : Prop) (months : Nat) : Prop :=
  ¬degreeCourse → contracted ∧ termsIncluded ∧ months ≤ 24

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 일학습병행 추진계획의 수립 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제2항. 일학습병행 추진계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제3항. 일학습병행 추진계획의 수립 중 ‘3년마다’. -/
abbrev cycle6p3 (years : Nat) : Prop :=
  years = 3

/-- 제9조제3항. 학습기업과 구직자의 연계체계 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 일학습병행 직종 및 교육훈련기준 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제13조제2항. 학습기업의 지정 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제14조제1항. 학습기업의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 일학습병행과정 개발 및 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조. 사업장 외 교육훈련의 장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제1항. 일학습병행 공동훈련센터의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 학습근로계약의 체결 중 ‘2년 이내’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조제2항. 학습근로계약의 체결 중 각 호의 결합(모두). -/
abbrev allItems21p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제33조. 일학습병행자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제4항. 지원 중 ‘5배 이하’. -/
abbrev bound34p4 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제37조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare41 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제42조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제2항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DualTraining
