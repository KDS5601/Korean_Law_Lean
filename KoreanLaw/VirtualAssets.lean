import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가상자산 이용자 보호 등에 관한 법률 -/

namespace KoreanLaw.VirtualAssets

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가상자산» : LegalTerm .virtualAssets :=
  ⟨"가상자산", "제2조제1호", "\"가상자산\"이란 경제적 가치를 지닌 것으로서 전자적으로 거래 또는 이전될 수 있는 전자적 증표(그에 관한 일체의 권리를 포함한다)를 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 것은 제외한다.\n가. 화폐ㆍ재화ㆍ용역 등으로 교환될 수 없는 전자적 증표 또는 그 증표에 관한 정보로서 발행인이 사용처와 그 용도를 제한한 것\n나. 「게임산업진흥에 관한 법률」 제32조제1항제7호에 따른 게임물의 이용을 통하여 획득한 유ㆍ무형의 결과물\n다. 「전자금융거래법」 제2조제14호에 따른 선불전자지급수단 및 같은 조 제15호에 따른 전자화폐\n라. 「주식ㆍ사채 등의 전자등록에 관한 법률」 제2조제4호에 따른 전자등록주식등\n마. 「전자어음의 발행 및 유통에 관한 법률」 제2조제2호에 따른 전자어음\n바. 「상법」 제862조에 따른 전자선하증권\n사. 「한국은행법」에 따른 한국은행(이하 \"한국은행\"이라 한다)이 발행하는 전자적 형태의 화폐 및 그와 관련된 서비스\n아. 거래의 형태와 특성을 고려하여 대통령령으로 정하는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가상자산사업자» : LegalTerm .virtualAssets :=
  ⟨"가상자산사업자", "제2조제2호", "\"가상자산사업자\"란 가상자산과 관련하여 다음 각 목의 어느 하나에 해당하는 행위를 영업으로 하는 자를 말한다.\n가. 가상자산을 매도ㆍ매수(이하 \"매매\"라 한다)하는 행위\n나. 가상자산을 다른 가상자산과 교환하는 행위\n다. 가상자산을 이전하는 행위 중 대통령령으로 정하는 행위\n라. 가상자산을 보관 또는 관리하는 행위\n마. 가목 및 나목의 행위를 중개ㆍ알선하거나 대행하는 행위"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .virtualAssets :=
  ⟨"이용자", "제2조제3호", "\"이용자\"란 가상자산사업자를 통하여 가상자산을 매매, 교환, 이전 또는 보관ㆍ관리하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«가상자산시장» : LegalTerm .virtualAssets :=
  ⟨"가상자산시장", "제2조제4호", "\"가상자산시장\"이란 가상자산의 매매 또는 가상자산 간 교환을 할 수 있는 시장을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«가상자산 관련 위원회» : Institution .virtualAssets :=
  ⟨"가상자산 관련 위원회", "제5조제1항", .optional, "금융위원회는 이 법 또는 다른 법령에 따른 가상자산시장 및 가상자산사업자에 대한 정책 및 제도에 관한 사항의 자문을 위하여 가상자산 관련 위원회를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제4항. 예치금의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 불공정거래행위 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제2항. 불공정거래행위 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제5항. 불공정거래행위 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 가상자산사업자에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제2항제1호. 가상자산사업자에 대한 조치 중 ‘6개월 이내’. -/
abbrev bound15p2i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항. 불공정거래행위에 대한 과징금 중 ‘40억원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 4000000000

/-- 제19조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제1항. 벌칙 중 ‘3배 이상 5배 이하’. -/
abbrev bound19p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 3 ∧ multiple ≤ 5

/-- 제19조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제19조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제19조제2항. 벌칙 중 ‘3배 이상 5배 이하’. -/
abbrev bound19p2n2 (multiple : Nat) : Prop :=
  multiple ≥ 3 ∧ multiple ≤ 5

/-- 제19조제2항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제19조제3항. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount19p3 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제19조제3항제1호. 벌칙 중 ‘5년 이상’. -/
abbrev bound19p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제19조제3항제1호. 벌칙 중 ‘50억원 이상’(원 단위). -/
abbrev amount19p3i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제19조제3항제2호. 벌칙 중 ‘3년 이상’. -/
abbrev bound19p3i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제19조제3항제2호. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount19p3i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제19조제3항제2호. 벌칙 중 ‘50억원 미만’(원 단위). -/
abbrev amount19p3i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제19조제4항. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount19p4 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제19조제4항제1호. 벌칙 중 ‘3년 이상’. -/
abbrev bound19p4i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제19조제4항제1호. 벌칙 중 ‘50억원 이상’(원 단위). -/
abbrev amount19p4i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제19조제4항제2호. 벌칙 중 ‘2년 이상’. -/
abbrev bound19p4i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제19조제4항제2호. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount19p4i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제19조제4항제2호. 벌칙 중 ‘50억원 미만’(원 단위). -/
abbrev amount19p4i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제19조제5항. 벌칙 중 ‘10년 이하’. -/
abbrev bound19p5 (years : Nat) : Prop :=
  years ≤ 10

/-- 제21조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare21 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제22조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제22조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 100000000

end KoreanLaw.VirtualAssets
