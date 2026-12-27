import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 성균관ㆍ향교ㆍ서원전통문화의 계승ㆍ발전 및 지원에 관한 법률 -/

namespace KoreanLaw.ConfucianHeritage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«성균관» : LegalTerm .confucianHeritage :=
  ⟨"성균관", "제2조제1호", "\"성균관\"이란 고려와 조선시대에 설립되어 유학을 보급하고, 관료를 양성하던 국립대학 성격의 국가 교육기관을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«향교» : LegalTerm .confucianHeritage :=
  ⟨"향교", "제2조제2호", "\"향교\"란 고려와 조선시대에 유학을 교육하기 위하여 지방에 설립한 관학교육기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«서원» : LegalTerm .confucianHeritage :=
  ⟨"서원", "제2조제3호", "\"서원\"이란 조선시대에 선현에 제사를 지내고 유생들을 교육하기 위하여 설립한 사설교육기관을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«성균관ㆍ향교ㆍ서원전통문화» : LegalTerm .confucianHeritage :=
  ⟨"성균관ㆍ향교ㆍ서원전통문화", "제2조제4호", "\"성균관ㆍ향교ㆍ서원전통문화\"란 성균관, 향교 및 서원을 중심으로 형성된 유형의 문화유산과 이에 따라 여러 세대에 걸쳐 전승되어 온 무형의 문화유산을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 성균관ㆍ향교ㆍ서원 전통문화 계승ㆍ발전 노력. -/
abbrev efforts (stateEfforts localEfforts : Prop) : Prop :=
  stateEfforts ∧ localEfforts

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 종합계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제4항. 종합계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.ConfucianHeritage
