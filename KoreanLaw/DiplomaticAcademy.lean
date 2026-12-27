import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국립외교원법 -/

namespace KoreanLaw.DiplomaticAcademy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 설치 선언. -/
def «설치».«국립외교원» : Institution .diplomaticAcademy :=
  ⟨"국립외교원", "제2조", .required, "외교부장관 소속으로 국립외교원을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제3항. 국립외교원장의 한 임기 및 연임 횟수. -/
abbrev directorTerm (years renewals : Nat) : Prop :=
  years = 2 ∧ renewals ≤ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제2항. 관계 기관 등에의 협조 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.DiplomaticAcademy
