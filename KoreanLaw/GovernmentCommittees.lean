import KoreanLaw.Core

/-! 행정기관 소속 위원회의 설치ㆍ운영에 관한 법률 -/

namespace KoreanLaw.GovernmentCommittees

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제5항. 위원회의 존속기한 중 ‘2년마다’. -/
abbrev cycle11p5 (years : Nat) : Prop :=
  years = 2

/-- 제13조제2항. 위원회의 현황 및 활동내역 통보 등 중 ‘매년’의 주기. -/
abbrev annual13p2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제3항. 위원회 활동상황 점검 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제2항. 위원회 운영 공개 및 국회보고 등 중 ‘매년’의 주기. -/
abbrev annual15p2 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.GovernmentCommittees
