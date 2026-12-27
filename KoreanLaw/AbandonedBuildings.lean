import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공사중단 장기방치 건축물의 정비 등에 관한 특별조치법 -/

namespace KoreanLaw.AbandonedBuildings

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공사중단 건축물» : LegalTerm .abandonedBuildings :=
  ⟨"공사중단 건축물", "제2조제1호", "“공사중단 건축물”이란 「건축법」 제21조에 따라 착공신고 후 건축 또는 대수선 중인 건축물이나 「주택법」 제16조제2항에 따라 공사착수 후 건축 또는 대수선 중인 건축물로서 제4조에 따른 실태조사를 통하여 공사를 중단한 총 기간이 2년 이상으로 확인된 것을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«공사중단 건축물등» : LegalTerm .abandonedBuildings :=
  ⟨"공사중단 건축물등", "제2조제1호의2", "“공사중단 건축물등”이란 공사중단 건축물 및 이에 관한 소유권 외의 권리와 정비사업을 위하여 필요한 공사중단 건축물의 대지, 대지에 정착된 입목, 건물, 그 밖의 물건 및 이에 관한 소유권 외의 권리를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정비사업» : LegalTerm .abandonedBuildings :=
  ⟨"정비사업", "제2조제2호", "“정비사업”이란 미관개선ㆍ안전관리ㆍ범죄예방 등의 목적으로 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수 또는 구청장(자치구의 구청장을 말하며, 이하 “시장ㆍ군수ㆍ구청장”이라 한다)이 제6조에 따른 공사중단 건축물 정비계획에 따라 다음 각 목의 어느 하나에 해당하는 정비방법을 통하여 공사중단 건축물을 철거하거나 완공하여 활용하는 일련의 사업을 말한다.\n가. 제7조 및 제7조의2에 따른 공사중단 위험건축물 및 장기공사중단 위험건축물의 철거\n나. 제8조에 따른 공사비용의 보조 또는 융자\n다. 제9조에 따른 분쟁의 조정\n라. 제10조에 따른 조세 감면\n마. 제12조에 따른 공사중단 건축물의 철거, 신축 또는 공사 재개\n바. 제12조의2에 따른 위탁사업에 의한 철거, 신축 또는 공사재개\n사. 제12조의3에 따른 대행 사업에 의한 공사 재개"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«건축주» : LegalTerm .abandonedBuildings :=
  ⟨"건축주", "제2조제3호", "“건축주”란 「건축법」 제2조제1항제12호에 따른 건축주를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«건축관계자» : LegalTerm .abandonedBuildings :=
  ⟨"건축관계자", "제2조제4호", "“건축관계자”란 「건축법」 제2조제1항에 따른 설계자, 공사감리자, 공사시공자 또는 관계전문기술자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«이해관계자» : LegalTerm .abandonedBuildings :=
  ⟨"이해관계자", "제2조제5호", "“이해관계자”란 공사중단 건축물등에 대한 담보물권 등 소유권 외의 권리를 가진 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조의3제5항. 사업대행자의 고시일부터 신고와 대통령령상 예외. -/
abbrev construction (decreeException commencementReported : Prop) (days : Nat) : Prop :=
  ¬decreeException → commencementReported ∧ days ≤ 90

/-- 제15조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제12조의2에 따라 위탁받은 업무를 수행하는 공사 또는 법인의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘공사중단 건축물’의 정의 중 ‘2년 이상’. -/
abbrev bound2i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제4조제1항. 공사중단 건축물 실태조사 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제1항. 공사중단 건축물 정비기본계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제1항제4호. 공사중단 건축물 정비계획의 수립 등 중 ‘7년 이상’. -/
abbrev bound6p1i4 (years : Nat) : Prop :=
  years ≥ 7

/-- 제6조제2항. 공사중단 건축물 정비계획의 수립 등 중 ‘60일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제7조제1항. 공사중단 위험건축물의 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 공사중단 위험건축물의 철거 등 중 ‘6개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제4항. 공사중단 위험건축물의 철거 등 중 ‘1회 이상’. -/
abbrev bound7p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제7조제6항. 공사중단 위험건축물의 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2제1항. 장기공사중단 위험건축물의 철거 중 ‘10년 이상’. -/
abbrev bound7s2p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제12조의3제1항제1호. 사업대행자의 지정 등 중 ‘100분의 80 이상’. -/
abbrev ratio12s3p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제12조의3제1항제2호. 사업대행자의 지정 등 중 ‘2인 이상’. -/
abbrev bound12s3p1i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조의3제1항제2호. 사업대행자의 지정 등 중 ‘100분의 80 이상’. -/
abbrev ratio12s3p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제12조의3제5항. 사업대행자의 지정 등 중 ‘90일 이내’. -/
abbrev bound12s3p5 (days : Nat) : Prop :=
  days ≤ 90

/-- 제13조제3항. 공사중단 건축물 정비기금의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제16조. 벌칙 중 ‘2년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 100000000

end KoreanLaw.AbandonedBuildings
