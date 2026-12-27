import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 어촌ㆍ어항법 -/

namespace KoreanLaw.FishingVillages

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«어촌» : LegalTerm .fishingVillages :=
  ⟨"어촌", "제2조제1호", "“어촌”이란 「수산업ㆍ어촌 발전 기본법」 제3조제6호에 따른 어촌을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«어촌종합개발사업» : LegalTerm .fishingVillages :=
  ⟨"어촌종합개발사업", "제2조제2호", "“어촌종합개발사업”이란 어촌을 대상으로 시행하는 다음 각 목의 사업을 말한다.\n가. 연안시설의 정비, 수산자원의 조성, 수산물 유통 및 가공 시설의 확충 등 수산업생산기반시설의 개선ㆍ확충 사업\n나. 어촌주민의 생활수준 향상 및 복지 증진을 위하여 필요한 생활환경의 개선 및 관련 부대사업\n다. 어촌주민의 소득을 높이고 지역경제를 활성화하기 위하여 어촌의 자연경관, 특산물 또는 그 지역 특유의 풍속 등을 활용하여 시행하는 사업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«어항» : LegalTerm .fishingVillages :=
  ⟨"어항", "제2조제3호", "“어항”이란 천연 또는 인공의 어항시설을 갖춘 수산업 근거지로서 제17조에 따라 지정ㆍ고시된 것을 말하며 그 종류는 다음과 같다.\n가. 국가어항: 이용 범위가 전국적인 어항 또는 섬, 외딴 곳에 있어 어장(「어장관리법」 제2조제1호에 따른 어장을 말한다. 이하 같다)의 개발 및 어선의 대피에 필요한 어항\n나. 지방어항: 이용 범위가 지역적이고 연안어업에 대한 지원의 근거지가 되는 어항\n다. 어촌정주어항(漁村定住漁港): 어촌의 생활 근거지가 되는 소규모 어항\n라. 마을공동어항: 어촌정주어항에 속하지 아니한 소규모 어항으로서 어업인들이 공동으로 이용하는 항포구"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«어항구역» : LegalTerm .fishingVillages :=
  ⟨"어항구역", "제2조제4호", "“어항구역”이란 어항의 수역(水域) 및 육역(陸域)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«어항시설» : LegalTerm .fishingVillages :=
  ⟨"어항시설", "제2조제5호", "“어항시설”이란 어항구역 안에 있는 다음 각 목의 시설과 어항구역 밖에 있는 다음 가목 및 나목의 시설로서 해양수산부장관, 광역시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 또는 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)이 제17조에 따라 지정ㆍ고시한 것을 말한다.\n가. 기본시설\n1) 방파제(防波堤)ㆍ방사제(防砂堤)ㆍ파제제(波除堤)ㆍ방조제(防潮堤)ㆍ도류제(導流堤)ㆍ수문ㆍ갑문(閘門)ㆍ호안(護岸)ㆍ둑ㆍ돌제(突堤)ㆍ흉벽(胸壁) 등 외곽시설\n2) 안벽(岸壁)ㆍ소형선부두ㆍ계선부표(繫船浮標)ㆍ계선말뚝ㆍ잔교(棧橋)ㆍ부잔교(浮棧橋)ㆍ선착장ㆍ선양장(船揚場) 등 계류시설(繫留施設)\n3) 항로(航路)ㆍ정박지ㆍ선회장(船回場) 등 수역시설\n나. 기능시설\n1) 철도ㆍ도로ㆍ다리ㆍ주차장ㆍ헬리포트 등 수송시설\n2) 항로 표지, 신호ㆍ조명 시설 등 항행보조시설\n3) 어선 건조장ㆍ수리장ㆍ검사장, 어구 건조장, 어구 제작장ㆍ수리장, 선양시설, 야적장, 기자재 창고 등 어선ㆍ어구 보전시설\n4) 급수(給水)ㆍ급빙(給氷)ㆍ급유(給油) 시설, 전기수용설비ㆍ선수품보급장(船需品補給場) 등 보급시설\n5) 수산물시장ㆍ수산물위판장ㆍ수산물직매장ㆍ수산물집하장 및 활어(活魚) 일시 보관시설 등 수산물의 유통ㆍ판매ㆍ보관 시설과 이러한 시설에 바닷물을 끌어오거나 내보내기 위한 시설\n6) 하역기계, 제빙(製氷)ㆍ냉동ㆍ냉장 시설, 수산물 가공공장 등 수산물 처리ㆍ가공 시설\n7) 육상 무선전신ㆍ전화시설, 어업 기상신호시설 등 어업용 통신시설\n8) 어항관리시설ㆍ해양관측시설, 관계 법령에 따른 선박출입항 신고기관 등 해양수산 관련 공공시설\n9) 환경오염방지를 위한 오수ㆍ폐수 처리시설, 도수시설(導水施設), 폐유ㆍ폐선(廢船) 처리시설 등 어항정화시설\n10) 수산종자생산시설, 수산종자 배양장 등 수산자원 육성시설\n11) 기능시설의 운영ㆍ관리를 위한 업무용시설\n다. 어항편익시설\n1) 진료시설ㆍ복지회관ㆍ체육시설 등 복지시설\n2) 전시관ㆍ도서관ㆍ학습관ㆍ공연장 등 문화시설\n3) 귀어업인 및 외국인근로자 등 수산업 종사자의 주거시설 및 교육시설\n4) 광장ㆍ조경시설 등 어항의 환경정비를 위한 시설\n5) 유람선ㆍ낚시어선ㆍ모터보트ㆍ요트ㆍ윈드서핑 등의 수용을 위한 레저용 기반시설\n6) 지역특산품 판매장, 휴게음식점, 일반음식점, 제과점 및 쇼핑센터 등 관광객 이용시설\n7) 숙박시설ㆍ목욕시설ㆍ오락시설 등 휴게시설\n8) 그 밖에 대통령령으로 정하는 주민편익시설\n라. 가목부터 다목까지의 시설을 조성하기 위한 부지와 수역"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«어항개발사업» : LegalTerm .fishingVillages :=
  ⟨"어항개발사업", "제2조제6호", "“어항개발사업”이란 제19조에 따른 어항개발계획에 따라 시행하는 다음 각 목의 사업을 말한다.\n가. 어항기본사업: 종합적이고 기본적인 어항시설의 신설 및 이에 부수되는 준설ㆍ매립 등의 사업\n나. 어항정비사업: 어항시설의 변경ㆍ보수ㆍ보강ㆍ이전ㆍ확장 및 이에 부수되는 준설ㆍ매립 등의 사업\n다. 어항환경개선사업: 어항정화 및 어촌관광 활성화를 위한 어항환경개선사업\n라. 레저관광기반시설사업: 해양관광 지원을 위한 제5호다목4)에 따른 레저용 기반시설 설치 및 보수 등의 사업"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«어항통합정보시스템» : LegalTerm .fishingVillages :=
  ⟨"어항통합정보시스템", "제2조제7호", "“어항통합정보시스템”이란 어항 통계자료 등을 체계적으로 수집ㆍ관리하고 어항정책의 수립ㆍ추진과 관련된 정보관리 및 민원사무 등을 전자적으로 처리하기 위하여 구축한 전자정보통신체계를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«폐기물» : LegalTerm .fishingVillages :=
  ⟨"폐기물", "제2조제8호", "“폐기물”이란 폐어구(廢漁具), 쓰레기, 연소물(燃燒物), 오염 침전물, 폐유, 폐산(廢酸), 폐(廢)알칼리, 동물의 사체 등으로서 사람의 생활이나 사업활동에 필요하지 아니하게 된 물질을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«어촌ㆍ어항재생» : LegalTerm .fishingVillages :=
  ⟨"어촌ㆍ어항재생", "제2조제9호", "“어촌ㆍ어항재생”이란 인구 감소, 산업구조 변화 등으로 낙후된 어촌ㆍ어항을 연계ㆍ통합하여 접근성 및 정주여건 개선, 수산ㆍ관광 등 산업발전, 주민역량 강화 등을 통하여 사회ㆍ문화ㆍ경제ㆍ환경적으로 지역의 활력을 도모하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«어촌ㆍ어항재생사업» : LegalTerm .fishingVillages :=
  ⟨"어촌ㆍ어항재생사업", "제2조제10호", "“어촌ㆍ어항재생사업”이란 어촌ㆍ어항재생을 위하여 제47조의3에 따른 어촌ㆍ어항재생사업계획에 따라 추진하는 사업을 말한다."⟩

