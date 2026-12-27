import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장기공공임대주택 입주자 삶의 질 향상 지원법 -/

namespace KoreanLaw.RentalHousingWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«장기공공임대주택» : LegalTerm .rentalHousingWelfare :=
  ⟨"장기공공임대주택", "제2조제1호", "\"장기공공임대주택\"이란 다음 각 목의 어느 하나에 해당하는 주택을 말한다.\n가. 30년 이상 임대할 목적으로 국가 또는 지방자치단체의 재정 및 「주택도시기금법」에 따른 주택도시기금(이하 \"주택도시기금\"이라 한다)을 지원받아 건설 또는 매입한 임대주택\n나. 50년 이상 임대할 목적으로 국가 또는 지방자치단체의 재정이나 주택도시기금을 지원받아 건설한 임대주택"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«장기공공임대주택 입주자» : LegalTerm .rentalHousingWelfare :=
  ⟨"장기공공임대주택 입주자", "제2조제2호", "\"장기공공임대주택 입주자\"란 장기공공임대주택에 거주하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업주체» : LegalTerm .rentalHousingWelfare :=
  ⟨"사업주체", "제2조제3호", "\"사업주체\"란 장기공공임대주택을 건설ㆍ공급ㆍ관리하는 국가ㆍ지방자치단체ㆍ「한국토지주택공사법」에 따른 한국토지주택공사(이하 \"한국토지주택공사\"라 한다)ㆍ「지방공기업법」 제49조에 따라 주택사업을 목적으로 설립된 지방공사(이하 \"지방공사\"라 한다)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«복지서비스시설» : LegalTerm .rentalHousingWelfare :=
  ⟨"복지서비스시설", "제2조제4호", "\"복지서비스시설\"이란 「주택법」 제2조에 따른 부대시설과 복리시설 및 장기공공임대주택 입주자(이하 \"입주자\"라 한다)의 사회경제적 여건을 개선하기 위하여 설치하는 생산활동시설 등을 말하며, 복지서비스시설의 종류와 규모, 설치 등에 필요한 사항은 대통령령으로 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 장기공공임대주택 입주자 삶의 질 향상 기본계획 주기와 절차. -/
abbrev plan (years : Nat) (consulted established implemented : Prop) : Prop :=
  years = 5 ∧ consulted ∧ established ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 삶의 질 향상을 위한 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 삶의 질 향상을 위한 기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제3조의3제1항. 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual3s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조의3제2항. 실태조사 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation3s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조. 장기공공임대주택의 이주신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 장기공공임대주택 재정비사업의 실시 등 중 ‘60일 이상’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≥ 60

/-- 제10조의2제5항. 장기공공임대주택 단지의 증축 중 ‘30일 이내’. -/
abbrev bound10s2p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의4제1항. 공동시설의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.RentalHousingWelfare
