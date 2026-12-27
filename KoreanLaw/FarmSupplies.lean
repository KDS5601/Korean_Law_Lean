import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공급망 위험 대응을 위한 필수농자재등 지원에 관한 법률 -/

namespace KoreanLaw.FarmSupplies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공급망 위험» : LegalTerm .farmSupplies :=
  ⟨"공급망 위험", "제2조제1호", "“공급망 위험”이란 「경제안보를 위한 공급망 안정화 지원 기본법」 제2조제6호에 따른 공급망 위험을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농업» : LegalTerm .farmSupplies :=
  ⟨"농업", "제2조제2호", "“농업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농자재» : LegalTerm .farmSupplies :=
  ⟨"농자재", "제2조제3호", "“농자재”란 농업에 사용되는 소모성 투입재를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«필수농자재» : LegalTerm .farmSupplies :=
  ⟨"필수농자재", "제2조제4호", "“필수농자재”란 농업경영체가 사용하는 주요 농자재 중 다음 각 목의 것을 말한다.\n가. 「비료관리법」 제2조제1호에 따른 비료\n나. 「사료관리법」 제2조제1호에 따른 사료\n다. 농림축산식품부장관이 제6조제1항에 따른 필수농자재등 지원 심의위원회의 심의를 거쳐 정하는 품목"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농업용에너지» : LegalTerm .farmSupplies :=
  ⟨"농업용에너지", "제2조제5호", "“농업용에너지”란 「에너지법」 제2조제1호에 따른 에너지 중 다음 각 목의 에너지를 말한다.\n가. 「조세특례제한법」 제106조의2제1항제1호에 따른 석유류\n나. 「전기사업법」 제16조에 따라 기후에너지환경부장관이 인가한 전기의 공급약관에 따른 농사용 전기"⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«필수농자재등 지원 심의위원회» : Institution .farmSupplies :=
  ⟨"필수농자재등 지원 심의위원회", "제6조제1항", .required, "필수농자재등 지원에 관한 다음 각 호의 사항을 심의하기 위하여 농림축산식품부에 필수농자재등 지원 심의위원회를 둔다.\n1. 필수농자재 품목\n2. 제7조제1항에 따른 필수농자재등 가격상승분의 지원비율\n3. 그 밖에 필수농자재등 지원에 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제2항. 이의신청 접수일부터 결정 통지와 부득이한 연장 한도. -/
abbrev objection (decisionNotified unavoidableDelay : Prop) (days extra : Nat) : Prop :=
  (decisionNotified ∧ days ≤ 30 + extra) ∧ (0 < extra → unavoidableDelay ∧ extra ≤ 30)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 위기대응지침의 작성ㆍ운용 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제3항. 위기대응지침의 작성ㆍ운용 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제4항. 필수농자재등 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제4항. 필수농자재등 지원 중 ‘5년 이내’. -/
abbrev bound7p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제9조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제2항. 필수농자재등 실태조사 및 정보시스템의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 온실가스 감축에 대한 우대지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 필수농자재등 지원 상황 점검 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조. 벌칙 중 ‘1년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FarmSupplies