/-- 제37조제1항. 설치 선언. -/
def «설치».«어항관리협의회» : Institution .fishingVillages :=
  ⟨"어항관리협의회", "제37조제1항", .required, "어항의 유지ㆍ관리 및 이용에 관한 중요 사항에 관하여 어항관리청의 자문에 응하게 하기 위하여 어항에 어항관리협의회를 둔다."⟩

/-- 제47조의5제1항. 설치 선언. -/
def «설치».«어촌ㆍ어항재생지역협의체» : Institution .fishingVillages :=
  ⟨"어촌ㆍ어항재생지역협의체", "제47조의5제1항", .optional, "사업계획수립권자는 다음 각 호의 사항에 관한 업무를 수행하도록 하기 위하여 지역주민, 어촌ㆍ어항재생 관련 전문가 등으로 구성된 어촌ㆍ어항재생지역협의체(이하 “협의체”라 한다)를 설치할 수 있다.\n1. 어촌ㆍ어항재생사업의 발굴 지원\n2. 어촌ㆍ어항재생사업 대상지 주민의 의견수렴\n3. 어촌ㆍ어항재생사업 추진을 위한 지역공동체 운영\n4. 그 밖에 대통령령으로 정하는 사항"⟩

/-- 제57조제1항. 설치 선언. -/
def «설치».«한국어촌어항공단» : Institution .fishingVillages :=
  ⟨"한국어촌어항공단", "제57조제1항", .required, "어촌ㆍ어항의 개발 및 관리, 어장의 효율적인 보전 및 이용, 관련 기술의 개발ㆍ연구, 관광 활성화 등을 효율적으로 수행하기 위하여 한국어촌어항공단(이하 “공단”이라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 어촌ㆍ어항발전기본계획의 수립. 10년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp

