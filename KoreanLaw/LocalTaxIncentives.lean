import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방세특례제한법 -/

namespace KoreanLaw.LocalTaxIncentives

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«고유업무» : LegalTerm .localTaxIncentives :=
  ⟨"고유업무", "제2조제1항제1호", "“고유업무”란 법령에서 개별적으로 규정한 업무와 법인등기부에 목적사업으로 정하여진 업무를 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«수익사업» : LegalTerm .localTaxIncentives :=
  ⟨"수익사업", "제2조제1항제2호", "“수익사업”이란 「법인세법」 제4조제3항에 따른 수익사업을 말한다."⟩

/-- 제2조제1항제2호의2. 정의 선언. -/
def «정의».«주택» : LegalTerm .localTaxIncentives :=
  ⟨"주택", "제2조제1항제2호의2", "“주택”이란 「지방세법」 제104조제3호에 따른 주택을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«공동주택» : LegalTerm .localTaxIncentives :=
  ⟨"공동주택", "제2조제1항제3호", "“공동주택”이란 「주택법」 제2조제3호에 따른 공동주택을 말하되 기숙사는 제외한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«수도권» : LegalTerm .localTaxIncentives :=
  ⟨"수도권", "제2조제1항제4호", "“수도권”이란 「수도권정비계획법」 제2조제1호에 따른 수도권을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«과밀억제권역» : LegalTerm .localTaxIncentives :=
  ⟨"과밀억제권역", "제2조제1항제5호", "“과밀억제권역”이란 「수도권정비계획법」 제6조제1항제1호에 따른 과밀억제권역을 말한다."⟩

/-- 제2조제1항제5호의2. 정의 선언. -/
def «정의».«인구감소지역» : LegalTerm .localTaxIncentives :=
  ⟨"인구감소지역", "제2조제1항제5호의2", "“인구감소지역”이란 「지방자치분권 및 균형성장에 관한 특별법」 제2조제12호에 따른 인구감소지역을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«지방세 특례» : LegalTerm .localTaxIncentives :=
  ⟨"지방세 특례", "제2조제1항제6호", "“지방세 특례”란 세율의 경감, 세액감면, 세액공제, 과세표준 공제, 중과세 배제 및 재산세 과세대상 구분전환 등을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«재산세» : LegalTerm .localTaxIncentives :=
  ⟨"재산세", "제2조제1항제7호", "“재산세”란 「지방세법」 제111조에 따라 부과된 세액을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«직접 사용» : LegalTerm .localTaxIncentives :=
  ⟨"직접 사용", "제2조제1항제8호", "“직접 사용”이란 부동산ㆍ차량ㆍ건설기계ㆍ선박ㆍ항공기 등의 소유자(「신탁법」 제2조에 따른 수탁자 및 이 법 제185조에 따른 위탁자를 포함하며, 신탁등기를 하는 경우만 해당한다)가 해당 부동산ㆍ차량ㆍ건설기계ㆍ선박ㆍ항공기 등을 사업 또는 업무의 목적이나 용도에 맞게 사용(이 법에서 임대를 목적 사업 또는 업무로 규정한 경우 외에는 임대하여 사용하는 경우는 제외한다)하는 것을 말한다."⟩

/-- 제2조제1항제8호의2. 정의 선언. -/
def «정의».«매각ㆍ증여» : LegalTerm .localTaxIncentives :=
  ⟨"매각ㆍ증여", "제2조제1항제8호의2", "“매각ㆍ증여”란 이 법에 따라 지방세를 감면받은 자가 해당 부동산, 차량, 선박 등을 매매, 교환, 증여 등 유상이나 무상으로 소유권을 이전하는 것을 말한다. 다만, 대통령령으로 정하는 소유권 이전은 제외한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«내국인» : LegalTerm .localTaxIncentives :=
  ⟨"내국인", "제2조제1항제9호", "“내국인”이란 「지방세법」에 따른 거주자 및 내국법인을 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«과세연도» : LegalTerm .localTaxIncentives :=
  ⟨"과세연도", "제2조제1항제10호", "“과세연도”란 「지방세법」에 따른 과세기간 또는 사업연도를 말한다."⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«과세표준신고» : LegalTerm .localTaxIncentives :=
  ⟨"과세표준신고", "제2조제1항제11호", "“과세표준신고”란 「지방세법」 제95조, 제103조의5 및 제103조의23에 따른 과세표준의 신고를 말한다."⟩

/-- 제2조제1항제12호. 정의 선언. -/
def «정의».«익금» : LegalTerm .localTaxIncentives :=
  ⟨"익금", "제2조제1항제12호", "“익금(益金)”이란 「소득세법」 제24조에 따른 총수입금액 또는 「법인세법」 제14조에 따른 익금을 말한다."⟩

/-- 제2조제1항제13호. 정의 선언. -/
def «정의».«손금» : LegalTerm .localTaxIncentives :=
  ⟨"손금", "제2조제1항제13호", "“손금(損金)”이란 「소득세법」 제27조에 따른 필요경비 또는 「법인세법」 제14조에 따른 손금을 말한다."⟩

/-- 제2조제1항제14호. 정의 선언. -/
def «정의».«이월과세» : LegalTerm .localTaxIncentives :=
  ⟨"이월과세", "제2조제1항제14호", "“이월과세(移越課稅)”란 개인이 해당 사업에 사용되는 사업용고정자산 등(이하 이 호에서 “종전사업용고정자산등”이라 한다)을 현물출자(現物出資) 등을 통하여 법인에 양도하는 경우 이를 양도하는 개인에 대해서는 「지방세법」 제103조에 따른 양도소득에 대한 개인지방소득세 (이하 “양도소득분 개인지방소득세”라 한다)를 과세하지 아니하고, 그 대신 이를 양수한 법인이 그 사업용고정자산 등을 양도하는 경우 개인이 종전사업용고정자산등을 그 법인에 양도한 날이 속하는 과세기간에 다른 양도자산이 없다고 보아 계산한 같은 법 제103조의3에 따른 양도소득에 대한 개인지방소득세 산출세액(이하 “양도소득분 개인지방소득 산출세액”이라 한다) 상당액을 법인지방소득세로 납부하는 것을 말한다."⟩

/-- 제36조의3제3항. 정의 선언. -/
def «정의».«주택을 소유한 사실이 없는 경우» : LegalTerm .localTaxIncentives :=
  ⟨"주택을 소유한 사실이 없는 경우", "제36조의3제3항", "제1항에서 “주택을 소유한 사실이 없는 경우”란 다음 각 호의 어느 하나에 해당하는 경우를 말한다.\n1. 상속으로 주택의 공유지분을 소유(주택 부속토지의 공유지분만을 소유하는 경우를 포함한다)하였다가 그 지분을 모두 처분한 경우\n2. 「국토의 계획 및 이용에 관한 법률」 제6조에 따른 도시지역(취득일 현재 도시지역을 말한다)이 아닌 지역에 건축되어 있거나 면의 행정구역(수도권은 제외한다)에 건축되어 있는 주택으로서 다음 각 목의 어느 하나에 해당하는 주택을 소유한 자가 그 주택 소재지역에 거주하다가 다른 지역[해당 주택 소재지역인 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도(관할 구역 안에 지방자치단체인 시ㆍ군이 없는 특별자치도를 말한다) 및 시ㆍ군 이외의 지역을 말한다]으로 이주한 경우. 이 경우 그 주택을 감면대상 주택 취득일 전에 처분했거나 감면대상 주택 취득일부터 3개월 이내에 처분한 경우로 한정한다.\n가. 사용 승인 후 20년 이상 경과된 단독주택\n나. 85제곱미터 이하인 단독주택\n다. 상속으로 취득한 주택\n3. 전용면적 20제곱미터 이하인 주택을 소유하고 있거나 처분한 경우. 다만, 전용면적 20제곱미터 이하인 주택을 둘 이상 소유했거나 소유하고 있는 경우는 제외한다.\n4. 취득일 현재 「지방세법」 제4조제2항에 따라 산출한 시가표준액이 100만원 이하인 주택을 소유하고 있거나 처분한 경우\n5. 제36조의4제1항에 따라 전세사기피해주택을 소유하고 있거나 처분한 경우\n6. 제1항제1호 각 목의 주택 중 취득당시가액이 2억원(수도권은 3억원으로 한다) 이하이고 임차인으로서 1년 이상 상시 거주(「주민등록법」에 따른 전입신고를 하고 계속하여 거주하는 것을 말한다)한 주택을 2024년 1월 1일부터 2025년 12월 31일까지의 기간 중에 취득하여 제1항에 따른 감면을 받은 경우. 다만, 제4항에 따라 추징된 경우는 제외한다."⟩

/-- 제84조제3항. 정의 선언. -/
def «정의».«미집행» : LegalTerm .localTaxIncentives :=
  ⟨"미집행", "제84조제3항", "제1항 및 제2항에서 “미집행”이란 「국토의 계획 및 이용에 관한 법률」 제88조에 따른 실시계획의 인가(다른 법률에 따라 의제되는 경우를 포함한다)나 그에 상당하는 절차가 진행되지 아니한 경우를 말한다. 다만, 「도시 및 주거환경정비법」 제35조에 따른 조합설립인가를 받은 날부터 3년이 되는 날까지 같은 법 제50조에 따른 사업시행계획인가를 신청(해당 신청을 통하여 같은 법 제57조에 따라 「국토의 계획 및 이용에 관한 법률」 제88조에 따른 실시계획의 인가가 의제되지 아니한 경우는 신청이 없었던 것으로 본다)하지 아니한 경우는 제외한다."⟩

