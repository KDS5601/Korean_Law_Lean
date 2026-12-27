import KoreanLaw.Core

/-! 통신비밀보호법 -/

namespace KoreanLaw.CommunicationsPrivacy

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제5항. 긴급통신제한조치 중 ‘36시간 이내’. -/
abbrev bound8p5 (hours : Nat) : Prop :=
  hours ≤ 36

/-- 제8조제6항. 긴급통신제한조치 중 ‘7일 이내’. -/
abbrev bound8p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조제10항. 긴급통신제한조치 중 ‘36시간 이내’. -/
abbrev bound8p10 (hours : Nat) : Prop :=
  hours ≤ 36

/-- 제9조의2제1항. 통신제한조치의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의2제1항. 통신제한조치의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s2p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의2제2항. 통신제한조치의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의2제3항. 통신제한조치의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의2제6항. 통신제한조치의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s2p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의3제1항. 압수ㆍ수색ㆍ검증의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의3제1항. 압수ㆍ수색ㆍ검증의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s3p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의3제2항. 압수ㆍ수색ㆍ검증의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제5항. 감청설비에 대한 인가 및 인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의4. 불법감청설비탐지업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조의5. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조의5. 등록의 취소 중 ‘6개월 이내’. -/
abbrev bound10s5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조의2제1항. 범죄수사를 위하여 인터넷 회선에 대한 통신제한조치로 취득한 자료의 관리 중 ‘14일 이내’. -/
abbrev bound12s2p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제12조의2제2항. 범죄수사를 위하여 인터넷 회선에 대한 통신제한조치로 취득한 자료의 관리 중 ‘14일 이내’. -/
abbrev bound12s2p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제12조의2제2항. 범죄수사를 위하여 인터넷 회선에 대한 통신제한조치로 취득한 자료의 관리 중 ‘7일 이내’. -/
abbrev bound12s2p2n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제12조의2제5항. 범죄수사를 위하여 인터넷 회선에 대한 통신제한조치로 취득한 자료의 관리 중 ‘7일 이내’. -/
abbrev bound12s2p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제12조의2제6항. 범죄수사를 위하여 인터넷 회선에 대한 통신제한조치로 취득한 자료의 관리 중 ‘7일 이내’. -/
abbrev bound12s2p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조제2항. 범죄수사 등을 위한 통신사실 확인자료제공의 절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의3제1항제1호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제1항제1호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제1항제2호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제1항제2호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제1항제3호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제1항제4호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제2항. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의3제4항. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제6항. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조의4제1항. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount15s4p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제15조의4제2항. 이행강제금 중 ‘30일 이내’. -/
abbrev bound15s4p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조의4제5항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound15s4p5 (times : Nat) : Prop :=
  times ≤ 2

/-- 제16조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제16조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound16p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제16조제3항. 벌칙 중 ‘7년 이하’. -/
abbrev bound16p3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제16조제4항. 벌칙 중 ‘5년 이하’. -/
abbrev bound16p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5s2 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5s2

/-- 제17조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CommunicationsPrivacy
