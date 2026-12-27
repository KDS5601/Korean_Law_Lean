import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 광산피해의 방지 및 복구에 관한 법률 -/

namespace KoreanLaw.MineRemediation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«광산피해» : LegalTerm .mineRemediation :=
  ⟨"광산피해", "제2조제1호", "“광산피해”라 함은 「광산안전법」 제2조제5호의 규정에 따른 광해(鑛害)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가행광산» : LegalTerm .mineRemediation :=
  ⟨"가행광산", "제2조제2호", "“가행(稼行)광산”이라 함은 「광업법」 제42조제1항에 따라 채굴계획의 인가를 받고 광물을 채굴하기 위하여 토지를 굴착하거나 광물을 채굴하고 있는 광산(같은 법 제61조에 따라 조광권자에게 준용되는 경우를 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«휴지광산» : LegalTerm .mineRemediation :=
  ⟨"휴지광산", "제2조제3호", "“휴지(休止)광산”이라 함은 「광업법」 제42조의2제2항(같은 법 제61조에서 준용하는 경우를 포함한다)에 따라 휴지인가를 받고 광물의 채굴을 하지 아니하고 있는 광산을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«폐광산» : LegalTerm .mineRemediation :=
  ⟨"폐광산", "제2조제4호", "“폐광산(廢鑛山)”이라 함은 다음 각 목의 어느 하나에 해당하는 사유로 인하여 광물을 채굴할 수 없는 광산을 말한다.\n가. 「광업법」 제12조에 따른 광업권의 존속기간 만료\n나. 「광업법」 제34조 또는 제61조에 따른 광업권ㆍ조광권의 취소 또는 광구의 감소\n다. 「광업법」 제35조에 따른 광업권의 취소\n라. 「광업법」 제49조에 따른 조광권의 존속기간 만료\n마. 「광업법」 제52조제3항에 따른 조광권 설정인가의 효력 상실\n바. 「광업법」 제56조에 따른 조광권의 소멸\n사. 「광업법」 제57조에 따른 조광권의 취소\n아. 그 밖에 광업권자의 폐업으로 인한 광업권의 소멸"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«광해방지사업» : LegalTerm .mineRemediation :=
  ⟨"광해방지사업", "제2조제5호", "“광해방지사업”이라 함은 제1호의 규정에 따른 광산피해(이하 “광해”라 한다)의 예방 및 원상회복을 위하여 제11조의 규정에 따라 시행하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«광해방지사업자» : LegalTerm .mineRemediation :=
  ⟨"광해방지사업자", "제2조제6호", "“광해방지사업자”라 함은 제12조의 규정에 따라 광해방지사업을 시행하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«광해방지의무자» : LegalTerm .mineRemediation :=
  ⟨"광해방지의무자", "제2조제7호", "“광해방지의무자”라 함은 다음 각목의 자를 말한다.\n가. 「광업법」 제42조 또는 제61조에 따라 채굴계획의 인가를 받은 채굴권자 또는 조광권자\n나. 제3호 및 제4호의 규정에 따른 휴지광산 및 폐광산의 광업권자 또는 조광권자"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«광해방지기술인» : LegalTerm .mineRemediation :=
  ⟨"광해방지기술인", "제2조제8호", "“광해방지기술인”이란 다음 각 목의 어느 하나에 해당하는 사람으로서 제18조의2에 따라 광해방지기술인으로 인정을 받은 사람을 말한다.\n가. 「국가기술자격법」에 따라 광해방지 분야의 기술자격을 취득한 사람\n나. 대통령령으로 정하는 학력과 광해방지 분야에 관한 경력을 가진 사람"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 광해방지기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제18조의4제2항. 광해방지기술인 인정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 광해방지기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 광해방지기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조제1항. 광해방지실시계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 사업계획 승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 사업계획 승인의 취소 등 중 ‘1개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제11조의2제4항. 토지 등의 이용ㆍ개발에 대한 의견청취 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound15p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제1항제4호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound15p1i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제5항. 등록의 취소 등 중 ‘10일 이내’. -/
abbrev bound15p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제2항. 긴급광해방지사업 중 ‘30일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조의4제1항. 광해방지기술인의 인정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 토지등의 수용ㆍ사용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제3항제1호. 토지등의 수용ㆍ사용 등 중 ‘15일 이내’. -/
abbrev bound19p3i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제24조제3항. 광해방지의무자에 대한 부담금 중 ‘매년’의 주기. -/
abbrev annual24p3 (years : Nat) : Prop :=
  years = 1

/-- 제24조제4항. 광해방지의무자에 대한 부담금 중 ‘30일 이내’. -/
abbrev bound24p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제1항. 부담금 및 가산금의 징수 중 ‘15일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제26조제1항. 부담금 및 가산금의 징수 중 ‘10일 이내’. -/
abbrev bound26p1n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제26조제5항. 부담금 및 가산금의 징수 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation26p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조의2제1항. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조. 벌칙 중 ‘2년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조. 벌칙 중 ‘1년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MineRemediation
