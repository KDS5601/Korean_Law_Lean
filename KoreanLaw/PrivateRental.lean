import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 민간임대주택에 관한 특별법 -/

namespace KoreanLaw.PrivateRental

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«민간임대주택» : LegalTerm .privateRental :=
  ⟨"민간임대주택", "제2조제1호", "“민간임대주택”이란 임대 목적으로 제공하는 주택[토지를 임차하여 건설된 주택 및 오피스텔 등 대통령령으로 정하는 준주택(이하 “준주택”이라 한다) 및 대통령령으로 정하는 일부만을 임대하는 주택을 포함한다. 이하 같다]으로서 임대사업자가 제5조에 따라 등록한 주택을 말하며, 민간건설임대주택과 민간매입임대주택으로 구분한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«민간건설임대주택» : LegalTerm .privateRental :=
  ⟨"민간건설임대주택", "제2조제2호", "“민간건설임대주택”이란 다음 각 목의 어느 하나에 해당하는 민간임대주택을 말한다.\n가. 임대사업자가 임대를 목적으로 건설하여 임대하는 주택\n나. 「주택법」 제4조에 따라 등록한 주택건설사업자가 같은 법 제15조에 따라 사업계획승인을 받아 건설한 주택 중 사용검사 때까지 분양되지 아니하여 임대하는 주택"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«민간매입임대주택» : LegalTerm .privateRental :=
  ⟨"민간매입임대주택", "제2조제3호", "“민간매입임대주택”이란 임대사업자가 매매 등으로 소유권을 취득하여 임대하는 민간임대주택을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공공지원민간임대주택» : LegalTerm .privateRental :=
  ⟨"공공지원민간임대주택", "제2조제4호", "“공공지원민간임대주택”이란 임대사업자가 다음 각 목의 어느 하나에 해당하는 민간임대주택을 10년 이상 임대할 목적으로 취득하여 이 법에 따른 임대료 및 임차인의 자격 제한 등을 받아 임대하는 민간임대주택을 말한다.\n가. 「주택도시기금법」에 따른 주택도시기금(이하 “주택도시기금”이라 한다)의 출자를 받아 건설 또는 매입하는 민간임대주택\n나. 「주택법」 제2조제24호에 따른 공공택지 또는 이 법 제18조제2항에 따라 수의계약 등으로 공급되는 토지 및 「혁신도시 조성 및 발전에 관한 특별법」 제2조제6호에 따른 종전부동산(이하 “종전부동산”이라 한다)을 매입 또는 임차하여 건설하는 민간임대주택\n다. 제21조제2호에 따라 용적률을 완화 받거나 「국토의 계획 및 이용에 관한 법률」 제30조에 따라 용도지역 변경을 통하여 용적률을 완화 받아 건설하는 민간임대주택\n라. 제22조에 따라 지정되는 공공지원민간임대주택 공급촉진지구에서 건설하는 민간임대주택\n마. 그 밖에 국토교통부령으로 정하는 공공지원을 받아 건설 또는 매입하는 민간임대주택"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«장기일반민간임대주택» : LegalTerm .privateRental :=
  ⟨"장기일반민간임대주택", "제2조제5호", "“장기일반민간임대주택”이란 임대사업자가 공공지원민간임대주택이 아닌 주택을 10년 이상 임대할 목적으로 취득하여 임대하는 민간임대주택[아파트(「주택법」 제2조제20호의 도시형 생활주택이 아닌 것을 말한다)를 임대하는 민간매입임대주택은 제외한다]을 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«단기민간임대주택» : LegalTerm .privateRental :=
  ⟨"단기민간임대주택", "제2조제6호의2", "“단기민간임대주택”이란 임대사업자가 6년 이상 임대할 목적으로 취득하여 임대하는 민간임대주택[아파트(「주택법」 제2조제20호의 도시형 생활주택이 아닌 것을 말한다)는 제외한다]을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«임대사업자» : LegalTerm .privateRental :=
  ⟨"임대사업자", "제2조제7호", "“임대사업자”란 「공공주택 특별법」 제4조제1항에 따른 공공주택사업자(이하 “공공주택사업자”라 한다)가 아닌 자로서 1호 이상의 민간임대주택을 취득하여 임대하는 사업을 할 목적으로 제5조에 따라 등록한 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«주택임대관리업» : LegalTerm .privateRental :=
  ⟨"주택임대관리업", "제2조제10호", "“주택임대관리업”이란 주택의 소유자로부터 임대관리를 위탁받아 관리하는 업(業)을 말하며, 다음 각 목으로 구분한다.\n가. 자기관리형 주택임대관리업: 주택의 소유자로부터 주택을 임차하여 자기책임으로 전대(轉貸)하는 형태의 업\n나. 위탁관리형 주택임대관리업: 주택의 소유자로부터 수수료를 받고 임대료 부과ㆍ징수 및 시설물 유지ㆍ관리 등을 대행하는 형태의 업"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«주택임대관리업자» : LegalTerm .privateRental :=
  ⟨"주택임대관리업자", "제2조제11호", "“주택임대관리업자”란 주택임대관리업을 하기 위하여 제7조제1항에 따라 등록한 자를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«공공지원민간임대주택 공급촉진지구» : LegalTerm .privateRental :=
  ⟨"공공지원민간임대주택 공급촉진지구", "제2조제12호", "“공공지원민간임대주택 공급촉진지구”란 공공지원민간임대주택의 공급을 촉진하기 위하여 제22조에 따라 지정하는 지구를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«역세권등» : LegalTerm .privateRental :=
  ⟨"역세권등", "제2조제13호", "“역세권등”이란 다음 각 목의 어느 하나에 해당하는 시설부터 1킬로미터 거리 이내에 위치한 지역을 말한다. 이 경우 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다)는 해당 지방자치단체의 조례로 그 거리를 50퍼센트의 범위에서 증감하여 달리 정할 수 있다.\n가. 「철도의 건설 및 철도시설 유지관리에 관한 법률」, 「철도산업발전기본법」 및 「도시철도법」에 따라 건설 및 운영되는 철도역\n나. 「간선급행버스체계의 건설 및 운영에 관한 특별법」 제2조제3호다목에 따른 환승시설\n다. 「산업입지 및 개발에 관한 법률」 제2조제8호에 따른 산업단지\n라. 「수도권정비계획법」 제2조제3호에 따른 인구집중유발시설로서 대통령령으로 정하는 시설\n마. 그 밖에 해당 지방자치단체의 조례로 정하는 시설"⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«주거지원대상자» : LegalTerm .privateRental :=
  ⟨"주거지원대상자", "제2조제14호", "“주거지원대상자”란 청년ㆍ신혼부부 등 주거지원이 필요한 사람으로서 국토교통부령으로 정하는 요건을 충족하는 사람을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«복합지원시설» : LegalTerm .privateRental :=
  ⟨"복합지원시설", "제2조제15호", "“복합지원시설”이란 공공지원민간임대주택에 거주하는 임차인 등의 경제활동과 일상생활을 지원하는 시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«공공지원민간임대주택 통합심의위원회» : Institution .privateRental :=
  ⟨"공공지원민간임대주택 통합심의위원회", "제32조제1항", .required, "지정권자는 도시계획ㆍ건축ㆍ환경ㆍ교통ㆍ재해 등 지구계획 승인과 관련된 다음 각 호의 사항을 검토 및 심의하기 위하여 공공지원민간임대주택 통합심의위원회(이하 “통합심의위원회”라 한다)를 둔다.\n1. 「국토의 계획 및 이용에 관한 법률」에 따른 도시ㆍ군관리계획 관련 사항\n2. 「대도시권 광역교통 관리에 관한 특별법」에 따른 광역교통개선대책\n3. 「도시교통정비 촉진법」에 따른 교통영향평가\n4. 「산지관리법」에 따라 촉진지구에 속한 산지의 이용계획\n5. 「에너지이용 합리화법」에 따른 에너지사용계획\n6. 「자연재해대책법」에 따른 재해영향평가등\n7. 「교육환경 보호에 관한 법률」에 따른 교육환경에 대한 평가\n8. 「경관법」에 따른 사전경관계획\n9. 「건축법」에 따른 건축 심의\n10. 그 밖에 지정권자가 필요하다고 인정하여 통합심의위원회의 회의에 부치는 사항"⟩

