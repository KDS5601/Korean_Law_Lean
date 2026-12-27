import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시형소공인 지원에 관한 특별법 -/

namespace KoreanLaw.UrbanMakers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도시형소공인» : LegalTerm .urbanMakers :=
  ⟨"도시형소공인", "제2조제1호", "“도시형소공인”이란 다음 각 목의 요건을 모두 갖춘 자를 말한다.\n가. 「소상공인기본법」 제2조에 따른 소상공인일 것\n나. 노동집약도가 높고 숙련기술을 기반으로 하며 일정지역에 집적하는 특성이 있는 제조업으로서 대통령령으로 정하는 업종을 주된 사업으로 영위할 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도시형소공인 집적지구» : LegalTerm .urbanMakers :=
  ⟨"도시형소공인 집적지구", "제2조제2호", "“도시형소공인 집적지구”란 행정구역별로 구분하여 대통령령으로 정하는 수 이상의 도시형소공인의 사업장(기계ㆍ장치 등 제조시설이 포함된 경우에 한정한다)이 집적된 지역으로서 제15조에 따라 지정된 지역을 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«도시형소공인 지원센터» : Institution .urbanMakers :=
  ⟨"도시형소공인 지원센터", "제18조제1항", .optional, "중소벤처기업부장관은 도시형소공인의 발전과 기술정보의 제공 등에 필요한 업무를 지원하기 위하여 도시형소공인 지원센터(이하 이 조에서 “지원센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제3항. 종합계획 수립·변경 전 관계 중앙행정기관장·시도지사 의견 청취와 경미한 변경 예외. -/
abbrev planConsultation (adopting revising minorRevision agenciesHeard governorsHeard : Prop) : Prop
    :=
  adopting ∨ (revising ∧ ¬minorRevision) → agenciesHeard ∧ governorsHeard

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 도시형소공인 지원 종합계획의 수립 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 도시형소공인 지원 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 도시형소공인 지원 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 도시형소공인 지원 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 실태조사 및 통계작성 등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 실태조사 및 통계작성 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 기술교육훈련기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조. 기술교육훈련기관의 지정해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항. 도시형소공인 집적지구 금융지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.UrbanMakers
