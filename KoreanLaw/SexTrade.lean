import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 성매매알선 등 행위의 처벌에 관한 법률 -/

namespace KoreanLaw.SexTrade

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«성매매» : LegalTerm .sexTrade :=
  ⟨"성매매", "제2조제1항제1호", "\"성매매\"란 불특정인을 상대로 금품이나 그 밖의 재산상의 이익을 수수(收受)하거나 수수하기로 약속하고 다음 각 목의 어느 하나에 해당하는 행위를 하거나 그 상대방이 되는 것을 말한다.\n가. 성교행위\n나. 구강, 항문 등 신체의 일부 또는 도구를 이용한 유사 성교행위"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«성매매알선 등 행위» : LegalTerm .sexTrade :=
  ⟨"성매매알선 등 행위", "제2조제1항제2호", "\"성매매알선 등 행위\"란 다음 각 목의 어느 하나에 해당하는 행위를 하는 것을 말한다.\n가. 성매매를 알선, 권유, 유인 또는 강요하는 행위\n나. 성매매의 장소를 제공하는 행위\n다. 성매매에 제공되는 사실을 알면서 자금, 토지 또는 건물을 제공하는 행위"⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«성매매 목적의 인신매매» : LegalTerm .sexTrade :=
  ⟨"성매매 목적의 인신매매", "제2조제1항제3호", "\"성매매 목적의 인신매매\"란 다음 각 목의 어느 하나에 해당하는 행위를 하는 것을 말한다.\n가. 성을 파는 행위 또는 「형법」 제245조에 따른 음란행위를 하게 하거나, 성교행위 등 음란한 내용을 표현하는 사진ㆍ영상물 등의 촬영 대상으로 삼을 목적으로 위계(僞計), 위력(威力), 그 밖에 이에 준하는 방법으로 대상자를 지배ㆍ관리하면서 제3자에게 인계하는 행위\n나. 가목과 같은 목적으로 미성년자, 사물을 변별하거나 의사를 결정할 능력이 없거나 미약한 사람 또는 대통령령으로 정하는 중대한 장애가 있는 사람이나 그를 보호ㆍ감독하는 사람에게 선불금 등 금품이나 그 밖의 재산상의 이익을 제공하거나 제공하기로 약속하고 대상자를 지배ㆍ관리하면서 제3자에게 인계하는 행위\n다. 가목 및 나목의 행위가 행하여지는 것을 알면서 가목과 같은 목적이나 전매를 위하여 대상자를 인계받는 행위\n라. 가목부터 다목까지의 행위를 위하여 대상자를 모집ㆍ이동ㆍ은닉하는 행위"⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«성매매피해자» : LegalTerm .sexTrade :=
  ⟨"성매매피해자", "제2조제1항제4호", "\"성매매피해자\"란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 위계, 위력, 그 밖에 이에 준하는 방법으로 성매매를 강요당한 사람\n나. 업무관계, 고용관계, 그 밖의 관계로 인하여 보호 또는 감독하는 사람에 의하여 「마약류관리에 관한 법률」 제2조에 따른 마약ㆍ향정신성의약품 또는 대마(이하 \"마약등\"이라 한다)에 중독되어 성매매를 한 사람\n다. 미성년자, 사물을 변별하거나 의사를 결정할 능력이 없거나 미약한 사람 또는 대통령령으로 정하는 중대한 장애가 있는 사람으로서 성매매를 하도록 알선ㆍ유인된 사람\n라. 성매매 목적의 인신매매를 당한 사람"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제1항. 보호사건의 토지관할과 가정법원 미설치 지역 대체 법원. -/
abbrev jurisdiction (scene residence presentLocation hasFamilyCourt familyCourt districtOrBranch :
    Prop) : Prop :=
  (scene ∨ residence ∨ presentLocation) ∧ ((hasFamilyCourt ∧ familyCourt) ∨ (¬hasFamilyCourt
    ∧ districtOrBranch))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제1항. 불법원인으로 인한 채권무효 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 외국인여성에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항제1호. 외국인여성에 대한 특례 중 ‘90일 이내’. -/
abbrev bound11p1i1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제11조제1항제1호. 외국인여성에 대한 특례 중 ‘30일 이내’. -/
abbrev bound11p1i1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제1항. 보호처분의 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제18조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제18조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 벌칙 중 ‘1년 이상’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제18조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제18조제3항. 벌칙 중 ‘3년 이상’. -/
abbrev bound18p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제18조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제4항. 벌칙 중 ‘5년 이상’. -/
abbrev bound18p4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제19조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제19조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제19조제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제20조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제21조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제1항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제21조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제27조. 양벌규정 중 ‘1억원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.SexTrade
