import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 채용절차의 공정화에 관한 법률 -/

namespace KoreanLaw.HiringProcedures

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«구인자» : LegalTerm .hiringProcedures :=
  ⟨"구인자", "제2조제1호", "“구인자”란 구직자를 채용하려는 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«구직자» : LegalTerm .hiringProcedures :=
  ⟨"구직자", "제2조제2호", "“구직자”란 직업을 구하기 위하여 구인자의 채용광고에 응시하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기초심사자료» : LegalTerm .hiringProcedures :=
  ⟨"기초심사자료", "제2조제3호", "“기초심사자료”란 구직자의 응시원서, 이력서 및 자기소개서를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«입증자료» : LegalTerm .hiringProcedures :=
  ⟨"입증자료", "제2조제4호", "“입증자료”란 학위증명서, 경력증명서, 자격증명서 등 기초심사자료에 기재한 사항을 증명하는 모든 자료를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«심층심사자료» : LegalTerm .hiringProcedures :=
  ⟨"심층심사자료", "제2조제5호", "“심층심사자료”란 작품집, 연구실적물 등 구직자의 실력을 알아볼 수 있는 모든 물건 및 자료를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«채용서류» : LegalTerm .hiringProcedures :=
  ⟨"채용서류", "제2조제6호", "“채용서류”란 기초심사자료, 입증자료, 심층심사자료를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 상시 근로자 수와 국가ㆍ지방자치단체 공무원 채용의 적용 제외. -/
abbrev covered (regularWorkers : Nat) (stateOrLocalGovernment recruitingOfficials : Prop) : Prop :=
  30 ≤ regularWorkers ∧ ¬(stateOrLocalGovernment ∧ recruitingOfficials)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용범위 중 ‘30명 이상’. -/
abbrev bound3 (people : Nat) : Prop :=
  people ≥ 30

/-- 제4조의2. 채용강요 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 벌칙 중 ‘5년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제17조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제17조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount17p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.HiringProcedures
