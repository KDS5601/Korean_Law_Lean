import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재해위험 개선사업 및 이주대책에 관한 특별법 -/

namespace KoreanLaw.DisasterZones

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재해위험 개선사업» : LegalTerm .disasterZones :=
  ⟨"재해위험 개선사업", "제2조제1호", "“재해위험 개선사업”이란 상습적으로 풍수해 등이 발생하는 지역을 근원적으로 개선하기 위하여 시행하는 사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재해위험 개선사업지구» : LegalTerm .disasterZones :=
  ⟨"재해위험 개선사업지구", "제2조제2호", "“재해위험 개선사업지구”란 「자연재해대책법」 제12조에 따라 자연재해위험개선지구로 지정ㆍ고시된 지역 또는 태풍, 홍수, 호우, 해일 등 자연현상으로 인하여 상습 풍수해 등의 피해가 빈발하는 지역과 집단이주단지 조성이 필요한 수해복구 지역 중에서 제6조에 따라 행정안전부장관 또는 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다)가 지정한 지구를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재해위험 개선사업계획» : LegalTerm .disasterZones :=
  ⟨"재해위험 개선사업계획", "제2조제3호", "“재해위험 개선사업계획”이란 재해위험 개선사업지구 지정신청자가 사업대상 지구에 대하여 근원적인 풍수해 방지대책 등을 반영한 종합적인 계획을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«재해위험 개선사업 시행계획» : LegalTerm .disasterZones :=
  ⟨"재해위험 개선사업 시행계획", "제2조제4호", "“재해위험 개선사업 시행계획”이란 재해위험 개선사업을 시행하기 위한 세부적인 사업추진방향을 제시하는 실행계획을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«이주대책계획» : LegalTerm .disasterZones :=
  ⟨"이주대책계획", "제2조제5호", "“이주대책계획”이란 재해위험 개선사업으로 인하여 생활의 근간을 상실하게 되는 주민의 이주를 위한 구체적인 계획을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«중앙재해위험개선사업심의위원회» : Institution .disasterZones :=
  ⟨"중앙재해위험개선사업심의위원회", "제3조제1항", .required, "재해위험 개선사업(이하 “개선사업”이라 한다)과 관련하여 다음 각 호의 사항을 심의하기 위하여 행정안전부장관 소속으로 중앙재해위험개선사업심의위원회(이하 “중앙심의위원회”라 한다)를 두고, 시ㆍ도지사 소속으로 지방재해위험개선사업심의위원회(이하 “지방심의위원회”라 한다)를 둔다\n1. 재해위험 개선사업지구 지정ㆍ변경ㆍ취소 등에 관한 사항\n2. 재해위험 개선사업계획에 관한 사항\n3. 재해위험 개선사업 시행계획에 관한 사항\n4. 재해저감대책에 관한 사항\n5. 그 밖에 개선사업에 관하여 행정안전부장관 또는 시ㆍ도지사가 심의에 부치는 사항"⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«지방재해위험개선사업심의위원회» : Institution .disasterZones :=
  ⟨"지방재해위험개선사업심의위원회", "제3조제1항", .required, "재해위험 개선사업(이하 “개선사업”이라 한다)과 관련하여 다음 각 호의 사항을 심의하기 위하여 행정안전부장관 소속으로 중앙재해위험개선사업심의위원회(이하 “중앙심의위원회”라 한다)를 두고, 시ㆍ도지사 소속으로 지방재해위험개선사업심의위원회(이하 “지방심의위원회”라 한다)를 둔다\n1. 재해위험 개선사업지구 지정ㆍ변경ㆍ취소 등에 관한 사항\n2. 재해위험 개선사업계획에 관한 사항\n3. 재해위험 개선사업 시행계획에 관한 사항\n4. 재해저감대책에 관한 사항\n5. 그 밖에 개선사업에 관하여 행정안전부장관 또는 시ㆍ도지사가 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조제2항. 자료제공의 요청. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제39조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제36조의2, 제37조 또는 제38조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 재해위험개선사업심의위원회 중 ‘10명 이상 15명 이하’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제3조제3항. 재해위험개선사업심의위원회 중 ‘7명 이상 10명 이하’. -/
abbrev bound3p3 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 10

/-- 제6조제3항. 개선사업지구의 지정 중 ‘15일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제7조제2항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 개선사업계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems9p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제17조제3항. 관련 인ㆍ허가 등의 의제 중 ‘30일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제3항. 국ㆍ공유지의 처분제한 등 중 ‘30일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제1항. 환매권 중 ‘1년 이내’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제2항. 자료제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조제1항. 감독 및 사업관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound36s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제37조. 벌칙 중 ‘1년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound38 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare39 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.DisasterZones
