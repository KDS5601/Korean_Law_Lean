import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인공조명에 의한 빛공해 방지법 -/

namespace KoreanLaw.LightPollution

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인공조명에 의한 빛공해» : LegalTerm .lightPollution :=
  ⟨"인공조명에 의한 빛공해", "제2조제1호", "“인공조명에 의한 빛공해”(이하 “빛공해”라 한다)란 인공조명의 부적절한 사용으로 인한 과도한 빛 또는 비추고자 하는 조명영역 밖으로 누출되는 빛이 국민의 건강하고 쾌적한 생활을 방해하거나 환경에 피해를 주는 상태를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«조명기구» : LegalTerm .lightPollution :=
  ⟨"조명기구", "제2조제2호", "“조명기구”란 공간을 밝게 하거나 광고, 장식 등을 위하여 설치된 발광기구 및 부속장치로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«빛공해방지위원회» : Institution .lightPollution :=
  ⟨"빛공해방지위원회", "제6조제1항", .required, "빛공해방지계획의 수립 및 시행 등에 관한 사항을 심의하기 위하여 기후에너지환경부 소속으로 빛공해방지위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«빛공해방지지역위원회» : Institution .lightPollution :=
  ⟨"빛공해방지지역위원회", "제7조제1항", .required, "시ㆍ도지사는 시ㆍ도빛공해방지계획의 수립ㆍ시행과 제9조 및 제10조에 따른 조명환경관리구역의 지정ㆍ지정해제 등에 관한 사항을 심의하기 위하여 빛공해방지지역위원회(이하 “지역위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조의2제1항. 빛공해 검사기관 지정 권한과 제16조의3제1항 지정취소 후 1년 미만의 지정 제한. -/
abbrev agency (authorityMayDesignate revoked appointed : Prop) (monthsFromRevocation : Nat) : Prop
    :=
  authorityMayDesignate ∧ (revoked ∧ monthsFromRevocation < 12 → ¬appointed)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 빛공해방지계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 빛공해방지계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제1항. 시ㆍ도빛공해방지계획의 수립 등 중 ‘1년 이내’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조제3항. 시ㆍ도빛공해방지계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 빛공해방지위원회 중 ‘20명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제12조제2항. 빛방사허용기준의 준수 의무 등 중 ‘3년 이내’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조. 빛공해환경영향평가 중 ‘1회 이상’. -/
abbrev bound16 (times : Nat) : Prop :=
  times ≥ 1

/-- 제16조. 빛공해환경영향평가 중 ‘3년마다’. -/
abbrev cycle16 (years : Nat) : Prop :=
  years = 3

/-- 제16조의3제1항. 빛공해 검사기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제16조의3제1항. 빛공해 검사기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound16s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제18조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount18p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.LightPollution
