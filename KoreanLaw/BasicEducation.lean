import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기초학력 보장법 -/

namespace KoreanLaw.BasicEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기초학력» : LegalTerm .basicEducation :=
  ⟨"기초학력", "제2조제1호", "\"기초학력\"이란 「초ㆍ중등교육법」 제2조에 따른 학교(이하 \"학교\"라 한다)의 학생이 대통령령으로 정하는 바에 따라 학교 교육과정을 통하여 갖추어야 하는 최소한의 성취기준을 충족하는 학력을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학습지원대상학생» : LegalTerm .basicEducation :=
  ⟨"학습지원대상학생", "제2조제2호", "\"학습지원대상학생\"이란 학교의 장이 기초학력을 갖추지 못하였다고 판단하여 제8조제1항에 따라 선정한 학생을 말한다. 다만, 「장애인 등에 대한 특수교육법」 제15조에 따라 학습장애를 지닌 특수교육대상자로 선정된 학생은 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«학습지원교육» : LegalTerm .basicEducation :=
  ⟨"학습지원교육", "제2조제3호", "\"학습지원교육\"이란 학습지원대상학생에게 개인의 상황과 특성에 맞는 내용과 방법으로 실시하는 맞춤형 교육을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«기초학력 보장위원회» : Institution .basicEducation :=
  ⟨"기초학력 보장위원회", "제6조제1항", .required, "기초학력 보장에 관한 다음 각 호의 사항을 심의하기 위하여 교육부장관 소속으로 기초학력 보장위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 종합계획의 수립\n2. 시행계획의 추진실적 평가\n3. 기초학력 보장 관련 제도 개선\n4. 기초학력 보장과 관련된 각종 조사ㆍ연구 및 정책의 분석ㆍ평가\n5. 그 밖에 기초학력 보장을 위하여 필요한 사항으로서 위원장이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기초학력 보장 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기초학력 보장 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 기초학력 보장 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 기초학력 보장위원회의 설치 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 기초학력지원센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.BasicEducation
