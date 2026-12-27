import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건축법 -/

namespace KoreanLaw.BuildingAct

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«대지» : LegalTerm .buildingAct :=
  ⟨"대지", "제2조제1항제1호", "“대지(垈地)”란 「공간정보의 구축 및 관리 등에 관한 법률」에 따라 각 필지(筆地)로 나눈 토지를 말한다. 다만, 대통령령으로 정하는 토지는 둘 이상의 필지를 하나의 대지로 하거나 하나 이상의 필지의 일부를 하나의 대지로 할 수 있다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«건축물» : LegalTerm .buildingAct :=
  ⟨"건축물", "제2조제1항제2호", "“건축물”이란 토지에 정착(定着)하는 공작물 중 지붕과 기둥 또는 벽이 있는 것과 이에 딸린 시설물, 지하나 고가(高架)의 공작물에 설치하는 사무소ㆍ공연장ㆍ점포ㆍ차고ㆍ창고, 그 밖에 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«건축물의 용도» : LegalTerm .buildingAct :=
  ⟨"건축물의 용도", "제2조제1항제3호", "“건축물의 용도”란 건축물의 종류를 유사한 구조, 이용 목적 및 형태별로 묶어 분류한 것을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«건축설비» : LegalTerm .buildingAct :=
  ⟨"건축설비", "제2조제1항제4호", "“건축설비”란 건축물에 설치하는 전기ㆍ전화 설비, 초고속 정보통신 설비, 지능형 홈네트워크 설비, 가스ㆍ급수ㆍ배수(配水)ㆍ배수(排水)ㆍ환기ㆍ난방ㆍ냉방ㆍ소화(消火)ㆍ배연(排煙) 및 오물처리의 설비, 굴뚝, 승강기, 피뢰침, 국기 게양대, 공동시청 안테나, 유선방송 수신시설, 우편함, 저수조(貯水槽), 방범시설, 그 밖에 국토교통부령으로 정하는 설비를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«지하층» : LegalTerm .buildingAct :=
  ⟨"지하층", "제2조제1항제5호", "“지하층”이란 건축물의 바닥이 지표면 아래에 있는 층으로서 바닥에서 지표면까지 평균높이가 해당 층 높이의 2분의 1 이상인 것을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«거실» : LegalTerm .buildingAct :=
  ⟨"거실", "제2조제1항제6호", "“거실”이란 건축물 안에서 거주, 집무, 작업, 집회, 오락, 그 밖에 이와 유사한 목적을 위하여 사용되는 방을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«주요구조부» : LegalTerm .buildingAct :=
  ⟨"주요구조부", "제2조제1항제7호", "“주요구조부”란 내력벽(耐力壁), 기둥, 바닥, 보, 지붕틀 및 주계단(主階段)을 말한다. 다만, 사이 기둥, 최하층 바닥, 작은 보, 차양, 옥외 계단, 그 밖에 이와 유사한 것으로 건축물의 구조상 중요하지 아니한 부분은 제외한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«건축» : LegalTerm .buildingAct :=
  ⟨"건축", "제2조제1항제8호", "“건축”이란 건축물을 신축ㆍ증축ㆍ개축ㆍ재축(再築)하거나 건축물을 이전하는 것을 말한다."⟩

