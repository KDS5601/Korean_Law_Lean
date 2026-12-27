import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 액화석유가스의 안전관리 및 사업법 -/

namespace KoreanLaw.LiquefiedGas

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«액화석유가스» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스", "제2조제1호", "“액화석유가스”란 프로판이나 부탄을 주성분으로 한 가스를 액화(液化)한 것[기화(氣化)된 것을 포함한다]을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«액화석유가스 수출입업» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 수출입업", "제2조제2호", "“액화석유가스 수출입업”이란 액화석유가스를 수출하거나 수입하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«액화석유가스 수출입업자» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 수출입업자", "제2조제3호", "“액화석유가스 수출입업자”란 제17조에 따라 등록(등록이 면제된 경우를 포함한다)을 하고 액화석유가스 수출입업을 하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«액화석유가스 충전사업» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 충전사업", "제2조제4호", "“액화석유가스 충전사업”이란 저장시설에 저장된 액화석유가스를 용기(容器)에 충전(배관을 통하여 다른 저장 탱크에 이송하는 것을 포함한다. 이하 같다)하거나 자동차에 고정된 탱크에 충전하여 공급하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«액화석유가스 충전사업자» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 충전사업자", "제2조제5호", "“액화석유가스 충전사업자”란 제5조에 따라 액화석유가스 충전사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«액화석유가스 집단공급사업» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 집단공급사업", "제2조제6호", "“액화석유가스 집단공급사업”이란 액화석유가스를 일반의 수요에 따라 배관을 통하여 연료로 공급하는 사업을 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«액화석유가스 배관망공급사업» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 배관망공급사업", "제2조제6호의2", "“액화석유가스 배관망공급사업”이란 액화석유가스 집단공급사업 중 저장탱크로부터 도로 등에 지중(地中) 매설된 배관을 통하여 일반 수요자에게 액화석유가스를 공급하는 사업으로 대통령령으로 정하는 사업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«액화석유가스 집단공급사업자» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 집단공급사업자", "제2조제7호", "“액화석유가스 집단공급사업자”란 제5조에 따라 액화석유가스 집단공급사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«액화석유가스 배관망공급사업자» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 배관망공급사업자", "제2조제7호의2", "“액화석유가스 배관망공급사업자”란 액화석유가스 집단공급사업자 중 제5조에 따라 액화석유가스 배관망공급사업으로 허가를 받은 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«액화석유가스 판매사업» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 판매사업", "제2조제8호", "“액화석유가스 판매사업”이란 용기에 충전된 액화석유가스를 판매하거나 자동차에 고정된 탱크(탱크의 규모 등이 산업통상부령으로 정하는 기준에 맞는 것만을 말한다)에 충전된 액화석유가스를 산업통상부령으로 정하는 규모 이하의 저장 설비에 공급하는 사업을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«액화석유가스 판매사업자» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 판매사업자", "제2조제9호", "“액화석유가스 판매사업자”란 제5조에 따라 액화석유가스 판매사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«액화석유가스 위탁운송사업» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 위탁운송사업", "제2조제10호", "“액화석유가스 위탁운송사업”이란 산업통상부령으로 정하는 액화석유가스 충전사업자나 액화석유가스 판매사업자로부터 액화석유가스의 운송을 위탁받아 산업통상부령으로 정하는 자동차에 고정된 탱크를 이용하여 소형저장탱크에 운송하여 공급하는 사업을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«액화석유가스 위탁운송사업자» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 위탁운송사업자", "제2조제11호", "“액화석유가스 위탁운송사업자”란 제9조에 따라 액화석유가스 위탁운송사업의 등록을 한 자를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«가스용품 제조사업» : LegalTerm .liquefiedGas :=
  ⟨"가스용품 제조사업", "제2조제12호", "“가스용품 제조사업”이란 액화석유가스 또는 「도시가스사업법」에 따른 연료용 가스를 사용하기 위한 기기(機器)를 제조하는 사업을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«가스용품 제조사업자» : LegalTerm .liquefiedGas :=
  ⟨"가스용품 제조사업자", "제2조제13호", "“가스용품 제조사업자”란 제5조에 따라 가스용품 제조사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«액화석유가스 저장소» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 저장소", "제2조제14호", "“액화석유가스 저장소”란 산업통상부령으로 정하는 일정량 이상의 액화석유가스를 용기 또는 저장 탱크에 저장하는 일정한 장소를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«액화석유가스 저장자» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 저장자", "제2조제15호", "“액화석유가스 저장자”란 제8조에 따라 액화석유가스 저장소의 설치 허가를 받은 자를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«액화석유가스 사업자등» : LegalTerm .liquefiedGas :=
  ⟨"액화석유가스 사업자등", "제2조제16호", "“액화석유가스 사업자등”이란 액화석유가스 충전사업자, 액화석유가스 집단공급사업자, 액화석유가스 판매사업자, 액화석유가스 위탁운송사업자, 가스용품 제조사업자 및 액화석유가스 저장자를 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«정밀안전진단» : LegalTerm .liquefiedGas :=
  ⟨"정밀안전진단", "제2조제17호", "“정밀안전진단”이란 가스안전관리 전문기관이 가스사고를 방지하기 위하여 가스공급시설에 대하여 장비와 기술을 이용하여 잠재된 위험요소와 원인을 찾아내는 것을 말한다."⟩

