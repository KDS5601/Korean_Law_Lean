import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국민여가활성화기본법 -/

namespace KoreanLaw.Leisure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«여가» : LegalTerm .leisure :=
  ⟨"여가", "제3조제1호", "\"여가\"란 자유 시간 동안 행하는 강제되지 아니한 활동을 말하며 다음 각 호의 활동을 포함한다.\n가. 「문화예술진흥법」 제2조제1항제1호에 따른 문화예술\n나. 「문화산업진흥 기본법」 제2조에 따른 콘텐츠, 문화콘텐츠, 디지털콘텐츠, 디지털문화콘텐츠, 멀티미디어콘텐츠, 공공문화콘텐츠, 에듀테인먼트\n다. 「관광기본법」 제13조에 따른 국민관광\n라. 「국민체육진흥법」 제2조제1호 및 제3호에 따른 체육, 생활체육"⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«여가시설» : LegalTerm .leisure :=
  ⟨"여가시설", "제3조제2호", "\"여가시설\"이란 실내와 야외 그리고 사이버공간 등에서 문화예술, 관광, 체육, 자기계발, 사교, 놀이, 휴양, 오락 등을 목적으로 국민들이 여가활동을 할 때 지속적으로 사용하는 시설과 공간을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«여가교육» : LegalTerm .leisure :=
  ⟨"여가교육", "제3조제3호", "\"여가교육\"이란 여가활동, 여가시설 운용 및 관리, 여가프로그램 개발 및 보급, 여가사업 경영, 여가치유 등을 가능하게 하는 모든 형태의 교육을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«여가산업» : LegalTerm .leisure :=
  ⟨"여가산업", "제3조제4호", "\"여가산업\"이란 여가활동 상품 및 서비스의 개발, 제작, 전시, 제공 및 판매 등을 업으로 영위하는 것을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«여가전문인력» : LegalTerm .leisure :=
  ⟨"여가전문인력", "제3조제5호", "\"여가전문인력\"이란 여가교육, 여가 조사 및 연구, 여가시설 운용 및 관리, 여가프로그램 개발 및 보급, 여가산업 등에 종사하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 국가 및 지방자치단체의 책무. -/
abbrev leisurePolicy (state localGov improvesQualityOfLifePotential adopted implemented : Prop) : Prop :=
  (state ∨ localGov) → improvesQualityOfLifePotential ∧ adopted ∧ implemented

/-- 제7조제1항. 여가 활성화 기본계획 및 시행계획 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 여가 활성화 기본계획 및 시행계획 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제3항. 여가 활성화 기본계획 및 시행계획 중 주기 ‘매년’. -/
def intervalYears7p3 : Nat := 1

/-- 제14조. 사회적 약자의 여가활동 지원 중 수치 기준 ‘18세 미만’. -/
abbrev bound14 (age : Nat) : Prop := age < 18

end KoreanLaw.Leisure
