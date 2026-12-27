import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 북한인권법 -/

namespace KoreanLaw.NorthKoreanRights

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조. 정의 선언. -/
def «정의».«북한주민» : LegalTerm .northKoreanRights :=
  ⟨"북한주민", "제3조", "이 법에서 \"북한주민\"이란 군사분계선 이북지역에 거주하며 이 지역에 직계가족ㆍ배우자ㆍ직장 등 생활의 근거를 두고 있는 사람을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«북한인권증진자문위원회» : Institution .northKoreanRights :=
  ⟨"북한인권증진자문위원회", "제5조제1항", .required, "북한인권증진 관련 정책에 관한 자문을 위하여 통일부에 북한인권증진자문위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«북한인권재단» : Institution .northKoreanRights :=
  ⟨"북한인권재단", "제10조제1항", .required, "정부는 북한인권 실태를 조사하고 남북인권대화와 인도적 지원 등 북한인권증진과 관련된 연구와 정책개발 등을 수행하기 위하여 북한인권재단(이하 \"재단\"이라 한다)을 설립한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«북한인권기록센터» : Institution .northKoreanRights :=
  ⟨"북한인권기록센터", "제13조제1항", .required, "북한주민의 인권상황과 인권증진을 위한 정보를 수집ㆍ기록하기 위하여 통일부에 북한인권기록센터(이하 \"기록센터\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제3항. 북한인권재단 이사장과 이사 임기. 당연직은 재임기간 적용. -/
abbrev foundationTerm (exOfficio : Bool) (months inOfficeMonths reappointments : Nat) : Prop :=
  if exOfficio then months = inOfficeMonths else months = 36 ∧ reappointments ≤ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 북한인권증진자문위원회 중 ‘10명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제6조제1항. 북한인권증진기본계획 및 집행계획 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제2항. 북한인권증진기본계획 및 집행계획 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제12조제1항. 재단 임원의 구성 중 ‘12명 이내’. -/
abbrev bound12p1 (people : Nat) : Prop :=
  people ≤ 12

/-- 제13조제5항. 북한인권기록센터 중 ‘3개월마다’. -/
abbrev cycle13p5 (months : Nat) : Prop :=
  months = 3

/-- 제14조제2항. 관련 기관 등의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 국회 보고 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조. 벌칙 중 ‘3년 이하’. -/
abbrev bound17 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.NorthKoreanRights
