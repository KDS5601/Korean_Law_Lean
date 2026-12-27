import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수산업ㆍ어촌 공익기능 증진을 위한 직접지불제도 운영에 관한 법률 -/

namespace KoreanLaw.FisheriesPayments

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수산업» : LegalTerm .fisheriesPayments :=
  ⟨"수산업", "제2조제1호", "“수산업”이란 「수산업ㆍ어촌 발전 기본법」 제3조제1호에 따른 수산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«어촌» : LegalTerm .fisheriesPayments :=
  ⟨"어촌", "제2조제2호", "“어촌”이란 「수산업ㆍ어촌 발전 기본법」 제3조제6호에 따른 어촌을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«어업인» : LegalTerm .fisheriesPayments :=
  ⟨"어업인", "제2조제3호", "“어업인”이란 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인(「농어업경영체 육성 및 지원에 관한 법률」 제16조제2항에 따라 설립된 영어조합법인 및 같은 법 제19조제3항에 따라 설립된 어업회사법인의 수산물 출하ㆍ유통ㆍ가공ㆍ수출ㆍ판매활동에 1년 이상 계속하여 고용된 사람은 제외한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«어업인등» : LegalTerm .fisheriesPayments :=
  ⟨"어업인등", "제2조제4호", "“어업인등”이란 제3호에 따른 어업인과 「농어업경영체 육성 및 지원에 관한 법률」 제2조제5호에 따른 어업법인을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«어선원» : LegalTerm .fisheriesPayments :=
  ⟨"어선원", "제2조제4호의2", "“어선원”이란 임금을 받을 목적으로 「어선법」 제2조제1호라목에 따른 선박(이하 “어선”이라 한다)에서 근로를 제공하기 위하여 고용된 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수산업ㆍ어촌의 공익기능» : LegalTerm .fisheriesPayments :=
  ⟨"수산업ㆍ어촌의 공익기능", "제2조제5호", "“수산업ㆍ어촌의 공익기능”이란 안전한 수산물 공급, 수산자원 및 해양환경 보전, 해양영토 수호, 어촌사회 유지를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«종합소득금액» : LegalTerm .fisheriesPayments :=
  ⟨"종합소득금액", "제2조제6호", "“종합소득금액”이란 「소득세법」 제4조제1항제1호에 따른 금액을 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .fisheriesPayments :=
  ⟨"운영위원회", "제9조제1항", .qualified, "조건불리지역 직접지불금을 지급받으려는 어업인은 「수산업협동조합법」 제15조에 따라 설립된 어촌계 단위로 조건불리지역 직접지불금 운영위원회(이하 “운영위원회”라 한다)를 구성하여야 한다. 다만, 어촌계가 없는 지역의 경우에는 대통령령으로 정하는 바에 따라 마을 단위로 운영위원회를 구성할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 조건불리지역 통지와 읍ㆍ면ㆍ동 게시판 공고. -/
abbrev publication (localHeadsNotified onLocalBoard : Prop) (days : Nat) : Prop :=
  localHeadsNotified ∧ onLocalBoard ∧ 10 ≤ days

/-- 제23조제3항. 정보화 및 자료제공의 요청 등. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제3호. ‘어업인’의 정의 중 ‘1년 이상’. -/
abbrev bound2i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제3조제3항. 국가와 지방자치단체의 책무 중 ‘매년’의 주기. -/
abbrev annual3p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조. 조건불리지역 직접지불제도의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 조건불리지역의 선정 등 중 ‘10일 이상’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제8조제1항. 조건불리지역 직접지불금 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항제1호. 조건불리지역 직접지불금 신청 중 ‘120만원 이상’(원 단위). -/
abbrev amount8p1i1 (won : Nat) : Prop :=
  won ≥ 1200000

/-- 제8조제1항제2호. 조건불리지역 직접지불금 신청 중 ‘60일 이상’. -/
abbrev bound8p1i2 (days : Nat) : Prop :=
  days ≥ 60

/-- 제12조제2항. 관리협약의 체결 등 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제14조. 경영이양 직접지불제도의 시행 중 각 호의 결합(모두). -/
abbrev allItems14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제14조제1호. 경영이양 직접지불제도의 시행 중 ‘10년 이상’. -/
abbrev bound14i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제14조제2호. 경영이양 직접지불제도의 시행 중 ‘65세 이상’. -/
abbrev bound14i2 (age : Nat) : Prop :=
  age ≥ 65

/-- 제14조제2호. 경영이양 직접지불제도의 시행 중 ‘85세 미만’. -/
abbrev bound14i2n2 (age : Nat) : Prop :=
  age < 85

/-- 제18조의2제1항. 소규모어가 직접지불제도의 시행 중 각 호의 결합(모두). -/
abbrev allItems18s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제18조의2제1항제2호. 소규모어가 직접지불제도의 시행 중 ‘60일 이상’. -/
abbrev bound18s2p1i2 (days : Nat) : Prop :=
  days ≥ 60

/-- 제18조의2제1항제2호. 소규모어가 직접지불제도의 시행 중 ‘120만원 이상’(원 단위). -/
abbrev amount18s2p1i2 (won : Nat) : Prop :=
  won ≥ 1200000

/-- 제18조의3제1항. 소규모어가 직접지불금의 신청 및 지급 중 ‘매년’의 주기. -/
abbrev annual18s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조의4제1항. 어선원 직접지불제도의 시행 중 각 호의 결합(모두). -/
abbrev allItems18s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제18조의4제1항제1호. 어선원 직접지불제도의 시행 중 ‘6개월 이상’. -/
abbrev bound18s4p1i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제18조의4제1항제1호. 어선원 직접지불제도의 시행 중 ‘60일 이상’. -/
abbrev bound18s4p1i1n2 (days : Nat) : Prop :=
  days ≥ 60

/-- 제18조의5제1항. 어선원 직접지불금의 신청 및 지급 중 ‘매년’의 주기. -/
abbrev annual18s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조제1항. 공익직접지불금의 지급제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제21조제2항. 공익직접지불금의 지급제한 중 ‘3년 이내’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제2항. 부당이득금 및 가산금 중 ‘5배 이내’. -/
abbrev bound22p2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제23조제3항. 정보화 및 자료제공의 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제1항. 공익직접지불제도 관련 정보의 공개 및 보호 중 ‘매년’의 주기. -/
abbrev annual24p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.FisheriesPayments
