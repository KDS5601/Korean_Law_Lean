import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소득세법 -/

namespace KoreanLaw.IncomeTax

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조의2제1항제1호. 정의 선언. -/
def «정의».«거주자» : LegalTerm .incomeTax :=
  ⟨"거주자", "제1조의2제1항제1호", "“거주자”란 국내에 주소를 두거나 183일 이상의 거소(居所)를 둔 개인을 말한다."⟩

/-- 제1조의2제1항제2호. 정의 선언. -/
def «정의».«비거주자» : LegalTerm .incomeTax :=
  ⟨"비거주자", "제1조의2제1항제2호", "“비거주자”란 거주자가 아닌 개인을 말한다."⟩

/-- 제1조의2제1항제3호. 정의 선언. -/
def «정의».«내국법인» : LegalTerm .incomeTax :=
  ⟨"내국법인", "제1조의2제1항제3호", "“내국법인”이란 「법인세법」 제2조제1호에 따른 내국법인을 말한다."⟩

/-- 제1조의2제1항제4호. 정의 선언. -/
def «정의».«외국법인» : LegalTerm .incomeTax :=
  ⟨"외국법인", "제1조의2제1항제4호", "“외국법인”이란 「법인세법」 제2조제3호에 따른 외국법인을 말한다."⟩

/-- 제1조의2제1항제5호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .incomeTax :=
  ⟨"사업자", "제1조의2제1항제5호", "“사업자”란 사업소득이 있는 거주자를 말한다."⟩

/-- 제34조제1항. 정의 선언. -/
def «정의».«기부금» : LegalTerm .incomeTax :=
  ⟨"기부금", "제34조제1항", "이 조에서 “기부금”이란 사업자가 사업과 직접적인 관계없이 무상으로 지출하는 금액(대통령령으로 정하는 거래를 통하여 실질적으로 증여한 것으로 인정되는 금액을 포함한다)을 말한다."⟩

/-- 제35조제1항. 정의 선언. -/
def «정의».«기업업무추진비» : LegalTerm .incomeTax :=
  ⟨"기업업무추진비", "제35조제1항", "이 조에서 “기업업무추진비”란 접대, 교제, 사례 또는 그 밖에 어떠한 명목이든 상관없이 이와 유사한 목적으로 지출한 비용으로서 사업자가 직접적 또는 간접적으로 업무와 관련이 있는 자와 업무를 원활하게 진행하기 위하여 지출한 금액(사업자가 종업원이 조직한 조합 또는 단체에 지출한 복지시설비 중 대통령령으로 정하는 것을 포함한다)을 말한다."⟩

/-- 제88조제1호. 정의 선언. -/
def «정의».«양도» : LegalTerm .incomeTax :=
  ⟨"양도", "제88조제1호", "“양도”란 자산에 대한 등기 또는 등록과 관계없이 매도, 교환, 법인에 대한 현물출자 등을 통하여 그 자산을 유상으로 사실상 이전하는 것을 말한다. 이 경우 대통령령으로 정하는 부담부증여 시 수증자가 부담하는 채무액에 해당하는 부분은 양도로 보며, 다음 각 목의 어느 하나에 해당하는 경우에는 양도로 보지 아니한다.\n가. 「도시개발법」이나 그 밖의 법률에 따른 환지처분으로 지목 또는 지번이 변경되거나 보류지(保留地)로 충당되는 경우\n나. 토지의 경계를 변경하기 위하여 「공간정보의 구축 및 관리 등에 관한 법률」 제79조에 따른 토지의 분할 등 대통령령으로 정하는 방법과 절차로 하는 토지 교환의 경우\n다. 위탁자와 수탁자 간 신임관계에 기하여 위탁자의 자산에 신탁이 설정되고 그 신탁재산의 소유권이 수탁자에게 이전된 경우로서 위탁자가 신탁 설정을 해지하거나 신탁의 수익자를 변경할 수 있는 등 신탁재산을 실질적으로 지배하고 소유하는 것으로 볼 수 있는 경우"⟩

/-- 제88조제2호. 정의 선언. -/
def «정의».«주식등» : LegalTerm .incomeTax :=
  ⟨"주식등", "제88조제2호", "“주식등”이란 주식 또는 출자지분을 말하며, 신주인수권과 대통령령으로 정하는 증권예탁증권을 포함한다."⟩

/-- 제88조제3호. 정의 선언. -/
def «정의».«주권상장법인» : LegalTerm .incomeTax :=
  ⟨"주권상장법인", "제88조제3호", "“주권상장법인”이란 「자본시장과 금융투자업에 관한 법률」 제9조제15항제3호에 따른 주권상장법인을 말한다."⟩

/-- 제88조제4호. 정의 선언. -/
def «정의».«주권비상장법인» : LegalTerm .incomeTax :=
  ⟨"주권비상장법인", "제88조제4호", "“주권비상장법인”이란 제3호에 따른 주권상장법인이 아닌 법인을 말한다."⟩

/-- 제88조제5호. 정의 선언. -/
def «정의».«실지거래가액» : LegalTerm .incomeTax :=
  ⟨"실지거래가액", "제88조제5호", "“실지거래가액”이란 자산의 양도 또는 취득 당시에 양도자와 양수자가 실제로 거래한 가액으로서 해당 자산의 양도 또는 취득과 대가관계에 있는 금전과 그 밖의 재산가액을 말한다."⟩

/-- 제88조제6호. 정의 선언. -/
def «정의».«1세대» : LegalTerm .incomeTax :=
  ⟨"1세대", "제88조제6호", "“1세대”란 거주자 및 그 배우자(법률상 이혼을 하였으나 생계를 같이 하는 등 사실상 이혼한 것으로 보기 어려운 관계에 있는 사람을 포함한다. 이하 이 호에서 같다)가 그들과 같은 주소 또는 거소에서 생계를 같이 하는 자[거주자 및 그 배우자의 직계존비속(그 배우자를 포함한다) 및 형제자매를 말하며, 취학, 질병의 요양, 근무상 또는 사업상의 형편으로 본래의 주소 또는 거소에서 일시 퇴거한 사람을 포함한다]와 함께 구성하는 가족단위를 말한다. 다만, 대통령령으로 정하는 경우에는 배우자가 없어도 1세대로 본다."⟩

/-- 제88조제7호. 정의 선언. -/
def «정의».«주택» : LegalTerm .incomeTax :=
  ⟨"주택", "제88조제7호", "“주택”이란 허가 여부나 공부(公簿)상의 용도구분과 관계없이 세대의 구성원이 독립된 주거생활을 할 수 있는 구조로서 대통령령으로 정하는 구조를 갖추어 사실상 주거용으로 사용하는 건물을 말한다. 이 경우 그 용도가 분명하지 아니하면 공부상의 용도에 따른다."⟩

