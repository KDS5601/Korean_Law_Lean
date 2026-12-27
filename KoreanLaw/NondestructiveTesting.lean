import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 비파괴검사기술의 진흥 및 관리에 관한 법률 -/

namespace KoreanLaw.NondestructiveTesting

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«비파괴검사» : LegalTerm .nondestructiveTesting :=
  ⟨"비파괴검사", "제2조", "이 법에서 “비파괴검사”라 함은 물리적 현상의 원리를 이용하여 검사할 대상물을 손상시키지 아니하고, 그 대상물에 존재하는 불완전성을 조사하고 판단하는 기술적 행위로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«비파괴검사협회» : Institution .nondestructiveTesting :=
  ⟨"비파괴검사협회", "제18조제1항", .optional, "사업자는 비파괴검사업의 건전한 발전과 비파괴검사기술의 진흥 및 검사자의 자질향상을 도모하기 위하여 과학기술정보통신부장관의 인가를 받아 비파괴검사협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제3항. 실태조사. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제18조제2항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제24조. 법정 대상자의 해당 업무와 관련된 경우에 한해 형법 제129조부터 제132조까지의 공무원 의제를 적용한다. -/
abbrev briberyStatus (listedPerson withinListedDuties treatedAsOfficial : Prop)
    (criminalArticle : Nat) : Prop :=
  listedPerson ∧ withinListedDuties ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제26조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제25조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 비파괴검사기술 진흥계획 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제3항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 사업자의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항제4호. 사업자의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound17p1i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항제5호. 사업자의 등록취소 등 중 ‘5년 이내’. -/
abbrev bound17p1i5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항제5호. 사업자의 등록취소 등 중 ‘2회 이상’. -/
abbrev bound17p1i5n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제17조제1항제6호. 사업자의 등록취소 등 중 ‘1개월 이내’. -/
abbrev bound17p1i6 (months : Nat) : Prop :=
  months ≤ 1

/-- 제21조제2항. 행정조치 중 ‘1개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제25조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.NondestructiveTesting
