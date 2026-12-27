import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사격 및 사격장 안전관리에 관한 법률 -/

namespace KoreanLaw.ShootingSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사격» : LegalTerm .shootingSafety :=
  ⟨"사격", "제2조제1호", "“사격”이란 총기 또는 석궁을 사용하여 실탄 또는 화살 등을 발사하는 모든 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사격장» : LegalTerm .shootingSafety :=
  ⟨"사격장", "제2조제2호", "“사격장”이란 사격을 할 수 있도록 시설을 갖춘 특정 장소를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사격장설치자» : LegalTerm .shootingSafety :=
  ⟨"사격장설치자", "제2조제3호", "“사격장설치자”란 제6조제1항에 따라 사격장의 설치허가를 받은 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제1항. 허가관청의 연간 사격장 정기점검. -/
abbrev inspection (periodic : Prop) (annualCount : Nat) : Prop :=
  periodic ∧ 1 ≤ annualCount

/-- 제18조의2. 사격장 설치허가를 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의2제1항. 휴업ㆍ폐업의 신고 중 ‘1년 이내’. -/
abbrev bound6s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제6조의2제2항. 휴업ㆍ폐업의 신고 중 ‘15일 이상’. -/
abbrev bound6s2p2 (days : Nat) : Prop :=
  days ≥ 15

/-- 제6조의2제2항. 휴업ㆍ폐업의 신고 중 ‘1년 이내’. -/
abbrev bound6s2p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제8조. 사격장 설치의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제10조제1항. 완성검사 등 중 ‘1년 이내’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제2항. 완성검사 등 중 ‘6개월 이내’. -/
abbrev bound10p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의2. 사격장설치자의 안전점검의무 중 ‘1회 이상’. -/
abbrev bound10s2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제13조. 사격의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제14조. 사고 발생의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 사격장 설치허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제18조제1항제7호. 사격장 설치허가의 취소 등 중 ‘3회 이상’. -/
abbrev bound18p1i7 (times : Nat) : Prop :=
  times ≥ 3

/-- 제18조제2항. 사격장 설치허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제18조제2항. 사격장 설치허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조. 벌칙 중 ‘1년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제23조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제23조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의2. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount23s2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제24조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제24조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.ShootingSafety
