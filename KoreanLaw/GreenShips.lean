import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경친화적 선박의 개발 및 보급 촉진에 관한 법률 -/

namespace KoreanLaw.GreenShips

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선박» : LegalTerm .greenShips :=
  ⟨"선박", "제2조제1호", "“선박”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 수상(水上) 또는 수중(水中)에서 항해용으로 사용하거나 사용될 수 있는 것(선외기를 장착한 것을 포함한다)\n나. 해양수산부령으로 정하는 고정식ㆍ부유식 시추선 및 플랫폼\n다. 해양수산부령으로 정하는 이동식 시추선 등 부유식 해상구조물"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선박에너지효율» : LegalTerm .greenShips :=
  ⟨"선박에너지효율", "제2조제2호", "“선박에너지효율”이란 선박이 화물운송과 관련하여 사용한 에너지량을 이산화탄소 발생비율로 나타낸 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«환경친화적 선박» : LegalTerm .greenShips :=
  ⟨"환경친화적 선박", "제2조제3호", "“환경친화적 선박”이란 다음 각 목의 어느 하나에 해당하는 선박을 말한다.\n가. 해양오염을 저감하는 기술을 적용하거나 선박에너지효율을 높일 수 있는 기술을 사용하여 설계된 선박으로서 산업통상부와 해양수산부의 공동부령(이하 “공동부령”이라 한다)으로 정하는 기준에 적합한 선박\n나. 액화천연가스 등 공동부령으로 정하는 환경친화적인 에너지를 동력원으로 사용하는 선박\n다. 전기 공급원으로부터 충전받은 전기에너지를 동력원(動力源)으로 사용하는 전기추진선박\n라. 휘발유ㆍ경유ㆍ액화석유가스ㆍ천연가스 또는 공동부령으로 정하는 연료와 전기에너지(전기 공급원으로부터 충전받은 전기에너지를 포함한다)를 조합하여 동력원으로 사용하는 하이브리드선박\n마. 수소 등을 사용하여 발생시킨 전기에너지를 동력원으로 사용하는 연료전지추진선박"⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«관한 정책협의회_제7조제1항» : Institution .greenShips :=
  ⟨"관한 정책협의회", "제7조제1항", .required, "환경친화적 선박의 개발 정책에 관하여 필요한 사항을 관계 중앙행정기관의 장과 협의하기 위하여 산업통상부에 환경친화적 선박의 개발에 관한 정책협의회를 둔다."⟩

/-- 제7조제2항. 설치 선언. -/
def «설치».«관한 정책협의회_제7조제2항» : Institution .greenShips :=
  ⟨"관한 정책협의회", "제7조제2항", .required, "환경친화적 선박의 보급 정책에 관하여 필요한 사항을 관계 중앙행정기관의 장과 협의하기 위하여 해양수산부에 환경친화적 선박의 보급에 관한 정책협의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 환경친화적 선박 기본계획 공동 수립과 의견 청취. -/
abbrev plan (adoptedJointly underDecree relevantMinistersHeard : Prop) (years : Nat) : Prop :=
  (years = 5 ∧ adoptedJointly) ∧ (underDecree ∧ relevantMinistersHeard)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 환경친화적 선박의 개발 등에 관한 기본계획 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 환경친화적 선박의 개발 등에 관한 기본계획 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제4조제1항. 환경친화적 선박의 개발시행계획 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조제2항. 환경친화적 선박의 개발시행계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제1항. 환경친화적 선박의 보급시행계획 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 환경친화적 선박의 보급시행계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제2항. 기술개발을 위한 지원시책 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제15조제3항. 자료의 제공 요청 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation15p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.GreenShips
