import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 풍수해ㆍ지진재해보험법 -/

namespace KoreanLaw.DisasterInsurance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«풍수해» : LegalTerm .disasterInsurance :=
  ⟨"풍수해", "제2조제1호", "\"풍수해\"란 「자연재해대책법」 제2조제2호에 따른 자연재해 중 태풍ㆍ홍수ㆍ호우(豪雨)ㆍ강풍ㆍ풍랑ㆍ해일(海溢)ㆍ대설로 발생하는 재해를 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«지진재해» : LegalTerm .disasterInsurance :=
  ⟨"지진재해", "제2조제1호의2", "\"지진재해\"란 「자연재해대책법」 제2조제2호에 따른 자연재해 중 지진 또는 지진해일로 발생하는 재해를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«풍수해ㆍ지진재해보험» : LegalTerm .disasterInsurance :=
  ⟨"풍수해ㆍ지진재해보험", "제2조제2호", "\"풍수해ㆍ지진재해보험\"이란 풍수해 또는 지진재해로 발생하는 재산 피해에 따른 손해를 보상하기 위한 보험을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보험가입금액» : LegalTerm .disasterInsurance :=
  ⟨"보험가입금액", "제2조제3호", "\"보험가입금액\"이란 피보험자의 재산 피해에 따른 손해가 발생한 경우 보험에서 최대로 보상할 수 있는 한도액으로서 보험계약자와 보험사업자 간에 약정한 금액을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보험료» : LegalTerm .disasterInsurance :=
  ⟨"보험료", "제2조제4호", "\"보험료\"란 보험계약자와 보험사업자 간의 약정에 따라 보험계약자가 보험사업자에게 지불하여야 하는 금액을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보험금» : LegalTerm .disasterInsurance :=
  ⟨"보험금", "제2조제5호", "\"보험금\"이란 피보험자에게 재산 피해가 발생한 경우 보험계약자와 보험사업자 간의 약정에 따라 보험사업자가 피보험자에게 지급하는 금액을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«손해평가» : LegalTerm .disasterInsurance :=
  ⟨"손해평가", "제2조제6호", "\"손해평가\"란 풍수해 또는 지진재해로 발생하는 재산 피해에 따른 손해액 및 보험금을 사정(査定)하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«손해평가인» : LegalTerm .disasterInsurance :=
  ⟨"손해평가인", "제2조제7호", "\"손해평가인\"이란 제16조의2에 따라 손해평가인 자격을 취득한 사람을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«풍수해ㆍ지진재해보험심의위원회» : Institution .disasterInsurance :=
  ⟨"풍수해ㆍ지진재해보험심의위원회", "제8조제1항", .optional, "행정안전부장관은 풍수해ㆍ지진재해보험사업에 관한 다음 각 호의 사항을 심의하기 위하여 필요한 경우 풍수해ㆍ지진재해보험심의위원회(이하 \"심의위원회\"라 한다)를 구성ㆍ운영할 수 있다.\n1. 보험목적물 선정 등에 관한 사항\n2. 풍수해ㆍ지진재해보험에서 보상하는 풍수해ㆍ지진재해의 범위에 관한 사항\n3. 풍수해ㆍ지진재해보험사업의 재정지원에 관한 사항\n4. 손해평가의 방법과 절차에 관한 사항\n5. 그 밖에 심의위원회의 위원장이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 위원장ㆍ부위원장 각 한 명을 포함하는 심의위원회 정원. -/
abbrev committee (chairs viceChairs total : Nat) : Prop :=
  chairs = 1 ∧ viceChairs = 1 ∧ chairs + viceChairs ≤ total ∧ total ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 풍수해ㆍ지진재해보험심의위원회 중 ‘15명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제15조제2항. 보험계약 체결 전 보험목적물에 대한 실사의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 손해평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제3항. 손해평가인 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조의3제1항. 손해평가인의 자격취소 및 자격정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의3제2항. 손해평가인의 자격취소 및 자격정지 등 중 ‘1년 이내’. -/
abbrev bound16s3p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1항. 보험가입의 촉진 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 보험가입의 촉진 등 중 ‘매년’의 주기. -/
abbrev annual23p2 (years : Nat) : Prop :=
  years = 1

/-- 제24조제2항. 풍수해ㆍ지진재해 관련 통계의 집적 및 관리 중 ‘매년’의 주기. -/
abbrev annual24p2 (years : Nat) : Prop :=
  years = 1

/-- 제25조제3항. 풍수해ㆍ지진재해보험관리지도의 작성 등 중 ‘5년마다’. -/
abbrev cycle25p3 (years : Nat) : Prop :=
  years = 5

/-- 제27조. 업무위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount36p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제38조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DisasterInsurance