/-- 제55조제1항. 설치 선언. -/
def «설치».«임대주택분쟁조정위원회» : Institution .privateRental :=
  ⟨"임대주택분쟁조정위원회", "제55조제1항", .required, "시장ㆍ군수ㆍ구청장은 임대주택[민간임대주택 및 공공임대주택을 말한다. 이하 같다]에 관한 학식 및 경험이 풍부한 자 등으로 임대주택분쟁조정위원회(이하 “조정위원회”라 한다)를 구성한다."⟩

/-- 제60조의2제5항. 설치 선언. -/
def «설치».«임대인정보공개심의위원회» : Institution .privateRental :=
  ⟨"임대인정보공개심의위원회", "제60조의2제5항", .required, "제1항 각 호의 사항의 공개 여부를 심의하기 위하여 국토교통부에 임대인정보공개심의위원회를 둔다. 이 경우 임대인정보공개심의위원회의 구성ㆍ운영 등에 필요한 사항은 대통령령으로 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제3항. 등록사항 변경 신고 의무와 국토교통부령으로 정한 경미한 사항의 예외. -/
abbrev changeReport (registered intendsChange minorChange reported : Prop) : Prop :=
  registered ∧ intendsChange ∧ ¬minorChange → reported

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4호. ‘공공지원민간임대주택’의 정의 중 ‘10년 이상’. -/
abbrev bound2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제2조제5호. ‘장기일반민간임대주택’의 정의 중 ‘10년 이상’. -/
abbrev bound2i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제2조제6호의2. ‘단기민간임대주택’의 정의 중 ‘6년 이상’. -/
abbrev bound2i6s2 (years : Nat) : Prop :=
  years ≥ 6

