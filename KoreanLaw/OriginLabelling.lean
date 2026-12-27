import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농수산물의 원산지 표시 등에 관한 법률 -/

namespace KoreanLaw.OriginLabelling

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농산물» : LegalTerm .originLabelling :=
  ⟨"농산물", "제2조제1호", "“농산물”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제6호가목에 따른 농산물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수산물» : LegalTerm .originLabelling :=
  ⟨"수산물", "제2조제2호", "“수산물”이란 「수산업ㆍ어촌 발전 기본법」 제3조제1호가목에 따른 어업활동 및 같은 호 마목에 따른 양식업활동으로부터 생산되는 산물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농수산물» : LegalTerm .originLabelling :=
  ⟨"농수산물", "제2조제3호", "“농수산물”이란 농산물과 수산물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«원산지» : LegalTerm .originLabelling :=
  ⟨"원산지", "제2조제4호", "“원산지”란 농산물이나 수산물이 생산ㆍ채취ㆍ포획된 국가ㆍ지역이나 해역을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«유통이력» : LegalTerm .originLabelling :=
  ⟨"유통이력", "제2조제4호의2", "“유통이력”이란 수입 농산물 및 농산물 가공품에 대한 수입 이후부터 소비자 판매 이전까지의 유통단계별 거래명세를 말하며, 그 구체적인 범위는 농림축산식품부령으로 정한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«식품접객업» : LegalTerm .originLabelling :=
  ⟨"식품접객업", "제2조제5호", "“식품접객업”이란 「식품위생법」 제36조제1항제3호에 따른 식품접객업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«집단급식소» : LegalTerm .originLabelling :=
  ⟨"집단급식소", "제2조제6호", "“집단급식소”란 「식품위생법」 제2조제12호에 따른 집단급식소를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«통신판매» : LegalTerm .originLabelling :=
  ⟨"통신판매", "제2조제7호", "“통신판매”란 「전자상거래 등에서의 소비자보호에 관한 법률」 제2조제2호에 따른 통신판매(같은 법 제2조제1호의 전자상거래로 판매되는 경우를 포함한다. 이하 같다) 중 대통령령으로 정하는 판매를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조의2제2항. 유통이력신고의무자의 장부 기록 방식과 거래일부터 1년간 자료 보관. -/
abbrev record (liable written electronic keptYearFromTransaction : Prop) : Prop :=
  liable → (written ∨ electronic) ∧ keptYearFromTransaction

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 원산지 표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item2s2 item3 item4 item5 item5s2 item5s3 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6

/-- 제5조제3항. 원산지 표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의2제1항. 과징금 중 ‘2년 이내’. -/
abbrev bound6s2p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제6조의2제1항. 과징금 중 ‘2회 이상’. -/
abbrev bound6s2p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제6조의2제1항. 과징금 중 ‘5배 이하’. -/
abbrev bound6s2p1n3 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제7조제5항. 원산지 표시 등의 조사 중 ‘매년’의 주기. -/
abbrev annual7p5 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 원산지 표시 등의 위반에 대한 처분 등 중 ‘2년 이내’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제2항. 원산지 표시 등의 위반에 대한 처분 등 중 ‘2회 이상’. -/
abbrev bound9p2n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제9조의2제2항. 원산지 표시 위반에 대한 교육 중 ‘4개월 이내’. -/
abbrev bound9s2p2 (months : Nat) : Prop :=
  months ≤ 4

/-- 제13조의2제2항. 행정기관 등의 업무협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제14조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제14조제2항. 벌칙 중 ‘5년 이내’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제2항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound14p2n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제14조제2항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount14p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제16조. 벌칙 중 ‘1년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare17 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item3s2 item3s3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5

/-- 제18조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.OriginLabelling
