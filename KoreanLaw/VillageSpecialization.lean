import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 어촌특화발전 지원 특별법 -/

namespace KoreanLaw.VillageSpecialization

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«어촌» : LegalTerm .villageSpecialization :=
  ⟨"어촌", "제2조제1호", "“어촌”이란 「수산업ㆍ어촌 발전 기본법」 제3조제6호에 따른 어촌을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«특화어촌» : LegalTerm .villageSpecialization :=
  ⟨"특화어촌", "제2조제2호", "“특화어촌”이란 어촌 중에서 자율적으로 제27조제1항에 따른 특화어촌위원회를 설립하여 지속가능한 발전을 도모하는 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«어촌특화» : LegalTerm .villageSpecialization :=
  ⟨"어촌특화", "제2조제3호", "“어촌특화”란 특화어촌의 공동체가 특화어촌의 수산물ㆍ자연ㆍ문화 등 유형ㆍ무형의 자원을 활용하여 수산식품의 생산ㆍ가공 등 제조업과 유통ㆍ관광 등 서비스업 그리고 이와 관련된 재화와 용역을 융합ㆍ연계함으로써 특화어촌에서 생산ㆍ공급되는 물품 및 용역에 부가가치를 창출하거나 높이는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«어촌특화사업» : LegalTerm .villageSpecialization :=
  ⟨"어촌특화사업", "제2조제4호", "“어촌특화사업”이란 어촌특화를 위하여 제6조에 따른 어촌특화발전계획에 따라 추진하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공동체» : LegalTerm .villageSpecialization :=
  ⟨"공동체", "제2조제5호", "“공동체”란 일상생활이나 산업활동 등에서 지역사회의 구심점이 되고 대내적으로 구성원의 특정이 가능하며 대외적으로 조직적 실체가 인정되는 집단을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«어촌특화시설» : LegalTerm .villageSpecialization :=
  ⟨"어촌특화시설", "제2조제6호", "“어촌특화시설”이란 어촌특화사업을 목적으로 설치되거나 어촌특화사업을 위하여 이용되는 구조물이나 시설물로서 제22조에 따라 지정된 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«어촌사회협약» : LegalTerm .villageSpecialization :=
  ⟨"어촌사회협약", "제2조제7호", "“어촌사회협약”이란 제27조제1항에 따른 특화어촌위원회가 어촌특화를 목적으로 주민, 마을 내외 토지소유자 등 이해관계자, 비정부기구 및 기업 등을 참여시켜 관할 지방자치단체와 체결하는 사회적 합의를 말한다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«특화어촌위원회» : Institution .villageSpecialization :=
  ⟨"특화어촌위원회", "제27조제1항", .optional, "마을 주민들은 어촌계ㆍ주민자치위원회 등을 중심으로 다수의 뜻을 모아 자발적으로 특화어촌위원회를 설립할 수 있다. 이 경우 하나의 마을만으로 규모의 적정을 도모하기 어려울 경우에 같은 생활권에 속하거나 인접한 마을(관할 지방자치단체가 다른 경우를 포함한다)의 주민들은 서로 연대하여 공동으로 하나의 특화어촌위윈회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제39조제1항. 계속된 불법상태에 대한 일일 이행강제금의 100배와 과징금의 관계. -/
abbrev charge (continuedIllegalityAfterPenalty imposed collected : Prop) (penalty dailyTimesHundred
    : Nat) : Prop :=
  continuedIllegalityAfterPenalty → imposed ∧ collected ∧ dailyTimesHundred = penalty

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 국가 및 지방자치단체의 책무 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조. 어촌특화발전계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems7 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 : Prop) : Prop :=
  item1 ∧ item1s2 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item8s2 ∧ item9

/-- 제12조제2항. 어촌특화사업 시행자 중 ‘2년 이내’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제2항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제4항. 어촌특화시설의 관리ㆍ처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조. 어촌특화시설의 지정 폐지 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의2제4항. 어촌특화지원센터의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.VillageSpecialization