/-- 제103조제2항. 정의 선언. -/
def «정의».«연구 및 인력개발을 위한 시설» : LegalTerm .localTaxIncentives :=
  ⟨"연구 및 인력개발을 위한 시설", "제103조제2항", "제1항에서 “연구 및 인력개발을 위한 시설”이란 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 연구시험용 시설로서 대통령령으로 정하는 시설\n2. 직업훈련용 시설로서 대통령령으로 정하는 시설\n3. 삭제"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제4항. 농업법인 설립등기 등록면허세 면제 기한. 연월일 여덟 자리 기준. -/
abbrev exemption (farmCorporationFormationEntry exemptRegistrationTax : Prop) (date : Nat) : Prop :=
  farmCorporationFormationEntry ∧ date ≤ 20201231 → exemptRegistrationTax

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 조례에 따른 지방세 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제1항. 자경농민의 농지 등에 대한 감면 중 ‘2년 이상’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제6조제1항제2호. 자경농민의 농지 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound6p1i2 (years : Nat) : Prop :=
  years < 2

/-- 제6조제2항. 자경농민의 농지 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제4항. 자경농민의 농지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound6p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제6조제4항. 자경농민의 농지 등에 대한 감면 중 ‘60일 이내’. -/
abbrev bound6p4n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조제4항제1호. 자경농민의 농지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound6p4i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제6조제4항제2호. 자경농민의 농지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound6p4i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제6조제4항제4호. 자경농민의 농지 등에 대한 감면 중 ‘3년 미만’. -/
abbrev bound6p4i4 (years : Nat) : Prop :=
  years < 3

/-- 제8조제4항. 농지확대개발을 위한 면제 등 중 ‘2년 이내’. -/
abbrev bound8p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제1항. 자영어민 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 농업법인에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 농업법인에 대한 감면 중 ‘2년 이내’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조제1항. 농업법인에 대한 감면 중 ‘4년 이내’. -/
abbrev bound11p1n2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제11조제3항. 농업법인에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항제2호. 농업법인에 대한 감면 중 ‘3년 미만’. -/
abbrev bound11p3i2 (years : Nat) : Prop :=
  years < 3

/-- 제11조제3항제3호. 농업법인에 대한 감면 중 ‘5년 미만’. -/
abbrev bound11p3i3 (years : Nat) : Prop :=
  years < 5

/-- 제12조제1항. 어업법인에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제3항. 어업법인에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제3항제2호. 어업법인에 대한 감면 중 ‘3년 미만’. -/
abbrev bound12p3i2 (years : Nat) : Prop :=
  years < 3

/-- 제12조제3항제3호. 어업법인에 대한 감면 중 ‘5년 미만’. -/
abbrev bound12p3i3 (years : Nat) : Prop :=
  years < 5

/-- 제13조제2항. 한국농어촌공사의 농업 관련 사업에 대한 감면 중 ‘2년 이내’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항. 농어촌 주택개량에 대한 감면 중 ‘1년 이상’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제1항제1호. 농어촌 주택개량에 대한 감면 중 ‘280만원 이하’(원 단위). -/
abbrev amount16p1i1 (won : Nat) : Prop :=
  won ≤ 2800000

/-- 제16조제2항. 농어촌 주택개량에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항제3호. 농어촌 주택개량에 대한 감면 중 ‘2년 미만’. -/
abbrev bound16p2i3 (years : Nat) : Prop :=
  years < 2

/-- 제17조제1항. 장애인용 자동차에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항제2호. 장애인용 자동차에 대한 감면 중 ‘15명 이하’. -/
abbrev bound17p1i2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제17조제3항. 장애인용 자동차에 대한 감면 중 ‘1년 이내’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항. 노인복지시설에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항제2호. 노인복지시설에 대한 감면 중 ‘2년 미만’. -/
abbrev bound20p2i2 (years : Nat) : Prop :=
  years < 2

/-- 제22조제2항. 사회복지법인등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제2항제1호. 사회복지법인등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound22p2i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제2항제3호. 사회복지법인등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound22p2i3 (years : Nat) : Prop :=
  years < 2

/-- 제22조제2항제4호. 사회복지법인등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound22p2i4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제2항제5호. 사회복지법인등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound22p2i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조의2제1항. 출산 및 양육 지원을 위한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의2제1항. 출산 및 양육 지원을 위한 감면 중 ‘18세 미만’. -/
abbrev bound22s2p1 (age : Nat) : Prop :=
  age < 18

/-- 제22조의2제1항. 출산 및 양육 지원을 위한 감면 중 ‘2명 이상’. -/
abbrev bound22s2p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제22조의2제1항. 출산 및 양육 지원을 위한 감면 중 ‘18세 미만’. -/
abbrev bound22s2p1n3 (age : Nat) : Prop :=
  age < 18

/-- 제22조의2제1항. 출산 및 양육 지원을 위한 감면 중 ‘3명 이상’. -/
abbrev bound22s2p1n4 (people : Nat) : Prop :=
  people ≥ 3

/-- 제22조의2제1항. 출산 및 양육 지원을 위한 감면 중 ‘18세 미만’. -/
abbrev bound22s2p1n5 (age : Nat) : Prop :=
  age < 18

/-- 제22조의2제1항. 출산 및 양육 지원을 위한 감면 중 ‘3명 이상’. -/
abbrev bound22s2p1n6 (people : Nat) : Prop :=
  people ≥ 3

/-- 제22조의2제1항. 출산 및 양육 지원을 위한 감면 중 ‘1명 이상’. -/
abbrev bound22s2p1n7 (people : Nat) : Prop :=
  people ≥ 1

/-- 제22조의2제1항. 출산 및 양육 지원을 위한 감면 중 ‘140만원 이하’(원 단위). -/
abbrev amount22s2p1 (won : Nat) : Prop :=
  won ≤ 1400000

/-- 제22조의2제1항제2호. 출산 및 양육 지원을 위한 감면 중 ‘15명 이하’. -/
abbrev bound22s2p1i2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제22조의2제2항. 출산 및 양육 지원을 위한 감면 중 ‘18세 미만’. -/
abbrev bound22s2p2 (age : Nat) : Prop :=
  age < 18

/-- 제22조의2제2항. 출산 및 양육 지원을 위한 감면 중 ‘18세 미만’. -/
abbrev bound22s2p2n2 (age : Nat) : Prop :=
  age < 18

/-- 제22조의2제2항. 출산 및 양육 지원을 위한 감면 중 ‘1명 이상’. -/
abbrev bound22s2p2n3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제22조의2제2항. 출산 및 양육 지원을 위한 감면 중 ‘140만원 이하’(원 단위). -/
abbrev amount22s2p2 (won : Nat) : Prop :=
  won ≤ 1400000

/-- 제22조의2제3항. 출산 및 양육 지원을 위한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의2제4항. 출산 및 양육 지원을 위한 감면 중 ‘1년 이내’. -/
abbrev bound22s2p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조의2제5항. 출산 및 양육 지원을 위한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 산업인력 등 지원을 위한 감면 중 ‘10배 이내’. -/
abbrev bound28p1 (multiple : Nat) : Prop :=
  multiple ≤ 10

/-- 제29조제1항. 국가유공자 등에 대한 감면 중 ‘60일 이내’. -/
abbrev bound29p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제29조제4항. 국가유공자 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제4항제2호. 국가유공자 등에 대한 감면 중 ‘15명 이하’. -/
abbrev bound29p4i2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제29조제5항. 국가유공자 등에 대한 감면 중 ‘1년 이내’. -/
abbrev bound29p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제3항. 공공임대주택 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제3항제1호. 공공임대주택 등에 대한 감면 중 ‘2년 이내’. -/
abbrev bound31p3i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제5항. 공공임대주택 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제5항. 공공임대주택 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound31p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조제6항제2호. 공공임대주택 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound31p6i2 (years : Nat) : Prop :=
  years < 2

/-- 제31조의2제1항. 준공 후 미분양 주택에 대한 감면 중 각 호의 결합(모두). -/
abbrev allItems31s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제31조의2제1항제2호. 준공 후 미분양 주택에 대한 감면 중 ‘6억원 이하’(원 단위). -/
abbrev amount31s2p1i2 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제31조의2제1항제3호. 준공 후 미분양 주택에 대한 감면 중 ‘2년 이상’. -/
abbrev bound31s2p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제31조의2제2항. 준공 후 미분양 주택에 대한 감면 중 ‘5년 이상’. -/
abbrev bound31s2p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제31조의2제2항. 준공 후 미분양 주택에 대한 감면 중 ‘5년 미만’. -/
abbrev bound31s2p2n2 (years : Nat) : Prop :=
  years < 5

/-- 제31조의3제1항. 장기일반민간임대주택 등에 대한 감면 중 ‘60일 이내’. -/
abbrev bound31s3p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제31조의3제1항. 장기일반민간임대주택 등에 대한 감면 중 ‘60일 이내’. -/
abbrev bound31s3p1n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제31조의3제3항. 장기일반민간임대주택 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의3제3항제1호. 장기일반민간임대주택 등에 대한 감면 중 ‘2년 이내’. -/
abbrev bound31s3p3i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조의3제5항. 장기일반민간임대주택 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s3p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의3제5항. 장기일반민간임대주택 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound31s3p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조의4제3항. 주택임대사업에 투자하는 부동산투자회사에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의4제3항제1호. 주택임대사업에 투자하는 부동산투자회사에 대한 감면 중 ‘2년 이내’. -/
abbrev bound31s4p3i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조의4제3항제3호. 주택임대사업에 투자하는 부동산투자회사에 대한 감면 중 ‘2년 미만’. -/
abbrev bound31s4p3i3 (years : Nat) : Prop :=
  years < 2

