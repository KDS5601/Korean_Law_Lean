import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인문학 및 인문정신문화의 진흥에 관한 법률 -/

namespace KoreanLaw.Humanities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«인문» : LegalTerm .humanities :=
  ⟨"인문", "제3조제1호", "“인문”이란 인간과 인간의 근원문제 및 인간의 사상과 문화를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«인문학» : LegalTerm .humanities :=
  ⟨"인문학", "제3조제2호", "“인문학”이란 인문에 관하여 탐구하는 학문으로서 언어학ㆍ문학ㆍ역사학ㆍ철학ㆍ종교학 등의 학문과 직관ㆍ체험ㆍ표현ㆍ이해ㆍ해석 등 인문학적 방법론을 수용하는 제반 학문 및 이에 기반을 둔 융복합 학문 등 관련 학문분야를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«인문정신문화» : LegalTerm .humanities :=
  ⟨"인문정신문화", "제3조제3호", "“인문정신문화”란 인문에 기반을 둔 정신적인 가치를 지향하는 활동 및 유형ㆍ무형의 문화적 산물을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«인문학 및 인문정신문화 진흥심의회» : Institution .humanities :=
  ⟨"인문학 및 인문정신문화 진흥심의회", "제6조제1항", .required, "인문학 및 인문정신문화 진흥에 관한 주요 사항을 심의하기 위하여 교육부장관과 문화체육관광부장관 소속으로 인문학 및 인문정신문화 진흥심의회(이하 “심의회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 심의회의 구성 및 운영. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 심의회의 구성 및 운영 중 ‘20명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제9조제2항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle9p2 (years : Nat) : Prop :=
  years = 5

/-- 제9조제3항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems9p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제10조제1항. 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조. 자료제출 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.Humanities
