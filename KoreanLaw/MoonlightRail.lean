import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 달빛철도 건설을 위한 특별법 -/

namespace KoreanLaw.MoonlightRail

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«달빛철도» : LegalTerm .moonlightRail :=
  ⟨"달빛철도", "제2조제1호", "“달빛철도”란 전남광주통합특별시와 대구광역시를 잇기 위하여 건설되는 「철도의 건설 및 철도시설 유지관리에 관한 법률」 제2조제4호에 따른 일반철도를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«달빛철도 건설사업» : LegalTerm .moonlightRail :=
  ⟨"달빛철도 건설사업", "제2조제2호", "“달빛철도 건설사업”이란 달빛철도 건설을 위한 다음 각 목의 사업을 말한다.\n가. 「철도의 건설 및 철도시설 유지관리에 관한 법률」 제2조제6호 각 목의 시설 건설사업\n나. 「철도의 건설 및 철도시설 유지관리에 관한 법률」 제2조제6호 각 목의 시설 건설사업으로 인하여 주거지를 상실하는 자를 위한 주거시설 등 생활편익시설의 기반조성사업\n다. 「철도의 건설 및 철도시설 유지관리에 관한 법률」 제15조제1항에 따라 설치하는 공공시설ㆍ군사시설 또는 공용건축물(철도시설은 제외한다)의 건설사업\n라. 건설된 철도시설의 토지등(「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」 제2조제1호에 따른 토지등을 말한다)을 취득하거나 그 사용권원(使用權原)을 확보하는 사업\n마. 그 밖에 철도 건설과 관련한 시설의 조성 등 대통령령으로 정하는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제1항. 달빛철도 건설사업 시행자와 민간투자법 적용 시 시행자. -/
abbrev implementer (privateInvestment state localGov railAuthority designatedByAct : Prop) : Prop :=
  (¬privateInvestment → state ∨ localGov ∨ railAuthority) ∧ (privateInvestment → designatedByAct)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제16조제1항. 승인의 취소 및 공사의 중지 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제20조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare20 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제21조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.MoonlightRail
