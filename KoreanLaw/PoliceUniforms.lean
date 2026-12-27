import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경찰제복 및 경찰장비의 규제에 관한 법률 -/

namespace KoreanLaw.PoliceUniforms

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경찰제복» : LegalTerm .policeUniforms :=
  ⟨"경찰제복", "제2조제1호", "“경찰제복”이란 「경찰공무원법」 제20조 및 「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제118조에 따른 경찰공무원의 제복을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«경찰장비» : LegalTerm .policeUniforms :=
  ⟨"경찰장비", "제2조제2호", "“경찰장비”란 「경찰관직무집행법」 제10조에 따른 경찰의 직무수행을 위하여 필요한 장비 중 행정안전부령으로 정한 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유사경찰제복» : LegalTerm .policeUniforms :=
  ⟨"유사경찰제복", "제2조제3호", "“유사경찰제복” 및 “유사경찰장비”란 경찰제복 또는 경찰장비와 형태ㆍ색상 및 구조 등이 유사하여 외관상으로는 식별이 곤란한 물품을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유사경찰장비» : LegalTerm .policeUniforms :=
  ⟨"유사경찰장비", "제2조제3호", "“유사경찰제복” 및 “유사경찰장비”란 경찰제복 또는 경찰장비와 형태ㆍ색상 및 구조 등이 유사하여 외관상으로는 식별이 곤란한 물품을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조의2. 제11조 위탁업무 관련 법인·단체 임직원의 형법 벌칙 적용상 공무원 의제 범위. -/
abbrev deemedOfficial (entrustedStaff : Prop) (article : Nat) : Prop :=
  entrustedStaff ∧ 129 ≤ article ∧ article ≤ 132

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제5조제1항. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조제1항제2호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound5p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제5조제1항제3호. 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound5p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제3항. 경찰제복 등의 제조ㆍ판매 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount12p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제12조제2항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제2항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount12p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제13조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare13 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.PoliceUniforms
