import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보호소년 등의 처우에 관한 법률 -/

namespace KoreanLaw.JuvenileTreatment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조의2제1호. 정의 선언. -/
def «정의».«보호소년» : LegalTerm .juvenileTreatment :=
  ⟨"보호소년", "제1조의2제1호", "“보호소년”이란 「소년법」 제32조제1항제7호부터 제10호까지의 규정에 따라 가정법원소년부 또는 지방법원소년부(이하 “법원소년부”라 한다)로부터 위탁되거나 송치된 소년을 말한다."⟩

/-- 제1조의2제2호. 정의 선언. -/
def «정의».«위탁소년» : LegalTerm .juvenileTreatment :=
  ⟨"위탁소년", "제1조의2제2호", "“위탁소년”이란 「소년법」 제18조제1항제3호에 따라 법원소년부로부터 위탁된 소년을 말한다."⟩

/-- 제1조의2제3호. 정의 선언. -/
def «정의».«유치소년» : LegalTerm .juvenileTreatment :=
  ⟨"유치소년", "제1조의2제3호", "“유치소년”이란 「보호관찰 등에 관한 법률」 제42조제1항에 따라 유치(留置)된 소년을 말한다."⟩

/-- 제1조의2제4호. 정의 선언. -/
def «정의».«보호소년등» : LegalTerm .juvenileTreatment :=
  ⟨"보호소년등", "제1조의2제4호", "“보호소년등”이란 보호소년, 위탁소년 또는 유치소년을 말한다."⟩

/-- 제15조의2제1항. 설치 선언. -/
def «설치».«보호소년등처우ㆍ징계위원회» : Institution .juvenileTreatment :=
  ⟨"보호소년등처우ㆍ징계위원회", "제15조의2제1항", .required, "보호소년등의 처우에 관하여 원장의 자문에 응하게 하거나 징계대상자에 대한 징계를 심의ㆍ의결하기 위하여 소년원 및 소년분류심사원에 보호소년등처우ㆍ징계위원회를 둔다."⟩

/-- 제51조제1항. 설치 선언. -/
def «설치».«소년보호협회» : Institution .juvenileTreatment :=
  ⟨"소년보호협회", "제51조제1항", .optional, "보호소년등을 선도하기 위하여 법무부장관 감독하에 소년 선도에 관하여 학식과 경험이 풍부한 인사로 구성되는 소년보호협회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제45조제2항. 퇴원이 허가된 보호소년을 보호자 외의 적당한 자에게 인도할 수 있는 사유. -/
abbrev alternateHandover (guardian collectedWithinTenDays : Prop) : Prop :=
  ¬guardian ∨ ¬collectedWithinTenDays

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 소년원 등의 규모 등 중 ‘150명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 150

/-- 제9조제1항. 보호처분의 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제5항. 보호처분의 변경 등 중 ‘19세 이상’. -/
abbrev bound9p5 (age : Nat) : Prop :=
  age ≥ 19

/-- 제14조의2제2항. 보호장비의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제3항. 보호장비의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제3항. 징계 중 ‘14세 미만’. -/
abbrev bound15p3 (age : Nat) : Prop :=
  age < 14

/-- 제15조제4항. 징계 중 ‘1회 이상’. -/
abbrev bound15p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조의2제2항. 보호소년등처우ㆍ징계위원회 중 ‘5명 이상 11명 이하’. -/
abbrev bound15s2p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 11

/-- 제15조의2제2항. 보호소년등처우ㆍ징계위원회 중 ‘1명 이상’. -/
abbrev bound15s2p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제15조의2제3항. 보호소년등처우ㆍ징계위원회 중 ‘1명 이상’. -/
abbrev bound15s2p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조. 외출 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제3항. 금품의 보관 및 반환 중 ‘1년 이내’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제2항. 보호소년의 인도 중 ‘10일 이내’. -/
abbrev bound45p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제45조의2제2항. 사회정착지원 중 ‘6개월 이내’. -/
abbrev bound45s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제45조의2제2항. 사회정착지원 중 ‘6개월 이내’. -/
abbrev bound45s2p2n2 (months : Nat) : Prop :=
  months ≤ 6

end KoreanLaw.JuvenileTreatment