/-- 제50조제1항. 설치 선언. -/
def «설치».«사업자단체» : Institution .liquefiedGas :=
  ⟨"사업자단체", "제50조제1항", .optional, "액화석유가스 사업자등은 대통령령으로 정하는 바에 따라 산업통상부장관의 인가를 받아 제5조ㆍ제8조 및 제9조에 따른 사업별로 사업자단체(이하 “사업자단체”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조의2. 액화석유가스 이용ㆍ보급 시책. 2년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 2 ∧ drawnUp ∧ implemented

/-- 제63조. 이 조항이 열거한 대상자를 형법 제129조부터 제132조까지 적용할 때의 공무원 의제에 한정한다. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 액화석유가스 수급상황에 대한 예측 중 ‘매년’의 주기. -/
abbrev annual3 (years : Nat) : Prop :=
  years = 1

/-- 제3조의2. 액화석유가스 이용ㆍ보급 시책 중 ‘2년마다’. -/
abbrev cycle3s2 (years : Nat) : Prop :=
  years = 2

/-- 제5조제8항. 사업의 허가 등 중 ‘7일 이내’. -/
abbrev bound5p8 (days : Nat) : Prop :=
  days ≤ 7

/-- 제6조제1항. 허가의 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제5항. 저장소의 설치 허가 중 ‘7일 이내’. -/
abbrev bound8p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제10조제5항. 외국가스용품의 제조등록 중 ‘3일 이내’. -/
abbrev bound10p5 (days : Nat) : Prop :=
  days ≤ 3

/-- 제11조제1항. 사업 개시 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 사업자등의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 사업자등의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제3항. 사업자등의 지위 승계 중 ‘30일 이내’. -/
abbrev bound12p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제1항. 허가ㆍ등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항제2호. 허가ㆍ등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound13p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제1항제2호. 허가ㆍ등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound13p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제2항. 허가ㆍ등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 과징금 중 ‘4천만원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 40000000

/-- 제15조. 외국가스용품 제조자의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조. 외국가스용품 제조자의 등록 취소 등 중 ‘6개월 이내’. -/
abbrev bound15 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항제3호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound21p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조제1항제4호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound21p1i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제21조제2항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제1항. 과징금 중 ‘20억원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 2000000000

/-- 제33조제3항. 시설의 개선과 안전 유지 중 ‘2일 이내’. -/
abbrev bound33p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제34조제2항. 안전관리자 중 ‘30일 이내’. -/
abbrev bound34p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조제2항. 안전관리자 중 ‘30일 이내’. -/
abbrev bound34p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조제3항. 안전관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의2제4항. 시설공사계획의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제1항. 상세기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제49조의5제1항. 굴착공사의 협의ㆍ순회점검 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation49s5p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제56조제1항. 사고의 통보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제57조제3항. 보험가입 중 ‘3개월 이내’. -/
abbrev bound57p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제57조제3항. 보험가입 중 ‘3년마다’. -/
abbrev cycle57p3 (years : Nat) : Prop :=
  years = 3

/-- 제60조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제60조제2항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제65조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제65조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound65p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제65조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제65조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound65p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제65조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount65p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제65조제4항. 벌칙 중 ‘7년 이하’. -/
abbrev bound65p4 (years : Nat) : Prop :=
  years ≤ 7

/-- 제65조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount65p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제65조제5항. 벌칙 중 ‘2년 이하’. -/
abbrev bound65p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제65조제5항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount65p5 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제65조제6항. 벌칙 중 ‘10년 이하’. -/
abbrev bound65p6 (years : Nat) : Prop :=
  years ≤ 10

/-- 제65조제6항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound65p6n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제65조제6항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount65p6 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제65조제7항. 벌칙 중 ‘1년 이하’. -/
abbrev bound65p7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제7항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p7 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조제9항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount65p9 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound66p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제66조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제66조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound66p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제66조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제66조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound66p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제66조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount66p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제68조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제68조. 벌칙 중 ‘1년 이하’. -/
abbrev bound68 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount68 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제69조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem69 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제69조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound69 (months : Nat) : Prop :=
  months ≤ 6

/-- 제69조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount69 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제69조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount69s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제70조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount70 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제71조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제71조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount71 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제72조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare72 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제73조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount73p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제73조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제73조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount73p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제73조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p3 (item1 item2 item3 item4 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제73조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount73p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제73조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item10s2 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제73조제4항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount73p4 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제73조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount73p5 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.LiquefiedGas