/-- 제88조제8호. 정의 선언. -/
def «정의».«농지» : LegalTerm .incomeTax :=
  ⟨"농지", "제88조제8호", "“농지”란 논밭이나 과수원으로서 지적공부(地籍公簿)의 지목과 관계없이 실제로 경작에 사용되는 토지를 말한다. 이 경우 농지의 경영에 직접 필요한 농막, 퇴비사, 양수장, 지소(池沼), 농도(農道) 및 수로(水路) 등에 사용되는 토지를 포함한다."⟩

/-- 제88조제9호. 정의 선언. -/
def «정의».«조합원입주권» : LegalTerm .incomeTax :=
  ⟨"조합원입주권", "제88조제9호", "“조합원입주권”이란 「도시 및 주거환경정비법」 제74조에 따른 관리처분계획의 인가 및 「빈집 및 소규모주택 정비에 관한 특례법」 제29조에 따른 사업시행계획인가로 인하여 취득한 입주자로 선정된 지위를 말한다. 이 경우 「도시 및 주거환경정비법」에 따른 재건축사업 또는 재개발사업, 「빈집 및 소규모주택 정비에 관한 특례법」에 따른 자율주택정비사업, 가로주택정비사업, 소규모재건축사업 또는 소규모재개발사업을 시행하는 정비사업조합의 조합원(같은 법 제22조에 따라 주민합의체를 구성하는 경우에는 같은 법 제2조제6호의 토지등소유자를 말한다)으로서 취득한 것(그 조합원으로부터 취득한 것을 포함한다)으로 한정하며, 이에 딸린 토지를 포함한다."⟩

/-- 제88조제10호. 정의 선언. -/
def «정의».«분양권» : LegalTerm .incomeTax :=
  ⟨"분양권", "제88조제10호", "“분양권”이란 「주택법」 등 대통령령으로 정하는 법률에 따른 주택에 대한 공급계약을 통하여 주택을 공급받는 자로 선정된 지위(해당 지위를 매매 또는 증여 등의 방법으로 취득한 것을 포함한다)를 말한다."⟩

/-- 제95조제2항. 정의 선언. -/
def «정의».«장기보유 특별공제액» : LegalTerm .incomeTax :=
  ⟨"장기보유 특별공제액", "제95조제2항", "제1항에서 “장기보유 특별공제액”이란 제94조제1항제1호에 따른 자산(제104조제3항에 따른 미등기양도자산과 같은 조 제7항 각 호에 따른 자산은 제외한다)으로서 보유기간이 3년 이상인 것 및 제94조제1항제2호가목에 따른 자산 중 조합원입주권(조합원으로부터 취득한 것은 제외한다)에 대하여 그 자산의 양도차익(조합원입주권을 양도하는 경우에는 「도시 및 주거환경정비법」 제74조에 따른 관리처분계획 인가 및 「빈집 및 소규모주택 정비에 관한 특례법」 제29조에 따른 사업시행계획인가 전 토지분 또는 건물분의 양도차익으로 한정한다)에 다음 표 1에 따른 보유기간별 공제율을 곱하여 계산한 금액을 말한다. 다만, 대통령령으로 정하는 1세대 1주택(이에 딸린 토지를 포함한다)에 해당하는 자산의 경우에는 그 자산의 양도차익에 다음 표 2에 따른 보유기간별 공제율을 곱하여 계산한 금액과 같은 표에 따른 거주기간별 공제율을 곱하여 계산한 금액을 합산한 것을 말한다."⟩

/-- 제99조제2항. 정의 선언. -/
def «정의».«배율방법» : LegalTerm .incomeTax :=
  ⟨"배율방법", "제99조제2항", "제1항제1호가목 단서에서 “배율방법”이란 양도ㆍ취득 당시의 개별공시지가에 대통령령으로 정하는 배율을 곱하여 계산한 금액에 따라 평가하는 방법을 말한다."⟩

/-- 제104조제3항. 정의 선언. -/
def «정의».«미등기양도자산» : LegalTerm .incomeTax :=
  ⟨"미등기양도자산", "제104조제3항", "제1항제10호에서 “미등기양도자산”이란 제94조제1항제1호 및 제2호에서 규정하는 자산을 취득한 자가 그 자산 취득에 관한 등기를 하지 아니하고 양도하는 것을 말한다. 다만, 대통령령으로 정하는 자산은 제외한다."⟩

/-- 제104조의2제2항. 정의 선언. -/
def «정의».«지정지역에 있는 부동산» : LegalTerm .incomeTax :=
  ⟨"지정지역에 있는 부동산", "제104조의2제2항", "제104조제4항제3호에서 “지정지역에 있는 부동산”이란 제1항에 따른 지정지역에 있는 부동산 중 대통령령으로 정하는 부동산을 말한다."⟩

/-- 제104조의2제3항. 설치 선언. -/
def «설치».«심의위원회» : Institution .incomeTax :=
  ⟨"심의위원회", "제104조의2제3항", .required, "제1항에 따른 지정지역의 지정과 해제, 그 밖에 필요한 사항을 심의하기 위하여 재정경제부에 부동산 가격안정 심의위원회를 둔다."⟩

