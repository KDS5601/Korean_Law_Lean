import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대중교통의 육성 및 이용촉진에 관한 법률 -/

namespace KoreanLaw.PublicTransport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대중교통» : LegalTerm .publicTransport :=
  ⟨"대중교통", "제2조제1호", "\"대중교통\"이라 함은 이 법에 의한 대중교통수단 및 대중교통시설에 의하여 이루어지는 교통체계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대중교통수단» : LegalTerm .publicTransport :=
  ⟨"대중교통수단", "제2조제2호", "\"대중교통수단\"이라 함은 일정한 노선과 운행시간표를 갖추고 다수의 사람을 운송하는데 이용되는 것으로서 다음 각목의 어느 하나에 해당하는 운송수단을 말한다.\n가. 「여객자동차 운수사업법」 제3조제1항제1호에 따른 노선여객자동차운송사업에 사용되는 승합자동차(이하 \"노선버스\"라 한다)\n나. 「도시철도법」 제2조제2호에 따른 도시철도중 차량\n다. 「철도산업발전기본법」 제3조제4호에 따른 철도차량중 여객을 운송하기 위한 철도차량\n라. 「해운법」 제2조제1호의2에 따른 여객선(같은 법 제3조제1호에 따른 내항 정기 여객운송사업에 사용되는 경우에 한정한다)\n마. 「유선 및 도선 사업법」 제2조제2호에 따른 도선사업에 사용되는 도선\n바. 그 밖에 대통령령으로 정하는 운송수단"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대중교통시설» : LegalTerm .publicTransport :=
  ⟨"대중교통시설", "제2조제3호", "\"대중교통시설\"이라 함은 대중교통수단의 운행에 필요한 시설 또는 공작물로서 다음 각목의 어느 하나에 해당하는 것을 말한다.\n가. 버스터미널ㆍ정류소ㆍ차고지ㆍ버스전용차로 등 노선버스의 원활한 운행에 필요한 시설 또는 공작물\n나. 「도시철도법」 제2조제3호에 따른 도시철도시설\n다. 「철도산업발전기본법」 제3조제2호에 따른 철도시설\n라. 「도시교통정비 촉진법」 제2조제3호에 따른 환승시설(이하 \"환승시설\"이라 한다)\n마. 여객터미널, 선착장, 도선장, 접안시설 및 승하선 보조시설 등 여객선과 도선의 원활한 운항에 필요한 시설 또는 공작물\n바. 그 밖에 대통령령으로 정하는 시설 또는 공작물로서 대중교통수단의 운행과 관련된 시설 또는 공작물"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«대중교통운영자» : LegalTerm .publicTransport :=
  ⟨"대중교통운영자", "제2조제4호", "\"대중교통운영자\"라 함은 대중교통수단을 운행하거나 대중교통시설을 경영ㆍ관리하는 자로서 다음 각목의 어느 하나에 해당하는 자를 말한다.\n가. 「여객자동차 운수사업법」, 「도시철도법」, 「해운법」, 「유선 및 도선 사업법」 및 그 밖의 법률에 따라 대중교통수단 또는 대중교통시설의 사업에 대한 면허ㆍ허가ㆍ인가ㆍ위탁 등을 받거나 등록ㆍ신고 등을 한 자\n나. 대중교통수단의 운행 또는 대중교통시설의 경영ㆍ관리를 위하여 철도산업발전기본법 등 관련 법률에 따라 설립된 법인"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«간선급행버스체계» : LegalTerm .publicTransport :=
  ⟨"간선급행버스체계", "제2조제5호", "\"간선급행버스체계\"라 함은 버스전용차로, 편리한 환승시설, 교차로에서의 버스우선통행 그 밖의 국토교통부령으로 정하는 사항을 갖추어 급행으로 버스를 운행하는 교통체계를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«교통카드» : LegalTerm .publicTransport :=
  ⟨"교통카드", "제2조제6호", "\"교통카드\"란 교통요금을 전자적으로 지급ㆍ결제하는 카드나 그 밖의 매체를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«교통카드데이터» : LegalTerm .publicTransport :=
  ⟨"교통카드데이터", "제2조제7호", "\"교통카드데이터\"란 교통카드를 사용하여 대중교통수단을 이용한 전산자료 중 이용자의 통행실태 파악에 필요한 자료로서 이용자를 알아볼 수 없는 형태로 가공한 자료를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조제2항. 지방자치단체 또는 대중교통운영자의 보조ㆍ융자 자금 목적 외 사용 금지. -/
abbrev restrictedFunds (subsidized financed otherPurpose : Prop) : Prop :=
  (subsidized ∨ financed) → ¬otherPurpose

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조의2제2항. 교통카드 전국호환 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems10s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제10조의5. 대중교통운영자 등의 전국호환 교통카드 설치ㆍ운용 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의8제3항. 교통카드데이터의 수집ㆍ관리 및 제출 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 대중교통현황조사 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의2제1항. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제24조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PublicTransport
