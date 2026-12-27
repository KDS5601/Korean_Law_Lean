import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가맹사업거래의 공정화에 관한 법률 -/

namespace KoreanLaw.FranchiseTransactions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가맹사업» : LegalTerm .franchiseTransactions :=
  ⟨"가맹사업", "제2조제1호", "\"가맹사업\"이라 함은 가맹본부가 가맹점사업자로 하여금 자기의 상표ㆍ서비스표ㆍ상호ㆍ간판 그 밖의 영업표지(이하 \"영업표지\"라 한다)를 사용하여 일정한 품질기준이나 영업방식에 따라 상품(원재료 및 부재료를 포함한다. 이하 같다) 또는 용역을 판매하도록 함과 아울러 이에 따른 경영 및 영업활동 등에 대한 지원ㆍ교육과 통제를 하며, 가맹점사업자는 영업표지의 사용과 경영 및 영업활동 등에 대한 지원ㆍ교육의 대가로 가맹본부에 가맹금을 지급하는 계속적인 거래관계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가맹본부» : LegalTerm .franchiseTransactions :=
  ⟨"가맹본부", "제2조제2호", "\"가맹본부\"라 함은 가맹사업과 관련하여 가맹점사업자에게 가맹점운영권을 부여하는 사업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가맹점사업자» : LegalTerm .franchiseTransactions :=
  ⟨"가맹점사업자", "제2조제3호", "\"가맹점사업자\"라 함은 가맹사업과 관련하여 가맹본부로부터 가맹점운영권을 부여받은 사업자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«가맹희망자» : LegalTerm .franchiseTransactions :=
  ⟨"가맹희망자", "제2조제4호", "\"가맹희망자\"란 가맹계약을 체결하기 위하여 가맹본부나 가맹지역본부와 상담하거나 협의하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«가맹점운영권» : LegalTerm .franchiseTransactions :=
  ⟨"가맹점운영권", "제2조제5호", "\"가맹점운영권\"이란 가맹점사업자가 가맹본부의 가맹사업과 관련하여 가맹점을 운영할 수 있는 계약상의 권리를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«가맹금» : LegalTerm .franchiseTransactions :=
  ⟨"가맹금", "제2조제6호", "\"가맹금\"이란 명칭이나 지급형태가 어떻든 간에 다음 각 목의 어느 하나에 해당하는 대가를 말한다. 다만, 가맹본부에 귀속되지 아니하는 것으로서 대통령령으로 정하는 대가를 제외한다.\n가. 가입비ㆍ입회비ㆍ가맹비ㆍ교육비 또는 계약금 등 가맹점사업자가 영업표지의 사용허락 등 가맹점운영권이나 영업활동에 대한 지원ㆍ교육 등을 받기 위하여 가맹본부에 지급하는 대가\n나. 가맹점사업자가 가맹본부로부터 공급받는 상품의 대금 등에 관한 채무액이나 손해배상액의 지급을 담보하기 위하여 가맹본부에 지급하는 대가\n다. 가맹점사업자가 가맹점운영권을 부여받을 당시에 가맹사업을 착수하기 위하여 가맹본부로부터 공급받는 정착물ㆍ설비ㆍ상품의 가격 또는 부동산의 임차료 명목으로 가맹본부에 지급하는 대가\n라. 가맹점사업자가 가맹본부와의 계약에 의하여 허락받은 영업표지의 사용과 영업활동 등에 관한 지원ㆍ교육, 그 밖의 사항에 대하여 가맹본부에 정기적으로 또는 비정기적으로 지급하는 대가로서 대통령령으로 정하는 것\n마. 그 밖에 가맹희망자나 가맹점사업자가 가맹점운영권을 취득하거나 유지하기 위하여 가맹본부에 지급하는 모든 대가"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«가맹지역본부» : LegalTerm .franchiseTransactions :=
  ⟨"가맹지역본부", "제2조제7호", "\"가맹지역본부\"라 함은 가맹본부와의 계약(이하 \"가맹대행계약\"이라 한다)에 의하여 일정한 지역 안에서 가맹점사업자의 모집, 상품 또는 용역의 품질유지, 가맹점사업자에 대한 경영 및 영업활동의 지원ㆍ교육ㆍ통제 등 가맹본부의 업무의 전부 또는 일부를 대행하는 사업자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«가맹중개인» : LegalTerm .franchiseTransactions :=
  ⟨"가맹중개인", "제2조제8호", "\"가맹중개인\"이라 함은 가맹본부 또는 가맹지역본부로부터 가맹점사업자를 모집하거나 가맹계약을 준비 또는 체결하는 업무를 위탁받은 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«가맹계약서» : LegalTerm .franchiseTransactions :=
  ⟨"가맹계약서", "제2조제9호", "\"가맹계약서\"라 함은 가맹사업의 구체적 내용과 조건 등에 있어 가맹본부 또는 가맹점사업자(이하 \"가맹사업당사자\"라 한다)의 권리와 의무에 관한 사항(특수한 거래조건이나 유의사항이 있는 경우에는 이를 포함한다)을 기재한 문서를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«정보공개서» : LegalTerm .franchiseTransactions :=
  ⟨"정보공개서", "제2조제10호", "\"정보공개서\"란 다음 각 목에 관하여 대통령령으로 정하는 사항을 수록한 문서를 말한다.\n가. 가맹본부의 일반 현황\n나. 가맹본부의 가맹사업 현황(가맹점사업자의 매출에 관한 사항을 포함한다)\n다. 가맹본부와 그 임원(「독점규제 및 공정거래에 관한 법률」 제2조제6호에 따른 임원을 말한다. 이하 같다)이 다음의 어느 하나에 해당하는 경우에는 해당 사실\n1) 이 법, 「독점규제 및 공정거래에 관한 법률」 또는 「약관의 규제에 관한 법률」을 위반한 경우\n2) 사기ㆍ횡령ㆍ배임 등 타인의 재산을 영득하거나 편취하는 죄에 관련된 민사소송에서 패소의 확정판결을 받았거나 민사상 화해를 한 경우\n3) 사기ㆍ횡령ㆍ배임 등 타인의 재산을 영득하거나 편취하는 죄를 범하여 형을 선고받은 경우\n라. 가맹점사업자의 부담\n마. 영업활동에 관한 조건과 제한\n바. 가맹사업의 영업 개시에 관한 상세한 절차와 소요기간\n사. 가맹본부의 경영 및 영업활동 등에 대한 지원과 교육ㆍ훈련에 대한 설명\n아. 가맹본부의 직영점(가맹본부의 책임과 계산 하에 직접 운영하는 점포를 말한다. 이하 같다) 현황(직영점의 운영기간 및 매출에 관한 사항을 포함한다)"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«점포환경개선» : LegalTerm .franchiseTransactions :=
  ⟨"점포환경개선", "제2조제11호", "\"점포환경개선\"이란 가맹점 점포의 기존 시설, 장비, 인테리어 등을 새로운 디자인이나 품질의 것으로 교체하거나 신규로 설치하는 것을 말한다. 이 경우 점포의 확장 또는 이전을 수반하거나 수반하지 아니하는 경우를 모두 포함한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«영업지역» : LegalTerm .franchiseTransactions :=
  ⟨"영업지역", "제2조제12호", "\"영업지역\"이란 가맹점사업자가 가맹계약에 따라 상품 또는 용역을 판매하는 지역을 말한다."⟩

