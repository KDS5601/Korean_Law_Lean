import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재난안전통신망법 -/

namespace KoreanLaw.DisasterCommunications

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«재난안전통신» : LegalTerm .disasterCommunications :=
  ⟨"재난안전통신", "제2조제1항제1호", "“재난안전통신”이란 「재난 및 안전관리 기본법」(이하 “기본법”이라 한다) 제3조제3호에 따른 재난관리 및 같은 조 제4호에 따른 안전관리(이하 “재난안전관리”라 한다)에 사용하기 위하여 유선ㆍ무선ㆍ광선이나 그 밖의 전자적 방식으로 모든 종류의 부호ㆍ문언(文言)ㆍ음향 또는 영상을 송신하거나 수신하는 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«재난안전통신설비» : LegalTerm .disasterCommunications :=
  ⟨"재난안전통신설비", "제2조제1항제2호", "“재난안전통신설비”란 재난안전통신을 하기 위한 기계ㆍ기구ㆍ선로(線路)와 그 밖에 재난안전통신에 관련된 설비를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«재난안전 관련기관» : LegalTerm .disasterCommunications :=
  ⟨"재난안전 관련기관", "제2조제1항제3호", "“재난안전 관련기관”이란 기본법 제3조제5호에 따른 재난관리책임기관, 같은 조 제7호에 따른 긴급구조기관 및 같은 조 제8호에 따른 긴급구조지원기관을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«재난안전통신망» : LegalTerm .disasterCommunications :=
  ⟨"재난안전통신망", "제2조제1항제4호", "“재난안전통신망”이란 기본법 제3조제11호에 따른 재난안전통신망을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 재난안전통신망의 구축 및 운영에 관한 기본계획. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 재난안전통신망의 구축 및 운영에 관한 기본계획 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 재난안전통신망의 구축 및 운영에 관한 기본계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제1항. 재난안전통신망의 구축 및 운영에 관한 시행계획 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 재난안전통신망의 구축 및 운영에 관한 시행계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제6조제1항. 재난안전 관련기관의 재난안전통신망 활용계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 재난안전 관련기관의 재난안전통신망 활용계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제3항. 재난안전통신망의 구축 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 기술정보의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제3항. 원상회복의 의무 및 손실보상 중 ‘3년 이내’. -/
abbrev bound26p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제4항. 원상회복의 의무 및 손실보상 중 ‘3개월 이내’. -/
abbrev bound26p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제27조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제27조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound27p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount27p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제27조제4항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount27p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제29조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.DisasterCommunications
