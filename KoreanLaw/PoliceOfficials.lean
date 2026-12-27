import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경찰공무원법 -/

namespace KoreanLaw.PoliceOfficials

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«임용» : LegalTerm .policeOfficials :=
  ⟨"임용", "제2조제1호", "“임용”이란 신규채용ㆍ승진ㆍ전보ㆍ파견ㆍ휴직ㆍ직위해제ㆍ정직ㆍ강등ㆍ복직ㆍ면직ㆍ해임 및 파면을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전보» : LegalTerm .policeOfficials :=
  ⟨"전보", "제2조제2호", "“전보”란 경찰공무원의 동일 직위 및 자격 내에서의 근무기관이나 부서를 달리하는 임용을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«복직» : LegalTerm .policeOfficials :=
  ⟨"복직", "제2조제3호", "“복직”이란 휴직ㆍ직위해제 또는 정직(강등에 따른 정직을 포함한다) 중에 있는 경찰공무원을 직위에 복귀시키는 것을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«경찰공무원인사위원회» : Institution .policeOfficials :=
  ⟨"경찰공무원인사위원회", "제5조제1항", .required, "경찰공무원의 인사(人事)에 관한 중요 사항에 대하여 경찰청장 또는 해양경찰청장의 자문에 응하게 하기 위하여 경찰청과 해양경찰청에 경찰공무원인사위원회(이하 “인사위원회”라 한다)를 둔다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«중앙승진심사위원회» : Institution .policeOfficials :=
  ⟨"중앙승진심사위원회", "제17조제1항", .required, "제15조제2항에 따른 승진심사를 위하여 경찰청과 해양경찰청에 중앙승진심사위원회를 두고, 경찰청ㆍ해양경찰청ㆍ시ㆍ도경찰청과 대통령령으로 정하는 경찰기관ㆍ지방해양경찰관서에 보통승진심사위원회를 둔다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«보통승진심사위원회» : Institution .policeOfficials :=
  ⟨"보통승진심사위원회", "제17조제1항", .required, "제15조제2항에 따른 승진심사를 위하여 경찰청과 해양경찰청에 중앙승진심사위원회를 두고, 경찰청ㆍ해양경찰청ㆍ시ㆍ도경찰청과 대통령령으로 정하는 경찰기관ㆍ지방해양경찰관서에 보통승진심사위원회를 둔다."⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«고충심사위원회» : Institution .policeOfficials :=
  ⟨"고충심사위원회", "제31조제1항", .required, "경찰공무원의 인사상담 및 고충을 심사하기 위하여 경찰청, 해양경찰청, 시ㆍ도자치경찰위원회, 시ㆍ도경찰청, 대통령령으로 정하는 경찰기관 및 지방해양경찰관서에 경찰공무원 고충심사위원회를 둔다."⟩

/-- 제32조제2항. 설치 선언. -/
def «설치».«징계위원회» : Institution .policeOfficials :=
  ⟨"징계위원회", "제32조제2항", .required, "총경 이하의 경찰공무원에 대한 징계의결을 하기 위하여 대통령령으로 정하는 경찰기관 및 해양경찰관서에 경찰공무원 징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제1항. 경정 이하 신규채용의 시보 원칙. 제외기간을 뺀 시보기간과 만료 다음 날의 정규 임용. -/
abbrev probation (countedMonths : Nat) (appointedNextDay : Prop) : Prop :=
  countedMonths = 12 ∧ appointedNextDay

/-- 제13조제2항. 시보 기간에 산입하지 않는 날. -/
abbrev excluded (leave relieved suspended payCut : Prop) : Prop :=
  leave ∨ relieved ∨ suspended ∨ payCut

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 임용자격 및 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제8조제2항제7호. 임용자격 및 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount8p2i7 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제8조제2항제8호. 임용자격 및 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount8p2i8 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제10조제2항. 신규채용 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제3항. 신규채용 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제12조제4항. 채용후보자 명부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제4항. 시보임용 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항제1호. 근속승진 중 ‘4년 이상’. -/
abbrev bound16p1i1 (years : Nat) : Prop :=
  years ≥ 4

/-- 제16조제1항제2호. 근속승진 중 ‘5년 이상’. -/
abbrev bound16p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제16조제1항제4호. 근속승진 중 ‘8년 이상’. -/
abbrev bound16p1i4 (years : Nat) : Prop :=
  years ≥ 8

/-- 제19조제1항. 특별유공자 등의 특별승진 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 정치 관여 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제1항. 직권면직 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 공상경찰공무원 등의 휴직기간 중 ‘5년 이내’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조제1항. 벌칙 중 ‘3년 이상’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제37조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound37p1n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제37조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound37p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제37조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound37p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound37p3n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound37p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound37p4n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조제4항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount37p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제37조제4항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount37p4n2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.PoliceOfficials
