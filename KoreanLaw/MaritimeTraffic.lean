import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해상교통안전법 -/

namespace KoreanLaw.MaritimeTraffic

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해사안전관리» : LegalTerm .maritimeTraffic :=
  ⟨"해사안전관리", "제2조제1호", "“해사안전관리”란 「해사안전기본법」 제3조제1호에 따른 안전관리를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선박» : LegalTerm .maritimeTraffic :=
  ⟨"선박", "제2조제2호", "“선박”이란 「해사안전기본법」 제3조제2호에 따른 선박을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대한민국선박» : LegalTerm .maritimeTraffic :=
  ⟨"대한민국선박", "제2조제3호", "“대한민국선박”이란 「선박법」 제2조 각 호에 따른 선박을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«위험화물운반선» : LegalTerm .maritimeTraffic :=
  ⟨"위험화물운반선", "제2조제4호", "“위험화물운반선”이란 선체의 한 부분인 화물창(貨物倉)이나 선체에 고정된 탱크 등에 해양수산부령으로 정하는 위험물을 싣고 운반하는 선박을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«거대선» : LegalTerm .maritimeTraffic :=
  ⟨"거대선", "제2조제5호", "“거대선”(巨大船)이란 길이 200미터 이상의 선박을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«고속여객선» : LegalTerm .maritimeTraffic :=
  ⟨"고속여객선", "제2조제6호", "“고속여객선”이란 시속 15노트 이상으로 항행하는 여객선을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«동력선» : LegalTerm .maritimeTraffic :=
  ⟨"동력선", "제2조제7호", "“동력선”(動力船)이란 기관을 사용하여 추진(推進)하는 선박을 말한다. 다만, 돛을 설치한 선박이라도 주로 기관을 사용하여 추진하는 경우에는 동력선으로 본다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«범선» : LegalTerm .maritimeTraffic :=
  ⟨"범선", "제2조제8호", "“범선”(帆船)이란 돛을 사용하여 추진하는 선박을 말한다. 다만, 기관을 설치한 선박이라도 주로 돛을 사용하여 추진하는 경우에는 범선으로 본다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«어로에 종사하고 있는 선박» : LegalTerm .maritimeTraffic :=
  ⟨"어로에 종사하고 있는 선박", "제2조제9호", "“어로에 종사하고 있는 선박”이란 그물, 낚싯줄, 트롤망, 그 밖에 조종성능을 제한하는 어구(漁具)를 사용하여 어로(漁撈) 작업을 하고 있는 선박을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«조종불능선» : LegalTerm .maritimeTraffic :=
  ⟨"조종불능선", "제2조제10호", "“조종불능선”(操縱不能船)이란 선박의 조종성능을 제한하는 고장이나 그 밖의 사유로 조종을 할 수 없게 되어 다른 선박의 진로를 피할 수 없는 선박을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«조종제한선» : LegalTerm .maritimeTraffic :=
  ⟨"조종제한선", "제2조제11호", "“조종제한선”(操縱制限船)이란 다음 각 목의 작업과 그 밖에 선박의 조종성능을 제한하는 작업에 종사하고 있어 다른 선박의 진로를 피할 수 없는 선박을 말한다.\n가. 항로표지, 해저전선 또는 해저파이프라인의 부설ㆍ보수ㆍ인양 작업\n나. 준설(浚渫)ㆍ측량 또는 수중 작업\n다. 항행 중 보급, 사람 또는 화물의 이송 작업\n라. 항공기의 발착(發着)작업\n마. 기뢰(機雷)제거작업\n바. 진로에서 벗어날 수 있는 능력에 제한을 많이 받는 예인(曳引)작업"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«흘수제약선» : LegalTerm .maritimeTraffic :=
  ⟨"흘수제약선", "제2조제12호", "“흘수제약선”(吃水制約船)이란 가항(可航)수역의 수심 및 폭과 선박의 흘수와의 관계에 비추어 볼 때 그 진로에서 벗어날 수 있는 능력이 매우 제한되어 있는 동력선을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«해양시설» : LegalTerm .maritimeTraffic :=
  ⟨"해양시설", "제2조제13호", "“해양시설”이란 「해사안전기본법」 제3조제3호에 따른 시설을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«해상교통안전진단» : LegalTerm .maritimeTraffic :=
  ⟨"해상교통안전진단", "제2조제14호", "“해상교통안전진단”이란 해상교통안전에 영향을 미치는 다음 각 목의 사업(이하 “안전진단대상사업”이라 한다)으로 발생할 수 있는 항행안전 위험 요인을 전문적으로 조사ㆍ측정하고 평가하는 것을 말한다.\n가. 항로 또는 정박지의 지정ㆍ고시 또는 변경\n나. 선박의 통항을 금지하거나 제한하는 수역(水域)의 설정 또는 변경\n다. 수역에 설치되는 교량ㆍ터널ㆍ케이블 등 시설물의 건설ㆍ부설 또는 보수\n라. 항만 또는 부두의 개발ㆍ재개발\n마. 그 밖에 해상교통안전에 영향을 미치는 사업으로서 대통령령으로 정하는 사업"⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«항행장애물» : LegalTerm .maritimeTraffic :=
  ⟨"항행장애물", "제2조제15호", "“항행장애물”(航行障碍物)이란 선박으로부터 떨어진 물건, 침몰ㆍ좌초된 선박 또는 이로부터 유실(遺失)된 물건 등 해양수산부령으로 정하는 것으로서 선박항행에 장애가 되는 물건을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«통항로» : LegalTerm .maritimeTraffic :=
  ⟨"통항로", "제2조제16호", "“통항로”(通航路)란 선박의 항행안전을 확보하기 위하여 한쪽 방향으로만 항행할 수 있도록 되어 있는 일정한 범위의 수역을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«제한된 시계» : LegalTerm .maritimeTraffic :=
  ⟨"제한된 시계", "제2조제17호", "“제한된 시계”란 안개ㆍ연기ㆍ눈ㆍ비ㆍ모래바람 및 그 밖에 이와 비슷한 사유로 시계(視界)가 제한되어 있는 상태를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«항로지정제도» : LegalTerm .maritimeTraffic :=
  ⟨"항로지정제도", "제2조제18호", "“항로지정제도”란 선박이 통항하는 항로, 속력 및 그 밖에 선박 운항에 관한 사항을 지정하는 제도를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«항행 중» : LegalTerm .maritimeTraffic :=
  ⟨"항행 중", "제2조제19호", "“항행 중”이란 선박이 다음 각 목의 어느 하나에 해당하지 아니하는 상태를 말한다.\n가. 정박(碇泊)\n나. 항만의 안벽(岸壁) 등 계류시설에 매어 놓은 상태[계선부표(繫船浮標)나 정박하고 있는 선박에 매어 놓은 경우를 포함한다]\n다. 얹혀 있는 상태"⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«길이» : LegalTerm .maritimeTraffic :=
  ⟨"길이", "제2조제20호", "“길이”란 선체에 고정된 돌출물을 포함하여 선수(船首)의 끝단부터 선미(船尾)의 끝단 사이의 최대 수평거리를 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«폭» : LegalTerm .maritimeTraffic :=
  ⟨"폭", "제2조제21호", "“폭”이란 선박 길이의 횡방향 외판의 외면으로부터 반대쪽 외판의 외면 사이의 최대 수평거리를 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«통항분리제도» : LegalTerm .maritimeTraffic :=
  ⟨"통항분리제도", "제2조제22호", "“통항분리제도”란 선박의 충돌을 방지하기 위하여 통항로를 설정하거나 그 밖의 적절한 방법으로 한쪽 방향으로만 항행할 수 있도록 항로를 분리하는 제도를 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«분리선» : LegalTerm .maritimeTraffic :=
  ⟨"분리선", "제2조제23호", "“분리선”(分離線) 또는 “분리대”(分離帶)란 서로 다른 방향으로 진행하는 통항로를 나누는 선 또는 일정한 폭의 수역을 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«분리대» : LegalTerm .maritimeTraffic :=
  ⟨"분리대", "제2조제23호", "“분리선”(分離線) 또는 “분리대”(分離帶)란 서로 다른 방향으로 진행하는 통항로를 나누는 선 또는 일정한 폭의 수역을 말한다."⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«연안통항대» : LegalTerm .maritimeTraffic :=
  ⟨"연안통항대", "제2조제24호", "“연안통항대”(沿岸通航帶)란 통항분리수역의 육지 쪽 경계선과 해안 사이의 수역을 말한다."⟩