/-- 제4조제2항. 국가 등의 지원 중 ‘2명 이상’. -/
abbrev bound4p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제5조제4항. 임대사업자의 등록 중 ‘7일 이내’. -/
abbrev bound5p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제5조제7항. 임대사업자의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의3제4항. 조합원 모집신고 및 공개모집 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조의5제2항. 청약 철회 및 가입비등의 반환 등 중 ‘30일 이내’. -/
abbrev bound5s5p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조의5제4항. 청약 철회 및 가입비등의 반환 등 중 ‘7일 이내’. -/
abbrev bound5s5p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제5조의5제5항. 청약 철회 및 가입비등의 반환 등 중 ‘10일 이내’. -/
abbrev bound5s5p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제5조의6. 임대사업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 임대사업자 등록의 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item12s2 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제6조제1항제12호의2. 임대사업자 등록의 말소 중 ‘2회 이상’. -/
abbrev bound6p1i12s2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제6조제1항제13호. 임대사업자 등록의 말소 중 ‘3회 이상’. -/
abbrev bound6p1i13 (times : Nat) : Prop :=
  times ≥ 3

/-- 제6조제4항. 임대사업자 등록의 말소 중 ‘7일 이내’. -/
abbrev bound6p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제7조제4항. 주택임대관리업의 등록 중 ‘5일 이내’. -/
abbrev bound7p4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제8조제1호. 주택임대관리업의 등록기준 중 ‘1억원 이상’(원 단위). -/
abbrev amount8i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제9조. 주택임대관리업의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제1항. 주택임대관리업의 등록말소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제1항. 주택임대관리업의 등록말소 등 중 ‘1년 이내’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제1항제2호. 주택임대관리업의 등록말소 등 중 ‘2회 이상’. -/
abbrev bound10p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제10조제1항제4호. 주택임대관리업의 등록말소 등 중 ‘1년 이상’. -/
abbrev bound10p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제2항. 주택임대관리업의 등록말소 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount10p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제4항. 토지 등의 우선 공급 중 ‘4년 이하’. -/
abbrev bound18p4 (years : Nat) : Prop :=
  years ≤ 4

/-- 제21조의2제1항. 용적률의 완화로 건설되는 주택의 공급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의2제1항제4호. 용적률의 완화로 건설되는 주택의 공급 등 중 ‘20년 이상’. -/
abbrev bound21s2p1i4 (years : Nat) : Prop :=
  years ≥ 20

/-- 제22조제1항. 촉진지구의 지정 중 각 호의 결합(모두). -/
abbrev allItems22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제23조제5항. 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 촉진지구의 지정 절차 중 ‘30일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제4항. 촉진지구 지정 등의 고시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 촉진지구 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항제1호. 촉진지구 지정의 해제 중 ‘2년 이내’. -/
abbrev bound27p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제3항. 다른 법률에 따른 인가ㆍ허가 등의 의제 중 ‘30일 이내’. -/
abbrev bound29p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제1항. 관계 법률에 관한 특례 중 ‘90일 이내’. -/
abbrev bound30p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제30조제3항. 관계 법률에 관한 특례 중 ‘30일 이내’. -/
abbrev bound30p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제4항. 관계 법률에 관한 특례 중 ‘40일 이내’. -/
abbrev bound30p4 (days : Nat) : Prop :=
  days ≤ 40

