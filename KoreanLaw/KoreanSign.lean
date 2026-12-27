import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국수화언어법 -/

namespace KoreanLaw.KoreanSign

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«한국수어» : LegalTerm .koreanSign :=
  ⟨"한국수어", "제3조제1호", "\"한국수어\"란 대한민국 농문화 속에서 시각ㆍ동작 체계를 바탕으로 생겨난 고유한 형식의 언어를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«농인» : LegalTerm .koreanSign :=
  ⟨"농인", "제3조제2호", "\"농인\"이란 청각장애를 가진 사람으로서 농문화 속에서 한국수어를 일상어로 사용하는 사람을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«한국수어사용자» : LegalTerm .koreanSign :=
  ⟨"한국수어사용자", "제3조제3호", "\"한국수어사용자\"란 농인 외에 청각장애 또는 언어장애로 인하여 한국수어를 일상어로 사용하거나 보조적으로 사용하는 사람을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«농문화» : LegalTerm .koreanSign :=
  ⟨"농문화", "제3조제4호", "\"농문화\"란 농인으로서의 농정체성과 가치관을 기반으로 하는 생활양식의 총칭을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«농정체성» : LegalTerm .koreanSign :=
  ⟨"농정체성", "제3조제5호", "\"농정체성\"이란 농인으로서 가지는 자기동일성을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«수어통역» : LegalTerm .koreanSign :=
  ⟨"수어통역", "제3조제6호", "\"수어통역\"이란 한국수어를 국어로 변환하거나 국어를 한국수어로 변환하는 것을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«공공기관등» : LegalTerm .koreanSign :=
  ⟨"공공기관등", "제3조제7호", "\"공공기관등\"이란 국가, 지방자치단체 및 「공공기관의 운영에 관한 법률」에 따른 공공기관을 말한다."⟩

/-- 제16조제6항. 설치 선언. -/
def «설치».«수어통역센터» : Institution .koreanSign :=
  ⟨"수어통역센터", "제16조제6항", .optional, "국가와 지방자치단체는 「장애인복지법」 제58조제1항제2호에 따른 장애인 지역사회재활시설 중 수어통역센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 한국수어발전기본계획의 주기 및 전문가 심의. -/
abbrev plan (years : Nat) (expertReview adopted implemented : Prop) : Prop :=
  years = 5 ∧ expertReview ∧ adopted ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제6조제5항. 기본계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 3

/-- 제9조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 한국수어의 날 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.KoreanSign
