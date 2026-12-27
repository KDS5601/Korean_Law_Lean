import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 점자법 -/

namespace KoreanLaw.Braille

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«점자» : LegalTerm .braille :=
  ⟨"점자", "제3조제1호", "“점자”란 시각장애인이 촉각을 활용하여 스스로 읽고 쓸 수 있도록 튀어나온 점을 일정한 방식으로 조합한 표기문자를 말한다. 이 경우 도형ㆍ그림 등을 촉각으로 인지할 수 있도록 제작된 촉각자료를 포함한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«전자점자» : LegalTerm .braille :=
  ⟨"전자점자", "제3조제2호", "“전자점자”란 점자정보단말기 등에서 활용 가능하도록 전자적으로 생성된 점자를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«시각장애인» : LegalTerm .braille :=
  ⟨"시각장애인", "제3조제3호", "“시각장애인”이란 「장애인복지법」 제2조제2항에 따른 시각장애인을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«점역» : LegalTerm .braille :=
  ⟨"점역", "제3조제4호", "“점역”이란 일반활자, 표, 그림, 기호 등을 점자로 변환하는 행위 등을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«교정» : LegalTerm .braille :=
  ⟨"교정", "제3조제5호", "“교정”이란 점역본과 원본을 대조하여 오기ㆍ왜곡ㆍ첨가ㆍ누락된 내용 또는 점자규정상의 오류를 바로잡는 행위 등을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«점자규정» : LegalTerm .braille :=
  ⟨"점자규정", "제3조제6호", "“점자규정”이란 한글 자모, 약자, 약어, 수학ㆍ과학ㆍ컴퓨터, 음악 등의 분야에서 사용하는 각종 기호, 외국어, 문장부호 표기 등 점자의 사용에 있어서 필요한 규정을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«공공기관등» : LegalTerm .braille :=
  ⟨"공공기관등", "제3조제7호", "“공공기관등”이란 국가, 지방자치단체, 「공공기관의 운영에 관한 법률」에 따른 공공기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조의2제1항. 시각장애인의 요구 시 동일한 내용의 일반 또는 전자점자 문서 제공. -/
abbrev accessibleCopy (requested sameContent embossed electronic : Prop) : Prop :=
  requested → sameContent ∧ (embossed ∨ electronic)

/-- 제12조의2제2항. 연간 점자 문서 요구 현황과 제공 실적의 다음 해 1월 31일까지 정보통신망 공개. -/
abbrev publication (requests results online byNextJanuaryEnd : Prop) : Prop :=
  requests ∧ results ∧ online ∧ byNextJanuaryEnd

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 점자발전기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 점자발전기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제2항. 연도별 시행계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 실태 조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 한글 점자의 날 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.Braille
