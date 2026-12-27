import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 석탄산업전환지역 개발 지원에 관한 특별법 -/

namespace KoreanLaw.CoalTransition

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«석탄산업전환지역» : LegalTerm .coalTransition :=
  ⟨"석탄산업전환지역", "제2조제1호", "“석탄산업전환지역”이란 탄광이 있거나 있었던 지역과 그 인접 지역으로서 폐광(廢鑛)되거나 석탄생산이 감축됨에 따라 지역경제가 현저히 위축되어 있는 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«시행자» : LegalTerm .coalTransition :=
  ⟨"시행자", "제2조제2호", "“시행자”란 「지역 개발 및 지원에 관한 법률」 제19조에 따른 시행자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«실시계획의 승인» : LegalTerm .coalTransition :=
  ⟨"실시계획의 승인", "제2조제3호", "“실시계획의 승인”이란 「지역 개발 및 지원에 관한 법률」 제23조에 따른 실시계획의 승인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«대체산업» : LegalTerm .coalTransition :=
  ⟨"대체산업", "제2조제4호", "“대체산업”이란 석탄산업을 대체하여 석탄산업전환지역 주민의 소득을 증대하거나 지역경제를 활성화할 수 있는 산업을 말한다."⟩

/-- 제9조제3항. 설치 선언. -/
def «설치».«석탄산업전환지역환경영향평가위원회» : Institution .coalTransition :=
  ⟨"석탄산업전환지역환경영향평가위원회", "제9조제3항", .required, "도지사는 제1항에 따른 협의에 관한 사항을 심의하기 위하여 그 소속으로 석탄산업전환지역환경영향평가위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제4항. 카지노업 허가기간 위임 한도. -/
abbrev permit (byDecree : Prop) (years : Nat) : Prop :=
  byDecree ∧ years ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제4항. 「관광진흥법」 적용의 특례 중 ‘3년 이내’. -/
abbrev bound11p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제11조제5항. 「관광진흥법」 적용의 특례 중 ‘100분의 13 이내’. -/
abbrev ratio11p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 13 * base

/-- 제11조의3제1항. 공유재산의 양여에 대한 특례 중 각 호의 결합(모두). -/
abbrev allItems11s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조의3제2항. 공유재산의 양여에 대한 특례 중 ‘10년 이내’. -/
abbrev bound11s3p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제11조의4. 임대주택의 우선 공급 중 ‘3년 이상’. -/
abbrev bound11s4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조의6제1항. 광부의 날 중 ‘매년’의 주기. -/
abbrev annual11s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조제2항. 지방공사에의 출자 중 ‘2분의 1 이상’. -/
abbrev ratio21p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

end KoreanLaw.CoalTransition
