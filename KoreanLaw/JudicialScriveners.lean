import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 법무사법 -/

namespace KoreanLaw.JudicialScriveners

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제5조의3제1항. 설치 선언. -/
def «설치».«법무사자격 심의위원회» : Institution .judicialScriveners :=
  ⟨"법무사자격 심의위원회", "제5조의3제1항", .optional, "법무사자격의 취득과 관련한 다음 각 호의 사항을 심의하기 위하여 법원행정처에 법무사자격 심의위원회를 둘 수 있다.\n1. 법무사시험의 과목과 문제 등 시험에 관한 사항\n2. 시험 선발인원의 결정에 관한 사항\n3. 시험의 일부 면제 대상자에 관한 사항\n4. 그 밖에 법무사자격의 취득과 관련한 중요 사항"⟩

/-- 제49조제1항. 설치 선언. -/
def «설치».«법무사 징계위원회» : Institution .judicialScriveners :=
  ⟨"법무사 징계위원회", "제49조제1항", .required, "법무사에 대한 징계의결을 하기 위하여 지방법원에 법무사 징계위원회를 둔다."⟩

/-- 제60조제1항. 설치 선언. -/
def «설치».«분쟁조정위원회» : Institution .judicialScriveners :=
  ⟨"분쟁조정위원회", "제60조제1항", .required, "위임인과 법무사 사이 또는 법무사와 법무사 사이의 직무상 분쟁을 조정하거나 그 고충을 처리하기 위하여 지방법무사회에 분쟁조정위원회를 둔다."⟩

/-- 제62조제1항. 설치 선언. -/
def «설치».«대한법무사협회» : Institution .judicialScriveners :=
  ⟨"대한법무사협회", "제62조제1항", .required, "지방법무사회는 법무사의 품위 유지와 업무의 향상을 도모하고 지방법무사회와 그 회원의 지도 및 연락에 관한 사무와 법무사의 등록에 관한 사무를 하기 위하여 연합하여 대한법무사협회를 설립하여야 한다."⟩

/-- 제66조제1항. 설치 선언. -/
def «설치».«등록심사위원회» : Institution .judicialScriveners :=
  ⟨"등록심사위원회", "제66조제1항", .required, "제9조에 따른 등록거부와 제10조제3호 및 제11조에 따른 등록취소에 관한 사항을 심사하기 위하여 대한법무사협회에 등록심사위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제2항. 제1항제1호부터 제3호의 서류 중 다른 법률의 제한을 받는 서류에 대한 작성 금지. -/
abbrev drafting (listedDocument restrictedByOtherLaw drafted : Prop) : Prop :=
  listedDocument ∧ restrictedByOtherLaw → ¬drafted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의2제1항. 시험의 일부 면제 등 중 ‘10년 이상’. -/
abbrev bound5s2p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조의2제2항. 시험의 일부 면제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제2항제1호. 시험의 일부 면제 등 중 ‘5년 이상’. -/
abbrev bound5s2p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조의2제2항제2호. 시험의 일부 면제 등 중 ‘7년 이상’. -/
abbrev bound5s2p2i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조제1항. 등록 거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제3항. 등록 거부 중 ‘3개월 이내’. -/
abbrev bound9p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조. 필요적 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제4항. 사무소의 설치 등 중 ‘2명 이상’. -/
abbrev bound14p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제23조제2항. 사무원 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제1항. 구성원 등 중 ‘3명 이상’. -/
abbrev bound35p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제35조제1항. 구성원 등 중 ‘1명 이상’. -/
abbrev bound35p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제35조제1항. 구성원 등 중 ‘7년 이상’. -/
abbrev bound35p1n3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제35조제5항. 구성원 등 중 ‘3개월 이내’. -/
abbrev bound35p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제38조제1항. 설립등기 중 ‘2주 이내’. -/
abbrev bound38p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제42조제3항. 구성원의 가입과 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조. 설립인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1호. 설립인가의 취소 중 ‘3개월 이내’. -/
abbrev bound43i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제44조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조의6제1항. 구성원 등 중 ‘5명 이상’. -/
abbrev bound47s6p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제47조의6제1항. 구성원 등 중 ‘2명 이상’. -/
abbrev bound47s6p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제47조의6제1항. 구성원 등 중 ‘10년 이상’. -/
abbrev bound47s6p1n3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제47조의6제5항. 구성원 등 중 ‘3개월 이내’. -/
abbrev bound47s6p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제47조의6제6항. 구성원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s6p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조의6제6항. 구성원 등 중 ‘3명 이상’. -/
abbrev bound47s6p6 (people : Nat) : Prop :=
  people ≥ 3

/-- 제47조의6제7항. 구성원 등 중 ‘1명 이상’. -/
abbrev bound47s6p7 (people : Nat) : Prop :=
  people ≥ 1

/-- 제47조의7제1항. 자본총액 등 중 ‘1억원 이상’(원 단위). -/
abbrev amount47s7p1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제47조의7제4항. 자본총액 등 중 ‘6개월 이내’. -/
abbrev bound47s7p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조의12. 인가취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s12 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제47조의12제1호. 인가취소 중 ‘3개월 이내’. -/
abbrev bound47s12i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제47조의12제2호. 인가취소 중 ‘3개월 이내’. -/
abbrev bound47s12i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제47조의13제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s13p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제47조의13제1항제2호. 해산 중 ‘4분의 3 이상’. -/
abbrev ratio47s13p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제48조제1항. 징계처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조제1항제4호. 징계처분 중 ‘6개월 이상’. -/
abbrev bound48p1i4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제48조제2항제2호. 징계처분 중 ‘2년 이하’. -/
abbrev bound48p2i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제48조제4항. 징계처분 중 ‘3개월 이상’. -/
abbrev bound48p4 (months : Nat) : Prop :=
  months ≥ 3

/-- 제51조의2제1항. 업무정지 기간 및 갱신 중 ‘1개월 이내’. -/
abbrev bound51s2p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제55조. 지방법무사회의 보고 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 총회 중 ‘매년’의 주기. -/
abbrev annual56p1 (years : Nat) : Prop :=
  years = 1

/-- 제70조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem70s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조제1항. 등록증 대여 등 중 ‘5년 이하’. -/
abbrev bound72p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제72조제1항. 등록증 대여 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount72p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제73조제1항. 업무 범위의 위반 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제73조제1항. 업무 범위의 위반 등 중 ‘3년 이하’. -/
abbrev bound73p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제73조제1항. 업무 범위의 위반 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount73p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제74조제1항. 법무사가 아닌 자의 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제74조제1항. 법무사가 아닌 자의 행위 중 ‘3년 이하’. -/
abbrev bound74p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제74조제1항. 법무사가 아닌 자의 행위 중 ‘500만원 이하’(원 단위). -/
abbrev amount74p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제74조제2항. 법무사가 아닌 자의 행위 중 ‘5년 이하’. -/
abbrev bound74p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제75조. 위임에 따를 의무 등 위반 중 ‘50만원 이하’(원 단위). -/
abbrev amount75 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.JudicialScriveners