/-- 제2조제1항제8호의2. 정의 선언. -/
def «정의».«결합건축» : LegalTerm .buildingAct :=
  ⟨"결합건축", "제2조제1항제8호의2", "“결합건축”이란 제56조에 따른 용적률을 개별 대지마다 적용하지 아니하고, 2개 이상의 대지를 대상으로 통합적용하여 건축물을 건축하는 것을 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«대수선» : LegalTerm .buildingAct :=
  ⟨"대수선", "제2조제1항제9호", "“대수선”이란 건축물의 기둥, 보, 내력벽, 주계단 등의 구조나 외부 형태를 수선ㆍ변경하거나 증설하는 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«리모델링» : LegalTerm .buildingAct :=
  ⟨"리모델링", "제2조제1항제10호", "“리모델링”이란 건축물의 노후화를 억제하거나 기능 향상 등을 위하여 대수선하거나 건축물의 일부를 증축 또는 개축하는 행위를 말한다."⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«도로» : LegalTerm .buildingAct :=
  ⟨"도로", "제2조제1항제11호", "“도로”란 보행과 자동차 통행이 가능한 너비 4미터 이상의 도로(지형적으로 자동차 통행이 불가능한 경우와 막다른 도로의 경우에는 대통령령으로 정하는 구조와 너비의 도로)로서 다음 각 목의 어느 하나에 해당하는 도로나 그 예정도로를 말한다.\n가. 「국토의 계획 및 이용에 관한 법률」, 「도로법」, 「사도법」, 그 밖의 관계 법령에 따라 신설 또는 변경에 관한 고시가 된 도로\n나. 건축허가 또는 신고 시에 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 또는 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)이 위치를 지정하여 공고한 도로"⟩

/-- 제2조제1항제12호. 정의 선언. -/
def «정의».«건축주» : LegalTerm .buildingAct :=
  ⟨"건축주", "제2조제1항제12호", "“건축주”란 건축물의 건축ㆍ대수선ㆍ용도변경, 건축설비의 설치 또는 공작물의 축조(이하 “건축물의 건축등”이라 한다) 에 관한 공사를 발주하거나 현장 관리인을 두어 스스로 그 공사를 하는 자를 말한다."⟩

/-- 제2조제1항제12호의2. 정의 선언. -/
def «정의».«제조업자» : LegalTerm .buildingAct :=
  ⟨"제조업자", "제2조제1항제12호의2", "“제조업자”란 건축물의 건축ㆍ대수선ㆍ용도변경, 건축설비의 설치 또는 공작물의 축조 등에 필요한 건축자재를 제조하는 사람을 말한다."⟩

/-- 제2조제1항제12호의3. 정의 선언. -/
def «정의».«유통업자» : LegalTerm .buildingAct :=
  ⟨"유통업자", "제2조제1항제12호의3", "“유통업자”란 건축물의 건축ㆍ대수선ㆍ용도변경, 건축설비의 설치 또는 공작물의 축조에 필요한 건축자재를 판매하거나 공사현장에 납품하는 사람을 말한다."⟩

/-- 제2조제1항제13호. 정의 선언. -/
def «정의».«설계자» : LegalTerm .buildingAct :=
  ⟨"설계자", "제2조제1항제13호", "“설계자”란 자기의 책임(보조자의 도움을 받는 경우를 포함한다)으로 설계도서를 작성하고 그 설계도서에서 의도하는 바를 해설하며, 지도하고 자문에 응하는 자를 말한다."⟩

/-- 제2조제1항제14호. 정의 선언. -/
def «정의».«설계도서» : LegalTerm .buildingAct :=
  ⟨"설계도서", "제2조제1항제14호", "“설계도서”란 건축물의 건축등에 관한 공사용 도면, 구조 계산서, 시방서(示方書), 그 밖에 국토교통부령으로 정하는 공사에 필요한 서류를 말한다."⟩

/-- 제2조제1항제15호. 정의 선언. -/
def «정의».«공사감리자» : LegalTerm .buildingAct :=
  ⟨"공사감리자", "제2조제1항제15호", "“공사감리자”란 자기의 책임(보조자의 도움을 받는 경우를 포함한다)으로 이 법으로 정하는 바에 따라 건축물, 건축설비 또는 공작물이 설계도서의 내용대로 시공되는지를 확인하고, 품질관리ㆍ공사관리ㆍ안전관리 등에 대하여 지도ㆍ감독하는 자를 말한다."⟩

/-- 제2조제1항제16호. 정의 선언. -/
def «정의».«공사시공자» : LegalTerm .buildingAct :=
  ⟨"공사시공자", "제2조제1항제16호", "“공사시공자”란 「건설산업기본법」 제2조제4호에 따른 건설공사를 하는 자를 말한다."⟩

