import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업기술단지 지원에 관한 특례법 -/

namespace KoreanLaw.TechnologyParks

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산업기술단지» : LegalTerm .technologyParks :=
  ⟨"산업기술단지", "제2조제1호", "“산업기술단지”란 기업ㆍ대학ㆍ연구소ㆍ지방자치단체 등이 공동으로 다음 각 목의 사업을 수행하는 지역혁신의 거점이 되는 토지ㆍ건물ㆍ시설 등의 집합체를 말한다.\n가. 인적자원 개발, 과학기술 발전, 산업생산 및 기업지원 등에서 지역별 여건과 특성에 따라 지역의 발전 역량을 창출ㆍ활용ㆍ확산시키기 위한 기업ㆍ대학ㆍ연구소ㆍ지방자치단체 또는 기술 및 기업경영 지원기관 간의 협력체계 구축\n나. 산업 및 기술 분야의 지역발전전략 수립 지원\n다. 공동 연구ㆍ개발, 기술이전 및 사업화\n라. 산업 및 기술 분야 인적자원의 교육 및 훈련\n마. 산업 및 기술에 관한 정보의 유통\n바. 신기술의 보호ㆍ육성 및 창업\n사. 공동 연구ㆍ개발 시설의 제공\n아. 시험생산\n자. 연구ㆍ개발의 성과를 활용한 생산 및 판매\n차. 그 밖에 기술의 사업화와 기업ㆍ대학ㆍ연구소ㆍ지방자치단체 또는 기술 및 기업경영 지원기관 간 협력체계의 활성화를 위하여 중소벤처기업부령으로 정하는 사업"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도시형공장» : LegalTerm .technologyParks :=
  ⟨"도시형공장", "제2조제2호", "“도시형공장”이란 「산업집적활성화 및 공장설립에 관한 법률」 제28조에 따른 도시형공장을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제8항. 국유재산 임대기간 상한. -/
abbrev lease (coveredStateProperty : Prop) (years : Nat) : Prop :=
  coveredStateProperty → years ≤ 20

/-- 제25조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
사업시행자의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제3항. 사업시행자의 사업 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation4s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조의2제1항. 사업시행자의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2제1항. 경영실적 평가 중 ‘매년’의 주기. -/
abbrev annual7s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항. 국유재산ㆍ공유재산의 매각 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제8항. 국유재산ㆍ공유재산의 매각 등 중 ‘20년 이내’. -/
abbrev bound10p8 (years : Nat) : Prop :=
  years ≤ 20

/-- 제10조제10항. 국유재산ㆍ공유재산의 매각 등 중 ‘3개월 이상’. -/
abbrev bound10p10 (months : Nat) : Prop :=
  months ≥ 3

/-- 제10조의2. 무상임대의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 교육공무원 등의 휴직ㆍ겸직 허용 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 교육공무원 등의 휴직ㆍ겸직 허용 중 ‘3년 이내’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조제3항. 교육공무원 등의 휴직ㆍ겸직 허용 중 ‘6개월 이상’. -/
abbrev bound21p3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제22조의2제1항. 정관의 승인 등 중 ‘3개월 이내’. -/
abbrev bound22s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조의2제2항. 정관의 승인 등 중 ‘3분의 2 이상’. -/
abbrev ratio22s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제22조의3제1항. 임원의 구성 중 ‘15명 이내’. -/
abbrev bound22s3p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제22조의5제2항. 재산 및 회계 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의5제2항제4호. 재산 및 회계 중 ‘1년 이상’. -/
abbrev bound22s5p2i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조의5제2항제4호. 재산 및 회계 중 ‘100분의 5 이상’. -/
abbrev ratio22s5p2i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제22조의7제3항. 검사 및 관리ㆍ감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s7p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의7제3항. 검사 및 관리ㆍ감독 등 중 ‘2개월 이내’. -/
abbrev bound22s7p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제22조의7제4항. 검사 및 관리ㆍ감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s7p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의7제5항. 검사 및 관리ㆍ감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s7p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.TechnologyParks
