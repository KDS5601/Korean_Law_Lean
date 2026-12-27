import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공주택 특별법 -/

namespace KoreanLaw.PublicHousing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공주택» : LegalTerm .publicHousing :=
  ⟨"공공주택", "제2조제1호", "“공공주택”이란 제4조제1항 각 호에 규정된 자 또는 제4조제2항에 따른 공공주택사업자가 국가 또는 지방자치단체의 재정이나 「주택도시기금법」에 따른 주택도시기금(이하 “주택도시기금”이라 한다)을 지원받아 이 법 또는 다른 법률에 따라 건설, 매입 또는 임차하여 공급하는 다음 각 목의 어느 하나에 해당하는 주택을 말한다.\n가. 임대 또는 임대한 후 분양전환을 할 목적으로 공급하는 「주택법」 제2조제1호에 따른 주택으로서 대통령령으로 정하는 주택(이하 “공공임대주택”이라 한다)\n나. 분양을 목적으로 공급하는 주택으로서 「주택법」 제2조제5호에 따른 국민주택규모 이하의 주택(이하 “공공분양주택”이라 한다)"⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«공공건설임대주택» : LegalTerm .publicHousing :=
  ⟨"공공건설임대주택", "제2조제1호의2", "“공공건설임대주택”이란 제4조에 따른 공공주택사업자가 직접 건설하여 공급하는 공공임대주택을 말한다."⟩

/-- 제2조제1호의3. 정의 선언. -/
def «정의».«공공매입임대주택» : LegalTerm .publicHousing :=
  ⟨"공공매입임대주택", "제2조제1호의3", "“공공매입임대주택”이란 제4조에 따른 공공주택사업자가 직접 건설하지 아니하고 매매 등으로 취득하여 공급하는 공공임대주택을 말한다."⟩

/-- 제2조제1호의4. 정의 선언. -/
def «정의».«지분적립형 분양주택» : LegalTerm .publicHousing :=
  ⟨"지분적립형 분양주택", "제2조제1호의4", "“지분적립형 분양주택”이란 제4조에 따른 공공주택사업자가 직접 건설하거나 매매 등으로 취득하여 공급하는 공공분양주택으로서 주택을 공급받은 자가 20년 이상 30년 이하의 범위에서 대통령령으로 정하는 기간 동안 공공주택사업자와 주택의 소유권을 공유하면서 대통령령으로 정하는 바에 따라 소유 지분을 적립하여 취득하는 주택을 말한다."⟩

/-- 제2조제1호의5. 정의 선언. -/
def «정의».«이익공유형 분양주택» : LegalTerm .publicHousing :=
  ⟨"이익공유형 분양주택", "제2조제1호의5", "“이익공유형 분양주택”이란 제4조에 따른 공공주택사업자가 직접 건설하거나 매매 등으로 취득하여 공급하는 공공분양주택으로서 주택을 공급받은 자가 해당 주택을 처분하려는 경우 공공주택사업자가 환매하되 공공주택사업자와 처분 손익을 공유하는 것을 조건으로 분양하는 주택을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공공주택지구» : LegalTerm .publicHousing :=
  ⟨"공공주택지구", "제2조제2호", "“공공주택지구”란 공공주택의 공급을 위하여 공공주택이 전체주택 중 100분의 50 이상이 되고, 제6조제1항에 따라 지정ㆍ고시하는 지구를 말한다. 이 경우 제1호 각 목별 주택비율은 전단의 규정의 범위에서 대통령령으로 정한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«도심 공공주택 복합지구» : LegalTerm .publicHousing :=
  ⟨"도심 공공주택 복합지구", "제2조제2호의2", "“도심 공공주택 복합지구”란 도심 내 역세권, 준공업지역, 저층주거지에서 공공주택과 업무시설, 판매시설, 산업시설 등을 복합하여 조성하는 거점으로 제40조의7에 따라 지정ㆍ고시하는 지구를 말한다. 이 경우 제1호 각 목별 주택비율은 대통령령으로 정한다."⟩

