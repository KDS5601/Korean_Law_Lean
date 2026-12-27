import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업디자인진흥법 -/

namespace KoreanLaw.IndustrialDesign

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«산업디자인» : LegalTerm .industrialDesign :=
  ⟨"산업디자인", "제2조", "이 법에서 \"산업디자인\"이란 제품 및 서비스 등의 미적ㆍ기능적ㆍ경제적 가치를 최적화함으로써 생산자 및 소비자의 물질적ㆍ심리적 욕구를 충족시키기 위한 창작 및 개선 행위(창작ㆍ개선을 위한 기술개발행위를 포함한다)와 그 결과물을 말하며, 제품디자인ㆍ포장디자인ㆍ환경디자인ㆍ시각디자인ㆍ서비스디자인 등을 포함한다."⟩

/-- 제10조의3제1항. 설치 선언. -/
def «설치».«디자인분쟁조정위원회» : Institution .industrialDesign :=
  ⟨"디자인분쟁조정위원회", "제10조의3제1항", .qualified, "산업디자인과 관련된 분쟁을 조정하기 위하여 디자인분쟁조정위원회(이하 \"조정위원회\"라 한다)를 둔다. 다만, 산업재산권과 관련한 분쟁은 「발명진흥법」 제41조에 따른다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«한국디자인진흥원» : Institution .industrialDesign :=
  ⟨"한국디자인진흥원", "제11조제1항", .required, "산업디자인의 개발촉진 및 진흥을 위한 사업을 효율적이고 체계적으로 추진하기 위하여 한국디자인진흥원(이하 \"진흥원\"이라 한다)을 설립한다."⟩

/-- 제11조의2제1항. 설치 선언. -/
def «설치».«지역디자인센터» : Institution .industrialDesign :=
  ⟨"지역디자인센터", "제11조의2제1항", .optional, "시ㆍ도지사는 지역 디자인 특화사업ㆍ진흥사업ㆍ기반구축사업 등(이하 이 조에서 \"지역 디자인 사업\"이라 한다)을 수행하기 위하여 산업통상부장관과의 협의를 거쳐 인근 시ㆍ도지사와 공동 또는 단독으로 지역디자인센터를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제7항. 한국디자인진흥원의 명칭 및 유사 명칭 사용 제한. -/
abbrev reservedName (isInstitute sameName similarName : Prop) : Prop :=
  (sameName ∨ similarName) → isInstitute

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 산업디자인진흥종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제9조제3항. 산업디자인전문회사에 대한 지원 중 ‘14일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조의2제3항. 산업디자인 개발의 대가기준 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의3제2항. 분쟁조정위원회의 설치 중 ‘20명 이내’. -/
abbrev bound10s3p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조의3제3항. 분쟁조정위원회의 설치 중 ‘3개월 이내’. -/
abbrev bound10s3p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조의3제4항. 분쟁조정위원회의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의3제5항. 분쟁조정위원회의 설치 중 ‘15일 이내’. -/
abbrev bound10s3p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제13조제3항. 자료의 제공요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조. 벌칙 중 ‘1년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.IndustrialDesign
