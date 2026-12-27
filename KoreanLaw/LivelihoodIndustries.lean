import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소상공인 생계형 적합업종 지정에 관한 특별법 -/

namespace KoreanLaw.LivelihoodIndustries

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소상공인» : LegalTerm .livelihoodIndustries :=
  ⟨"소상공인", "제2조제1호", "“소상공인”이란 「소상공인기본법」 제2조에 따른 소상공인을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소상공인단체» : LegalTerm .livelihoodIndustries :=
  ⟨"소상공인단체", "제2조제2호", "“소상공인단체”란 「대ㆍ중소기업 상생협력 촉진에 관한 법률」 제2조제7호에 따른 중소기업자단체 중 소상공인 회원사의 비율 또는 수가 대통령령으로 정하는 기준에 맞는 단체를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«생계형 적합업종» : LegalTerm .livelihoodIndustries :=
  ⟨"생계형 적합업종", "제2조제3호", "“생계형 적합업종”이란 진입장벽이 낮아 다수의 소상공인이 영세한 사업형태로 그 업을 영위하고 있는 분야로서 제7조 또는 제7조의2에 따라 중소벤처기업부장관이 지정ㆍ고시하는 업종ㆍ품목을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«생계형 소상공인» : LegalTerm .livelihoodIndustries :=
  ⟨"생계형 소상공인", "제2조제4호", "“생계형 소상공인”이란 소상공인 중 생계형 적합업종을 영위하는 소상공인을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«대기업등» : LegalTerm .livelihoodIndustries :=
  ⟨"대기업등", "제2조제5호", "“대기업등”이란 「대ㆍ중소기업 상생협력 촉진에 관한 법률」 제32조제1항 각 호의 어느 하나에 해당하는 기업을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«생계형 적합업종 심의위원회» : Institution .livelihoodIndustries :=
  ⟨"생계형 적합업종 심의위원회", "제6조제1항", .required, "생계형 소상공인의 보호ㆍ육성과 관련된 다음 각 호의 사항을 심의ㆍ의결하기 위하여 중소벤처기업부장관 소속으로 생계형 적합업종 심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 제7조에 따른 생계형 적합업종의 지정 및 해제에 관한 사항\n1의2. 제7조의2에 따른 생계형 적합업종의 재심의에 관한 사항\n2. 제8조제2항에 따른 대기업등의 생계형 적합업종 사업의 인수ㆍ개시 및 확장의 승인에 관한 사항\n2의2. 제8조의2제3항에 따른 공표에 관한 사항\n3. 제11조제1항에 따른 대기업등에 대한 영업범위 제한의 권고에 관한 사항\n4. 그 밖에 생계형 소상공인의 보호ㆍ육성과 관련하여 중소벤처기업부장관이 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조의2제2항. 재심의가 필요하다고 인정한 경우 청구 수령일부터 심의위원회 재심의·의결에 따른 지정과 고시. -/
abbrev reconsider (necessary vote designation announced : Prop) (months : Nat) : Prop :=
  necessary → vote ∧ designation ∧ announced ∧ months ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 생계형 적합업종 심의위원회 중 ‘15명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제3항제3호. 생계형 적합업종 심의위원회 중 ‘5명 이내’. -/
abbrev bound6p3i3 (people : Nat) : Prop :=
  people ≤ 5

/-- 제7조제1항. 생계형 적합업종의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제3항. 생계형 적합업종의 지정 등 중 ‘3개월 이내’. -/
abbrev bound7p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조제3항. 생계형 적합업종의 지정 등 중 ‘3개월 이내’. -/
abbrev bound7p3n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조의2제1항. 재심의 청구 중 ‘30일 이내’. -/
abbrev bound7s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조의2제2항. 재심의 청구 중 ‘3개월 이내’. -/
abbrev bound7s2p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조의3제2항. 상생협약 중 ‘1년 이내’. -/
abbrev bound7s3p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제2항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual10p2 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 대기업등에 대한 권고 등 중 ‘3년 이내’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제1항. 자료제출 요구 및 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조. 벌칙 중 ‘2년 이하’. -/
abbrev bound15 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare16 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제17조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제17조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.LivelihoodIndustries
