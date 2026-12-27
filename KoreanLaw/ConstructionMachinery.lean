import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건설기계관리법 -/

namespace KoreanLaw.ConstructionMachinery

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«건설기계» : LegalTerm .constructionMachinery :=
  ⟨"건설기계", "제2조제1항제1호", "“건설기계”란 건설공사에 사용할 수 있는 기계로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«폐기» : LegalTerm .constructionMachinery :=
  ⟨"폐기", "제2조제1항제2호", "“폐기”란 국토교통부령으로 정하는 건설기계 장치를 그 성능을 유지할 수 없도록 해체하거나 압축ㆍ파쇄ㆍ절단 또는 용해(鎔解)하는 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«건설기계사업» : LegalTerm .constructionMachinery :=
  ⟨"건설기계사업", "제2조제1항제3호", "“건설기계사업”이란 건설기계대여업, 건설기계정비업, 건설기계매매업 및 건설기계해체재활용업을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«건설기계대여업» : LegalTerm .constructionMachinery :=
  ⟨"건설기계대여업", "제2조제1항제4호", "“건설기계대여업”이란 건설기계의 대여를 업(業)으로 하는 것을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«건설기계정비업» : LegalTerm .constructionMachinery :=
  ⟨"건설기계정비업", "제2조제1항제5호", "“건설기계정비업”이란 건설기계를 분해ㆍ조립 또는 수리하고 그 부분품을 가공제작ㆍ교체하는 등 건설기계를 원활하게 사용하기 위한 모든 행위(경미한 정비행위 등 국토교통부령으로 정하는 것은 제외한다)를 업으로 하는 것을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«건설기계매매업» : LegalTerm .constructionMachinery :=
  ⟨"건설기계매매업", "제2조제1항제6호", "“건설기계매매업”이란 중고(中古) 건설기계의 매매 또는 그 매매의 알선과 그에 따른 등록사항에 관한 변경신고의 대행을 업으로 하는 것을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«건설기계해체재활용업» : LegalTerm .constructionMachinery :=
  ⟨"건설기계해체재활용업", "제2조제1항제7호", "“건설기계해체재활용업”이란 폐기 요청된 건설기계의 인수(引受), 재사용 가능한 부품의 회수, 폐기 및 그 등록말소 신청의 대행을 업으로 하는 것을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«중고 건설기계» : LegalTerm .constructionMachinery :=
  ⟨"중고 건설기계", "제2조제1항제8호", "“중고 건설기계”란 건설기계를 제작ㆍ조립 또는 수입한 자로부터 법률행위 또는 법률의 규정에 따라 건설기계를 취득한 때부터 사실상 그 성능을 유지할 수 없을 때까지의 건설기계를 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«건설기계형식» : LegalTerm .constructionMachinery :=
  ⟨"건설기계형식", "제2조제1항제9호", "“건설기계형식”이란 건설기계의 구조ㆍ규격 및 성능 등에 관하여 일정하게 정한 것을 말한다."⟩

/-- 제3조의3제1항. 설치 선언. -/
def «설치».«건설기계수급조절위원회» : Institution .constructionMachinery :=
  ⟨"건설기계수급조절위원회", "제3조의3제1항", .required, "건설기계의 수급조절에 관한 사항을 심의하기 위하여 국토교통부에 건설기계수급조절위원회(이하 “수급조절위원회”라 한다)를 둔다."⟩

/-- 제14조의2제1항. 설치 선언. -/
def «설치».«평가위원회» : Institution .constructionMachinery :=
  ⟨"평가위원회", "제14조의2제1항", .optional, "국토교통부장관은 검사대행자를 평가하기 위하여 평가위원회(이하 “평가위원회”라 한다)를 둘 수 있다."⟩

/-- 제20조의6제1항. 설치 선언. -/
def «설치».«건설기계제작결함심사평가위원회» : Institution .constructionMachinery :=
  ⟨"건설기계제작결함심사평가위원회", "제20조의6제1항", .optional, "제20조의2제1항에 따른 시정조치 및 같은 조 제3항에 따른 조사의 결과 등을 심의하기 위하여 국토교통부에 건설기계제작결함심사평가위원회(이하 이 조에서 “위원회”라 한다)를 둘 수 있다."⟩

/-- 제31조의2제1항. 설치 선언. -/
def «설치».«한국건설기계안전원» : Institution .constructionMachinery :=
  ⟨"한국건설기계안전원", "제31조의2제1항", .required, "건설기계의 안전에 관한 조사ㆍ연구ㆍ기술개발 및 건설기계에 대한 검사ㆍ안전관리 업무 등을 수행하기 위하여 한국건설기계안전원(이하 “건설기계안전원”이라 한다)을 설립한다."⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«건설기계임대료 등 체납신고센터» : Institution .constructionMachinery :=
  ⟨"건설기계임대료 등 체납신고센터", "제34조제1항", .optional, "제32조에 따라 건설기계사업자가 설립한 협회는 건설기계사업자가 건설기계 임차인 등으로부터 건설기계 대여에 따른 임대료 등을 받지 못하거나 지연되는 경우 이의 회수를 지원하기 위하여 건설기계임대료 등 체납신고센터(이하 이 조에서 “신고센터”라 한다)를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제6항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
