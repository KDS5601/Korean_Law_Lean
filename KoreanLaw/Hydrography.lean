import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양조사와 해양정보 활용에 관한 법률 -/

namespace KoreanLaw.Hydrography

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양조사» : LegalTerm .hydrography :=
  ⟨"해양조사", "제2조제1호", "“해양조사”란 선박의 교통안전, 해양의 보전ㆍ이용ㆍ개발 및 해양관할권의 확보 등에 이용할 목적으로 이 법에 따라 실시하는 해양관측, 수로측량 및 해양지명조사를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해양관측» : LegalTerm .hydrography :=
  ⟨"해양관측", "제2조제2호", "“해양관측”이란 해양의 특성 및 그 변화를 과학적인 방법으로 관찰ㆍ측정하고 관련 정보를 수집하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수로측량» : LegalTerm .hydrography :=
  ⟨"수로측량", "제2조제3호", "“수로측량”이란 다음 각 목의 측량 또는 조사를 말한다.\n가. 해양 등 수역(水域)의 수심ㆍ지구자기(地球磁氣)ㆍ중력ㆍ지형ㆍ지질의 측량과 해안선 및 이에 딸린 토지의 측량\n나. 선박의 안전항해를 위하여 실시하는 항해목표물, 장애물, 항만시설, 선박편의시설, 항로 특이사항 및 유빙(流氷) 등에 관한 자료를 수집하기 위한 항로조사\n다. 연안(「연안관리법」 제2조제1호에 따른 연안을 말한다. 이하 같다)의 자연환경 실태와 그 변화에 대한 조사"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기본수로측량» : LegalTerm .hydrography :=
  ⟨"기본수로측량", "제2조제4호", "“기본수로측량”이란 모든 수로측량의 기초가 되는 측량으로서 제19조에 따라 해양수산부장관이 실시하는 수로측량을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«일반수로측량» : LegalTerm .hydrography :=
  ⟨"일반수로측량", "제2조제5호", "“일반수로측량”이란 기본수로측량 외의 수로측량을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해양지명조사» : LegalTerm .hydrography :=
  ⟨"해양지명조사", "제2조제6호", "“해양지명조사”란 해양지명을 제정ㆍ변경 또는 관리하기 위하여 필요한 지형조사 및 문헌조사 등의 조사를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«국가해양기준점» : LegalTerm .hydrography :=
  ⟨"국가해양기준점", "제2조제7호", "“국가해양기준점”이란 해양조사의 정확도를 확보하고 효율성을 높이기 위하여 특정 지점을 제8조제1항에 따른 해양조사의 기준에 따라 측정하고 좌표 등으로 표시하여, 해양조사를 할 때 기준으로 사용하는 점을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«국가해양관측망» : LegalTerm .hydrography :=
  ⟨"국가해양관측망", "제2조제8호", "“국가해양관측망”이란 해양수산부장관이 해양관측을 하고 해양관측에 관한 자료를 수집ㆍ가공ㆍ저장ㆍ검색ㆍ표출ㆍ송수신 또는 활용할 수 있도록 구축ㆍ운영하는 해양관측시설의 조합을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«해양지명» : LegalTerm .hydrography :=
  ⟨"해양지명", "제2조제9호", "“해양지명”이란 자연적으로 형성된 해양ㆍ해협ㆍ만(灣)ㆍ포(浦) 및 수로 등의 이름과 초(礁)ㆍ퇴(堆)ㆍ해저협곡ㆍ해저분지ㆍ해저산ㆍ해저산맥ㆍ해령(海嶺)ㆍ해구(海溝) 등 해저지형의 이름을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«해양정보» : LegalTerm .hydrography :=
  ⟨"해양정보", "제2조제10호", "“해양정보”란 해양조사를 통하여 얻은 최종 결과를 말하며, 해양관측한 자료를 기초로 분석하여 얻은 해양예측정보를 포함한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«해양정보간행물» : LegalTerm .hydrography :=
  ⟨"해양정보간행물", "제2조제11호", "“해양정보간행물”이란 해양정보를 도면(圖面), 서지(書誌) 또는 수치제작물(해양에 관한 여러 정보를 수치화한 후 정보처리시스템에서 사용할 수 있도록 제작한 것을 말한다. 이하 같다)의 형태로 제작한 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«항해용 간행물» : LegalTerm .hydrography :=
  ⟨"항해용 간행물", "제2조제12호", "“항해용 간행물”이란 안전한 항해를 위하여 선박에 비치할 목적으로 제작한 다음 각 목의 해양정보간행물을 말한다.\n가. 해도(海圖): 바다의 깊이, 항로 등 선박이 항해하는 데에 필요한 정보를 국제기준에 따라 기호나 문자 등으로 표시한 도면(전자해도를 포함한다)\n나. 항해서지: 주요 항만 등에 대한 조석 자료를 수록한 조석표(潮汐表), 항로표지의 번호ㆍ명칭ㆍ위치 등을 수록한 등대표(燈臺表), 연안과 주요 항만의 항해안전정보를 수록한 항로지 및 그 밖에 해양수산부령으로 정하는 서지\n다. 항행통보: 해양수산부장관이 항해용 간행물의 변경이 필요한 사항, 항해에 필요한 경고 사항, 그 밖에 선박의 교통안전과 관련된 사항을 항해자 등 관련 정보가 필요한 자에게 주기적으로 제공하기 위하여 제작하는 해양정보간행물\n라. 그 밖에 해양수산부령으로 정하는 해양정보간행물"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«해양조사ㆍ정보업» : LegalTerm .hydrography :=
  ⟨"해양조사ㆍ정보업", "제2조제13호", "“해양조사ㆍ정보업”이란 다음 각 목의 사업을 말한다.\n가. 해양관측 업무를 하는 해양관측업\n나. 수로측량 업무를 하는 수로측량업\n다. 해도제작 업무를 하는 해도제작업\n라. 해양정보를 수집ㆍ가공ㆍ관리ㆍ유통ㆍ판매 또는 제공하거나 이와 관련된 소프트웨어 또는 시스템을 개발하거나 구축하는 업무(가목부터 다목까지의 업무는 제외한다)를 하는 해양정보서비스업"⟩