/-- 제2조제25호. 정의 선언. -/
def «정의».«예인선열» : LegalTerm .maritimeTraffic :=
  ⟨"예인선열", "제2조제25호", "“예인선열”(曳引船列)이란 선박이 다른 선박을 끌거나 밀어 항행할 때의 선단(船團) 전체를 말한다."⟩

/-- 제2조제26호. 정의 선언. -/
def «정의».«대수속력» : LegalTerm .maritimeTraffic :=
  ⟨"대수속력", "제2조제26호", "“대수속력”(對水速力)이란 선박의 물에 대한 속력으로서 자기 선박 또는 다른 선박의 추진장치의 작용이나 그로 인한 선박의 타력(惰力)에 의하여 생기는 것을 말한다."⟩

/-- 제97조. 정의 선언. -/
def «정의».«기적» : LegalTerm .maritimeTraffic :=
  ⟨"기적", "제97조", "“기적”(汽笛)이란 다음 각 호의 구분에 따라 단음(短音)과 장음(長音)을 발할 수 있는 음향신호장치를 말한다.\n1. 단음: 1초 정도 계속되는 고동소리\n2. 장음: 4초부터 6초까지의 시간 동안 계속되는 고동소리"⟩

/-- 제105조제1항. 설치 선언. -/
def «설치».«선박안전관리사협회» : Institution .maritimeTraffic :=
  ⟨"선박안전관리사협회", "제105조제1항", .optional, "안전관리책임자 등 선박안전관리 종사자는 선박안전관리 업무의 개선ㆍ발전과 선박안전관리사의 권익증진 및 자질향상을 위하여 선박안전관리사협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제59조제3항. 해사안전 우수사업자의 지정 등. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제110조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제50조제1항에 따라 해양수산부장관의 업무를 대행하는 정부대행기관 및 제109조제3항에 따라 위탁받은 업무에 종사하는 전문기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 보호수역의 입역 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제1항. 교통안전특정해역의 설정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제3항. 공사 또는 작업 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 유조선의 통항제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 유조선의 통항제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제4항. 해상교통안전진단 중 ‘10일 이내’. -/
