import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국회기록원법 -/

namespace KoreanLaw.AssemblyArchives

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«국회기록원» : Institution .assemblyArchives :=
  ⟨"국회기록원", "제2조제1항", .required, "국회기록원(이하 “기록원”이라 한다)은 국회의장(이하 “의장”이라 한다) 소속으로 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조. 국회기록원장의 자료 제공 의무와 특별한 사유. -/
abbrev supply (committeeRequest memberRequest specialReason supplied : Prop) : Prop :=
  (committeeRequest ∨ memberRequest) ∧ ¬specialReason → supplied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조. 자료의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.AssemblyArchives
