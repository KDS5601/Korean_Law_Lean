import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국민연금법 -/

namespace KoreanLaw.NationalPension

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항제1호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .nationalPension :=
  ⟨"근로자", "제3조제1항제1호", "\"근로자\"란 직업의 종류가 무엇이든 사업장에서 노무를 제공하고 그 대가로 임금을 받아 생활하는 자(법인의 이사와 그 밖의 임원을 포함한다)를 말한다. 다만, 대통령령으로 정하는 자는 제외한다."⟩

/-- 제3조제1항제2호. 정의 선언. -/
def «정의».«사용자» : LegalTerm .nationalPension :=
  ⟨"사용자", "제3조제1항제2호", "\"사용자(使用者)\"란 해당 근로자가 소속되어 있는 사업장의 사업주를 말한다."⟩

/-- 제3조제1항제3호. 정의 선언. -/
def «정의».«소득» : LegalTerm .nationalPension :=
  ⟨"소득", "제3조제1항제3호", "\"소득\"이란 일정한 기간 근로를 제공하여 얻은 수입에서 대통령령으로 정하는 비과세소득을 제외한 금액 또는 사업 및 자산을 운영하여 얻는 수입에서 필요경비를 제외한 금액을 말한다."⟩

/-- 제3조제1항제4호. 정의 선언. -/
def «정의».«평균소득월액» : LegalTerm .nationalPension :=
  ⟨"평균소득월액", "제3조제1항제4호", "\"평균소득월액\"이란 매년 사업장가입자 및 지역가입자 전원(全員)의 기준소득월액을 평균한 금액을 말한다."⟩

/-- 제3조제1항제5호. 정의 선언. -/
def «정의».«기준소득월액» : LegalTerm .nationalPension :=
  ⟨"기준소득월액", "제3조제1항제5호", "\"기준소득월액\"이란 연금보험료와 급여를 산정하기 위하여 국민연금가입자(이하 \"가입자\"라 한다)의 소득월액을 기준으로 하여 정하는 금액을 말한다."⟩

/-- 제3조제1항제6호. 정의 선언. -/
def «정의».«사업장가입자» : LegalTerm .nationalPension :=
  ⟨"사업장가입자", "제3조제1항제6호", "\"사업장가입자\"란 사업장에 고용된 근로자 및 사용자로서 제8조에 따라 국민연금에 가입된 자를 말한다."⟩

/-- 제3조제1항제7호. 정의 선언. -/
def «정의».«지역가입자» : LegalTerm .nationalPension :=
  ⟨"지역가입자", "제3조제1항제7호", "\"지역가입자\"란 사업장가입자가 아닌 자로서 제9조에 따라 국민연금에 가입된 자를 말한다."⟩

/-- 제3조제1항제8호. 정의 선언. -/
def «정의».«임의가입자» : LegalTerm .nationalPension :=
  ⟨"임의가입자", "제3조제1항제8호", "\"임의가입자\"란 사업장가입자 및 지역가입자 외의 자로서 제10조에 따라 국민연금에 가입된 자를 말한다."⟩

/-- 제3조제1항제9호. 정의 선언. -/
def «정의».«임의계속가입자» : LegalTerm .nationalPension :=
  ⟨"임의계속가입자", "제3조제1항제9호", "\"임의계속가입자\"란 국민연금 가입자 또는 가입자였던 자가 제13조제1항에 따라 가입자로 된 자를 말한다."⟩

/-- 제3조제1항제10호. 정의 선언. -/
def «정의».«연금보험료» : LegalTerm .nationalPension :=
  ⟨"연금보험료", "제3조제1항제10호", "\"연금보험료\"란 국민연금사업에 필요한 비용으로서 사업장가입자의 경우에는 부담금 및 기여금의 합계액을, 지역가입자ㆍ임의가입자 및 임의계속가입자의 경우에는 본인이 내는 금액을 말한다."⟩

/-- 제3조제1항제11호. 정의 선언. -/
def «정의».«부담금» : LegalTerm .nationalPension :=
  ⟨"부담금", "제3조제1항제11호", "\"부담금\"이란 사업장가입자의 사용자가 부담하는 금액을 말한다."⟩

/-- 제3조제1항제12호. 정의 선언. -/
def «정의».«기여금» : LegalTerm .nationalPension :=
  ⟨"기여금", "제3조제1항제12호", "\"기여금\"이란 사업장가입자가 부담하는 금액을 말한다."⟩

