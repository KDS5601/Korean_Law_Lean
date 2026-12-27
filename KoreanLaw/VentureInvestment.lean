import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 벤처투자 촉진에 관한 법률 -/

namespace KoreanLaw.VentureInvestment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«투자» : LegalTerm .ventureInvestment :=
  ⟨"투자", "제2조제1호", "“투자”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 주식회사의 주식, 무담보전환사채, 무담보교환사채 또는 무담보신주인수권부사채의 인수\n나. 유한회사 또는 유한책임회사의 출자 인수\n다. 중소기업이 개발하거나 제작하며 다른 사업과 회계의 독립성을 유지하는 방식으로 운영되는 사업의 지분 인수로서 중소벤처기업부령으로 정하는 바에 따른 지분 인수\n라. 투자금액의 상환만기일이 없고 이자가 발생하지 아니하는 계약으로서 중소벤처기업부령으로 정하는 요건을 충족하는 조건부지분인수계약의 체결\n마. 무담보전환사채의 발행을 사전에 약정하는 계약으로서 중소벤처기업부령으로 정하는 요건을 충족하는 조건부지분전환계약의 체결\n바. 그 밖에 가목부터 마목까지의 방식에 준하는 것으로서 중소벤처기업부장관이 정하여 고시하는 방식"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«벤처투자» : LegalTerm .ventureInvestment :=
  ⟨"벤처투자", "제2조제2호", "“벤처투자”란 창업기업, 중소기업, 벤처기업 또는 그 밖에 중소벤처기업부장관이 정하여 고시하는 자에게 투자하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«창업기업» : LegalTerm .ventureInvestment :=
  ⟨"창업기업", "제2조제3호", "“창업기업”이란 「중소기업창업 지원법」 제2조제3호에 따른 창업기업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«초기창업기업» : LegalTerm .ventureInvestment :=
  ⟨"초기창업기업", "제2조제4호", "“초기창업기업”이란 「중소기업창업 지원법」 제2조제10호에 따른 초기창업기업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«중소기업» : LegalTerm .ventureInvestment :=
  ⟨"중소기업", "제2조제5호", "“중소기업”이란 「중소기업기본법」 제2조에 따른 중소기업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«벤처기업» : LegalTerm .ventureInvestment :=
  ⟨"벤처기업", "제2조제6호", "“벤처기업”이란 「벤처기업육성에 관한 특별법」 제2조제1항에 따른 벤처기업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«전문개인투자자» : LegalTerm .ventureInvestment :=
  ⟨"전문개인투자자", "제2조제7호", "“전문개인투자자”란 벤처투자를 하는 개인으로서 제9조에 따라 등록한 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«개인투자조합» : LegalTerm .ventureInvestment :=
  ⟨"개인투자조합", "제2조제8호", "“개인투자조합”이란 개인 등이 벤처투자와 그 성과의 배분을 주된 목적으로 결성하는 조합으로서 제12조에 따라 등록한 조합을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«창업기획자» : LegalTerm .ventureInvestment :=
  ⟨"창업기획자", "제2조제9호", "“창업기획자”(액셀러레이터)란 초기창업기업에 대한 전문보육 및 투자를 주된 업무로 하는 자로서 제24조에 따라 등록한 법인 또는 비영리법인을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«벤처투자회사» : LegalTerm .ventureInvestment :=
  ⟨"벤처투자회사", "제2조제10호", "“벤처투자회사”란 벤처투자를 주된 업무로 하는 회사로서 제37조에 따라 등록한 회사를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«벤처투자조합» : LegalTerm .ventureInvestment :=
  ⟨"벤처투자조합", "제2조제11호", "“벤처투자조합”이란 벤처투자회사 등이 벤처투자와 그 성과의 배분을 주된 목적으로 결성하는 조합으로서 제50조 또는 제63조의2에 따라 등록한 조합을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«민간재간접벤처투자조합» : LegalTerm .ventureInvestment :=
  ⟨"민간재간접벤처투자조합", "제2조제12호", "“민간재간접벤처투자조합”이란 개인투자조합 또는 다른 벤처투자조합에 대한 출자를 주된 목적으로 결성하는 조합으로서 제63조의2에 따라 등록한 조합을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«투자조건부 융자» : LegalTerm .ventureInvestment :=
  ⟨"투자조건부 융자", "제2조제13호", "“투자조건부 융자”란 융자를 받는 법인이 융자를 실행하는 기관에 「상법」 제418조제2항에 따른 신주배정을 사전에 약정하는 것으로서 제70조의2에 따른 방식에 의한 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제1항. 등록 후 5년 기한의 투자 비율 요건. 대통령령 비율을 분수로 입력하고 50% 상한을 확인. -/
abbrev investmentShare (contributions eligibleInvestment numerator denominator : Nat) : Prop :=
  0 < contributions ∧ 0 < denominator ∧ 2 * numerator ≤ denominator ∧
    numerator * contributions ≤ denominator * eligibleInvestment

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 전문개인투자자의 투자의무 중 ‘3년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 3

