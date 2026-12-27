import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도심항공교통 활용 촉진 및 지원에 관한 법률 -/

namespace KoreanLaw.UrbanAirMobility

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도심항공교통» : LegalTerm .urbanAirMobility :=
  ⟨"도심항공교통", "제2조제1호", "“도심항공교통”이란 사람 또는 화물의 운송과 관련된 활동을 수행하기 위하여 개별적으로 또는 서로 유기적으로 연계되어 있는 도심형항공기, 버티포트 및 도심항공교통회랑 등의 이용ㆍ관리ㆍ운영체계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도심형항공기» : LegalTerm .urbanAirMobility :=
  ⟨"도심형항공기", "제2조제2호", "“도심형항공기”란 「항공안전법」 제2조제1호에 따른 항공기 또는 이에 준하는 기기 중 도심에서도 운항하기에 적합한 기기로서 국토교통부장관이 「국가통합교통체계효율화법」 제106조에 따른 국가교통위원회(이하 “국가교통위원회”라 한다)의 심의를 거쳐 고시한 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«버티포트» : LegalTerm .urbanAirMobility :=
  ⟨"버티포트", "제2조제3호", "“버티포트”(Vertiport)란 도심형항공기의 이륙ㆍ착륙 및 항행을 위하여 사용되는 일정한 시설과 사무시설 등 대통령령으로 정하는 시설로서 국토교통부장관이 제12조에 따라 지정ㆍ고시한 시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«도심항공교통회랑» : LegalTerm .urbanAirMobility :=
  ⟨"도심항공교통회랑", "제2조제4호", "“도심항공교통회랑”이란 국토교통부장관이 도심형항공기의 항행에 적합하다고 지정한 지구의 표면의 상공에 표시한 공간의 길을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«도심항공교통산업» : LegalTerm .urbanAirMobility :=
  ⟨"도심항공교통산업", "제2조제5호", "“도심항공교통산업”이란 다음 각 목의 어느 하나에 해당하는 산업을 말한다.\n가. 도심형항공기의 개발[도심형항공기의 기체(機體) 관련 소재ㆍ부품ㆍ장비의 개발을 포함한다]과 관련된 산업\n나. 도심항공교통의 개발ㆍ건설ㆍ운영ㆍ관리 또는 활용 등과 관련된 산업"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«실증사업구역» : LegalTerm .urbanAirMobility :=
  ⟨"실증사업구역", "제2조제6호", "“실증사업구역”이란 도심항공교통의 안전성 검증 및 운용과 관련된 기준연구와 시험운용을 촉진하기 위하여 규제특례가 적용되는 구역으로서 제6조에 따라 지정된 구역을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«시범운용구역» : LegalTerm .urbanAirMobility :=
  ⟨"시범운용구역", "제2조제7호", "“시범운용구역”이란 도심항공교통의 상용화 촉진을 위하여 사람 또는 화물의 운송, 관광비행, 비행훈련, 수색ㆍ구조ㆍ의료ㆍ응급후송 등 대통령령으로 정하는 업무에 대한 규제특례가 적용되는 구역으로서 제8조에 따라 지정된 구역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«도심항공교통사업» : LegalTerm .urbanAirMobility :=
  ⟨"도심항공교통사업", "제2조제8호", "“도심항공교통사업”이란 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 도심항공교통운송사업: 타인의 수요에 맞추어 도심형항공기를 사용하여 사람이나 화물을 운송하는 사업으로서 도심형항공기를 이용하여 다음의 어느 하나에 해당하는 운항을 하는 사업\n1) 정기편 운항: 버티포트와 버티포트 사이에 일정한 노선을 정하고 정기적인 운항계획에 따라 운항하는 도심형항공기 운항\n2) 부정기편 운항: 정기편 운항 외의 도심형항공기 운항\n나. 도심항공교통관리사업: 도심형항공기의 안전한 운항에 필요한 정보의 제공, 교통흐름 관리, 비행계획 승인 및 도심항공교통회랑 이탈 감시 등 교통관리서비스를 제공하는 사업\n다. 버티포트운영ㆍ관리사업: 제12조에 따라 지정ㆍ고시된 버티포트를 운영ㆍ관리하는 사업\n라. 도심형항공기사용사업: 도심항공교통운송사업 외의 사업으로서 타인의 수요에 맞추어 도심형항공기를 사용하여 수색ㆍ구조, 의료ㆍ응급후송 등을 하거나 도심형항공기를 이용한 비행훈련 등 국토교통부령으로 정하는 사업\n마. 그 밖에 도심항공교통사업과 관련하여 대통령령으로 정하는 사업"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«버티포트개발사업» : LegalTerm .urbanAirMobility :=
  ⟨"버티포트개발사업", "제2조제9호", "“버티포트개발사업”이란 도심형항공기의 안전한 이륙ㆍ착륙 및 항행, 다른 교통수단과의 환승 등 도심항공교통의 효율적인 처리와 상업ㆍ업무ㆍ문화ㆍ관광시설 등의 구축을 위하여 버티포트를 개발ㆍ건설하는 사업을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«도심항공교통공간정보» : LegalTerm .urbanAirMobility :=
  ⟨"도심항공교통공간정보", "제2조제10호", "“도심항공교통공간정보”란 위치정보 및 기상ㆍ소음 정보 등 도심항공교통에 필요한 정보를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«규제특례» : LegalTerm .urbanAirMobility :=
  ⟨"규제특례", "제2조제11호", "“규제특례”란 실증사업구역 또는 시범운용구역에서 규제를 완화 또는 배제하는 것으로서 제15조 및 제16조에 규정된 사항을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 도심항공교통기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 도심항공교통기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 도심항공교통기본계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제1항. 도심항공교통산업 현황조사 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 도심항공교통산업 현황조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 도심항공교통실증사업자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제4항. 도심항공교통실증사업자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제4항. 도심항공교통실증사업자의 지정 등 중 ‘6개월 이내’. -/
abbrev bound7p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제6항. 버티포트의 개발 등 중 각 호의 결합(모두). -/
abbrev allItems9p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제9항. 버티포트의 개발 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 시정명령 및 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항제1호. 시정명령 및 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound10p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제2항. 시정명령 및 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제4항. 도심항공교통사업자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제5항. 도심항공교통사업자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제5항. 도심항공교통사업자의 지정 등 중 ‘6개월 이내’. -/
abbrev bound14p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제4항. 시범운용구역에 관한 규제특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제17조제3항. 도심항공교통정보시스템 구축ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제2항. 규제신속확인 중 ‘30일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제4항. 규제신속확인 중 ‘30일 이내’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제3항. 도심항공교통산업 육성을 위한 지원시책 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제24조제5항. 전문인력의 양성 및 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제5항제3호. 전문인력의 양성 및 관리 중 ‘1년 이상’. -/
abbrev bound24p5i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.UrbanAirMobility
