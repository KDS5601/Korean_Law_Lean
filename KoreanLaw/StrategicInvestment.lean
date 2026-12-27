import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대한민국과 미합중국 간 전략적투자의 운영 및 관리를 위한 특별법 -/

namespace KoreanLaw.StrategicInvestment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전략적 산업 분야» : LegalTerm .strategicInvestment :=
  ⟨"전략적 산업 분야", "제2조제1호", "“전략적 산업 분야”란 다음 각 목의 어느 하나에 해당하는 산업 분야를 말한다.\n가. 조선\n나. 반도체\n다. 의약품\n라. 핵심광물\n마. 에너지\n바. 인공지능 및 양자컴퓨팅\n사. 그 밖에 경제 및 국가안보 이익 증진에 중요한 산업 분야로서 대통령령으로 정하는 산업 분야"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전략적투자» : LegalTerm .strategicInvestment :=
  ⟨"전략적투자", "제2조제2호", "“전략적투자”란 「대한민국 정부와 미합중국 정부 간의 전략적 투자에 관한 양해각서」(이하 “양해각서”라 한다)에서 대한민국이 전략적 산업 분야에 투자하기로 약정한 2천억 미합중국 달러의 투자(이하 “대미투자”라 한다)와 조선 분야에 대한 민간투자, 보증, 선박금융 등을 포함하여 미합중국(이하 “미국”이라 한다)이 승인한 1천500억 미국 달러의 투자(이하 “조선협력투자”라 한다)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«한미 협의위원회» : LegalTerm .strategicInvestment :=
  ⟨"한미 협의위원회", "제2조제3호", "“한미 협의위원회”란 양해각서에서 규정한 산업통상부장관이 위원장이면서 대한민국과 미국이 각각 지명한 사람들로 구성된 협의위원회를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«미국 투자위원회» : LegalTerm .strategicInvestment :=
  ⟨"미국 투자위원회", "제2조제4호", "“미국 투자위원회”란 양해각서에서 규정한 미국 상무부장관이 위원장으로 있는 투자위원회를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«상업적 합리성» : LegalTerm .strategicInvestment :=
  ⟨"상업적 합리성", "제2조제5호", "“상업적 합리성”이란 신의성실의 원칙에 따라 해당 대미투자의 존속기간 동안 대통령령으로 정하는 원리금 상환을 위한 충분한 현금흐름을 창출할 것으로 판단되는 투자를 의미한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«자산위탁» : LegalTerm .strategicInvestment :=
  ⟨"자산위탁", "제2조제6호", "“자산위탁”이란 「한국은행법」에 따른 한국은행(이하 “한국은행”이라 한다) 및 「외국환거래법」 제13조제1항에 따른 외국환평형기금(이하 “외국환평형기금”이라 한다)의 관리주체(이하 “위탁기관”이라 한다)가 보유하는 자산의 운용을 제16조의 한미전략투자공사(이하 “공사”라 한다)에 맡기고, 그 운용에 대한 대가로 공사에 수수료를 지급하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«대한민국 국민» : LegalTerm .strategicInvestment :=
  ⟨"대한민국 국민", "제2조제7호", "“대한민국 국민”이란 대한민국의 국적을 가진 사람과 대한민국 법률에 따라 설립된 법인 또는 단체(이하 이 호에서 “내국법인등”이라 한다)를 말한다. 다만, 외국의 법령에 따라 설립된 법인 또는 단체 중 내국법인등이 경영권을 실질적으로 지배하는 대통령령으로 정하는 법인 또는 단체는 대한민국 국민으로 본다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«한미전략투자운영위원회» : Institution .strategicInvestment :=
  ⟨"한미전략투자운영위원회", "제5조제1항", .required, "전략적투자를 총괄 기획하고 다음 각 호의 사항을 심의ㆍ의결하기 위하여 공사에 한미전략투자운영위원회(이하 “운영위원회”라 한다)를 둔다.\n1. 전략적투자의 총괄 기획 및 운영에 관한 사항\n2. 미국 투자위원회에 대미투자 대상으로 제안할 사업의 선정에 관한 사항\n3. 미국 투자위원회가 제안한 대미투자 후보 사업에 대한 사업 추진 의사에 관한 사항\n4. 대미투자 대상으로 선정된 사업에 대한 투자결정 및 집행(금액ㆍ시점에 관한 사항을 포함한다. 이하 같다)에 관한 사항\n5. 기금의 재원 조성, 관리ㆍ운용 및 이를 통한 전략적투자 지원에 관한 사항\n6. 공사에 대한 자산위탁 및 위탁자산의 운용에 관한 사항\n7. 제39조에 따른 업무의 위탁에 관한 사항\n8. 공사 업무의 기본방침에 관한 사항\n9. 정관의 변경에 관한 사항\n10. 임원의 임면에 관한 사항\n11. 공사의 예산 및 결산의 승인에 관한 사항\n12. 공사의 경영성과 평가에 관한 사항\n13. 제48조에 따른 공사 업무의 검사에 관한 사항\n14. 그 밖에 양해각서의 해석 및 이행(개정 및 중지 필요성을 포함한다. 이하 같다)과 관련하여 위원장이 필요하다고 인정하는 사항"⟩

