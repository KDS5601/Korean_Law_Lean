import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 물류시설의 개발 및 운영에 관한 법률 -/

namespace KoreanLaw.LogisticsFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«물류시설» : LegalTerm .logisticsFacilities :=
  ⟨"물류시설", "제2조제1호", "“물류시설”이란 다음 각 목의 시설을 말한다.\n가. 화물의 운송ㆍ보관ㆍ하역을 위한 시설\n나. 화물의 운송ㆍ보관ㆍ하역과 관련된 가공ㆍ조립ㆍ분류ㆍ수리ㆍ포장ㆍ상표부착ㆍ판매ㆍ정보통신 등의 활동을 위한 시설\n다. 물류의 공동화ㆍ자동화 및 정보화를 위한 시설\n라. 가목부터 다목까지의 시설이 모여 있는 물류터미널 및 물류단지"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«물류터미널» : LegalTerm .logisticsFacilities :=
  ⟨"물류터미널", "제2조제2호", "“물류터미널”이란 화물의 집화(集貨)ㆍ하역(荷役) 및 이와 관련된 분류ㆍ포장ㆍ보관ㆍ가공ㆍ조립 또는 통관 등에 필요한 기능을 갖춘 시설물을 말한다. 다만, 가공ㆍ조립 시설은 대통령령으로 정하는 규모 이하의 것이어야 한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«물류터미널사업» : LegalTerm .logisticsFacilities :=
  ⟨"물류터미널사업", "제2조제3호", "“물류터미널사업”이란 물류터미널을 경영하는 사업으로서 복합물류터미널사업과 일반물류터미널사업을 말한다. 다만, 다음 각 목의 시설물을 경영하는 사업은 제외한다.\n가. 「항만법」 제2조제5호의 항만시설 중 항만구역 안에 있는 화물하역시설 및 화물보관ㆍ처리 시설\n나. 「공항시설법」 제2조제7호의 공항시설 중 공항구역 안에 있는 화물운송을 위한 시설과 그 부대시설 및 지원시설\n다. 「철도사업법」 제2조제8호에 따른 철도사업자가 그 사업에 사용하는 화물운송ㆍ하역 및 보관 시설\n라. 「유통산업발전법」 제2조제15호 및 제16호의 집배송시설 및 공동집배송센터"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«복합물류터미널사업» : LegalTerm .logisticsFacilities :=
  ⟨"복합물류터미널사업", "제2조제4호", "“복합물류터미널사업”이란 두 종류 이상의 운송수단 간의 연계운송을 할 수 있는 규모 및 시설을 갖춘 물류터미널사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«일반물류터미널사업» : LegalTerm .logisticsFacilities :=
  ⟨"일반물류터미널사업", "제2조제5호", "“일반물류터미널사업”이란 물류터미널사업 중 복합물류터미널사업을 제외한 것을 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«물류창고» : LegalTerm .logisticsFacilities :=
  ⟨"물류창고", "제2조제5호의2", "“물류창고”란 화물의 저장ㆍ관리, 집화ㆍ배송 및 수급조정 등을 위한 보관시설(주문 수요를 예측하여 소형ㆍ경량 위주의 화물을 미리 보관하고 소비자의 주문에 대응하여 즉시 배송하기 위한 주문배송시설을 포함한다)ㆍ보관장소 또는 이와 관련된 하역ㆍ분류ㆍ포장ㆍ상표부착 등에 필요한 기능을 갖춘 시설을 말한다."⟩

/-- 제2조제5호의3. 정의 선언. -/
def «정의».«물류창고업» : LegalTerm .logisticsFacilities :=
  ⟨"물류창고업", "제2조제5호의3", "“물류창고업”이란 화주(貨主)의 수요에 따라 유상으로 물류창고에 화물을 보관하거나 이와 관련된 하역ㆍ분류ㆍ포장ㆍ상표부착 등을 하는 사업을 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 것은 제외한다.\n가. 「주차장법」에 따른 주차장에서 자동차의 보관, 「자전거 이용 활성화에 관한 법률」에 따른 자전거 주차장에서 자전거의 보관\n나. 「철도사업법」에 따른 철도사업자가 여객의 수하물 또는 소화물을 보관하는 것\n다. 그 밖에 「위험물안전관리법」에 따른 위험물저장소에 보관하는 것 등 국토교통부와 해양수산부의 공동부령으로 정하는 것"⟩

