import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 풍속영업의 규제에 관한 법률 -/

namespace KoreanLaw.PublicMorals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«풍속영업» : LegalTerm .publicMorals :=
  ⟨"풍속영업", "제2조", "이 법에서 “풍속영업”이란 다음 각 호의 어느 하나에 해당하는 영업을 말한다.\n1. 「게임산업진흥에 관한 법률」 제2조제6호에 따른 게임제공업 및 같은 법 제2조제8호에 따른 복합유통게임제공업\n2. 「영화 및 비디오물의 진흥에 관한 법률」 제2조제16호가목에 따른 비디오물감상실업\n3. 「음악산업진흥에 관한 법률」 제2조제13호에 따른 노래연습장업\n4. 「공중위생관리법」 제2조제1항제2호부터 제4호까지의 규정에 따른 숙박업, 목욕장업(沐浴場業), 이용업(理容業) 중 대통령령으로 정하는 것\n5. 「식품위생법」 제36조제1항제3호에 따른 식품접객업 중 대통령령으로 정하는 것\n6. 「체육시설의 설치ㆍ이용에 관한 법률」 제10조제1항제2호에 따른 무도학원업 및 무도장업\n7. 그 밖에 선량한 풍속을 해치거나 청소년의 건전한 성장을 저해할 우려가 있는 영업으로 대통령령으로 정하는 것"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 제3조 위반 시 경찰서장의 허가관청 통지와 국세청장 과세자료 통보. -/
abbrev violationReport (operator designatedWorker violated authorityNotified taxDataSent : Prop) :
    Prop :=
  (operator ∨ designatedWorker) ∧ violated → authorityNotified ∧ taxDataSent

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 풍속영업의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount10p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제10조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount10p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제12조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare12 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.PublicMorals
