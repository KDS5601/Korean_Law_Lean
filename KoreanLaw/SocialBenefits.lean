import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사회보장급여의 이용ㆍ제공 및 수급권자 발굴에 관한 법률 -/

namespace KoreanLaw.SocialBenefits

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사회보장급여» : LegalTerm .socialBenefits :=
  ⟨"사회보장급여", "제2조제1호", "“사회보장급여”란 제5호의 보장기관이 「사회보장기본법」 제3조제1호에 따라 제공하는 현금, 현물, 서비스 및 그 이용권을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수급권자» : LegalTerm .socialBenefits :=
  ⟨"수급권자", "제2조제2호", "“수급권자”란 「사회보장기본법」 제9조에 따른 사회보장급여를 제공받을 권리를 가진 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수급자» : LegalTerm .socialBenefits :=
  ⟨"수급자", "제2조제3호", "“수급자”란 사회보장급여를 받고 있는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지원대상자» : LegalTerm .socialBenefits :=
  ⟨"지원대상자", "제2조제4호", "“지원대상자”란 사회보장급여를 필요로 하는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보장기관» : LegalTerm .socialBenefits :=
  ⟨"보장기관", "제2조제5호", "“보장기관”이란 관계 법령 등에 따라 사회보장급여를 제공하는 국가기관과 지방자치단체를 말한다."⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«시ㆍ도사회보장위원회» : Institution .socialBenefits :=
  ⟨"시ㆍ도사회보장위원회", "제40조제1항", .required, "시ㆍ도지사는 시ㆍ도의 사회보장 증진을 위하여 시ㆍ도사회보장위원회를 둔다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«지역사회보장협의체_제41조제1항» : Institution .socialBenefits :=
  ⟨"지역사회보장협의체", "제41조제1항", .required, "시장ㆍ군수ㆍ구청장은 지역의 사회보장을 증진하고, 사회보장과 관련된 서비스를 제공하는 관계 기관ㆍ법인ㆍ단체ㆍ시설과 연계ㆍ협력을 강화하기 위하여 해당 시ㆍ군ㆍ구에 지역사회보장협의체를 둔다."⟩

/-- 제41조제4항. 설치 선언. -/
def «설치».«실무협의체» : Institution .socialBenefits :=
  ⟨"실무협의체", "제41조제4항", .required, "지역사회보장협의체의 업무를 효율적으로 수행하기 위하여 지역사회보장협의체에 실무협의체를 둔다."⟩

/-- 제41조제7항. 설치 선언. -/
def «설치».«지역사회보장협의체_제41조제7항» : Institution .socialBenefits :=
  ⟨"지역사회보장협의체", "제41조제7항", .required, "특별자치시장 및 시장ㆍ군수ㆍ구청장은 읍ㆍ면ㆍ동 단위로 읍ㆍ면ㆍ동의 사회보장 관련 업무의 원활한 수행을 위하여 해당 읍ㆍ면ㆍ동에 읍ㆍ면ㆍ동 단위 지역사회보장협의체를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제4항. 정보공유 등의 협조 요청. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제29조제7항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
한국사회보장정보원의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application3 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제7조제1항. 수급자격의 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제4항. 수급자격의 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조의2제1항. 사회보장 전산관리번호의 부여 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제4항. 정보공유 등의 협조 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제5항. 정보공유 등의 협조 요청 중 ‘30일 이내’. -/
abbrev bound11p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제5항. 정보공유 등의 협조 요청 중 ‘30일 이내’. -/
abbrev bound11p5n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제5항. 정보공유 등의 협조 요청 중 ‘30일 이내’. -/
abbrev bound11p5n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항제3호. 자료 또는 정보의 처리 등 중 ‘3개월 이상’. -/
abbrev bound12p1i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제12조제1항제7호. 자료 또는 정보의 처리 등 중 ‘3개월 이상’. -/
abbrev bound12p1i7 (months : Nat) : Prop :=
  months ≥ 3

/-- 제12조제1항제8호. 자료 또는 정보의 처리 등 중 ‘3개월 이상’. -/
abbrev bound12p1i8 (months : Nat) : Prop :=
  months ≥ 3

/-- 제12조제1항제9호. 자료 또는 정보의 처리 등 중 ‘3개월 이상’. -/
abbrev bound12p1i9 (months : Nat) : Prop :=
  months ≥ 3

/-- 제12조의2제2항. 발굴조사의 실시 및 실태점검 중 ‘매년’의 주기. -/
abbrev annual12s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제17조제1항. 이의신청 중 ‘90일 이내’. -/
abbrev bound17p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제17조제1항. 이의신청 중 ‘60일 이내’. -/
abbrev bound17p1n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제17조제2항. 이의신청 중 ‘10일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제2항. 이의신청 중 ‘10일 이내’. -/
abbrev bound17p2n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제19조의2제1항. 사회보장급여 부정수급 실태조사 중 ‘3년마다’. -/
abbrev cycle19s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제30조제2항. 사회보장정보의 보호대책 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual30p2 (years : Nat) : Prop :=
  years = 1

/-- 제31조. 사회보장정보 침해행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제1항. 지역사회보장에 관한 계획의 수립 중 ‘4년마다’. -/
abbrev cycle35p1 (years : Nat) : Prop :=
  years = 4

/-- 제35조제1항. 지역사회보장에 관한 계획의 수립 중 ‘매년’의 주기. -/
abbrev annual35p1 (years : Nat) : Prop :=
  years = 1

/-- 제36조제1항. 지역사회보장계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems36p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제36조제2항. 지역사회보장계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems36p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제36조제3항. 지역사회보장계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems36p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제40조제4항. 시ㆍ도사회보장위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p4 (item1 item2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제53조의2제1항. 신고포상금의 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제54조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제54조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제54조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound54p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제55조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제55조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.SocialBenefits