/-- 제2조제2호의3. 정의 선언. -/
def «정의».«공공개발토지» : LegalTerm .publicHousing :=
  ⟨"공공개발토지", "제2조제2호의3", "“공공개발토지”란 「주택법」 제2조제24호 각 목의 사업에 의하여 개발ㆍ조성되는 일단의 토지를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공공주택사업» : LegalTerm .publicHousing :=
  ⟨"공공주택사업", "제2조제3호", "“공공주택사업”이란 다음 각 목에 해당하는 사업을 말한다.\n가. 공공주택지구조성사업: 공공주택지구를 조성하는 사업\n나. 공공주택건설사업: 공공주택을 건설하는 사업\n다. 공공주택매입사업: 공공주택을 공급할 목적으로 주택을 매입하거나 인수하는 사업\n라. 공공주택관리사업: 공공주택을 운영ㆍ관리하는 사업\n마. 도심 공공주택 복합사업: 도심 내 역세권, 준공업지역, 저층주거지에서 공공주택과 업무시설, 판매시설, 산업시설 등을 복합하여 건설하는 사업\n바. 재조정사업: 준공된 공공개발토지 중 일부의 용도를 재조정하여 공공주택지구를 조성하는 사업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«분양전환» : LegalTerm .publicHousing :=
  ⟨"분양전환", "제2조제4호", "“분양전환”이란 공공임대주택을 제4조제1항 각 호에 규정된 자가 아닌 자에게 매각하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«현물보상» : LegalTerm .publicHousing :=
  ⟨"현물보상", "제2조제5호", "“현물보상”이란 제4조에 따른 공공주택사업자가 「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」에 따른 협의에 응한 제27조의4제1항에 따른 공공주택지구 또는 제40조의7제1항에 따른 도심 공공주택 복합지구 내 토지 또는 건축물의 소유자(이하 “토지등소유자”라 한다)에게 사업시행으로 조성되는 토지 또는 건설되는 건축물(건축물에 부속된 토지를 포함한다)로 보상하는 것을 말한다."⟩

/-- 제6조의3제8항. 설치 선언. -/
def «설치».«지원센터» : Institution .publicHousing :=
  ⟨"지원센터", "제6조의3제8항", .optional, "시ㆍ도지사 및 시장ㆍ군수 또는 구청장은 특별관리지역의 관리 및 계획적인 개발을 지원하기 위하여 특별관리지역 지원센터(이하 “지원센터”라 한다)를 설치ㆍ운영할 수 있다. 이 경우 지원센터의 구성 및 운영 등에 필요한 사항은 해당 지방자치단체의 조례로 정한다."⟩

/-- 제33조제1항. 설치 선언. -/
def «설치».«공공주택통합심의위원회» : Institution .publicHousing :=
  ⟨"공공주택통합심의위원회", "제33조제1항", .qualified, "제17조에 따른 지구계획, 제35조에 따른 사업계획 또는 제40조의8에 따른 도심 공공주택 복합사업계획(「장기공공임대주택 입주자 삶의 질 향상 지원법」 제9조에 따른 장기공공임대주택 재정비사업의 사업계획을 포함한다. 이하 “관련계획”이라 한다)의 승인과 관련하여 도시계획ㆍ건축ㆍ환경ㆍ교통ㆍ재해 등 다음 각 호의 사항을 검토 및 심의하기 위하여 국토교통부에 공공주택통합심의위원회(이하 “통합심의위원회”라 한다)를 둔다. 다만, 제9호 및 제10호의 사항은 제40조의8에 따른 도심 공공주택 복합사업계획 및 「장기공공임대주택 입주자 삶의 질 향상 지원법」 제9조에 따른 장기공공임대주택 재정비사업의 사업계획에 한정하여 적용한다.\n1. 「건축법」에 따른 건축물의 건축 및 특별건축구역의 지정 등에 관한 사항\n1의2. 「국토의 계획 및 이용에 관한 법률」에 따른 도시ㆍ군관리계획 관련 사항\n2. 「대도시권 광역교통관리에 관한 특별법」에 따른 광역교통개선대책\n3. 「도시교통정비 촉진법」에 따른 교통영향평가서\n4. 「산지관리법」에 따라 해당 주택지구에 속한 산지의 이용계획\n5. 「에너지이용 합리화법」에 따른 에너지사용계획\n6. 「자연재해대책법」에 따른 재해영향평가등\n7. 「교육환경 보호에 관한 법률」에 따른 교육환경에 대한 평가\n8. 「철도의 건설 및 철도시설 유지관리에 관한 법률」에 따른 철도건설사업\n9. 「환경영향평가법」 제42조에 따른 시ㆍ도조례에 따른 환경영향평가 등에 관한 사항(시ㆍ도조례로 정하는 환경영향평가항목등의 결정에 관한 사항은 제외한다)\n10. 「소방시설 설치 및 관리에 관한 법률」에 따른 성능위주설계의 평가에 관한 사항\n11. 제6조제3항에 따라 중앙도시계획위원회가 심의한 사항\n12. 그 밖에 국토교통부장관이 필요하다고 인정하여 통합심의위원회에 부치는 사항"⟩

