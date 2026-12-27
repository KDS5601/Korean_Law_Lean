import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 차산업 발전 및 차문화 진흥에 관한 법률 -/

namespace KoreanLaw.Tea

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«차» : LegalTerm .tea :=
  ⟨"차", "제2조제1호", "\"차\"란 차나무의 잎 등을 이용하여 제조한 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«차산업» : LegalTerm .tea :=
  ⟨"차산업", "제2조제2호", "\"차산업\"이란 차의 원료가 되는 식물을 재배하거나 차를 생산, 가공, 조리, 포장, 보관, 유통 또는 판매하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«차산업종사자» : LegalTerm .tea :=
  ⟨"차산업종사자", "제2조제3호", "\"차산업종사자\"란 차산업에 종사하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«차문화» : LegalTerm .tea :=
  ⟨"차문화", "제2조제4호", "\"차문화\"란 차나무의 재배와 찻잎의 채취, 가공, 평가, 저장, 판매, 이용, 다도 등 차와 관련하여 변화ㆍ발전되어 온 유형ㆍ무형의 생활양식을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제8조제4항. 교육훈련 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제4항. 교육훈련 중 ‘6개월 이내’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제8조제4항제4호. 교육훈련 중 ‘1년 이상’. -/
abbrev bound8p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제4항. 전문인력 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제4항. 전문인력 양성 중 ‘6개월 이내’. -/
abbrev bound9p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제4항제4호. 전문인력 양성 중 ‘1년 이상’. -/
abbrev bound9p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조의2제1항. 차의 날 중 ‘매년’의 주기. -/
abbrev annual19s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 자료제출 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Tea
