import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군사기밀 보호법 -/

namespace KoreanLaw.MilitarySecrets

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군사기밀» : LegalTerm .militarySecrets :=
  ⟨"군사기밀", "제2조제1호", "“군사기밀”이란 일반인에게 알려지지 아니한 것으로서 그 내용이 누설되면 국가안전보장에 명백한 위험을 초래할 우려가 있는 군(軍) 관련 문서, 도화(圖畵), 전자기록 등 특수매체기록 또는 물건으로서 군사기밀이라는 뜻이 표시 또는 고지되거나 보호에 필요한 조치가 이루어진 것과 그 내용을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군사기밀의 공개» : LegalTerm .militarySecrets :=
  ⟨"군사기밀의 공개", "제2조제2호", "“군사기밀의 공개”란 군사기밀 내용을 적법한 절차에 따라 공개할 것을 결정하여 비밀 취급이 인가되지 아니한 일반인에게 성명(聲明)ㆍ언론ㆍ집회 등을 통하여 공표하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«군사기밀의 제공 또는 설명» : LegalTerm .militarySecrets :=
  ⟨"군사기밀의 제공 또는 설명", "제2조제3호", "“군사기밀의 제공 또는 설명”이란 제8조에 따라 군사기밀의 제공 또는 설명의 요구를 받았을 때에 그 요청자 등에게 적법한 절차에 따라 군사기밀을 인도(전자적 수단에 의한 송부를 포함한다) 또는 열람하게 하거나 군사기밀의 내용을 말로 전달하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조의2제1항. 범인 또는 정을 아는 제3자가 받은 재산·이익의 몰수와 불능 시 가액 추징. -/
abbrev forfeiture (offender knowingThirdParty impossible confiscated valueCollected : Prop) : Prop
    :=
  ((offender ∨ knowingThirdParty) ∧ ¬impossible → confiscated) ∧ ((offender ∨
    knowingThirdParty) ∧ impossible → valueCollected)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조. 군사기밀의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조. 군사기밀의 제공 및 설명 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 군사기밀 보호조치의 불이행 등 중 ‘2년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제2항. 군사기밀 보호조치의 불이행 등 중 ‘1년 이상’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조. 탐지ㆍ수집 중 ‘10년 이하’. -/
abbrev bound11 (years : Nat) : Prop :=
  years ≤ 10

/-- 제11조의2. 비인가자의 군사기밀 점유 중 ‘2년 이하’. -/
abbrev bound11s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조의2. 비인가자의 군사기밀 점유 중 ‘2천만원 이하’(원 단위). -/
abbrev amount11s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제12조제1항. 누설 중 ‘1년 이상’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조제2항. 누설 중 ‘5년 이하’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제12조제2항. 누설 중 ‘5천만원 이하’(원 단위). -/
abbrev amount12p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제13조제1항. 업무상 군사기밀 누설 중 ‘3년 이상’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제13조제2항. 업무상 군사기밀 누설 중 ‘7년 이하’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제14조. 과실로 인한 군사기밀 누설 중 ‘2년 이하’. -/
abbrev bound14 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조. 과실로 인한 군사기밀 누설 중 ‘2천만원 이하’(원 단위). -/
abbrev amount14 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제16조제1항. 신고ㆍ제출ㆍ삭제의 불이행 중 ‘3년 이하’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조제1항. 신고ㆍ제출ㆍ삭제의 불이행 중 ‘3천만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제16조제2항. 신고ㆍ제출ㆍ삭제의 불이행 중 ‘2년 이하’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제2항. 신고ㆍ제출ㆍ삭제의 불이행 중 ‘2천만원 이하’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제16조제3항. 신고ㆍ제출ㆍ삭제의 불이행 중 ‘2년 이하’. -/
abbrev bound16p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제3항. 신고ㆍ제출ㆍ삭제의 불이행 중 ‘2천만원 이하’(원 단위). -/
abbrev amount16p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제17조제1항. 군사보호구역 침입 등 중 ‘2년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조제1항. 군사보호구역 침입 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제17조제2항. 군사보호구역 침입 등 중 ‘1년 이상’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≥ 1

end KoreanLaw.MilitarySecrets