/-- 제31조의5제1항. 공공주택사업자의 임대 목적으로 주택 등을 매도하기로 약정을 체결한 자에 대한 감면 중 ‘60일 이내’. -/
abbrev bound31s5p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제31조의5제3항. 공공주택사업자의 임대 목적으로 주택 등을 매도하기로 약정을 체결한 자에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의5제3항제1호. 공공주택사업자의 임대 목적으로 주택 등을 매도하기로 약정을 체결한 자에 대한 감면 중 ‘1년 이내’. -/
abbrev bound31s5p3i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조의5제3항제2호. 공공주택사업자의 임대 목적으로 주택 등을 매도하기로 약정을 체결한 자에 대한 감면 중 ‘6개월 이내’. -/
abbrev bound31s5p3i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조제2항. 주택 공급 확대를 위한 감면 중 ‘60일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제33조제3항. 주택 공급 확대를 위한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제3항제3호. 주택 공급 확대를 위한 감면 중 ‘2년 미만’. -/
abbrev bound33p3i3 (years : Nat) : Prop :=
  years < 2

/-- 제33조의2제1항. 소형주택 공급 확대를 위한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의2제3항. 소형주택 공급 확대를 위한 감면 중 ‘5년 이내’. -/
abbrev bound33s2p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조의3제1항. 지방 소재 준공 후 미분양 아파트에 대한 감면 중 각 호의 결합(모두). -/
abbrev allItems33s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제33조의3제1항제3호. 지방 소재 준공 후 미분양 아파트에 대한 감면 중 ‘3억원 이하’(원 단위). -/
abbrev amount33s3p1i3 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제33조의3제1항제4호. 지방 소재 준공 후 미분양 아파트에 대한 감면 중 ‘2년 이상’. -/
abbrev bound33s3p1i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제33조의3제3항. 지방 소재 준공 후 미분양 아파트에 대한 감면 중 ‘2년 미만’. -/
abbrev bound33s3p3 (years : Nat) : Prop :=
  years < 2

/-- 제33조의3제4항. 지방 소재 준공 후 미분양 아파트에 대한 감면 중 각 호의 결합(모두). -/
abbrev allItems33s3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제33조의3제4항제2호. 지방 소재 준공 후 미분양 아파트에 대한 감면 중 ‘1년 미만’. -/
abbrev bound33s3p4i2 (years : Nat) : Prop :=
  years < 1

/-- 제33조의3제4항제4호. 지방 소재 준공 후 미분양 아파트에 대한 감면 중 ‘6억원 이하’(원 단위). -/
abbrev amount33s3p4i4 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제34조제8항. 주택도시보증공사의 주택분양보증 등에 대한 감면 중 각 호의 결합(모두). -/
abbrev allItems34p8 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제34조제8항. 주택도시보증공사의 주택분양보증 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound34p8 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조제1항제1호. 주택담보노후연금보증 대상 주택에 대한 감면 중 ‘5억원 이하’(원 단위). -/
abbrev amount35p1i1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제35조제2항제1호. 주택담보노후연금보증 대상 주택에 대한 감면 중 ‘5억원 이하’(원 단위). -/
abbrev amount35p2i1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제35조제3항제1호. 주택담보노후연금보증 대상 주택에 대한 감면 중 ‘5억원 이하’(원 단위). -/
abbrev amount35p3i1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제35조의2제1호. 농업인의 노후생활안정자금대상 농지에 대한 감면 중 ‘6억원 이하’(원 단위). -/
abbrev amount35s2i1 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제35조의3제1항제1호. 임차인의 전세자금 마련 지원을 위한 주택담보대출 주택에 대한 재산세액 공제 중 ‘6천만원 이하’(원 단위). -/
abbrev amount35s3p1i1 (won : Nat) : Prop :=
  won ≤ 60000000

/-- 제36조. 무주택자 주택공급사업 지원을 위한 감면 중 ‘2년 이내’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조의2제1항. 생애최초 주택 구입 신혼부부에 대한 취득세 경감 중 ‘5년 이내’. -/
abbrev bound36s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조의2제1항. 생애최초 주택 구입 신혼부부에 대한 취득세 경감 중 ‘3개월 이내’. -/
abbrev bound36s2p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조의2제2항. 생애최초 주택 구입 신혼부부에 대한 취득세 경감 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조의2제2항제1호. 생애최초 주택 구입 신혼부부에 대한 취득세 경감 중 ‘3개월 이내’. -/
abbrev bound36s2p2i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조의2제2항제2호. 생애최초 주택 구입 신혼부부에 대한 취득세 경감 중 ‘3개월 이내’. -/
abbrev bound36s2p2i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조의2제2항제3호. 생애최초 주택 구입 신혼부부에 대한 취득세 경감 중 ‘3년 이내’. -/
abbrev bound36s2p2i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조의2제5항. 생애최초 주택 구입 신혼부부에 대한 취득세 경감 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조의3제1항. 생애최초 주택 구입에 대한 취득세 감면 중 ‘12억원 이하’(원 단위). -/
abbrev amount36s3p1 (won : Nat) : Prop :=
  won ≤ 1200000000

/-- 제36조의3제1항제1호. 생애최초 주택 구입에 대한 취득세 감면 중 ‘300만원 이하’(원 단위). -/
abbrev amount36s3p1i1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제36조의3제1항제2호. 생애최초 주택 구입에 대한 취득세 감면 중 ‘200만원 이하’(원 단위). -/
abbrev amount36s3p1i2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제36조의3제2항. 생애최초 주택 구입에 대한 취득세 감면 중 ‘2인 이상’. -/
abbrev bound36s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제36조의3제2항. 생애최초 주택 구입에 대한 취득세 감면 중 ‘300만원 이하’(원 단위). -/
abbrev amount36s3p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제36조의3제2항. 생애최초 주택 구입에 대한 취득세 감면 중 ‘200만원 이하’(원 단위). -/
abbrev amount36s3p2n2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제36조의3제3항. 생애최초 주택 구입에 대한 취득세 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s3p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조의3제3항제2호. 생애최초 주택 구입에 대한 취득세 감면 중 ‘3개월 이내’. -/
abbrev bound36s3p3i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조의3제3항제4호. 생애최초 주택 구입에 대한 취득세 감면 중 ‘100만원 이하’(원 단위). -/
abbrev amount36s3p3i4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제36조의3제3항제6호. 생애최초 주택 구입에 대한 취득세 감면 중 ‘1년 이상’. -/
abbrev bound36s3p3i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제36조의3제4항. 생애최초 주택 구입에 대한 취득세 감면 중 ‘1년 이내’. -/
abbrev bound36s3p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조의3제4항. 생애최초 주택 구입에 대한 취득세 감면 중 ‘3년 이내’. -/
abbrev bound36s3p4n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조의4제1항제1호. 전세사기피해자 지원을 위한 감면 중 ‘200만원 이하’(원 단위). -/
abbrev amount36s4p1i1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제36조의5제1항. 출산ㆍ양육을 위한 주택 취득에 대한 취득세 감면 중 각 호의 결합(모두). -/
abbrev allItems36s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제36조의5제1항. 출산ㆍ양육을 위한 주택 취득에 대한 취득세 감면 중 ‘5년 이내’. -/
abbrev bound36s5p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조의5제1항. 출산ㆍ양육을 위한 주택 취득에 대한 취득세 감면 중 ‘1년 이내’. -/
abbrev bound36s5p1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조의5제1항. 출산ㆍ양육을 위한 주택 취득에 대한 취득세 감면 중 ‘12억원 이하’(원 단위). -/
abbrev amount36s5p1 (won : Nat) : Prop :=
  won ≤ 1200000000

/-- 제36조의5제1항. 출산ㆍ양육을 위한 주택 취득에 대한 취득세 감면 중 ‘500만원 이하’(원 단위). -/
abbrev amount36s5p1n2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제36조의5제1항제2호. 출산ㆍ양육을 위한 주택 취득에 대한 취득세 감면 중 ‘3개월 이내’. -/
abbrev bound36s5p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조의5제2항. 출산ㆍ양육을 위한 주택 취득에 대한 취득세 감면 중 ‘1년 이내’. -/
abbrev bound36s5p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조의5제2항. 출산ㆍ양육을 위한 주택 취득에 대한 취득세 감면 중 ‘3년 이내’. -/
abbrev bound36s5p2n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조의2제1항. 주택거래에 대한 취득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2제1항. 주택거래에 대한 취득세의 감면 중 ‘3년 이내’. -/
abbrev bound40s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조의2제1항. 주택거래에 대한 취득세의 감면 중 ‘9억원 이하’(원 단위). -/
abbrev amount40s2p1 (won : Nat) : Prop :=
  won ≤ 900000000

/-- 제40조의2제1항. 주택거래에 대한 취득세의 감면 중 ‘12억원 이하’(원 단위). -/
abbrev amount40s2p1n2 (won : Nat) : Prop :=
  won ≤ 1200000000

/-- 제40조의2제1항. 주택거래에 대한 취득세의 감면 중 ‘12억원 이하’(원 단위). -/
abbrev amount40s2p1n3 (won : Nat) : Prop :=
  won ≤ 1200000000

/-- 제40조의2제2항. 주택거래에 대한 취득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2제2항. 주택거래에 대한 취득세의 감면 중 ‘3년 이내’. -/
abbrev bound40s2p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조의2제2항. 주택거래에 대한 취득세의 감면 중 ‘9억원 이하’(원 단위). -/
abbrev amount40s2p2 (won : Nat) : Prop :=
  won ≤ 900000000