검사대행자와 그 검사업무를 직접 담당하는 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제31조의2제2항. 건설기계안전원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제31조의10. 건설기계안전원 이외의 자가 한국건설기계안전원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 건설기계의 수급조절 중 ‘2년 이내’. -/
abbrev bound3s2p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제3조의3제2항. 건설기계수급조절위원회의 설치 등 중 ‘15인 이내’. -/
abbrev bound3s3p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제5조제3항. 등록사항의 변경신고 중 ‘3일 이내’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제5조제5항. 등록사항의 변경신고 중 ‘15일 이내’. -/
abbrev bound5p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제6조제1항. 등록의 말소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제6조제2항제1호. 등록의 말소 등 중 ‘30일 이내’. -/
abbrev bound6p2i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조제2항제2호. 등록의 말소 등 중 ‘2개월 이내’. -/
abbrev bound6p2i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제6조제4항. 등록의 말소 등 중 ‘9개월 이내’. -/
abbrev bound6p4 (months : Nat) : Prop :=
  months ≤ 9

/-- 제6조의2. 압류등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의2제4항. 등록번호표 제작자 지정 등 중 ‘7일 이내’. -/
abbrev bound8s2p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조의2제7항. 등록번호표 제작자 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의2제7항. 등록번호표 제작자 지정 등 중 ‘6개월 이내’. -/
abbrev bound8s2p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조. 등록번호표의 반납 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조. 등록번호표의 반납 중 ‘10일 이내’. -/
abbrev bound9 (days : Nat) : Prop :=
  days ≤ 10

/-- 제13조제8항. 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제4항. 검사대행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 item3s2 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5

/-- 제14조제4항. 검사대행 등 중 ‘6개월 이내’. -/
abbrev bound14p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제7항. 검사대행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의2제2항. 평가위원회의 구성 등 중 ‘7명 이내’. -/
abbrev bound14s2p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제18조제5항. 건설기계형식의 승인 등 중 ‘10일 이내’. -/
abbrev bound18p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제19조제1항. 건설기계의 확인검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의5제1항. 건설기계 또는 건설기계 장치 및 부품의 제작ㆍ조립ㆍ수입 또는 판매의 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의6제2항. 건설기계제작결함심사평가위원회의 구성ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의6제2항. 건설기계제작결함심사평가위원회의 구성ㆍ운영 등 중 ‘30명 이내’. -/
abbrev bound20s6p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제24조제2항. 건설기계사업자의 변경신고 등의 의무 중 ‘5일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제24조의2제2항. 건설기계사업의 양도ㆍ양수 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의2제4항. 건설기계사업의 양도ㆍ양수 등의 신고 중 ‘30일 이내’. -/
abbrev bound24s2p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조의2제5항. 건설기계사업의 양도ㆍ양수 등의 신고 중 ‘10일 이내’. -/
abbrev bound24s2p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제25조제2항. 건설기계매매업자의 매매용 건설기계의 운행금지 등의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의3제4항. 건설기계사업자의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조. 건설기계조종사면허의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조의2제1항. 건설기계조종사 및 고용주의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 건설기계조종사면허의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제28조. 건설기계조종사면허의 취소ㆍ정지 중 ‘1년 이내’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제2항. 건설기계사업자단체의 설립 중 ‘5분의 1 이상’. -/
abbrev ratio32p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제32조제2항. 건설기계사업자단체의 설립 중 ‘3분의 1 이상’. -/
abbrev ratio32p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제34조의2제3항. 건설기계의 강제처리 등 중 ‘7일 이상’. -/
abbrev bound34s2p3 (days : Nat) : Prop :=
  days ≥ 7

/-- 제35조제1항. 보고ㆍ검사ㆍ조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제35조제2항. 보고ㆍ검사ㆍ조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의2제1항. 건설기계사업자에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조의2제1항. 건설기계사업자에 대한 행정처분 중 ‘6개월 이내’. -/
abbrev bound35s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조의2제1항제2호. 건설기계사업자에 대한 행정처분 중 ‘6개월 이내’. -/
abbrev bound35s2p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조의3제1항. 과징금의 부과 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35s3p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제36조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item7 item8 item9 item9s2 item9s3 item9s4 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item9s4 ∨ item10

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제40조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제40조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item4 ∨ item5

/-- 제40조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound40p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 item4s2 item4s3 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item18 ∨ item19

/-- 제41조. 벌칙 중 ‘1년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item1s2 item1s3 item1s4 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제44조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item8

/-- 제44조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제44조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 item3 item4 item5 item7 item8 item9 item9s2 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item12

/-- 제44조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount44p3 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.ConstructionMachinery
