import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사회서비스 이용 및 이용권 관리에 관한 법률 -/

namespace KoreanLaw.SocialVouchers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사회서비스» : LegalTerm .socialVouchers :=
  ⟨"사회서비스", "제2조제1호", "\"사회서비스\"란 「사회복지사업법」 제2조제6호에 따른 사회복지서비스, 「보건의료기본법」 제3조제2호에 따른 보건의료서비스, 그 밖에 이에 준하는 서비스로서 대통령령으로 정하는 서비스를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사회서비스이용권» : LegalTerm .socialVouchers :=
  ⟨"사회서비스이용권", "제2조제2호", "\"사회서비스이용권\"이란 그 명칭 또는 형태와 상관없이 사회서비스 이용자가 사회서비스 제공자에게 제시하여 일정한 사회서비스를 제공받을 수 있도록 그 사회서비스의 수량 또는 그에 상응하는 금액이 기재(전자적 또는 자기적 방법에 의한 기록을 포함한다. 이하 같다)된 증표를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사회서비스 이용자» : LegalTerm .socialVouchers :=
  ⟨"사회서비스 이용자", "제2조제3호", "\"사회서비스 이용자\"(이하 \"이용자\"라 한다)란 사회서비스이용권을 사용하여 제공자로부터 사회서비스를 제공받는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사회서비스 제공자» : LegalTerm .socialVouchers :=
  ⟨"사회서비스 제공자", "제2조제4호", "\"사회서비스 제공자\"(이하 \"제공자\"라 한다)란 제16조에 따라 등록을 하고 이용자가 제시하는 이용권에 따라 사회서비스를 제공하는 자 또는 기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사회서비스 제공인력» : LegalTerm .socialVouchers :=
  ⟨"사회서비스 제공인력", "제2조제5호", "\"사회서비스 제공인력\"(이하 \"제공인력\"이라 한다)이란 제공자에게 고용되어 이용자에 대한 사회서비스 제공 업무를 직접 수행하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제5항. 발급대상이 아닌 사람의 정보 보유 상한과 기한 경과 시 파기 의무. -/
abbrev retention (yearsKept : Nat) (retentionExpired destroyedPromptly : Prop) : Prop :=
  yearsKept ≤ 5 ∧ (retentionExpired → destroyedPromptly)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 사회서비스 제공계획 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 이용자의 비용 부담 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 사회서비스이용권의 발급 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 이의신청 중 ‘60일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제12조제2항. 이의신청 중 ‘15일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제15조의2제1항. 사회서비스이용권의 사용 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조. 제공자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제17조의2. 제공인력의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조의3제2항. 결격사유 확인을 위한 범죄경력조회 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제6항. 제공자의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제7항. 제공자의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제9항. 제공자의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 제공자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제3항. 제공자의 지위승계 중 ‘1개월 이내’. -/
abbrev bound22p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제23조제1항. 제공자 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제23조제1항제2호. 제공자 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound23p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1항제2호. 제공자 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound23p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제23조제1항제4호. 제공자 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound23p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조의2제1항. 제공인력의 자격 취소 및 자격 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조의2제1항제4호. 제공인력의 자격 취소 및 자격 정지 중 ‘3회 이상’. -/
abbrev bound23s2p1i4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제23조의2제2항. 제공인력의 자격 취소 및 자격 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 과징금처분 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제25조의2제1항. 위반사실의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제1항제1호. 위반사실의 공표 중 ‘500만원 이상’(원 단위). -/
abbrev amount25s2p1i1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제25조의2제1항제2호. 위반사실의 공표 중 ‘100분의 10 이상’. -/
abbrev ratio25s2p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제32조제1항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제35조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제36조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조. 벌칙 중 ‘3년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조. 벌칙 중 ‘2년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 벌칙 중 ‘1년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare39 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제40조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item1s2 item1s3 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2

/-- 제40조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SocialVouchers
