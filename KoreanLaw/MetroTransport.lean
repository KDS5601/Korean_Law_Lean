import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대도시권 광역교통 관리에 관한 특별법 -/

namespace KoreanLaw.MetroTransport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대도시권» : LegalTerm .metroTransport :=
  ⟨"대도시권", "제2조제1호", "“대도시권”이란 다음 각 목의 어느 하나에 해당하는 지역 중 대통령령으로 정하는 지역을 말한다.\n가. 「지방자치법」 제2조제1항제1호에 따른 특별시ㆍ광역시 및 그 도시와 같은 교통생활권에 있는 지역\n나. 가목 이외의 지역으로서 「지방자치법」 제198조제1항에 따른 인구 50만 이상의 대도시 중 도청 소재지인 도시(이하 “도청소재대도시”라 한다) 및 그 도시와 같은 교통생활권에 있는 지역"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«광역교통시설» : LegalTerm .metroTransport :=
  ⟨"광역교통시설", "제2조제2호", "“광역교통시설”이란 대도시권의 광역적인 교통 수요를 처리하기 위한 교통시설로서 다음 각 목의 시설을 말한다.\n가. 둘 이상의 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다) 및 도청소재대도시에 걸치는 도로로서 대통령령으로 정하는 요건에 해당하는 도로(이하 “광역도로”라 한다)\n나. 둘 이상의 시ㆍ도 및 도청소재대도시에 걸쳐 운행되는 도시철도(「도시철도법」 제2조제2호에 따른 도시철도를 말한다. 이하 같다) 또는 철도(「철도의 건설 및 철도시설 유지관리에 관한 법률」 제2조제1호에 따른 철도를 말한다. 이하 같다)로서 대통령령으로 정하는 요건에 해당하는 도시철도 또는 철도(이하 “광역철도”라 한다)\n다. 대도시권 교통의 중심이 되는 도시의 외곽에 위치한 광역철도 역(驛)의 인근에 건설되는 주차장\n라. 「여객자동차 운수사업법」 제2조제2호에 따른 여객자동차 운수사업 또는 「화물자동차 운수사업법」 제2조제2호에 따른 화물자동차 운수사업에 제공되는 차고지로서 지방자치단체의 장이 설치하는 공영차고지\n마. 「화물자동차 운수사업법」 제2조제10호에 따른 화물자동차 휴게소로서 지방자치단체의 장이 건설하는 화물자동차 휴게소\n바. 「대중교통의 육성 및 이용촉진에 관한 법률」 제2조제5호에 따른 간선급행버스체계로서 대통령령으로 정하는 요건에 해당하는 시설\n사. 「국가통합교통체계효율화법」 제2조에 따른 환승센터ㆍ복합환승센터로서 대통령령으로 정하는 요건에 해당하는 시설(이하 “환승센터ㆍ복합환승센터”라 한다)\n아. 그 밖에 대통령령으로 정하는 교통시설"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«광역버스운송사업» : LegalTerm .metroTransport :=
  ⟨"광역버스운송사업", "제2조제3호", "“광역버스운송사업”이란 대도시권 내 둘 이상의 시ㆍ도 및 도청소재대도시에 걸쳐 운행되고 대통령령으로 정하는 요건에 해당하는 「여객자동차 운수사업법」 제3조제1항제1호 및 제3호에 따른 노선 여객자동차운송사업 및 수요응답형 여객자동차운송사업을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«대도시권광역교통위원회» : Institution .metroTransport :=
  ⟨"대도시권광역교통위원회", "제8조제1항", .required, "대도시권 광역교통에 관한 업무를 수행하기 위하여 국토교통부 소속으로 대도시권광역교통위원회를 둔다."⟩

/-- 제9조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .metroTransport :=
  ⟨"실무위원회", "제9조제4항", .optional, "광역교통위원회에 부칠 안건의 사전검토ㆍ조정 등을 하기 위하여 광역교통위원회에 실무위원회를 둘 수 있다."⟩

/-- 제9조의5제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .metroTransport :=
  ⟨"분과위원회", "제9조의5제1항", .required, "대도시권 광역교통에 관한 업무를 효율적으로 수행하기 위하여 광역교통위원회에 다음 각 호의 구분에 따른 분과위원회(이하 이 조 및 제9조의6에서 “분과위원회”라 한다)를 둔다.\n1. 권역별 위원회: 제8조제2항 각 호(제3호의2 및 제8호는 제외한다)의 사항을 지역적 특성을 고려하여 대도시권역별로 심의ㆍ의결하기 위한 분과위원회\n2. 갈등조정위원회: 제8조제2항제3호의2 및 제8호에 따른 갈등사항을 심의ㆍ조정 및 의결하기 위한 분과위원회"⟩

/-- 제9조의7제1항. 설치 선언. -/
def «설치».«대도시권광역교통본부» : Institution .metroTransport :=
  ⟨"대도시권광역교통본부", "제9조의7제1항", .required, "광역교통위원회의 업무를 지원ㆍ처리하기 위하여 광역교통위원회에 대도시권광역교통본부를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조의4제4항. 부담금 연체 시 독촉장 발급과 발급일부터의 납부기한. -/
abbrev reminder (overdue issued : Prop) (days newTerm : Nat) : Prop :=
  (overdue → issued ∧ days ≤ 10) ∧ (issued → newTerm = 10)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 대도시권 광역교통기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조의2제1항. 대규모 개발사업의 광역교통 개선대책 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조의2제2항. 대규모 개발사업의 광역교통 개선대책 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의14제4항. 광역교통특별대책의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7s14p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 광역교통위원회의 구성 중 ‘30명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제9조의3제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의4제2항. 임기 및 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의5제3항. 분과위원회의 구성 등 중 ‘10명 이내’. -/
abbrev bound9s5p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제9조의6제2항. 광역교통위원회 및 분과위원회 운영 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes9s6p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조의6제5항. 광역교통위원회 및 분과위원회 운영 등 중 ‘3분의 2 이상’. -/
abbrev ratio9s6p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조의6제6항. 광역교통위원회 및 분과위원회 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s6p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 광역교통시설 부담금의 부과 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조의2제1항제3호. 부담금의 감면 중 ‘4년 이상’. -/
abbrev bound11s2p1i3 (years : Nat) : Prop :=
  years ≥ 4

/-- 제11조의4제1항. 부담금의 부과ㆍ징수 및 납부기한 등 중 ‘60일 이내’. -/
abbrev bound11s4p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제11조의4제2항. 부담금의 부과ㆍ징수 및 납부기한 등 중 ‘1년 이내’. -/
abbrev bound11s4p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조의4제4항. 부담금의 부과ㆍ징수 및 납부기한 등 중 ‘10일 이내’. -/
abbrev bound11s4p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제11조의5제1항. 부담금 부과처분에 대한 이의신청 특례 중 ‘90일 이내’. -/
abbrev bound11s5p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제11조의5제2항. 부담금 부과처분에 대한 이의신청 특례 중 ‘15일 이내’. -/
abbrev bound11s5p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조의6제3항. 부담금의 배분 및 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s6p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제3항. 광역교통 서비스 조사ㆍ평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.MetroTransport
