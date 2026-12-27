import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 외국환거래법 -/

namespace KoreanLaw.ForeignExchange

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항제1호. 정의 선언. -/
def «정의».«내국통화» : LegalTerm .foreignExchange :=
  ⟨"내국통화", "제3조제1항제1호", "\"내국통화\"란 대한민국의 법정통화인 원화(貨)를 말한다."⟩

/-- 제3조제1항제2호. 정의 선언. -/
def «정의».«외국통화» : LegalTerm .foreignExchange :=
  ⟨"외국통화", "제3조제1항제2호", "\"외국통화\"란 내국통화 외의 통화를 말한다."⟩

/-- 제3조제1항제3호. 정의 선언. -/
def «정의».«지급수단» : LegalTerm .foreignExchange :=
  ⟨"지급수단", "제3조제1항제3호", "\"지급수단\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 정부지폐ㆍ은행권ㆍ주화ㆍ수표ㆍ우편환ㆍ신용장\n나. 대통령령으로 정하는 환어음, 약속어음, 그 밖의 지급지시\n다. 증표, 플라스틱카드 또는 그 밖의 물건에 전자 또는 자기적 방법으로 재산적 가치가 입력되어 불특정 다수인 간에 지급을 위하여 통화를 갈음하여 사용할 수 있는 것으로서 대통령령으로 정하는 것"⟩

/-- 제3조제1항제4호. 정의 선언. -/
def «정의».«대외지급수단» : LegalTerm .foreignExchange :=
  ⟨"대외지급수단", "제3조제1항제4호", "\"대외지급수단\"이란 외국통화, 외국통화로 표시된 지급수단, 그 밖에 표시통화에 관계없이 외국에서 사용할 수 있는 지급수단을 말한다."⟩

/-- 제3조제1항제5호. 정의 선언. -/
def «정의».«내국지급수단» : LegalTerm .foreignExchange :=
  ⟨"내국지급수단", "제3조제1항제5호", "\"내국지급수단\"이란 대외지급수단 외의 지급수단을 말한다."⟩

/-- 제3조제1항제6호. 정의 선언. -/
def «정의».«귀금속» : LegalTerm .foreignExchange :=
  ⟨"귀금속", "제3조제1항제6호", "\"귀금속\"이란 금, 금합금의 지금(地金), 유통되지 아니하는 금화, 그 밖에 금을 주재료로 하는 제품 및 가공품을 말한다."⟩

/-- 제3조제1항제7호. 정의 선언. -/
def «정의».«증권» : LegalTerm .foreignExchange :=
  ⟨"증권", "제3조제1항제7호", "\"증권\"이란 제3호에 해당하지 아니하는 것으로서 「자본시장과 금융투자업에 관한 법률」 제4조에 따른 증권과 그 밖에 대통령령으로 정하는 것을 말한다."⟩

/-- 제3조제1항제8호. 정의 선언. -/
def «정의».«외화증권» : LegalTerm .foreignExchange :=
  ⟨"외화증권", "제3조제1항제8호", "\"외화증권\"이란 외국통화로 표시된 증권 또는 외국에서 지급받을 수 있는 증권을 말한다."⟩

/-- 제3조제1항제9호. 정의 선언. -/
def «정의».«파생상품» : LegalTerm .foreignExchange :=
  ⟨"파생상품", "제3조제1항제9호", "\"파생상품\"이란 「자본시장과 금융투자업에 관한 법률」 제5조에 따른 파생상품과 그 밖에 대통령령으로 정하는 것을 말한다."⟩

/-- 제3조제1항제10호. 정의 선언. -/
def «정의».«외화파생상품» : LegalTerm .foreignExchange :=
  ⟨"외화파생상품", "제3조제1항제10호", "\"외화파생상품\"이란 외국통화로 표시된 파생상품 또는 외국에서 지급받을 수 있는 파생상품을 말한다."⟩

/-- 제3조제1항제11호. 정의 선언. -/
def «정의».«채권» : LegalTerm .foreignExchange :=
  ⟨"채권", "제3조제1항제11호", "\"채권\"이란 모든 종류의 예금ㆍ신탁ㆍ보증ㆍ대차(貸借) 등으로 생기는 금전 등의 지급을 청구할 수 있는 권리로서 제1호부터 제10호까지의 규정에 해당되지 아니하는 것을 말한다."⟩

/-- 제3조제1항제12호. 정의 선언. -/
def «정의».«외화채권» : LegalTerm .foreignExchange :=
  ⟨"외화채권", "제3조제1항제12호", "\"외화채권\"이란 외국통화로 표시된 채권 또는 외국에서 지급받을 수 있는 채권을 말한다."⟩

