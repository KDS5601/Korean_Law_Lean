import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사회서비스 지원 및 사회서비스원 설립ㆍ운영에 관한 법률 -/

namespace KoreanLaw.SocialServices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사회서비스» : LegalTerm .socialServices :=
  ⟨"사회서비스", "제2조제1호", "“사회서비스”란 「사회보장기본법」 제3조제4호의 사회서비스를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사회서비스 제공기관» : LegalTerm .socialServices :=
  ⟨"사회서비스 제공기관", "제2조제2호", "“사회서비스 제공기관”이란 국가ㆍ지방자치단체 또는 민간이 설립ㆍ운영하는 기관으로서 사회서비스를 제공 또는 지원하는 기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사회서비스 종사자» : LegalTerm .socialServices :=
  ⟨"사회서비스 종사자", "제2조제3호", "“사회서비스 종사자”란 사회서비스를 제공하거나 지원하는 업무에 종사하는 사람을 말한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«임원추천위원회» : Institution .socialServices :=
  ⟨"임원추천위원회", "제14조제1항", .required, "시ㆍ도 서비스원에 제15조에 따른 임원의 후보자 추천과 제17조에 따른 임원의 연임에 관한 사항을 심의하기 위하여 임원추천위원회를 둔다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«시ㆍ도 서비스원 정책심의위원회» : Institution .socialServices :=
  ⟨"시ㆍ도 서비스원 정책심의위원회", "제28조제1항", .required, "시ㆍ도 서비스원에 관한 다음 각 호의 사항을 심의하기 위하여 시ㆍ도에 시ㆍ도 서비스원 정책심의위원회(이하 “시ㆍ도 정책위원회”라 한다)를 둔다.\n1. 제10조제1항에 따른 시ㆍ도 서비스원 사업 범위ㆍ유형 등의 적정성\n2. 제11조제2항에 따른 사업 수탁의 적정성"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조제2항. 신임 원장 임용일부터 성과계약서 작성 기한. -/
abbrev performanceContract (newDirector preparedWithinMonth : Prop) : Prop :=
  newDirector → preparedWithinMonth

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 사회서비스 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 사회서비스 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item2s2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제4항. 사회서비스 기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 사업의 우선위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems13p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제14조제3항. 임원추천위원회 중 ‘3명 이상’. -/
abbrev bound14p3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제15조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound15p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제16조제2항. 임원의 임명 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항제1호. 임원의 임명 중 ‘10년 이상’. -/
abbrev bound16p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조제2항제2호. 임원의 임명 중 ‘10년 이상’. -/
abbrev bound16p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조제2항제3호. 임원의 임명 중 ‘10년 이상’. -/
abbrev bound16p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제18조제1항. 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 성과계약 중 ‘6개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제2항. 성과계약 중 ‘1개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제27조제3항. 사업계획서 및 예산서 등의 제출 중 ‘3개월 이내’. -/
abbrev bound27p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제27조제4항. 사업계획서 및 예산서 등의 제출 중 ‘7일 이내’. -/
abbrev bound27p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제28조제2항. 시ㆍ도 서비스원 정책심의위원회 중 ‘15명 이내’. -/
abbrev bound28p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제28조제3항. 시ㆍ도 서비스원 정책심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제3항. 시ㆍ도 서비스원 정책심의위원회 중 ‘1명 이상’. -/
abbrev bound28p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제34조제1항. 경영실적의 평가 등 중 ‘매년’의 주기. -/
abbrev annual34p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조제2항. 경영실적의 평가 등 중 ‘매년’의 주기. -/
abbrev annual34p2 (years : Nat) : Prop :=
  years = 1

/-- 제34조제3항. 경영실적의 평가 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조제5항. 지도ㆍ감독 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation42p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제45조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SocialServices
