import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방소도읍 육성 지원법 -/

namespace KoreanLaw.SmallTowns

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«지방소도읍» : LegalTerm .smallTowns :=
  ⟨"지방소도읍", "제2조제1항", "이 법에서 \"지방소도읍\"이란 다음 각 호의 어느 하나에 해당하는 지역으로서 해당 지역을 관할하는 특별자치시장ㆍ특별자치도지사(이하 \"관할 특별자치시장ㆍ특별자치도지사\"라 한다) 또는 해당 지역을 관할하는 광역시장ㆍ도지사(이하 \"관할 시ㆍ도지사\"라 한다)가 지정ㆍ고시하는 지역을 말한다.\n1. 「지방자치법」 제3조에 따라 시ㆍ군에 설치된 읍 지역\n2. 「지방자치법」 제3조에 따라 시ㆍ군에 설치된 면 지역 중 일정 지역에 인구 등이 집중되어 있거나 집중될 가능성이 있어 주변 농어촌의 중심 거점지역으로서의 기능 회복 또는 정비가 필요한 지역"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 민간개발사업자의 수용·사용 시 대상 토지면적 매입률과 토지·건물 소유자 총수 대비 동의율. -/
abbrev privateTaking (privateDeveloper takingOrUse : Prop) (area purchased owners consents : Nat) :
    Prop :=
  privateDeveloper ∧ takingOrUse → area > 0 ∧ owners > 0 ∧ 3 * purchased ≥ 2 * area ∧ 2 *
    consents ≥ owners

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 지방소도읍 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제1항. 지방소도읍의 실태조사 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제4항. 종합육성계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제1항. 연도별 사업계획의 확정 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제6항. 개발사업의 시행승인 등 중 ‘10일 이내’. -/
abbrev bound8p6 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조제8항. 개발사업의 시행승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제8항제2호. 개발사업의 시행승인 등 중 ‘2년 이내’. -/
abbrev bound8p8i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조제8항제3호. 개발사업의 시행승인 등 중 ‘2회 이상’. -/
abbrev bound8p8i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제9조제3항. 인ㆍ허가등의 의제 등 중 ‘20일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제10조제1항. 토지수용 등 중 ‘3분의 2 이상’. -/
abbrev ratio10p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조제1항. 토지수용 등 중 ‘2분의 1 이상’. -/
abbrev ratio10p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

end KoreanLaw.SmallTowns