/-- 제104조의3제1항. 정의 선언. -/
def «정의».«비사업용 토지» : LegalTerm .incomeTax :=
  ⟨"비사업용 토지", "제104조의3제1항", "제104조제1항제8호에서 “비사업용 토지”란 해당 토지를 소유하는 기간 중 대통령령으로 정하는 기간 동안 다음 각 호의 어느 하나에 해당하는 토지를 말한다.\n1. 농지로서 다음 각 목의 어느 하나에 해당하는 것\n가. 대통령령으로 정하는 바에 따라 소유자가 농지 소재지에 거주하지 아니하거나 자기가 경작하지 아니하는 농지. 다만, 「농지법」이나 그 밖의 법률에 따라 소유할 수 있는 농지로서 대통령령으로 정하는 경우는 제외한다.\n나. 특별시ㆍ광역시(광역시에 있는 군은 제외한다. 이하 이 항에서 같다)ㆍ특별자치시(특별자치시에 있는 읍ㆍ면지역은 제외한다. 이하 이 항에서 같다)ㆍ특별자치도(「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제10조제2항에 따라 설치된 행정시의 읍ㆍ면지역은 제외한다. 이하 이 항에서 같다) 및 시지역(「지방자치법」 제3조제4항에 따른 도농 복합형태인 시의 읍ㆍ면지역은 제외한다. 이하 이 항에서 같다) 중 「국토의 계획 및 이용에 관한 법률」에 따른 도시지역(대통령령으로 정하는 지역은 제외한다. 이하 이 호에서 같다)에 있는 농지. 다만, 대통령령으로 정하는 바에 따라 소유자가 농지 소재지에 거주하며 스스로 경작하던 농지로서 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도 및 시지역의 도시지역에 편입된 날부터 대통령령으로 정하는 기간이 지나지 아니한 농지는 제외한다.\n2. 임야. 다만, 다음 각 목의 어느 하나에 해당하는 것은 제외한다.\n가. 「산림자원의 조성 및 관리에 관한 법률」에 따라 지정된 산림유전자원보호림, 보안림(保安林), 채종림(採種林), 시험림(試驗林), 그 밖에 공익을 위하여 필요하거나 산림의 보호ㆍ육성을 위하여 필요한 임야로서 대통령령으로 정하는 것\n나. 대통령령으로 정하는 바에 따라 임야 소재지에 거주하는 자가 소유한 임야\n다. 토지의 소유자, 소재지, 이용 상황, 보유기간 및 면적 등을 고려하여 거주 또는 사업과 직접 관련이 있다고 인정할 만한 상당한 이유가 있는 임야로서 대통령령으로 정하는 것\n3. 목장용지로서 다음 각 목의 어느 하나에 해당하는 것. 다만, 토지의 소유자, 소재지, 이용 상황, 보유기간 및 면적 등을 고려하여 거주 또는 사업과 직접 관련이 있다고 인정할 만한 상당한 이유가 있는 목장용지로서 대통령령으로 정하는 것은 제외한다.\n가. 축산업을 경영하는 자가 소유하는 목장용지로서 대통령령으로 정하는 축산용 토지의 기준면적을 초과하거나 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도 및 시지역의 도시지역(대통령령으로 정하는 지역은 제외한다. 이하 이 호에서 같다)에 있는 것(도시지역에 편입된 날부터 대통령령으로 정하는 기간이 지나지 아니한 경우는 제외한다).\n나. 축산업을 경영하지 아니하는 자가 소유하는 토지\n4. 농지, 임야 및 목장용지 외의 토지 중 다음 각 목을 제외한 토지\n가. 「지방세법」 또는 관계 법률에 따라 재산세가 비과세되거나 면제되는 토지\n나. 「지방세법」 제106조제1항제2호 및 제3호에 따른 재산세 별도합산과세대상 또는 분리과세대상이 되는 토지\n다. 토지의 이용 상황, 관계 법률의 의무 이행 여부 및 수입금액 등을 고려하여 거주 또는 사업과 직접 관련이 있다고 인정할 만한 상당한 이유가 있는 토지로서 대통령령으로 정하는 것\n5. 「지방세법」 제106조제2항에 따른 주택부속토지 중 주택이 정착된 면적에 지역별로 대통령령으로 정하는 배율을 곱하여 산정한 면적을 초과하는 토지\n6. 주거용 건축물로서 상시주거용으로 사용하지 아니하고 휴양, 피서, 위락 등의 용도로 사용하는 건축물(이하 이 호에서 “별장”이라 한다)의 부속토지. 다만, 「지방자치법」 제3조제3항 및 제4항에 따른 읍 또는 면에 소재하고 대통령령으로 정하는 범위와 기준에 해당하는 농어촌주택의 부속토지는 제외하며, 별장에 부속된 토지의 경계가 명확하지 아니한 경우에는 그 건축물 바닥면적의 10배에 해당하는 토지를 부속토지로 본다.\n7. 그 밖에 제1호부터 제6호까지와 유사한 토지로서 거주자의 거주 또는 사업과 직접 관련이 없다고 인정할 만한 상당한 이유가 있는 대통령령으로 정하는 토지"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제160조의3제1항. 기부금영수증 발급자의 기부자별 명세 작성 및 발급일부터의 보관 의무. -/
abbrev record (electronic prepared : Prop) (retainedYears : Nat) : Prop :=
  ¬electronic → prepared ∧ retainedYears ≥ 5

/-- 제47조제1항. 거주자의 총급여액(원)에 대한 근로소득공제. 결과는 원 미만 처리를
하기 전의 0.01원 단위 금액이다. 일용근로자 등의 별도 계산은 제외한다. -/
def earnedDeduction100 (pay : Nat) : Nat :=
  min (20_000_000 * 100) <|
    if pay ≤ 5_000_000 then pay * 70
    else if pay ≤ 15_000_000 then 3_500_000 * 100 + (pay - 5_000_000) * 40
    else if pay ≤ 45_000_000 then 7_500_000 * 100 + (pay - 15_000_000) * 15
    else if pay ≤ 100_000_000 then 12_000_000 * 100 + (pay - 45_000_000) * 5
    else 14_750_000 * 100 + (pay - 100_000_000) * 2

/-- 제55조제1항. 거주자의 종합소득과세표준(원)에 따른 산출세액. 원본 표의 누진세액을
0.01원 단위로 계산한다. 세액공제·감면 및 끝수 처리는 포함하지 않는다. -/
def incomeTax100 (base : Nat) : Nat :=
  if base ≤ 14_000_000 then base * 6
  else if base ≤ 50_000_000 then 840_000 * 100 + (base - 14_000_000) * 15
  else if base ≤ 88_000_000 then 6_240_000 * 100 + (base - 50_000_000) * 24
  else if base ≤ 150_000_000 then 15_360_000 * 100 + (base - 88_000_000) * 35
  else if base ≤ 300_000_000 then 37_060_000 * 100 + (base - 150_000_000) * 38
  else if base ≤ 500_000_000 then 94_060_000 * 100 + (base - 300_000_000) * 40
  else if base ≤ 1_000_000_000 then 174_060_000 * 100 + (base - 500_000_000) * 42
  else 384_060_000 * 100 + (base - 1_000_000_000) * 45

/-- 제1조의2제1항제1호. 개인의 국내 주소와 국내 거소 기간은 대안이다.
주소의 인정과 거소 일수 계산은 제2항의 대통령령에 따라 확인한 값을 입력한다. -/
abbrev resident (domicile : Prop) (days : Nat) := domicile ∨ 183 ≤ days

/-- 제1조의2제1항제5호. 개인의 거주자 요건을 다시 사용한다. -/
abbrev businessOperator (domicile : Prop) (days : Nat) (businessIncome : Prop) :=
  resident domicile days ∧ businessIncome

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제1조의2제1항제1호. ‘거주자’의 정의 중 ‘183일 이상’. -/
abbrev bound1s2p1i1 (days : Nat) : Prop :=
  days ≥ 183

/-- 제2조제1항. 납세의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조제2항. 납세의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제3조제1항. 과세소득의 범위 중 ‘5년 이하’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제9조제1항. 납세지의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조. 납세지의 변경신고 중 ‘15일 이내’. -/
abbrev bound10 (days : Nat) : Prop :=
  days ≤ 15

/-- 제14조제3항제7호. 과세표준의 계산 중 ‘2천만원 이하’(원 단위). -/
abbrev amount14p3i7 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제17조제4항. 배당소득 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제5항. 배당소득 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제3항. 퇴직소득 중 ‘3년미만’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years < 3

/-- 제22조제3항. 퇴직소득 중 ‘3년미만’. -/
abbrev bound22p3n2 (years : Nat) : Prop :=
  years < 3

/-- 제22조제4항제1호. 퇴직소득 중 ‘1개월 미만’. -/
abbrev bound22p4i1 (months : Nat) : Prop :=
  months < 1

/-- 제25조제1항. 총수입금액 계산의 특례 중 ‘2억원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제25조제1항제2호. 총수입금액 계산의 특례 중 ‘12억원 이하’(원 단위). -/
abbrev amount25p1i2 (won : Nat) : Prop :=
  won ≤ 1200000000

