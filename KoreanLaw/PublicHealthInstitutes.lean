import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보건환경연구원법 -/

namespace KoreanLaw.PublicHealthInstitutes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«보건환경연구원» : Institution .publicHealthInstitutes :=
  ⟨"보건환경연구원", "제2조제1항", .required, "보건환경연구원(이하 “연구원”이라 한다)은 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도에 설치한다."⟩

/-- 제3조. 설치 선언. -/
def «설치».«연구원의 지원» : Institution .publicHealthInstitutes :=
  ⟨"연구원의 지원", "제3조", .optional, "특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다)는 해당 관할구역의 인구수, 업무량, 지역적 여건 등을 고려하여 필요하다고 인정하면 해당 지방자치단체의 조례로 연구원의 지원(支院)을 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 인구·업무량·지역 여건 등 검토 후 시도지사의 연구원 지원 설치 재량. -/
abbrev branch (needAfterReview mayEstablishByOrdinance : Prop) : Prop :=
  needAfterReview → mayEstablishByOrdinance

/-- 제6조제1항. 보건환경연구원의 원장 수와 필요한 공무원 배치. -/
abbrev staff (requiredOfficials : Prop) (directors : Nat) : Prop :=
  directors = 1 ∧ requiredOfficials

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.PublicHealthInstitutes
