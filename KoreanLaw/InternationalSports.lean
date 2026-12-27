import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제경기대회 지원법 -/

namespace KoreanLaw.InternationalSports

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국제경기대회» : LegalTerm .internationalSports :=
  ⟨"국제경기대회", "제2조제1호", "“국제경기대회”란 다음 각 목의 대회를 말한다.\n가. 국제올림픽위원회, 국제장애인올림픽위원회가 주관하는 올림픽대회\n나. 아시아올림픽평의회, 아시아장애인올림픽위원회가 주관하는 아시아경기대회\n다. 국제대학스포츠연맹이 주관하는 세계대학경기대회\n라. 국제축구연맹이 주관하는 월드컵축구대회\n마. 세계육상연맹이 주관하는 세계육상선수권대회\n바. 세계수영연맹이 주관하는 세계수영선수권대회\n사. 그 밖에 중앙정부의 지원이 필요한 대회로서 대통령령으로 정하는 대회"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대회관련시설» : LegalTerm .internationalSports :=
  ⟨"대회관련시설", "제2조제2호", "“대회관련시설”이란 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 경기장 및 경기장에 부대되는 편의시설\n나. 선수훈련시설ㆍ선수촌ㆍ미디어촌 및 경기장 진입도로\n다. 약물검사시설\n라. 방송보도시설\n마. 그 밖에 대회와 직접 관련된 시설로서 대통령령으로 정하는 시설"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«조직위원회» : Institution .internationalSports :=
  ⟨"조직위원회", "제9조제1항", .optional, "대회의 준비 및 성공적인 개최를 위한 다음 각 호의 사업과 활동을 하기 위하여 문화체육관광부장관의 인가를 받아 대회별 조직위원회(이하 “조직위원회”라 한다)를 설립할 수 있다.\n1. 대회 종합계획의 수립 및 세부운영 계획의 수립ㆍ시행\n2. 대회관련시설의 설치ㆍ이용에 관한 계획의 수립ㆍ시행\n3. 대회를 주최하는 국제스포츠기구와의 협력\n4. 국민 참여 및 대회 관련 문화의식 고취를 위한 민간운동\n5. 그 밖에 대회의 원활한 준비 및 운영을 위하여 필요한 사항"⟩

/-- 제9조제3항. 설치 선언. -/
def «설치».«집행위원회» : Institution .internationalSports :=
  ⟨"집행위원회", "제9조제3항", .required, "조직위원회에 임원으로 위원장, 부위원장, 집행위원 및 감사를 두고, 조직위원회 업무의 효율적인 추진을 위하여 집행위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조의3제2항. 대회 유치 승인을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제10조제1항. 국가 등의 지원. 해당 협조요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제31조. 조직위원회 이외의 자가 해당 대회조직위원회 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제32조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
조직위원회의 임직원과 제11조에 따라 법인 또는 단체로부터 조직위원회에 파견된 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 대회 유치 승인 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조의3제1항. 승인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제3항. 대회에 대한 사전ㆍ사후평가 중 ‘6개월 이내’. -/
abbrev bound7p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제4항. 대회에 대한 사전ㆍ사후평가 중 ‘9개월 이내’. -/
abbrev bound7p4 (months : Nat) : Prop :=
  months ≤ 9

/-- 제20조. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제4항. 사업계획의 수립ㆍ시행 중 ‘40일 이내’. -/
abbrev bound21p4 (days : Nat) : Prop :=
  days ≤ 40

/-- 제25조제3항. 시행자 사업계획의 승인 중 ‘14일 이상’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제33조. 벌칙 중 ‘5년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.InternationalSports
