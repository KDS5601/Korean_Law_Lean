import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 우주손해배상법 -/

namespace KoreanLaw.SpaceDamages

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«우주물체» : LegalTerm .spaceDamages :=
  ⟨"우주물체", "제2조제1호", "“우주물체”란 「우주개발진흥법」 제2조제3호에 따른 우주물체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«우주물체 발사자» : LegalTerm .spaceDamages :=
  ⟨"우주물체 발사자", "제2조제2호", "“우주물체 발사자”란 「우주개발진흥법」제8조에 따라 우주물체를 예비등록 또는 등록한 자나 같은 법 제11조에 따라 우주발사체 발사허가를 받은 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«우주물체 발사» : LegalTerm .spaceDamages :=
  ⟨"우주물체 발사", "제2조제3호", "“우주물체 발사”란 「우주개발진흥법」제11조제1항에 따라 허가를 받은 자가 우주물체를 발사하는 것을 말하며, 발사준비ㆍ시험발사 및 성공하지 못한 발사를 포함한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«우주손해» : LegalTerm .spaceDamages :=
  ⟨"우주손해", "제2조제4호", "“우주손해”란 우주물체의 발사ㆍ운용 등으로 인하여 발생된 제3자의 사망ㆍ부상 및 건강의 손상과 같은 인적 손해와 재산의 파괴ㆍ훼손ㆍ망실과 같은 물적 손해를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 우주손해 발생일부터 청구권 행사 제한. -/
abbrev limitation (spaceDamage mayExercise : Prop) (years : Nat) : Prop :=
  spaceDamage ∧ 3 ≤ years → ¬mayExercise

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 권리행사의 기간 중 ‘1년 이내’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조. 규제의 재검토 중 ‘2년마다’. -/
abbrev cycle9 (years : Nat) : Prop :=
  years = 2

end KoreanLaw.SpaceDamages
