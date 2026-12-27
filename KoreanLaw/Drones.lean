import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 드론 활용의 촉진 및 기반조성에 관한 법률 -/

namespace KoreanLaw.Drones

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«드론» : LegalTerm .drones :=
  ⟨"드론", "제2조제1항제1호", "“드론”이란 조종자가 탑승하지 아니한 상태로 항행할 수 있는 비행체로서 국토교통부령으로 정하는 기준을 충족하는 다음 각 목의 어느 하나에 해당하는 기기를 말한다.\n가. 「항공안전법」 제2조제3호에 따른 무인비행장치\n나. 「항공안전법」 제2조제6호에 따른 무인항공기\n다. 그 밖에 원격ㆍ자동ㆍ자율 등 국토교통부령으로 정하는 방식에 따라 항행하는 비행체"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«드론시스템» : LegalTerm .drones :=
  ⟨"드론시스템", "제2조제1항제2호", "“드론시스템”이란 드론의 비행이 유기적ㆍ체계적으로 이루어지기 위한 드론, 통신체계, 지상통제국(이ㆍ착륙장 및 조종인력을 포함한다), 항행관리 및 지원체계가 결합된 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«드론산업» : LegalTerm .drones :=
  ⟨"드론산업", "제2조제1항제3호", "“드론산업”이란 드론시스템의 개발ㆍ관리ㆍ운영 또는 활용 등과 관련된 산업을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«드론사용사업자» : LegalTerm .drones :=
  ⟨"드론사용사업자", "제2조제1항제4호", "“드론사용사업자”란 타인의 수요에 맞추어 드론을 사용하여 유상으로 운송, 농약살포, 사진촬영 등의 업무를 수행할 목적으로 「항공사업법」 제2조제23호에 따른 초경량비행장치사용사업 등 국토교통부령으로 정하는 사업을 영위하는 자를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«드론교통관리» : LegalTerm .drones :=
  ⟨"드론교통관리", "제2조제1항제5호", "“드론교통관리”란 드론 비행에 필요한 각종 신고ㆍ승인 등 업무의 지원 및 비행에 필요한 정보제공, 비행경로 관리 등 드론의 이륙부터 착륙까지의 과정에서 필요한 관리 업무를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«드론산업협의체» : Institution .drones :=
  ⟨"드론산업협의체", "제7조제1항", .optional, "정부는 드론의 운영ㆍ관리 등 드론산업과 관련된 업무를 담당하는 국가기관과 지방자치단체의 공무원, 공공기관의 임원 또는 직원 및 드론산업에 종사하는 사업자 등을 구성원으로 하는 드론산업협의체를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조의2제5항. 드론공원 지정·변경·해제 및 비행승인 면제·간소화의 사전 협의 의무. -/
abbrev consult (designate change minor revoke waive simplify consulted : Prop) : Prop :=
  designate ∨ (change ∧ ¬minor) ∨ revoke ∨ waive ∨ simplify → consulted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 드론산업발전기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 드론산업발전기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제5조제3항. 드론산업발전기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 드론산업 실태조사 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조의2제2항. 드론 정보체계의 구축ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 드론시범사업구역의 지정 및 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의2제7항. 드론공원의 지정 및 관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s2p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제4항. 드론첨단기술의 지정 및 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제4항. 드론첨단기술의 지정 및 지원 중 ‘3개월 이내’. -/
abbrev bound13p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조제2항. 인증등의 의제 중 ‘30일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제3항. 우수사업자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제3항. 우수사업자의 지정 등 중 ‘3개월 이내’. -/
abbrev bound16p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제1항. 드론교통관리시스템의 구축 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제4항제2호. 전문인력의 양성 중 ‘3개월 이상’. -/
abbrev bound18p4i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제20조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제25조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.Drones
