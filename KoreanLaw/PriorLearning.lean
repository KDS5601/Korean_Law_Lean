import KoreanLaw.Core

/-! 공교육 정상화 촉진 및 선행교육 규제에 관한 특별법 -/

namespace KoreanLaw.PriorLearning

/-- 제8조제1항. 학교교육과정을 앞서는 과정의 운영 금지. 정규ㆍ방과후 과정에 적용하는 원칙. -/
abbrev curriculum (regularAhead afterSchoolAhead : Prop) : Prop :=
  ¬regularAhead ∧ ¬afterSchoolAhead

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 선행교육 및 선행학습 유발행위 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2제2항. 대학등의 입학전형 영향평가위원회 중 ‘1명 이상’. -/
abbrev bound10s2p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제11조제5항. 교육과정정상화심의위원회 중 ‘15명 이내’. -/
abbrev bound11p5 (people : Nat) : Prop :=
  people ≤ 15

/-- 제11조제6항. 교육과정정상화심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제5항. 시ㆍ도교육과정정상화심의위원회 중 ‘15명 이내’. -/
abbrev bound12p5 (people : Nat) : Prop :=
  people ≤ 15

/-- 제16조. 적용의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.PriorLearning