/-- 제2조제5호의4. 정의 선언. -/
def «정의».«스마트물류센터» : LegalTerm .logisticsFacilities :=
  ⟨"스마트물류센터", "제2조제5호의4", "“스마트물류센터”란 첨단물류시설 및 설비, 운영시스템 등을 도입하여 저비용ㆍ고효율ㆍ안전성ㆍ친환경성 등에서 우수한 성능을 발휘할 수 있는 물류창고로서 제21조의4제1항에 따라 국토교통부장관의 인증을 받은 물류창고를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«물류단지» : LegalTerm .logisticsFacilities :=
  ⟨"물류단지", "제2조제6호", "“물류단지”란 물류단지시설과 지원시설을 집단적으로 설치ㆍ육성하기 위하여 제22조 또는 제22조의2에 따라 지정ㆍ개발하는 일단(一團)의 토지 및 시설로서 도시첨단물류단지와 일반물류단지를 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«도시첨단물류단지» : LegalTerm .logisticsFacilities :=
  ⟨"도시첨단물류단지", "제2조제6호의2", "“도시첨단물류단지”란 도시 내 물류를 지원하고 물류ㆍ유통산업 및 물류ㆍ유통과 관련된 산업의 육성과 개발을 촉진하려는 목적으로 도시첨단물류단지시설과 지원시설을 집단적으로 설치하기 위하여 「국토의 계획 및 이용에 관한 법률」에 따른 도시지역에 제22조의2에 따라 지정ㆍ개발하는 일단의 토지 및 시설을 말한다."⟩

/-- 제2조제6호의3. 정의 선언. -/
def «정의».«일반물류단지» : LegalTerm .logisticsFacilities :=
  ⟨"일반물류단지", "제2조제6호의3", "“일반물류단지”란 물류단지 중 도시첨단물류단지를 제외한 것을 말한다."⟩

/-- 제2조제6호의4. 정의 선언. -/
def «정의».«물류단지시설» : LegalTerm .logisticsFacilities :=
  ⟨"물류단지시설", "제2조제6호의4", "“물류단지시설”이란 일반물류단지시설과 도시첨단물류단지시설을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«일반물류단지시설» : LegalTerm .logisticsFacilities :=
  ⟨"일반물류단지시설", "제2조제7호", "“일반물류단지시설”이란 화물의 운송ㆍ집화ㆍ하역ㆍ분류ㆍ포장ㆍ가공ㆍ조립ㆍ통관ㆍ보관ㆍ판매ㆍ정보처리 등을 위하여 일반물류단지 안에 설치되는 다음 각 목의 시설을 말한다.\n가. 물류터미널 및 창고\n나. 「유통산업발전법」 제2조제3호ㆍ제8호ㆍ제16호 및 제17조의2의 대규모점포ㆍ전문상가단지ㆍ공동집배송센터 및 중소유통공동도매물류센터\n다. 「농수산물유통 및 가격안정에 관한 법률」 제2조제2호ㆍ제5호 및 제12호의 농수산물도매시장ㆍ농수산물공판장 및 농수산물종합유통센터\n라. 「궤도운송법」에 따른 궤도사업을 경영하는 자가 그 사업에 사용하는 화물의 운송ㆍ하역 및 보관 시설\n마. 「축산물위생관리법」 제2조제11호의 작업장\n바. 「농업협동조합법」ㆍ「수산업협동조합법」ㆍ「산림조합법」ㆍ「중소기업협동조합법」 또는 「협동조합 기본법」에 따른 조합 또는 그 중앙회(연합회를 포함한다)가 설치하는 구매사업 또는 판매사업 관련 시설\n사. 「화물자동차 운수사업법」 제2조제2호의 화물자동차운수사업에 이용되는 차고, 화물취급소, 그 밖에 화물의 처리를 위한 시설\n아. 「약사법」 제44조제2항제2호의 의약품 도매상의 창고 및 영업소시설\n자. 그 밖에 물류기능을 가진 시설로서 대통령령으로 정하는 시설\n차. 가목부터 자목까지의 시설에 딸린 시설(제8호가목 또는 나목의 시설로서 가목부터 자목까지의 시설과 동일한 건축물에 설치되는 시설을 포함한다)"⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«도시첨단물류단지시설» : LegalTerm .logisticsFacilities :=
  ⟨"도시첨단물류단지시설", "제2조제7호의2", "“도시첨단물류단지시설”이란 도시 내 물류를 지원하고 물류ㆍ유통산업 및 물류ㆍ유통과 관련된 산업의 육성과 개발을 목적으로 도시첨단물류단지 안에 설치되는 다음 각 목의 시설을 말한다.\n가. 제7호가목부터 자목까지의 시설 중에서 도시 내 물류ㆍ유통기능 증진을 위한 시설\n나. 「산업입지 및 개발에 관한 법률」 제2조제7호의2에 따른 공장, 지식산업 관련 시설, 정보통신산업 관련 시설, 교육ㆍ연구시설 중 첨단산업과 관련된 시설로서 국토교통부령으로 정하는 물류ㆍ유통 관련 시설\n다. 그 밖에 도시 내 물류ㆍ유통기능 증진을 위한 시설로서 대통령령으로 정하는 시설\n라. 가목부터 다목까지의 시설에 딸린 시설"⟩

