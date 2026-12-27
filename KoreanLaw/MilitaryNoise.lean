import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군용비행장ㆍ군사격장 소음 방지 및 피해 보상에 관한 법률 -/

namespace KoreanLaw.MilitaryNoise

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군용항공기» : LegalTerm .militaryNoise :=
  ⟨"군용항공기", "제2조제1호", "“군용항공기”란 「군용항공기 운용 등에 관한 법률」 제2조제1호에 따른 군용항공기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군용비행장» : LegalTerm .militaryNoise :=
  ⟨"군용비행장", "제2조제2호", "“군용비행장”이란 「군사기지 및 군사시설 보호법」 제2조제4호가목부터 다목까지의 규정에 따른 전술항공작전기지(부산광역시 강서구에 위치한 전술항공작전기지는 제외한다), 지원항공작전기지 및 헬기전용작전기지를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«군사격장» : LegalTerm .militaryNoise :=
  ⟨"군사격장", "제2조제3호", "“군사격장”이란 군이 활용할 목적으로 사격을 할 수 있도록 시설을 갖춘 특정 장소를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소음대책지역» : LegalTerm .militaryNoise :=
  ⟨"소음대책지역", "제2조제4호", "“소음대책지역”이란 군용비행장 및 군사격장의 운용으로 발생한 소음피해가 있는 지역으로서 소음피해 보상금 지급 등을 추진하기 위하여 국방부장관이 제5조제1항에 따라 지정ㆍ고시한 지역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«소음피해 보상» : LegalTerm .militaryNoise :=
  ⟨"소음피해 보상", "제2조제5호", "“소음피해 보상”이란 소음대책지역 주민들 중 소음피해가 일정 수준을 넘어서는 주민들의 피해에 대하여 보상금을 지급하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«소음영향도» : LegalTerm .militaryNoise :=
  ⟨"소음영향도", "제2조제6호", "“소음영향도”란 군용항공기의 운항 및 군사격장에서의 사격 훈련 시 측정된 소음도에 소음 발생 횟수 및 시간대 등을 고려하여 국방부령으로 정하는 방법에 따라 산정한 값을 말한다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«중앙소음대책심의위원회» : Institution .militaryNoise :=
  ⟨"중앙소음대책심의위원회", "제20조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 국방부장관 소속으로 중앙소음대책심의위원회를 둔다.\n1. 기본계획의 수립 및 변경에 관한 사항\n2. 소음대책지역의 지정 및 변경에 관한 사항\n3. 보상금 지급 정책 및 계획에 관한 사항\n4. 보상금 재심의 결정에 관한 사항\n5. 그 밖에 이 법의 목적을 달성하기 위하여 위원장이 필요하다고 인정하는 사항"⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«지역소음대책심의위원회» : Institution .militaryNoise :=
  ⟨"지역소음대책심의위원회", "제21조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 관할 시장ㆍ군수ㆍ구청장 소속으로 지역소음대책심의위원회를 둔다.\n1. 보상금 지급대상, 보상금액 등의 결정에 관한 사항\n2. 보상금 이의신청의 결정에 관한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 소음대책지역 소음 방지 및 소음피해 보상에 관한 기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제25조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
중앙심의위원회 및 지역심의위원회 위원 중에서 공무원이 아닌 위원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 소음대책지역 소음 방지 및 소음피해 보상에 관한 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 소음대책지역 소음 방지 및 소음피해 보상에 관한 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제15조제1항. 이의신청 등 중 ‘60일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조제2항. 이의신청 등 중 ‘30일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제3항. 이의신청 등 중 ‘30일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 보상금의 지급 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 보상금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 중앙소음대책심의위원회의 설치 및 기능 중 ‘9명 이내’. -/
abbrev bound20p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제26조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.MilitaryNoise
