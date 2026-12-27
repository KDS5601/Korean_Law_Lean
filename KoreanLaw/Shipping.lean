import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해운법 -/

namespace KoreanLaw.Shipping

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해운업» : LegalTerm .shipping :=
  ⟨"해운업", "제2조제1호", "“해운업”이란 해상여객운송사업, 해상화물운송사업, 해운중개업, 해운대리점업, 선박대여업 및 선박관리업을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«여객선» : LegalTerm .shipping :=
  ⟨"여객선", "제2조제1호의2", "“여객선”이란 「선박안전법」 제2조제10호에 따른 선박으로서 해양수산부령으로 정하는 선박을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해상여객운송사업» : LegalTerm .shipping :=
  ⟨"해상여객운송사업", "제2조제2호", "“해상여객운송사업”이란 해상이나 해상과 접하여 있는 내륙수로(內陸水路)에서 여객선 또는 「선박법」 제1조의2제1항제1호에 따른 수면비행선박(이하 “여객선등”이라 한다)으로 사람 또는 사람과 물건을 운송하거나 이에 따르는 업무를 처리하는 사업으로서 「항만운송사업법」 제2조제4항에 따른 항만운송관련사업 외의 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해상화물운송사업» : LegalTerm .shipping :=
  ⟨"해상화물운송사업", "제2조제3호", "“해상화물운송사업”이란 해상이나 해상과 접하여 있는 내륙수로에서 선박[예선(曳船)에 결합된 부선(艀船)을 포함한다. 이하 같다]으로 물건을 운송하거나 이에 수반되는 업무(용대선을 포함한다)를 처리하는 사업(수산업자가 어장에서 자기의 어획물이나 그 제품을 운송하는 사업은 제외한다)으로서 「항만운송사업법」 제2조제2항에 따른 항만운송사업 외의 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«용대선» : LegalTerm .shipping :=
  ⟨"용대선", "제2조제4호", "“용대선(傭貸船)”이란 해상여객운 송사업이나 해상화물운송사업을 경영하는 자 사이 또는 해상여객운송사업이나 해상화물운송사업을 경영하는 자와 외국인 사이에 사람 또는 물건을 운송하기 위하여 선박의 전부 또는 일부를 용선(傭船)하거나 대선(貸船)하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해운중개업» : LegalTerm .shipping :=
  ⟨"해운중개업", "제2조제5호", "“해운중개업”이란 해상화물운송의 중개, 선박의 대여ㆍ용대선 또는 매매를 중개하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해운대리점업» : LegalTerm .shipping :=
  ⟨"해운대리점업", "제2조제6호", "“해운대리점업”이란 해상여객운송사업이나 해상화물운송사업을 경영하는 자(외국인 운송사업자를 포함한다)를 위하여 통상(通常) 그 사업에 속하는 거래를 대리(代理)하는 사업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«선박대여업» : LegalTerm .shipping :=
  ⟨"선박대여업", "제2조제7호", "“선박대여업”이란 해상여객운송사업이나 해상화물운송사업을 경영하는 자 외의 자 본인이 소유하고 있는 선박(소유권을 이전받기로 하고 임차한 선박을 포함한다)을 다른 사람(외국인을 포함한다)에게 대여하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«선박관리업» : LegalTerm .shipping :=
  ⟨"선박관리업", "제2조제8호", "“선박관리업”이란 「선박관리산업발전법」 제2조제1호에 규정된 국내외의 해상운송인, 선박대여업을 경영하는 자, 관공선 운항자, 조선소, 해상구조물 운영자, 그 밖의 「선원법」상의 선박소유자로부터 기술적ㆍ상업적 선박관리, 해상구조물관리 또는 선박시운전 등의 업무의 전부 또는 일부를 수탁(국외의 선박관리사업자로부터 그 업무의 전부 또는 일부를 수탁하여 행하는 사업을 포함한다)하여 관리활동을 영위하는 업(業)을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«선박현대화지원사업» : LegalTerm .shipping :=
  ⟨"선박현대화지원사업", "제2조제9호", "“선박현대화지원사업”이란 정부가 선정한 해운업자가 정부의 재정지원 또는 금융지원을 받아 낡은 선박을 대체하거나 새로이 건조하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«화주» : LegalTerm .shipping :=
  ⟨"화주", "제2조제10호", "“화주(貨主)”란 해상화물 운송을 위해 제2호 또는 제3호의 사업에 종사하는 자와 화물의 운송계약을 체결하는 당사자(「물류정책기본법」 제2조제1항제11호에 따른 국제물류주선업에 종사하는 자를 포함한다)를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«안전관리종사자» : LegalTerm .shipping :=
  ⟨"안전관리종사자", "제2조제11호", "“안전관리종사자”란 여객선 안전운항을 위한 직무를 수행하는 사람으로서 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 선장\n나. 해원\n다. 제22조에 따른 선박운항관리자\n라. 「해상교통안전법」 제60조제2항에 따른 해사안전감독관\n마. 그 밖에 해양수산부령으로 정하는 사람"⟩

/-- 제9조제3항. 설치 선언. -/
def «설치».«여객선고객만족도평가위원회» : Institution .shipping :=
  ⟨"여객선고객만족도평가위원회", "제9조제3항", .optional, "해양수산부장관은 다음 각 호의 사항을 심의하기 위하여 필요한 경우 여객선고객만족도평가위원회를 구성ㆍ운영할 수 있다.\n1. 고객만족도평가의 방법\n2. 고객만족도평가의 기준\n3. 그 밖에 해양수산부장관이 고객만족도평가와 관련하여 심의가 필요하다고 인정하는 사항"⟩

