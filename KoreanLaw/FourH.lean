import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국4에이치활동 지원법 -/

namespace KoreanLaw.FourH

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«4에이치» : LegalTerm .fourH :=
  ⟨"4에이치", "제2조제1호", "“4에이치”란 명석한 머리[Head, 지육], 충성스런 마음[Heart, 덕육], 부지런한 손[Hands, 노육] 및 건강한 몸[Health, 체육]을 의미하는 네 가지의 이념[4-H]을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«4에이치활동» : LegalTerm .fourH :=
  ⟨"4에이치활동", "제2조제2호", "“4에이치활동”이란 4에이치 이념에 근거한 다음 각 목의 활동을 말한다.\n가. 4에이치 이념을 실천하기 위한 수련활동ㆍ문화활동, 그 밖의 교육훈련활동\n나. 4에이치 이념을 확산ㆍ발전시키기 위한 홍보출판 및 연구 활동\n다. 국가간 4에이치 교환훈련 등 국제교류활동\n라. 그 밖에 4에이치 이념을 강화하고 확산시키기 위한 활동"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조. 주관단체의 회계연도 종료 후 결산서 검사와 보고. -/
abbrev settlement (annualStatement inspectedByCPA reportedToAdministrator : Prop) (months : Nat) :
    Prop :=
  annualStatement ∧ inspectedByCPA ∧ reportedToAdministrator ∧ months ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3호. 4에이치활동 주관단체의 지정 중 ‘1년 이상’. -/
abbrev bound4i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제5조의2제2항. 국유시설ㆍ공유시설의 사용 중 ‘10년 이내’. -/
abbrev bound5s2p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제7조. 결산 보고 중 ‘3개월 이내’. -/
abbrev bound7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount10 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.FourH
