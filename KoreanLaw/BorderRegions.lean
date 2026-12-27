import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 접경지역 지원 특별법 -/

namespace KoreanLaw.BorderRegions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«접경지역» : LegalTerm .borderRegions :=
  ⟨"접경지역", "제2조제1호", "“접경지역”이란 1953년 7월 27일 체결된 「군사정전에 관한 협정」에 따라 설치된 비무장지대 또는 해상의 북방한계선과 잇닿아 있는 시ㆍ군과 「군사기지 및 군사시설 보호법」 제2조제7호에 따른 민간인통제선(이하 “민간인통제선”이라 한다) 이남(以南)의 지역 중 민간인통제선과의 거리 및 지리적 여건 등을 기준으로 하여 대통령령으로 정하는 시ㆍ군을 말한다. 다만, 비무장지대는 제외하되 비무장지대 내 집단취락지역은 접경지역으로 본다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«접경지역 발전종합계획» : LegalTerm .borderRegions :=
  ⟨"접경지역 발전종합계획", "제2조제2호", "“접경지역 발전종합계획”(이하 “발전종합계획”이라 한다)이란 제5조에 따라 수립된 종합적이며 기본적인 계획을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«접경특화발전지구» : LegalTerm .borderRegions :=
  ⟨"접경특화발전지구", "제2조제3호", "“접경특화발전지구”란 접경지역 일대에서 개발ㆍ조성되는 지구로 제17조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«접경지역발전협의회» : Institution .borderRegions :=
  ⟨"접경지역발전협의회", "제10조제1항", .required, "접경지역의 발전에 관한 다음 각 호의 사항을 협의하기 위하여 관계 지방자치단체의 장 등 공무원과 민간 전문가로 구성하는 접경지역발전협의회를 둔다.\n1. 접경지역 발전에 관한 주요 정책의 개발\n2. 접경지역을 관할하는 지방자치단체 간의 공동개발사업 발굴 및 협의\n3. 그 밖에 접경지역의 공동 발전에 필요한 사항"⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«접경지역발전기획단» : Institution .borderRegions :=
  ⟨"접경지역발전기획단", "제11조제1항", .required, "접경지역 발전업무를 효율적으로 수행하기 위하여 행정안전부장관 소속으로 접경지역발전기획단을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제3항. 접경특화발전지구 사업 미착수에 따른 승인 실효. -/
abbrev commencement (designatedAndAnnounced missedFiveYearGazetteLimit missedThreeYearApprovalLimit
    approvalLapses : Prop) : Prop :=
  designatedAndAnnounced ∧ (missedFiveYearGazetteLimit ∨ missedThreeYearApprovalLimit) → approvalLapses

/-- 제29조. 승인을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 발전종합계획의 수립과 확정 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18 ∧ item19 ∧ item20 ∧ item21

/-- 제7조제2항. 자연환경 보전대책 등의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제12조. 사업시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제7항. 사업의 시행승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제7항제1호. 사업의 시행승인 중 ‘2년 이내’. -/
abbrev bound13p7i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조제4항. 인ㆍ허가등의 의제 중 ‘20일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제15조제1항. 토지등의 수용 또는 사용 중 ‘3분의 2 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조제1항. 토지등의 수용 또는 사용 중 ‘2분의 1 이상’. -/
abbrev ratio15p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.BorderRegions
