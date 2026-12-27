import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대한민국국기법 -/

namespace KoreanLaw.NationalFlag

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .nationalFlag :=
  ⟨"공공기관", "제2조", "이 법에서 “공공기관”이라 함은 다음 각 호의 어느 하나에 해당하는 기관ㆍ법인 또는 단체를 말한다.\n1. 「공공기관의 운영에 관한 법률」 제4조에 따른 기관\n2. 그 밖에 대통령령이 정하는 기관ㆍ법인 또는 단체"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 제1항에도 불구하고 가능한 국기 상시 게양. -/
abbrev display (permittedEveryDay : Prop) (hours : Nat) : Prop :=
  hours = 24 → permittedEveryDay

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.NationalFlag