/-- 제2조제1항제16호의2. 정의 선언. -/
def «정의».«건축물의 유지ㆍ관리» : LegalTerm .buildingAct :=
  ⟨"건축물의 유지ㆍ관리", "제2조제1항제16호의2", "“건축물의 유지ㆍ관리”란 건축물의 소유자나 관리자가 사용 승인된 건축물의 대지ㆍ구조ㆍ설비 및 용도 등을 지속적으로 유지하기 위하여 건축물이 멸실될 때까지 관리하는 행위를 말한다."⟩

/-- 제2조제1항제17호. 정의 선언. -/
def «정의».«관계전문기술자» : LegalTerm .buildingAct :=
  ⟨"관계전문기술자", "제2조제1항제17호", "“관계전문기술자”란 건축물의 구조ㆍ설비 등 건축물과 관련된 전문기술자격을 보유하고 설계와 공사감리에 참여하여 설계자 및 공사감리자와 협력하는 자를 말한다."⟩

/-- 제2조제1항제18호. 정의 선언. -/
def «정의».«특별건축구역» : LegalTerm .buildingAct :=
  ⟨"특별건축구역", "제2조제1항제18호", "“특별건축구역”이란 조화롭고 창의적인 건축물의 건축을 통하여 도시경관의 창출, 건설기술 수준향상 및 건축 관련 제도개선을 도모하기 위하여 이 법 또는 관계 법령에 따라 일부 규정을 적용하지 아니하거나 완화 또는 통합하여 적용할 수 있도록 특별히 지정하는 구역을 말한다."⟩

/-- 제2조제1항제19호. 정의 선언. -/
def «정의».«고층건축물» : LegalTerm .buildingAct :=
  ⟨"고층건축물", "제2조제1항제19호", "“고층건축물”이란 층수가 30층 이상이거나 높이가 120미터 이상인 건축물을 말한다."⟩

/-- 제2조제1항제20호. 정의 선언. -/
def «정의».«실내건축» : LegalTerm .buildingAct :=
  ⟨"실내건축", "제2조제1항제20호", "“실내건축”이란 건축물의 실내를 안전하고 쾌적하며 효율적으로 사용하기 위하여 내부 공간을 칸막이로 구획하거나 벽지, 천장재, 바닥재, 유리 등 대통령령으로 정하는 재료 또는 장식물을 설치하는 것을 말한다."⟩

/-- 제2조제1항제21호. 정의 선언. -/
def «정의».«부속구조물» : LegalTerm .buildingAct :=
  ⟨"부속구조물", "제2조제1항제21호", "“부속구조물”이란 건축물의 안전ㆍ기능ㆍ환경 등을 향상시키기 위하여 건축물에 추가적으로 설치하는 환기시설물 등 대통령령으로 정하는 구조물을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«건축위원회» : Institution .buildingAct :=
  ⟨"건축위원회", "제4조제1항", .required, "국토교통부장관, 시ㆍ도지사 및 시장ㆍ군수ㆍ구청장은 다음 각 호의 사항을 조사ㆍ심의ㆍ조정 또는 재정(이하 이 조에서 “심의등”이라 한다)하기 위하여 각각 건축위원회를 두어야 한다.\n1. 이 법과 조례의 제정ㆍ개정 및 시행에 관한 중요 사항\n2. 건축물의 건축등과 관련된 분쟁의 조정 또는 재정에 관한 사항. 다만, 시ㆍ도지사 및 시장ㆍ군수ㆍ구청장이 두는 건축위원회는 제외한다.\n3. 건축물의 건축등과 관련된 민원에 관한 사항. 다만, 국토교통부장관이 두는 건축위원회는 제외한다.\n4. 건축물의 건축 또는 대수선에 관한 사항\n5. 다른 법령에서 건축위원회의 심의를 받도록 규정한 사항"⟩

