import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 직업안정법 -/

namespace KoreanLaw.EmploymentServices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조의2제1호. 정의 선언. -/
def «정의».«직업안정기관» : LegalTerm .employmentServices :=
  ⟨"직업안정기관", "제2조의2제1호", "“직업안정기관”이란 직업소개, 직업지도 등 직업안정업무를 수행하는 지방고용노동행정기관을 말한다."⟩

/-- 제2조의2제2호. 정의 선언. -/
def «정의».«직업소개» : LegalTerm .employmentServices :=
  ⟨"직업소개", "제2조의2제2호", "“직업소개”란 구인 또는 구직의 신청을 받아 구직자 또는 구인자(求人者)를 탐색하거나 구직자를 모집하여 구인자와 구직자 간에 고용계약이 성립되도록 알선하는 것을 말한다."⟩

/-- 제2조의2제3호. 정의 선언. -/
def «정의».«직업지도» : LegalTerm .employmentServices :=
  ⟨"직업지도", "제2조의2제3호", "“직업지도”란 취업하려는 사람이 그 능력과 소질에 알맞은 직업을 쉽게 선택할 수 있도록 하기 위한 직업적성검사, 직업정보의 제공, 직업상담, 실습, 권유 또는 조언, 그 밖에 직업에 관한 지도를 말한다."⟩

/-- 제2조의2제4호. 정의 선언. -/
def «정의».«무료직업소개사업» : LegalTerm .employmentServices :=
  ⟨"무료직업소개사업", "제2조의2제4호", "“무료직업소개사업”이란 수수료, 회비 또는 그 밖의 어떠한 금품도 받지 아니하고 하는 직업소개사업을 말한다."⟩

/-- 제2조의2제5호. 정의 선언. -/
def «정의».«유료직업소개사업» : LegalTerm .employmentServices :=
  ⟨"유료직업소개사업", "제2조의2제5호", "“유료직업소개사업”이란 무료직업소개사업이 아닌 직업소개사업을 말한다."⟩

/-- 제2조의2제6호. 정의 선언. -/
def «정의».«모집» : LegalTerm .employmentServices :=
  ⟨"모집", "제2조의2제6호", "“모집”이란 근로자를 고용하려는 자가 취업하려는 사람에게 피고용인이 되도록 권유하거나 다른 사람으로 하여금 권유하게 하는 것을 말한다."⟩

/-- 제2조의2제7호. 정의 선언. -/
def «정의».«근로자공급사업» : LegalTerm .employmentServices :=
  ⟨"근로자공급사업", "제2조의2제7호", "“근로자공급사업”이란 공급계약에 따라 근로자를 타인에게 사용하게 하는 사업을 말한다. 다만, 「파견근로자 보호 등에 관한 법률」 제2조제2호에 따른 근로자파견사업은 제외한다."⟩

/-- 제2조의2제8호. 정의 선언. -/
def «정의».«직업정보제공사업» : LegalTerm .employmentServices :=
  ⟨"직업정보제공사업", "제2조의2제8호", "“직업정보제공사업”이란 신문, 잡지, 그 밖의 간행물 또는 유선ㆍ무선방송이나 정보통신 등으로 구인ㆍ구직 정보 등 직업정보를 제공하는 사업을 말한다."⟩

/-- 제2조의2제9호. 정의 선언. -/
def «정의».«고용서비스» : LegalTerm .employmentServices :=
  ⟨"고용서비스", "제2조의2제9호", "“고용서비스”란 구인자 또는 구직자에 대한 고용정보의 제공, 직업소개, 직업지도 또는 직업능력개발 등 고용을 지원하는 서비스를 말한다."⟩

/-- 제45조의2제1항. 설치 선언. -/
def «설치».«사업자협회» : Institution .employmentServices :=
  ⟨"사업자협회", "제45조의2제1항", .optional, "제18조ㆍ제19조ㆍ제23조 또는 제33조에 따라 신고 또는 등록을 하거나 허가를 받고 사업을 하는 자는 직업소개사업, 직업정보제공사업 또는 근로자공급사업의 건전한 발전 등을 위하여 대통령령으로 정하는 바에 따라 사업자협회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제1항. 직업안정기관의 구직신청 수리 거부 금지와 법령 위반 예외. -/
abbrev refusalBarred (jobApplication unlawfulContents : Prop) : Prop :=
  jobApplication ∧ ¬unlawfulContents

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의5제4항. 고용서비스 우수기관 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s5p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조의5제4항제2호. 고용서비스 우수기관 인증 중 ‘1년 이상’. -/
abbrev bound4s5p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조제1항. 직업지도 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제4항. 무료직업소개사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항. 유료직업소개사업 중 ‘1명 이상’. -/
abbrev bound19p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제21조의3제1항. 연소자에 대한 직업소개의 제한 중 ‘18세 미만’. -/
abbrev bound21s3p1 (age : Nat) : Prop :=
  age < 18

/-- 제21조의3제2항. 연소자에 대한 직업소개의 제한 중 ‘18세 미만’. -/
abbrev bound21s3p2 (age : Nat) : Prop :=
  age < 18

/-- 제21조의3제2항. 연소자에 대한 직업소개의 제한 중 ‘18세 미만’. -/
abbrev bound21s3p2n2 (age : Nat) : Prop :=
  age < 18

/-- 제22조제2항. 유료직업소개사업의 종사자 등 중 ‘1명 이상’. -/
abbrev bound22p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제26조. 겸업 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의2제5항. 손해배상책임의 보장 중 각 호의 결합(모두). -/
abbrev allItems34s2p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제35조. 허가ㆍ등록 또는 신고 사업의 폐업신고 중 ‘7일 이내’. -/
abbrev bound35 (days : Nat) : Prop :=
  days ≤ 7

/-- 제36조제1항. 등록ㆍ허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 등록ㆍ허가 등의 취소 등 중 ‘6개월 이내’. -/
abbrev bound36p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조제2항. 등록ㆍ허가 등의 취소 등 중 ‘1개월 이상’. -/
abbrev bound36p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제38조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제46조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제46조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제47조. 벌칙 중 ‘5년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조. 벌칙 중 ‘1년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare49 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제50조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조제1항제3호. 과태료 중 ‘18세 미만’. -/
abbrev bound50p1i3 (age : Nat) : Prop :=
  age < 18

/-- 제50조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.EmploymentServices
