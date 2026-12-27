import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공무원 노동조합 관련 해직공무원등의 복직 등에 관한 특별법 -/

namespace KoreanLaw.DismissedCivilServants

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해직공무원» : LegalTerm .dismissedCivilServants :=
  ⟨"해직공무원", "제2조제1호", "“해직공무원”이란 2002년 3월 23일부터 2018년 3월 25일까지의 기간 동안 다음 각 목의 어느 하나에 해당하는 사유로 파면ㆍ해임ㆍ당연퇴직ㆍ직권면직 또는 계약해지된 공무원(「공무원의 노동조합 설립 및 운영 등에 관한 법률」 제2조에 따른 공무원을 말한다. 이하 같다)을 말한다.\n가. 공무원노동조합의 설립이나 가입\n나. 공무원노동조합 활동과 관련하여 「국가공무원법」 제66조 또는 「지방공무원법」 제58조에 따른 집단 행위의 금지 의무 위반, 무단결근 및 직장이탈 등 다른 법령에 따른 공무원의 의무에 반하는 행위\n다. 그 밖에 가목이나 나목과 유사한 사유"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«징계공무원» : LegalTerm .dismissedCivilServants :=
  ⟨"징계공무원", "제2조제2호", "“징계공무원”이란 2002년 3월 23일부터 2018년 3월 25일까지의 기간 동안 제1호 각 목의 어느 하나에 해당하는 사유로 강등ㆍ정직ㆍ감봉 또는 견책 등의 징계처분을 받은 공무원을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«해직공무원등의복직및명예회복심의위원회» : Institution .dismissedCivilServants :=
  ⟨"해직공무원등의복직및명예회복심의위원회", "제3조제1항", .required, "해직공무원 및 징계공무원(이하 “해직공무원등”이라 한다)이 해직 또는 징계처분 당시에 소속하였던 기관(해직 당시 소속하였던 기관이 폐지ㆍ변경된 경우에는 그 권한 또는 기능을 승계받은 기관을 말한다. 이하 “소속기관”이라 한다)별로 해직공무원등의복직및명예회복심의위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 시행일부터 신청기간과 특별한 사정으로 기한 내 신청 곤란 시 연장. -/
abbrev application (exceptional prescribed : Prop) (regularMonths extendedMonths : Nat) : Prop :=
  regularMonths = 3 ∧ (extendedMonths > 0 → exceptional ∧ prescribed ∧ extendedMonths ≤ 3)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 위원회의 구성 및 운영 중 ‘7명 이상 9명 이하’. -/
abbrev bound4p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 9

/-- 제4조제2항. 위원회의 구성 및 운영 중 ‘2분의 1 이상’. -/
abbrev ratio4p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제4조제2항제3호. 위원회의 구성 및 운영 중 ‘5년 이상’. -/
abbrev bound4p2i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조제2항. 해직공무원등 결정 신청 중 ‘3개월 이내’. -/
abbrev bound5p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조제1항. 위원회의 심의ㆍ결정 중 ‘3개월 이내’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조제1항. 결정서의 송달 중 ‘30일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제1항. 재심의 등 중 ‘30일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제2항. 재심의 등 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제2항. 사실조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 해직공무원등 결정 통보 등 중 ‘30일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제1항. 해직공무원의 복직 및 채용 중 ‘3개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조제1항. 해직공무원의 복직 및 채용 중 ‘3개월 이내’. -/
abbrev bound11p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제13조제1항. 퇴직급여의 제한에 관한 특례 중 ‘6개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 6

end KoreanLaw.DismissedCivilServants
