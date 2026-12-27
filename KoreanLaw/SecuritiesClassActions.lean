import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 증권관련 집단소송법 -/

namespace KoreanLaw.SecuritiesClassActions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«증권관련집단소송» : LegalTerm .securitiesClassActions :=
  ⟨"증권관련집단소송", "제2조제1호", "“증권관련집단소송”이란 증권의 매매 또는 그 밖의 거래과정에서 다수인에게 피해가 발생한 경우 그 중의 1인 또는 수인(數人)이 대표당사자가 되어 수행하는 손해배상청구소송을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«총원» : LegalTerm .securitiesClassActions :=
  ⟨"총원", "제2조제2호", "“총원”(總員)이란 증권의 매매 또는 그 밖의 거래과정에서 다수인에게 피해가 발생한 경우 그 손해의 보전(補塡)에 관하여 공통의 이해관계를 가지는 피해자 전원을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«구성원» : LegalTerm .securitiesClassActions :=
  ⟨"구성원", "제2조제3호", "“구성원”이란 총원을 구성하는 각각의 피해자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«대표당사자» : LegalTerm .securitiesClassActions :=
  ⟨"대표당사자", "제2조제4호", "“대표당사자”란 법원의 허가를 받아 총원을 위하여 증권관련집단소송 절차를 수행하는 1인 또는 수인의 구성원을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«제외신고» : LegalTerm .securitiesClassActions :=
  ⟨"제외신고", "제2조제5호", "“제외신고”(除外申告)란 구성원이 증권관련집단소송에 관한 판결 등의 기판력(旣判力)을 받지 아니하겠다는 의사를 법원에 신고하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«증권» : LegalTerm .securitiesClassActions :=
  ⟨"증권", "제2조제6호", "“증권”이란 「자본시장과 금융투자업에 관한 법률」 제4조에 따른 증권을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제49조제2항. 귀책사유 없이 놓친 권리신고의 두 기한. -/
abbrev lateClaim (missedWithoutFault beforeOneMonth beforeDepositDeadline : Prop) : Prop :=
  missedWithoutFault ∧ beforeOneMonth ∧ beforeDepositDeadline

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 소 제기의 공고 및 대표당사자의 선임 중 ‘10일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제1항제4호. 소 제기의 공고 및 대표당사자의 선임 중 ‘30일 이내’. -/
abbrev bound10p1i4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제4항. 소 제기의 공고 및 대표당사자의 선임 중 ‘50일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 50

/-- 제11조제3항. 대표당사자 및 소송대리인의 요건 중 ‘3건 이상’. -/
abbrev bound11p3 (cases : Nat) : Prop :=
  cases ≥ 3

/-- 제12조제1항제1호. 소송허가 요건 중 ‘50인 이상’. -/
abbrev bound12p1i1 (people : Nat) : Prop :=
  people ≥ 50

/-- 제24조제3항. 대표당사자의 결원 중 ‘1년 이내’. -/
abbrev bound24p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제5항. 소송대리인의 사임 등 중 ‘1년 이내’. -/
abbrev bound26p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 시효중단의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조. 시효중단의 효력 중 ‘6개월 이내’. -/
abbrev bound29 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조제2항. 상소 취하 및 상소권 포기의 제한 중 ‘30일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조제3항. 상소 취하 및 상소권 포기의 제한 중 ‘2주 이내’. -/
abbrev bound38p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제60조제1항제1호. 배임수재 중 ‘10년 이상’. -/
abbrev bound60p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제60조제1항제1호. 배임수재 중 ‘1억원 이상’(원 단위). -/
abbrev amount60p1i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제60조제1항제2호. 배임수재 중 ‘5년 이상’. -/
abbrev bound60p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제60조제1항제2호. 배임수재 중 ‘3천만원 이상’(원 단위). -/
abbrev amount60p1i2 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제60조제1항제2호. 배임수재 중 ‘1억원 미만’(원 단위). -/
abbrev amount60p1i2n2 (won : Nat) : Prop :=
  won < 100000000

/-- 제60조제1항제3호. 배임수재 중 ‘7년 이하’. -/
abbrev bound60p1i3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제60조제1항제3호. 배임수재 중 ‘3천만원 미만’(원 단위). -/
abbrev amount60p1i3 (won : Nat) : Prop :=
  won < 30000000

/-- 제60조제1항제3호. 배임수재 중 ‘1억원 이하’(원 단위). -/
abbrev amount60p1i3n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제60조제3항. 배임수재 중 ‘10년 이하’. -/
abbrev bound60p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제61조제1항. 배임증재 등 중 ‘7년 이하’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제61조제1항. 배임증재 등 중 ‘1억원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제63조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.SecuritiesClassActions
