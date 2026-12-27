import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선박안전법 -/

namespace KoreanLaw.ShipSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선박» : LegalTerm .shipSafety :=
  ⟨"선박", "제2조제1호", "\"선박\"이라 함은 수상(水上) 또는 수중(水中)에서 항해용으로 사용하거나 사용될 수 있는 것(선외기를 장착한 것을 포함한다)과 이동식 시추선ㆍ수상호텔 등 해양수산부령으로 정하는 부유식 해상구조물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선박시설» : LegalTerm .shipSafety :=
  ⟨"선박시설", "제2조제2호", "\"선박시설\"이라 함은 선체ㆍ기관ㆍ돛대ㆍ배수설비 등 선박에 설치되어 있거나 설치될 각종 설비로서 해양수산부령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«선박용물건» : LegalTerm .shipSafety :=
  ⟨"선박용물건", "제2조제3호", "\"선박용물건\"이라 함은 선박시설에 설치ㆍ비치되는 물건으로서 해양수산부장관이 정하여 고시하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기관» : LegalTerm .shipSafety :=
  ⟨"기관", "제2조제4호", "\"기관\"이라 함은 원동기ㆍ동력전달장치ㆍ보일러ㆍ압력용기ㆍ보조기관 등의 설비 및 이들의 제어장치로 구성되는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«선외기» : LegalTerm .shipSafety :=
  ⟨"선외기", "제2조제5호", "\"선외기(船外機)\"라 함은 선박의 선체 외부에 붙일 수 있는 추진기관으로서 선박의 선체로부터 간단한 조작에 의하여 쉽게 떼어낼 수 있는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«감항성» : LegalTerm .shipSafety :=
  ⟨"감항성", "제2조제6호", "\"감항성\"이라 함은 선박이 자체의 안정성을 확보하기 위하여 갖추어야 하는 능력으로서 일정한 기상이나 항해조건에서 안전하게 항해할 수 있는 성능을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«만재흘수선» : LegalTerm .shipSafety :=
  ⟨"만재흘수선", "제2조제7호", "\"만재흘수선(滿載吃水線)\"이라 함은 선박이 안전하게 항해할 수 있는 적재한도(積載限度)의 흘수선으로서 여객이나 화물을 승선하거나 싣고 안전하게 항해할 수 있는 최대한도를 나타내는 선을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«복원성» : LegalTerm .shipSafety :=
  ⟨"복원성", "제2조제8호", "\"복원성\"이라 함은 수면에 평형상태로 떠 있는 선박이 파도ㆍ바람 등 외력에 의하여 기울어졌을 때 원래의 평형상태로 되돌아오려는 성질을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«여객» : LegalTerm .shipSafety :=
  ⟨"여객", "제2조제9호", "\"여객\"이라 함은 선박에 승선하는 자로서 다음 각 목에 해당하는 자를 제외한 자를 말한다.\n가. 선원\n나. 1세 미만의 유아\n다. 세관공무원 등 일시적으로 승선한 자로서 해양수산부령으로 정하는 자"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«여객선» : LegalTerm .shipSafety :=
  ⟨"여객선", "제2조제10호", "\"여객선\"이라 함은 13인 이상의 여객을 운송할 수 있는 선박을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«소형선박» : LegalTerm .shipSafety :=
  ⟨"소형선박", "제2조제11호", "\"소형선박\"이라 함은 제27조제1항제2호의 규정에 따른 측정방법으로 측정된 선박길이가 12미터 미만인 선박을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«부선» : LegalTerm .shipSafety :=
  ⟨"부선", "제2조제12호", "\"부선(艀船)\"이란 원동기ㆍ동력전달장치 등 추진기관이나 돛대가 설치되지 아니한 선박으로서 다른 선박에 의하여 끌리거나 밀려서 항해하는 선박을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«예인선» : LegalTerm .shipSafety :=
  ⟨"예인선", "제2조제13호", "\"예인선(曳引船)\"이라 함은 다른 선박을 끌거나 밀어서 이동시키는 선박을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«컨테이너» : LegalTerm .shipSafety :=
  ⟨"컨테이너", "제2조제14호", "\"컨테이너\"라 함은 선박에 의한 화물의 운송에 반복적으로 사용되고, 기계를 사용한 하역 및 겹침방식의 적재(積載)가 가능하며, 선박 또는 다른 컨테이너에 고정시키는 장구가 붙어있는 것으로서 밑 부분이 직사각형인 기구를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«산적화물선» : LegalTerm .shipSafety :=
  ⟨"산적화물선", "제2조제15호", "\"산적화물선(散積貨物船)\"이라 함은 곡물ㆍ광물 등 건화물(乾貨物)을 산적하여 운송하는 선박을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«하역장치» : LegalTerm .shipSafety :=
  ⟨"하역장치", "제2조제16호", "\"하역장치\"라 함은 화물(해당 선박에서 사용되는 연료ㆍ식량ㆍ기관ㆍ선박용품 및 작업용 자재를 포함한다)을 올리거나 내리는데 사용되는 기계적인 장치로서 선체의 구조 등에 항구적으로 붙어있는 것을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«하역장구» : LegalTerm .shipSafety :=
  ⟨"하역장구", "제2조제17호", "\"하역장구\"라 함은 하역장치의 부속품이나 하역장치에 붙여서 사용하는 물품을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«국적취득조건부 선체용선» : LegalTerm .shipSafety :=
  ⟨"국적취득조건부 선체용선", "제2조제18호", "\"국적취득조건부 선체용선(船體傭船)\"이란 선체용선 기간 만료 및 총 선체용선료 완불 후 대한민국 국적을 취득하는 매선(買船) 조건부 선체용선을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제3항. 무선설비 미비 선박의 항해 금지와 임시항해검사증서에 의한 1회 항해·시운전 예외. -/