/-- 제6조제5항. 설치 선언. -/
def «설치».«전문위원회» : Institution .strategicInvestment :=
  ⟨"전문위원회", "제6조제5항", .optional, "운영위원회는 제5조제1항 각 호의 사항을 전문적으로 검토하기 위하여 운영위원회의 위원 또는 외부 전문가 등으로 구성되는 분야별 전문위원회(이하 “분야별 전문위원회”라 한다)를 둘 수 있다. 이 경우 분야별 전문위원회는 7명 이내의 위원으로 구성한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«한미전략투자사업관리위원회» : Institution .strategicInvestment :=
  ⟨"한미전략투자사업관리위원회", "제7조제1항", .required, "전략적투자에 관한 다음 각 호의 사항을 심의하기 위하여 산업통상부에 한미전략투자사업관리위원회(이하 “사업관리위원회”라 한다)를 둔다.\n1. 대미투자 후보 사업의 발굴, 상업적 합리성 및 전략적ㆍ법적 고려사항에 대한 검토\n2. 미국 투자위원회가 제안한 대미투자 후보 사업의 상업적 합리성 및 전략적ㆍ법적 고려사항에 대한 검토\n3. 조선협력투자 원활화 방안 검토\n4. 대미투자 사업에 다음 각 목의 방법으로 참여할 대한민국 국민의 추천\n가. 대미투자 사업에 상품 및 서비스를 제공할 벤더 및 공급업체\n나. 대미투자 사업의 프로젝트 매니저\n5. 전략적투자 사업에 대한 미국 정부의 지원\n6. 대미투자 사업으로부터 발생하는 예상 수입에 대한 검토\n7. 양해각서의 해석 및 이행과 관련하여 운영위원회가 사업관리위원회에 심의를 요청한 사항\n8. 그 밖에 대통령령으로 정하는 사항"⟩

/-- 제8조제5항. 설치 선언. -/
def «설치».«소위원회» : Institution .strategicInvestment :=
  ⟨"소위원회", "제8조제5항", .optional, "사업관리위원회는 제7조제1항 각 호의 사항을 전문적으로 검토하기 위하여 사업관리위원회 위원 또는 외부 전문가 등으로 구성되는 분야별 소위원회(이하 “분야별 소위원회”라 한다)를 둘 수 있다. 이 경우 분야별 소위원회는 10명 이내의 위원으로 구성한다."⟩

/-- 제16조. 설치 선언. -/
def «설치».«한미전략투자공사» : Institution .strategicInvestment :=
  ⟨"한미전략투자공사", "제16조", .required, "이 법에 따른 전략적투자를 지원하기 위하여 한미전략투자공사를 설립한다."⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«리스크관리위원회» : Institution .strategicInvestment :=
  ⟨"리스크관리위원회", "제30조제1항", .required, "공사의 기금운용 및 전략적투자 과정에서 발생할 수 있는 재무적ㆍ법률적ㆍ운영상 리스크(risk)를 사전에 점검하고 관리하기 위하여 이사회에 리스크관리위원회(이하 “리스크관리위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제22조. 이 법에 의한 공사 이외의 자가 한미전략투자공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 운영위원회의 구성 중 ‘15명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제2항제3호. 운영위원회의 구성 중 ‘10년 이상’. -/
abbrev bound6p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제5항. 운영위원회의 구성 중 ‘7명 이내’. -/
abbrev bound6p5 (people : Nat) : Prop :=
  people ≤ 7

/-- 제8조제1항. 사업관리위원회의 구성 중 ‘20명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제8조제2항제3호. 사업관리위원회의 구성 중 ‘10년 이상’. -/
abbrev bound8p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조제5항. 사업관리위원회의 구성 중 ‘10명 이내’. -/
abbrev bound8p5 (people : Nat) : Prop :=
  people ≤ 10

/-- 제9조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조. 해산 중 ‘20년 이내’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 20

/-- 제24조제1항. 임원 중 ‘3명 이내’. -/
abbrev bound24p1 (people : Nat) : Prop :=
  people ≤ 3

/-- 제24조제2항. 임원 중 ‘10년 이상’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제27조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 임원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2항제2호. 리스크관리위원회 중 ‘2명 이상’. -/
abbrev bound30p2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제31조제2항. 내부통제기준 중 ‘1명 이상’. -/
abbrev bound31p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제37조제3항. 예산과 결산 중 ‘3개월 이내’. -/
abbrev bound37p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제38조제1항제1호. 이익금과 손실금의 처리 중 ‘2분의 1 이상’. -/
abbrev ratio38p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제45조제2항. 자료의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조. 비밀누설 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제50조제1항. 국회에 대한 정기 보고 중 ‘3개월 이내’. -/
abbrev bound50p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제53조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제54조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제55조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.StrategicInvestment
