import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소규모 공공시설 안전관리 등에 관한 법률 -/

namespace KoreanLaw.SmallPublicFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소규모 공공시설» : LegalTerm .smallPublicFacilities :=
  ⟨"소규모 공공시설", "제2조제1호", "\"소규모 공공시설\"이란 「도로법」, 「하천법」 등 다른 법률에 따라 관리되지 아니하는 소교량, 세천, 취입보, 낙차공 등 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재해» : LegalTerm .smallPublicFacilities :=
  ⟨"재해", "제2조제2호", "\"재해\"란 「재난 및 안전관리 기본법」 제3조제1호가목의 재난으로 발생한 피해를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소규모 위험시설» : LegalTerm .smallPublicFacilities :=
  ⟨"소규모 위험시설", "제2조제3호", "\"소규모 위험시설\"이란 소규모 공공시설 중 재해 위험성이 높아 피해가 우려되는 시설로서 제7조에 따라 지정ㆍ고시한 시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«위험도 평가» : LegalTerm .smallPublicFacilities :=
  ⟨"위험도 평가", "제2조제4호", "\"위험도 평가\"란 소규모 공공시설에 대하여 사회적ㆍ지리적 여건, 재해위험 요인 및 피해예상 규모, 재해발생 이력 등을 분석하기 위하여 경험과 기술을 갖춘 자가 육안 또는 기술적 검사를 실시하고 정량(定量)ㆍ정성(定性)적으로 위험도를 분석ㆍ예측하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관리청» : LegalTerm .smallPublicFacilities :=
  ⟨"관리청", "제2조제5호", "\"관리청\"이란 소규모 공공시설을 관리하고 있는 특별자치시장ㆍ시장(「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제11조제1항에 따른 행정시의 시장을 포함한다. 이하 같다)ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«사업시행자» : LegalTerm .smallPublicFacilities :=
  ⟨"사업시행자", "제2조제6호", "\"사업시행자\"란 관리청, 제12조에 따라 관리청의 허가를 받은 자 또는 관리청으로부터 사업을 도급 받은 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 소규모 위험시설 지정 시 위험도 평가와 재해 위험 급박 예외. -/
abbrev designation (designating imminentDisaster assessed : Prop) : Prop :=
  designating ∧ ¬imminentDisaster → assessed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 소규모 위험시설 정비 중기계획 중 ‘5년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 5

/-- 제13조제4항. 다른 법률에 따른 인가ㆍ허가 등의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제2항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제22조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare22 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.SmallPublicFacilities