/-- 제25조제1항제2호. 총수입금액 계산의 특례 중 ‘3억원 이상’(원 단위). -/
abbrev amount25p1i2n2 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제31조제2항. 보험차익으로 취득한 자산가액의 필요경비 계산 중 ‘2년 이내’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제4항. 보험차익으로 취득한 자산가액의 필요경비 계산 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제4항. 국고보조금으로 취득한 사업용 자산가액의 필요경비 계산 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의2제2항. 업무용승용차 관련 비용 등의 필요경비 불산입 특례 중 ‘1년 미만’. -/
abbrev bound33s2p2 (years : Nat) : Prop :=
  years < 1

/-- 제33조의2제3항. 업무용승용차 관련 비용 등의 필요경비 불산입 특례 중 ‘1년 미만’. -/
abbrev bound33s2p3 (years : Nat) : Prop :=
  years < 1

/-- 제34조제5항. 기부금의 필요경비 불산입 중 ‘10년 이내’. -/
abbrev bound34p5 (years : Nat) : Prop :=
  years ≤ 10

/-- 제35조제2항. 기업업무추진비의 필요경비 불산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제3항제1호. 기업업무추진비의 필요경비 불산입 중 ‘1개월 미만’. -/
abbrev bound35p3i1 (months : Nat) : Prop :=
  months < 1

/-- 제35조제3항제2호. 기업업무추진비의 필요경비 불산입 중 ‘500억원 이하’(원 단위). -/
abbrev amount35p3i2 (won : Nat) : Prop :=
  won ≤ 50000000000

/-- 제39조제4항. 총수입금액 및 필요경비의 귀속연도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제2항. 결손금 및 이월결손금의 공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제3항. 결손금 및 이월결손금의 공제 중 ‘15년 이내’. -/
abbrev bound45p3 (years : Nat) : Prop :=
  years ≤ 15

/-- 제47조제1항. 근로소득공제 중 ‘500만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제47조제1항. 근로소득공제 중 ‘1억원 이하’(원 단위). -/
abbrev amount47p1n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제47조제1항. 근로소득공제 중 ‘1억원 초과’(원 단위). -/
abbrev amount47p1n3 (won : Nat) : Prop :=
  won > 100000000

/-- 제47조제5항. 근로소득공제 중 ‘2인 이상’. -/
abbrev bound47p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제47조의2제1항. 연금소득공제 중 ‘350만원 이하’(원 단위). -/
abbrev amount47s2p1 (won : Nat) : Prop :=
  won ≤ 3500000

/-- 제47조의2제1항. 연금소득공제 중 ‘350만원 초과’(원 단위). -/
abbrev amount47s2p1n2 (won : Nat) : Prop :=
  won > 3500000

/-- 제47조의2제1항. 연금소득공제 중 ‘700만원 이하’(원 단위). -/
abbrev amount47s2p1n3 (won : Nat) : Prop :=
  won ≤ 7000000

/-- 제47조의2제1항. 연금소득공제 중 ‘700만원 초과’(원 단위). -/
abbrev amount47s2p1n4 (won : Nat) : Prop :=
  won > 7000000

/-- 제47조의2제1항. 연금소득공제 중 ‘1400만원 이하’(원 단위). -/
abbrev amount47s2p1n5 (won : Nat) : Prop :=
  won ≤ 14000000

/-- 제47조의2제1항. 연금소득공제 중 ‘1400만원 초과’(원 단위). -/
abbrev amount47s2p1n6 (won : Nat) : Prop :=
  won > 14000000

/-- 제48조제1항. 퇴직소득공제 중 ‘1년 미만’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years < 1

/-- 제48조제1항제1호. 퇴직소득공제 중 ‘5년 이하’. -/
abbrev bound48p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조제1항제1호. 퇴직소득공제 중 ‘5년 초과 10년 이하’. -/
abbrev bound48p1i1n2 (years : Nat) : Prop :=
  years > 5 ∧ years ≤ 10

/-- 제48조제1항제1호. 퇴직소득공제 중 ‘10년 초과 20년 이하’. -/
abbrev bound48p1i1n3 (years : Nat) : Prop :=
  years > 10 ∧ years ≤ 20

/-- 제48조제1항제1호. 퇴직소득공제 중 ‘20년 초과’. -/
abbrev bound48p1i1n4 (years : Nat) : Prop :=
  years > 20

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘8백만원 이하’(원 단위). -/
abbrev amount48p1i2 (won : Nat) : Prop :=
  won ≤ 8000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘8백만원 초과’(원 단위). -/
abbrev amount48p1i2n2 (won : Nat) : Prop :=
  won > 8000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘7천만원 이하’(원 단위). -/
abbrev amount48p1i2n3 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘8백만원초과’(원 단위). -/
abbrev amount48p1i2n4 (won : Nat) : Prop :=
  won > 8000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘7천만원 초과’(원 단위). -/
abbrev amount48p1i2n5 (won : Nat) : Prop :=
  won > 70000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘1억원 이하’(원 단위). -/
abbrev amount48p1i2n6 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘7천만원초과’(원 단위). -/
abbrev amount48p1i2n7 (won : Nat) : Prop :=
  won > 70000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘1억원 초과’(원 단위). -/
abbrev amount48p1i2n8 (won : Nat) : Prop :=
  won > 100000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘3억원 이하’(원 단위). -/
abbrev amount48p1i2n9 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘1억원초과’(원 단위). -/
abbrev amount48p1i2n10 (won : Nat) : Prop :=
  won > 100000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘3억원 초과’(원 단위). -/
abbrev amount48p1i2n11 (won : Nat) : Prop :=
  won > 300000000

/-- 제48조제1항제2호. 퇴직소득공제 중 ‘3억원초과’(원 단위). -/
abbrev amount48p1i2n12 (won : Nat) : Prop :=
  won > 300000000

/-- 제50조제1항. 기본공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제1항제2호. 기본공제 중 ‘300만원 이하’(원 단위). -/
abbrev amount50p1i2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제50조제1항제2호. 기본공제 중 ‘750만원 이하’(원 단위). -/
abbrev amount50p1i2n2 (won : Nat) : Prop :=
  won ≤ 7500000

/-- 제50조제1항제3호. 기본공제 중 ‘300만원 이하’(원 단위). -/
abbrev amount50p1i3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제50조제1항제3호. 기본공제 중 ‘750만원 이하’(원 단위). -/
abbrev amount50p1i3n2 (won : Nat) : Prop :=
  won ≤ 7500000

/-- 제51조제1항. 추가공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item6

/-- 제51조제1항제3호. 추가공제 중 ‘3천만원 이하’(원 단위). -/
abbrev amount51p1i3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제52조제5항. 특별소득공제 중 ‘15년 이상’. -/
abbrev bound52p5 (years : Nat) : Prop :=
  years ≥ 15

