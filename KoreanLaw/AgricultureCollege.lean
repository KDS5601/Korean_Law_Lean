import KoreanLaw.Core

/-! 한국농수산대학교 설치법 -/

namespace KoreanLaw.AgricultureCollege

/-- 제8조제1항. 교원ㆍ조교 자격기준 및 인정에서의 고등교육법 준용. -/
abbrev qualification (coveredOfficial teacher assistant higherEducationArticleSixteenApplies : Prop)
    : Prop :=
  coveredOfficial ∧ (teacher ∨ assistant) → higherEducationArticleSixteenApplies

/-- 제9조의2제2항. 자료제공의 요청. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 수업연한 및 전공심화과정 중 ‘1년 이내’. -/
abbrev bound3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제3항. 학비지원 및 조건이행 중 ‘30일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의2제2항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.AgricultureCollege