/-- 제87조의2제1항. 설치 선언. -/
def «설치».«지역건축안전센터_제87조의2제1항» : Institution .buildingAct :=
  ⟨"지역건축안전센터", "제87조의2제1항", .optional, "지방자치단체의 장은 다음 각 호의 업무를 수행하기 위하여 관할 구역에 지역건축안전센터를 설치할 수 있다.\n1. 제21조, 제22조, 제27조 및 제87조에 따른 기술적인 사항에 대한 보고ㆍ확인ㆍ검토ㆍ심사 및 점검\n1의2. 제11조, 제14조 및 제16조에 따른 허가 또는 신고에 관한 업무\n2. 제25조에 따른 공사감리에 대한 관리ㆍ감독\n3. 삭제\n4. 그 밖에 대통령령으로 정하는 사항"⟩

/-- 제87조의2제2항. 설치 선언. -/
def «설치».«지역건축안전센터_제87조의2제2항» : Institution .buildingAct :=
  ⟨"지역건축안전센터", "제87조의2제2항", .required, "제1항에도 불구하고 다음 각 호의 어느 하나에 해당하는 지방자치단체의 장은 관할 구역에 지역건축안전센터를 설치하여야 한다.\n1. 시ㆍ도\n2. 인구 50만명 이상 시ㆍ군ㆍ구\n3. 국토교통부령으로 정하는 바에 따라 산정한 건축허가 면적(직전 5년 동안의 연평균 건축허가 면적을 말한다) 또는 노후건축물 비율이 전국 지방자치단체 중 상위 30퍼센트 이내에 해당하는 인구 50만명 미만 시ㆍ군ㆍ구"⟩

/-- 제88조제1항. 설치 선언. -/
def «설치».«건축분쟁전문위원회» : Institution .buildingAct :=
  ⟨"건축분쟁전문위원회", "제88조제1항", .required, "건축등과 관련된 다음 각 호의 분쟁(「건설산업기본법」 제69조에 따른 조정의 대상이 되는 분쟁은 제외한다. 이하 같다)의 조정(調停) 및 재정(裁定)을 하기 위하여 국토교통부에 건축분쟁전문위원회(이하 “분쟁위원회”라 한다)를 둔다.\n1. 건축관계자와 해당 건축물의 건축등으로 피해를 입은 인근주민(이하 “인근주민”이라 한다) 간의 분쟁\n2. 관계전문기술자와 인근주민 간의 분쟁\n3. 건축관계자와 관계전문기술자 간의 분쟁\n4. 건축관계자 간의 분쟁\n5. 인근주민 간의 분쟁\n6. 관계전문기술자 간의 분쟁\n7. 그 밖에 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제77조의17제4항. 결합건축협정 유지기간과 용적률 환원 후 신축ㆍ개축ㆍ재축 예외. -/
abbrev agreementPeriod (years : Nat) (restored newBuild alteration rebuilding : Prop) : Prop :=
  30 ≤ years ∨ (restored ∧ (newBuild ∨ alteration ∨ rebuilding))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제5호. ‘지하층’의 정의 중 ‘2분의 1 이상’. -/
abbrev ratio2p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제3조제1항. 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제3조제2항. 적용 제외 중 ‘500명 이상’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≥ 500

/-- 제4조의2제3항. 건축위원회의 건축 심의 등 중 ‘1개월 이내’. -/
abbrev bound4s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제4조의2제4항. 건축위원회의 건축 심의 등 중 ‘15일 이내’. -/
abbrev bound4s2p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제4조의5제3항. 질의민원 심의의 신청 중 ‘15일 이내’. -/
abbrev bound4s5p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제4조의5제3항. 질의민원 심의의 신청 중 ‘15일 이내’. -/
abbrev bound4s5p3n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제4조의7제3항. 의견의 제시 등 중 ‘10일 이내’. -/
abbrev bound4s7p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제7항. 건축 관련 입지와 규모의 사전결정 중 ‘15일 이내’. -/
abbrev bound10p7 (days : Nat) : Prop :=
  days ≤ 15

