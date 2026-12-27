import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시가스사업법 -/

namespace KoreanLaw.UrbanGas

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도시가스» : LegalTerm .urbanGas :=
  ⟨"도시가스", "제2조제1호", "“도시가스”란 천연가스(액화한 것을 포함한다. 이하 같다), 배관(配管)을 통하여 공급되는 석유가스, 나프타부생(副生)가스, 바이오가스 또는 합성천연가스로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«도시가스사업» : LegalTerm .urbanGas :=
  ⟨"도시가스사업", "제2조제1호의2", "“도시가스사업”이란 수요자에게 도시가스를 공급하거나 도시가스를 제조하는 사업(「석유 및 석유대체연료 사업법」에 따른 석유정제업은 제외한다)으로서 가스도매사업, 일반도시가스사업, 도시가스충전사업, 나프타부생가스ㆍ바이오가스제조사업 및 합성천연가스제조사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도시가스사업자» : LegalTerm .urbanGas :=
  ⟨"도시가스사업자", "제2조제2호", "“도시가스사업자”란 제3조에 따라 도시가스사업의 허가를 받은 가스도매사업자, 일반도시가스사업자, 도시가스충전사업자, 나프타부생가스ㆍ바이오가스제조사업자 및 합성천연가스제조사업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가스도매사업» : LegalTerm .urbanGas :=
  ⟨"가스도매사업", "제2조제3호", "“가스도매사업”이란 일반도시가스사업자 및 나프타부생가스ㆍ바이오가스제조사업자 외의 자가 일반도시가스사업자, 도시가스충전사업자, 선박용천연가스사업자 또는 산업통상부령으로 정하는 대량수요자에게 도시가스를 공급하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«일반도시가스사업» : LegalTerm .urbanGas :=
  ⟨"일반도시가스사업", "제2조제4호", "“일반도시가스사업”이란 가스도매사업자 등으로부터 공급받은 도시가스 또는 스스로 제조한 석유가스, 나프타부생가스, 바이오가스를 일반의 수요에 따라 배관을 통하여 수요자에게 공급하는 사업을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«도시가스충전사업» : LegalTerm .urbanGas :=
  ⟨"도시가스충전사업", "제2조제4호의2", "“도시가스충전사업”이란 가스도매사업자 등으로부터 공급받은 도시가스 또는 스스로 제조한 나프타부생가스, 바이오가스를 용기, 저장탱크 또는 자동차에 고정된 탱크에 충전하여 공급하는 사업으로서 산업통상부령으로 정하는 사업을 말한다."⟩

/-- 제2조제4호의3. 정의 선언. -/
def «정의».«나프타부생가스ㆍ바이오가스제조사업» : LegalTerm .urbanGas :=
  ⟨"나프타부생가스ㆍ바이오가스제조사업", "제2조제4호의3", "“나프타부생가스ㆍ바이오가스제조사업”이란 나프타부생가스ㆍ바이오가스를 스스로 제조하여 자기가 소비하거나 제8조의3제1항 각 호의 어느 하나에 해당하는 자에게 공급하는 사업(「고압가스 안전관리법」 제4조에 따른 제조허가를 받아 나프타부생가스를 제조하여 전용배관을 통해 산업통상부령으로 정하는 시설에 직접 공급하는 경우를 제외한다)을 말한다."⟩

