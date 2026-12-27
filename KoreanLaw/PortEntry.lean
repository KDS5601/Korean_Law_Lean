import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선박의 입항 및 출항 등에 관한 법률 -/

namespace KoreanLaw.PortEntry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«무역항» : LegalTerm .portEntry :=
  ⟨"무역항", "제2조제1호", "“무역항”이란 「항만법」 제2조제2호에 따른 항만을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«무역항의 수상구역등» : LegalTerm .portEntry :=
  ⟨"무역항의 수상구역등", "제2조제2호", "“무역항의 수상구역등”이란 무역항의 수상구역과 「항만법」 제2조제5호가목1)의 수역시설 중 수상구역 밖의 수역시설로서 관리청이 지정ㆍ고시한 것을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«관리청» : LegalTerm .portEntry :=
  ⟨"관리청", "제2조제2호의2", "“관리청”이란 무역항의 수상구역등에서 선박의 입항 및 출항 등에 관한 행정업무를 수행하는 다음 각 목의 구분에 따른 행정관청을 말한다.\n가. 「항만법」 제3조제2항제1호에 따른 국가관리무역항: 해양수산부장관\n나. 「항만법」 제3조제2항제2호에 따른 지방관리무역항: 특별시장ㆍ광역시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«선박» : LegalTerm .portEntry :=
  ⟨"선박", "제2조제3호", "“선박”이란 「선박법」 제1조의2제1항에 따른 선박을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«예선» : LegalTerm .portEntry :=
  ⟨"예선", "제2조제4호", "“예선”(曳船)이란 「선박안전법」 제2조제13호에 따른 예인선(曳引船)(이하 “예인선”이라 한다) 중 무역항의 수상구역등에 출입하거나 이동하는 선박을 끌어당기거나 밀어서 이안(離岸)ㆍ접안(接岸)ㆍ계류(繫留)를 보조하는 선박을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«우선피항선» : LegalTerm .portEntry :=
  ⟨"우선피항선", "제2조제5호", "“우선피항선”(優先避航船)이란 주로 무역항의 수상구역에서 운항하는 선박으로서 다른 선박의 진로를 피하여야 하는 다음 각 목의 선박을 말한다.\n가. 「선박법」 제1조의2제1항제3호에 따른 부선(艀船)[예인선이 부선을 끌거나 밀고 있는 경우의 예인선 및 부선을 포함하되, 예인선에 결합되어 운항하는 압항부선(押航艀船)은 제외한다]\n나. 주로 노와 삿대로 운전하는 선박\n다. 예선\n라. 「항만운송사업법」 제26조의3제1항에 따라 항만운송관련사업을 등록한 자가 소유한 선박\n마. 「해양환경관리법」 제70조제1항에 따라 해양환경관리업을 등록한 자가 소유한 선박 또는 「해양폐기물 및 해양오염퇴적물 관리법」 제19조제1항에 따라 해양폐기물관리업을 등록한 자가 소유한 선박(폐기물해양배출업으로 등록한 선박은 제외한다)\n바. 가목부터 마목까지의 규정에 해당하지 아니하는 총톤수 20톤 미만의 선박"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«정박» : LegalTerm .portEntry :=
  ⟨"정박", "제2조제6호", "“정박”(碇泊)이란 선박이 해상에서 닻을 바다 밑바닥에 내려놓고 운항을 멈추는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«정박지» : LegalTerm .portEntry :=
  ⟨"정박지", "제2조제7호", "“정박지”(碇泊地)란 선박이 정박할 수 있는 장소를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«정류» : LegalTerm .portEntry :=
  ⟨"정류", "제2조제8호", "“정류”(停留)란 선박이 해상에서 일시적으로 운항을 멈추는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«계류» : LegalTerm .portEntry :=
  ⟨"계류", "제2조제9호", "“계류”란 선박을 다른 시설에 붙들어 매어 놓는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«계선» : LegalTerm .portEntry :=
  ⟨"계선", "제2조제10호", "“계선”(繫船)이란 선박이 운항을 중지하고 정박하거나 계류하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«항로» : LegalTerm .portEntry :=
  ⟨"항로", "제2조제11호", "“항로”란 선박의 출입 통로로 이용하기 위하여 제10조에 따라 지정ㆍ고시한 수로를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«위험물» : LegalTerm .portEntry :=
  ⟨"위험물", "제2조제12호", "“위험물”이란 화재ㆍ폭발 등의 위험이 있거나 인체 또는 해양환경에 해를 끼치는 물질로서 해양수산부령으로 정하는 것을 말한다. 다만, 선박의 항행 또는 인명의 안전을 유지하기 위하여 해당 선박에서 사용하는 위험물은 제외한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«위험물취급자» : LegalTerm .portEntry :=
  ⟨"위험물취급자", "제2조제13호", "“위험물취급자”란 제37조제1항제1호에 따른 위험물운송선박의 선장 및 위험물을 취급하는 사람을 말한다."⟩

/-- 제25조의3제6항. 설치 선언. -/
def «설치».«예선서비스평가위원회» : Institution .portEntry :=
  ⟨"예선서비스평가위원회", "제25조의3제6항", .optional, "해양수산부장관은 제1항에 따른 서비스평가의 방법, 제2항 및 제3항에 따른 우수 또는 부진 예선업자의 기준 등에 관한 사항을 심의하기 위하여 예선서비스평가위원회를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제35조제6항. 돌핀 계류시설 운영자의 안전장비 구비. -/
abbrev equipment (dolphinBerth designatedDangerousGoods prescribedEquipment : Prop) (grossTons :
    Nat) : Prop :=
  dolphinBerth ∧ designatedDangerousGoods ∧ 50000 ≤ grossTons → prescribedEquipment

/-- 제40조제8항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제6항에 따라 한국자산관리공사가 장애물의 처리를 대행하는 경우에 한국자산관리공사의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application3 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제24조제2항제4호. 예선업의 등록 등 중 ‘12년 이하’. -/
abbrev bound24p2i4 (years : Nat) : Prop :=
  years ≤ 12

/-- 제24조제3항. 예선업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 예선업의 등록 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item3s2 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5

/-- 제26조. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound26 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제1항. 과징금 처분 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조. 권리와 의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제3항. 예선운영협의회 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의2제1항. 위험물 관련 자료제출의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제4항. 교육기관의 지정 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조제4항. 교육기관의 지정 및 취소 등 중 ‘6개월 이내’. -/
abbrev bound36p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조제4항제4호. 교육기관의 지정 및 취소 등 중 ‘2년 이상’. -/
abbrev bound36p4i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제37조제2항. 선박수리의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제40조제3항. 장애물의 제거 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제2항. 선박경기 등 행사의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 부유물에 대한 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제4항. 항만운영정보시스템의 사용 등 중 ‘6개월 이내’. -/
abbrev bound50p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제51조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조. 벌칙 중 ‘2년 이하’. -/
abbrev bound54 (years : Nat) : Prop :=
  years ≤ 2

/-- 제54조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제55조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제55조. 벌칙 중 ‘1년 이하’. -/
abbrev bound55 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount55 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제56조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 item13 item13s2 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item13s2 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제56조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제57조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제58조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare58 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제59조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제59조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제59조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item15 item15s2 item16 item17 item18 item19 item20 item21 item22 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item15 ∨ item15s2 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22

/-- 제59조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount59p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.PortEntry