/-- 제41조제1항제1호. 학교 및 외국교육기관에 대한 면제 중 ‘5년 이내’. -/
abbrev bound41p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항제3호. 학교 및 외국교육기관에 대한 면제 중 ‘2년 미만’. -/
abbrev bound41p1i3 (years : Nat) : Prop :=
  years < 2

/-- 제41조제8항. 학교 및 외국교육기관에 대한 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제8항. 학교 및 외국교육기관에 대한 면제 중 ‘2년 이내’. -/
abbrev bound41p8 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조제8항제2호. 학교 및 외국교육기관에 대한 면제 중 ‘3년 이내’. -/
abbrev bound41p8i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조제1항제2호. 기숙사 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound42p1i2 (years : Nat) : Prop :=
  years < 2

/-- 제42조제2항제2호. 기숙사 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound42p2i2 (years : Nat) : Prop :=
  years < 2

/-- 제43조제4항. 평생교육단체 등에 대한 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제4항제1호. 평생교육단체 등에 대한 면제 중 ‘5년 이내’. -/
abbrev bound43p4i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조제4항제3호. 평생교육단체 등에 대한 면제 중 ‘2년 미만’. -/
abbrev bound43p4i3 (years : Nat) : Prop :=
  years < 2

/-- 제44조제6항. 평생교육시설 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제6항제1호. 평생교육시설 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound44p6i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제44조제6항제3호. 평생교육시설 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound44p6i3 (years : Nat) : Prop :=
  years < 2

/-- 제44조의2제3항. 박물관 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의2제3항제2호. 박물관 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound44s2p3i2 (years : Nat) : Prop :=
  years < 2

/-- 제44조의2제3항제3호. 박물관 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound44s2p3i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제3항. 학술단체 및 장학법인에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제3항제2호. 학술단체 및 장학법인에 대한 감면 중 ‘2년 미만’. -/
abbrev bound45p3i2 (years : Nat) : Prop :=
  years < 2

/-- 제45조제3항제3호. 학술단체 및 장학법인에 대한 감면 중 ‘3년 이내’. -/
abbrev bound45p3i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조제1항. 연구개발 지원을 위한 감면 중 ‘7배 이내’. -/
abbrev bound46p1 (multiple : Nat) : Prop :=
  multiple ≤ 7

/-- 제46조제2항. 연구개발 지원을 위한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제3항. 연구개발 지원을 위한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제3항제2호. 연구개발 지원을 위한 감면 중 ‘3년 이내’. -/
abbrev bound46p3i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조제3항제3호. 연구개발 지원을 위한 감면 중 ‘4년 이내’. -/
abbrev bound46p3i3 (years : Nat) : Prop :=
  years ≤ 4

/-- 제47조의2제1항. 녹색건축 인증 건축물에 대한 감면 중 ‘70일 이내’. -/
abbrev bound47s2p1 (days : Nat) : Prop :=
  days ≤ 70

/-- 제47조의2제2항. 녹색건축 인증 건축물에 대한 감면 중 ‘100일 이내’. -/
abbrev bound47s2p2 (days : Nat) : Prop :=
  days ≤ 100

/-- 제47조의2제4항. 녹색건축 인증 건축물에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조의2제4항제1호. 녹색건축 인증 건축물에 대한 감면 중 ‘70일 이내’. -/
abbrev bound47s2p4i1 (days : Nat) : Prop :=
  days ≤ 70

/-- 제47조의2제4항제1호. 녹색건축 인증 건축물에 대한 감면 중 ‘70일 이내’. -/
abbrev bound47s2p4i1n2 (days : Nat) : Prop :=
  days ≤ 70

/-- 제47조의2제4항제2호. 녹색건축 인증 건축물에 대한 감면 중 ‘100일 이내’. -/
abbrev bound47s2p4i2 (days : Nat) : Prop :=
  days ≤ 100

/-- 제47조의2제4항제2호. 녹색건축 인증 건축물에 대한 감면 중 ‘100일 이내’. -/
abbrev bound47s2p4i2n2 (days : Nat) : Prop :=
  days ≤ 100

/-- 제47조의2제4항제3호. 녹색건축 인증 건축물에 대한 감면 중 ‘3년 이내’. -/
abbrev bound47s2p4i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조의3제2항. 신재생에너지 인증 건축물에 대한 감면 중 ‘3년 이내’. -/
abbrev bound47s3p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조의4제3항. 내진성능 확보 건축물에 대한 감면 등 중 ‘180일 이내’. -/
abbrev bound47s4p3 (days : Nat) : Prop :=
  days ≤ 180

/-- 제47조의4제4항. 내진성능 확보 건축물에 대한 감면 등 중 ‘3년 이내’. -/
abbrev bound47s4p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조의5제2항. 환경친화적 자동차 충전시설에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조의5제2항제2호. 환경친화적 자동차 충전시설에 대한 감면 중 ‘2년 미만’. -/
abbrev bound47s5p2i2 (years : Nat) : Prop :=
  years < 2

/-- 제50조제1항제1호. 종교단체 또는 향교에 대한 면제 중 ‘5년 이내’. -/
abbrev bound50p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조제1항제3호. 종교단체 또는 향교에 대한 면제 중 ‘2년 미만’. -/
abbrev bound50p1i3 (years : Nat) : Prop :=
  years < 2

/-- 제52조제3항. 문화ㆍ예술 지원을 위한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제3항제2호. 문화ㆍ예술 지원을 위한 과세특례 중 ‘2년 미만’. -/
abbrev bound52p3i2 (years : Nat) : Prop :=
  years < 2

/-- 제52조제3항제3호. 문화ㆍ예술 지원을 위한 과세특례 중 ‘3년 이내’. -/
abbrev bound52p3i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조제2항. 관광단지에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제2항제2호. 관광단지에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound54p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조제2항제3호. 관광단지에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound54p2i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조제2항제4호. 관광단지에 대한 과세특례 중 ‘2년 미만’. -/
abbrev bound54p2i4 (years : Nat) : Prop :=
  years < 2

/-- 제57조의2제2항. 기업합병ㆍ분할 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound57s2p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의2제2항. 기업합병ㆍ분할 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound57s2p2n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의2제3항. 기업합병ㆍ분할 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2p3 (item2 item3 item5 item7 : Prop) : Prop :=
  item2 ∨ item3 ∨ item5 ∨ item7

/-- 제57조의2제3항제2호. 기업합병ㆍ분할 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound57s2p3i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의2제3항제3호. 기업합병ㆍ분할 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound57s2p3i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의2제3항제5호. 기업합병ㆍ분할 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound57s2p3i5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조의2제4항. 기업합병ㆍ분할 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound57s2p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조의2제5항. 기업합병ㆍ분할 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제57조의2제5항제3호. 기업합병ㆍ분할 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound57s2p5i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의2제10항. 기업합병ㆍ분할 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound57s2p10 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의3제4항. 기업 재무구조 개선 등에 대한 감면 중 ‘10년 이내’. -/
abbrev bound57s3p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제57조의5제1항. 프로젝트금융투자회사의 사업 정상화 지원을 위한 감면 중 ‘100분의 40 이상’. -/
abbrev ratio57s5p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제58조제1항. 벤처기업 등에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조제1항. 벤처기업 등에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound58p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조제1항. 벤처기업 등에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound58p1n3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조제3항제2호. 벤처기업 등에 대한 과세특례 중 ‘2년 미만’. -/
abbrev bound58p3i2 (years : Nat) : Prop :=
  years < 2

/-- 제58조의3제1항. 창업중소기업 등에 대한 감면 중 ‘4년 이내’. -/
abbrev bound58s3p1 (years : Nat) : Prop :=
  years ≤ 4

/-- 제58조의3제1항. 창업중소기업 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound58s3p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조의3제2항. 창업중소기업 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound58s3p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조의3제2항. 창업중소기업 등에 대한 감면 중 ‘4년 이내’. -/
abbrev bound58s3p2n2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제58조의3제2항. 창업중소기업 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound58s3p2n3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조의3제3항. 창업중소기업 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조의3제3항제1호. 창업중소기업 등에 대한 감면 중 ‘4년 이내’. -/
abbrev bound58s3p3i1 (years : Nat) : Prop :=
  years ≤ 4

/-- 제58조의3제3항제2호. 창업중소기업 등에 대한 감면 중 ‘1년 이내’. -/
abbrev bound58s3p3i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조의3제6항. 창업중소기업 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s3p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조의3제6항제1호. 창업중소기업 등에 대한 감면 중 ‘100분의 50 미만’. -/
abbrev ratio58s3p6i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제58조의3제7항. 창업중소기업 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s3p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조의3제7항제1호. 창업중소기업 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound58s3p7i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조의3제7항제2호. 창업중소기업 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound58s3p7i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조제2항. 중소벤처기업진흥공단 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound59p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제59조제3항. 중소벤처기업진흥공단 등에 대한 감면 중 ‘60일 이상’. -/
abbrev bound59p3 (days : Nat) : Prop :=
  days ≥ 60

/-- 제59조제3항. 중소벤처기업진흥공단 등에 대한 감면 중 ‘1년 이내’. -/
abbrev bound59p3n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조제3항. 중소벤처기업진흥공단 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound59p3n3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제60조제2항제1호. 중소기업협동조합 등에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound60p2i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제60조제2항제3호. 중소기업협동조합 등에 대한 과세특례 중 ‘2년 미만’. -/
abbrev bound60p2i3 (years : Nat) : Prop :=
  years < 2