/-- 제2조제4호의4. 정의 선언. -/
def «정의».«합성천연가스제조사업» : LegalTerm .urbanGas :=
  ⟨"합성천연가스제조사업", "제2조제4호의4", "“합성천연가스제조사업”이란 합성천연가스를 스스로 제조하여 자기가 소비하거나, 가스도매사업자에게 공급하거나, 해당 합성천연가스제조사업자의 주식 또는 지분의 과반수를 소유한 자로서 해당 합성천연가스를 공급받아 자기가 소비하려는 자에게 공급하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«가스공급시설» : LegalTerm .urbanGas :=
  ⟨"가스공급시설", "제2조제5호", "“가스공급시설”이란 도시가스를 제조하거나 공급하기 위한 시설로서 산업통상부령으로 정하는 가스제조시설, 가스배관시설, 가스충전시설, 나프타부생가스ㆍ바이오가스제조시설 및 합성천연가스제조시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«가스사용시설» : LegalTerm .urbanGas :=
  ⟨"가스사용시설", "제2조제6호", "“가스사용시설”이란 가스공급시설 외의 가스사용자의 시설로서 산업통상부령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«천연가스수출입업» : LegalTerm .urbanGas :=
  ⟨"천연가스수출입업", "제2조제7호", "“천연가스수출입업”이란 천연가스를 수출하거나 수입하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«천연가스수출입업자» : LegalTerm .urbanGas :=
  ⟨"천연가스수출입업자", "제2조제8호", "“천연가스수출입업자”란 제10조의2제1항에 따라 등록을 하고 천연가스수출입업을 하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«자가소비용직수입자» : LegalTerm .urbanGas :=
  ⟨"자가소비용직수입자", "제2조제9호", "“자가소비용직수입자”란 자기가 발전용ㆍ산업용 등 대통령령으로 정하는 용도로 소비할 목적으로 천연가스를 직접 수입하는 자를 말한다."⟩

/-- 제2조제9호의2. 정의 선언. -/
def «정의».«천연가스반출입업» : LegalTerm .urbanGas :=
  ⟨"천연가스반출입업", "제2조제9호의2", "“천연가스반출입업”이란 「관세법」 제154조에 따른 보세구역 내에 설치된 저장시설을 이용하여 천연가스를 반출하거나 반입하는 사업을 말한다."⟩

/-- 제2조제9호의3. 정의 선언. -/
def «정의».«천연가스반출입업자» : LegalTerm .urbanGas :=
  ⟨"천연가스반출입업자", "제2조제9호의3", "“천연가스반출입업자”란 제10조의2제3항에 따라 신고를 하고 천연가스반출입업을 하는 자를 말한다."⟩

/-- 제2조제9호의4. 정의 선언. -/
def «정의».«액화천연가스냉열이용자» : LegalTerm .urbanGas :=
  ⟨"액화천연가스냉열이용자", "제2조제9호의4", "“액화천연가스냉열이용자”란 제3호에 따른 대량수요자 중 액화천연가스를 기화시키는 과정에서 발생하는 에너지(이하 “냉열”이라 한다)를 이용하는 자를 말한다."⟩

/-- 제2조제9호의5. 정의 선언. -/
def «정의».«선박용천연가스사업» : LegalTerm .urbanGas :=
  ⟨"선박용천연가스사업", "제2조제9호의5", "“선박용천연가스사업”이란 천연가스를 「선박안전법」 제2조제1호에 따른 선박(건조 또는 수리 중인 선박을 포함한다)에 선박연료(건조검사 또는 선박검사를 받을 때 공급하는 천연가스를 포함한다)로 공급하는 사업을 말한다."⟩

/-- 제2조제9호의6. 정의 선언. -/
def «정의».«선박용천연가스사업자» : LegalTerm .urbanGas :=
  ⟨"선박용천연가스사업자", "제2조제9호의6", "“선박용천연가스사업자”란 제10조의11제1항에 따라 등록을 하고 선박용천연가스사업을 하는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«정밀안전진단» : LegalTerm .urbanGas :=
  ⟨"정밀안전진단", "제2조제10호", "“정밀안전진단”이란 가스안전관리 전문기관이 도시가스사고를 방지하기 위하여 장비와 기술을 이용하여 가스공급시설의 잠재된 위험요소와 원인을 찾아내는 것을 말한다."⟩

/-- 제30조의2. 설치 선언. -/
def «설치».«굴착공사정보지원센터» : Institution .urbanGas :=
  ⟨"굴착공사정보지원센터", "제30조의2", .required, "구멍 뚫기, 말뚝 박기, 터파기, 그 밖의 토지의 굴착공사(이하 “굴착공사”라 한다)로 인하여 일어날 수 있는 도시가스배관의 파손사고를 예방하기 위한 정보제공, 홍보 등에 필요한 굴착공사지원정보망의 구축ㆍ운영, 그 밖에 매설배관 확인에 대한 정보지원 업무를 효율적으로 수행하기 위하여 한국가스안전공사에 굴착공사정보지원센터(이하 “정보지원센터”라 한다)를 둔다."⟩