/-- 제3조제1항제13호. 정의 선언. -/
def «정의».«외국환» : LegalTerm .foreignExchange :=
  ⟨"외국환", "제3조제1항제13호", "\"외국환\"이란 대외지급수단, 외화증권, 외화파생상품 및 외화채권을 말한다."⟩

/-- 제3조제1항제14호. 정의 선언. -/
def «정의».«거주자» : LegalTerm .foreignExchange :=
  ⟨"거주자", "제3조제1항제14호", "\"거주자\"란 대한민국에 주소 또는 거소를 둔 개인과 대한민국에 주된 사무소를 둔 법인을 말한다."⟩

/-- 제3조제1항제15호. 정의 선언. -/
def «정의».«비거주자» : LegalTerm .foreignExchange :=
  ⟨"비거주자", "제3조제1항제15호", "\"비거주자\"란 거주자 외의 개인 및 법인을 말한다. 다만, 비거주자의 대한민국에 있는 지점, 출장소, 그 밖의 사무소는 법률상 대리권의 유무에 상관없이 거주자로 본다."⟩

/-- 제3조제1항제16호. 정의 선언. -/
def «정의».«외국환업무» : LegalTerm .foreignExchange :=
  ⟨"외국환업무", "제3조제1항제16호", "\"외국환업무\"란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 외국환의 발행 또는 매매\n나. 대한민국과 외국 간의 지급ㆍ추심(推尋) 및 수령\n다. 외국통화로 표시되거나 지급되는 거주자와의 예금, 금전의 대차 또는 보증\n라. 비거주자와의 예금, 금전의 대차 또는 보증\n마. 그 밖에 가목부터 라목까지의 규정과 유사한 업무로서 대통령령으로 정하는 업무"⟩

/-- 제3조제1항제16호의2. 정의 선언. -/
def «정의».«외국환중개업무» : LegalTerm .foreignExchange :=
  ⟨"외국환중개업무", "제3조제1항제16호의2", "\"외국환중개업무\"란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 외국통화의 매매ㆍ교환ㆍ대여의 중개\n나. 외국통화를 기초자산으로 하는 파생상품거래의 중개\n다. 그 밖에 가목 및 나목과 관련된 업무"⟩

/-- 제3조제1항제17호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .foreignExchange :=
  ⟨"금융회사등", "제3조제1항제17호", "\"금융회사등\"이란 「금융위원회의 설치 등에 관한 법률」 제38조(제9호 및 제10호는 제외한다)에 따른 기관과 그 밖에 금융업 및 금융 관련 업무를 하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제3조제1항제18호. 정의 선언. -/
def «정의».«해외직접투자» : LegalTerm .foreignExchange :=
  ⟨"해외직접투자", "제3조제1항제18호", "\"해외직접투자\"란 거주자가 하는 다음 각 목의 어느 하나에 해당하는 거래ㆍ행위 또는 지급을 말한다.\n가. 외국법령에 따라 설립된 법인(설립 중인 법인을 포함한다)이 발행한 증권을 취득하거나 그 법인에 대한 금전의 대여 등을 통하여 그 법인과 지속적인 경제관계를 맺기 위하여 하는 거래 또는 행위로서 대통령령으로 정하는 것\n나. 외국에서 영업소를 설치ㆍ확장ㆍ운영하거나 해외사업 활동을 하기 위하여 자금을 지급하는 행위로서 대통령령으로 정하는 것"⟩

/-- 제3조제1항제19호. 정의 선언. -/
def «정의».«자본거래» : LegalTerm .foreignExchange :=
  ⟨"자본거래", "제3조제1항제19호", "\"자본거래\"란 다음 각 목의 어느 하나에 해당하는 거래 또는 행위를 말한다.\n가. 예금계약, 신탁계약, 금전대차계약, 채무보증계약, 대외지급수단ㆍ채권 등의 매매계약(다목에 해당하는 경우는 제외한다)에 따른 채권의 발생ㆍ변경 또는 소멸에 관한 거래(거주자 간 거래는 외국환과 관련된 경우로 한정한다)\n나. 증권의 발행ㆍ모집, 증권 또는 이에 관한 권리의 취득(다목에 해당하는 경우는 제외하며, 거주자 간 거래는 외국환과 관련된 경우로 한정한다)\n다. 파생상품거래(거주자 간의 파생상품거래는 외국환과 관련된 경우로 한정한다)\n라. 거주자에 의한 외국에 있는 부동산이나 이에 관한 권리의 취득 또는 비거주자에 의한 국내에 있는 부동산이나 이에 관한 권리의 취득\n마. 가목의 경우를 제외하고 법인의 국내에 있는 본점, 지점, 출장소, 그 밖의 사무소(이하 이 목에서 \"사무소\"라 한다)와 외국에 있는 사무소 사이에 이루어지는 사무소의 설치ㆍ확장 또는 운영 등과 관련된 행위와 그에 따른 자금의 수수(授受)(경상적 거래와 관련된 자금의 수수로서 대통령령으로 정하는 것은 제외한다)\n바. 그 밖에 가목부터 마목까지의 규정과 유사한 형태로서 대통령령으로 정하는 거래 또는 행위"⟩