/-- 제31조제2항. 개발제한구역에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항제1호. 개발제한구역에 관한 특례 중 ‘2년 이내’. -/
abbrev bound31p2i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제2항. 공공지원민간임대주택 통합심의위원회 중 ‘24명 이내’. -/
abbrev bound32p2 (people : Nat) : Prop :=
  people ≤ 24

/-- 제32조제3항제3호. 공공지원민간임대주택 통합심의위원회 중 ‘1명 이상’. -/
abbrev bound32p3i3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제32조제4항. 공공지원민간임대주택 통합심의위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes32p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제34조제1항. 토지등의 수용 등 중 ‘3분의 2 이상’. -/
abbrev ratio34p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제34조제1항. 토지등의 수용 등 중 ‘2분의 1 이상’. -/
abbrev ratio34p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제36조제1항. 「국유재산법」 등에 관한 특례 중 ‘50년 이내’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 50

/-- 제40조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제6항. 민간임대주택의 공급 중 ‘7일 이내’. -/
abbrev bound42p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제42조의6제1항. 자료요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation42s6p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제43조제4항. 임대의무기간 및 양도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제4항제2호. 임대의무기간 및 양도 등 중 ‘20년 이상’. -/
abbrev bound43p4i2 (years : Nat) : Prop :=
  years ≥ 20

/-- 제43조제4항제2호. 임대의무기간 및 양도 등 중 ‘20년 이상’. -/
abbrev bound43p4i2n2 (years : Nat) : Prop :=
  years ≥ 20

/-- 제44조제3항. 임대료 중 ‘1년 이내’. -/
abbrev bound44p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제46조제1항. 임대차계약 신고 중 ‘3개월 이내’. -/
abbrev bound46p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제46조제4항. 임대차계약 신고 중 ‘10일 이내’. -/
abbrev bound46p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제47조제2항. 표준임대차계약서 중 각 호의 결합(모두). -/
abbrev allItems47p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제49조제1항. 임대보증금에 대한 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조제7항. 임대보증금에 대한 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제2항. 임차인대표회의 중 ‘30일 이내’. -/
abbrev bound52p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제55조제2항. 임대주택분쟁조정위원회 중 ‘10명 이내’. -/
abbrev bound55p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제55조제4항. 임대주택분쟁조정위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제55조제4항. 임대주택분쟁조정위원회 중 ‘1명 이상’. -/
abbrev bound55p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제55조제4항. 임대주택분쟁조정위원회 중 ‘6명 이상’. -/
abbrev bound55p4n2 (people : Nat) : Prop :=
  people ≥ 6

/-- 제55조제4항제1호. 임대주택분쟁조정위원회 중 ‘1년 이상’. -/
abbrev bound55p4i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제55조제4항제2호. 임대주택분쟁조정위원회 중 ‘1년 이상’. -/
abbrev bound55p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제55조제4항제3호. 임대주택분쟁조정위원회 중 ‘3년 이상’. -/
abbrev bound55p4i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제56조제1항. 분쟁의 조정신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제2항. 분쟁의 조정신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조제1항. 협회의 설립인가 등 중 ‘5인 이상’. -/
abbrev bound59p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제59조의2제1항. 임대사업 등의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem59s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제60조의2제1항. 보증금반환채무를 이행하지 아니한 임대사업자의 공개 중 ‘1억원 이상’(원 단위). -/
abbrev amount60s2p1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제60조의2제4항. 보증금반환채무를 이행하지 아니한 임대사업자의 공개 중 ‘1개월 이내’. -/
abbrev bound60s2p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제63조제1항. 가산금리 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항제2호. 가산금리 중 ‘6개월 이상’. -/
abbrev bound63p1i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제65조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제65조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제65조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제65조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound65p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제65조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제65조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제65조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound65p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제67조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제67조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount67p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제67조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p4 (item2 item2s2 item3 : Prop) : Prop :=
  item2 ∨ item2s2 ∨ item3

/-- 제67조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount67p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제67조제5항. 과태료 중 ‘100분의 10 이하’. -/
abbrev ratio67p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

end KoreanLaw.PrivateRental
