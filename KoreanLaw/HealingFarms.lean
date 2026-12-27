import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 치유농업 연구개발 및 육성에 관한 법률 -/

namespace KoreanLaw.HealingFarms

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«치유농업» : LegalTerm .healingFarms :=
  ⟨"치유농업", "제2조제1호", "“치유농업”이란 국민의 건강 회복 및 유지ㆍ증진을 도모하기 위하여 이용되는 다양한 농업ㆍ농촌자원(이하 “치유농업자원”이라 한다)의 활용과 이와 관련한 활동을 통해 사회적 또는 경제적 부가가치를 창출하는 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«치유농업시설» : LegalTerm .healingFarms :=
  ⟨"치유농업시설", "제2조제2호", "“치유농업시설”이란 치유농업과 관련된 활동을 할 수 있도록 이용자의 치유효과와 안전을 고려하여 적합하게 조성한 시설(장비를 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«치유농업서비스» : LegalTerm .healingFarms :=
  ⟨"치유농업서비스", "제2조제3호", "“치유농업서비스”란 심리적ㆍ사회적ㆍ신체적 건강을 회복하고 증진시키기 위하여 치유농업자원, 치유농업시설 등을 이용하여 교육을 하거나 설계한 프로그램을 체계적으로 수행하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«치유농업사» : LegalTerm .healingFarms :=
  ⟨"치유농업사", "제2조제4호", "“치유농업사”란 치유농업 프로그램 개발 및 실행 등 대통령령으로 정하는 전문적인 업무를 수행하는 자로서 제11조제1항에 따라 자격을 취득한 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제2항. 취소일부터 양성기관 지정 금지와 법인 대표자 포함. -/
abbrev restriction (coveredRevocation revokedEntity corporateRepresentative withinYear
    designationPermitted : Prop) : Prop :=
  coveredRevocation ∧ (revokedEntity ∨ corporateRepresentative) ∧ withinYear → ¬designationPermitted

/-- 제6조제3항. 실태조사. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제5조제4항. 종합계획의 수립 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제3항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제3항. 치유농업사의 자격 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항. 치유농업사의 자격 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 치유농업사 양성기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 양성기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 양성기관 지정의 취소 등 중 ‘1년 이내’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조. 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제20조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.HealingFarms
