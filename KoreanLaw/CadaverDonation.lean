import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 시체 해부 및 보존 등에 관한 법률 -/

namespace KoreanLaw.CadaverDonation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조의2제1항. 설치 선언. -/
def «설치».«시체해부심의위원회» : Institution .cadaverDonation :=
  ⟨"시체해부심의위원회", "제2조의2제1항", .optional, "의과대학 또는 종합병원의 장은 제2조제1호 및 같은 조 제2호나목에 따른 해부 자격에 관한 사항, 제9조에 따른 인체의 구조 연구를 위한 해부에 관한 사항 및 제16조제3항에 따른 시체표본 이용에 대한 사항을 심의하기 위하여 시체해부심의위원회를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조의6제2항. 허가기관의 시체 전부·일부 제공 시 익명화와 본인 또는 유족의 식별정보 포함 별도 동의 예외. -/
abbrev anonymity (provides separatePersonalConsent separateFamilyConsent anonymized : Prop) : Prop
    :=
  provides ∧ ¬separatePersonalConsent ∧ ¬separateFamilyConsent → anonymized

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 시체의 해부 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조의3제2항. 시체를 이용한 연구에 대한 유족의 동의 중 각 호의 결합(모두). -/
abbrev allItems9s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제9조의4제1항. 교육 및 연구를 위한 시체의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의4제2항. 교육 및 연구를 위한 시체의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의5제1항. 허가의 취소와 업무의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s5p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조의5제1항. 허가의 취소와 업무의 정지 중 ‘1년 이내’. -/
abbrev bound9s5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조의10제1항. 시체의 수집ㆍ보존 및 이용 현황 등에 관한 보고 중 ‘매년’의 주기. -/
abbrev annual9s10p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item3s7 item4 item5 item6 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item3s7 ∨ item4 ∨ item5 ∨ item6 ∨ item8

/-- 제19조. 벌칙 중 ‘1년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound20 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제21조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item1s2 item1s3 item1s4 item1s5 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CadaverDonation
