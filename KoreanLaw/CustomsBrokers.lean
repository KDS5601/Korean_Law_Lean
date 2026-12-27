import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 관세사법 -/

namespace KoreanLaw.CustomsBrokers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조의4제1항. 설치 선언. -/
def «설치».«관세사자격심의ㆍ징계위원회» : Institution .customsBrokers :=
  ⟨"관세사자격심의ㆍ징계위원회", "제6조의4제1항", .required, "다음 각 호의 사항을 심의ㆍ의결하기 위하여 관세청에 관세사자격심의ㆍ징계위원회를 둔다.\n1. 관세사 자격의 취득과 관련된 다음 각 목의 사항\n가. 관세사 시험과목 등 시험에 관한 사항\n나. 시험 선발 인원의 결정에 관한 사항\n다. 시험과목 일부 면제 대상자의 요건에 관한 사항\n라. 그 밖에 관세사 자격의 취득과 관련한 중요 사항\n2. 관세사에 대한 징계처분\n3. 제27조제5항에 따른 등록거부와 그 기간의 결정에 관한 사항"⟩

/-- 제17조의6제2항. 정의 선언. -/
def «정의».«자기자본» : LegalTerm .customsBrokers :=
  ⟨"자기자본", "제17조의6제2항", "제1항에서 “자기자본”이란 직전 사업연도 말 재무상태표의 자산총액에서 부채총액(제17조의5제1항에 따른 손해배상준비금은 제외한다)을 뺀 금액을 말한다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«한국관세사회» : Institution .customsBrokers :=
  ⟨"한국관세사회", "제21조제1항", .required, "관세사는 그 품위 및 자질의 향상, 직업윤리의 함양과 건전한 통관 질서의 확립을 위하여 한국관세사회를 설립하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조의2제2항. 한국관세사회의 제1항 통보 내용 홈페이지 공개와 최소 게재기간. -/
abbrev onlineDisclosure (notified posted : Prop) (months : Nat) : Prop :=
  notified → posted ∧ months ≥ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제6조의2제1항제1호. 시험과목의 일부 면제 중 ‘10년 이상’. -/
abbrev bound6s2p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조의2제1항제1호. 시험과목의 일부 면제 중 ‘5년 이상’. -/
abbrev bound6s2p1i1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조의2제3항. 시험과목의 일부 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의3제1항. 부정행위자에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 등록 중 ‘6개월 이상’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제7조제3항. 등록 중 ‘3년 이상’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제7조의2제1항. 등록거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조의2제2항. 등록거부 중 ‘30일 이내’. -/
abbrev bound7s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제1항. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2제2항. 결격사유 확인을 위한 관계 기관 간 업무협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 사무소의 설치 등 중 ‘2명 이상’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제9조제3항. 사무소의 설치 등 중 ‘1명 이상’. -/
abbrev bound9p3n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제13조의4제1항. 업무실적 보고 중 ‘매년’의 주기. -/
abbrev annual13s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조의6제1항. 수임 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 공무원 겸임 또는 영리업무 종사 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 관세법인 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제17조의3제2항. 사원 등 중 ‘3명 이상’. -/
abbrev bound17s3p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제17조의3제3항. 사원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의3제4항. 사원 등 중 ‘3명 이상’. -/
abbrev bound17s3p4 (people : Nat) : Prop :=
  people ≥ 3

/-- 제17조의3제7항. 사원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의4제1항. 자본금 등 중 ‘2억원 이상’(원 단위). -/
abbrev amount17s4p1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제17조의4제2항. 자본금 등 중 ‘6개월 이내’. -/
abbrev bound17s4p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조의8제1항. 사무소 등 중 ‘5명 이상’. -/
abbrev bound17s8p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제17조의8제2항. 사무소 등 중 ‘2명 이상’. -/
abbrev bound17s8p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조의8제2항. 사무소 등 중 ‘1명 이상’. -/
abbrev bound17s8p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제17조의11제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s11p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제3호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound18i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항. 통관취급법인등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항제2호. 통관취급법인등 중 ‘100분의 50 이상’. -/
abbrev ratio19p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제19조제2항. 통관취급법인등 중 각 호의 결합(모두). -/
abbrev allItems19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제19조제7항. 통관취급법인등 중 ‘1명 이상’. -/
abbrev bound19p7 (people : Nat) : Prop :=
  people ≥ 1

/-- 제20조. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제3호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound20i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의2제2항. 등록취소 등의 통보 및 공고 등 중 ‘3개월 이상’. -/
abbrev bound24s2p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제27조제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제5항. 징계 중 ‘5년 이내’. -/
abbrev bound27p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제29조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p4 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제4항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount29p4 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제31조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.CustomsBrokers