/-- 제11조. 전문개인투자자 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 개인투자조합의 결성과 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제3항. 개인투자조합의 결성과 등록 등 중 ‘1인 이상’. -/
abbrev bound12p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제12조제4항. 개인투자조합의 결성과 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제12조제4항제9호. 개인투자조합의 결성과 등록 등 중 ‘3개월 이상’. -/
abbrev bound12p4i9 (months : Nat) : Prop :=
  months ≥ 3

/-- 제14조제2항. 개인투자조합 업무의 집행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제16조. 개인투자조합의 결산보고 중 ‘3개월 이내’. -/
abbrev bound16 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조. 개인투자조합 업무집행조합원의 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제1항. 개인투자조합의 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항. 개인투자조합의 해산 중 ‘3개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조제1항. 개인투자조합 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제22조제1항. 개인투자조합 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제2항. 개인투자조합 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제3항. 개인투자조합 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 창업기획자의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제2항. 창업기획자의 등록 중 각 호의 결합(모두). -/
abbrev allItems24p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제26조제2항. 창업기획자의 투자의무 중 ‘1년 이내’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제1항. 창업기획자의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제28조제1항. 창업기획자 대주주등의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조. 창업기획자의 직무 관련 정보의 이용 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조. 창업기획자의 결산보고 중 ‘3개월 이내’. -/
abbrev bound31 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조제1항. 영업양도 등에 따른 창업기획자 권리ㆍ의무의 승계 중 ‘30일 이내’. -/
abbrev bound33p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조. 창업기획자 등록 등의 공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 창업기획자 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제36조제1항. 창업기획자 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound36p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조제1항제2호. 창업기획자 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound36p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조제2항. 창업기획자 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제1항. 벤처투자회사의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조제2항. 벤처투자회사의 등록 중 각 호의 결합(모두). -/
abbrev allItems37p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제37조제4항. 벤처투자회사의 등록 중 ‘6개월 이내’. -/
abbrev bound37p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조제2항. 벤처투자회사의 투자의무 중 ‘1년 이내’. -/
abbrev bound38p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제1항. 벤처투자회사의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제40조제1항. 벤처투자회사 대주주등의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조. 벤처투자회사의 직무 관련 정보의 이용 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조. 벤처투자회사의 사채 발행 중 ‘20배 이내’. -/
abbrev bound43 (multiple : Nat) : Prop :=
  multiple ≤ 20

/-- 제44조. 벤처투자회사의 결산보고 중 ‘3개월 이내’. -/
abbrev bound44 (months : Nat) : Prop :=
  months ≤ 3

/-- 제46조제1항. 영업양도 등에 따른 벤처투자회사 권리ㆍ의무의 승계 중 ‘30일 이내’. -/
abbrev bound46p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제47조. 벤처투자회사 등록 등의 공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 벤처투자회사 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제49조제1항. 벤처투자회사 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound49p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제49조제1항제3호. 벤처투자회사 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound49p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제49조제1항제4호. 벤처투자회사 등록의 취소 등 중 ‘1회 이상’. -/
abbrev bound49p1i4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제49조제2항. 벤처투자회사 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제1항. 벤처투자조합의 결성과 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제50조제3항. 벤처투자조합의 결성과 등록 등 중 ‘1인 이상’. -/
abbrev bound50p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제51조제5항. 벤처투자조합의 투자의무 중 ‘1년 이내’. -/
abbrev bound51p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제51조의2제1항. 벤처투자조합의 투자목적회사 중 각 호의 결합(모두). -/
abbrev allItems51s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제52조제2항. 벤처투자조합 업무의 집행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제54조. 벤처투자조합의 결산보고 중 ‘3개월 이내’. -/
abbrev bound54 (months : Nat) : Prop :=
  months ≤ 3

/-- 제55조. 벤처투자조합 업무집행조합원의 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제1항. 벤처투자조합의 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제56조제2항. 벤처투자조합의 해산 중 ‘3개월 이내’. -/
abbrev bound56p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제60조제1항. 벤처투자조합의 손실보전 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조제1항. 벤처투자조합 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제62조제1항. 벤처투자조합 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound62p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제62조제2항. 벤처투자조합 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제3항. 벤처투자조합 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조의2제1항. 민간재간접벤처투자조합에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem63s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조제5항. 한국벤처투자의 설립 등 중 각 호의 결합(모두). -/
abbrev allItems66p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제70조제7항. 벤처투자모태조합의 결성 등 중 ‘매년’의 주기. -/
abbrev annual70p7 (years : Nat) : Prop :=
  years = 1

/-- 제70조의2제1항. 투자조건부 융자 계약 중 각 호의 결합(어느 하나). -/
abbrev anyItem70s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제70조의2제4항. 투자조건부 융자 계약 중 각 호의 결합(어느 하나). -/
abbrev anyItem70s2p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제72조제2항. 보고와 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제78조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound78p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제78조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount78p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제78조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound78p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제78조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount78p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제79조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare79 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제80조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제80조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount80p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.VentureInvestment
