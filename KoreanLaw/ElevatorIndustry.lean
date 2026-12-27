import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 승강기산업 진흥법 -/

namespace KoreanLaw.ElevatorIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«승강기» : LegalTerm .elevatorIndustry :=
  ⟨"승강기", "제2조제1호", "“승강기”란 「승강기 안전관리법」 제2조제1호에 따른 승강기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«승강기산업» : LegalTerm .elevatorIndustry :=
  ⟨"승강기산업", "제2조제2호", "“승강기산업”이란 승강기 또는 승강기부품을 개발ㆍ제조ㆍ생산ㆍ유통ㆍ설치ㆍ유지관리하거나 이에 관련한 서비스를 제공하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«승강기사업자» : LegalTerm .elevatorIndustry :=
  ⟨"승강기사업자", "제2조제3호", "“승강기사업자”란 승강기산업을 영위하는 사업자를 말하며, 「승강기 안전관리법」 제2조제6호에 따른 승강기사업자을 포함한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«승강기부품» : LegalTerm .elevatorIndustry :=
  ⟨"승강기부품", "제2조제4호", "“승강기부품”이란 「승강기 안전관리법」 제2조제2호에 따른 승강기부품을 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«승강기산업발전협의체» : Institution .elevatorIndustry :=
  ⟨"승강기산업발전협의체", "제18조제1항", .optional, "행정안전부장관은 승강기산업 진흥을 위하여 필요한 다음 각 호의 사항을 협의하기 위하여 관계 행정기관, 공공기관, 승강기사업자, 관련 단체 및 전문가 등이 참여하는 승강기산업발전협의체를 구성ㆍ운영할 수 있다.\n1. 승강기산업 기반조성과 진흥을 위하여 필요한 제도 및 정책 건의사항\n2. 국내 승강기산업의 해외진출 활성화를 위한 지원제도 발굴\n3. 승강기사업자 간의 교류 및 상생협력을 촉진하기 위한 방안"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제15조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제5조제1항. 시행계획 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 승강기산업 정보체계의 구축 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제11조제2항. 국제협력 및 해외진출 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 협회의 설립 인가 등 중 ‘5명 이상’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≥ 5

end KoreanLaw.ElevatorIndustry