/-- 제15조의3제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .franchiseTransactions :=
  ⟨"공제조합", "제15조의3제1항", .optional, "가맹본부는 제15조의2제1항제3호에 따른 공제사업을 영위하기 위하여 공정거래위원회의 인가를 받아 공제조합(이하 \"공제조합\"이라 한다)을 설립할 수 있다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«가맹사업거래분쟁조정협의회» : Institution .franchiseTransactions :=
  ⟨"가맹사업거래분쟁조정협의회", "제16조제1항", .required, "가맹사업에 관한 분쟁을 조정하기 위하여 「독점규제 및 공정거래에 관한 법률」 제72조제1항에 따른 한국공정거래조정원(이하 \"조정원\"이라 한다)에 가맹사업거래분쟁조정협의회(이하 \"협의회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 소규모가맹본부에 대한 적용배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제1항제1호. 소규모가맹본부에 대한 적용배제 등 중 ‘100만원 이내’(원 단위). -/
abbrev amount3p1i1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제3조제1항제2호. 소규모가맹본부에 대한 적용배제 등 중 ‘2억원 이내’(원 단위). -/
abbrev amount3p1i2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제6조의3제1항. 정보공개서 등록의 거부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의3제1항제3호. 정보공개서 등록의 거부 등 중 ‘1년 미만’. -/
abbrev bound6s3p1i3 (years : Nat) : Prop :=
  years < 1

