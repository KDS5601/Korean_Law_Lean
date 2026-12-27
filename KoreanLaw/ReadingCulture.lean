import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 독서문화진흥법 -/

namespace KoreanLaw.ReadingCulture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«독서 문화» : LegalTerm .readingCulture :=
  ⟨"독서 문화", "제2조제1호", "\"독서 문화\"란 문자를 사용하여 표현된 것을 읽고 쓰는 활동을 중심으로 하여 이루어지는 정신적인 문화 활동과 그 문화적 소산을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«독서 자료» : LegalTerm .readingCulture :=
  ⟨"독서 자료", "제2조제2호", "\"독서 자료\"란 문자를 사용하여 표현된 도서ㆍ연속간행물 등 인쇄 자료, 시청각 자료, 전자 자료 및 장애인을 위한 특수 자료 등 독서 활동에 필요한 자료를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«독서소외인» : LegalTerm .readingCulture :=
  ⟨"독서소외인", "제2조제3호", "\"독서소외인\"이란 시각 장애, 노령화 등의 신체적 장애 또는 경제적ㆍ사회적ㆍ지리적 제약 등으로 독서 문화에서 소외되어 있거나 독서 자료의 이용이 어려운 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«학교» : LegalTerm .readingCulture :=
  ⟨"학교", "제2조제4호", "\"학교\"란 「초ㆍ중등교육법」에 따른 학교를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 독서 문화 진흥 기본 계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 독서 문화 진흥 기본 계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제9조제2항. 지역의 독서 문화 진흥 중 ‘1회 이상’. -/
abbrev bound9p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제9조제2항. 지역의 독서 문화 진흥 중 ‘매년’의 주기. -/
abbrev annual9p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조제5항. 학교의 독서 문화 진흥 중 ‘1명 이상’. -/
abbrev bound10p5 (people : Nat) : Prop :=
  people ≥ 1

/-- 제15조. 연차 보고 중 ‘매년’의 주기. -/
abbrev annual15 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.ReadingCulture