abbrev navigation (equipped temporaryCertificate singleVoyage trialRun navigated : Prop) : Prop :=
  ¬equipped ∧ ¬(temporaryCertificate ∧ singleVoyage) ∧ ¬trialRun → ¬navigated

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제10호. ‘여객선’의 정의 중 ‘13인 이상’. -/
abbrev bound2i10 (people : Nat) : Prop :=
  people ≥ 13

/-- 제10조제1항. 임시검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조제5항. 검사의 준비 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조제5항. 검사의 준비 등 중 ‘6개월 이내’. -/
abbrev bound14p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제5항제5호. 검사의 준비 등 중 ‘1년 이상’. -/
abbrev bound14p5i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제1항. 선박검사증서 및 국제협약검사증서의 유효기간 등 중 ‘5년 이내’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조제2항. 선박검사증서 및 국제협약검사증서의 유효기간 등 중 ‘5개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 5

/-- 제18조의2제1항. 형식승인을 받은 자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의2제2항. 형식승인을 받은 자의 지위 승계 중 ‘1개월 이내’. -/
abbrev bound18s2p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제19조제1항. 형식승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 형식승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항제4호. 형식승인의 취소 등 중 ‘2년 이상’. -/
abbrev bound19p1i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제19조제3항. 형식승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제19조제3항. 형식승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound19p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제1항. 지정사업장의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제21조제1항. 지정사업장의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제1항제4호. 지정사업장의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound21p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제23조제9항. 컨테이너의 형식승인 및 검정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2제1항. 컨테이너형식승인을 받은 자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2제2항. 컨테이너형식승인을 받은 자의 지위 승계 중 ‘1개월 이내’. -/
abbrev bound23s2p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제23조의3제1항. 컨테이너형식승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조의3제1항. 컨테이너형식승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound23s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의3제1항제4호. 컨테이너형식승인의 취소 등 중 ‘2년 이상’. -/
abbrev bound23s3p1i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제23조의3제2항. 컨테이너형식승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조의3제2항. 컨테이너형식승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound23s3p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제2항. 컨테이너의 안전점검 중 ‘10년마다’. -/
abbrev cycle24p2 (years : Nat) : Prop :=
  years = 10

/-- 제24조의4제1항. 등록취소 및 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조의4제1항. 등록취소 및 정지 등 중 ‘6개월 이내’. -/
abbrev bound24s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조의4제1항제5호. 등록취소 및 정지 등 중 ‘2년 이상’. -/
abbrev bound24s4p1i5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제27조제1항. 만재흘수선의 표시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 복원성의 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 무선설비 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조의2제4항. 위험물 안전운송 교육 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조의2제4항. 위험물 안전운송 교육 등 중 ‘6개월 이내’. -/
abbrev bound41s2p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제60조제3항. 검사등업무의 대행 중 ‘5년 이내’. -/
abbrev bound60p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제68조제5항. 항만국통제 중 ‘90일 이내’. -/
abbrev bound68p5 (days : Nat) : Prop :=
  days ≤ 90

/-- 제68조제6항. 항만국통제 중 ‘60일 이내’. -/
abbrev bound68p6 (days : Nat) : Prop :=
  days ≤ 60

/-- 제68조제6항. 항만국통제 중 ‘30일 이내’. -/
abbrev bound68p6n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제72조제1항. 재검사 등 중 ‘90일 이내’. -/
abbrev bound72p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제72조제2항. 재검사 등 중 ‘60일 이내’. -/
abbrev bound72p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제72조제2항. 재검사 등 중 ‘30일 이내’. -/
abbrev bound72p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제75조제1항. 보고ㆍ자료제출명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item1s2 item1s3 item1s4 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3

/-- 제76조의2. 선박검사관의 취업제한 중 ‘5년 이내’. -/
abbrev bound76s2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제77조제3항. 선박검사원 중 ‘1년 이내’. -/
abbrev bound77p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제77조의2제3항. 위험물검사원 중 ‘1년 이내’. -/
abbrev bound77s2p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제78조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem78 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제80조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제83조. 벌칙 중 ‘3년 이하’. -/
abbrev bound83 (years : Nat) : Prop :=
  years ≤ 3

/-- 제83조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount83 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제84조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p1 (item1 item2 item3 item5 item6 item6s2 item6s3 item6s4 item8 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item8 ∨ item10 ∨ item11

/-- 제84조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound84p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제84조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount84p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제85조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem85 (item1 item1s3 item2 item3 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s3 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제85조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount85 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제86조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem86 (item1s2 item1s3 item1s4 item2 item3 : Prop) : Prop :=
  item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3

/-- 제86조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount86 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제86조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare86s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제89조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount89p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제89조제3항. 과태료 중 ‘1백만원 이하’(원 단위). -/
abbrev amount89p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ShipSafety