/-- 제52조제5항. 특별소득공제 중 ‘6억원 이하’(원 단위). -/
abbrev amount52p5 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제52조제5항제4호. 특별소득공제 중 ‘6억원 이하’(원 단위). -/
abbrev amount52p5i4 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제52조제6항. 특별소득공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제6항제1호. 특별소득공제 중 ‘15년 이상’. -/
abbrev bound52p6i1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제52조제6항제2호. 특별소득공제 중 ‘15년 이상’. -/
abbrev bound52p6i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제52조제6항제3호. 특별소득공제 중 ‘10년 이상’. -/
abbrev bound52p6i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제52조제7항. 특별소득공제 중 각 호의 결합(모두). -/
abbrev allItems52p7 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제55조제1항. 세율 중 ‘3억원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제55조제1항. 세율 중 ‘3억원 초과’(원 단위). -/
abbrev amount55p1n2 (won : Nat) : Prop :=
  won > 300000000

/-- 제55조제1항. 세율 중 ‘5억원 이하’(원 단위). -/
abbrev amount55p1n3 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제55조제1항. 세율 중 ‘5억원 초과’(원 단위). -/
abbrev amount55p1n4 (won : Nat) : Prop :=
  won > 500000000

/-- 제55조제1항. 세율 중 ‘10억원 이하’(원 단위). -/
abbrev amount55p1n5 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제55조제1항. 세율 중 ‘10억원 초과’(원 단위). -/
abbrev amount55p1n6 (won : Nat) : Prop :=
  won > 1000000000

/-- 제56조의2제2항. 기장세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조의2제2항제1호. 기장세액공제 중 ‘100분의 20 이상’. -/
abbrev ratio56s2p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제57조제2항. 외국납부세액공제 중 ‘10년 이내’. -/
abbrev bound57p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제58조제1항. 재해손실세액공제 중 ‘100분의 20 이상’. -/
abbrev ratio58p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제59조제1항. 근로소득세액공제 중 ‘130만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 1300000

/-- 제59조제2항제2호. 근로소득세액공제 중 ‘7천만원 이하’(원 단위). -/
abbrev amount59p2i2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제59조제2항제3호. 근로소득세액공제 중 ‘7천만원 초과’(원 단위). -/
abbrev amount59p2i3 (won : Nat) : Prop :=
  won > 70000000

/-- 제59조의2제1항. 자녀세액공제 중 ‘13세 이상’. -/
abbrev bound59s2p1 (age : Nat) : Prop :=
  age ≥ 13

/-- 제59조의3제1항. 연금계좌세액공제 중 ‘600만원 이내’(원 단위). -/
abbrev amount59s3p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제59조의4제3항. 특별세액공제 중 ‘18세 미만’. -/
abbrev bound59s4p3 (age : Nat) : Prop :=
  age < 18

/-- 제59조의4제5항. 특별세액공제 중 ‘65세 이상’. -/
abbrev bound59s4p5 (age : Nat) : Prop :=
  age ≥ 65

/-- 제59조의4제7항. 특별세액공제 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation59s4p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제59조의4제9항. 특별세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem59s4p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조의5제1항. 세액의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem59s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제2항. 세액감면액 및 세액공제액의 산출세액 초과 시의 적용방법 등 중 ‘10년 이내’. -/
abbrev bound61p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제63조제1항. 직장공제회 초과반환금에 대한 세액 계산의 특례 중 ‘1년 미만’. -/
abbrev bound63p1 (years : Nat) : Prop :=
  years < 1

/-- 제63조제1항제2호. 직장공제회 초과반환금에 대한 세액 계산의 특례 중 ‘5년 이하’. -/
abbrev bound63p1i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제63조제1항제2호. 직장공제회 초과반환금에 대한 세액 계산의 특례 중 ‘5년 초과 10년 이하’. -/
abbrev bound63p1i2n2 (years : Nat) : Prop :=
  years > 5 ∧ years ≤ 10

/-- 제63조제1항제2호. 직장공제회 초과반환금에 대한 세액 계산의 특례 중 ‘10년 초과 20년 이하’. -/
abbrev bound63p1i2n3 (years : Nat) : Prop :=
  years > 10 ∧ years ≤ 20

/-- 제63조제1항제2호. 직장공제회 초과반환금에 대한 세액 계산의 특례 중 ‘20년 초과’. -/
abbrev bound63p1i2n4 (years : Nat) : Prop :=
  years > 20

/-- 제64조의2제2항. 주택임대소득에 대한 세액 계산의 특례 중 ‘2천만원 이하’(원 단위). -/
abbrev amount64s2p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제64조의2제2항. 주택임대소득에 대한 세액 계산의 특례 중 ‘2천만원 이하’(원 단위). -/
abbrev amount64s2p2n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제64조의2제3항. 주택임대소득에 대한 세액 계산의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem64s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조의2제3항제2호. 주택임대소득에 대한 세액 계산의 특례 중 ‘10년 이상’. -/
abbrev bound64s2p3i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제69조제3항. 부동산매매업자의 토지등 매매차익예정신고와 납부 중 ‘2년 미만’. -/
abbrev bound69p3 (years : Nat) : Prop :=
  years < 2

/-- 제70조제6항. 종합소득과세표준 확정신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조제1항. 과세표준확정신고의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item7s2 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9

/-- 제73조제2항. 과세표준확정신고의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제73조제2항. 과세표준확정신고의 예외 중 ‘2명 이상’. -/
abbrev bound73p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제77조. 분할납부 중 ‘2개월 이내’. -/
abbrev bound77 (months : Nat) : Prop :=
  months ≤ 2

/-- 제80조제2항. 결정과 경정 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제81조제1항. 영수증 수취명세서 제출ㆍ작성 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조의3제1항. 사업장 현황신고 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조의4제1항. 공동사업장 등록ㆍ신고 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조의7제1항. 기부금영수증 발급ㆍ작성ㆍ보관 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조의8제1항. 사업용계좌 신고ㆍ사용 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조의9제1항. 신용카드 및 현금영수증 발급 불성실 가산세 중 ‘5천원 미만’(원 단위). -/
abbrev amount81s9p1 (won : Nat) : Prop :=
  won < 5000

/-- 제81조의9제2항. 신용카드 및 현금영수증 발급 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조의9제2항제2호. 신용카드 및 현금영수증 발급 불성실 가산세 중 ‘5천원 이상’(원 단위). -/
abbrev amount81s9p2i2 (won : Nat) : Prop :=
  won ≥ 5000

/-- 제81조의9제2항제2호. 신용카드 및 현금영수증 발급 불성실 가산세 중 ‘5천원 미만’(원 단위). -/
abbrev amount81s9p2i2n2 (won : Nat) : Prop :=
  won < 5000