/-- 제62조제3항. 광업 지원을 위한 감면 중 ‘7배 이내’. -/
abbrev bound62p3 (multiple : Nat) : Prop :=
  multiple ≤ 7

/-- 제63조제2항. 철도시설 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제1항. 해운항만 등 지원을 위한 과세특례 중 ‘6개월 이내’. -/
abbrev bound64p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제64조제2항제2호. 해운항만 등 지원을 위한 과세특례 중 ‘2년 미만’. -/
abbrev bound64p2i2 (years : Nat) : Prop :=
  years < 2

/-- 제64조제3항제2호. 해운항만 등 지원을 위한 과세특례 중 ‘2년 미만’. -/
abbrev bound64p3i2 (years : Nat) : Prop :=
  years < 2

/-- 제64조제4항. 해운항만 등 지원을 위한 과세특례 중 ‘60일 이내’. -/
abbrev bound64p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제64조제4항. 해운항만 등 지원을 위한 과세특례 중 ‘5년 이내’. -/
abbrev bound64p4n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제66조제3항제1호. 교환자동차 등에 대한 감면 중 ‘40만원 이하’(원 단위). -/
abbrev amount66p3i1 (won : Nat) : Prop :=
  won ≤ 400000

/-- 제66조제4항. 교환자동차 등에 대한 감면 중 ‘140만원 이하’(원 단위). -/
abbrev amount66p4 (won : Nat) : Prop :=
  won ≤ 1400000

/-- 제66조제5항. 교환자동차 등에 대한 감면 중 ‘140만원 이하’(원 단위). -/
abbrev amount66p5 (won : Nat) : Prop :=
  won ≤ 1400000

/-- 제66조의2제2항. 노후경유자동차 교체에 대한 취득세 감면 중 ‘100만원 이하’(원 단위). -/
abbrev amount66s2p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제67조제1항. 경형자동차 등에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound67p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제67조제1항제1호. 경형자동차 등에 대한 과세특례 중 ‘75만원 이하’(원 단위). -/
abbrev amount67p1i1 (won : Nat) : Prop :=
  won ≤ 750000

/-- 제67조제3항. 경형자동차 등에 대한 과세특례 중 ‘7명 이상 10명 이하’. -/
abbrev bound67p3 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 10

/-- 제68조제4항. 매매용 및 수출용 중고자동차 등에 대한 감면 중 ‘2년 이내’. -/
abbrev bound68p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제70조제1항. 운송사업 지원을 위한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제71조제4항. 물류단지 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제71조제4항제2호. 물류단지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound71p4i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제71조제4항제3호. 물류단지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound71p4i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제71조제4항제4호. 물류단지 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound71p4i4 (years : Nat) : Prop :=
  years < 2

/-- 제71조의2제1항제2호. 도시첨단물류단지에 대한 감면 중 ‘3년 이내’. -/
abbrev bound71s2p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제71조의2제1항제3호. 도시첨단물류단지에 대한 감면 중 ‘2년 미만’. -/
abbrev bound71s2p1i3 (years : Nat) : Prop :=
  years < 2

/-- 제71조의2제2항제2호. 도시첨단물류단지에 대한 감면 중 ‘2년 미만’. -/
abbrev bound71s2p2i2 (years : Nat) : Prop :=
  years < 2

/-- 제72조제1항제1호. 별정우체국에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound72p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제72조제1항제3호. 별정우체국에 대한 과세특례 중 ‘2년 미만’. -/
abbrev bound72p1i3 (years : Nat) : Prop :=
  years < 2

/-- 제73조제1항. 토지수용 등으로 인한 대체취득에 대한 감면 중 ‘1년 이내’. -/
abbrev bound73p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제73조제1항. 토지수용 등으로 인한 대체취득에 대한 감면 중 ‘2년 이내’. -/
abbrev bound73p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제73조제1항제2호. 토지수용 등으로 인한 대체취득에 대한 감면 중 ‘100분의 50 미만’. -/
abbrev ratio73p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제74조제4항. 도시개발사업 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound74p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제74조제5항. 도시개발사업 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound74p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제74조제5항. 도시개발사업 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound74p5n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제74조의2제3항. 도심 공공주택 복합사업 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound74s2p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제74조의2제3항. 도심 공공주택 복합사업 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound74s2p3n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제75조. 지역개발사업에 대한 감면 중 ‘3년 이내’. -/
abbrev bound75 (years : Nat) : Prop :=
  years ≤ 3

/-- 제75조의2제1항. 기업도시개발구역 및 지역개발사업구역 내 창업기업 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제75조의3제1항. 위기지역 내 중소기업 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound75s3p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제75조의3제2항. 위기지역 내 중소기업 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조의3제2항제2호. 위기지역 내 중소기업 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound75s3p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제75조의3제2항제3호. 위기지역 내 중소기업 등에 대한 감면 중 ‘2년 이상’. -/
abbrev bound75s3p2i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제75조의4제1항제2호. 반환공여구역 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound75s4p1i2 (years : Nat) : Prop :=
  years < 2

/-- 제75조의5제3항. 인구감소지역에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조의5제3항제2호. 인구감소지역에 대한 감면 중 ‘2년 미만’. -/
abbrev bound75s5p3i2 (years : Nat) : Prop :=
  years < 2

/-- 제75조의5제6항. 인구감소지역에 대한 감면 중 ‘3년 이내’. -/
abbrev bound75s5p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제75조의5제8항. 인구감소지역에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s5p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조의5제8항제2호. 인구감소지역에 대한 감면 중 ‘2년 미만’. -/
abbrev bound75s5p8i2 (years : Nat) : Prop :=
  years < 2

/-- 제75조의6제1항. 빈집의 정비 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound75s6p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제2항. 산업단지 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조제2항제1호. 산업단지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound78p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제2항제2호. 산업단지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound78p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제3항제1호. 산업단지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound78p3i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제3항제2호. 산업단지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound78p3i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제4항제1호. 산업단지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound78p4i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제4항제1호. 산업단지 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound78p4i1n2 (years : Nat) : Prop :=
  years < 2

/-- 제78조제4항제2호. 산업단지 등에 대한 감면 중 ‘3년 이내’. -/
abbrev bound78p4i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제4항제2호. 산업단지 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound78p4i2n2 (years : Nat) : Prop :=
  years < 2

/-- 제78조제7항. 산업단지 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조제7항제2호. 산업단지 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound78p7i2 (years : Nat) : Prop :=
  years < 2

/-- 제78조의2. 한국산업단지공단에 대한 감면 중 ‘3년 이내’. -/
abbrev bound78s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조의3제1항제1호. 외국인투자에 대한 감면 중 ‘2년 이내’. -/
abbrev bound78s3p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제78조의3제6항. 외국인투자에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem78s3p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조의3제6항. 외국인투자에 대한 감면 중 ‘100분의 5 미만’. -/
abbrev ratio78s3p6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 5 * base

/-- 제78조의3제11항. 외국인투자에 대한 감면 중 ‘3년 이내’. -/
abbrev bound78s3p11 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조의3제12항. 외국인투자에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem78s3p12 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제78조의3제12항제7호. 외국인투자에 대한 감면 중 ‘2년 미만’. -/
abbrev bound78s3p12i7 (years : Nat) : Prop :=
  years < 2

/-- 제78조의3제13항. 외국인투자에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem78s3p13 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제79조제1항제1호. 법인의 지방 이전에 대한 감면 중 ‘5년 이내’. -/
abbrev bound79p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제79조제1항제2호. 법인의 지방 이전에 대한 감면 중 ‘2년 미만’. -/
abbrev bound79p1i2 (years : Nat) : Prop :=
  years < 2

/-- 제79조의2제1항. 해외진출기업의 국내복귀에 대한 감면 중 각 호의 결합(모두). -/
abbrev allItems79s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제79조의2제3항. 해외진출기업의 국내복귀에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제79조의2제3항제2호. 해외진출기업의 국내복귀에 대한 감면 중 ‘2년 미만’. -/
abbrev bound79s2p3i2 (years : Nat) : Prop :=
  years < 2

/-- 제79조의2제3항제3호. 해외진출기업의 국내복귀에 대한 감면 중 ‘4년 이내’. -/
abbrev bound79s2p3i3 (years : Nat) : Prop :=
  years ≤ 4

/-- 제79조의2제3항제4호. 해외진출기업의 국내복귀에 대한 감면 중 ‘5년 이내’. -/
abbrev bound79s2p3i4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제79조의2제3항제5호. 해외진출기업의 국내복귀에 대한 감면 중 ‘5년 이내’. -/
abbrev bound79s2p3i5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제80조제1항제2호. 공장의 지방 이전에 따른 감면 중 ‘2년 미만’. -/
abbrev bound80p1i2 (years : Nat) : Prop :=
  years < 2

/-- 제81조제4항. 이전공공기관 등 지방이전에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조제4항제2호. 이전공공기관 등 지방이전에 대한 감면 중 ‘3개월 이내’. -/
abbrev bound81p4i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제81조제4항제3호. 이전공공기관 등 지방이전에 대한 감면 중 ‘3년 미만’. -/
abbrev bound81p4i3 (years : Nat) : Prop :=
  years < 3

