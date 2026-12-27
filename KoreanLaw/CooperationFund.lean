import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대외경제협력기금법 -/

namespace KoreanLaw.CooperationFund

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«개도국» : LegalTerm .cooperationFund :=
  ⟨"개도국", "제2조제1호", "“개도국”(開途國)이란 개발도상에 있는 국가로서 그 나라의 국민소득수준ㆍ산업구조 등 경제발전 단계를 고려하여 제10조에 따른 기금운용위원회의 심의를 거쳐 재정경제부장관이 정하는 국가를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«은행» : LegalTerm .cooperationFund :=
  ⟨"은행", "제2조제2호", "“은행”이란 「은행법」이나 그 밖의 법률에 따른 은행을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«기금운용위원회» : Institution .cooperationFund :=
  ⟨"기금운용위원회", "제10조제1항", .required, "기금의 운용ㆍ관리에 관한 다음 각 호의 사항을 심의하기 위하여 재정경제부에 기금운용위원회를 둔다.\n1. 기금의 운용ㆍ관리에 관한 기본정책\n2. 기금운용계획\n3. 결산보고사항\n4. 그 밖에 재정경제부장관이 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제1항. 재정경제부장관의 소속 공무원 중 기금수입징수관·재무관·지출관·출납공무원 임명. -/
abbrev fundOfficers (revenue finance disbursement cashier allMinistryStaff : Prop) : Prop :=
  revenue ∧ finance ∧ disbursement ∧ cashier ∧ allMinistryStaff

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

end KoreanLaw.CooperationFund
