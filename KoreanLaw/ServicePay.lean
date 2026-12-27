import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군인보수법 -/

namespace KoreanLaw.ServicePay

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조제2항. 정의 선언. -/
def «정의».«기본급여» : LegalTerm .servicePay :=
  ⟨"기본급여", "제6조제2항", "제1항의 “기본급여”란 군복무에 대한 대가로 지급되는 봉급과 제13조 및 제14조에 따른 급여를, “특별급여”란 특수한 근무에 대하여 지급되거나 사기를 높이기 위하여 지급되는 제16조, 제17조 및 제17조의2에 따른 급여를 말한다."⟩

/-- 제6조제2항. 정의 선언. -/
def «정의».«특별급여» : LegalTerm .servicePay :=
  ⟨"특별급여", "제6조제2항", "제1항의 “기본급여”란 군복무에 대한 대가로 지급되는 봉급과 제13조 및 제14조에 따른 급여를, “특별급여”란 특수한 근무에 대하여 지급되거나 사기를 높이기 위하여 지급되는 제16조, 제17조 및 제17조의2에 따른 급여를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제3항. 군인사법 제48조제3항제4호 자녀별 휴직 중 최초 1년과 셋째 이후 전 기간 산입을 월 단위로 계산. -/
abbrev creditedLeave (childOrder leaveMonths creditedMonths : Nat) : Prop :=
  childOrder > 0 ∧ creditedMonths = (if childOrder ≥ 3 then leaveMonths else min 12 leaveMonths)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 봉급 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제4항. 봉급 중 ‘5년마다’. -/
abbrev cycle7p4 (years : Nat) : Prop :=
  years = 5

/-- 제11조제2항. 복무기간의 계산 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조. 여비 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.ServicePay