/-- 제81조제5항. 이전공공기관 등 지방이전에 대한 감면 중 ‘3년 이내’. -/
abbrev bound81p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제81조의2제2항. 주한미군 한국인 근로자 평택이주에 대한 감면 중 ‘2년 이내’. -/
abbrev bound81s2p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제82조. 개발제한구역에 있는 주택의 개량에 대한 감면 중 ‘1년 이상’. -/
abbrev bound82 (years : Nat) : Prop :=
  years ≥ 1

/-- 제83조제2항. 시장정비사업에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조제4항. 시장정비사업에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조제4항제2호. 시장정비사업에 대한 감면 중 ‘2년 미만’. -/
abbrev bound83p4i2 (years : Nat) : Prop :=
  years < 2

/-- 제84조제1항. 사권 제한토지 등에 대한 감면 중 ‘10년 이상’. -/
abbrev bound84p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제85조의2제4항. 지방공기업 등에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem85s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조의2제4항제2호. 지방공기업 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound85s2p4i2 (years : Nat) : Prop :=
  years < 2

/-- 제89조제1항제1호. 정당에 대한 면제 중 ‘5년 이내’. -/
abbrev bound89p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제89조제1항제3호. 정당에 대한 면제 중 ‘2년 미만’. -/
abbrev bound89p1i3 (years : Nat) : Prop :=
  years < 2

/-- 제90조제1항제1호. 마을회 등에 대한 감면 중 ‘5년 이내’. -/
abbrev bound90p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제90조제1항제3호. 마을회 등에 대한 감면 중 ‘2년 미만’. -/
abbrev bound90p1i3 (years : Nat) : Prop :=
  years < 2

/-- 제91조제1호. 재외 외교관 자녀 기숙사용 부동산에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound91i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제91조제3호. 재외 외교관 자녀 기숙사용 부동산에 대한 과세특례 중 ‘2년 미만’. -/
abbrev bound91i3 (years : Nat) : Prop :=
  years < 2

/-- 제92조제1항. 천재지변 등으로 인한 피해에 대한 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제92조제1항. 천재지변 등으로 인한 피해에 대한 감면 중 ‘2년 이내’. -/
abbrev bound92p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제92조제2항. 천재지변 등으로 인한 피해에 대한 감면 중 ‘2년 이내’. -/
abbrev bound92p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제93조제2항. 기장세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem93p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제93조제2항제1호. 기장세액공제 중 ‘100분의 20 이상’. -/
abbrev ratio93p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제94조제1항. 근로소득세액공제 중 ‘13만원 이하’(원 단위). -/
abbrev amount94p1 (won : Nat) : Prop :=
  won ≤ 130000

/-- 제94조제2항제2호. 근로소득세액공제 중 ‘7천만원 이하’(원 단위). -/
abbrev amount94p2i2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제96조제1항. 재해손실세액공제 중 ‘100분의 20 이상’. -/
abbrev ratio96p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제97조제2항. 종합소득 외국납부세액공제 등 중 ‘5년 이내’. -/
abbrev bound97p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제97조의2제2항. 자녀세액공제 중 ‘6세 이하’. -/
abbrev bound97s2p2 (age : Nat) : Prop :=
  age ≤ 6

/-- 제97조의2제2항. 자녀세액공제 중 ‘2명 이상’. -/
abbrev bound97s2p2n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제97조의3제1항. 연금계좌세액공제 중 ‘400만원 이내’(원 단위). -/
abbrev amount97s3p1 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제97조의4제2항제2호. 특별세액공제 중 ‘65세 이상’. -/
abbrev bound97s4p2i2 (age : Nat) : Prop :=
  age ≥ 65

/-- 제97조의4제3항. 특별세액공제 중 ‘18세 미만’. -/
abbrev bound97s4p3 (age : Nat) : Prop :=
  age < 18

/-- 제97조의4제5항. 특별세액공제 중 ‘65세 이상’. -/
abbrev bound97s4p5 (age : Nat) : Prop :=
  age ≥ 65

/-- 제98조제1항. 급여 등에 대한 세액의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조제1항. 중소기업 투자 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제99조제1항. 중소기업 투자 세액공제 중 ‘3년 이내’. -/
abbrev bound99p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제99조제1항제3호. 중소기업 투자 세액공제 중 ‘2년 이상’. -/
abbrev bound99p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제100조제1항. 창업중소기업 등에 대한 세액감면 중 ‘4년 이내’. -/
abbrev bound100p1 (years : Nat) : Prop :=
  years ≤ 4

/-- 제100조제2항. 창업중소기업 등에 대한 세액감면 중 ‘3년 이내’. -/
abbrev bound100p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제100조제2항. 창업중소기업 등에 대한 세액감면 중 ‘4년 이내’. -/
abbrev bound100p2n2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제100조제4항. 창업중소기업 등에 대한 세액감면 중 ‘4년 이내’. -/
abbrev bound100p4 (years : Nat) : Prop :=
  years ≤ 4

/-- 제100조제6항. 창업중소기업 등에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제100조제6항제1호. 창업중소기업 등에 대한 세액감면 중 ‘100분의 50 미만’. -/
abbrev ratio100p6i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제101조제2항. 중소기업에 대한 특별세액감면 중 ‘100분의 50 이상’. -/
abbrev ratio101p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제101조의2제1항. 상생결제 지급금액에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems101s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제101조의2제2항제1호. 상생결제 지급금액에 대한 세액공제 중 ‘15일 이내’. -/
abbrev bound101s2p2i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제101조의2제2항제2호. 상생결제 지급금액에 대한 세액공제 중 ‘15일 초과 60일 이내’. -/
abbrev bound101s2p2i2 (days : Nat) : Prop :=
  days > 15 ∧ days ≤ 60

/-- 제103조제2항. 연구 및 인력개발을 위한 설비투자에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조제1항. 연구개발특구에 입주하는 첨단기술기업 등에 대한 개인지방소득세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조제2항. 연구개발특구에 입주하는 첨단기술기업 등에 대한 개인지방소득세 등의 감면 중 ‘3년 이내’. -/
abbrev bound105p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제105조제2항. 연구개발특구에 입주하는 첨단기술기업 등에 대한 개인지방소득세 등의 감면 중 ‘2년 이내’. -/
abbrev bound105p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제108조제1항. 국제금융거래에 따른 이자소득 등에 대한 개인지방소득세 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제109조제1항. 생산성향상시설 투자 등에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem109p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제109조제1항제3호. 생산성향상시설 투자 등에 대한 세액공제 중 ‘2년 이상’. -/
abbrev bound109p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제109조제1항제4호. 생산성향상시설 투자 등에 대한 세액공제 중 ‘2년 이상’. -/
abbrev bound109p1i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제109조제1항제5호. 생산성향상시설 투자 등에 대한 세액공제 중 ‘2년 이상’. -/
abbrev bound109p1i5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제110조제1항. 안전설비 투자 등에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem110p1 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제113조의2제1항. 신성장기술 사업화를 위한 시설투자에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems113s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제113조의2제1항제1호. 신성장기술 사업화를 위한 시설투자에 대한 세액공제 중 ‘100분의 5 이상’. -/
abbrev ratio113s2p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제113조의3제1항. 영상콘텐츠 제작비용에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem113s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제114조제3항. 고용창출투자세액공제 중 ‘60세 이상’. -/
abbrev bound114p3 (age : Nat) : Prop :=
  age ≥ 60

/-- 제114조제3항. 고용창출투자세액공제 중 ‘60세 이상’. -/
abbrev bound114p3n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제115조제1항. 산업수요맞춤형고등학교등 졸업자를 병역 이행후 복직시킨 중소기업에 대한 세액공제 중 ‘1년 이내’. -/
abbrev bound115p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제115조제1항. 산업수요맞춤형고등학교등 졸업자를 병역 이행후 복직시킨 중소기업에 대한 세액공제 중 ‘2년 이내’. -/
abbrev bound115p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제115조의2제1항. 경력단절 여성 재고용 중소기업에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems115s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제115조의2제1항. 경력단절 여성 재고용 중소기업에 대한 세액공제 중 ‘1년 이상’. -/
abbrev bound115s2p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제115조의2제1항제1호. 경력단절 여성 재고용 중소기업에 대한 세액공제 중 ‘1년 이상’. -/
abbrev bound115s2p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제115조의2제1항제3호. 경력단절 여성 재고용 중소기업에 대한 세액공제 중 ‘3년 이상 10년 미만’. -/
abbrev bound115s2p1i3 (years : Nat) : Prop :=
  years ≥ 3 ∧ years < 10

/-- 제115조의3제1항. 근로소득을 증대시킨 기업에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems115s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제115조의3제3항. 근로소득을 증대시킨 기업에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems115s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제115조의3제5항. 근로소득을 증대시킨 기업에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems115s3p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제115조의5제1항. 중소기업 핵심인력 성과보상기금 수령액에 대한 개인지방소득세 감면 등 중 ‘5년 이상’. -/
abbrev bound115s5p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제116조제1항. 중소기업에 취업하는 취업자에 대한 개인지방소득세 감면 중 ‘60세 이상’. -/
abbrev bound116p1 (age : Nat) : Prop :=
  age ≥ 60

