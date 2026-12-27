import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 체육인 복지법 -/

namespace KoreanLaw.AthleteWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«체육인» : LegalTerm .athleteWelfare :=
  ⟨"체육인", "제2조제1항제1호", "\"체육인\"이란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「국민체육진흥법」 제2조제4호에 따른 선수 또는 선수이었던 사람 중 대통령령으로 정하는 사람\n나. 「국민체육진흥법」 제2조제6호에 따른 체육지도자 또는 체육지도자이었던 사람 중 대통령령으로 정하는 사람\n다. 「국민체육진흥법」 제2조제11호에 따른 경기단체에 등록된 심판 또는 등록되었던 심판 중 대통령령으로 정하는 사람"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«국가대표 선수ㆍ지도자» : LegalTerm .athleteWelfare :=
  ⟨"국가대표 선수ㆍ지도자", "제2조제1항제2호", "\"국가대표 선수ㆍ지도자\"란 「국민체육진흥법」 제2조제4호의2에 따른 국가대표선수와 국가대표선수를 지도하는 체육지도자를 말한다."⟩

/-- 제7조제3항. 설치 선언. -/
def «설치».«대한민국체육유공자지정심사위원회» : Institution .athleteWelfare :=
  ⟨"대한민국체육유공자지정심사위원회", "제7조제3항", .optional, "문화체육관광부장관은 다음 각 호의 사항을 심사ㆍ의결하기 위하여 필요한 경우 대한민국체육유공자지정심사위원회(이하 \"위원회\"라 한다)를 구성ㆍ운영할 수 있다.\n1. 대한민국체육유공자의 지정, 부상등급의 결정 및 등급 변경에 관한 사항\n2. 대한민국체육유공자 및 그 유족 또는 가족에 대한 위로금, 연금 등(이하 \"보상금\"이라 한다) 지급 또는 정지에 관한 사항\n3. 제21조에 따른 대한민국체육유공자의 지정취소에 관한 사항\n4. 그 밖에 대한민국체육유공자 등의 예우 및 지원을 위하여 필요하다고 인정하는 사항으로 위원장이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제5항. 제4항 위원의 한 임기. 2년 만료 전에 위원회가 해산한 때에는 해산 시 종료한다. -/
abbrev termEnds (secondAnniversary dissolutionDay endDay : Nat) : Prop :=
  endDay = min secondAnniversary dissolutionDay

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국가와 지방자치단체의 책무 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제4항. 대한민국체육유공자의 지정 및 보상 등 중 ‘11명 이내’. -/
abbrev bound7p4 (people : Nat) : Prop :=
  people ≤ 11

/-- 제17조제2항. 체육인복지 전담기관의 지정 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 보상의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제3항. 대한민국체육유공자 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 복지후생금 등의 지급 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제1항. 보상금등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 자료제공의 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 벌칙 중 ‘5년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.AthleteWelfare