/-- 제37조의3제1항. 설치 선언. -/
def «설치».«해운산업발전위원회» : Institution .shipping :=
  ⟨"해운산업발전위원회", "제37조의3제1항", .required, "해운산업의 건전한 발전과 경쟁력 강화에 관하여 필요한 사항을 관계 중앙행정기관 등과 협의ㆍ심의하기 위하여 해양수산부에 해운산업발전위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제41조제4항. 재정지원. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제53조제2항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제2항에 따라 위탁받은 업무에 종사하는 해운진흥을 목적으로 설립된 법인이나 단체, 공공기관의 임직원 및 제21조제2항에 따른 여객선운항관리규정심사위원회의 위원 중 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제58조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제56조, 제57조 또는 제57조의2 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제4항. 「관광진흥법」에 따른 관광객 이용시설업 등록의제 중 ‘14일 이내’. -/
abbrev bound4s2p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제7조제2항. 국내지사의 설치신고 중 ‘2일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제8조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조. 선박의 최소운항기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조. 선박의 최소운항기간 중 ‘1년 이상’. -/
abbrev bound10 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조제2항. 운임과 요금 중 ‘7일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조의2제2항. 운송약관 신고 중 ‘5일 이내’. -/
abbrev bound11s2p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제12조제2항. 사업계획의 변경 중 ‘2일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제15조제6항. 보조항로의 지정과 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 여객선의 운항명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 사업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 사업의 승계 중 ‘90일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제17조제5항. 사업의 승계 중 ‘5일 이내’. -/
abbrev bound17p5 (days : Nat) : Prop :=
  days ≤ 5

/-- 제19조제1항. 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제19조제1항. 면허의 취소 등 중 ‘6개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항. 면허의 취소 등 중 ‘10억원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제19조제1항. 면허의 취소 등 중 ‘1억원 이하’(원 단위). -/
abbrev amount19p1n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제19조제1항제5호. 면허의 취소 등 중 ‘2개월 이내’. -/
abbrev bound19p1i5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제19조제1항제7호. 면허의 취소 등 중 ‘15일 이내’. -/
abbrev bound19p1i7 (days : Nat) : Prop :=
  days ≤ 15

/-- 제19조제1항제8호. 면허의 취소 등 중 ‘1개월 이내’. -/
abbrev bound19p1i8 (months : Nat) : Prop :=
  months ≤ 1

/-- 제19조제2항. 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항제2호. 면허의 취소 등 중 ‘90일 이내’. -/
abbrev bound19p2i2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제19조제2항제3호. 면허의 취소 등 중 ‘90일 이내’. -/
abbrev bound19p2i3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제21조의5제2항. 안전관리책임자 중 ‘10일 이내’. -/
abbrev bound21s5p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제24조제5항. 사업의 등록 중 ‘2일 이내’. -/
abbrev bound24p5 (days : Nat) : Prop :=
  days ≤ 2

/-- 제25조제3항. 사업등록의 특례 중 ‘2일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제26조제2항. 외국인의 국내지사 설치신고 중 ‘2일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 2

/-- 제27조의2제1항. 등록의 취소 등 중 ‘2년 이상’. -/
abbrev bound27s2p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제28조제1항. 운임 및 요금의 공표 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제5항. 운임 및 요금의 공표 등 중 ‘2일 이내’. -/
abbrev bound28p5 (days : Nat) : Prop :=
  days ≤ 2

/-- 제29조제3항. 운임 등의 협약 중 ‘2일 이내’. -/
abbrev bound29p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제29조제5항. 운임 등의 협약 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의2제2항. 화물운송의 계약 등 중 각 호의 결합(모두). -/
abbrev allItems29s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제29조의2제2항. 화물운송의 계약 등 중 ‘3개월 이상’. -/
abbrev bound29s2p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제31조제1항. 외항화물운송사업자 등의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제3항. 외항화물운송사업자 등의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항. 등록의 취소 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조제1항. 해운산업장기발전계획 중 ‘5년마다’. -/
abbrev cycle37p1 (years : Nat) : Prop :=
  years = 5

/-- 제37조제2항. 해운산업장기발전계획 중 각 호의 결합(모두). -/
abbrev allItems37p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제38조제1항. 선박확보 등을 위한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 선박현대화지원사업을 위한 자금조성 등 중 ‘매년’의 주기. -/
abbrev annual39p1 (years : Nat) : Prop :=
  years = 1

/-- 제39조제2항. 선박현대화지원사업을 위한 자금조성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2제3항. 전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의2제3항. 전문기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound40s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제41조제2항. 재정지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제4항. 재정지원 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation41p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조의3제2항. 유가보조금의 지급정지 등 중 ‘6개월 이내’. -/
abbrev bound41s3p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제41조의3제2항. 유가보조금의 지급정지 등 중 ‘1년 이내’. -/
abbrev bound41s3p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제46조제1항. 대항조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조의3제1항. 우수 선화주기업의 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조의3제1항제2호. 우수 선화주기업의 인증의 취소 중 ‘3회 이상’. -/
abbrev bound47s3p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제47조의3제1항제4호. 우수 선화주기업의 인증의 취소 중 ‘3회 이상’. -/
abbrev bound47s3p1i4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제47조의4제3항. 인증전담기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s4p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조의5. 인증전담기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제1항. 보고 및 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10

/-- 제50조제2항. 보고 및 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제51조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제56조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item1s2 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제57조. 벌칙 중 ‘1년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 1

/-- 제57조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제57조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount57s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제58조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare58 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제59조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제59조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제59조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount59p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제59조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p3 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 item2 item3 item3s2 item3s3 item3s4 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item5

/-- 제59조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount59p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Shipping
