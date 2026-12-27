import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 구강보건법 -/

namespace KoreanLaw.OralHealth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«구강보건사업» : LegalTerm .oralHealth :=
  ⟨"구강보건사업", "제2조제1호", "\"구강보건사업\"이란 구강질환의 예방ㆍ진단, 구강건강에 관한 교육ㆍ관리 등을 함으로써 국민의 구강건강을 유지ㆍ증진시키는 사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수돗물불소농도조정사업» : LegalTerm .oralHealth :=
  ⟨"수돗물불소농도조정사업", "제2조제2호", "\"수돗물불소농도조정사업\"이란 치아우식증(충치)의 발생을 예방하기 위하여 상수도 정수장 또는 수돗물 저장소에서 불소화합물 첨가시설을 이용하여 수돗물의 불소농도를 적정수준으로 유지ㆍ조정하는 사업 또는 이와 관련되는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«초등학생 치과주치의사업» : LegalTerm .oralHealth :=
  ⟨"초등학생 치과주치의사업", "제2조제4호", "\"초등학생 치과주치의사업\"이란 초등학생의 구강건강관리를 위하여 구강검사, 구강질환 예방진료, 구강보건교육 등을 지원하는 사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제1항. 구강보건의 날 중 ‘매년’의 주기. -/
abbrev annual4s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 구강보건사업기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제1항. 구강보건사업 세부계획 및 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 구강보건사업 세부계획 및 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 구강건강실태조사 중 ‘3년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 3

/-- 제9조제2항. 구강건강실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.OralHealth