/-- 제81조의9제2항제3호. 신용카드 및 현금영수증 발급 불성실 가산세 중 ‘10일 이내’. -/
abbrev bound81s9p2i3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제81조의10제1항. 계산서 등 제출 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s10p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제81조의11제1항. 지급명세서 등 제출 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조의11제2항. 지급명세서 등 제출 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조의13제1항. 특정외국법인의 유보소득 계산 명세서 제출 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem81s13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조제1항. 수시부과 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제84조. 기타소득의 과세최저한 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조제1호. 기타소득의 과세최저한 중 ‘10만원 이하’(원 단위). -/
abbrev amount84i1 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제84조제2호. 기타소득의 과세최저한 중 ‘200만원 이하’(원 단위). -/
abbrev amount84i2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제84조제3호. 기타소득의 과세최저한 중 ‘5만원 이하’(원 단위). -/
abbrev amount84i3 (won : Nat) : Prop :=
  won ≤ 50000

/-- 제85조제1항. 징수와 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조의2제5항. 중소기업의 결손금소급공제에 따른 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem85s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조. 소액 부징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem86 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제86조제1호. 소액 부징수 중 ‘1천원 미만’(원 단위). -/
abbrev amount86i1 (won : Nat) : Prop :=
  won < 1000

/-- 제86조제2호. 소액 부징수 중 ‘1천원 미만’(원 단위). -/
abbrev amount86i2 (won : Nat) : Prop :=
  won < 1000

/-- 제86조제4호. 소액 부징수 중 ‘50만원 미만’(원 단위). -/
abbrev amount86i4 (won : Nat) : Prop :=
  won < 500000

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘3년 이상’. -/
abbrev bound95p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘3년 이상 4년 미만’. -/
abbrev bound95p2n2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years < 4

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘4년 이상 5년 미만’. -/
abbrev bound95p2n3 (years : Nat) : Prop :=
  years ≥ 4 ∧ years < 5

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘5년 이상 6년 미만’. -/
abbrev bound95p2n4 (years : Nat) : Prop :=
  years ≥ 5 ∧ years < 6

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘6년 이상 7년 미만’. -/
abbrev bound95p2n5 (years : Nat) : Prop :=
  years ≥ 6 ∧ years < 7

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘7년 이상 8년 미만’. -/
abbrev bound95p2n6 (years : Nat) : Prop :=
  years ≥ 7 ∧ years < 8

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘8년 이상 9년 미만’. -/
abbrev bound95p2n7 (years : Nat) : Prop :=
  years ≥ 8 ∧ years < 9

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘9년 이상 10년 미만’. -/
abbrev bound95p2n8 (years : Nat) : Prop :=
  years ≥ 9 ∧ years < 10

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘10년 이상 11년 미만’. -/
abbrev bound95p2n9 (years : Nat) : Prop :=
  years ≥ 10 ∧ years < 11

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘11년 이상 12년 미만’. -/
abbrev bound95p2n10 (years : Nat) : Prop :=
  years ≥ 11 ∧ years < 12

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘12년 이상 13년 미만’. -/
abbrev bound95p2n11 (years : Nat) : Prop :=
  years ≥ 12 ∧ years < 13

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘13년 이상 14년 미만’. -/
abbrev bound95p2n12 (years : Nat) : Prop :=
  years ≥ 13 ∧ years < 14

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘14년 이상 15년 미만’. -/
abbrev bound95p2n13 (years : Nat) : Prop :=
  years ≥ 14 ∧ years < 15

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘15년 이상’. -/
abbrev bound95p2n14 (years : Nat) : Prop :=
  years ≥ 15

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘3년 이상 4년 미만’. -/
abbrev bound95p2n15 (years : Nat) : Prop :=
  years ≥ 3 ∧ years < 4

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘2년 이상 3년 미만’. -/
abbrev bound95p2n16 (years : Nat) : Prop :=
  years ≥ 2 ∧ years < 3

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘3년 이상’. -/
abbrev bound95p2n17 (years : Nat) : Prop :=
  years ≥ 3

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘3년 이상 4년 미만’. -/
abbrev bound95p2n18 (years : Nat) : Prop :=
  years ≥ 3 ∧ years < 4

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘4년 이상 5년 미만’. -/
abbrev bound95p2n19 (years : Nat) : Prop :=
  years ≥ 4 ∧ years < 5

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘4년 이상 5년 미만’. -/
abbrev bound95p2n20 (years : Nat) : Prop :=
  years ≥ 4 ∧ years < 5

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘5년 이상 6년 미만’. -/
abbrev bound95p2n21 (years : Nat) : Prop :=
  years ≥ 5 ∧ years < 6

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘5년 이상 6년 미만’. -/
abbrev bound95p2n22 (years : Nat) : Prop :=
  years ≥ 5 ∧ years < 6

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘6년 이상 7년 미만’. -/
abbrev bound95p2n23 (years : Nat) : Prop :=
  years ≥ 6 ∧ years < 7

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘6년 이상 7년 미만’. -/
abbrev bound95p2n24 (years : Nat) : Prop :=
  years ≥ 6 ∧ years < 7

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘7년 이상 8년 미만’. -/
abbrev bound95p2n25 (years : Nat) : Prop :=
  years ≥ 7 ∧ years < 8

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘7년 이상 8년 미만’. -/
abbrev bound95p2n26 (years : Nat) : Prop :=
  years ≥ 7 ∧ years < 8

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘8년 이상 9년 미만’. -/
abbrev bound95p2n27 (years : Nat) : Prop :=
  years ≥ 8 ∧ years < 9

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘8년 이상 9년 미만’. -/
abbrev bound95p2n28 (years : Nat) : Prop :=
  years ≥ 8 ∧ years < 9

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘9년 이상 10년 미만’. -/
abbrev bound95p2n29 (years : Nat) : Prop :=
  years ≥ 9 ∧ years < 10

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘9년 이상 10년 미만’. -/
abbrev bound95p2n30 (years : Nat) : Prop :=
  years ≥ 9 ∧ years < 10

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘10년 이상’. -/
abbrev bound95p2n31 (years : Nat) : Prop :=
  years ≥ 10

/-- 제95조제2항. 양도소득금액과 장기보유 특별공제액 중 ‘10년 이상’. -/
abbrev bound95p2n32 (years : Nat) : Prop :=
  years ≥ 10

/-- 제96조제3항. 양도가액 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조의2제2항. 양도소득의 필요경비 계산 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem97s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제99조제4항. 기준시가의 산정 중 ‘20일 이상’. -/
abbrev bound99p4 (days : Nat) : Prop :=
  days ≥ 20

/-- 제99조제5항. 기준시가의 산정 중 ‘30일 이내’. -/
abbrev bound99p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제99조의2제1항. 기준시가의 재산정 및 고시 신청 중 ‘30일 이내’. -/
abbrev bound99s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제99조의2제2항. 기준시가의 재산정 및 고시 신청 중 ‘30일 이내’. -/
abbrev bound99s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제100조제3항. 양도차익의 산정 중 ‘100분의 30 이상’. -/
abbrev ratio100p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제101조제2항. 양도소득의 부당행위계산 중 ‘10년 이내’. -/
abbrev bound101p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제103조제1항. 양도소득 기본공제 중 ‘10년 이상’. -/
abbrev bound103p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제103조제1항. 양도소득 기본공제 중 ‘30억원 이하’(원 단위). -/
abbrev amount103p1 (won : Nat) : Prop :=
  won ≤ 3000000000