/-- 제2조제7호의3. 정의 선언. -/
def «정의».«복합용지» : LegalTerm .logisticsFacilities :=
  ⟨"복합용지", "제2조제7호의3", "“복합용지”란 제7호의2, 제8호, 제9호나목에서 마목까지의 시설을 하나의 용지에 전부 또는 일부 설치하기 위한 용지를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«지원시설» : LegalTerm .logisticsFacilities :=
  ⟨"지원시설", "제2조제8호", "“지원시설”이란 물류단지시설의 운영을 효율적으로 지원하기 위하여 물류단지 안에 설치되는 다음 각 목의 시설을 말한다. 다만, 가목 또는 나목의 시설로서 제7호가목부터 자목까지의 시설과 동일한 건축물에 설치되는 시설은 제외한다.\n가. 대통령령으로 정하는 가공ㆍ제조 시설\n나. 정보처리시설\n다. 금융ㆍ보험ㆍ의료ㆍ교육ㆍ연구ㆍ업무 시설\n라. 물류단지의 종사자 및 이용자의 생활과 편의를 위한 시설\n마. 그 밖에 물류단지의 기능 증진을 위한 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«물류단지개발사업» : LegalTerm .logisticsFacilities :=
  ⟨"물류단지개발사업", "제2조제9호", "“물류단지개발사업”이란 물류단지를 조성하기 위하여 시행하는 다음 각 목의 사업으로서 도시첨단물류단지개발사업과 일반물류단지개발사업을 말한다.\n가. 물류단지시설 및 지원시설의 용지조성사업과 건축사업\n나. 도로ㆍ철도ㆍ궤도ㆍ항만 또는 공항 시설 등의 건설사업\n다. 전기ㆍ가스ㆍ용수 등의 공급시설과 전기통신설비의 건설사업\n라. 하수도, 폐기물처리시설, 그 밖의 환경오염방지시설 등의 건설사업\n마. 그 밖에 가목부터 라목까지의 사업에 딸린 사업"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«도시첨단물류단지개발사업» : LegalTerm .logisticsFacilities :=
  ⟨"도시첨단물류단지개발사업", "제2조제10호", "“도시첨단물류단지개발사업”이란 물류단지개발사업 중 도시첨단물류단지를 조성하기 위하여 시행하는 사업을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«일반물류단지개발사업» : LegalTerm .logisticsFacilities :=
  ⟨"일반물류단지개발사업", "제2조제11호", "“일반물류단지개발사업”이란 물류단지개발사업 중 도시첨단물류단지사업을 제외한 것을 말한다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«사업자협회» : Institution .logisticsFacilities :=
  ⟨"사업자협회", "제19조제1항", .optional, "복합물류터미널사업자 및 일반물류터미널을 경영하는 자는 물류터미널사업의 건전한 발전과 사업자의 공동이익을 도모하기 위하여 대통령령으로 정하는 바에 따라 사업자협회(이하 “물류터미널사업협회”라 한다)를 설립할 수 있다."⟩

/-- 제22조의7제2항. 설치 선언. -/
def «설치».«실수요검증위원회» : Institution .logisticsFacilities :=
  ⟨"실수요검증위원회", "제22조의7제2항", .optional, "물류단지지정권자는 제1항에 따른 실수요 검증을 실시하기 위하여 필요한 경우 실수요검증위원회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제32조제1항. 제27조제2항제5호 시행자의 물류단지 토지 수용·사용에 필요한 사업대상 면적 매입 하한. -/