/-- 제33조제2항. 설치 선언. -/
def «설치».«시ㆍ도공공주택통합심의위원회» : Institution .publicHousing :=
  ⟨"시ㆍ도공공주택통합심의위원회", "제33조제2항", .optional, "이 법에서 국토교통부장관의 권한에 속하는 사항 중 제53조제1항에 따라 시ㆍ도지사에게 위임된 사항과 관련하여 통합심의위원회의 심의 대상에 해당되는 사항과 제40조의8에 따른 도심 공공주택 복합사업계획의 승인과 관련하여 제1항 각 호의 사항을 검토 및 심의하기 위하여 시ㆍ도에 시ㆍ도공공주택통합심의위원회를 둘 수 있다. 이 경우 시ㆍ도공공주택통합심의위원회의 구성ㆍ운영 및 심의절차 등은 제3항부터 제7항까지, 제9항 및 제34조를 준용한다."⟩

/-- 제34조의2. 설치 선언. -/
def «설치».«공공개발토지재구조화심의위원회» : Institution .publicHousing :=
  ⟨"공공개발토지재구조화심의위원회", "제34조의2", .required, "다음 각 호의 사항을 검토 및 심의하기 위하여 국토교통부에 공공개발토지재구조화심의위원회(이하 “재구조화위원회”라 한다)를 둔다.\n1. 제32조의5제1항에 따른 토지이용현황 및 계획\n2. 제32조의5제2항에 따라 심의 요청된 토지의 용도 적정성 및 재조정안\n3. 그 밖에 국토교통부장관이 필요하다고 인정하여 재구조화위원회에 부치는 사항"⟩

/-- 제46조제1항. 설치 선언. -/
def «설치».«공공주택본부» : Institution .publicHousing :=
  ⟨"공공주택본부", "제46조제1항", .required, "공공주택사업의 신속한 추진 및 효율적 지원을 위하여 국토교통부에 공공주택본부를 설치한다."⟩

/-- 제48조의2제1항. 설치 선언. -/
def «설치».«분양가심사위원회» : Institution .publicHousing :=
  ⟨"분양가심사위원회", "제48조의2제1항", .required, "주택지구 전체 개발면적의 100분의 50 이상을 「개발제한구역의 지정 및 관리에 관한 특별조치법」 제3조에 따라 개발제한구역을 해제하여 조성하는 주택지구에서 제4조제4호 또는 제6호에 해당하는 자가 건설하여 공급하는 공공주택의 분양가에 관한 사항을 심의하기 위하여「주택법」 제59조에도 불구하고 제4조제1호부터 제4호까지의 규정 중 어느 하나에 해당하는 자가 분양가심사위원회를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조의4제2항. 공공개발토지재구조화심의위원회의 운영의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제59조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제57조, 제57조의2부터 제57조의4까지 또는 제58조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호의4. ‘지분적립형 분양주택’의 정의 중 ‘20년 이상 30년 이하’. -/
abbrev bound2i1s4 (years : Nat) : Prop :=
  years ≥ 20 ∧ years ≤ 30

/-- 제2조제2호. ‘공공주택지구’의 정의 중 ‘100분의 50 이상’. -/
abbrev ratio2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제3조제2항. 공공주택 공급ㆍ관리계획 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제3조제2항. 공공주택 공급ㆍ관리계획 중 ‘5년마다’. -/
abbrev cycle3p2 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제1항. 공공주택의 재원ㆍ세제지원 등 중 ‘매년’의 주기. -/
abbrev annual3s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 공공주택지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제6조제4항. 공공주택지구의 지정 등 중 ‘60일 이내’. -/
abbrev bound6p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조의3제6항. 특별관리지역의 관리 등 중 ‘2분의 1 이상’. -/
abbrev ratio6s3p6 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제6조의3제6항. 특별관리지역의 관리 등 중 ‘2분의 1 이상’. -/
abbrev ratio6s3p6n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제8조제2항. 주택지구의 지정 등을 위한 관계기관 협의 중 ‘20일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제8조제4항. 주택지구의 지정 등을 위한 관계기관 협의 중 ‘30일 이내’. -/
abbrev bound8p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제5항. 보안관리 및 부동산투기 방지대책 중 ‘매년’의 주기. -/
abbrev annual9p5 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항. 공공주택사업자의 우선 지정 등 중 ‘2년 이내’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항. 지구계획 승인 신청 등 중 ‘1년 이내’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제2항. 다른 법률에 따른 인가ㆍ허가 등의 의제 중 ‘30일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제20조. 「수도법」의 적용 특례 중 ‘30일 이내’. -/
abbrev bound20 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조. 「하수도법」의 적용 특례 중 ‘40일 이내’. -/
abbrev bound21 (days : Nat) : Prop :=
  days ≤ 40