/-- 제116조제1항. 중소기업에 취업하는 취업자에 대한 개인지방소득세 감면 중 ‘60세 이상’. -/
abbrev bound116p1n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제116조제1항. 중소기업에 취업하는 취업자에 대한 개인지방소득세 감면 중 ‘1년 이내’. -/
abbrev bound116p1n3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제119조제4항. 중소기업 간의 통합에 대한 양도소득분 개인지방소득세의 이월과세 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제119조제4항. 중소기업 간의 통합에 대한 양도소득분 개인지방소득세의 이월과세 등 중 ‘5년 이내’. -/
abbrev bound119p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제119조제4항. 중소기업 간의 통합에 대한 양도소득분 개인지방소득세의 이월과세 등 중 ‘2개월 이내’. -/
abbrev bound119p4n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제119조제4항제2호. 중소기업 간의 통합에 대한 양도소득분 개인지방소득세의 이월과세 등 중 ‘100분의 50 이상’. -/
abbrev ratio119p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제120조제4항. 법인전환에 대한 양도소득분 개인지방소득세의 이월과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem120p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제120조제4항. 법인전환에 대한 양도소득분 개인지방소득세의 이월과세 중 ‘5년 이내’. -/
abbrev bound120p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제120조제4항. 법인전환에 대한 양도소득분 개인지방소득세의 이월과세 중 ‘2개월 이내’. -/
abbrev bound120p4n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제120조제4항제2호. 법인전환에 대한 양도소득분 개인지방소득세의 이월과세 중 ‘100분의 50 이상’. -/
abbrev ratio120p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제121조제1항. 사업전환 통상변화대응지원기업에 대한 세액감면 중 ‘1년 이내’. -/
abbrev bound121p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제121조제2항. 사업전환 통상변화대응지원기업에 대한 세액감면 중 ‘3년 이내’. -/
abbrev bound121p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제122조제1항. 사업전환 중소기업 및 통상변화대응지원기업에 대한 세액감면 중 ‘5년 이상’. -/
abbrev bound122p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제122조제1항. 사업전환 중소기업 및 통상변화대응지원기업에 대한 세액감면 중 ‘3년 이내’. -/
abbrev bound122p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제122조제3항. 사업전환 중소기업 및 통상변화대응지원기업에 대한 세액감면 중 ‘3년 이내’. -/
abbrev bound122p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제124조제1항. 수도권과밀억제권역 밖으로 이전하는 중소기업에 대한 세액감면 중 ‘2년 이상’. -/
abbrev bound124p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제124조제2항. 수도권과밀억제권역 밖으로 이전하는 중소기업에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem124p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제124조제2항제1호. 수도권과밀억제권역 밖으로 이전하는 중소기업에 대한 세액감면 중 ‘3년 이내’. -/
abbrev bound124p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제125조제1항. 농공단지 입주기업 등에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem125p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제126조제3항. 영농조합법인의 조합원에 대한 개인지방소득세의 면제 중 ‘3년 이내’. -/
abbrev bound126p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제126조제7항. 영농조합법인의 조합원에 대한 개인지방소득세의 면제 중 ‘3년 이내’. -/
abbrev bound126p7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제126조제7항. 영농조합법인의 조합원에 대한 개인지방소득세의 면제 중 ‘2개월 이내’. -/
abbrev bound126p7n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제126조제7항. 영농조합법인의 조합원에 대한 개인지방소득세의 면제 중 ‘100분의 50 이상’. -/
abbrev ratio126p7 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제126조제8항. 영농조합법인의 조합원에 대한 개인지방소득세의 면제 중 ‘100분의 50 이상’. -/
abbrev ratio126p8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제127조제3항. 영어조합법인의 조합원에 대한 개인지방소득세의 면제 중 ‘3년 이내’. -/
abbrev bound127p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제129조제1항. 자경농지에 대한 양도소득분 개인지방소득세의 감면 중 ‘8년 이상’. -/
abbrev bound129p1 (years : Nat) : Prop :=
  years ≥ 8

/-- 제129조제1항. 자경농지에 대한 양도소득분 개인지방소득세의 감면 중 ‘3년 이상’. -/
abbrev bound129p1n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제129조제2항. 자경농지에 대한 양도소득분 개인지방소득세의 감면 중 ‘3년 이내’. -/
abbrev bound129p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제130조제1항. 축사용지에 대한 양도소득분 개인지방소득세의 감면 중 ‘8년 이상’. -/
abbrev bound130p1 (years : Nat) : Prop :=
  years ≥ 8

/-- 제130조제2항. 축사용지에 대한 양도소득분 개인지방소득세의 감면 중 ‘5년 이내’. -/
abbrev bound130p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제131조제4항. 농지대토에 대한 양도소득분 개인지방소득세 감면 중 ‘2개월 이내’. -/
abbrev bound131p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제132조제1항. 공익사업용 토지 등에 대한 양도소득분 개인지방소득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제132조제1항. 공익사업용 토지 등에 대한 양도소득분 개인지방소득세의 감면 중 ‘3년 이상’. -/
abbrev bound132p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제132조제1항. 공익사업용 토지 등에 대한 양도소득분 개인지방소득세의 감면 중 ‘5년 이상’. -/
abbrev bound132p1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제132조제2항. 공익사업용 토지 등에 대한 양도소득분 개인지방소득세의 감면 중 ‘2년 이상’. -/
abbrev bound132p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제132조제2항. 공익사업용 토지 등에 대한 양도소득분 개인지방소득세의 감면 중 ‘5년 이내’. -/
abbrev bound132p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제132조제3항. 공익사업용 토지 등에 대한 양도소득분 개인지방소득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제132조제3항제1호. 공익사업용 토지 등에 대한 양도소득분 개인지방소득세의 감면 중 ‘3년 이내’. -/
abbrev bound132p3i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제132조제4항. 공익사업용 토지 등에 대한 양도소득분 개인지방소득세의 감면 중 ‘5년 이상’. -/
abbrev bound132p4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제132조제4항. 공익사업용 토지 등에 대한 양도소득분 개인지방소득세의 감면 중 ‘5년 이상’. -/
abbrev bound132p4n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제134조제1항. 행정중심복합도시ㆍ혁신도시 개발예정지구 내 공장의 지방 이전에 대한 세액감면 중 ‘3년 이내’. -/
abbrev bound134p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제135조제1항. 사회적기업 및 장애인 표준사업장에 대한 개인지방소득세 등의 감면 중 ‘2년 이내’. -/
abbrev bound135p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제135조제1항. 사회적기업 및 장애인 표준사업장에 대한 개인지방소득세 등의 감면 중 ‘2년 이내’. -/
abbrev bound135p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제135조제2항. 사회적기업 및 장애인 표준사업장에 대한 개인지방소득세 등의 감면 중 ‘2년 이내’. -/
abbrev bound135p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제135조제2항. 사회적기업 및 장애인 표준사업장에 대한 개인지방소득세 등의 감면 중 ‘2년 이내’. -/
abbrev bound135p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제135조제3항. 사회적기업 및 장애인 표준사업장에 대한 개인지방소득세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem135p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제135조제4항. 사회적기업 및 장애인 표준사업장에 대한 개인지방소득세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem135p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제136조제1항. 국가에 양도하는 산지에 대한 양도소득분 개인지방소득세의 감면 중 ‘2년 이상’. -/
abbrev bound136p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제137조제1항. 근로자복지 증진을 위한 시설투자에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem137p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제137조제4항. 근로자복지 증진을 위한 시설투자에 대한 세액공제 중 ‘5년 이내’. -/
abbrev bound137p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제139조제1항. 장기임대주택에 대한 양도소득분 개인지방소득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem139p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제139조제1항. 장기임대주택에 대한 양도소득분 개인지방소득세의 감면 중 ‘2배 이내’. -/
abbrev bound139p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제139조제1항. 장기임대주택에 대한 양도소득분 개인지방소득세의 감면 중 ‘5년 이상’. -/
abbrev bound139p1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제139조제1항. 장기임대주택에 대한 양도소득분 개인지방소득세의 감면 중 ‘5년 이상’. -/
abbrev bound139p1n3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제139조제1항. 장기임대주택에 대한 양도소득분 개인지방소득세의 감면 중 ‘5년 이상’. -/
abbrev bound139p1n4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제139조제1항. 장기임대주택에 대한 양도소득분 개인지방소득세의 감면 중 ‘10년 이상’. -/
abbrev bound139p1n5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제140조제1항. 신축임대주택에 대한 양도소득분 개인지방소득세의 면제 중 ‘2배 이내’. -/
abbrev bound140p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제140조제1항. 신축임대주택에 대한 양도소득분 개인지방소득세의 면제 중 ‘5년 이상’. -/
abbrev bound140p1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제140조의3제3항. 임대사업자에게 양도한 토지에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem140s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제140조의3제3항제1호. 임대사업자에게 양도한 토지에 대한 과세특례 중 ‘100분의 50 이상’. -/
abbrev ratio140s3p3i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제140조의3제3항제2호. 임대사업자에게 양도한 토지에 대한 과세특례 중 ‘100분의 50 이상’. -/
abbrev ratio140s3p3i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제141조제1항. 미분양주택에 대한 과세특례 중 ‘5년 이상’. -/
abbrev bound141p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제141조제3항. 미분양주택에 대한 과세특례 중 ‘5년 이상’. -/
abbrev bound141p3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제143조제1항. 미분양주택의 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound143p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제145조제1항. 수도권 밖의 지역에 있는 미분양주택의 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound145p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제145조제1항제1호. 수도권 밖의 지역에 있는 미분양주택의 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘100분의 10 이하’. -/
abbrev ratio145p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제145조제1항제2호. 수도권 밖의 지역에 있는 미분양주택의 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘100분의 20 이하’. -/
abbrev ratio145p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제146조제1항. 준공후미분양주택의 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem146p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제146조제1항. 준공후미분양주택의 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound146p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제146조제1항제1호. 준공후미분양주택의 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘2년 이상’. -/
abbrev bound146p1i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제146조제1항제2호. 준공후미분양주택의 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘5년 이상’. -/
abbrev bound146p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제147조제1항. 미분양주택의 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound147p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제147조제1항. 미분양주택의 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘9억원 이하’(원 단위). -/
abbrev amount147p1 (won : Nat) : Prop :=
  won ≤ 900000000

