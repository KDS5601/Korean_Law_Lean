import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전자어음의 발행 및 유통에 관한 법률 -/

namespace KoreanLaw.ElectronicNotes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전자문서» : LegalTerm .electronicNotes :=
  ⟨"전자문서", "제2조제1호", "“전자문서”란 「전자문서 및 전자거래 기본법」 제2조제1호에 따라 정보처리시스템에 의하여 전자적 형태로 작성, 송신ㆍ수신 또는 저장된 정보를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전자어음» : LegalTerm .electronicNotes :=
  ⟨"전자어음", "제2조제2호", "“전자어음”이란 전자문서로 작성되고 제5조제1항에 따라 전자어음관리기관에 등록된 약속어음을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전자서명» : LegalTerm .electronicNotes :=
  ⟨"전자서명", "제2조제3호", "“전자서명”이란 「전자서명법」 제2조제2호에 따른 전자서명(서명자의 실지명의를 확인할 수 있는 것을 말한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전자어음관리기관» : LegalTerm .electronicNotes :=
  ⟨"전자어음관리기관", "제2조제4호", "“전자어음관리기관”이란 제3조제1항에 따라 법무부장관의 지정을 받은 기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업자고유정보» : LegalTerm .electronicNotes :=
  ⟨"사업자고유정보", "제2조제5호", "“사업자고유정보”란 전자어음과 관련된 당사자의 상호나 사업자등록번호, 회원번호, 법인등록번호 또는 주민등록번호 등 사업자를 식별할 수 있는 정보를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«금융기관» : LegalTerm .electronicNotes :=
  ⟨"금융기관", "제2조제6호", "“금융기관”이란 「은행법」에 따른 은행 및 이에 준하는 업무를 수행하는 금융기관으로 대통령령으로 정하는 기관을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .electronicNotes :=
  ⟨"이용자", "제2조제7호", "“이용자”란 전자어음거래를 위하여 전자어음관리기관에 등록하고 전자어음관리기관의 시스템을 이용하여 전자어음거래를 하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제5항. 전자어음 총배서횟수 상한. -/
abbrev endorsements (count : Nat) : Prop :=
  count ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조의2제1항. 전자어음의 분할배서 중 ‘5회 미만’. -/
abbrev bound7s2p1 (times : Nat) : Prop :=
  times < 5

/-- 제18조제2항. 약관의 명시ㆍ통지 등 중 ‘10일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제20조제4항. 전자어음관리기관의 감독 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항제2호. 지정의 취소 중 ‘1년 이상’. -/
abbrev bound21p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제22조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제22조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount22p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ElectronicNotes