/-- 제3조제1항제13호. 정의 선언. -/
def «정의».«사업장» : LegalTerm .nationalPension :=
  ⟨"사업장", "제3조제1항제13호", "\"사업장\"이란 근로자를 사용하는 사업소 및 사무소를 말한다."⟩

/-- 제3조제1항제14호. 정의 선언. -/
def «정의».«수급권» : LegalTerm .nationalPension :=
  ⟨"수급권", "제3조제1항제14호", "\"수급권\"이란 이 법에 따른 급여를 받을 권리를 말한다."⟩

/-- 제3조제1항제15호. 정의 선언. -/
def «정의».«수급권자» : LegalTerm .nationalPension :=
  ⟨"수급권자", "제3조제1항제15호", "\"수급권자\"란 수급권을 가진 자를 말한다."⟩

/-- 제3조제1항제16호. 정의 선언. -/
def «정의».«수급자» : LegalTerm .nationalPension :=
  ⟨"수급자", "제3조제1항제16호", "\"수급자\"란 이 법에 따른 급여를 받고 있는 자를 말한다."⟩

/-- 제3조제1항제17호. 정의 선언. -/
def «정의».«초진일» : LegalTerm .nationalPension :=
  ⟨"초진일", "제3조제1항제17호", "\"초진일\"이란 장애의 주된 원인이 되는 질병이나 부상에 대하여 처음으로 의사의 진찰을 받은 날을 말한다. 이 경우 질병이나 부상의 초진일에 대한 구체적인 판단기준은 보건복지부장관이 정하여 고시한다."⟩

/-- 제3조제1항제18호. 정의 선언. -/
def «정의».«완치일» : LegalTerm .nationalPension :=
  ⟨"완치일", "제3조제1항제18호", "\"완치일\"이란 장애의 주된 원인이 되는 질병이나 부상이 다음 각 목 중 어느 하나에 해당하는 날을 말한다. 이 경우 증상의 종류별 완치일에 대한 구체적인 판단기준은 보건복지부장관이 정하여 고시한다.\n가. 해당 질병이나 부상이 의학적으로 치유된 날\n나. 더 이상 치료효과를 기대할 수 없는 경우로서 그 증상이 고정되었다고 인정되는 날\n다. 증상의 고정성은 인정되지 아니하나, 증상의 정도를 고려할 때 완치된 것으로 볼 수 있는 날"⟩

/-- 제3조제1항제19호. 정의 선언. -/
def «정의».«가입대상기간» : LegalTerm .nationalPension :=
  ⟨"가입대상기간", "제3조제1항제19호", "\"가입대상기간\"이란 18세부터 초진일 혹은 사망일까지의 기간으로서, 다음의 각 목에 해당하는 기간을 제외한 기간을 말한다. 다만, 18세 미만에 가입자가 된 경우에는 18세 미만인 기간 중 보험료 납부기간(초진일이나 사망일 이전에 제92조제1항제1호의2에 해당하는 기간에 대하여 같은 조에 따라 보험료를 추후 납부하였을 경우에는 그 추후 납부한 기간을 포함한다)을 가입대상기간에 포함하고, 초진일이나 사망일 이전에 나목과 다목에 해당되는 기간에 대하여 제92조에 따라 보험료를 추후 납부하였을 경우에는 그 추후 납부한 기간을 가입대상기간에 포함한다.\n가. 제6조 단서에 따라 가입 대상에서 제외되는 기간\n나. 18세 이상 27세 미만인 기간 중 제9조제3호에 따라 지역가입자에서 제외되는 기간\n다. 18세 이상 27세 미만인 기간 중 제91조제1항 각 호에 따라 연금보험료를 내지 아니한 기간(제91조제1항제2호의 경우는 27세 이상인 기간도 포함)"⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«국민연금심의위원회» : Institution .nationalPension :=
  ⟨"국민연금심의위원회", "제5조제1항", .required, "국민연금사업에 관한 다음 사항을 심의하기 위하여 보건복지부에 국민연금심의위원회를 둔다.\n1. 국민연금제도 및 재정 계산에 관한 사항\n2. 급여에 관한 사항\n3. 연금보험료에 관한 사항\n4. 국민연금기금에 관한 사항\n5. 그 밖에 국민연금제도의 운영과 관련하여 보건복지부장관이 회의에 부치는 사항"⟩

