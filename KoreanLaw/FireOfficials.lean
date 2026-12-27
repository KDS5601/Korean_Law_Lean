import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소방공무원법 -/

namespace KoreanLaw.FireOfficials

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«임용» : LegalTerm .fireOfficials :=
  ⟨"임용", "제2조제1호", "“임용”이란 신규채용ㆍ승진ㆍ전보ㆍ파견ㆍ강임ㆍ휴직ㆍ직위해제ㆍ정직ㆍ강등ㆍ복직ㆍ면직ㆍ해임 및 파면을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전보» : LegalTerm .fireOfficials :=
  ⟨"전보", "제2조제2호", "“전보”란 소방공무원의 같은 계급 및 자격 내에서의 근무기관이나 부서를 달리하는 임용을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«강임» : LegalTerm .fireOfficials :=
  ⟨"강임", "제2조제3호", "“강임”이란 동종의 직무 내에서 하위의 직위에 임명하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«복직» : LegalTerm .fireOfficials :=
  ⟨"복직", "제2조제4호", "“복직”이란 휴직ㆍ직위해제 또는 정직(강등에 따른 정직을 포함한다) 중에 있는 소방공무원을 직위에 복귀시키는 것을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«소방공무원인사위원회» : Institution .fireOfficials :=
  ⟨"소방공무원인사위원회", "제4조제1항", .qualified, "소방공무원의 인사(人事)에 관한 중요사항에 대하여 소방청장의 자문에 응하게 하기 위하여 소방청에 소방공무원인사위원회(이하 “인사위원회”라 한다)를 둔다. 다만, 제6조제3항 및 제4항에 따라 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다)가 임용권을 행사하는 경우에는 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다)에 인사위원회를 둔다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«인사위원회» : Institution .fireOfficials :=
  ⟨"인사위원회", "제4조제1항", .qualified, "소방공무원의 인사(人事)에 관한 중요사항에 대하여 소방청장의 자문에 응하게 하기 위하여 소방청에 소방공무원인사위원회(이하 “인사위원회”라 한다)를 둔다. 다만, 제6조제3항 및 제4항에 따라 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다)가 임용권을 행사하는 경우에는 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다)에 인사위원회를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«중앙승진심사위원회» : Institution .fireOfficials :=
  ⟨"중앙승진심사위원회", "제16조제1항", .qualified, "제14조제2항에 따른 승진심사를 하기 위하여 소방청에 중앙승진심사위원회를 두고, 소방청 및 대통령령으로 정하는 소속기관에 보통승진심사위원회를 둔다. 다만, 제6조제3항 및 제4항에 따라 시ㆍ도지사가 임용권을 행사하는 경우에는 시ㆍ도에 보통승진심사위원회를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«보통승진심사위원회» : Institution .fireOfficials :=
  ⟨"보통승진심사위원회", "제16조제1항", .qualified, "제14조제2항에 따른 승진심사를 하기 위하여 소방청에 중앙승진심사위원회를 두고, 소방청 및 대통령령으로 정하는 소속기관에 보통승진심사위원회를 둔다. 다만, 제6조제3항 및 제4항에 따라 시ㆍ도지사가 임용권을 행사하는 경우에는 시ㆍ도에 보통승진심사위원회를 둔다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«고충심사위원회» : Institution .fireOfficials :=
  ⟨"고충심사위원회", "제27조제1항", .required, "소방공무원의 인사상담 및 고충을 심사하기 위하여 소방청, 시ㆍ도 및 대통령령으로 정하는 소방기관에 소방공무원 고충심사위원회를 둔다."⟩

/-- 제28조제2항. 설치 선언. -/
def «설치».«징계위원회_제28조제2항» : Institution .fireOfficials :=
  ⟨"징계위원회", "제28조제2항", .required, "소방정 이하의 소방공무원에 대한 징계의결을 하기 위하여 소방청 및 대통령령으로 정하는 소방기관에 소방공무원 징계위원회를 둔다."⟩

/-- 제28조제3항. 설치 선언. -/
def «설치».«징계위원회_제28조제3항» : Institution .fireOfficials :=
  ⟨"징계위원회", "제28조제3항", .required, "제1항 및 제2항에도 불구하고 제6조제3항 및 같은 조 제4항에 따라 시ㆍ도지사가 임용권을 행사하는 소방공무원에 대한 징계의결을 하기 위하여 시ㆍ도 및 대통령령으로 정하는 소방기관에 징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 대통령령상 면제·단축 사유 외 신규채용 소방장 이하와 소방위 이상 시보 기간 및 만료 다음 날 정규 임용. -/
abbrev probation (junior decreeCase appointedNextDay : Prop) (months : Nat) : Prop :=
  ¬decreeCase → (junior → months = 6) ∧ (¬junior → months = 12) ∧ appointedNextDay

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 신규채용 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8

/-- 제15조제1항제1호. 근속승진 중 ‘4년 이상’. -/
abbrev bound15p1i1 (years : Nat) : Prop :=
  years ≥ 4

/-- 제15조제1항제2호. 근속승진 중 ‘5년 이상’. -/
abbrev bound15p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제15조제1항제4호. 근속승진 중 ‘8년 이상’. -/
abbrev bound15p1i4 (years : Nat) : Prop :=
  years ≥ 8

/-- 제24조의2. 공상소방공무원의 휴직기간 중 ‘5년 이내’. -/
abbrev bound24s2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조. 심사청구 중 ‘30일 이내’. -/
abbrev bound26 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조. 심사청구 중 ‘30일 이내’. -/
abbrev bound26n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제3항. 징계 절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조. 벌칙 중 ‘5년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.FireOfficials