abbrev privatePurchase (itemFive exercising : Prop) (totalArea boughtArea : Nat) : Prop :=
  itemFive ∧ exercising → totalArea > 0 ∧ 3 * boughtArea ≥ 2 * totalArea

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 물류시설개발종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제4항. 물류시설개발종합계획의 수립절차 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제3항. 물류시설개발종합계획과 다른 계획과의 관계 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 복합물류터미널사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제5항. 복합물류터미널사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 토지등의 수용ㆍ사용 중 ‘3분의 2 이상’. -/
abbrev ratio10p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조제1항. 토지등의 수용ㆍ사용 중 ‘2분의 1 이상’. -/
abbrev ratio10p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제13조제3항. 국ㆍ공유지의 처분제한 중 ‘30일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제3항. 사업의 승계 중 ‘10일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제17조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항제3호. 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound17p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제1항제4호. 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound17p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제1항. 과징금 중 ‘5천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제19조제2항. 물류터미널사업협회 중 ‘5분의 1 이상’. -/
abbrev ratio19p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제19조제2항. 물류터미널사업협회 중 ‘3분의 1 이상’. -/
abbrev ratio19p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제20조제1항. 물류터미널 개발의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조의2제2항제1호. 물류터미널의 활성화 지원 중 ‘4분의 1 이하’. -/
abbrev ratio20s2p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≤ 1 * base

/-- 제21조의2제1항. 물류창고업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의2제2항. 물류창고업의 등록 중 ‘30일 이내’. -/
abbrev bound21s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의2제4항. 물류창고업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의5제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의5제1항제3호. 인증의 취소 중 ‘3회 이상’. -/
abbrev bound21s5p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제21조의6. 인증기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조의6. 인증기관의 지정 취소 중 ‘1년 이내’. -/
abbrev bound21s6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조의6제5호. 인증기관의 지정 취소 중 ‘2년 이상’. -/
abbrev bound21s6i5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제21조의7제1항. 재정지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의8제3항. 보조금 등의 사용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의9제1항. 과징금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21s9p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조제5항. 일반물류단지의 지정 중 각 호의 결합(모두). -/
abbrev allItems22p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제22조의2제1항. 도시첨단물류단지의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의2제4항. 도시첨단물류단지의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의3제1항. 토지소유자 등의 동의 중 ‘2분의 1 이상’. -/
abbrev ratio22s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제22조의3제1항. 토지소유자 등의 동의 중 ‘2분의 1 이상’. -/
abbrev ratio22s3p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제23조제3항. 물류단지지정의 고시 등 중 ‘14일 이상’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제25조제2항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 물류단지지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항제2호. 물류단지지정의 해제 중 ‘20년 이상’. -/
abbrev bound26p2i2 (years : Nat) : Prop :=
  years ≥ 20

/-- 제26조제3항. 물류단지지정의 해제 중 ‘14일 이상’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제29조제2항. 실시계획승인의 고시 중 ‘14일 이상’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제32조제1항. 토지등의 수용ㆍ사용 중 ‘3분의 2 이상’. -/
abbrev ratio32p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제46조제6항. 물류단지개발사업의 준공인가 중 ‘15일 이내’. -/
abbrev bound46p6 (days : Nat) : Prop :=
  days ≤ 15

/-- 제49조. 물류단지개발 관련 사업에 대한 준용 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조의3제4항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual50s3p4 (years : Nat) : Prop :=
  years = 1

/-- 제52조의2제4항. 물류단지의 재정비 중 각 호의 결합(모두). -/
abbrev allItems52s2p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제52조의3제1항. 지정ㆍ승인ㆍ인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제55조제2항. 물류단지관리계획 중 각 호의 결합(모두). -/
abbrev allItems55p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제59조의4제3항. 물류 교통ㆍ환경 정비지구의 지정 신청 중 ‘14일 이상’. -/
abbrev bound59s4p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제59조의4제3항. 물류 교통ㆍ환경 정비지구의 지정 신청 중 ‘60일 이내’. -/
abbrev bound59s4p3n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제59조의5제2항. 물류 교통ㆍ환경 정비지구의 지정 중 ‘30일 이내’. -/
abbrev bound59s5p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제59조의6제2항. 물류 교통ㆍ환경 정비지구 지정의 해제 중 ‘14일 이상’. -/
abbrev bound59s6p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제59조의6제2항. 물류 교통ㆍ환경 정비지구 지정의 해제 중 ‘60일 이내’. -/
abbrev bound59s6p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제62조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제63조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제65조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound65p1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조제1항. 벌칙 중 ‘3천만원 이상’(원 단위). -/
abbrev amount65p1n2 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제65조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제66조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare66 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제67조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제67조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.LogisticsFacilities
