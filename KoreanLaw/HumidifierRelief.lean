import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가습기살균제 피해구제 및 지원을 위한 특별법 -/

namespace KoreanLaw.HumidifierRelief

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가습기살균제» : LegalTerm .humidifierRelief :=
  ⟨"가습기살균제", "제2조제1호", "“가습기살균제”란 미생물 번식과 물때 발생을 예방할 목적으로 가습기 내의 물에 첨가하여 사용하는 제제(製劑) 또는 물질을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«독성 화학물질» : LegalTerm .humidifierRelief :=
  ⟨"독성 화학물질", "제2조제2호", "“독성 화학물질”이란 기후에너지환경부와 보건복지부, 그 밖에 대통령령으로 정한 기관에 의하여 독성이 있는 것으로 확인된 유해화학물질을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가습기살균제 사건» : LegalTerm .humidifierRelief :=
  ⟨"가습기살균제 사건", "제2조제3호", "“가습기살균제 사건”이란 다수의 희생자와 피해자가 가습기살균제에 노출되어 사망하거나 폐질환 등 건강상 피해를 입은 참사를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«가습기살균제 건강피해» : LegalTerm .humidifierRelief :=
  ⟨"가습기살균제 건강피해", "제2조제4호", "“가습기살균제 건강피해”란 독성 화학물질을 함유한 가습기살균제에 노출되어 발생하거나 악화된 생명 또는 건강상의 피해(후유증을 포함한다)를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .humidifierRelief :=
  ⟨"피해자", "제2조제5호", "“피해자”란 가습기살균제 건강피해를 입은 사람으로서 제14조 또는 제18조에 따른 지급결정을 받은 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«가습기살균제 노출확인자» : LegalTerm .humidifierRelief :=
  ⟨"가습기살균제 노출확인자", "제2조제6호", "“가습기살균제 노출확인자”란 가습기살균제 사용 환경, 사용 기간 및 사용 제품 등을 조사하는 환경노출조사를 거쳐 기후에너지환경부령으로 정하는 바에 따라 가습기살균제에 노출된 사실이 확인된 사람으로서 가습기살균제 노출과 건강피해 간 인과관계가 인정되지 아니한 사람을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«가습기살균제 사업자» : LegalTerm .humidifierRelief :=
  ⟨"가습기살균제 사업자", "제2조제7호", "“가습기살균제 사업자”란 가습기살균제를 제조ㆍ수입하여 직접 또는 제3자를 통하여 판매한 사업자(주문자 상표부착 또는 제조업자 개발생산으로 제조한 사업자와 원청사업자 및 하청사업자를 포함한다)를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«원료물질 사업자» : LegalTerm .humidifierRelief :=
  ⟨"원료물질 사업자", "제2조제8호", "“원료물질 사업자”란 가습기살균제에 사용된 독성 화학물질(이하 “원료물질”이라 한다)을 제조ㆍ수입하여 직접 또는 제3자를 통하여 판매한 사업자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«유족» : LegalTerm .humidifierRelief :=
  ⟨"유족", "제2조제9호", "“유족”이란 가습기살균제 건강피해를 입고 사망한 사람의 배우자(동거 중인 사실상 혼인 관계에 있는 사람을 포함한다)ㆍ자녀ㆍ부모ㆍ손자녀ㆍ조부모 또는 형제자매를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«가습기살균제 배상 심의위원회» : Institution .humidifierRelief :=
  ⟨"가습기살균제 배상 심의위원회", "제7조제1항", .required, "가습기살균제 건강피해에 대한 배상 및 지원 등에 관한 사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 가습기살균제 배상 심의위원회(이하 “심의위원회”라 한다)를 둔다."⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«전문위원회» : Institution .humidifierRelief :=
  ⟨"전문위원회", "제7조제5항", .optional, "심의위원회에는 제1항에 따른 가습기살균제 건강피해에 대한 배상 및 지원에 관한 사항 등을 보다 전문적으로 검토하기 위하여 전문위원회를 둘 수 있다."⟩

/-- 제29조제4항. 설치 선언. -/
def «설치».«구제자금운용위원회» : Institution .humidifierRelief :=
  ⟨"구제자금운용위원회", "제29조제4항", .required, "가습기살균제피해관리센터의 장은 피해구제자금의 운용ㆍ관리 등을 위하여 구제자금운용위원회를 구성ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 제1항 신청의 시행 후 기한과 특별한 사유로 신청하지 못한 때 사유 해소일부터의 기한. -/
abbrev filing (unableForSpecialReason : Prop) (monthsFromEffect monthsFromResolution : Nat) : Prop
    :=
  (¬unableForSpecialReason → monthsFromEffect ≤ 6) ∧ (unableForSpecialReason →
    monthsFromResolution ≤ 6)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 가습기살균제 배상 심의위원회 중 ‘30명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제9조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제3항. 사실조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 손해배상금의 신청 중 ‘6개월 이내’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제2항. 손해배상금의 신청 중 ‘6개월 이내’. -/
abbrev bound12p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제1항. 지급결정 중 ‘180일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 180

/-- 제15조제1항. 결정서의 송달 중 ‘30일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제2항. 신청인의 동의와 손해배상금의 지급 등 중 ‘30일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제1항. 건강모니터링 실시 중 ‘1회 이상’. -/
abbrev bound22p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제22조제2항. 건강모니터링 실시 중 ‘2회 이상’. -/
abbrev bound22p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제24조. 치료휴가 중 ‘12일 이내’. -/
abbrev bound24 (days : Nat) : Prop :=
  days ≤ 12

/-- 제25조제4항. 계속치료비 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제5항. 피해구제자금의 운용ㆍ관리 등 중 ‘20명 이내’. -/
abbrev bound29p5 (people : Nat) : Prop :=
  people ≤ 20

/-- 제30조제1항제3호. 가습기살균제 피해구제 분담금 중 ‘100분의 50 이상’. -/
abbrev ratio30p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제31조제6항. 분담금의 산정 및 납부 등 중 ‘30일 이상’. -/
abbrev bound31p6 (days : Nat) : Prop :=
  days ≥ 30

/-- 제32조제1항. 분담금의 분할납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항제1호. 분담금의 분할납부 등 중 ‘1년 이내’. -/
abbrev bound32p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제1항제1호. 분담금의 분할납부 등 중 ‘4회 이하’. -/
abbrev bound32p1i1n2 (times : Nat) : Prop :=
  times ≤ 4

/-- 제32조제1항제2호. 분담금의 분할납부 등 중 ‘2년 이내’. -/
abbrev bound32p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제1항제2호. 분담금의 분할납부 등 중 ‘8회 이하’. -/
abbrev bound32p1i2n2 (times : Nat) : Prop :=
  times ≤ 8

/-- 제32조제1항제3호. 분담금의 분할납부 등 중 ‘3년 이내’. -/
abbrev bound32p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조제1항제3호. 분담금의 분할납부 등 중 ‘12회 이하’. -/
abbrev bound32p1i3n2 (times : Nat) : Prop :=
  times ≤ 12

/-- 제32조제2항. 분담금의 분할납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제1항. 분담금 납부의무 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound36p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound36p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제2항. 분담금 미납 등 공표 중 ‘1개월 이상’. -/
abbrev bound37p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제38조제3항. 조사 및 보고 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation38p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조제2항. 소멸시효에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제3항. 소멸시효에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 비밀유지 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 손해배상금 등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제1항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual49p1 (years : Nat) : Prop :=
  years = 1

/-- 제50조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제50조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제50조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.HumidifierRelief
