import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 극지활동 진흥법 -/

namespace KoreanLaw.PolarActivities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«남극» : LegalTerm .polarActivities :=
  ⟨"남극", "제3조제1호", "“남극”이란 남위 60도 이남의 육지ㆍ빙붕(氷棚: 육상의 얼음과 연결되어 바다에 떠 있는 규모가 큰 얼음덩어리를 말한다. 이하 같다) 및 수역과 그 상공을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«북극» : LegalTerm .polarActivities :=
  ⟨"북극", "제3조제2호", "“북극”이란 북위 66도 30분 이북의 육지ㆍ빙붕 및 수역과 그 상공을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«극지» : LegalTerm .polarActivities :=
  ⟨"극지", "제3조제3호", "“극지”란 남극과 북극을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«극지환경» : LegalTerm .polarActivities :=
  ⟨"극지환경", "제3조제4호", "“극지환경”이란 극지의 모든 생물과 이들을 둘러싸고 있는 비생물적인 것을 포함한 자연의 상태(생태계 및 자연경관을 포함한다)를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«극지자원» : LegalTerm .polarActivities :=
  ⟨"극지자원", "제3조제5호", "“극지자원”이란 극지에 있는 개발ㆍ이용이 가능한 생명자원ㆍ광물자원ㆍ에너지ㆍ관광자원 및 공간자원 등 국가경제와 국민생활에 유용한 자원을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«극지활동» : LegalTerm .polarActivities :=
  ⟨"극지활동", "제3조제6호", "“극지활동”이란 극지환경 및 극지자원의 관리ㆍ보전ㆍ개발ㆍ이용과 관련된 활동을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제1항. 극지환경 오염 방지 노력 의무. -/
abbrev pollution (polarActivity effortsToAvoidPollution : Prop) : Prop :=
  polarActivity → effortsToAvoidPollution

/-- 제7조제3항. 실태조사. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 극지활동진흥기본계획 및 극지활동진흥시행계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 극지활동진흥기본계획 및 극지활동진흥시행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제4항. 극지활동진흥기본계획 및 극지활동진흥시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p4 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제2항. 극지통합정보시스템의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.PolarActivities