/-- 제24조. 설치 선언. -/
def «설치».«국민연금공단» : Institution .nationalPension :=
  ⟨"국민연금공단", "제24조", .required, "보건복지부장관의 위탁을 받아 제1조의 목적을 달성하기 위한 사업을 효율적으로 수행하기 위하여 국민연금공단(이하 \"공단\"이라 한다)을 설립한다."⟩

/-- 제27조의2제1항. 설치 선언. -/
def «설치».«국민연금연구원» : Institution .nationalPension :=
  ⟨"국민연금연구원", "제27조의2제1항", .optional, "공단은 제25조제7호의 업무를 수행하기 위하여 공단 산하에 국민연금연구원을 둘 수 있다."⟩

/-- 제31조제2항. 설치 선언. -/
def «설치».«기금이사추천위원회» : Institution .nationalPension :=
  ⟨"기금이사추천위원회", "제31조제2항", .required, "기금이사 후보를 추천하기 위하여 공단에 이사장을 위원장으로 하고 이사를 위원으로 하는 기금이사추천위원회(이하 \"추천위원회\"라 한다)를 둔다."⟩

/-- 제97조의2제2항. 설치 선언. -/
def «설치».«보험료정보공개심의위원회» : Institution .nationalPension :=
  ⟨"보험료정보공개심의위원회", "제97조의2제2항", .required, "인적사항등에 대한 공개 여부를 심의하기 위하여 건강보험공단에 보험료정보공개심의위원회를 둔다."⟩

/-- 제103조제1항. 설치 선언. -/
def «설치».«국민연금기금운용위원회» : Institution .nationalPension :=
  ⟨"국민연금기금운용위원회", "제103조제1항", .required, "기금의 운용에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 보건복지부에 국민연금기금운용위원회(이하 \"운용위원회\"라 한다)를 둔다.\n1. 기금운용지침에 관한 사항\n2. 기금을 관리기금에 위탁할 경우 예탁 이자율의 협의에 관한 사항\n3. 기금 운용 계획에 관한 사항\n4. 제107조제3항에 따른 기금의 운용 내용과 사용 내용에 관한 사항\n5. 그 밖에 기금의 운용에 관하여 중요한 사항으로서 운용위원회 위원장이 회의에 부치는 사항"⟩

/-- 제103조의3제1항. 설치 선언. -/
def «설치».«국민연금기금운용전문위원회» : Institution .nationalPension :=
  ⟨"국민연금기금운용전문위원회", "제103조의3제1항", .required, "제103조제1항 각 호의 심의ㆍ의결 사항을 사전에 전문적으로 검토ㆍ심의하기 위하여 운용위원회에 다음 각 호의 분야별 국민연금기금운용전문위원회(이하 \"전문위원회\"라 한다)를 둔다.\n1. 국민연금기금투자정책전문위원회(이하 \"투자정책전문위원회\"라 한다)\n2. 국민연금기금수탁자책임전문위원회(이하 \"수탁자책임전문위원회\"라 한다)\n3. 국민연금기금위험관리ㆍ성과보상전문위원회(이하 \"위험관리ㆍ성과보상전문위원회\"라 한다)"⟩

/-- 제104조제1항. 설치 선언. -/
def «설치».«국민연금기금운용실무평가위원회» : Institution .nationalPension :=
  ⟨"국민연금기금운용실무평가위원회", "제104조제1항", .required, "기금의 운용에 관한 다음 사항을 심의ㆍ평가하기 위하여 운용위원회에 국민연금기금운용실무평가위원회(이하 \"실무평가위원회\"라 한다)를 둔다.\n1. 기금 운용 자산의 구성과 기금의 회계 처리에 관한 사항\n2. 기금 운용 성과의 측정에 관한 사항\n3. 기금의 관리ㆍ운용과 관련하여 개선하여야 할 사항\n4. 운용위원회에 상정할 안건 중 실무평가위원회의 위원장이 필요하다고 인정한 사항\n5. 그 밖에 운용위원회에서 심의를 요청한 사항"⟩