/-- 제39조의9제1항. 설치 선언. -/
def «설치».«가스배관위원회» : Institution .urbanGas :=
  ⟨"가스배관위원회", "제39조의9제1항", .required, "제39조의6에 따른 가스배관시설의 공동이용과 관련된 사항을 심의하고, 관련 분쟁을 재정(裁定)하기 위하여 산업통상부에 가스배관위원회(이하 “가스배관위원회”라 한다)를 둔다."⟩

/-- 제39조의9제5항. 설치 선언. -/
def «설치».«전문위원회» : Institution .urbanGas :=
  ⟨"전문위원회", "제39조의9제5항", .optional, "가스배관위원회는 그 업무를 효율적으로 수행하기 위하여 필요하면 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제39조의9제4항. 공무원이 아닌 위원 임기와 연임 가능성. -/
abbrev tenure (official renewable : Prop) (years : Nat) : Prop :=
  ¬official → years = 3 ∧ renewable

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제12항. 사업의 허가 중 ‘7일 이내’. -/
abbrev bound3p12 (days : Nat) : Prop :=
  days ≤ 7

/-- 제4조. 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제1항. 사업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 사업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제3항. 사업의 승계 등 중 ‘30일 이내’. -/
abbrev bound7p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item8s3 item9 item9s2 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제9조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제1항제4호. 허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound9p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제1항제4호. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound9p1i4n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 과징금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount10p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제10조의5제6항. 천연가스의 수출입 승인 등 중 ‘5일 이내’. -/
abbrev bound10s5p6 (days : Nat) : Prop :=
  days ≤ 5

/-- 제10조의7제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의7제1항제3호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound10s7p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의7제1항제4호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound10s7p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조의7제2항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound10s7p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의15제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s15p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조의15제1항제3호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound10s15p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의15제1항제4호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound10s15p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조의15제2항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound10s15p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제5항. 시설공사계획의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제8항. 시설공사계획의 승인 등 중 ‘15일 이내’. -/
abbrev bound11p8 (days : Nat) : Prop :=
  days ≤ 15

/-- 제17조의2제2항제1호. 정밀안전진단 및 안전성평가의 실시 등 중 ‘5년 이내’. -/
abbrev bound17s2p2i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조의2제2항제2호. 정밀안전진단 및 안전성평가의 실시 등 중 ‘5년 이내’. -/
abbrev bound17s2p2i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조의5제1항. 상세기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s5p1 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제18조제1항. 가스의 공급계획 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조제2항. 가스의 공급계획 중 ‘매년’의 주기. -/
abbrev annual18p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조제3항. 가스의 공급계획 중 ‘매년’의 주기. -/
abbrev annual18p3 (years : Nat) : Prop :=
  years = 1

/-- 제18조의2제1항. 가스의 수급계획 중 ‘매년’의 주기. -/
abbrev annual18s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조의2제2항. 가스의 수급계획 중 ‘매년’의 주기. -/
abbrev annual18s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조의2제3항. 가스의 수급계획 중 ‘10년 이상’. -/
abbrev bound18s2p3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제18조의2제3항. 가스의 수급계획 중 ‘2년마다’. -/
abbrev cycle18s2p3 (years : Nat) : Prop :=
  years = 2

/-- 제18조의3제1항. 가스공급시설 공사계획 중 ‘매년’의 주기. -/
abbrev annual18s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조제3항. 도시가스사업자의 공급 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조의4제1항. 관계 기관에 대한 협조 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s4p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조의4제2항. 관계 기관에 대한 협조 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조제1항. 안전관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제2항. 안전관리자 중 ‘30일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제3항. 안전관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의5제1항. 협의ㆍ순회점검 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30s5p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조의4. 가스의 수급계획 중 ‘매년’의 주기. -/
abbrev annual39s4 (years : Nat) : Prop :=
  years = 1

