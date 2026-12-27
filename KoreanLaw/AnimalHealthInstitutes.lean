import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 동물위생시험소법 -/

namespace KoreanLaw.AnimalHealthInstitutes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«동물위생시험소» : Institution .animalHealthInstitutes :=
  ⟨"동물위생시험소", "제2조제1항", .optional, "특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 \"시ㆍ도\"라 한다)에 동물위생시험소(이하 \"시험소\"라 한다)를 설치할 수 있다."⟩

/-- 제3조. 설치 선언. -/
def «설치».«시험소의 지소» : Institution .animalHealthInstitutes :=
  ⟨"시험소의 지소", "제3조", .optional, "특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 \"시ㆍ도지사\"라 한다)는 그 관할구역의 가축 사육두수ㆍ업무량ㆍ지역적 여건 등을 고려하여 필요하다고 인정할 때에는 해당 시ㆍ도의 조례로 시험소의 지소를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 사육두수·업무량·지역 여건 등 고려 후 시도지사의 조례에 따른 시험소 지소 설치 재량. -/
abbrev branch (necessityRecognized mayEstablishByOrdinance : Prop) : Prop :=
  necessityRecognized → mayEstablishByOrdinance

/-- 제6조제1항. 시험소의 소장 수와 필요한 공무원 배치. -/
abbrev staff (officials : Prop) (directors : Nat) : Prop :=
  directors = 1 ∧ officials

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 소장 등 중 ‘8년 이상’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≥ 8

/-- 제11조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.AnimalHealthInstitutes
