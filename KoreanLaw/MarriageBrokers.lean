import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 결혼중개업의 관리에 관한 법률 -/

namespace KoreanLaw.MarriageBrokers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«결혼중개» : LegalTerm .marriageBrokers :=
  ⟨"결혼중개", "제2조제1호", "\"결혼중개\"란 결혼을 위한 상담 및 알선 등의 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«결혼중개업» : LegalTerm .marriageBrokers :=
  ⟨"결혼중개업", "제2조제2호", "\"결혼중개업\"이란 수수료ㆍ회비, 그 밖의 금품을 받고 결혼중개를 업으로 행하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국내결혼중개업» : LegalTerm .marriageBrokers :=
  ⟨"국내결혼중개업", "제2조제3호", "\"국내결혼중개업\"이란 대한민국의 국적을 가진 사람을 대상으로 하는 결혼중개업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국제결혼중개업» : LegalTerm .marriageBrokers :=
  ⟨"국제결혼중개업", "제2조제4호", "\"국제결혼중개업\"이란 대한민국의 국적을 가진 사람과 외국인을 대상으로 하는 결혼중개업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«결혼중개업자» : LegalTerm .marriageBrokers :=
  ⟨"결혼중개업자", "제2조제5호", "\"결혼중개업자\"란 제3조제1항에 따라 결혼중개업의 신고를 하거나 제4조제1항에 따라 결혼중개업의 등록을 한 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 제1항에 따른 휴업기간 종료 뒤 폐업으로 보는 요건. -/
abbrev deemedClosed (suspended yearPassed reportedReopening : Prop) : Prop :=
  suspended ∧ yearPassed ∧ ¬reportedReopening

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle2s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제3조제2항. 국내결혼중개업의 신고 중 ‘30일 이내’. -/
abbrev bound3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조의3제1항. 지도점검 중 ‘1회 이상’. -/
abbrev bound4s3p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제4조의3제1항. 지도점검 중 ‘매년’의 주기. -/
abbrev annual4s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조의2제1항제4호. 신상정보 제공 중 ‘10년 이내’. -/
abbrev bound10s2p1i4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제10조의5. 부정한 방법의 모집ㆍ알선 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2. 미성년자 소개 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의2제2호. 미성년자 소개 금지 등 중 ‘2명 이상’. -/
abbrev bound12s2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조의2제3호. 미성년자 소개 금지 등 중 ‘2명 이상’. -/
abbrev bound12s2i3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조의2제3호. 미성년자 소개 금지 등 중 ‘2명 이상’. -/
abbrev bound12s2i3n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조의2제4호. 미성년자 소개 금지 등 중 ‘2명 이상’. -/
abbrev bound12s2i4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조제2항. 보고 및 검사 등 중 ‘매년’의 주기. -/
abbrev annual15p2 (years : Nat) : Prop :=
  years = 1

/-- 제16조제2항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조. 시정 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제18조제1항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 item23 item24 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22 ∨ item23 ∨ item24

/-- 제18조제1항. 영업정지 등 중 ‘1년 이내’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제1항. 영업정지 등 중 ‘1년 이내’. -/
abbrev bound18p1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제1항. 영업정지 등 중 ‘3회 이상’. -/
abbrev bound18p1n3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제18조제1항제2호. 영업정지 등 중 ‘1개월 이내’. -/
abbrev bound18p1i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제21조제1항. 행정처분의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항제3호. 행정처분의 승계 등 중 ‘1년 이내’. -/
abbrev bound21p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조의3제1항. 자본금 중 ‘1억원 이상’(원 단위). -/
abbrev amount24s3p1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제26조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제26조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제26조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MarriageBrokers
