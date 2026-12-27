import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고엽제후유의증 등 환자지원 및 단체설립에 관한 법률 -/

namespace KoreanLaw.AgentOrange

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«고엽제» : LegalTerm .agentOrange :=
  ⟨"고엽제", "제2조제1호", "“고엽제”란 월남전 또는 대한민국 비무장지대 남방한계선(南方限界線)의 인접지역으로서 국방부령으로 정하는 지역(이하 “남방한계선 인접지역”이라 한다)에서 나뭇잎 등을 제거하기 위하여 사용된 제초제로서 다이옥신이 들어 있는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«고엽제후유증환자» : LegalTerm .agentOrange :=
  ⟨"고엽제후유증환자", "제2조제2호", "“고엽제후유증환자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 1964년 7월 18일부터 1973년 3월 23일 사이에 월남전에 참전하여 고엽제 살포지역에서 「병역법」, 「군인사법」 또는 「군무원인사법」에 따른 군인이나 군무원으로서 복무하고 전역(轉役)ㆍ퇴직한 자와 정부의 승인을 받아 전투나 군의 작전에 종군(從軍)한 기자(이하 “월남전에 참전하고 전역한 자등”이라 한다)로서 제5조제1항 각 호의 어느 하나에 해당하는 질병을 얻은 자\n나. 1967년 10월 9일부터 1972년 1월 31일 사이에 남방한계선 인접지역에서 「병역법」, 「군인사법」 또는 「군무원인사법」에 따른 군인이나 군무원으로서 복무하였거나 고엽제 살포업무에 참가하고 전역ㆍ퇴직한 자(이하 “남방한계선 인접지역에서 복무하고 전역한 자등”이라 한다)로서 제5조제1항 각 호의 어느 하나에 해당하는 질병을 얻은 자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«고엽제후유의증환자» : LegalTerm .agentOrange :=
  ⟨"고엽제후유의증환자", "제2조제3호", "“고엽제후유의증환자”란 월남전에 참전하고 전역한 자등 또는 남방한계선 인접지역에서 복무하고 전역한 자등으로서 제5조제2항 각 호의 어느 하나에 해당하는 질병을 얻은 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«고엽제후유증 2세환자» : LegalTerm .agentOrange :=
  ⟨"고엽제후유증 2세환자", "제2조제4호", "“고엽제후유증 2세환자”란 제4조와 제7조제5항에 따라 고엽제후유증환자로 결정ㆍ등록된 자 및 제8조에 따라 이미 사망한 고엽제후유증환자로 인정된 자의 자녀(월남전에 참전한 날 이후 또는 1967년 10월 9일부터 1972년 1월 31일 사이에 남방한계선 인접지역에서 복무한 날이나 고엽제살포업무에 참가한 날 이후에 잉태되어 출생한 자녀를 말한다) 중 제5조제3항 각 호의 어느 하나에 해당하는 질병을 얻은 자를 말한다."⟩

/-- 제13조의6제1항. 설치 선언. -/
def «설치».«복지사업심의위원회» : Institution .agentOrange :=
  ⟨"복지사업심의위원회", "제13조의6제1항", .required, "고엽제전우회는 수익사업의 운영에 관한 사항을 심의하기 위한 복지사업심의위원회(이하 “심의위원회”라 한다)를 두어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조의8제5항. 금융정보등 제공 요청·제공의 정보통신망 사용과 불가피한 사유 예외. -/
abbrev network (requesting providing unavoidable usedNetwork : Prop) : Prop :=
  (requesting ∨ providing) ∧ ¬unavoidable → usedNetwork

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 적용 대상자의 결정ㆍ등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제5항. 적용 대상자의 결정ㆍ등록 등 중 ‘30일 이내’. -/
abbrev bound4p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조의2제1항. 신상 변동의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제4조의2제3항. 신상 변동의 신고 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제4항. 고엽제후유증환자 등의 결정기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제3항. 고엽제후유의증환자 등에 대한 진료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의5제1항. 교육지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의9제1항. 취업지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의10제1항. 생계지원금 중 ‘80세 이상’. -/
abbrev bound7s10p1 (age : Nat) : Prop :=
  age ≥ 80

/-- 제7조의10제2항. 생계지원금 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제1항. 사망한 고엽제후유증환자 등의 유족에 대한 처우 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제1항. 양로지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제1항. 양로지원 중 ‘65세 이상’. -/
abbrev bound8s2p1 (age : Nat) : Prop :=
  age ≥ 65

/-- 제8조의3. 고궁 등의 이용지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의5제1항. 보훈재가복지서비스 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의9제2항. 형사사법정보의 제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조의2제2항. 수익사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의3제3항. 수익사업의 승인 중 각 호의 결합(모두). -/
abbrev allItems13s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제13조의6제3항. 복지사업심의위원회의 설치 등 중 ‘5명 이상 10명 이하’. -/
abbrev bound13s6p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 10

/-- 제13조의7제3항. 심의위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes13s7p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제13조의9제1항. 회계감사 등 중 ‘3개월 이내’. -/
abbrev bound13s9p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제13조의9제2항. 회계감사 등 중 ‘15일 이내’. -/
abbrev bound13s9p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제13조의9제4항. 회계감사 등 중 ‘매년’의 주기. -/
abbrev annual13s9p4 (years : Nat) : Prop :=
  years = 1

/-- 제13조의10제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조의11제1항. 수익사업에 관한 정보ㆍ자료의 공개 중 ‘180일 이내’. -/
abbrev bound13s11p1 (days : Nat) : Prop :=
  days ≤ 180

/-- 제13조의11제2항. 수익사업에 관한 정보ㆍ자료의 공개 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조의12제1항. 수익사업의 정지 및 승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제13조의12제1항제3호. 수익사업의 정지 및 승인 취소 중 ‘2년 이상’. -/
abbrev bound13s12p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제16조제1항제3호. 임원 등 중 ‘15명 이내’. -/
abbrev bound16p1i3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제20조의2제3항. 국ㆍ공유 재산의 우선 매각 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 해산사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 수당등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제27조제1항. 지원의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제1항제3호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound28p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조제1항제4호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound28p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조제3항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 자료의 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation31p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제33조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제33조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound33s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제33조의3. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33s3 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제34조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제34조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount34p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.AgentOrange
