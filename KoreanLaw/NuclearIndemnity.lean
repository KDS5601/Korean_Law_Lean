import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 원자력손해배상 보상계약에 관한 법률 -/

namespace KoreanLaw.NuclearIndemnity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«원자로의 운전등» : LegalTerm .nuclearIndemnity :=
  ⟨"원자로의 운전등", "제2조제1호", "“원자로의 운전등”이란 「원자력 손해배상법」(이하 “배상법”이라 한다) 제2조제1항제1호에 따른 원자로의 운전등을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«원자력손해» : LegalTerm .nuclearIndemnity :=
  ⟨"원자력손해", "제2조제2호", "“원자력손해”란 배상법 제2조제1항제2호에 따른 원자력손해를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«원자력사업자» : LegalTerm .nuclearIndemnity :=
  ⟨"원자력사업자", "제2조제3호", "“원자력사업자”란 배상법 제2조제1항제3호에 따른 원자력사업자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«손해배상조치» : LegalTerm .nuclearIndemnity :=
  ⟨"손해배상조치", "제2조제4호", "“손해배상조치”란 배상법 제5조에 따른 손해배상조치를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«배상조치액» : LegalTerm .nuclearIndemnity :=
  ⟨"배상조치액", "제2조제5호", "“배상조치액”이란 배상법 제6조제1항에 따른 배상조치액을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보험계약» : LegalTerm .nuclearIndemnity :=
  ⟨"보험계약", "제2조제6호", "“보험계약”이란 배상법 제7조제1항에 따른 원자력손해배상 책임보험계약을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조. 권리행사 가능일부터 보상금 소멸시효. -/
abbrev limitation (unexercisedSinceAvailable extinguished : Prop) (years : Nat) : Prop :=
  unexercisedSinceAvailable ∧ 2 ≤ years → extinguished

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 보상손실 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조. 보상금의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항. 보상계약의 해지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제2항. 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.NuclearIndemnity
