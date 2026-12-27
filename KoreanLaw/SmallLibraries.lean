import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 작은도서관 진흥법 -/

namespace KoreanLaw.SmallLibraries

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«작은도서관» : LegalTerm .smallLibraries :=
  ⟨"작은도서관", "제2조", "이 법에서 \"작은도서관\"이란 「도서관법」 제4조제2항제1호가목에 따른 도서관을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«작은도서관» : Institution .smallLibraries :=
  ⟨"작은도서관", "제5조제1항", .optional, "국가, 지방자치단체, 법인ㆍ단체 또는 개인은 작은도서관을 설치ㆍ운영할 수 있다."⟩

/-- 제6조제2항. 설치 선언. -/
def «설치».«자치운영위원회» : Institution .smallLibraries :=
  ⟨"자치운영위원회", "제6조제2항", .optional, "특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수 또는 자치구의 구청장(이하 \"시장ㆍ군수ㆍ구청장\"이라 한다)은 작은도서관의 설치ㆍ운영에 필요한 경우 지역주민, 관계 전문가 및 이용자 등의 의견을 수렴하기 위하여 자치운영위원회(이하 \"위원회\"라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 작은도서관을 설치ㆍ운영할 수 있는 주체. -/
abbrev mayOperate (state localGovernment corporation group individual : Prop) : Prop :=
  state ∨ localGovernment ∨ corporation ∨ group ∨ individual

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1항. 작은도서관 운영 실태조사 중 ‘매년’의 주기. -/
abbrev annual12p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제2항. 작은도서관 운영 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.SmallLibraries
