import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 개의 식용 목적의 사육ㆍ도살 및 유통 등 종식에 관한 특별법 -/

namespace KoreanLaw.DogMeatPhaseout

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«개사육농장» : LegalTerm .dogMeatPhaseout :=
  ⟨"개사육농장", "제2조제1호", "“개사육농장”이란 식용으로 이용하기 위하여 개를 사육하는 농장을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농장주» : LegalTerm .dogMeatPhaseout :=
  ⟨"농장주", "제2조제2호", "“농장주”란 개사육농장을 경영하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«개식용 도축ㆍ유통상인» : LegalTerm .dogMeatPhaseout :=
  ⟨"개식용 도축ㆍ유통상인", "제2조제3호", "“개식용 도축ㆍ유통상인”이란 개를 식용으로 이용하기 위하여 도살ㆍ처리하거나, 식용을 목적으로 개 또는 개를 원료로 사용하여 만든 식품을 유통ㆍ판매하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«개식용 식품접객업자» : LegalTerm .dogMeatPhaseout :=
  ⟨"개식용 식품접객업자", "제2조제4호", "“개식용 식품접객업자”란 개를 원료로 사용하여 식품을 조리ㆍ가공하여 판매하는 「식품위생법」 제36조에 따른 일반음식점영업을 영위하는 자를 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«개식용종식위원회» : Institution .dogMeatPhaseout :=
  ⟨"개식용종식위원회", "제8조제1항", .required, "개의 식용 종식에 필요한 사항을 심의하기 위하여 농림축산식품부장관 소속으로 개식용종식위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 농장주·개식용 도축유통상인·식품접객업자의 시설 및 영업 사실 지자체 신고. -/
abbrev businessReport (farmer slaughterOrTrade foodService reported : Prop) (monthsFromPromulgation
    : Nat) : Prop :=
  farmer ∨ slaughterOrTrade ∨ foodService → reported ∧ monthsFromPromulgation ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 개식용종식위원회의 구성ㆍ운영 중 ‘25명 이하’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제9조. 개사육농장 등 신규 운영 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 신고 및 이행계획서 제출 등 중 ‘3개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제3항. 신고 및 이행계획서 제출 등 중 ‘6개월 이내’. -/
abbrev bound10p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제6항. 신고 및 이행계획서 제출 등 중 ‘1회 이상’. -/
abbrev bound10p6 (times : Nat) : Prop :=
  times ≥ 1

/-- 제14조제1항. 이행조치명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 이행조치명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제18조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.DogMeatPhaseout
