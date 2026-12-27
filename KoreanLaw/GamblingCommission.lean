import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사행산업통합감독위원회법 -/

namespace KoreanLaw.GamblingCommission

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사행산업» : LegalTerm .gamblingCommission :=
  ⟨"사행산업", "제2조제1호", "“사행산업”이라 함은 다음 각 목의 규정에 따른 것을 말한다.\n가. 카지노업 : 「관광진흥법」과 「석탄산업전환지역 개발 지원에 관한 특별법」의 규정에 따른 카지노업\n나. 경마 : 「한국마사회법」의 규정에 따른 경마\n다. 경륜ㆍ경정 : 「경륜ㆍ경정법」의 규정에 따른 경륜과 경정\n라. 복권 : 「복권 및 복권기금법」의 규정에 따른 복권\n마. 체육진흥투표권 : 「국민체육진흥법」의 규정에 따른 체육진흥투표권\n바. 소싸움경기: 「전통 소싸움경기에 관한 법률」에 따른 소싸움경기"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사행산업사업자» : LegalTerm .gamblingCommission :=
  ⟨"사행산업사업자", "제2조제2호", "“사행산업사업자”라 함은 다음 각 목의 규정에 따른 자를 말한다.\n가. 「관광진흥법」과 「석탄산업전환지역 개발 지원에 관한 특별법」의 규정에 따른 카지노사업자\n나. 「한국마사회법」의 규정에 따른 한국마사회\n다. 「경륜ㆍ경정법」의 규정에 따른 경주사업자\n라. 「복권 및 복권기금법」의 규정에 따른 복권사업자\n마. 「국민체육진흥법」의 규정에 따른 서울올림픽기념국민체육진흥공단과 수탁사업자\n바. 「전통 소싸움경기에 관한 법률」에 따른 소싸움경기시행자와 수탁사업자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«불법사행산업» : LegalTerm .gamblingCommission :=
  ⟨"불법사행산업", "제2조제3호", "“불법사행산업”이란 다음 각 목의 어느 하나에 해당하는 행위를 업으로 하는 행위를 말한다.\n가. 제1호 각 목의 법률에서 해당 사행산업과 관련하여 금지 또는 제한하는 행위\n나. 「게임산업진흥에 관한 법률」에 따른 사행성게임물을 이용하여 사람들이 사행행위를 할 수 있게 서비스를 제공하는 행위\n다. 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」에 따른 정보통신망을 통하여 사람들이 사행행위를 할 수 있게 서비스를 제공하는 행위(제1호에 따른 사행산업 및 「사행행위 등 규제 및 처벌 특례법」에 따른 사행행위영업은 제외한다)"⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«사행산업통합감독위원회» : Institution .gamblingCommission :=
  ⟨"사행산업통합감독위원회", "제4조제1항", .required, "사행산업에 관한 감독 업무와 불법사행산업에 관한 감시 업무를 효율적으로 수행하기 위하여 국무총리 소속하에 사행산업통합감독위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제9조제2항. 설치 선언. -/
def «설치».«분과위원회» : Institution .gamblingCommission :=
  ⟨"분과위원회", "제9조제2항", .optional, "위원회는 업무를 효율적으로 수행하기 위하여 위원회에 분야별 분과위원회를 둘 수 있다."⟩

/-- 제14조제7항. 설치 선언. -/
def «설치».«지역센터» : Institution .gamblingCommission :=
  ⟨"지역센터", "제14조제7항", .optional, "예방치유원은 필요한 경우 위원장의 승인을 받아 지역센터를 설치ㆍ운영할 수 있다."⟩

/-- 제18조의3제1항. 설치 선언. -/
def «설치».«불법사행산업 감시ㆍ신고센터» : Institution .gamblingCommission :=
  ⟨"불법사행산업 감시ㆍ신고센터", "제18조의3제1항", .required, "불법사행산업의 감시를 위하여 사무처에 불법사행산업 감시ㆍ신고센터를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조의2제5항. 사행산업통합감독위원회의 미납 부담금 독촉장 발부 기한과 발부일부터의 새 납기. -/
abbrev overdueNotice (overdue demandIssued : Prop) (daysFromDue daysFromDemand : Nat) : Prop :=
  (overdue → demandIssued ∧ daysFromDue ≤ 15) ∧ (overdue ∧ demandIssued → daysFromDemand ≤ 10)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 위원회의 구성 중 ‘15인 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제2항. 위원의 임기 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제1항. 위원회의 심의ㆍ의결 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes9p1 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제10조제1항. 위원의 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제3항. 한국도박문제예방치유원 중 ‘15명 이내’. -/
abbrev bound14p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제14조의2제3항. 중독예방치유부담금의 부과ㆍ징수 등 중 ‘매년’의 주기. -/
abbrev annual14s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제14조의2제5항. 중독예방치유부담금의 부과ㆍ징수 등 중 ‘15일 이내’. -/
abbrev bound14s2p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제14조의2제5항. 중독예방치유부담금의 부과ㆍ징수 등 중 ‘10일 이내’. -/
abbrev bound14s2p5n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조의2제10항. 중독예방치유부담금의 부과ㆍ징수 등 중 ‘30일 이내’. -/
abbrev bound14s2p10 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조의2제10항. 중독예방치유부담금의 부과ㆍ징수 등 중 ‘60일 이내’. -/
abbrev bound14s2p10n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조제2항. 공무원 등의 파견과 채용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제4항. 협의ㆍ조정 또는 권고 등 중 ‘90일 이내’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제18조의4제3항. 청소년 도박예방교육과 학교교육의 연계 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의4제4항. 청소년 도박예방교육과 학교교육의 연계 중 ‘2회 이상’. -/
abbrev bound18s4p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제21조제3항. 자료 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조. 벌칙 중 ‘2년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.GamblingCommission
