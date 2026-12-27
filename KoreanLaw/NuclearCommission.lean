import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 원자력안전위원회의 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.NuclearCommission

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항. 설치 선언. -/
def «설치».«원자력안전위원회» : Institution .nuclearCommission :=
  ⟨"원자력안전위원회", "제3조제1항", .required, "원자력안전에 관한 업무를 수행하기 위하여 국무총리 소속으로 원자력안전위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«전문위원회» : Institution .nuclearCommission :=
  ⟨"전문위원회", "제15조제1항", .optional, "위원회는 그 소관 사무의 실무적인 자문이나 심의ㆍ의결 사항에 관한 사전검토 또는 위원회로부터 위임받은 사무를 효율적으로 수행하기 위하여 필요하면 위원회 소속으로 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 위원장 포함 전체 인원과 상임위원. -/
abbrev standing (chairStanding : Prop) (seats otherStanding : Nat) : Prop :=
  seats = 9 ∧ chairStanding ∧ otherStanding = 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 신분보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제1항제5호. 결격사유 중 ‘3년 이내’. -/
abbrev bound10p1i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제1항제5호. 결격사유 중 ‘1천만원 이상’(원 단위). -/
abbrev amount10p1i5 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제10조제3항. 결격사유 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 회의 중 ‘2명 이상’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항. 연차보고서 중 ‘3개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조. 벌칙 중 ‘10년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 10

end KoreanLaw.NuclearCommission