/-- 제10조제9항. 건축 관련 입지와 규모의 사전결정 중 ‘2년 이내’. -/
abbrev bound10p9 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조제2항. 건축허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제6항. 건축허가 중 ‘15일 이내’. -/
abbrev bound11p6 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조제6항. 건축허가 중 ‘15일 이내’. -/
abbrev bound11p6n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조제7항. 건축허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제10항. 건축허가 중 ‘2년 이내’. -/
abbrev bound11p10 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조제11항제2호. 건축허가 중 ‘100분의 80 이상’. -/
abbrev ratio11p11i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제11조제11항제2호. 건축허가 중 ‘100분의 80 이상’. -/
abbrev ratio11p11i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제14조제1항. 건축신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제1항제1호. 건축신고 중 ‘10분의 1 이내’. -/
abbrev ratio14p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≤ 1 * base

/-- 제14조제3항. 건축신고 중 ‘5일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제14조제3항. 건축신고 중 ‘20일 이내’. -/
abbrev bound14p3n2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제14조제4항. 건축신고 중 ‘5일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제14조제5항. 건축신고 중 ‘1년 이내’. -/
abbrev bound14p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조의2제1항. 매도청구 등 중 ‘3개월 이상’. -/
abbrev bound17s2p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제17조의3제1항. 소유자를 확인하기 곤란한 공유지분 등에 대한 처분 중 ‘30일 이상’. -/
abbrev bound17s3p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제17조의3제3항. 소유자를 확인하기 곤란한 공유지분 등에 대한 처분 중 ‘2인 이상’. -/
abbrev bound17s3p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제4항. 건축허가 제한 등 중 ‘2년 이내’. -/
abbrev bound18p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제4항. 건축허가 제한 등 중 ‘1년 이내’. -/
abbrev bound18p4n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항. 가설건축물 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제7항. 가설건축물 중 ‘15일 이내’. -/
abbrev bound20p7 (days : Nat) : Prop :=
  days ≤ 15

/-- 제20조제7항. 가설건축물 중 ‘15일 이내’. -/
abbrev bound20p7n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제21조제3항. 착공신고 등 중 ‘3일 이내’. -/
abbrev bound21p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제25조의2제1항. 건축관계자등에 대한 업무제한 중 ‘1년 이내’. -/
abbrev bound25s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조의2제5항제1호. 건축관계자등에 대한 업무제한 중 ‘3억원 이하’(원 단위). -/
abbrev amount25s2p5i1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제25조의2제5항제2호. 건축관계자등에 대한 업무제한 중 ‘10억원 이하’(원 단위). -/
abbrev amount25s2p5i2 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제38조제1항. 건축물대장 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제38조제2항. 건축물대장 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation38p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제1항. 등기촉탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 공개 공지 등의 확보 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조의3제1항. 건축물의 내진능력 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조의6제3항. 건축자재등 품질인정기관의 지정ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s6p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제59조제1항. 맞벽 건축과 연결복도 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제1항제3호. 일조 등의 확보를 위한 건축물의 높이 제한 중 ‘2분의 1 이상’. -/
abbrev ratio61p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제61조제2항. 일조 등의 확보를 위한 건축물의 높이 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제3항. 일조 등의 확보를 위한 건축물의 높이 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제67조제1항. 관계전문기술자 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제69조제2항. 특별건축구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제70조. 특별건축구역의 건축물 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제71조제4항. 특별건축구역의 지정절차 등 중 ‘30일 이내’. -/
abbrev bound71p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제71조제10항. 특별건축구역의 지정절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제71조제10항제3호. 특별건축구역의 지정절차 등 중 ‘5년 이내’. -/
abbrev bound71p10i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제74조제3항. 통합적용계획의 수립 및 시행 중 ‘20일 이내’. -/
abbrev bound74p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제77조의2제1항. 특별가로구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s2p1 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제77조의4제1항. 건축협정의 체결 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제77조의4제4항. 건축협정의 체결 중 각 호의 결합(모두). -/
abbrev allItems77s4p4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제77조의15제1항. 결합건축 대상지 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제77조의15제2항. 결합건축 대상지 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조제4항. 감독 중 ‘매년’의 주기. -/
abbrev annual78p4 (years : Nat) : Prop :=
  years = 1

