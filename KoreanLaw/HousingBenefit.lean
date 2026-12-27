import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주거급여법 -/

namespace KoreanLaw.HousingBenefit

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«주거급여» : LegalTerm .housingBenefit :=
  ⟨"주거급여", "제2조제1호", "“주거급여”란 「국민기초생활 보장법」 제7조제1항제2호의 주거급여로서 주거안정에 필요한 임차료, 수선유지비, 그 밖의 수급품을 지급하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수급권자» : LegalTerm .housingBenefit :=
  ⟨"수급권자", "제2조제2호", "“수급권자”란 주거급여를 받을 수 있는 자격을 가진 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수급자» : LegalTerm .housingBenefit :=
  ⟨"수급자", "제2조제3호", "“수급자”란 주거급여를 받는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수급품» : LegalTerm .housingBenefit :=
  ⟨"수급품", "제2조제4호", "“수급품”이란 이 법에 따라 수급자에게 지급하거나 대여하는 금전 또는 물품을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보장기관» : LegalTerm .housingBenefit :=
  ⟨"보장기관", "제2조제5호", "“보장기관”이란 주거급여를 실시하는 국가 또는 지방자치단체를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«소득인정액» : LegalTerm .housingBenefit :=
  ⟨"소득인정액", "제2조제7호", "“소득인정액”이란 「국민기초생활 보장법」 제2조제9호의 소득인정액을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«주택등» : LegalTerm .housingBenefit :=
  ⟨"주택등", "제2조제8호", "“주택등”이란 「주택법」 제2조제1호의 주택 및 「주택법」 제2조제4호의 준주택을 포함하여 거주를 목적으로 하는 시설을 말하며, 그 범위와 종류는 국토교통부장관이 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조의2제1항. 수급자의 미혼자녀에게 임차료를 분리 지급할 수 있는 요건. -/
abbrev separateRent (age : Nat) (unmarriedChild livesApart : Prop) : Prop :=
  unmarriedChild ∧ 19 ≤ age ∧ age < 30 ∧ livesApart

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 수급권자의 범위 중 ‘100분의 43 이상’. -/
abbrev ratio5p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 43 * base

/-- 제7조의2제1항. 주거급여의 분리 지급 중 ‘19세 이상 30세 미만’. -/
abbrev bound7s2p1 (age : Nat) : Prop :=
  age ≥ 19 ∧ age < 30

/-- 제11조제1항. 확인조사 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 주거급여신청의 각하 및 주거급여의 중지 중 ‘2회 이상’. -/
abbrev bound14p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제14조제2항. 주거급여신청의 각하 및 주거급여의 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항제1호. 주거급여신청의 각하 및 주거급여의 중지 중 ‘2회 이상’. -/
abbrev bound14p2i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제17조제3항. 주거급여 지급업무의 전산화 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조. 벌칙 중 ‘5년 이하’. -/
abbrev bound21 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제22조. 벌칙 중 ‘3년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제23조. 벌칙 중 ‘3년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조. 벌칙 중 ‘1년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.HousingBenefit