/-- 제103조제4항. 양도소득 기본공제 중 ‘2인 이상’. -/
abbrev bound103p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제104조제1항제2호. 양도소득세의 세율 중 ‘1년 이상 2년 미만’. -/
abbrev bound104p1i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years < 2

/-- 제104조제1항제3호. 양도소득세의 세율 중 ‘1년 미만’. -/
abbrev bound104p1i3 (years : Nat) : Prop :=
  years < 1

/-- 제104조제1항제8호. 양도소득세의 세율 중 ‘3억원 이하’(원 단위). -/
abbrev amount104p1i8 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제104조제1항제8호. 양도소득세의 세율 중 ‘3억원 초과’(원 단위). -/
abbrev amount104p1i8n2 (won : Nat) : Prop :=
  won > 300000000

/-- 제104조제1항제8호. 양도소득세의 세율 중 ‘5억원 이하’(원 단위). -/
abbrev amount104p1i8n3 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제104조제1항제8호. 양도소득세의 세율 중 ‘3억원초과’(원 단위). -/
abbrev amount104p1i8n4 (won : Nat) : Prop :=
  won > 300000000

/-- 제104조제1항제8호. 양도소득세의 세율 중 ‘5억원 초과’(원 단위). -/
abbrev amount104p1i8n5 (won : Nat) : Prop :=
  won > 500000000

/-- 제104조제1항제8호. 양도소득세의 세율 중 ‘10억원 이하’(원 단위). -/
abbrev amount104p1i8n6 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제104조제1항제8호. 양도소득세의 세율 중 ‘5억원초과’(원 단위). -/
abbrev amount104p1i8n7 (won : Nat) : Prop :=
  won > 500000000

/-- 제104조제1항제8호. 양도소득세의 세율 중 ‘10억원 초과’(원 단위). -/
abbrev amount104p1i8n8 (won : Nat) : Prop :=
  won > 1000000000

/-- 제104조제1항제8호. 양도소득세의 세율 중 ‘10억원초과’(원 단위). -/
abbrev amount104p1i8n9 (won : Nat) : Prop :=
  won > 1000000000

/-- 제104조제1항제9호. 양도소득세의 세율 중 ‘3억원 이하’(원 단위). -/
abbrev amount104p1i9 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제104조제1항제9호. 양도소득세의 세율 중 ‘3억원 초과’(원 단위). -/
abbrev amount104p1i9n2 (won : Nat) : Prop :=
  won > 300000000

/-- 제104조제1항제9호. 양도소득세의 세율 중 ‘5억원 이하’(원 단위). -/
abbrev amount104p1i9n3 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제104조제1항제9호. 양도소득세의 세율 중 ‘3억원초과’(원 단위). -/
abbrev amount104p1i9n4 (won : Nat) : Prop :=
  won > 300000000

/-- 제104조제1항제9호. 양도소득세의 세율 중 ‘5억원 초과’(원 단위). -/
abbrev amount104p1i9n5 (won : Nat) : Prop :=
  won > 500000000

/-- 제104조제1항제9호. 양도소득세의 세율 중 ‘10억원 이하’(원 단위). -/
abbrev amount104p1i9n6 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제104조제1항제9호. 양도소득세의 세율 중 ‘5억원초과’(원 단위). -/
abbrev amount104p1i9n7 (won : Nat) : Prop :=
  won > 500000000

/-- 제104조제1항제9호. 양도소득세의 세율 중 ‘10억원 초과’(원 단위). -/
abbrev amount104p1i9n8 (won : Nat) : Prop :=
  won > 1000000000

/-- 제104조제1항제9호. 양도소득세의 세율 중 ‘10억원초과’(원 단위). -/
abbrev amount104p1i9n9 (won : Nat) : Prop :=
  won > 1000000000

/-- 제104조제1항제14호. 양도소득세의 세율 중 ‘3억원 이하’(원 단위). -/
abbrev amount104p1i14 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제104조제1항제14호. 양도소득세의 세율 중 ‘3억원 초과’(원 단위). -/
abbrev amount104p1i14n2 (won : Nat) : Prop :=
  won > 300000000

/-- 제104조제1항제14호. 양도소득세의 세율 중 ‘3억원초과’(원 단위). -/
abbrev amount104p1i14n3 (won : Nat) : Prop :=
  won > 300000000

/-- 제104조제4항. 양도소득세의 세율 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p4 (item3 item4 : Prop) : Prop :=
  item3 ∨ item4

/-- 제104조제4항. 양도소득세의 세율 중 ‘2년 미만’. -/
abbrev bound104p4 (years : Nat) : Prop :=
  years < 2

/-- 제104조제7항. 양도소득세의 세율 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제104조제9항. 양도소득세의 세율 중 ‘2년 미만’. -/
abbrev bound104p9 (years : Nat) : Prop :=
  years < 2

/-- 제104조의3제1항. 비사업용 토지의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제107조제2항. 예정신고 산출세액의 계산 중 ‘2회 이상’. -/
abbrev bound107p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제110조제4항. 양도소득과세표준 확정신고 중 ‘2회 이상’. -/
abbrev bound110p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제112조. 양도소득세의 분할납부 중 ‘2개월 이내’. -/
abbrev bound112 (months : Nat) : Prop :=
  months ≤ 2

/-- 제114조의2제1항. 감정가액 또는 환산취득가액 적용에 따른 가산세 중 ‘5년 이내’. -/
abbrev bound114s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제116조제2항. 양도소득세의 징수 중 ‘30일 이내’. -/
abbrev bound116p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제118조의2. 국외자산 양도소득의 범위 중 ‘5년 이상’. -/
abbrev bound118s2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제118조의9제1항. 거주자의 출국 시 납세의무 중 각 호의 결합(모두). -/
abbrev allItems118s9p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제118조의9제1항제1호. 거주자의 출국 시 납세의무 중 ‘5년 이상’. -/
abbrev bound118s9p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제118조의11제1호. 국외전출자 주식등에 대한 세율과 산출세액 중 ‘3억원 이하’(원 단위). -/
abbrev amount118s11i1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제118조의11제1호. 국외전출자 주식등에 대한 세율과 산출세액 중 ‘3억원초과’(원 단위). -/
abbrev amount118s11i1n2 (won : Nat) : Prop :=
  won > 300000000

