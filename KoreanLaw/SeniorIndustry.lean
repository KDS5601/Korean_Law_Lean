import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고령친화산업 진흥법 -/

namespace KoreanLaw.SeniorIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«고령친화제품등» : LegalTerm .seniorIndustry :=
  ⟨"고령친화제품등", "제2조제1호", "“고령친화제품등”이라 함은 노인을 주요 수요자로 하는 제품 또는 서비스로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 노인이 주로 사용하거나 착용하는 용구ㆍ용품 또는 의료기기\n나. 노인이 주로 거주 또는 이용하는 주택 그 밖의 시설\n다. 노인요양 서비스\n라. 노인을 위한 금융ㆍ자산관리 서비스\n마. 노인을 위한 정보기기 및 서비스\n바. 노인을 위한 여가ㆍ관광ㆍ문화 또는 건강지원서비스\n사. 노인에게 적합한 농업용품 또는 영농지원서비스\n아. 그 밖에 노인을 대상으로 개발되는 제품 또는 서비스로서 대통령령이 정하는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«고령친화산업» : LegalTerm .seniorIndustry :=
  ⟨"고령친화산업", "제2조제2호", "“고령친화산업”이라 함은 고령친화제품등을 연구ㆍ개발ㆍ제조ㆍ건축ㆍ제공ㆍ유통 또는 판매하는 업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«고령친화사업자» : LegalTerm .seniorIndustry :=
  ⟨"고령친화사업자", "제2조제3호", "“고령친화사업자”라 함은 고령친화산업을 영위하는 사업자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관계중앙행정기관» : LegalTerm .seniorIndustry :=
  ⟨"관계중앙행정기관", "제2조제4호", "“관계중앙행정기관”이란 고령친화제품등을 관장하는 중앙행정기관으로서 재정경제부ㆍ과학기술정보통신부ㆍ문화체육관광부ㆍ농림축산식품부ㆍ산업통상부ㆍ보건복지부ㆍ고용노동부ㆍ국토교통부 그 밖에 대통령령으로 정하는 중앙행정기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제2항. 제1항 지정취소 시 관련 중앙행정기관장과 지자체장 통보. -/
abbrev cancellation (revoked centralHeadsInformed localHeadsInformed : Prop) : Prop :=
  revoked → centralHeadsInformed ∧ localHeadsInformed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 고령친화산업발전계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제13조제1항. 우수제품의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SeniorIndustry
