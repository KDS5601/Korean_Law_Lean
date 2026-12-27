import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기상관측표준화법 -/

namespace KoreanLaw.WeatherObservation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제2항제1호. 정의 선언. -/
def «정의».«기상관측의 표준화» : LegalTerm .weatherObservation :=
  ⟨"기상관측의 표준화", "제2조제2항제1호", "\"기상관측의 표준화\"란 기상관측업무를 수행하는 방식ㆍ기준, 기상관측환경 및 기상관측자료 등의 표준화를 말한다."⟩

/-- 제2조제2항제2호. 정의 선언. -/
def «정의».«기상관측업무» : LegalTerm .weatherObservation :=
  ⟨"기상관측업무", "제2조제2항제2호", "\"기상관측업무\"란 기상관측과 그 부대업무를 말한다."⟩

/-- 제2조제2항제3호. 정의 선언. -/
def «정의».«관측시설» : LegalTerm .weatherObservation :=
  ⟨"관측시설", "제2조제2항제3호", "\"관측시설\"이란 기상관측업무를 수행하는 데에 필요한 기상시설을 말한다."⟩

/-- 제2조제2항제4호. 정의 선언. -/
def «정의».«기상관측환경» : LegalTerm .weatherObservation :=
  ⟨"기상관측환경", "제2조제2항제4호", "\"기상관측환경\"이란 기상관측장비의 설치위치, 설치조건과 그 밖에 기상관측을 할 때 기상관측장비에 영향을 주는 주위 환경을 말한다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«기상관측표준화위원회» : Institution .weatherObservation :=
  ⟨"기상관측표준화위원회", "제20조제1항", .required, "기상관측의 표준화에 관한 중요 사항을 심의하기 위하여 기상청장 소속으로 기상관측표준화위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제21조제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .weatherObservation :=
  ⟨"실무위원회", "제21조제5항", .required, "위원회의 회의에 부칠 안건에 관한 전문적인 검토 및 사전 조정을 위하여 실무위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조의2제4항. 관측기관의 형식승인 또는 변경승인 없는 기상측기 사용 금지와 제1항 단서 예외. -/
abbrev instrument (requisiteApproval exceptionInParaOne used : Prop) : Prop :=
  ¬requisiteApproval ∧ ¬exceptionInParaOne → ¬used

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제3조제2항. 적용대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 기상관측망 구축 및 관리계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 기상관측망 구축 및 관리계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 기상관측망 구축 및 관리계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual8p3 (years : Nat) : Prop :=
  years = 1

/-- 제12조의3제1항. 형식승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의4제1항. 형식승인대행기관의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems12s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제12조의5제1항. 형식승인대행기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조의5제1항. 형식승인대행기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound12s5p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조의5제1항제5호. 형식승인대행기관의 지정 취소 등 중 ‘1년 이상’. -/
abbrev bound12s5p1i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조제6항. 검정대행기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제6항. 검정대행기관의 지정 등 중 ‘3개월 이내’. -/
abbrev bound14p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조제1항. 검정대행기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 검정대행기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound15p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항. 최적 환경의 관측시설 설치를 위한 관계기관의 협조 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조제2항. 최적 환경의 관측시설 설치를 위한 관계기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항. 위원회의 구성 중 ‘20명 이내’. -/
abbrev bound21p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제22조의2. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조. 시정 권고 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item2s2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조제1항. 시설개선 요청에 따르지 아니한 경우의 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.WeatherObservation
