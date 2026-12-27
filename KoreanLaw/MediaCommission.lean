import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방송미디어통신위원회의 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.MediaCommission

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항. 설치 선언. -/
def «설치».«방송미디어통신위원회» : Institution .mediaCommission :=
  ⟨"방송미디어통신위원회", "제3조제1항", .required, "방송미디어에 관한 업무와 통신에 관한 규제 및 이용자 보호 등에 관한 업무를 수행하기 위하여 대통령 소속으로 방송미디어통신위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«방송미디어통신심의위원회» : Institution .mediaCommission :=
  ⟨"방송미디어통신심의위원회", "제18조제1항", .required, "방송 내용의 공공성 및 공정성을 보장하고 정보통신에서의 건전한 문화를 창달하며 정보통신의 올바른 이용환경 조성을 위하여 독립적으로 사무를 수행하는 방송미디어통신심의위원회(이하 \"심의위원회\"라 한다)를 둔다."⟩

/-- 제23조제5항. 설치 선언. -/
def «설치».«특별위원회» : Institution .mediaCommission :=
  ⟨"특별위원회", "제23조제5항", .optional, "심의위원회는 그 소관직무 중 일부를 분담하여 효율적으로 수행하기 위하여 소위원회를 두거나 특정한 분야에 대한 자문 등을 위하여 특별위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제6항. 방송미디어통신심의위원회 심의위원의 임기와 연임 한도. 사고 결원 시 전임자의 잔여기간. -/
abbrev reviewerTerm (replacement : Bool) (remaining months renewals : Nat) : Prop :=
  months = (if replacement then remaining else 36) ∧ renewals ≤ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 임명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조제1항제1호. 임명 등 중 ‘15년 이상’. -/
abbrev bound5p1i1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제5조제1항제3호. 임명 등 중 ‘15년 이상’. -/
abbrev bound5p1i3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제5조제1항제4호. 임명 등 중 ‘15년 이상’. -/
abbrev bound5p1i4 (years : Nat) : Prop :=
  years ≥ 15

/-- 제5조제1항제5호. 임명 등 중 ‘15년 이상’. -/
abbrev bound5p1i5 (years : Nat) : Prop :=
  years ≥ 15

/-- 제8조제1항. 신분보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제1항제2호. 결격사유 중 ‘3년 이내’. -/
abbrev bound10p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제13조제1항. 회의 중 ‘4명 이상’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 4

/-- 제13조제2항. 회의 중 ‘4명 이상’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≥ 4

/-- 제14조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제3항. 위원의 제척ㆍ기피ㆍ회피 중 ‘2명 이상’. -/
abbrev bound14p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조제1항. 연차 보고서 중 ‘3개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제20조제1항. 심의위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조제1항제3호. 심의위원의 결격사유 중 ‘3년 이내’. -/
abbrev bound20p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조제3항. 회의 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes23p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제23조제4항. 회의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제26조제1항. 제재조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제4항. 제재조치 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조. 심의위원회 규칙 중 ‘20일 이상’. -/
abbrev bound30 (days : Nat) : Prop :=
  days ≥ 20

/-- 제31조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.MediaCommission
