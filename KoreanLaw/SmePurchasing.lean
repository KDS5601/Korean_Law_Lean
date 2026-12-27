import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중소기업제품 구매촉진 및 판로지원에 관한 법률 -/

namespace KoreanLaw.SmePurchasing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중소기업자» : LegalTerm .smePurchasing :=
  ⟨"중소기업자", "제2조제1호", "“중소기업자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「중소기업기본법」 제2조에 따른 중소기업자\n나. 「중소기업협동조합법」 제3조에 따른 중소기업협동조합(이하 “조합”이라 한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .smePurchasing :=
  ⟨"공공기관", "제2조제2호", "“공공기관”이란 다음 각 목의 어느 하나에 해당하는 기관 또는 법인을 말한다.\n가. 국가기관(「국가재정법」 제6조의 독립기관 및 중앙관서를 말한다)\n나. 지방자치단체(「지방자치법」 제2조에 따른 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도ㆍ시ㆍ군ㆍ구를 말한다)\n다. 특별법에 따라 설립된 법인 중 대통령령으로 정하는 자\n라. 「공공기관의 운영에 관한 법률」 제5조에 따른 공공기관 중 대통령령으로 정하는 자\n마. 「지방공기업법」에 따른 지방공사 및 지방공단\n바. 「지방의료원의 설립 및 운영에 관한 법률」에 따른 지방의료원\n사. 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도 교육청\n아. 「유아교육법」, 「초ㆍ중등교육법」, 「고등교육법」 및 「장애인 등에 대한 특수교육법」에 따라 설치된 각급 국립ㆍ공립 교육기관"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«물류현대화» : LegalTerm .smePurchasing :=
  ⟨"물류현대화", "제2조제3호", "“물류현대화”란 중소기업자가 생산하는 제품의 원활한 유통을 도모하고 물류비용을 절감하기 위하여 유통시설을 설치하거나 개선하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소모성 자재» : LegalTerm .smePurchasing :=
  ⟨"소모성 자재", "제2조제4호", "“소모성 자재”란 생산에 직접 소요되는 원자재를 제외한 사무용품, 다른 제품이나 서비스를 생산하기 위하여 기업 등에 의하여 구매되는 산업용재 등 모든 간접 자재를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«대규모 자재구매대행업» : LegalTerm .smePurchasing :=
  ⟨"대규모 자재구매대행업", "제2조제5호", "“대규모 자재구매대행업”이란 「대ㆍ중소기업 상생협력 촉진에 관한 법률」 제2조제2호에 따른 대기업(이하 “대기업”이라 한다) 또는 대기업 계열사(「독점규제 및 공정거래에 관한 법률」 제2조제12호에 따른 계열회사를 말한다)가 기업 등의 소모성 자재의 구입 및 관리를 대행하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«중소 소모성 자재 납품업» : LegalTerm .smePurchasing :=
  ⟨"중소 소모성 자재 납품업", "제2조제6호", "“중소 소모성 자재 납품업”이란 한국표준산업분류에 따른 도매 및 소매업을 하는 중소기업자가 기업 등에서 필요로 하는 소모성 자재를 국내 제조업자 등으로부터 공급받아 기업 등에 납품하는 사업을 말한다."⟩

/-- 제13조의2제1항. 설치 선언. -/
def «설치».«기술개발제품 우선구매 지원센터» : Institution .smePurchasing :=
  ⟨"기술개발제품 우선구매 지원센터", "제13조의2제1항", .optional, "중소벤처기업부장관은 공공기관의 중소기업 기술개발제품 구매를 촉진하기 위하여 다음 각 호의 업무를 수행하는 기술개발제품 우선구매 지원센터를 설치ㆍ운영할 수 있다.\n1. 제13조제2항에 따른 우선구매 등 필요한 조치의 요구에 필요한 지원\n2. 제14조제2항에 따른 우선구매 대상 기술개발제품의 홍보\n3. 중소기업 기술개발제품의 구매를 위한 자문 및 협의\n4. 그 밖에 중소기업 기술개발제품 우선구매 촉진에 필요한 업무"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조의2제2항. 중소기업제품전용판매장의 설치 등. 해당 협조요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제36조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제35조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제7항. 구매계획 및 구매실적의 작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제3항. 경쟁제품의 계약방법 중 ‘5인 이상’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제7조의2제2항. 소기업 및 소상공인에 대한 경쟁제품 조달계약에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제3항. 경쟁입찰 참여자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제3항. 경쟁입찰 참여자격 중 ‘1년 이내’. -/
abbrev bound8p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조제5항. 경쟁입찰 참여자격 중 ‘1년 이내’. -/
abbrev bound8p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조의2제1항. 중소기업자간 경쟁입찰 참여제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의2제3항. 중소기업자간 경쟁입찰 참여제한 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의3제1항. 중견기업의 중소기업자간 경쟁입찰 참여의 특례 중 각 호의 결합(모두). -/
abbrev allItems8s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제8조의3제1항제1호. 중견기업의 중소기업자간 경쟁입찰 참여의 특례 중 ‘3년 이상’. -/
abbrev bound8s3p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제9조제1항. 직접생산의 확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제5항. 직접생산의 확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제6항. 직접생산의 확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 직접생산 확인에 대한 이의신청 특례 중 ‘10일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제11조제2항. 직접생산 확인 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제5항제4호. 직접생산 확인 취소 등 중 ‘3개월 이내’. -/
abbrev bound11p5i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조의2제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의3제3항. 기술개발제품 시범구매제도 활성화 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조의5제3항. 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 성능인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 성능인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제4항. 성능인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 성능보험사업의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 성능보험사업의 실시 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조의2제2항. 공공조달 상생협력 지원제도 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의2제3항. 공공조달 상생협력 지원제도 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항. 공공구매지원관리자 지정 등 중 ‘15일 이내’. -/
abbrev bound21p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조. 하도급 중소기업의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 중소기업자의 품질보장 등 중 ‘1개월 이상’. -/
abbrev bound23p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제23조제2항. 중소기업자의 품질보장 등 중 ‘2년 이하’. -/
abbrev bound23p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제4항. 판로지원사업 중 ‘매년’의 주기. -/
abbrev annual26p4 (years : Nat) : Prop :=
  years = 1

/-- 제26조의2제2항. 중소기업제품전용판매장의 설치 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조제1항. 중소기업 국외 판로지원계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual27p1 (years : Nat) : Prop :=
  years = 1

/-- 제31조의4제1항. 실태조사 중 ‘2년마다’. -/
abbrev cycle31s4p1 (years : Nat) : Prop :=
  years = 2

/-- 제32조제1항. 보고와 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제34조제3항. 권한의 위임ㆍ위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount35p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SmePurchasing