/-- 제23조제1항. 「환경영향평가법」의 적용 특례 중 ‘45일 이내’. -/
abbrev bound23p1 (days : Nat) : Prop :=
  days ≤ 45

/-- 제23조제2항. 「환경영향평가법」의 적용 특례 중 ‘2회 이하’. -/
abbrev bound23p2 (times : Nat) : Prop :=
  times ≤ 2

/-- 제24조제2항. 「대도시권 광역교통관리에 관한 특별법」의 적용 특례 중 ‘1년 이내’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제3항. 「대도시권 광역교통관리에 관한 특별법」의 적용 특례 중 ‘30일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조의2제1항. 「수도권정비계획법」의 적용 특례 중 ‘100분의 50 이상’. -/
abbrev ratio24s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제28조제3항. 국ㆍ공유지의 처분제한 등 중 ‘60일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제30조. 부담금의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조의5제1항. 토지이용현황 제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조의5제1항. 토지이용현황 제출 등 중 ‘매년’의 주기. -/
abbrev annual32s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제32조의5제1항제1호. 토지이용현황 제출 등 중 ‘3년 이상’. -/
abbrev bound32s5p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제32조의5제2항. 토지이용현황 제출 등 중 ‘5년 이상’. -/
abbrev bound32s5p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제32조의7제1항. 재조정구역의 지정 등에 관한 특례 중 ‘5년 이내’. -/
abbrev bound32s7p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조제3항. 공공주택통합심의위원회의 설치 등 중 ‘37인 이하’. -/
abbrev bound33p3 (people : Nat) : Prop :=
  people ≤ 37

/-- 제33조제4항제4호. 공공주택통합심의위원회의 설치 등 중 ‘1인 이상’. -/
abbrev bound33p4i4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제33조제5항. 공공주택통합심의위원회의 설치 등 중 ‘7일 이내’. -/
abbrev bound33p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제33조제6항. 공공주택통합심의위원회의 설치 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes33p6 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제34조의3제1항. 공공개발토지재구조화심의위원회의 구성 중 ‘25인 이내’. -/
abbrev bound34s3p1 (people : Nat) : Prop :=
  people ≤ 25

/-- 제34조의3제3항. 공공개발토지재구조화심의위원회의 구성 중 ‘7일 이내’. -/
abbrev bound34s3p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제34조의4제2항. 공공개발토지재구조화심의위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes34s4p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제35조제6항. 주택건설사업계획의 승인 등 중 ‘30일 이내’. -/
abbrev bound35p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조의2제1항. 공용재산ㆍ공공용재산인 토지 등에서의 공공주택사업에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의3제1항. 「국유재산법」 등에 대한 특례 중 ‘50년 이내’. -/
abbrev bound40s3p1 (years : Nat) : Prop :=
  years ≤ 50

/-- 제40조의3제4항. 「국유재산법」 등에 대한 특례 중 ‘60일 이내’. -/
abbrev bound40s3p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제40조의4제2항. 「철도의 건설 및 철도시설 유지관리에 관한 법률」 등에 대한 특례 중 ‘50년 이내’. -/
abbrev bound40s4p2 (years : Nat) : Prop :=
  years ≤ 50