/-- 제58조의8. 공단 이외의 자가 한국어촌어항공단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제59조. 법정 대상자의 해당 업무와 관련된 경우에 한해 형법 제129조부터 제132조까지의 공무원 의제를 적용한다. -/
abbrev briberyStatus (listedPerson withinListedDuties treatedAsOfficial : Prop)
    (criminalArticle : Nat) : Prop :=
  listedPerson ∧ withinListedDuties ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제61조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제60조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 어촌ㆍ어항발전기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 10

/-- 제4조제2항. 어촌ㆍ어항발전기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제4조제6항. 어촌ㆍ어항발전기본계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조의2제1항. 기본계획의 변경 등 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 어촌종합개발계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제10조제4항. 준공확인 중 ‘3일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제15조. 어촌종합개발시설의 폐지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제5항. 어항개발계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle19p5 (years : Nat) : Prop :=
  years = 5

/-- 제20조. 어항개발계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems20 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제25조의2제1항. 토지등의 수용 또는 사용 중 ‘3분의 2 이상’. -/
abbrev ratio25s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제25조의2제1항. 토지등의 수용 또는 사용 중 ‘2분의 1 이상’. -/
abbrev ratio25s2p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제25조의3제4항. 준공확인 중 ‘7일 이내’. -/
abbrev bound25s3p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제25조의3제4항. 준공확인 중 ‘3일 이내’. -/
abbrev bound25s3p4n2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제26조제2항. 어항시설의 귀속 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제5항. 어항시설의 귀속 등 중 ‘3일 이내’. -/
abbrev bound26p5 (days : Nat) : Prop :=
  days ≤ 3

/-- 제27조제3항. 어항시설의 매각ㆍ양여 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 재산의 등기 중 ‘2년 이내’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제1항. 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 어항시설의 사용허가 등 중 ‘3일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제38조제4항. 어항시설의 사용허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제8항. 어항시설의 사용허가 등 중 ‘5년 이내’. -/
abbrev bound38p8 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조제8항. 어항시설의 사용허가 등 중 ‘10년 이내’. -/
abbrev bound38p8n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제41조제1항. 사용허가 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조제1항. 사용허가 등의 취소 중 ‘6개월 이내’. -/
abbrev bound41p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조제2항. 원상회복 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조. 법령 위반 등에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제1항. 공익을 위한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제3항. 손실보상 등 중 ‘30일 이내’. -/
abbrev bound53p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제58조의3제1항. 임원 중 ‘15명 이내’. -/
abbrev bound58s3p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제60조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제60조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제60조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제60조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound60p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제60조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제61조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare61 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제62조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제62조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제62조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount62p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FishingVillages
