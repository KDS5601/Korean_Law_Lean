import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 5ㆍ18민주화운동 진상규명을 위한 특별법 -/

namespace KoreanLaw.May18Inquiry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«5ㆍ18민주화운동» : LegalTerm .may18Inquiry :=
  ⟨"5ㆍ18민주화운동", "제2조제1호", "“5ㆍ18민주화운동”이란 1980년 5월 광주 관련 지역에서 일어난 시위에 대하여 군부 등에 의한 헌정질서 파괴범죄와 부당한 공권력 행사로 다수의 희생자와 피해자가 발생한 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«희생자» : LegalTerm .may18Inquiry :=
  ⟨"희생자", "제2조제2호", "“희생자”란 5ㆍ18민주화운동과 관련한 시기에 사망하거나 행방불명된 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .may18Inquiry :=
  ⟨"피해자", "제2조제3호", "“피해자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 5ㆍ18민주화운동과 관련한 시기에 구속, 구금, 부상, 가혹행위와 그 후유증으로 고통받았던 사람 중 희생자 외의 사람\n나. 희생자의 배우자ㆍ직계존비속ㆍ형제자매\n다. 가목에 해당하는 사람의 배우자ㆍ직계존비속ㆍ형제자매"⟩

/-- 제4조. 설치 선언. -/
def «설치».«5ㆍ18민주화운동 진상규명조사위원회» : Institution .may18Inquiry :=
  ⟨"5ㆍ18민주화운동 진상규명조사위원회", "제4조", .required, "이 법이 정하는 업무를 수행하기 위하여 5ㆍ18민주화운동 진상규명조사위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«징계위원회» : Institution .may18Inquiry :=
  ⟨"징계위원회", "제20조제1항", .required, "위원회 직원의 징계처분을 의결하기 위하여 위원회에 징계위원회를 둔다."⟩

/-- 제57조제4항. 설치 선언. -/
def «설치».«기록관리단» : Institution .may18Inquiry :=
  ⟨"기록관리단", "제57조제4항", .optional, "위원회는 사무처 내에 5ㆍ18민주화운동 진상규명과 관련한 자료를 수집하고 보존하기 위하여 기록관리단을 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제33조제5항. 이의신청에 대한 위원회 결정 기한 및 이의신청인에게 지체 없는 결과 서면 통지. -/
abbrev objection (received decided writtenWithoutDelay : Prop) (daysFromReceipt : Nat) : Prop :=
  received → decided ∧ daysFromReceipt ≤ 60 ∧ writtenWithoutDelay

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제2항제1호. 위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound7p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제2항제2호. 위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound7p2i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제2항제3호. 위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound7p2i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제2항제4호. 위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound7p2i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제2항제5호. 위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound7p2i5 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제2항제6호. 위원회의 구성 등 중 ‘20년 이상’. -/
abbrev bound7p2i6 (years : Nat) : Prop :=
  years ≥ 20

/-- 제8조제3항. 위원장 및 위원의 임기 중 ‘30일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제2항. 위원회의 활동기간 중 ‘1년 이내’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 위원의 직무상 독립과 신분보장 중 ‘3분의 2 이상’. -/
abbrev ratio11p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제12조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항. 위원의 겸직금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제1항. 위원회의 정원 등 중 ‘70명 이내’. -/
abbrev bound17p1 (people : Nat) : Prop :=
  people ≤ 70

/-- 제18조의2제2항. 자문기구의 설치 중 ‘3분의 2 이상’. -/
abbrev ratio18s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제23조제2항. 진상규명 신청 중 ‘2년 이내’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제1항. 각하결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제2항. 진상규명 조사개시 중 ‘30일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 진상규명 조사방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제10항. 진상규명 조사방법 중 ‘5일 이내’. -/
abbrev bound27p10 (days : Nat) : Prop :=
  days ≤ 5

/-- 제28조제1항. 동행명령 중 ‘2회 이상’. -/
abbrev bound28p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제33조제4항. 결정통지 및 이의신청 중 ‘30일 이내’. -/
abbrev bound33p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제33조제5항. 결정통지 및 이의신청 중 ‘60일 이내’. -/
abbrev bound33p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제34조제1항. 보고 및 의견진술 기회의 부여 중 ‘매년’의 주기. -/
abbrev annual34p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조제2항. 보고 및 의견진술 기회의 부여 중 ‘6개월 이내’. -/
abbrev bound34p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조제4항. 보고 및 의견진술 기회의 부여 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제34조제5항. 보고 및 의견진술 기회의 부여 중 ‘6개월 이내’. -/
abbrev bound34p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제45조제1항. 감사원에 대한 감사요구 중 ‘3개월 이내’. -/
abbrev bound45p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제52조제5항. 책임의 감면 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation52p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제54조제2항. 보호조치 신청 중 ‘3개월 이내’. -/
abbrev bound54p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제54조제2항. 보호조치 신청 중 ‘3개월 이내’. -/
abbrev bound54p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제62조의2제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound67p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제67조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제67조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound67p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제67조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound67p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제67조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount67p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제68조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare68 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제70조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제70조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제70조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제70조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.May18Inquiry