/-- 제109조제1항. 설치 선언. -/
def «설치».«국민연금심사위원회» : Institution .nationalPension :=
  ⟨"국민연금심사위원회", "제109조제1항", .required, "제108조에 따른 심사청구 사항을 심사하기 위하여 공단에 국민연금심사위원회(이하 \"심사위원회\"라 한다)를 두고, 건강보험공단에 징수심사위원회를 둔다."⟩

/-- 제109조제1항. 설치 선언. -/
def «설치».«징수심사위원회» : Institution .nationalPension :=
  ⟨"징수심사위원회", "제109조제1항", .required, "제108조에 따른 심사청구 사항을 심사하기 위하여 공단에 국민연금심사위원회(이하 \"심사위원회\"라 한다)를 두고, 건강보험공단에 징수심사위원회를 둔다."⟩

/-- 제111조제1항. 설치 선언. -/
def «설치».«국민연금재심사위원회» : Institution .nationalPension :=
  ⟨"국민연금재심사위원회", "제111조제1항", .required, "제110조에 따른 재심사청구 사항을 심사하기 위하여 보건복지부에 국민연금재심사위원회(이하 \"재심사위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항제4호. ‘평균소득월액’의 정의 중 ‘매년’의 주기. -/
abbrev annual3p1i4 (years : Nat) : Prop :=
  years = 1

/-- 제3조제1항제19호. ‘가입대상기간’의 정의 중 ‘18세 미만’. -/
abbrev bound3p1i19 (age : Nat) : Prop :=
  age < 18

/-- 제3조제1항제19호. ‘가입대상기간’의 정의 중 ‘18세 미만’. -/
abbrev bound3p1i19n2 (age : Nat) : Prop :=
  age < 18

/-- 제4조제2항. 국민연금 재정 계산 및 장기재정균형 유지 중 ‘5년마다’. -/
abbrev cycle4p2 (years : Nat) : Prop :=
  years = 5

/-- 제6조. 가입 대상 중 ‘18세 이상 60세 미만’. -/
abbrev bound6 (age : Nat) : Prop :=
  age ≥ 18 ∧ age < 60

/-- 제8조제1항. 사업장가입자 중 ‘18세 이상 60세 미만’. -/
abbrev bound8p1 (age : Nat) : Prop :=
  age ≥ 18 ∧ age < 60

/-- 제8조제2항. 사업장가입자 중 ‘18세 미만’. -/
abbrev bound8p2 (age : Nat) : Prop :=
  age < 18

/-- 제9조. 지역가입자 중 ‘18세 이상 60세 미만’. -/
abbrev bound9 (age : Nat) : Prop :=
  age ≥ 18 ∧ age < 60

/-- 제10조제1항. 임의가입자 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 임의가입자 중 ‘18세 이상 60세 미만’. -/
abbrev bound10p1 (age : Nat) : Prop :=
  age ≥ 18 ∧ age < 60

/-- 제11조제1항. 가입자 자격의 취득 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 가입자 자격의 취득 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 가입자 자격의 상실 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제2항. 가입자 자격의 상실 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제3항. 가입자 자격의 상실 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제1항. 임의계속가입자 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항제2호. 임의계속가입자 중 ‘5분의 3 이상’. -/
abbrev ratio13p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제13조제3항. 임의계속가입자 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 국민연금 가입기간의 계산 중 ‘1개월 미만’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months < 1

/-- 제17조제3항제1호. 국민연금 가입기간의 계산 중 ‘1개월 미만’. -/
abbrev bound17p3i1 (months : Nat) : Prop :=
  months < 1

/-- 제18조제1항. 군 복무기간에 대한 가입기간 추가 산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제2항. 군 복무기간에 대한 가입기간 추가 산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항제3호. 출산에 대한 가입기간 추가 산입 중 ‘3명 이상’. -/
abbrev bound19p1i3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제19조의2제1항. 실업에 대한 가입기간 추가 산입 중 각 호의 결합(모두). -/
abbrev allItems19s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제23조제4항. 가입자 등에 대한 통지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 임원 중 ‘4명 이내’. -/
abbrev bound30p1 (people : Nat) : Prop :=
  people ≤ 4

/-- 제35조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제2항. 임원의 당연퇴임ㆍ해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제1항. 기본연금액 중 ‘1년 미만’. -/
abbrev bound51p1 (years : Nat) : Prop :=
  years < 1

/-- 제51조제1항제2호. 기본연금액 중 ‘매년’의 주기. -/
abbrev annual51p1i2 (years : Nat) : Prop :=
  years = 1

