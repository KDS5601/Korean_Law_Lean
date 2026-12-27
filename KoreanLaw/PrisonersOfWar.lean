import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국군포로의 송환 및 대우 등에 관한 법률 -/

namespace KoreanLaw.PrisonersOfWar

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국군포로» : LegalTerm .prisonersOfWar :=
  ⟨"국군포로", "제2조제1호", "“국군포로”라 함은 대한민국 군인으로서 참전 또는 임무 수행 중 적국(반국가단체를 포함한다)이나 무장폭도 또는 반란집단(이하 “억류국등”이라 한다)에 의하여 억류 중인 사람 또는 억류지를 벗어난 사람으로서 대한민국으로 귀환하지 아니한 사람을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«국군포로 유해» : LegalTerm .prisonersOfWar :=
  ⟨"국군포로 유해", "제2조제1호의2", "“국군포로 유해”란 국군포로의 사체의 전부 또는 일부로서 유전자 검사 가능성 등을 고려하여 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«귀환포로» : LegalTerm .prisonersOfWar :=
  ⟨"귀환포로", "제2조제2호", "“귀환포로”라 함은 국군포로이었다가 대한민국으로 귀환한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«억류지출신 포로가족» : LegalTerm .prisonersOfWar :=
  ⟨"억류지출신 포로가족", "제2조제3호", "“억류지출신 포로가족”이라 함은 억류기간 중 또는 제6조의 규정에 따른 등록 전에 사망한 국군포로 또는 귀환포로가 억류지에서 형성한 가족으로서 억류지를 벗어난 후 외국의 국적을 취득하지 아니한 사람을 말하며, 그 범위는 대통령령으로 정한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«억류기간» : LegalTerm .prisonersOfWar :=
  ⟨"억류기간", "제2조제4호", "“억류기간”이라 함은 국군포로가 된 날부터 억류지를 벗어나 대한민국으로 귀환한 날까지를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«등록포로» : LegalTerm .prisonersOfWar :=
  ⟨"등록포로", "제2조제5호", "“등록포로”라 함은 제6조의 규정에 따라 등록한 귀환포로를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«신상정보» : LegalTerm .prisonersOfWar :=
  ⟨"신상정보", "제2조제6호", "“신상정보”란 국군포로나 억류지출신 포로가족에 관한 정보로서 성명ㆍ연령ㆍ출신지역 등에 의하여 특정한 국군포로나 억류지출신 포로가족임을 알 수 있는 부호ㆍ문자ㆍ음성ㆍ음향 및 영상 등의 정보(해당 정보만으로는 특정 국군포로나 그 가족임을 알 수 없더라도 다른 정보와 결합하면 쉽게 알 수 있는 경우에는 그 정보를 포함한다)를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제1항. 등록포로 억류기간 보수·수당의 지급범위와 억류 종료 시 60세 초과 특례. -/
abbrev detentionPay (registered fullPeriod throughSixtiethBirthdayMonth : Prop) (ageAtEnd : Nat) :
    Prop :=
  (registered ∧ ageAtEnd ≤ 60 → fullPeriod) ∧ (registered ∧ ageAtEnd > 60 →
    throughSixtiethBirthdayMonth)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 국군포로의 송환 등에 관한 국가의 책무 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 국군포로의 송환 등에 관한 국가의 책무 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조제2항. 등록 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제4항. 등록 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항. 특별진급 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 위로지원금 중 ‘10배 이내’. -/
abbrev bound11p3 (multiple : Nat) : Prop :=
  multiple ≤ 10

/-- 제11조제4항. 위로지원금 중 ‘60일 이내’. -/
abbrev bound11p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제1항. 대우 또는 지원의 중지ㆍ재개 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항제1호. 대우 또는 지원의 중지ㆍ재개 중 ‘1년 이상’. -/
abbrev bound19p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제3항. 대우 또는 지원의 중지ㆍ재개 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제3항제1호. 대우 또는 지원의 중지ㆍ재개 중 ‘1년 이상’. -/
abbrev bound19p3i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조의2제1항. 국회 보고 중 ‘매년’의 주기. -/
abbrev annual19s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제20조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제20조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제20조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p3 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.PrisonersOfWar
