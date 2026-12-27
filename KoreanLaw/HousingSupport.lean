import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애인ㆍ고령자 등 주거약자 지원에 관한 법률 -/

namespace KoreanLaw.HousingSupport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«주거약자» : LegalTerm .housingSupport :=
  ⟨"주거약자", "제2조제1호", "\"주거약자\"란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 65세 이상인 사람\n나. 「장애인복지법」 제2조제2항에 해당하는 장애인\n다. 그 밖에 대통령령으로 정하는 사람"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«주거약자용 주택» : LegalTerm .housingSupport :=
  ⟨"주거약자용 주택", "제2조제2호", "\"주거약자용 주택\"이란 다음 각 목의 어느 하나에 해당하는 주택을 말한다.\n가. 주거약자에게 임대할 목적으로 건설하는 「민간임대주택에 관한 특별법」 제2조제2호의 민간건설임대주택\n나. 주거약자에게 임대할 목적으로 개조한 「민간임대주택에 관한 특별법」 제2조제2호의 민간건설임대주택 또는 같은 조 제3호의 민간매입임대주택\n다. 「공공주택 특별법」 제2조제1호가목의 공공임대주택으로서 가목과 나목에 준하는 주택\n라. 주거약자가 거주하는 주택으로서 제15조의 주택개조비용을 지원받아 개조한 주택"⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«주거지원센터» : Institution .housingSupport :=
  ⟨"주거지원센터", "제17조제1항", .optional, "국토교통부장관, 시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장은 다음 각 호의 업무를 수행하기 위하여 주거약자 주거지원센터(이하 \"센터\"라 한다)를 둘 수 있다.\n1. 주택개조비용 지원을 위한 대상 주택의 확인, 개조공사의 적정성 확인 등 주택개조 지원에 관한 업무\n2. 주거약자의 주거문제 상담 및 생활관리 등에 대한 지원업무\n3. 주거약자가 거주하는 주택 및 주거환경에 대한 실태조사\n4. 그 밖에 주거약자용 주택과 관련한 정보제공 등 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 주거지원계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제10조제1항. 주거약자용 주택의 의무건설 중 ‘100분의 3 이상’. -/
abbrev ratio10p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제15조제1항. 주택개조비용 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제19조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare20 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.HousingSupport
