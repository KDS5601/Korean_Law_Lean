import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 위기 임신 및 보호출산 지원과 아동 보호에 관한 특별법 -/

namespace KoreanLaw.CrisisPregnancy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«위기임산부» : LegalTerm .crisisPregnancy :=
  ⟨"위기임산부", "제2조제1호", "\"위기임산부\"란 「모자보건법」 제2조제1호에 따른 임신 중 여성(이하 \"위기임부\"라 한다) 및 분만 후 6개월 미만인 여성(이하 \"위기산부\"라 한다)으로서 경제적ㆍ심리적ㆍ신체적 사유 등으로 인하여 출산 및 양육에 어려움을 겪고 있는 여성을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«상담기관» : LegalTerm .crisisPregnancy :=
  ⟨"상담기관", "제2조제2호", "\"상담기관\"이란 위기임산부에게 출산 및 양육과 자녀인 아동 보호를 위한 각종 지원에 관한 정보 및 상담을 제공하고 필요한 서비스를 연계 및 지원하기 위하여 제6조에 따라 지정된 기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«비식별화» : LegalTerm .crisisPregnancy :=
  ⟨"비식별화", "제2조제3호", "\"비식별화\"란 제9조 및 제14조에 따른 신청을 한 위기임산부의 개인정보에 대하여 관리번호 부여 후 「개인정보 보호법」 제2조에 따른 가명처리를 하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보호출산» : LegalTerm .crisisPregnancy :=
  ⟨"보호출산", "제2조제4호", "\"보호출산\"이란 위기임부가 제7조에 따른 상담을 모두 마치고 제9조에 따른 신청을 한 후 비식별화를 하고 출산하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«출생증서» : LegalTerm .crisisPregnancy :=
  ⟨"출생증서", "제2조제5호", "\"출생증서\"란 보호출산으로 태어나거나 제14조에 따라 보호된 아동의 출생 당시의 정보 및 생모ㆍ생부의 정보로서 제15조제1항에 따라 작성된 기록을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .crisisPregnancy :=
  ⟨"보호자", "제2조제6호", "\"보호자\"란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「민법」에 따른 친권자 및 후견인\n나. 가목의 보호자가 없는 경우 「민법」에 따른 부양의무자로서 사실상 해당 임산부를 보호하는 사람\n다. 가목 및 나목의 보호자가 없는 경우 사실상 해당 아동을 보호ㆍ양육하는 「아동복지법」 제52조제1항제1호, 제2호 또는 제4호에 따른 시설의 장 또는 같은 법 제15조제1항제3호에 따라 아동을 보호ㆍ양육하는 가정위탁보호자 중 지방자치단체의 장이 보호자로 지명하는 사람(가목에 따른 후견인을 선임하기 전까지로 한정한다)"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘위기임산부’의 정의 중 ‘6개월 미만’. -/
abbrev bound2i1 (months : Nat) : Prop :=
  months < 6

/-- 제4조제1항. 실태조사 등 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조제2항. 실태조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제4항. 보호출산 신청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 출생사실의 통보 등 중 ‘14일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제5항. 출생사실의 통보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 아동의 보호조치 중 ‘7일 이상’. -/
abbrev bound12p1 (days : Nat) : Prop :=
  days ≥ 7

/-- 제22조제1항. 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조. 벌칙 중 ‘3년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.CrisisPregnancy