/-- 제3조제1항제20호. 정의 선언. -/
def «정의».«비예금성외화부채등» : LegalTerm .foreignExchange :=
  ⟨"비예금성외화부채등", "제3조제1항제20호", "\"비예금성외화부채등\"이란 금융회사등의 외국통화표시 부채(외화예수금은 제외한다) 및 이와 유사한 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제3조제1항제21호. 정의 선언. -/
def «정의».«가상자산» : LegalTerm .foreignExchange :=
  ⟨"가상자산", "제3조제1항제21호", "\"가상자산\"이란 「가상자산 이용자 보호 등에 관한 법률」 제2조제1호에 따른 가상자산을 말한다."⟩

/-- 제3조제1항제22호. 정의 선언. -/
def «정의».«가상자산사업자» : LegalTerm .foreignExchange :=
  ⟨"가상자산사업자", "제3조제1항제22호", "\"가상자산사업자\"란 「가상자산 이용자 보호 등에 관한 법률」 제2조제2호에 따라 가상자산 관련 영업을 영위하는 자를 말한다."⟩

/-- 제3조제1항제23호. 정의 선언. -/
def «정의».«가상자산이전업무» : LegalTerm .foreignExchange :=
  ⟨"가상자산이전업무", "제3조제1항제23호", "\"가상자산이전업무\"란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 가상자산사업자가 가상자산의 매도ㆍ매수ㆍ교환 및 그 밖에 대통령령으로 정하는 행위를 통하여 대한민국과 외국 간에 가상자산을 이전하는 것\n나. 가목과 실질적으로 동일한 효과가 발생하는 것으로서 대통령령으로 정하는 것"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 적용 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제1항. 외국환거래의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제2항. 외국환거래의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제5항. 외국환거래의 정지 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 외국환업무의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 외국환중개업무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 업무상의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제3항. 외환건전성부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제3항. 외환건전성부담금 중 ‘6개월 이내’. -/
abbrev bound11s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조의3제2항. 부담금의 징수 및 이의신청 중 ‘10일 이내’. -/
abbrev bound11s3p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제11조의3제2항. 부담금의 징수 및 이의신청 중 ‘10일 이상’. -/
abbrev bound11s3p2n2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제11조의3제3항. 부담금의 징수 및 이의신청 중 ‘100분의 10 이내’. -/
abbrev ratio11s3p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제11조의3제6항. 부담금의 징수 및 이의신청 중 ‘30일 이내’. -/
abbrev bound11s3p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의3제7항. 부담금의 징수 및 이의신청 중 ‘14일 이내’. -/
abbrev bound11s3p7 (days : Nat) : Prop :=
  days ≤ 14

/-- 제12조제1항. 인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item5s2 item5s3 item5s4 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제12조제1항. 인가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound12p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제2항. 지급절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 지급 또는 수령의 방법의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제4항. 자본거래의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 경고 및 거래정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 경고 및 거래정지 등 중 ‘5년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제19조제2항. 경고 및 거래정지 등 중 ‘2회 이상’. -/
abbrev bound19p2n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제19조제2항. 경고 및 거래정지 등 중 ‘1년 이내’. -/
abbrev bound19p2n3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound27p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제27조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제27조의2제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제27조의2제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조의2제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound27s2p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제27조의2제1항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount27s2p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제28조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제29조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound29p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제29조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제29조제1항제3호. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount29p1i3 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제29조제1항제6호. 벌칙 중 ‘2년 이내’. -/
abbrev bound29p1i6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제32조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제3항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount32p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제32조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조제4항제3호. 과태료 중 ‘2년 이내’. -/
abbrev bound32p4i3 (years : Nat) : Prop :=
  years ≤ 2

end KoreanLaw.ForeignExchange
