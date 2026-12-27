import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 독도의용수비대 지원법 -/

namespace KoreanLaw.DokdoVolunteers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«독도의용수비대» : LegalTerm .dokdoVolunteers :=
  ⟨"독도의용수비대", "제2조제1호", "“독도의용수비대”란 울릉도 주민으로서 우리의 영토인 독도를 일본의 침탈로부터 수호하기 위하여 1953년 4월 20일 독도에 상륙하여 1956년 12월 30일 국립경찰에 수비업무와 장비 전부를 인계할 때까지 활동한 33명의 의용수비대원이 결성한 단체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유족등» : LegalTerm .dokdoVolunteers :=
  ⟨"유족등", "제2조제2호", "“유족등”이란 독도의용수비대의 대원의 유족 또는 가족 중 「국가유공자 등 예우 및 지원에 관한 법률」 제5조에 따른 유족이나 가족의 범위에 해당하는 사람을 말한다."⟩

/-- 제6조제2항. 정의 선언. -/
def «정의».«기념관 자료» : LegalTerm .dokdoVolunteers :=
  ⟨"기념관 자료", "제6조제2항", "제1항제2호 및 제3호에서 “기념관 자료”란 독도와 독도의용수비대의 역사적 기록을 실증(實證)하기 위하여 기념사업회가 수집ㆍ보존ㆍ관리 및 전시하는 자료로서 실증적ㆍ역사적 가치가 있는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제3항. 이사장 호선과 이사회 소집·의장 직무, 재적이사 기준 소집 요구에 따른 즉시 소집. -/
abbrev board (electedAmongDirectors convenes presides promptlyCalled : Prop) (directors requesting :
    Nat) : Prop :=
  (electedAmongDirectors ∧ convenes ∧ presides) ∧ (directors > 0 ∧ 3 * requesting ≥
    directors → promptlyCalled)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 임원 중 ‘11명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제10조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio11p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제19조. 결산보고 중 ‘60일 이내’. -/
abbrev bound19 (days : Nat) : Prop :=
  days ≤ 60

end KoreanLaw.DokdoVolunteers