/-- 제118조의13제2항. 국외전출자 주식등에 대한 외국납부세액의 공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem118s13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제118조의15제2항. 국외전출자 주식등에 대한 신고ㆍ납부 및 가산세 등 중 ‘3개월 이내’. -/
abbrev bound118s15p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제118조의15제5항. 국외전출자 주식등에 대한 신고ㆍ납부 및 가산세 등 중 ‘2년 이내’. -/
abbrev bound118s15p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제118조의16제2항. 납부유예 중 ‘3개월 이내’. -/
abbrev bound118s16p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제118조의16제3항. 납부유예 중 ‘3개월 이내’. -/
abbrev bound118s16p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제118조의17제1항. 재전입 등에 따른 환급 및 취득가액의 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem118s17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제118조의17제1항. 재전입 등에 따른 환급 및 취득가액의 조정 등 중 ‘1년 이내’. -/
abbrev bound118s17p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제118조의17제1항제1호. 재전입 등에 따른 환급 및 취득가액의 조정 등 중 ‘5년 이내’. -/
abbrev bound118s17p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제118조의17제1항제2호. 재전입 등에 따른 환급 및 취득가액의 조정 등 중 ‘5년 이내’. -/
abbrev bound118s17p1i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제118조의17제1항제3호. 재전입 등에 따른 환급 및 취득가액의 조정 등 중 ‘5년 이내’. -/
abbrev bound118s17p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제120조제2항. 비거주자의 국내사업장 중 각 호의 결합(어느 하나). -/
abbrev anyItem120p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제120조제3항. 비거주자의 국내사업장 중 각 호의 결합(어느 하나). -/
abbrev anyItem120p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제120조제5항. 비거주자의 국내사업장 중 각 호의 결합(어느 하나). -/
abbrev anyItem120p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제124조제2항. 비거주자의 신고와 납부 중 각 호의 결합(모두). -/
abbrev allItems124p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제126조제6항. 비거주자 분리과세 시 과세표준과 세액의 계산 등 중 각 호의 결합(모두). -/
abbrev allItems126p6 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제126조의2제1항. 비거주자의 유가증권 양도소득에 대한 신고ㆍ납부 등의 특례 중 ‘2회 이상’. -/
abbrev bound126s2p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제126조의2제1항. 비거주자의 유가증권 양도소득에 대한 신고ㆍ납부 등의 특례 중 ‘3개월 이내’. -/
abbrev bound126s2p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제127조제1항. 원천징수의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem127p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제131조제2항. 이자소득 또는 배당소득 원천징수시기에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem131p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제134조제2항. 근로소득에 대한 원천징수시기 및 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem134p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제136조제1항제2호. 상여 등에 대한 징수세액 중 ‘2회 이상’. -/
abbrev bound136p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제136조제1항제3호. 상여 등에 대한 징수세액 중 ‘1개월 미만’. -/
abbrev bound136p1i3 (months : Nat) : Prop :=
  months < 1

/-- 제137조의2제1항. 2인 이상으로부터 근로소득을 받는 사람에 대한 근로소득세액의 연말정산 중 ‘2인 이상’. -/
abbrev bound137s2p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제143조제2항. 근로소득에 대한 원천징수영수증의 발급 중 ‘2인 이상’. -/
abbrev bound143p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제144조의2제6항. 과세표준확정신고 예외 사업소득세액의 연말정산 중 ‘2인 이상’. -/
abbrev bound144s2p6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제146조제2항. 퇴직소득에 대한 원천징수시기와 방법 및 원천징수영수증의 발급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem146p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제146조제2항제2호. 퇴직소득에 대한 원천징수시기와 방법 및 원천징수영수증의 발급 등 중 ‘60일 이내’. -/
abbrev bound146p2i2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제149조. 납세조합의 조직 중 각 호의 결합(어느 하나). -/
abbrev anyItem149 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제150조제4항. 납세조합의 징수의무 중 ‘1년 미만’. -/
abbrev bound150p4 (years : Nat) : Prop :=
  years < 1

/-- 제150조제4항. 납세조합의 징수의무 중 ‘1년 미만’. -/
abbrev bound150p4n2 (years : Nat) : Prop :=
  years < 1

/-- 제152조제1항. 납세조합의 징수방법 중 ‘1개월 미만’. -/
abbrev bound152p1 (months : Nat) : Prop :=
  months < 1

/-- 제155조의2. 특정금전신탁 등의 원천징수의 특례 중 ‘3개월 이내’. -/
abbrev bound155s2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제156조의2제5항. 비거주자에 대한 조세조약상 비과세 또는 면제 적용 신청 중 ‘5년 이내’. -/
abbrev bound156s2p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제156조의2제5항. 비거주자에 대한 조세조약상 비과세 또는 면제 적용 신청 중 ‘3개월 이내’. -/
abbrev bound156s2p5n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제156조의2제6항. 비거주자에 대한 조세조약상 비과세 또는 면제 적용 신청 중 ‘6개월 이내’. -/
abbrev bound156s2p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제156조의4제2항. 특정지역 비거주자에 대한 원천징수 절차 특례 중 ‘5년 이내’. -/
abbrev bound156s4p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제156조의4제2항. 특정지역 비거주자에 대한 원천징수 절차 특례 중 ‘3개월 이내’. -/
abbrev bound156s4p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제156조의4제3항. 특정지역 비거주자에 대한 원천징수 절차 특례 중 ‘6개월 이내’. -/
abbrev bound156s4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제156조의6제5항. 비거주자에 대한 조세조약상 제한세율 적용을 위한 원천징수 절차 특례 중 ‘5년 이내’. -/
abbrev bound156s6p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제156조의6제5항. 비거주자에 대한 조세조약상 제한세율 적용을 위한 원천징수 절차 특례 중 ‘3개월 이내’. -/
abbrev bound156s6p5n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제156조의6제6항. 비거주자에 대한 조세조약상 제한세율 적용을 위한 원천징수 절차 특례 중 ‘6개월 이내’. -/
abbrev bound156s6p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제156조의8제1항. 이자ㆍ배당 및 사용료에 대한 세율의 적용 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem156s8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제160조의2제2항. 경비 등의 지출증명 수취 및 보관 중 각 호의 결합(어느 하나). -/
abbrev anyItem160s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제160조의3제4항. 기부금영수증 발급명세의 작성ㆍ보관의무 등 중 ‘3억원 이상’(원 단위). -/
abbrev amount160s3p4 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제160조의5제1항. 사업용계좌의 신고ㆍ사용의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem160s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제160조의5제3항. 사업용계좌의 신고ㆍ사용의무 등 중 ‘6개월 이내’. -/
abbrev bound160s5p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제162조의3제4항. 현금영수증가맹점 가입ㆍ발급의무 등 중 ‘10만원 이상’(원 단위). -/
abbrev amount162s3p4 (won : Nat) : Prop :=
  won ≥ 100000

/-- 제163조제1항. 계산서의 작성ㆍ발급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem163p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제164조제1항. 지급명세서의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem164p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제164조의3제1항. 간이지급명세서의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem164s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제164조의5제3항. 국외 주식매수선택권등 거래명세서의 제출 중 ‘60일 이내’. -/
abbrev bound164s5p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제168조제5항. 사업자등록 및 고유번호의 부여 중 각 호의 결합(어느 하나). -/
abbrev anyItem168p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제170조제1항. 질문ㆍ조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem170p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제174조의2. 파생상품 또는 주식의 거래내역 등 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem174s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제175조제1항. 표본조사 등 중 ‘2년 이내’. -/
abbrev bound175p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제177조. 명령사항 위반에 대한 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem177 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제177조. 명령사항 위반에 대한 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount177 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.IncomeTax
