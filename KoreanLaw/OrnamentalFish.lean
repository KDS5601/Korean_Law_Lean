import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 관상어산업의 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.OrnamentalFish

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제2호. 정의 선언. -/
def «정의».«관상어산업» : LegalTerm .ornamentalFish :=
  ⟨"관상어산업", "제2조제2호", "“관상어산업”이란 관상어의 양식ㆍ생산ㆍ유통ㆍ판매ㆍ수출입과 관상어를 활용한 전시, 체험, 연구, 그 밖에 대통령령으로 정하는 관상어와 관련된 재화나 용역을 생산ㆍ제공하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관상어사업자» : LegalTerm .ornamentalFish :=
  ⟨"관상어사업자", "제2조제3호", "“관상어사업자”란 관상어산업을 경영하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관상어양식업» : LegalTerm .ornamentalFish :=
  ⟨"관상어양식업", "제2조제4호", "“관상어양식업”이란 관상어를 양식하거나 수산종자를 생산하는 어업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관상어양식업자» : LegalTerm .ornamentalFish :=
  ⟨"관상어양식업자", "제2조제5호", "“관상어양식업자”란 관상어양식업을 경영하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 종합계획 등의 수립ㆍ시행. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제17조제3항. 인증을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제23조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제23조제2항에 따라 위탁받은 업무에 종사하는 관상어사업 관련 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획 등의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 종합계획 등의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제3항. 종합계획 등의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 관상어산업 실태조사 및 통계작성ㆍ관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 관상어양식업의 신고 등 중 ‘5일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제12조제4항. 관상어양식업의 신고 등 중 ‘5년 이내’. -/
abbrev bound12p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항. 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항제3호. 인증의 취소 등 중 ‘3회 이상’. -/
abbrev bound17p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제19조. 기반조성 자금지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제3항. 보조금 등의 사용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.OrnamentalFish
