import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 스토킹방지 및 피해자보호 등에 관한 법률 -/

namespace KoreanLaw.StalkingPrevention

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«스토킹» : LegalTerm .stalkingPrevention :=
  ⟨"스토킹", "제2조제1호", "\"스토킹\"이란 「스토킹범죄의 처벌 등에 관한 법률」 제2조제1호에 따른 스토킹행위 및 같은 조 제2호에 따른 스토킹범죄를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«스토킹행위자» : LegalTerm .stalkingPrevention :=
  ⟨"스토킹행위자", "제2조제2호", "\"스토킹행위자\"란 스토킹을 한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .stalkingPrevention :=
  ⟨"피해자", "제2조제3호", "\"피해자\"란 스토킹으로 직접적인 피해를 입은 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 스토킹 실태조사 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제1항. 피해자 등에 대한 불이익조치의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제10조제1항. 종사자 등의 자격기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제2항. 경찰관서의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제16조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare17 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.StalkingPrevention