/-- 제148조제1항. 신축주택 등 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound148p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제148조제1항. 신축주택 등 취득자에 대한 양도소득분 개인지방소득세의 과세특례 중 ‘6억원 이하’(원 단위). -/
abbrev amount148p1 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제149조제1항. 산림개발소득에 대한 세액감면 중 ‘10년 이상’. -/
abbrev bound149p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제150조제1항. 제3자물류비용에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems150p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제150조제1항제1호. 제3자물류비용에 대한 세액공제 중 ‘100분의 30 이상’. -/
abbrev ratio150p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제150조제2항. 제3자물류비용에 대한 세액공제 중 ‘100분의 30 미만’. -/
abbrev ratio150p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 30 * base

/-- 제152조제1항. 해외진출기업의 국내복귀에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem152p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제152조제1항제1호. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘2년 이상’. -/
abbrev bound152p1i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제152조제1항제2호. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘2년 이상’. -/
abbrev bound152p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제152조제2항. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘4년 이내’. -/
abbrev bound152p2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제152조제2항. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘2년 이내’. -/
abbrev bound152p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제152조제3항. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘2년 이내’. -/
abbrev bound152p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제152조제3항. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘2년 이내’. -/
abbrev bound152p3n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제152조제4항. 해외진출기업의 국내복귀에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem152p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제152조제4항제1호. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘3년 이내’. -/
abbrev bound152p4i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제153조제2항제1호. 외국인투자에 대한 개인지방소득세 등의 감면 중 ‘5년 이내’. -/
abbrev bound153p2i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제153조제2항제1호. 외국인투자에 대한 개인지방소득세 등의 감면 중 ‘2년 이내’. -/
abbrev bound153p2i1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제153조제2항제2호. 외국인투자에 대한 개인지방소득세 등의 감면 중 ‘3년 이내’. -/
abbrev bound153p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제153조제2항제2호. 외국인투자에 대한 개인지방소득세 등의 감면 중 ‘2년 이내’. -/
abbrev bound153p2i2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제153조제7항. 외국인투자에 대한 개인지방소득세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem153p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제153조제7항. 외국인투자에 대한 개인지방소득세 등의 감면 중 ‘100분의 5 미만’. -/
abbrev ratio153p7 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 5 * base

/-- 제153조제8항. 외국인투자에 대한 개인지방소득세 등의 감면 중 ‘3년 이내’. -/
abbrev bound153p8 (years : Nat) : Prop :=
  years ≤ 3

/-- 제153조제8항. 외국인투자에 대한 개인지방소득세 등의 감면 중 ‘2년 이내’. -/
abbrev bound153p8n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제153조제9항. 외국인투자에 대한 개인지방소득세 등의 감면 중 ‘3년 이내’. -/
abbrev bound153p9 (years : Nat) : Prop :=
  years ≤ 3

/-- 제154조제1항. 제주첨단과학기술단지 입주기업에 대한 개인지방소득세의 감면 중 ‘3년 이내’. -/
abbrev bound154p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제154조제1항. 제주첨단과학기술단지 입주기업에 대한 개인지방소득세의 감면 중 ‘2년 이내’. -/
abbrev bound154p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제155조제1항. 제주투자진흥지구 또는 제주자유무역지역 입주기업에 대한 개인지방소득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem155p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제155조제2항. 제주투자진흥지구 또는 제주자유무역지역 입주기업에 대한 개인지방소득세의 감면 중 ‘3년 이내’. -/
abbrev bound155p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제155조제2항. 제주투자진흥지구 또는 제주자유무역지역 입주기업에 대한 개인지방소득세의 감면 중 ‘2년 이내’. -/
abbrev bound155p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제156조제1항. 기업도시개발구역 등의 창업기업 등에 대한 개인지방소득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem156p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제156조제2항. 기업도시개발구역 등의 창업기업 등에 대한 개인지방소득세의 감면 중 ‘3년 이내’. -/
abbrev bound156p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제156조제2항. 기업도시개발구역 등의 창업기업 등에 대한 개인지방소득세의 감면 중 ‘2년 이내’. -/
abbrev bound156p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제157조제2항. 아시아문화중심도시 투자진흥지구 입주기업 등에 대한 개인지방소득세의 감면 등 중 ‘3년 이내’. -/
abbrev bound157p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제157조제2항. 아시아문화중심도시 투자진흥지구 입주기업 등에 대한 개인지방소득세의 감면 등 중 ‘2년 이내’. -/
abbrev bound157p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제157조제7항. 아시아문화중심도시 투자진흥지구 입주기업 등에 대한 개인지방소득세의 감면 등 중 ‘2년 이내’. -/
abbrev bound157p7 (years : Nat) : Prop :=
  years ≤ 2

/-- 제158조제2항. 금융중심지 창업기업 등에 대한 개인지방소득세의 감면 등 중 ‘3년 이내’. -/
abbrev bound158p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제158조제2항. 금융중심지 창업기업 등에 대한 개인지방소득세의 감면 등 중 ‘2년 이내’. -/
abbrev bound158p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제158조제7항. 금융중심지 창업기업 등에 대한 개인지방소득세의 감면 등 중 ‘2년 이내’. -/
abbrev bound158p7 (years : Nat) : Prop :=
  years ≤ 2

/-- 제159조제2항. 첨단의료복합단지 입주기업에 대한 개인지방소득세의 감면 중 ‘3년 이내’. -/
abbrev bound159p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제159조제2항. 첨단의료복합단지 입주기업에 대한 개인지방소득세의 감면 중 ‘2년 이내’. -/
abbrev bound159p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제160조제1항. 금사업자와 스크랩등사업자의 수입금액의 증가 등에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem160p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제161조제1항. 현금영수증가맹점에 대한 세액공제 중 ‘5천원 미만’(원 단위). -/
abbrev amount161p1 (won : Nat) : Prop :=
  won < 5000

/-- 제167조의5제1항. 인구감소지역 주민의 고용에 대한 세액공제 중 ‘6개월 이상’. -/
abbrev bound167s5p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제167조의5제1항. 인구감소지역 주민의 고용에 대한 세액공제 중 ‘1년 이상’. -/
abbrev bound167s5p1n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제169조제4항. 추계과세 시 등의 감면배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem169p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제172조제1항. 최저한세액에 미달하는 세액에 대한 감면 등의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem172p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제172조제1항. 최저한세액에 미달하는 세액에 대한 감면 등의 배제 중 ‘3백만원 이하’(원 단위). -/
abbrev amount172p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제174조제3항. 세액공제액의 이월공제 중 ‘5년 이내’. -/
abbrev bound174p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제174조제3항제2호. 세액공제액의 이월공제 중 ‘60세 이상’. -/
abbrev bound174p3i2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제174조제3항제3호. 세액공제액의 이월공제 중 ‘60세 이상’. -/
abbrev bound174p3i3 (age : Nat) : Prop :=
  age ≥ 60

/-- 제174조제4항. 세액공제액의 이월공제 중 ‘5년 이내’. -/
abbrev bound174p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제176조의2제1항. 세액감면액 및 세액공제액이 산출세액 초과 시의 적용방법 등 중 ‘5년 이내’. -/
abbrev bound176s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제177조. 감면 제외대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem177 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제177조의2제1항제1호. 지방세 감면 특례의 제한 중 ‘1년 이내’. -/
abbrev bound177s2p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제177조의2제1항제1호. 지방세 감면 특례의 제한 중 ‘1년 이내’. -/
abbrev bound177s2p1i1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제178조제1항. 감면된 취득세의 추징 중 각 호의 결합(어느 하나). -/
abbrev anyItem178p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제178조제1항제2호. 감면된 취득세의 추징 중 ‘2년 미만’. -/
abbrev bound178p1i2 (years : Nat) : Prop :=
  years < 2

/-- 제180조의2제1항. 지방세 중과세율 적용 배제 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem180s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제180조의2제2항. 지방세 중과세율 적용 배제 특례 중 ‘2년 이내’. -/
abbrev bound180s2p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제180조의2제3항. 지방세 중과세율 적용 배제 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem180s2p3 (item1 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제180조의2제3항. 지방세 중과세율 적용 배제 특례 중 ‘5년 이내’. -/
abbrev bound180s2p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제181조제1항. 지방세 특례의 사전ㆍ사후관리 중 ‘매년’의 주기. -/
abbrev annual181p1 (years : Nat) : Prop :=
  years = 1

/-- 제181조제2항. 지방세 특례의 사전ㆍ사후관리 중 ‘매년’의 주기. -/
abbrev annual181p2 (years : Nat) : Prop :=
  years = 1

/-- 제181조제3항. 지방세 특례의 사전ㆍ사후관리 중 ‘매년’의 주기. -/
abbrev annual181p3 (years : Nat) : Prop :=
  years = 1

/-- 제186조제1항. 인구감소지역 감면 적용에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem186p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제186조제2항. 인구감소지역 감면 적용에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem186p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제186조제3항. 인구감소지역 감면 적용에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems186p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제186조제3항제1호. 인구감소지역 감면 적용에 관한 특례 중 ‘6개월 이상’. -/
abbrev bound186p3i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제186조제3항제1호. 인구감소지역 감면 적용에 관한 특례 중 ‘1년 이상’. -/
abbrev bound186p3i1n2 (years : Nat) : Prop :=
  years ≥ 1

end KoreanLaw.LocalTaxIncentives
