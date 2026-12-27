import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 동물원 및 수족관의 관리에 관한 법률 -/

namespace KoreanLaw.Zoos

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«동물원» : LegalTerm .zoos :=
  ⟨"동물원", "제2조제1호", "“동물원”이란 야생동물 등을 보전ㆍ증식하고 그 생태ㆍ습성을 조사ㆍ연구함으로써 생물다양성을 보전하며, 국민에게 전시ㆍ교육을 통해 야생동물에 대한 다양한 정보를 제공하는 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수족관» : LegalTerm .zoos :=
  ⟨"수족관", "제2조제2호", "“수족관”이란 해양생물 또는 담수생물 등을 보전ㆍ증식하고 그 생태ㆍ습성을 조사ㆍ연구함으로써 생물다양성을 보전하며, 국민에게 전시ㆍ교육을 통해 해양생물 또는 담수생물 등에 대한 다양한 정보를 제공하는 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«야생동물» : LegalTerm .zoos :=
  ⟨"야생동물", "제2조제3호", "“야생동물”이란 「야생생물 보호 및 관리에 관한 법률」 제2조제1호에 따른 야생생물 중 동물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해양생물» : LegalTerm .zoos :=
  ⟨"해양생물", "제2조제4호", "“해양생물”이란 「해양생태계의 보전 및 관리에 관한 법률」 제2조제8호에 따른 해양생물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«담수생물» : LegalTerm .zoos :=
  ⟨"담수생물", "제2조제5호", "“담수생물”이란 「야생생물 보호 및 관리에 관한 법률」 제2조제1호에 따른 야생생물 중 강, 호소(湖沼) 등 물에 사는 생물을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보유동물» : LegalTerm .zoos :=
  ⟨"보유동물", "제2조제6호", "“보유동물”이란 동물원 또는 수족관이 소유하고 있거나 임대ㆍ위탁 등을 통해 보유하고 있는 모든 동물을 말한다. 이 경우 동물원 또는 수족관에서 증식된 동물을 포함한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«동물원 및 수족관 동물관리위원회_제7조제1항» : Institution .zoos :=
  ⟨"동물원 및 수족관 동물관리위원회", "제7조제1항", .optional, "기후에너지환경부장관과 해양수산부장관은 다음 각 호의 사항을 자문하기 위하여 대통령령으로 정하는 바에 따라 기후에너지환경부와 해양수산부가 공동으로 운영하는 동물원 및 수족관 동물관리위원회를 설치할 수 있다.\n1. 종합계획의 수립ㆍ시행에 관한 사항\n2. 그 밖에 보유동물 관리를 위하여 대통령령으로 정하는 사항"⟩

/-- 제7조제2항. 설치 선언. -/
def «설치».«동물원 및 수족관 동물관리위원회_제7조제2항» : Institution .zoos :=
  ⟨"동물원 및 수족관 동물관리위원회", "제7조제2항", .optional, "시ㆍ도지사는 다음 각 호의 사항을 자문하기 위하여 해당 지방자치단체의 조례로 정하는 바에 따라 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도에 동물원 및 수족관 동물관리위원회를 설치할 수 있다.\n1. 시ㆍ도별계획의 수립ㆍ시행에 관한 사항\n2. 그 밖에 관할구역 내 보유동물 관리를 위하여 조례로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제2항. 허가 취소일부터 허가권자에게 허가증을 반납할 기한. -/
abbrev returnPermit (cancelled returned : Prop) (days : Nat) : Prop :=
  cancelled → returned ∧ days ≤ 7

/-- 제15조제1항. 제3호의 보유동물 외부 이동 전시 금지. 허가받은 다른 동물원·수족관 또는 공동부령상 공익 목적 예외. -/
abbrev offsiteBan (justCause otherLicensedVenue publicPurpose jointRule : Prop) : Prop :=
  ¬justCause ∧ ¬otherLicensedVenue ∧ ¬(publicPurpose ∧ jointRule)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 동물원 및 수족관 관리 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 동물원 및 수족관 관리 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제3항. 동물원 및 수족관 관리 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p3 (years : Nat) : Prop :=
  years = 5

/-- 제9조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제9조제1호. 결격사유 중 ‘19세 미만’. -/
abbrev bound9i1 (age : Nat) : Prop :=
  age < 19

/-- 제10조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제1항제3호. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound10p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제2항. 허가의 취소 등 중 ‘7일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조제1항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제12조제1항. 동물원 및 수족관 검사관 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 동물원 및 수족관의 개방과 휴ㆍ폐원 중 ‘3개월 이상’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제13조제2항. 동물원 및 수족관의 개방과 휴ㆍ폐원 중 ‘3개월 이상’. -/
abbrev bound13p2n2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제13조제2항. 동물원 및 수족관의 개방과 휴ㆍ폐원 중 ‘10일 이내’. -/
abbrev bound13p2n3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제2항. 질병관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 동물원 및 수족관 근무자 등에 대한 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 자료의 제출 중 ‘매년’의 주기. -/
abbrev annual21p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조제2항. 자료의 제출 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제1항. 조치명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제3항. 거점동물원ㆍ수족관의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제3항제2호. 거점동물원ㆍ수족관의 지정ㆍ운영 중 ‘1년 이상’. -/
abbrev bound24p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제1항. 벌칙 중 ‘300만원 이상’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제30조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제2항. 벌칙 중 ‘200만원 이상’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제30조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30p2n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제32조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Zoos
