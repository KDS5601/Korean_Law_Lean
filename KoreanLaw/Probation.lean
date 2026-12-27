import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보호관찰 등에 관한 법률 -/

namespace KoreanLaw.Probation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제5조제1항. 설치 선언. -/
def «설치».«심사위원회» : Institution .probation :=
  ⟨"심사위원회", "제5조제1항", .required, "보호관찰에 관한 사항을 심사ㆍ결정하기 위하여 법무부장관 소속으로 보호관찰 심사위원회(이하 “심사위원회”라 한다)를 둔다."⟩

/-- 제71조. 설치 선언. -/
def «설치».«한국법무보호복지공단» : Institution .probation :=
  ⟨"한국법무보호복지공단", "제71조", .required, "갱생보호사업을 효율적으로 추진하기 위하여 한국법무보호복지공단(이하 “공단”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 심사위원회 위원장 포함 정원과 제4항의 상임위원 상한. -/
abbrev committee (members standingMembers : Nat) : Prop :=
  5 ≤ members ∧ members ≤ 9 ∧ standingMembers ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 구성 중 ‘5명 이상 9명 이하’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제7조제4항. 구성 중 ‘3명 이내’. -/
abbrev bound7p4 (people : Nat) : Prop :=
  people ≤ 3

/-- 제9조. 위원의 해임 및 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 의결 및 결정 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes12p1 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제20조제1항. 판결의 통지 등 중 ‘3일 이내’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≤ 3

/-- 제30조제4호. 보호관찰의 기간 중 ‘6개월 이상’. -/
abbrev bound30i4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제30조제4호. 보호관찰의 기간 중 ‘2년 이하’. -/
abbrev bound30i4n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제2항제4호. 보호관찰 대상자의 준수사항 중 ‘1개월 이상’. -/
abbrev bound32p2i4 (months : Nat) : Prop :=
  months ≥ 1

/-- 제39조제1항. 구인 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조. 구인 기간 중 ‘48시간 이내’. -/
abbrev bound41 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제42조제2항. 유치 중 ‘48시간 이내’. -/
abbrev bound42p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제42조제3항. 유치 중 ‘24시간 이내’. -/
abbrev bound42p3 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제42조제4항. 유치 중 ‘48시간 이내’. -/
abbrev bound42p4 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제44조. 유치의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제46조의2제1항. 보호장구의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제2항. 보호처분의 변경 중 ‘19세 이상’. -/
abbrev bound49p2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제51조제1항. 보호관찰의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제55조의3제1항. 보호관찰 종료사실 등의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제60조제1항. 판결의 통지 등 중 ‘3일 이내’. -/
abbrev bound60p1 (days : Nat) : Prop :=
  days ≤ 3

/-- 제62조제2항제2호. 사회봉사ㆍ수강명령 대상자의 준수사항 중 ‘1개월 이상’. -/
abbrev bound62p2i2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제63조제1항. 사회봉사ㆍ수강의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제70조. 갱생보호사업의 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제70조. 갱생보호사업의 허가 취소 등 중 ‘6개월 이내’. -/
abbrev bound70 (months : Nat) : Prop :=
  months ≤ 6

/-- 제70조제4호. 갱생보호사업의 허가 취소 등 중 ‘6개월 이내’. -/
abbrev bound70i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제70조제4호. 갱생보호사업의 허가 취소 등 중 ‘1년 이상’. -/
abbrev bound70i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제74조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems74p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제76조제1항. 임원 및 그 임기 중 ‘15명 이내’. -/
abbrev bound76p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제78조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem78 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조제2항. 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제99조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem99 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제99조. 벌칙 중 ‘1년 이하’. -/
abbrev bound99 (years : Nat) : Prop :=
  years ≤ 1

/-- 제99조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount99 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제100조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare100 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제101조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount101p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Probation
