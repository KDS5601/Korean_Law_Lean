import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역농림어업 발전사업 협력 촉진에 관한 법률 -/

namespace KoreanLaw.RegionalFarmProjects

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농림어업» : LegalTerm .regionalFarmProjects :=
  ⟨"농림어업", "제2조제1호", "“농림어업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업과 「수산업ㆍ어촌 발전 기본법」 제3조제1호가목에 따른 어업 및 같은 호 마목에 따른 양식업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역농림어업 발전사업» : LegalTerm .regionalFarmProjects :=
  ⟨"지역농림어업 발전사업", "제2조제2호", "“지역농림어업 발전사업”이란 지역의 농수산물ㆍ자연ㆍ문화 등 유형ㆍ무형의 농림어업자원의 특성을 바탕으로 농수산물의 생산ㆍ가공ㆍ유통, 관광 및 이와 관련한 재화ㆍ용역의 생산 등과 연계하여 농산어촌의 발전을 도모하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«민관협력» : LegalTerm .regionalFarmProjects :=
  ⟨"민관협력", "제2조제3호", "“민관협력”이란 지방자치단체와 민간 기관이 서로 역할을 분담하여 협력 체계를 구축하고, 상호 장점을 활용하여 지역농림어업 발전사업의 질적 향상과 비용 절감을 도모하는 일련의 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지역농림어업 발전사업 성과보상» : LegalTerm .regionalFarmProjects :=
  ⟨"지역농림어업 발전사업 성과보상", "제2조제4호", "“지역농림어업 발전사업 성과보상”이란 지역의 농림어업 발전을 위하여 민간의 자금, 조직 및 기술 등을 활용하여 사업을 추진하고, 사전에 지방자치단체와 합의된 성과를 달성할 경우 지방자치단체가 민간 운영기관에 성과에 대한 보상금을 지급하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«민간 운영기관» : LegalTerm .regionalFarmProjects :=
  ⟨"민간 운영기관", "제2조제5호", "“민간 운영기관”이란 다음 각 목의 자 중 제8조에 따라 지역농림어업 발전사업을 운영ㆍ수행하기 위하여 지정된 자를 말한다.\n가. 「농어업경영체 육성 및 지원에 관한 법률」 제2조제2호에 따른 농업법인 및 같은 조 제5호에 따른 어업법인 중 대통령령으로 정하는 농어업법인\n나. 「농업ㆍ농촌 및 식품산업 기본법」 제3조제4호에 따른 생산자단체와 「수산업ㆍ어촌 발전 기본법」 제3조제5호에 따른 생산자단체\n다. 「농업협동조합법」 제2조제1호에 따른 조합과 같은 법 제112조의3에 따른 조합공동사업법인\n라. 「수산업협동조합법」 제2조제4호에 따른 조합과 같은 법 제113조의3에 따른 조합공동사업법인\n마. 「산림조합법」 제2조제1호에 따른 조합과 같은 법 제86조의3에 따른 조합공동사업법인\n바. 「협동조합 기본법」 제2조제1호에 따른 협동조합 및 같은 조 제3호에 따른 사회적협동조합 중 대통령령으로 정하는 농림어업 관련 협동조합 및 사회적협동조합\n사. 「사회적기업 육성법」 제2조제1호의 사회적기업 중 대통령령으로 정하는 농림어업 관련 사회적기업\n아. 「소상공인기본법」 제2조에 따른 소상공인 중 대통령령으로 정하는 농림어업 관련 소상공인\n자. 「중소기업기본법」 제2조에 따른 중소기업자 중 대통령령으로 정하는 농림어업 관련 중소기업"⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«지역농림어업 발전사업 심의위원회» : Institution .regionalFarmProjects :=
  ⟨"지역농림어업 발전사업 심의위원회", "제5조제1항", .optional, "지방자치단체는 지역농림어업 발전사업 추진에 관한 사항을 심의ㆍ의결하기 위하여 지역농림어업 발전사업 심의위원회(이하 “위원회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제3항. 위원장ㆍ부위원장 포함 규모와 공무원이 아닌 위원 비율. -/
abbrev composition (seats chairs vice outsiders : Nat) : Prop :=
  (chairs = 1 ∧ vice = 1 ∧ 9 ≤ seats ∧ seats ≤ 15) ∧ (outsiders ≤ seats ∧ majority outsiders seats)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 지역농림어업 발전사업 심의위원회 중 ‘9명 이상 15명 이내’. -/
abbrev bound5p3 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 15

/-- 제6조. 지역농림어업 발전사업의 추진대상 중 각 호의 결합(모두). -/
abbrev allItems6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제1항. 사업추진계획의 수립 및 확정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제5항. 사업타당성 심의 및 민간 운영기관 지정 중 각 호의 결합(모두). -/
abbrev allItems8p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제8조제6항. 사업타당성 심의 및 민간 운영기관 지정 중 ‘60일 이내’. -/
abbrev bound8p6 (days : Nat) : Prop :=
  days ≤ 60

/-- 제8조제7항. 사업타당성 심의 및 민간 운영기관 지정 중 ‘30일 이내’. -/
abbrev bound8p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제1항. 협약의 해지 및 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항. 지역농림어업 발전사업의 추진 현황 공개 중 ‘매년’의 주기. -/
abbrev annual12p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제2항. 지역농림어업 발전사업의 추진 현황 공개 중 ‘매년’의 주기. -/
abbrev annual12p2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.RegionalFarmProjects
