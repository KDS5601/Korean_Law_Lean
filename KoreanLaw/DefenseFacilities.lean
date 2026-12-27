import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국방ㆍ군사시설 사업에 관한 법률 -/

namespace KoreanLaw.DefenseFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국방ㆍ군사시설» : LegalTerm .defenseFacilities :=
  ⟨"국방ㆍ군사시설", "제2조제1호", "“국방ㆍ군사시설”이란 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 군사작전, 전투준비, 교육ㆍ훈련, 병영생활 등에 필요한 시설\n나. 국방ㆍ군사에 관한 연구 및 시험 시설\n다. 군용 유류(油類) 및 폭발물의 저장ㆍ처리 시설\n라. 진지(陣地) 구축시설\n마. 군사 목적을 위한 장애물 또는 폭발물에 관한 시설\n바. 대한민국에 주둔하는 외국군대의 부대시설(部隊施設)과 그 구성원ㆍ군무원ㆍ가족의 거주를 위한 주택시설 등 군사 목적을 위하여 필요한 시설\n사. 그 밖에 군부대에 부속된 시설로서 군인의 주거ㆍ복지ㆍ체육 또는 휴양 등을 위하여 필요한 시설"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국방ㆍ군사시설사업» : LegalTerm .defenseFacilities :=
  ⟨"국방ㆍ군사시설사업", "제2조제2호", "“국방ㆍ군사시설사업”이란 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 국방ㆍ군사시설의 설치ㆍ이전 및 변경에 관한 사업\n나. 국방ㆍ군사시설 또는 가목의 사업으로 인하여 이주하게 되는 이주민의 이주대책사업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«토지등» : LegalTerm .defenseFacilities :=
  ⟨"토지등", "제2조제3호", "“토지등”이란 다음 각 목의 물건 또는 권리를 말한다.\n가. 토지\n나. 토지에 관한 소유권 외의 권리\n다. 토지와 함께 국방ㆍ군사시설사업을 위하여 필요한 입목(立木)ㆍ건물과 그 밖에 토지에 정착한 물건 및 이에 관한 소유권 외의 권리\n라. 광업권, 어업권 및 양식업권 또는 물의 사용에 관한 권리\n마. 토지에 속한 흙ㆍ돌ㆍ모래 또는 자갈에 관한 권리"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«군부대주둔지» : LegalTerm .defenseFacilities :=
  ⟨"군부대주둔지", "제2조제4호", "“군부대주둔지”란 「국군조직법」에 따른 국군의 부대와 기관 및 대한민국에 주둔하는 외국군대가 군사상의 임무를 수행하기 위하여 주둔하는 곳(제4조제1항 각 호 외의 부분 전단에 따른 국방ㆍ군사시설사업계획 또는 제6조제1항 각 호 외의 부분 본문에 따른 국방ㆍ군사시설사업 실시계획의 승인을 받아 군부대주둔지로 예정된 곳을 포함한다)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«군부대부지» : LegalTerm .defenseFacilities :=
  ⟨"군부대부지", "제2조제5호", "“군부대부지”란 국방ㆍ군사시설이 설치된 부지 및 국방ㆍ군사시설의 이용ㆍ유지ㆍ관리에 필요한 부지로서 국방부장관이 「국유재산법」에 따라 관리하거나 총괄청의 승인을 받아 사용하는 토지를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«미활용 군용지» : LegalTerm .defenseFacilities :=
  ⟨"미활용 군용지", "제2조제6호", "“미활용 군용지”란 「국방개혁에 관한 법률」 제5조에 따른 국방개혁기본계획에 따라 추진되는 군부대 통폐합 및 재배치로 인하여 군부대부지로 활용되지 아니하는 토지를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제5항. 통보받은 관할 지자체장의 사업계획 주민 열람과 최소 기간. -/
abbrev inspection (notified accessible : Prop) (days : Nat) : Prop :=
  notified → accessible ∧ days ≥ 14

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 국방ㆍ군사시설사업의 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제1항제1호. 국방ㆍ군사시설사업계획의 승인 중 ‘50인 이상’. -/
abbrev bound4p1i1 (people : Nat) : Prop :=
  people ≥ 50

/-- 제4조제2항. 국방ㆍ군사시설사업계획의 승인 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제4조제5항. 국방ㆍ군사시설사업계획의 승인 중 ‘14일 이상’. -/
abbrev bound4p5 (days : Nat) : Prop :=
  days ≥ 14

/-- 제6조제3항. 국방ㆍ군사시설사업 실시계획의 승인 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제5항. 국방ㆍ군사시설사업 실시계획의 승인 중 ‘14일 이상’. -/
abbrev bound6p5 (days : Nat) : Prop :=
  days ≥ 14

/-- 제10조. 건축승인 및 준공검사 특례의 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제3항. 기부 및 양여의 특례 중 ‘매년’의 주기. -/
abbrev annual12p3 (years : Nat) : Prop :=
  years = 1

/-- 제14조의2제2항. 벌점 부과 및 입찰 참가자격 제한 중 ‘2년 이내’. -/
abbrev bound14s2p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조의3제1항. 실태조사 등 중 ‘2년마다’. -/
abbrev cycle14s3p1 (years : Nat) : Prop :=
  years = 2

/-- 제14조의3제2항. 실태조사 등 중 각 호의 결합(모두). -/
abbrev allItems14s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

end KoreanLaw.DefenseFacilities