/-- 제6조의4제1항. 정보공개서 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조의5제2항. 가맹금 예치 등 중 ‘7일 이내’. -/
abbrev bound6s5p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제6조의5제3항. 가맹금 예치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의5제3항. 가맹금 예치 등 중 ‘10일 이내’. -/
abbrev bound6s5p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제6조의5제6항. 가맹금 예치 등 중 ‘30일 이내’. -/
abbrev bound6s5p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조의5제7항. 가맹금 예치 등 중 ‘10일 이내’. -/
abbrev bound6s5p7 (days : Nat) : Prop :=
  days ≤ 10

/-- 제7조제3항. 정보공개서의 제공의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 허위ㆍ과장된 정보제공 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제5항. 허위ㆍ과장된 정보제공 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 가맹금의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 가맹금의 반환 중 ‘1개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제1항제1호. 가맹금의 반환 중 ‘4개월 이내’. -/
abbrev bound10p1i1 (months : Nat) : Prop :=
  months ≤ 4

/-- 제10조제1항제3호. 가맹금의 반환 중 ‘4개월 이내’. -/
abbrev bound10p1i3 (months : Nat) : Prop :=
  months ≤ 4

/-- 제10조제1항제4호. 가맹금의 반환 중 ‘4개월 이내’. -/
abbrev bound10p1i4 (months : Nat) : Prop :=
  months ≤ 4

/-- 제11조제1항. 가맹계약서의 기재사항 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 불공정거래행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6

/-- 제12조의2제2항. 부당한 점포환경개선 강요 금지 등 중 ‘100분의 40 이내’. -/
abbrev ratio12s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제12조의3제2항. 부당한 영업시간 구속 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의5. 보복조치의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제3항. 가맹계약의 갱신 등 중 ‘15일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제14조제1항. 가맹계약해지의 제한 중 ‘2개월 이상’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≥ 2

/-- 제14조제1항. 가맹계약해지의 제한 중 ‘2회 이상’. -/
abbrev bound14p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제14조의3제1항. 가맹점사업자단체의 등록 등 중 각 호의 결합(모두). -/
abbrev allItems14s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제14조의3제4항. 가맹점사업자단체의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제3항. 자율규약 중 ‘60일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조의2제1항. 가맹점사업자피해보상보험계약 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제3항. 협의회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제4항. 협의회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes19p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제20조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제7항. 조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제3항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제4항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 가맹거래사 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제2항. 가맹거래사의 등록 중 ‘5년마다’. -/
abbrev cycle29p2 (years : Nat) : Prop :=
  years = 5

/-- 제31조제1항. 가맹거래사의 등록취소와 자격정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조의2제4항. 가맹사업거래에 대한 교육 등 중 ‘3개월 이내’. -/
abbrev bound31s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제1항. 조사개시대상의 제한 등 중 ‘3년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제2항. 시정권고 중 ‘10일 이내’. -/
abbrev bound34p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제34조의2제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems34s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제34조의4제1항. 이행강제금 중 ‘200만원 이하’(원 단위). -/
abbrev amount34s4p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제35조제4항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제2항. 권한의 위임과 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제41조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제41조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound41p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound41p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 ‘1억원이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제43조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제1항제2호. 과태료 중 ‘2회이상’. -/
abbrev bound43p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제43조제3항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p3n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제4항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p4n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p4n3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제43조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount43p5 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제43조제6항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제43조제6항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p6 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제7항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제7항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount43p7 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FranchiseTransactions
