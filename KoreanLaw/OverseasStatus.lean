import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재외동포의 출입국과 법적 지위에 관한 법률 -/

namespace KoreanLaw.OverseasStatus

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«재외동포» : LegalTerm .overseasStatus :=
  ⟨"재외동포", "제2조", "이 법에서 \"재외동포\"란 다음 각 호의 어느 하나에 해당하는 자를 말한다.\n1. 대한민국의 국민으로서 외국의 영주권(永住權)을 취득한 자 또는 영주할 목적으로 외국에 거주하고 있는 자(이하 \"재외국민\"이라 한다)\n2. 대한민국의 국적을 보유하였던 자(대한민국정부 수립 전에 국외로 이주한 동포를 포함한다) 또는 그 직계비속(直系卑屬)으로서 외국국적을 취득한 자 중 대통령령으로 정하는 자(이하 \"외국국적동포\"라 한다)"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 신고한 국내거소 이전 후 기한 내에 신거소 관할 기관에 신고할 의무. -/
abbrev moveReport (moved reportedToNewAuthority : Prop) (elapsedDays : Nat) : Prop :=
  moved → reportedToNewAuthority ∧ elapsedDays ≤ 14

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제2항. 재외동포체류자격의 부여 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항. 국내거소신고 중 ‘14일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제2항. 부동산거래 등 중 ‘1년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조. 외국환거래 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조. 건강보험 중 ‘90일 이상’. -/
abbrev bound14 (days : Nat) : Prop :=
  days ≥ 90

/-- 제17조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제17조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.OverseasStatus
