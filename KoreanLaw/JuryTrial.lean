import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국민의 형사재판 참여에 관한 법률 -/

namespace KoreanLaw.JuryTrial

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«배심원» : LegalTerm .juryTrial :=
  ⟨"배심원", "제2조제1호", "\"배심원\"이란 이 법에 따라 형사재판에 참여하도록 선정된 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국민참여재판» : LegalTerm .juryTrial :=
  ⟨"국민참여재판", "제2조제2호", "\"국민참여재판\"이란 배심원이 참여하는 형사재판을 말한다."⟩

/-- 제54조제1항. 설치 선언. -/
def «설치».«사법참여기획단» : Institution .juryTrial :=
  ⟨"사법참여기획단", "제54조제1항", .required, "국민참여재판에 관한 조사ㆍ연구 등을 수행하기 위하여 대법원에 사법참여기획단을 둔다."⟩

/-- 제55조제1항. 설치 선언. -/
def «설치».«국민사법참여위원회» : Institution .juryTrial :=
  ⟨"국민사법참여위원회", "제55조제1항", .required, "국민참여재판의 시행경과에 대한 분석 등을 통하여 국민참여재판 제도의 최종적인 형태를 결정하기 위하여 대법원에 국민사법참여위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 피고인 의사의 확인 중 ‘7일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제9조제1항. 배제결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 예비배심원 중 ‘5인 이내’. -/
abbrev bound14p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제16조. 배심원의 자격 중 ‘20세 이상’. -/
abbrev bound16 (age : Nat) : Prop :=
  age ≥ 20

/-- 제17조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조. 직업 등에 따른 제외사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제19조. 제척사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제20조. 면제사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제20조제1호. 면제사유 중 ‘70세 이상’. -/
abbrev bound20i1 (age : Nat) : Prop :=
  age ≥ 70

/-- 제20조제2호. 면제사유 중 ‘5년 이내’. -/
abbrev bound20i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제1항. 배심원후보예정자명부의 작성 중 ‘20세 이상’. -/
abbrev bound22p1 (age : Nat) : Prop :=
  age ≥ 20

/-- 제22조제1항. 배심원후보예정자명부의 작성 중 ‘매년’의 주기. -/
abbrev annual22p1 (years : Nat) : Prop :=
  years = 1

/-- 제22조제2항. 배심원후보예정자명부의 작성 중 ‘30일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제3항. 배심원후보예정자명부의 작성 중 ‘매년’의 주기. -/
abbrev annual22p3 (years : Nat) : Prop :=
  years = 1

/-- 제31조제3항. 선정결정 및 불선정결정 중 ‘2인 이상’. -/
abbrev bound31p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제32조제1항. 배심원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조제2항. 배심원의 추가선정 등 중 ‘5인 미만’. -/
abbrev bound34p2 (people : Nat) : Prop :=
  people < 5

/-- 제35조. 배심원 등의 임무 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제3항. 판결선고기일 중 ‘14일 이내’. -/
abbrev bound48p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제56조제1항. 배심원 등에 대한 청탁죄 중 ‘2년 이하’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제56조제1항. 배심원 등에 대한 청탁죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제57조제1항. 배심원 등에 대한 위협죄 중 ‘2년 이하’. -/
abbrev bound57p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제57조제1항. 배심원 등에 대한 위협죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제58조제1항. 배심원 등에 의한 비밀누설죄 중 ‘6개월 이하’. -/
abbrev bound58p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제58조제1항. 배심원 등에 의한 비밀누설죄 중 ‘300만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제59조제1항. 배심원 등의 금품 수수 등 중 ‘3년 이하’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조제1항. 배심원 등의 금품 수수 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제1항. 배심원후보자의 불출석 등에 대한 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제1항. 배심원후보자의 불출석 등에 대한 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.JuryTrial
