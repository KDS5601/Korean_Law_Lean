import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사회적 참사의 진상규명 및 안전사회 건설 등을 위한 특별법 -/

namespace KoreanLaw.SocialDisasters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가습기살균제사건» : LegalTerm .socialDisasters :=
  ⟨"가습기살균제사건", "제2조제1호", "“가습기살균제사건”이란 다수의 희생자와 피해자가 독성 화학물질을 함유한 가습기살균제에 노출됨으로써 사망하거나 폐섬유화, 폐손상, 호흡기질환 등의 건강상 피해를 입은 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«4ㆍ16세월호참사» : LegalTerm .socialDisasters :=
  ⟨"4ㆍ16세월호참사", "제2조제2호", "“4ㆍ16세월호참사”란 2014년 4월 16일 전남광주통합특별시 진도군 조도면 부근 해상에서 여객선 세월호가 침몰하여 다수의 희생자와 피해자가 발생한 사건을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«희생자» : LegalTerm .socialDisasters :=
  ⟨"희생자", "제2조제3호", "“희생자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「가습기살균제 피해구제 및 지원을 위한 특별법」 제2조제5호의 피해자 중 사망한 사람\n나. 4ㆍ16세월호참사 당시 세월호에 승선하여 사망하거나 수습되지 아니한 사람"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .socialDisasters :=
  ⟨"피해자", "제2조제4호", "“피해자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「가습기살균제 피해구제 및 지원을 위한 특별법」 제2조제5호의 피해자 중 건강상 피해를 입은 사람\n나. 4ㆍ16세월호참사 당시 세월호에 승선한 사람 중 희생자 외의 사람(세월호의 선원으로서 여객의 구조에 필요한 조치를 하지 아니하고 탈출한 사람은 제외한다)\n다. 희생자의 배우자ㆍ직계존비속ㆍ형제자매\n라. 가목과 나목에 해당하는 사람의 배우자ㆍ직계존비속ㆍ형제자매"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«독성 화학물질» : LegalTerm .socialDisasters :=
  ⟨"독성 화학물질", "제2조제5호", "“독성 화학물질”이란 「가습기살균제 피해구제 및 지원을 위한 특별법」제2조제2호에 따른 독성 화학물질을 말한다."⟩

/-- 제3조. 설치 선언. -/
def «설치».«가습기살균제사건과 4ㆍ16세월호참사 특별조사위원회» : Institution .socialDisasters :=
  ⟨"가습기살균제사건과 4ㆍ16세월호참사 특별조사위원회", "제3조", .required, "가습기살균제사건과 4ㆍ16세월호참사의 진상을 규명하고 안전사회 건설과 관련된 제도를 개선하며 피해자 지원대책을 점검하는 업무 등을 수행하기 위하여 가습기살균제사건과 4ㆍ16세월호참사 특별조사위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .socialDisasters :=
  ⟨"소위원회", "제16조제1항", .required, "위원회는 그 업무 중 일부를 분담하여 수행하게 하기 위하여 다음 각 호의 소위원회를 둔다.\n1. 가습기살균제사건 진상규명 소위원회\n2. 4ㆍ16세월호참사 진상규명 소위원회\n3. 안전사회 소위원회\n4. 지원 소위원회"⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«징계위원회» : Institution .socialDisasters :=
  ⟨"징계위원회", "제20조제1항", .required, "위원회 직원에 대한 징계처분을 의결하기 위하여 위원회에 징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제6항. 임기 중 결원 시 해당 추천권자의 후임자 추천과 대통령의 즉시 임명. -/
abbrev vacancy (vacant recommended appointedImmediately : Prop) (daysFromVacancy : Nat) : Prop :=
  (vacant → recommended ∧ daysFromVacancy ≤ 30) ∧ (vacant ∧ recommended → appointedImmediately)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제6조제2항제1호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제2호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제3호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제4호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제5호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제6호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i6 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제7호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i7 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제8호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i8 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제2항제9호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound6p2i9 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제6항. 위원회의 구성 등 중 ‘30일 이내’. -/
abbrev bound6p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제2항. 위원회의 활동기간 및 국회 보고 중 ‘6개월마다’. -/
abbrev cycle7p2 (months : Nat) : Prop :=
  months = 6

/-- 제9조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 위원의 겸직금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조. 회의 의사 및 의결정족수 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes13 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제15조제1항. 위원회의 정원 등 중 ‘120명 이내’. -/
abbrev bound15p1 (people : Nat) : Prop :=
  people ≤ 120

/-- 제24조제1항. 각하결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 조사의 개시 중 ‘30일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제1항. 조사의 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 동행명령 중 ‘2회 이상’. -/
abbrev bound27p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제29조제1항. 수사 및 재판 기간 등 중 ‘3개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제29조제1항. 수사 및 재판 기간 등 중 ‘6개월 이내’. -/
abbrev bound29p1n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제1항. 수사 및 재판 기간 등 중 ‘3개월 이내’. -/
abbrev bound29p1n3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조제1항. 감사원에 대한 감사요구 중 ‘3개월 이내’. -/
abbrev bound30p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제48조제1항. 종합보고서의 작성과 제출 등 중 ‘3개월 이내’. -/
abbrev bound48p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제48조제5항. 종합보고서의 작성과 제출 등 중 ‘매년’의 주기. -/
abbrev annual48p5 (years : Nat) : Prop :=
  years = 1

/-- 제55조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound55p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제55조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제55조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제55조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound55p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제55조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제55조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound55p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제55조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount55p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제56조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제56조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount56p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SocialDisasters