/-- 제40조의7제3항제2호. 도심 공공주택 복합지구의 지정 등 중 ‘2분의 1 이상’. -/
abbrev ratio40s7p3i2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제40조의7제4항. 도심 공공주택 복합지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s7p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의7제4항제2호. 도심 공공주택 복합지구의 지정 등 중 ‘2분의 1 이상’. -/
abbrev ratio40s7p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제40조의7제8항. 도심 공공주택 복합지구의 지정 등 중 ‘2분의 1 이상’. -/
abbrev ratio40s7p8 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제40조의7제8항. 도심 공공주택 복합지구의 지정 등 중 ‘3분의 2 이상’. -/
abbrev ratio40s7p8n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제40조의7제10항. 도심 공공주택 복합지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s7p10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의8제5항. 도심 공공주택 복합사업계획의 승인 등 중 ‘30일 이내’. -/
abbrev bound40s8p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조의10제5항. 토지등의 수용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s10p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의10제7항. 토지등의 수용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s10p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의12제1항. 계약의 방법 및 시공자 선정 등 중 ‘2회 이상’. -/
abbrev bound40s12p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제40조의13제2항. 주민협의체 및 주민대표회의 중 ‘1년 이내’. -/
abbrev bound40s13p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제4항. 공공주택사업자의 기존주택등 매입 중 ‘1개월 이내’. -/
abbrev bound43p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제43조제5항. 공공주택사업자의 기존주택등 매입 중 ‘2개월 이내’. -/
abbrev bound43p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제48조의2제1항. 공공분양주택 분양가심사위원회의 설치 등 중 ‘100분의 50 이상’. -/
abbrev ratio48s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제48조의6제1항. 자료요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48s6p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조제2항. 공공임대주택의 임대조건 등 중 ‘1년 이내’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제2항. 공공임대주택의 임대조건 등 중 ‘100분의 5 이내’. -/
abbrev ratio49p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제49조의2제2항. 공공임대주택의 표준임대차계약서 등 중 각 호의 결합(모두). -/
abbrev allItems49s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제49조의2제3항. 공공임대주택의 표준임대차계약서 등 중 ‘2년 이내’. -/
abbrev bound49s2p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제49조의3제1항. 재계약 거절 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제49조의5제1항. 지분적립형 분양주택의 전매행위 제한 등 중 ‘10년 이내’. -/
abbrev bound49s5p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제49조의5제6항. 지분적립형 분양주택의 전매행위 제한 등 중 ‘5년 이내’. -/
abbrev bound49s5p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조의7제2항. 공공주택의 거주실태 조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation49s7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조의9제1항. 가정어린이집 운영에 관한 공급 특례 중 ‘6년 이내’. -/
abbrev bound49s9p1 (years : Nat) : Prop :=
  years ≤ 6

/-- 제49조의10제6항. 이익공유형 분양주택의 공급ㆍ처분 등 중 ‘5년 이내’. -/
abbrev bound49s10p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조의2제1항. 공공임대주택의 매각제한 중 ‘5년 이상’. -/
abbrev bound50s2p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제50조의2제2항. 공공임대주택의 매각제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의3제1항. 공공임대주택의 우선 분양전환 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조의3제4항. 공공임대주택의 우선 분양전환 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조의2. 협조 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation53s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제55조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound57p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조제1항. 벌칙 중 ‘3배 이상 5배 이하’. -/
abbrev bound57p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 3 ∧ multiple ≤ 5

/-- 제57조제1항. 벌칙 중 ‘10억원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제57조제2항. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount57p2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제57조제2항제1호. 벌칙 중 ‘5년 이상’. -/
abbrev bound57p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제57조제2항제1호. 벌칙 중 ‘50억원 이상’(원 단위). -/
abbrev amount57p2i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제57조제2항제2호. 벌칙 중 ‘3년 이상’. -/
abbrev bound57p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제57조제2항제2호. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount57p2i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제57조제2항제2호. 벌칙 중 ‘50억원 미만’(원 단위). -/
abbrev amount57p2i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제57조제5항. 벌칙 중 ‘5년 이하’. -/
abbrev bound57p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조제5항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount57p5 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제57조제6항. 벌칙 중 ‘5년 이하’. -/
abbrev bound57p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조제6항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount57p6 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제57조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound57s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의2. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount57s2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제57조의3. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제57조의3. 벌칙 중 ‘3년 이하’. -/
abbrev bound57s3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의3. 벌칙 중 ‘3년 이하’. -/
abbrev bound57s3n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의3. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount57s3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제57조의4. 벌칙 중 ‘3년 이하’. -/
abbrev bound57s4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의4. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount57s4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제58조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제59조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare59 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제60조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제60조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount60p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.PublicHousing
