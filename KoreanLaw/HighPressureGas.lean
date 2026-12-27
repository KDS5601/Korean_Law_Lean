import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고압가스 안전관리법 -/

namespace KoreanLaw.HighPressureGas

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«저장소» : LegalTerm .highPressureGas :=
  ⟨"저장소", "제3조제1호", "“저장소”란 산업통상부령으로 정하는 일정량 이상의 고압가스를 용기나 저장탱크로 저장하는 일정한 장소를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«용기» : LegalTerm .highPressureGas :=
  ⟨"용기", "제3조제2호", "“용기(容器)”란 고압가스를 충전(充塡)하기 위한 것(부속품을 포함한다)으로서 이동할 수 있는 것을 말한다."⟩

/-- 제3조제2호의2. 정의 선언. -/
def «정의».«차량에 고정된 탱크» : LegalTerm .highPressureGas :=
  ⟨"차량에 고정된 탱크", "제3조제2호의2", "“차량에 고정된 탱크”란 고압가스의 수송ㆍ운반을 위하여 차량에 고정 설치된 탱크를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«저장탱크» : LegalTerm .highPressureGas :=
  ⟨"저장탱크", "제3조제3호", "“저장탱크”란 고압가스를 저장하기 위한 것으로서 일정한 위치에 고정(固定) 설치된 것을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«냉동기» : LegalTerm .highPressureGas :=
  ⟨"냉동기", "제3조제4호", "“냉동기”란 고압가스를 사용하여 냉동을 하기 위한 기기(機器)로서 산업통상부령으로 정하는 냉동능력 이상인 것을 말한다."⟩

/-- 제3조제4호의2. 정의 선언. -/
def «정의».«안전설비» : LegalTerm .highPressureGas :=
  ⟨"안전설비", "제3조제4호의2", "“안전설비”란 고압가스의 제조ㆍ저장ㆍ판매ㆍ운반 또는 사용시설에서 설치ㆍ사용하는 가스검지기 등의 안전기기와 밸브 등의 부품으로서 산업통상부령으로 정하는 것(제5호에 따른 특정설비는 제외한다)을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«특정설비» : LegalTerm .highPressureGas :=
  ⟨"특정설비", "제3조제5호", "“특정설비”란 저장탱크와 산업통상부령으로 정하는 고압가스 관련 설비를 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«정밀안전검진» : LegalTerm .highPressureGas :=
  ⟨"정밀안전검진", "제3조제6호", "“정밀안전검진”이란 대형(大型) 가스사고를 방지하기 위하여 오래되어 낡은 고압가스 제조시설의 가동을 중지한 상태에서 가스안전관리 전문기관이 정기적으로 첨단장비와 기술을 이용하여 잠재된 위험요소와 원인을 찾아내고 그 제거방법을 제시하는 것을 말한다."⟩

/-- 제26조의2제1항. 설치 선언. -/
def «설치».«가스사고조사위원회» : Institution .highPressureGas :=
  ⟨"가스사고조사위원회", "제26조의2제1항", .optional, "산업통상부장관은 중대한 가스사고의 조사를 위하여 필요하다고 인정되는 때에는 가스사고조사위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«한국가스안전공사» : Institution .highPressureGas :=
  ⟨"한국가스안전공사", "제28조제1항", .required, "고압가스로 인한 위해를 방지하고 가스안전기술의 개발 및 가스안전관리사업을 효율적이고 체계적으로 추진하기 위하여 한국가스안전공사(이하 “공사”라 한다)를 설립한다."⟩

/-- 제28조제6항. 설치 선언. -/
def «설치».«가스안전기술심의위원회» : Institution .highPressureGas :=
  ⟨"가스안전기술심의위원회", "제28조제6항", .required, "가스안전기술에 관한 사항을 심의하기 위하여 공사에 가스안전기술심의위원회를 둔다."⟩

/-- 제33조의2제1항. 설치 선언. -/
def «설치».«가스기술기준위원회» : Institution .highPressureGas :=
  ⟨"가스기술기준위원회", "제33조의2제1항", .required, "제22조의2제1항에 따른 상세기준의 제정ㆍ개정과 운영 등을 위하여 가스기술기준위원회를 둔다."⟩

/-- 제33조의2제6항. 설치 선언. -/
def «설치».«분과위원회» : Institution .highPressureGas :=
  ⟨"분과위원회", "제33조의2제6항", .optional, "가스기술기준위원회의 업무를 효율적으로 수행하기 위하여 필요한 경우에는 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조의2제1항. 가스안전관리에 관한 기본계획의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제23조의4제1항. 굴착공사의 협의. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제28조제4항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제28조의2. 공사 이외의 자가 한국가스안전공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제37조의2제2항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제36조에 따라 위탁한 업무에 종사하는 공사 또는 검사기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 가스안전관리에 관한 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제2항. 가스안전관리에 관한 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제3조의2제4항. 가스안전관리에 관한 기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조의3제1항. 고압가스등의 안전 기술 및 기준에 관한 연구ㆍ개발사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제4조제3항. 고압가스의 제조허가 등 중 ‘2일 이내’. -/
abbrev bound4p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제4조제7항. 고압가스의 제조허가 등 중 ‘7일 이내’. -/
abbrev bound4p7 (days : Nat) : Prop :=
  days ≤ 7

/-- 제5조제3항. 용기ㆍ냉동기 및 특정설비의 제조등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제1항. 허가ㆍ등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제1항제2호. 허가ㆍ등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound9p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제1항제2호. 허가ㆍ등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound9p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제1항제5호. 허가ㆍ등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound9p1i5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제1항제5호. 허가ㆍ등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound9p1i5n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의2제1항. 과징금 중 ‘4천만원 이하’(원 단위). -/
abbrev amount9s2p1 (won : Nat) : Prop :=
  won ≤ 40000000

/-- 제9조의3. 외국용기등 제조자의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조의3. 외국용기등 제조자의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound9s3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조의2제4항. 안전성 평가 등 중 ‘7일 이내’. -/
abbrev bound13s2p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제15조제2항. 안전관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 안전관리자 중 ‘30일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제4항. 안전관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제4항. 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 용기등의 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제3항. 용기등의 품질보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 사용신고 등 중 ‘7일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조. 수입신고 중 ‘30일 이내’. -/
abbrev bound21 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조의2제1항. 상세기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제23조의4제1항. 굴착공사의 협의 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23s4p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조제3항. 보험 가입 중 ‘3개월 이내’. -/
abbrev bound25p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제3항. 보험 가입 중 ‘3년마다’. -/
abbrev cycle25p3 (years : Nat) : Prop :=
  years = 3

/-- 제26조제1항. 사고의 통보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제1항. 임원 중 ‘9명 이내’. -/
abbrev bound30p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제31조. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의2제3항. 가스기술기준위원회 중 ‘20인 이내’. -/
abbrev bound33s2p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제34조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제2항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제34조의2제1항. 안전관리부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의2제2항. 안전관리부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의2제1항. 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조의2제1항. 지정의 취소 중 ‘6개월 이내’. -/
abbrev bound35s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조의3. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound38p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제38조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound38p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제38조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound38p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제38조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound38p3n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제38조제3항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount38p3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제39조. 벌칙 중 ‘2년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item12

/-- 제40조. 벌칙 중 ‘1년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제42조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제42조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제43조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item2s2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제43조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제43조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p4 (item1 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제43조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount43p4 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.HighPressureGas
