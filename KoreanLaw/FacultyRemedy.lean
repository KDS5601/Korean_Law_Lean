import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대학교원 기간임용제 탈락자 구제를 위한 특별법 -/

namespace KoreanLaw.FacultyRemedy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대학교원 기간임용제» : LegalTerm .facultyRemedy :=
  ⟨"대학교원 기간임용제", "제2조제1호", "“대학교원 기간임용제”라 함은 대학교원에 대하여 기간을 정하여 임면하는 제도로, 법률 제2774호 「교육공무원법」, 법률 제2775호 「사립학교법」에 의하여 1975년 7월 23일 이후 도입된 제도를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재임용 탈락» : LegalTerm .facultyRemedy :=
  ⟨"재임용 탈락", "제2조제2호", "“재임용 탈락”이라 함은 대학교원 기간임용제에 따라 임용된 교원 중 법률 제7352호 「사립학교법」 및 법률 제7353호 「교육공무원법」의 시행일 전일까지 임용권자 또는 임면권자로부터 임용기간 만료(해임, 파면 또는 면직된 후 이를 다투는 소송과정에서 임용기간이 만료되어 소의 이익이 없다는 판결을 받은 경우 및 해임, 파면 또는 면직된 후 이를 다투는 소송에서 승소판결을 받았으나 임용기간 만료라는 사유로 재임용 되지 아니한 경우를 포함한다), 재임용 심사기준 미달 등의 사유로 재임용 되지 아니한 경우를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재임용 재심사» : LegalTerm .facultyRemedy :=
  ⟨"재임용 재심사", "제2조제3호", "“재임용 재심사”라 함은 재임용 탈락 교원 중 제3조의 규정에 의한 교원소청심사특별위원회가 제7조의 규정에 의한 심사기준에 따라 재임용 탈락이 부당하였는지 여부를 심사하는 것을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«교원소청심사특별위원회» : Institution .facultyRemedy :=
  ⟨"교원소청심사특별위원회", "제3조제1항", .required, "재임용 탈락 교원에 대한 재임용 재심사 및 소송업무를 수행하기 위하여 「교원지위 향상을 위한 특별법」에 의하여 설치된 교원소청심사위원회에 교원소청심사특별위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제3항. 교원소청심사위원회위원장의 겸임과 위원 구성. -/
abbrev panel (appealsChairPresides : Prop) (members chairs standing : Nat) : Prop :=
  chairs = 1 ∧ 5 ≤ members ∧ members ≤ 9 ∧ appealsChairPresides ∧ standing = 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 교원소청심사특별위원회의 설치 등 중 ‘5인 이상 9인 이내’. -/
abbrev bound3p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제3조제4항. 교원소청심사특별위원회의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제4항제1호. 교원소청심사특별위원회의 설치 등 중 ‘5년 이상’. -/
abbrev bound3p4i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제3조제4항제2호. 교원소청심사특별위원회의 설치 등 중 ‘10년 이상’. -/
abbrev bound3p4i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조제1항. 재임용 재심사의 결정 중 ‘180일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 180

end KoreanLaw.FacultyRemedy