/-- 제39조의9제2항. 가스배관위원회의 설치 및 구성 중 ‘9명 이내’. -/
abbrev bound39s9p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제39조의10제1항. 위원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s10p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제39조의10제1항제2호. 위원의 자격 등 중 ‘10년 이상’. -/
abbrev bound39s10p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제39조의10제1항제3호. 위원의 자격 등 중 ‘10년 이상’. -/
abbrev bound39s10p1i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제39조의10제1항제4호. 위원의 자격 등 중 ‘15년 이상’. -/
abbrev bound39s10p1i4 (years : Nat) : Prop :=
  years ≥ 15

/-- 제39조의10제1항제5호. 위원의 자격 등 중 ‘10년 이상’. -/
abbrev bound39s10p1i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제39조의10제1항제7호. 위원의 자격 등 중 ‘15년 이상’. -/
abbrev bound39s10p1i7 (years : Nat) : Prop :=
  years ≥ 15

/-- 제39조의10제4항. 위원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의11제3항. 가스배관위원회의 기능 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39s11p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조의12제1항. 가스배관위원회의 재정 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의12제4항. 가스배관위원회의 재정 중 ‘60일 이내’. -/
abbrev bound39s12p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제40조제3항. 조정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제3항. 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조의2제2항. 다른 자의 토지 사용 중 ‘2회 이상’. -/
abbrev bound42s2p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제42조의2제2항. 다른 자의 토지 사용 중 ‘30일 이상’. -/
abbrev bound42s2p2n2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제43조제1항. 보험 가입 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제3항. 보험 가입 중 ‘3개월 이내’. -/
abbrev bound43p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조제3항. 보험 가입 중 ‘3년마다’. -/
abbrev cycle43p3 (years : Nat) : Prop :=
  years = 3

/-- 제43조의4. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s4 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제44조제2항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item1s2 item2 item3 item4 item4s2 item4s3 item4s4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5 ∨ item6 ∨ item7

/-- 제45조의2. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제48조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound48p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제48조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound48p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제48조제3항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount48p3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제48조제4항. 벌칙 중 ‘4년 이하’. -/
abbrev bound48p4 (years : Nat) : Prop :=
  years ≤ 4

/-- 제48조제4항. 벌칙 중 ‘4천만원 이하’(원 단위). -/
abbrev amount48p4 (won : Nat) : Prop :=
  won ≤ 40000000

/-- 제48조제5항. 벌칙 중 ‘7년 이하’. -/
abbrev bound48p5 (years : Nat) : Prop :=
  years ≤ 7

/-- 제48조제5항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount48p5 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제48조제6항. 벌칙 중 ‘2년 이하’. -/
abbrev bound48p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제48조제6항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount48p6 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제48조제7항. 벌칙 중 ‘3년 이하’. -/
abbrev bound48p7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제7항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48p7 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조제8항. 벌칙 중 ‘1년 이하’. -/
abbrev bound48p8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조제8항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48p8 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조제9항. 벌칙 중 ‘10년 이하’. -/
abbrev bound48p9 (years : Nat) : Prop :=
  years ≤ 10

/-- 제48조제9항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound48p9n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제48조제9항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount48p9 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제48조제10항. 벌칙 중 ‘1년 이하’. -/
abbrev bound48p10 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조제10항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48p10 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조제12항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount48p12 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조. 벌칙 중 ‘3년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item1s2 item1s3 item2 item3 item4 item5 item5s2 item5s3 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제50조. 벌칙 중 ‘2년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 2

/-- 제50조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제51조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item1s2 item1s3 item1s4 item2 item3 item3s2 item4 item5 item5s2 item5s3 item5s4 item6 item6s2 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제51조. 벌칙 중 ‘1년 이하’. -/
abbrev bound51 (years : Nat) : Prop :=
  years ≤ 1

/-- 제51조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount51n2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제53조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount53n2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제53조의2. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount53s2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제53조의3. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare53s3 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제54조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9

/-- 제54조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p3 (item1 item1s2 item2 item2s2 item2s3 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제54조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount54p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제54조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조제5항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount54p5 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제54조제6항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount54p6 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.UrbanGas
