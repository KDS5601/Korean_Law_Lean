import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 상법시행법 -/

namespace KoreanLaw.CommercialEnactment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조. 정의 선언. -/
def «정의».«상법» : LegalTerm .commercialEnactment :=
  ⟨"상법", "제1조", "본법에서 상법이라 함은 1962년 법률 제천호로 제정된 상법을 말하며 구법이라 함은 조선민사령 제1조에 의하여 의용된 상법, 유한회사법, 상법시행법과 상법중개정법률시행법을 말한다."⟩

/-- 제1조. 정의 선언. -/
def «정의».«구법» : LegalTerm .commercialEnactment :=
  ⟨"구법", "제1조", "본법에서 상법이라 함은 1962년 법률 제천호로 제정된 상법을 말하며 구법이라 함은 조선민사령 제1조에 의하여 의용된 상법, 유한회사법, 상법시행법과 상법중개정법률시행법을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 상법 시행일부터 신규 등기사항 등기. -/
abbrev registration (existingStockCompany newEntriesRegistered : Prop) (months : Nat) : Prop :=
  existingStockCompany → newEntriesRegistered ∧ months ≤ 6

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제4항. 주식회사의 등기 중 ‘5만원 이하’(원 단위). -/
abbrev amount11p4 (won : Nat) : Prop :=
  won ≤ 50000

/-- 제16조제2항. 주식의 금액, 주식의 병합 중 ‘5백원 미만’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won < 500

/-- 제16조제2항. 주식의 금액, 주식의 병합 중 ‘5백원이상’(원 단위). -/
abbrev amount16p2n2 (won : Nat) : Prop :=
  won ≥ 500

/-- 제23조제1항제2호. 총회의 결의 중 ‘매년’의 주기. -/
abbrev annual23p1i2 (years : Nat) : Prop :=
  years = 1

/-- 제59조제3항. 외국회사의 등기 중 ‘5만원 이하’(원 단위). -/
abbrev amount59p3 (won : Nat) : Prop :=
  won ≤ 50000

end KoreanLaw.CommercialEnactment