abbrev bound13p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제13조제5항. 해상교통안전진단 중 ‘45일 이내’. -/
abbrev bound13p5 (days : Nat) : Prop :=
  days ≤ 45

/-- 제13조제7항. 해상교통안전진단 중 ‘10일 이내’. -/
abbrev bound13p7 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조제1항. 안전진단서 제출이 면제되는 사업 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 안전진단서 제출이 면제되는 사업 등 중 ‘30일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제4항. 안전진단서 제출이 면제되는 사업 등 중 ‘45일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 45

/-- 제15조제1항. 검토의견에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제2항. 검토의견에 대한 이의신청 중 ‘20일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조제8항. 처분기관의 허가 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 국가기관 또는 지방자치단체의 해상교통안전진단 등 중 ‘45일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 45

/-- 제17조제3항. 국가기관 또는 지방자치단체의 해상교통안전진단 등 중 ‘30일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제4항. 국가기관 또는 지방자치단체의 해상교통안전진단 등 중 ‘20일 이내’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제17조제4항. 국가기관 또는 지방자치단체의 해상교통안전진단 등 중 ‘10일 이내’. -/
abbrev bound17p4n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제8항. 국가기관 또는 지방자치단체의 해상교통안전진단 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조. 안전진단대행업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제2항. 권리와 의무의 승계 중 ‘30일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제20조제3항. 권리와 의무의 승계 중 ‘3일 이내’. -/
abbrev bound20p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제22조제1항. 안전진단대행업자의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제22조제1항. 안전진단대행업자의 등록 취소 등 중 ‘6개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제3항. 안전진단대행업자의 업무계속 중 ‘10일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제23조제4항. 안전진단대행업자의 업무계속 중 ‘30일 이내’. -/
abbrev bound23p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제1항. 항행장애물의 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 항로 등의 보전 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제4항. 항로 등의 보전 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제2항. 술에 취한 상태에서의 조타기 조작 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 해기사 면허의 취소ㆍ정지 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제2항. 선장의 권한 등 중 ‘10일 이내’. -/
abbrev bound45p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제46조제2항. 선박의 안전관리체제 수립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제46조제3항. 선박의 안전관리체제 수립 등 중 각 호의 결합(모두). -/
abbrev allItems46p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제46조제4항. 선박의 안전관리체제 수립 등 중 ‘10일 이내’. -/
abbrev bound46p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제47조제3항. 선박소유자의 안전관리책임자 선임의무 등 중 ‘10일 이내’. -/
abbrev bound47p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제50조제6항. 인증심사 업무의 대행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제52조제1항. 인증심사에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound52p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제56조제1항. 안전관리대행업의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제56조제1항. 안전관리대행업의 등록 취소 등 중 ‘6개월 이내’. -/
abbrev bound56p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제59조제1항. 해사안전 우수사업자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제59조제3항. 해사안전 우수사업자의 지정 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation59p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제59조제5항. 해사안전 우수사업자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조제5항. 해사안전 우수사업자의 지정 등 중 ‘3개월 이내’. -/
abbrev bound59p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제62조제1항. 항행정지명령 등에 대한 이의신청 특례 중 ‘90일 이내’. -/
abbrev bound62p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제62조제2항. 항행정지명령 등에 대한 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound62p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제62조제2항. 항행정지명령 등에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound62p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제66조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제1항. 자격의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제67조제1항. 자격의 취소ㆍ정지 중 ‘3년 이내’. -/
abbrev bound67p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제67조제1항제5호. 자격의 취소ㆍ정지 중 ‘3회 이상’. -/
abbrev bound67p1i5 (times : Nat) : Prop :=
  times ≥ 3

