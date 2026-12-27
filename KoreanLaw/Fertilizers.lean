import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 비료관리법 -/

namespace KoreanLaw.Fertilizers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«비료» : LegalTerm .fertilizers :=
  ⟨"비료", "제2조제1호", "“비료”란 식물에 영양을 주거나 식물의 재배를 돕기 위하여 흙에서 화학적 변화를 가져오게 하는 물질, 식물에 영양을 주는 물질, 그 밖에 농림축산식품부령으로 정하는 토양개량용 자재 등을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보통비료» : LegalTerm .fertilizers :=
  ⟨"보통비료", "제2조제2호", "“보통비료”란 부산물비료 외의 비료로서 제4조에 따라 공정규격이 설정된 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부산물비료» : LegalTerm .fertilizers :=
  ⟨"부산물비료", "제2조제3호", "“부산물비료”란 농업ㆍ임업ㆍ축산업ㆍ수산업ㆍ제조업 또는 판매업을 영위하는 과정에서 나온 부산물(副産物), 사람의 분뇨(糞尿), 음식물류 폐기물, 토양미생물 제제(製劑, 토양효소 제제를 포함한다), 토양활성제 등을 이용하여 제조한 비료로서 제4조에 따라 공정규격이 설정된 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공정규격» : LegalTerm .fertilizers :=
  ⟨"공정규격", "제2조제4호", "“공정규격”이란 농림축산식품부장관이 규격을 정하는 것이 필요하다고 인정하는 비료에 대하여 주성분의 최소량, 비료에 함유할 수 있는 유해성분의 최대량, 주성분의 효능 유지에 필요한 부가성분의 함유량과 유통기한 등 비료의 품질 유지를 위하여 농림축산식품부장관이 정하여 고시한 규격을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보증성분» : LegalTerm .fertilizers :=
  ⟨"보증성분", "제2조제5호", "“보증성분”(保證成分)이란 비료업자가 생산ㆍ수입 또는 판매하는 비료에 대하여 그 비료가 함유하고 있는 주성분의 최소량을 백분율로 표시한 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«비료업자» : LegalTerm .fertilizers :=
  ⟨"비료업자", "제2조제6호", "“비료업자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 비료생산업자: 비료를 생산(제조ㆍ배합ㆍ가공 또는 채취를 말한다. 이하 같다)하여 판매하거나 무상으로 유통 또는 공급하는 것을 업(業)으로 하는 자로서 제11조에 따라 등록한 자\n나. 비료수입업자: 비료를 수입하여 판매하거나 무상으로 유통 또는 공급하는 것을 업으로 하는 자로서 제12조에 따라 신고한 자\n다. 비료판매업자: 비료의 판매를 업으로 하는 자"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제27조 또는 제28조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

/-- 제29조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제4조의2제1항에 따라 지정을 받은 시험연구기관에서 근무하는 자 중 공무원이 아닌 자. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제4항. 시험연구기관의 지정 중 ‘4년마다’. -/
abbrev cycle4s2p4 (years : Nat) : Prop :=
  years = 4

/-- 제4조의3제1항. 시험연구기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제4조의3제1항. 시험연구기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound4s3p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제4조의3제1항제4호. 시험연구기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound4s3p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조제4항. 비료생산업의 등록 중 ‘30일 이내’. -/
abbrev bound11p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제5항. 비료생산업의 등록 중 ‘6개월 이상’. -/
abbrev bound11p5 (months : Nat) : Prop :=
  months ≥ 6

/-- 제11조제6항. 비료생산업의 등록 중 ‘7일 이내’. -/
abbrev bound11p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제12조제2항. 비료수입업의 신고 중 ‘30일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제3항. 비료수입업의 신고 중 ‘6개월 이상’. -/
abbrev bound12p3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제12조제4항. 비료수입업의 신고 중 ‘7일 이내’. -/
abbrev bound12p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조제1항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 영업의 승계 중 ‘30일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 보증 표시 및 판매 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제19조. 판매중지ㆍ회수ㆍ폐기 등의 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5

/-- 제19조의2제5항. 비료의 관리 및 신고 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의2제6항. 비료의 관리 및 신고 의무 중 ‘7일 이내’. -/
abbrev bound19s2p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제20조제1항. 등록취소와 영업의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제20조제1항. 등록취소와 영업의 정지 등 중 ‘6개월 이내’. -/
abbrev bound20p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제2항. 등록취소와 영업의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제20조제2항. 등록취소와 영업의 정지 등 중 ‘6개월 이내’. -/
abbrev bound20p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제1항. 과징금부과처분 중 ‘2천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제23조제1항. 등록 또는 신고의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제27조. 벌칙 중 ‘3년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조. 벌칙 중 ‘2년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item2s2 item2s3 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4

/-- 제30조. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제31조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Fertilizers