/-- 제79조제5항. 위반 건축물 등에 대한 조치 등 중 ‘1회 이상’. -/
abbrev bound79p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제80조제2항. 이행강제금 중 ‘100분의 50 이상’. -/
abbrev ratio80p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제80조제2항. 이행강제금 중 ‘100분의 100 이하’. -/
abbrev ratio80p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 100 * base

/-- 제80조제5항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound80p5 (times : Nat) : Prop :=
  times ≤ 2

/-- 제85조제1항. 「행정대집행법」 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제87조의2제2항. 지역건축안전센터 설립 중 각 호의 결합(어느 하나). -/
abbrev anyItem87s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조의3제2항제3호. 건축안전특별회계의 설치 중 ‘100분의 50 이상’. -/
abbrev ratio87s3p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제89조제1항. 분쟁위원회의 구성 중 ‘15명 이내’. -/
abbrev bound89p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제89조제2항. 분쟁위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p2 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제89조제2항. 분쟁위원회의 구성 중 ‘2명 이상’. -/
abbrev bound89p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제89조제2항제1호. 분쟁위원회의 구성 중 ‘1년 이상’. -/
abbrev bound89p2i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제89조제2항제3호. 분쟁위원회의 구성 중 ‘3년 이상’. -/
abbrev bound89p2i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제89조제2항제4호. 분쟁위원회의 구성 중 ‘6년 이상’. -/
abbrev bound89p2i4 (years : Nat) : Prop :=
  years ≥ 6

/-- 제89조제2항제5호. 분쟁위원회의 구성 중 ‘6년 이상’. -/
abbrev bound89p2i5 (years : Nat) : Prop :=
  years ≥ 6

/-- 제89조제2항제6호. 분쟁위원회의 구성 중 ‘15년 이상’. -/
abbrev bound89p2i6 (years : Nat) : Prop :=
  years ≥ 15

/-- 제89조제6항. 분쟁위원회의 구성 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes89p6 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제89조제7항. 분쟁위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제92조제2항. 조정등의 신청 중 ‘1명 이상’. -/
abbrev bound92p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제92조제3항. 조정등의 신청 중 ‘60일 이내’. -/
abbrev bound92p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제92조제3항. 조정등의 신청 중 ‘120일 이내’. -/
abbrev bound92p3n2 (days : Nat) : Prop :=
  days ≤ 120

/-- 제94조제2항. 조정위원회와 재정위원회 중 ‘1명 이상’. -/
abbrev bound94p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제96조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound96p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제99조. 재정의 효력 등 중 ‘60일 이내’. -/
abbrev bound99 (days : Nat) : Prop :=
  days ≤ 60

/-- 제105조. 벌칙 적용 시 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem105 (item1 item1s2 item1s3 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제106조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound106p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제106조제2항. 벌칙 중 ‘3년 이상’. -/
abbrev bound106p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제107조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound107p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제107조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount107p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제107조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound107p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제107조제2항. 벌칙 중 ‘10억원 이하’(원 단위). -/
abbrev amount107p2 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제108조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제108조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound108p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제108조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount108p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제109조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem109 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제109조. 벌칙 중 ‘2년 이하’. -/
abbrev bound109 (years : Nat) : Prop :=
  years ≤ 2

/-- 제109조. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount109 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제110조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem110 (item1 item1s2 item2 item3 item4 item5 item6 item6s2 item8 item8s2 item9 item9s2 item9s3 item12 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item8 ∨ item8s2 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item12

/-- 제110조. 벌칙 중 ‘2년 이하’. -/
abbrev bound110 (years : Nat) : Prop :=
  years ≤ 2

/-- 제110조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount110 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제111조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem111 (item1 item2 item3 item3s2 item4 item5 item5s2 item6 item6s2 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item9

/-- 제111조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount111 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제112조제1항. 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount112p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제112조제2항. 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount112p2 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제113조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem113p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제113조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount113p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제113조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem113p2 (item1 item2 item6 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item6 ∨ item8 ∨ item9

/-- 제113조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount113p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제113조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount113p3 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.BuildingAct