/-- 제52조제3항. 부양가족연금액 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제4항. 부양가족연금액 중 ‘2명 이상’. -/
abbrev bound52p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제52조제5항. 부양가족연금액 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p5 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제52조의2. 부양가족연금액 및 유족연금 지급 대상의 장애 인정기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제2항. 미지급 급여 중 ‘2명 이상’. -/
abbrev bound55p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제55조제3항. 미지급 급여 중 ‘5년 이내’. -/
abbrev bound55p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제56조제2항. 중복급여의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제1항. 급여의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제59조제2항. 미납금의 공제 지급 중 ‘20일 이상’. -/
abbrev bound59p2 (days : Nat) : Prop :=
  days ≥ 20

/-- 제61조제1항. 노령연금 수급권자 중 ‘10년 이상’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제61조제2항. 노령연금 수급권자 중 ‘10년 이상’. -/
abbrev bound61p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제61조제2항. 노령연금 수급권자 중 ‘55세 이상’. -/
abbrev bound61p2n2 (age : Nat) : Prop :=
  age ≥ 55

/-- 제62조제1항. 지급의 연기에 따른 가산 중 ‘60세 이상 65세 미만’. -/
abbrev bound62p1 (age : Nat) : Prop :=
  age ≥ 60 ∧ age < 65

/-- 제62조제1항. 지급의 연기에 따른 가산 중 ‘55세 이상 60세 미만’. -/
abbrev bound62p1n2 (age : Nat) : Prop :=
  age ≥ 55 ∧ age < 60

/-- 제62조제2항. 지급의 연기에 따른 가산 중 ‘1개월마다’. -/
abbrev cycle62p2 (months : Nat) : Prop :=
  months = 1

/-- 제62조제3항. 지급의 연기에 따른 가산 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조제4항제2호. 지급의 연기에 따른 가산 중 ‘1개월마다’. -/
abbrev cycle62p4i2 (months : Nat) : Prop :=
  months = 1

/-- 제63조제1항제1호. 노령연금액 중 ‘20년 이상’. -/
abbrev bound63p1i1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제63조제1항제2호. 노령연금액 중 ‘10년 이상 20년 미만’. -/
abbrev bound63p1i2 (years : Nat) : Prop :=
  years ≥ 10 ∧ years < 20

/-- 제63조제1항제2호. 노령연금액 중 ‘1년 미만’. -/
abbrev bound63p1i2n2 (years : Nat) : Prop :=
  years < 1

/-- 제63조제2항. 노령연금액 중 ‘1개월마다’. -/
abbrev cycle63p2 (months : Nat) : Prop :=
  months = 1

/-- 제63조의2. 소득활동에 따른 노령연금액 중 ‘60세 이상 65세 미만’. -/
abbrev bound63s2 (age : Nat) : Prop :=
  age ≥ 60 ∧ age < 65

/-- 제63조의2. 소득활동에 따른 노령연금액 중 ‘55세 이상 60세 미만’. -/
abbrev bound63s2n2 (age : Nat) : Prop :=
  age ≥ 55 ∧ age < 60

/-- 제63조의2제3호. 소득활동에 따른 노령연금액 중 ‘200만원 이상’(원 단위). -/
abbrev amount63s2i3 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제63조의2제3호. 소득활동에 따른 노령연금액 중 ‘300만원 미만’(원 단위). -/
abbrev amount63s2i3n2 (won : Nat) : Prop :=
  won < 3000000

/-- 제63조의2제4호. 소득활동에 따른 노령연금액 중 ‘300만원 이상’(원 단위). -/
abbrev amount63s2i4 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제63조의2제4호. 소득활동에 따른 노령연금액 중 ‘400만원 미만’(원 단위). -/
abbrev amount63s2i4n2 (won : Nat) : Prop :=
  won < 4000000

/-- 제63조의2제5호. 소득활동에 따른 노령연금액 중 ‘400만원 이상’(원 단위). -/
abbrev amount63s2i5 (won : Nat) : Prop :=
  won ≥ 4000000

