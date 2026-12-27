import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 관광진흥개발기금법 -/

namespace KoreanLaw.TourismFund

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조제1항. 설치 선언. -/
def «설치».«기금운용위원회» : Institution .tourismFund :=
  ⟨"기금운용위원회", "제6조제1항", .required, "기금의 운용에 관한 종합적인 사항을 심의하기 위하여 문화체육관광부장관 소속으로 기금운용위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제5항. 제4항 이의신청에 대한 문화체육관광부장관의 검토와 결과 서면 통보. -/
abbrev objection (filed reviewed writtenResult : Prop) (daysFromReceipt : Nat) : Prop :=
  filed → reviewed ∧ writtenResult ∧ daysFromReceipt ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4항. 기금의 설치 및 재원 중 ‘60일 이내’. -/
abbrev bound2p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제2조제5항. 기금의 설치 및 재원 중 ‘15일 이내’. -/
abbrev bound2p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제3조제2항. 기금의 관리 중 ‘10명 이내’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제5조제1항. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제3항. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10

/-- 제5조제4항. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제1항. 기금운용계획안의 수립 등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제3항. 목적 외의 사용 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제4항. 목적 외의 사용 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제4항. 목적 외의 사용 금지 등 중 ‘5년 이내’. -/
abbrev bound11p4 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.TourismFund