/-- 제67조제1항제5호. 자격의 취소ㆍ정지 중 ‘2년 이내’. -/
abbrev bound67p1i5n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제79조제2항. 마주치는 상태 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제84조제6항. 제한된 시계에서 선박의 항법 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제6호. 등화의 종류 중 ‘120회 이상’. -/
abbrev bound86i6 (times : Nat) : Prop :=
  times ≥ 120

/-- 제99조제5항. 조종신호와 경고신호 중 ‘5회 이상’. -/
abbrev bound99p5 (times : Nat) : Prop :=
  times ≥ 5

/-- 제99조제5항. 조종신호와 경고신호 중 ‘5회 이상’. -/
abbrev bound99p5n2 (times : Nat) : Prop :=
  times ≥ 5

/-- 제107조. 비밀유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem107 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제108조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem108 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제111조. 벌칙 중 ‘5년 이하’. -/
abbrev bound111 (years : Nat) : Prop :=
  years ≤ 5

/-- 제111조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount111 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제112조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem112 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제112조. 벌칙 중 ‘3년 이하’. -/
abbrev bound112 (years : Nat) : Prop :=
  years ≤ 3

/-- 제112조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount112 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제113조제1항제1호. 벌칙 중 ‘2년 이상 5년 이하’. -/
abbrev bound113p1i1 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 5

/-- 제113조제1항제1호. 벌칙 중 ‘2천만원 이상’(원 단위). -/
abbrev amount113p1i1 (won : Nat) : Prop :=
  won ≥ 20000000

/-- 제113조제1항제1호. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount113p1i1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제113조제1항제2호. 벌칙 중 ‘1년 이상 2년 이하’. -/
abbrev bound113p1i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 2

/-- 제113조제1항제2호. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount113p1i2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제113조제1항제2호. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount113p1i2n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제113조제1항제3호. 벌칙 중 ‘1년 이하’. -/
abbrev bound113p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제113조제1항제3호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount113p1i3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제113조제2항제1호. 벌칙 중 ‘2년 이상 6년 이하’. -/
abbrev bound113p2i1 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 6

/-- 제113조제2항제1호. 벌칙 중 ‘2천만원 이상’(원 단위). -/
abbrev amount113p2i1 (won : Nat) : Prop :=
  won ≥ 20000000

/-- 제113조제2항제1호. 벌칙 중 ‘4천만원 이하’(원 단위). -/
abbrev amount113p2i1n2 (won : Nat) : Prop :=
  won ≤ 40000000

/-- 제113조제2항제2호. 벌칙 중 ‘1년 이상 5년 이하’. -/
abbrev bound113p2i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제113조제2항제2호. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount113p2i2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제113조제2항제2호. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount113p2i2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제113조제3항제1호. 벌칙 중 ‘3년 이하’. -/
abbrev bound113p3i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제113조제3항제1호. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount113p3i1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제113조제3항제2호. 벌칙 중 ‘1년 이상 6년 이하’. -/
abbrev bound113p3i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 6

/-- 제113조제3항제2호. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount113p3i2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제113조제3항제2호. 벌칙 중 ‘4천만원 이하’(원 단위). -/
abbrev amount113p3i2n2 (won : Nat) : Prop :=
  won ≤ 40000000

/-- 제114조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem114 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 item23 item24 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22 ∨ item23 ∨ item24

/-- 제114조. 벌칙 중 ‘1년 이하’. -/
abbrev bound114 (years : Nat) : Prop :=
  years ≤ 1

/-- 제114조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount114 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제115조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem115 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제115조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount115 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제116조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem116 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제116조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount116 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제117조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare117 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제118조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount118p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제118조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제118조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount118p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제118조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 item23 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22 ∨ item23

/-- 제118조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount118p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제118조제4항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount118p4 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제118조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제118조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount118p5 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MaritimeTraffic