/-- 제64조제1항. 분할연금 수급권자 등 중 각 호의 결합(모두). -/
abbrev allItems64p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제64조제1항. 분할연금 수급권자 등 중 ‘5년 이상’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제64조제3항. 분할연금 수급권자 등 중 ‘5년 이내’. -/
abbrev bound64p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제64조의3제2항. 분할연금 청구의 특례 중 ‘3년 이내’. -/
abbrev bound64s3p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조제1항. 조기노령연금의 지급 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제1항. 조기노령연금의 지급 정지 등 중 ‘60세 미만’. -/
abbrev bound66p1 (age : Nat) : Prop :=
  age < 60

/-- 제66조제2항. 조기노령연금의 지급 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제3항제1호. 조기노령연금의 지급 정지 등 중 ‘1개월마다’. -/
abbrev cycle66p3i1 (months : Nat) : Prop :=
  months = 1

/-- 제67조제1항. 장애연금의 수급권자 중 각 호의 결합(모두). -/
abbrev allItems67p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제67조제3항. 장애연금의 수급권자 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제4항. 장애연금액의 변경 등 중 ‘60세 이상’. -/
abbrev bound70p4 (age : Nat) : Prop :=
  age ≥ 60

/-- 제72조제1항. 유족연금의 수급권자 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제72조제1항제2호. 유족연금의 수급권자 중 ‘10년 이상’. -/
abbrev bound72p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제72조제1항제3호. 유족연금의 수급권자 중 ‘3분의 1 이상’. -/
abbrev ratio72p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제72조제1항제4호. 유족연금의 수급권자 중 ‘3년 이상’. -/
abbrev bound72p1i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제72조제1항제4호. 유족연금의 수급권자 중 ‘3년 이상’. -/
abbrev bound72p1i4n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제73조제1항제2호. 유족의 범위 등 중 ‘25세 미만’. -/
abbrev bound73p1i2 (age : Nat) : Prop :=
  age < 25

/-- 제73조제1항제3호. 유족의 범위 등 중 ‘60세 이상’. -/
abbrev bound73p1i3 (age : Nat) : Prop :=
  age ≥ 60

/-- 제73조제1항제4호. 유족의 범위 등 중 ‘19세 미만’. -/
abbrev bound73p1i4 (age : Nat) : Prop :=
  age < 19

/-- 제73조제1항제5호. 유족의 범위 등 중 ‘60세 이상’. -/
abbrev bound73p1i5 (age : Nat) : Prop :=
  age ≥ 60

/-- 제73조제3항. 유족의 범위 등 중 ‘2명 이상’. -/
abbrev bound73p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제74조제1호. 유족연금액 중 ‘10년 미만’. -/
abbrev bound74i1 (years : Nat) : Prop :=
  years < 10

/-- 제74조제2호. 유족연금액 중 ‘10년 이상 20년 미만’. -/
abbrev bound74i2 (years : Nat) : Prop :=
  years ≥ 10 ∧ years < 20

/-- 제74조제3호. 유족연금액 중 ‘20년 이상’. -/
abbrev bound74i3 (years : Nat) : Prop :=
  years ≥ 20

/-- 제75조제1항. 유족연금 수급권의 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제76조제1항제2호. 유족연금의 지급 정지 중 ‘25세 미만’. -/
abbrev bound76p1i2 (age : Nat) : Prop :=
  age < 25

/-- 제76조제2항. 유족연금의 지급 정지 중 ‘1년 이상’. -/
abbrev bound76p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제76조제3항. 유족연금의 지급 정지 중 ‘2명 이상’. -/
abbrev bound76p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제76조제3항. 유족연금의 지급 정지 중 ‘1년 이상’. -/
abbrev bound76p3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제76조제9항. 유족연금의 지급 정지 중 ‘1년 이상’. -/
abbrev bound76p9 (years : Nat) : Prop :=
  years ≥ 1

/-- 제77조제1항. 반환일시금 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조제1항제1호. 반환일시금 중 ‘10년 미만’. -/
abbrev bound77p1i1 (years : Nat) : Prop :=
  years < 10

/-- 제79조. 반환일시금 수급권의 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제80조제1항. 사망일시금 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제80조제4항. 사망일시금 중 ‘2명 이상’. -/
abbrev bound80p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제82조제2항. 급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조제3항. 급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조제1항. 지급의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조의2제1항. 소재불명자에 대한 지급의 정지 등 중 ‘1년 이상’. -/
abbrev bound86s2p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제87조. 국고 부담 중 ‘매년’의 주기. -/
abbrev annual87 (years : Nat) : Prop :=
  years = 1