/-- 제46조제1항. 설치 선언. -/
def «설치».«해양정보활용센터» : Institution .hydrography :=
  ⟨"해양정보활용센터", "제46조제1항", .optional, "해양수산부장관은 해양정보의 수집ㆍ가공ㆍ분석ㆍ예측 업무를 효율적으로 수행하고, 정보이용자에게 해양정보를 원활하게 제공하기 위하여 대통령령으로 정하는 해양수산부 소속 기관에 해양정보활용센터를 설치ㆍ운영할 수 있다."⟩

/-- 제54조제1항. 설치 선언. -/
def «설치».«한국해양조사협회» : Institution .hydrography :=
  ⟨"한국해양조사협회", "제54조제1항", .optional, "해양조사에 관한 기술ㆍ제도의 연구ㆍ개발 및 교육훈련, 해양에 관한 자료의 수집ㆍ제공을 위하여 한국해양조사협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 해양조사기본계획 및 시행계획. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제54조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조. 해양조사의 날 중 ‘매년’의 주기. -/
abbrev annual6 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 해양조사기본계획 및 시행계획 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제11조. 해양조사의 공고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제3항. 해양관측의 실시 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 국가해양관측망의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제2항. 기본수로측량의 실시 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제1항. 일반수로측량의 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제2항. 해양지명의 제정 및 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제3항. 해양지명의 제정 및 변경 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조제2항. 해양조사기술자 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제4항. 해양조사기술자의 신고 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조제1항. 해양조사기술자의 업무정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 해양조사기술자의 업무정지 중 ‘1년 이내’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제5항. 교육훈련 중 ‘6개월 이내’. -/
abbrev bound29p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조제4항. 해양조사ㆍ정보업의 등록 등 중 ‘7일 이내’. -/
abbrev bound30p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제32조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조. 해양조사ㆍ정보업자의 휴업ㆍ폐업 등 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조. 해양조사ㆍ정보업자의 휴업ㆍ폐업 등 신고 중 ‘30일 이내’. -/
abbrev bound34 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조제1항. 해양조사ㆍ정보업자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 해양조사ㆍ정보업자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제3항. 해양조사ㆍ정보업자의 지위 승계 중 ‘30일 이내’. -/
abbrev bound35p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조제4항. 해양조사ㆍ정보업자의 지위 승계 중 ‘10일 이내’. -/
abbrev bound35p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제36조제1항. 해양조사ㆍ정보업자의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제36조제1항. 해양조사ㆍ정보업자의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제1항제3호. 해양조사ㆍ정보업자의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound36p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제1항제3호. 해양조사ㆍ정보업자의 등록취소 등 중 ‘1년 이상’. -/
abbrev bound36p1i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제36조제1항제6호. 해양조사ㆍ정보업자의 등록취소 등 중 ‘2개월 이내’. -/
abbrev bound36p1i6 (months : Nat) : Prop :=
  months ≤ 2

/-- 제37조제2항. 해양조사ㆍ정보업자의 행정처분 효과의 승계 등 중 ‘6개월 이내’. -/
abbrev bound37p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조제4항. 등록취소 등의 처분 후 해양조사ㆍ정보업자의 업무 수행 등 중 ‘30일 이내’. -/
abbrev bound38p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제44조제1항. 관계 기관의 해양정보 활용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조제1항. 항해용 간행물의 변경사항 통보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제50조제2항. 해양정보간행물 판매대행업자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조제1항. 판매대행업자의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제1항. 판매대행업자의 신고 중 ‘30일 이내’. -/
abbrev bound51p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제51조제2항. 판매대행업자의 신고 중 ‘10일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제52조제1항. 판매대행업자의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조제1항. 판매대행업자의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제1항제2호. 판매대행업자의 지정취소 등 중 ‘2개월 이내’. -/
abbrev bound52p1i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제52조제1항제4호. 판매대행업자의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound52p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제1항제4호. 판매대행업자의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound52p1i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제54조제5항. 한국해양조사협회 중 각 호의 결합(모두). -/
abbrev allItems54p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제55조제1항. 보고 및 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제1항. 토지 등에 출입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제58조제2항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조. 벌칙 중 ‘3년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조. 벌칙 중 ‘2년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 2

/-- 제63조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제64조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제64조. 벌칙 중 ‘1년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제66조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Hydrography
