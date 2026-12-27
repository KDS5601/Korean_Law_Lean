import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가사근로자의 고용개선 등에 관한 법률 -/

namespace KoreanLaw.DomesticWorkers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가사서비스» : LegalTerm .domesticWorkers :=
  ⟨"가사서비스", "제2조제1호", "“가사서비스”란 가정 내에서 이루어지는 청소, 세탁, 주방일과 가구 구성원의 보호ㆍ양육 등 가정생활의 유지 및 관리에 필요한 업무를 수행하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가사서비스 제공기관» : LegalTerm .domesticWorkers :=
  ⟨"가사서비스 제공기관", "제2조제2호", "“가사서비스 제공기관”이란 제7조에 따른 인증을 받고 이 법에 따라 가사서비스를 제공하는 기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가사서비스 이용자» : LegalTerm .domesticWorkers :=
  ⟨"가사서비스 이용자", "제2조제3호", "“가사서비스 이용자”(이하 “이용자”라 한다)란 가사서비스 제공기관과의 이용계약에 따라 가사서비스를 제공받는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«가사근로자» : LegalTerm .domesticWorkers :=
  ⟨"가사근로자", "제2조제4호", "“가사근로자”란 가사서비스 제공기관의 사용자(「근로기준법」 제2조제1항제2호에 따른 사용자를 말한다. 이하 같다)와 근로계약을 체결하고, 이용자에게 가사서비스를 제공하는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«입주가사근로자» : LegalTerm .domesticWorkers :=
  ⟨"입주가사근로자", "제2조제5호", "“입주가사근로자”란 가사근로자 중 이용자의 가구에 입주하여 가사서비스를 제공하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제1항. 주당 최소근로시간(분)과 명시적 의사ㆍ대통령령상 경영상 불가피한 사유의 예외. -/
abbrev weeklyMinimum (minutes : Nat) (explicitChoice unavoidableByDecree : Prop) : Prop :=
  15 * 60 ≤ minutes ∨ explicitChoice ∨ unavoidableByDecree

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 가사서비스 제공기관의 인증 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조. 아동의 보호ㆍ양육 서비스 제공 가사근로자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제12조. 아동의 보호ㆍ양육 서비스 제공 가사근로자의 결격사유 중 ‘12세 이하’. -/
abbrev bound12 (age : Nat) : Prop :=
  age ≤ 12

/-- 제13조제1항. 결격사유 확인을 위한 범죄경력 조회 중 ‘12세 이하’. -/
abbrev bound13p1 (age : Nat) : Prop :=
  age ≤ 12

/-- 제13조제2항. 결격사유 확인을 위한 범죄경력 조회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 최소근로시간 중 ‘15시간 이상’. -/
abbrev bound15p1 (hours : Nat) : Prop :=
  hours ≥ 15

/-- 제15조제1항. 최소근로시간 중 ‘15시간 미만’. -/
abbrev bound15p1n2 (hours : Nat) : Prop :=
  hours < 15

/-- 제15조제2항. 최소근로시간 중 ‘15시간 미만’. -/
abbrev bound15p2 (hours : Nat) : Prop :=
  hours < 15

/-- 제23조제1항. 시정명령 및 인증 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제23조제1항제6호. 시정명령 및 인증 취소 중 ‘12세 이하’. -/
abbrev bound23p1i6 (age : Nat) : Prop :=
  age ≤ 12

/-- 제23조제2항. 시정명령 및 인증 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제2항제3호. 시정명령 및 인증 취소 중 ‘1년 이상’. -/
abbrev bound23p2i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제23조제3항. 시정명령 및 인증 취소 중 ‘1개월 이상’. -/
abbrev bound23p3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제23조제5항. 시정명령 및 인증 취소 중 ‘2년 이내’. -/
abbrev bound23p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제28조제1항제3호. 과태료 중 ‘12세 이하’. -/
abbrev bound28p1i3 (age : Nat) : Prop :=
  age ≤ 12

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DomesticWorkers