/-- 제90조제3항. 연금보험료의 원천공제 납부 등 중 ‘2명 이상’. -/
abbrev bound90p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제91조제1항. 연금보험료 납부의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제92조제1항. 연금보험료의 추후 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제92조제1항. 연금보험료의 추후 납부 중 ‘10년 미만’. -/
abbrev bound92p1 (years : Nat) : Prop :=
  years < 10

/-- 제94조. 사업장가입자 및 지역가입자의 연금보험료의 납기 전 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem94 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제95조제2항. 연금보험료 등의 독촉 및 체납처분 중 ‘10일 이상’. -/
abbrev bound95p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제95조의3제1항. 체납보험료의 분할납부 중 ‘2회 이상’. -/
abbrev bound95s3p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제95조의3제2항. 체납보험료의 분할납부 중 ‘2회 이상’. -/
abbrev bound95s3p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제95조의3제3항. 체납보험료의 분할납부 중 ‘2회 이상’. -/
abbrev bound95s3p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제95조의4제1항. 체납자료의 제공 중 ‘5백만원 이상’(원 단위). -/
abbrev amount95s4p1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제97조의2제1항. 고액ㆍ상습 체납자의 인적사항 공개 중 ‘2천만원 이상’(원 단위). -/
abbrev amount97s2p1 (won : Nat) : Prop :=
  won ≥ 20000000

/-- 제99조. 연금보험료 등의 징수권 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem99 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제100조의3제1항. 사업장가입자에 대한 연금보험료의 지원 중 각 호의 결합(모두). -/
abbrev allItems100s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제100조의4제1항. 지역가입자에 대한 연금보험료의 지원 중 각 호의 결합(모두). -/
abbrev allItems100s4p1 (item2 item3 item4 : Prop) : Prop :=
  item2 ∧ item3 ∧ item4

/-- 제100조의5제1항. 청년에 대한 생애 최초 연금보험료의 지원 등 중 ‘18세 이상 27세 미만’. -/
abbrev bound100s5p1 (age : Nat) : Prop :=
  age ≥ 18 ∧ age < 27

/-- 제100조의5제7항. 청년에 대한 생애 최초 연금보험료의 지원 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation100s5p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제100조의6제1항. 연금보험료 지원금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem100s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제103조제5항. 국민연금기금운용위원회 중 ‘4회 이상’. -/
abbrev bound103p5 (times : Nat) : Prop :=
  times ≥ 4

/-- 제103조제5항. 국민연금기금운용위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes103p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제104조제3항. 국민연금기금운용실무평가위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제104조제3항제2호. 국민연금기금운용실무평가위원회 중 ‘3년 이상’. -/
abbrev bound104p3i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제104조제3항제3호. 국민연금기금운용실무평가위원회 중 ‘3년 이상’. -/
abbrev bound104p3i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제105조제1항. 국민연금기금 운용지침 중 ‘매년’의 주기. -/
abbrev annual105p1 (years : Nat) : Prop :=
  years = 1

/-- 제107조제1항. 기금 운용계획 등 중 ‘매년’의 주기. -/
abbrev annual107p1 (years : Nat) : Prop :=
  years = 1

/-- 제108조제2항. 심사청구 중 ‘90일 이내’. -/
abbrev bound108p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제110조제1항. 재심사청구 중 ‘90일 이내’. -/
abbrev bound110p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제111조제2항. 국민연금재심사위원회 중 ‘20명 이내’. -/
abbrev bound111p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제113조. 연금의 중복급여의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem113 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제117조. 단수의 처리 중 ‘10원 미만’(원 단위). -/
abbrev amount117 (won : Nat) : Prop :=
  won < 10

/-- 제121조제2항. 수급권 변경 등에 관한 신고 중 ‘1개월 이내’. -/
abbrev bound121p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제121조제2항. 수급권 변경 등에 관한 신고 중 ‘1개월 이내’. -/
abbrev bound121p2n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제122조의2제1항. 수급자에 대한 확인조사 중 ‘매년’의 주기. -/
abbrev annual122s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제128조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound128p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제128조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount128p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제128조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound128p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제128조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount128p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제128조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem128p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제128조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound128p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제128조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount128p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제130조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare130 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제131조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem131p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제131조제1항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount131p1 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제131조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem131p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제131조제2항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount131p2 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.NationalPension
