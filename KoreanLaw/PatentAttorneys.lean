import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 변리사법 -/

namespace KoreanLaw.PatentAttorneys

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조의17제2항. 정의 선언. -/
def «정의».«자기자본» : LegalTerm .patentAttorneys :=
  ⟨"자기자본", "제6조의17제2항", "제1항에서 \"자기자본\"이란 직전 사업연도 말 재무상태표의 자산총액에서 부채총액(제6조의18에 따른 손해배상준비금은 제외한다)을 뺀 금액을 말한다. 새로 설립된 특허법인(유한)으로서 직전 사업연도의 재무상태표가 없는 경우에는 설립 당시의 납입자본금을 말한다."⟩

/-- 제8조의5제3항. 설치 선언. -/
def «설치».«광고심사위원회» : Institution .patentAttorneys :=
  ⟨"광고심사위원회", "제8조의5제3항", .required, "변리사등의 광고에 관한 심사를 위하여 제9조에 따른 대한변리사회에 광고심사위원회를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«변리사자격ㆍ징계위원회» : Institution .patentAttorneys :=
  ⟨"변리사자격ㆍ징계위원회", "제16조제1항", .required, "다음 각 호의 사항을 심의 또는 의결하기 위하여 지식재산처에 변리사자격ㆍ징계위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 변리사시험의 과목 등 시험에 관한 사항\n2. 변리사시험 선발인원의 결정\n3. 변리사시험의 일부 면제 대상자의 요건\n4. 변리사의 징계에 관한 사항\n5. 그 밖에 변리사의 자격 취득 및 징계와 관련된 중요 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제3항. 지식재산처장의 검사계획 사전 통보와 긴급·목적 달성 곤란 예외. -/
abbrev inspection (urgent advanceNoticeImpairs planNotified : Prop) (daysBefore : Nat) : Prop :=
  ¬urgent ∧ ¬advanceNoticeImpairs → planNotified ∧ daysBefore ≥ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제4조의3제1항. 시험의 일부 면제 중 ‘10년 이상’. -/
abbrev bound4s3p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제4조의3제2항. 시험의 일부 면제 중 ‘5년 이상’. -/
abbrev bound4s3p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제4조의5. 부정행위자에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의3. 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조의2제3항. 사무소 설치 중 ‘2명 이상’. -/
abbrev bound6s2p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조의3제1항. 특허법인의 설립 중 ‘3명 이상’. -/
abbrev bound6s3p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제6조의3제3항. 특허법인의 설립 중 ‘10일 이내’. -/
abbrev bound6s3p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제6조의4제1항. 특허법인의 구성원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의5제1항. 특허법인의 사무소 등 중 ‘1명 이상’. -/
abbrev bound6s5p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제6조의8제1항. 특허법인 설립인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의8제1항제2호. 특허법인 설립인가의 취소 중 ‘3개월 이내’. -/
abbrev bound6s8p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조의9제1항. 특허법인의 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조의12제1항. 특허법인(유한)의 설립 중 ‘5명 이상’. -/
abbrev bound6s12p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제6조의12제3항. 특허법인(유한)의 설립 중 ‘10일 이내’. -/
abbrev bound6s12p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제6조의12제5항. 특허법인(유한)의 설립 중 각 호의 결합(모두). -/
abbrev allItems6s12p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조의13제1항. 특허법인(유한)의 구성원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의13제3항. 특허법인(유한)의 구성원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의13제3항. 특허법인(유한)의 구성원 등 중 ‘3명 이상’. -/
abbrev bound6s13p3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제6조의14제1항. 특허법인(유한)의 사무소 등 중 ‘1명 이상’. -/
abbrev bound6s14p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제6조의16제1항. 특허법인(유한)의 자본금 등 중 ‘3억원 이상’(원 단위). -/
abbrev amount6s16p1 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제6조의16제4항. 특허법인(유한)의 자본금 등 중 ‘6개월 이내’. -/
abbrev bound6s16p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제6조의19제1항. 특허법인(유한) 설립인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s19p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조의19제1항제2호. 특허법인(유한) 설립인가의 취소 중 ‘3개월 이내’. -/
abbrev bound6s19p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조의19제1항제3호. 특허법인(유한) 설립인가의 취소 중 ‘3개월 이내’. -/
abbrev bound6s19p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조의19제1항제4호. 특허법인(유한) 설립인가의 취소 중 ‘3개월 이내’. -/
abbrev bound6s19p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조의20제1항. 특허법인(유한)의 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s20p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조의20제1항제2호. 특허법인(유한)의 해산 중 ‘4분의 3 이상’. -/
abbrev ratio6s20p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제6조의21제2항. 특허법인(유한)의 회계처리 등 중 ‘3개월 이내’. -/
abbrev bound6s21p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조의3제1항. 변리사 업무의 소개ㆍ알선 등 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의5제2항. 광고 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제16조제3항. 변리사자격ㆍ징계위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제4항제2호. 변리사자격ㆍ징계위원회 중 ‘3분의 2 이상’. -/
abbrev ratio16p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조제4항제3호. 변리사자격ㆍ징계위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes16p4i3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제18조제1항. 자격정지처분 중 ‘5년 이내’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조. 도용 및 누설의 죄 중 ‘5년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조. 도용 및 누설의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제24조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제24조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제24조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound24p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 미등록 개업금지 중 ‘2년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조. 미등록 개업금지 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제29조. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle29 (years : Nat) : Prop :=
  years = 3

end KoreanLaw.PatentAttorneys
