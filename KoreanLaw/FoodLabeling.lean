import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 식품 등의 표시ㆍ광고에 관한 법률 -/

namespace KoreanLaw.FoodLabeling

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«식품» : LegalTerm .foodLabeling :=
  ⟨"식품", "제2조제1호", "\"식품\"이란 「식품위생법」 제2조제1호에 따른 식품(해외에서 국내로 수입되는 식품을 포함한다)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«식품첨가물» : LegalTerm .foodLabeling :=
  ⟨"식품첨가물", "제2조제2호", "\"식품첨가물\"이란 「식품위생법」 제2조제2호에 따른 식품첨가물(해외에서 국내로 수입되는 식품첨가물을 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기구» : LegalTerm .foodLabeling :=
  ⟨"기구", "제2조제3호", "\"기구\"란 「식품위생법」 제2조제4호에 따른 기구(해외에서 국내로 수입되는 기구를 포함한다)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«용기ㆍ포장» : LegalTerm .foodLabeling :=
  ⟨"용기ㆍ포장", "제2조제4호", "\"용기ㆍ포장\"이란 「식품위생법」 제2조제5호에 따른 용기ㆍ포장(해외에서 국내로 수입되는 용기ㆍ포장을 포함한다)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«건강기능식품» : LegalTerm .foodLabeling :=
  ⟨"건강기능식품", "제2조제5호", "\"건강기능식품\"이란 「건강기능식품에 관한 법률」 제3조제1호에 따른 건강기능식품(해외에서 국내로 수입되는 건강기능식품을 포함한다)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«축산물» : LegalTerm .foodLabeling :=
  ⟨"축산물", "제2조제6호", "\"축산물\"이란 「축산물 위생관리법」 제2조제2호에 따른 축산물(해외에서 국내로 수입되는 축산물을 포함한다)을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«표시» : LegalTerm .foodLabeling :=
  ⟨"표시", "제2조제7호", "\"표시\"란 식품, 식품첨가물, 기구, 용기ㆍ포장, 건강기능식품, 축산물(이하 \"식품등\"이라 한다) 및 이를 넣거나 싸는 것(그 안에 첨부되는 종이 등을 포함한다)에 적는 문자ㆍ숫자 또는 도형을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«영양표시» : LegalTerm .foodLabeling :=
  ⟨"영양표시", "제2조제8호", "\"영양표시\"란 식품, 식품첨가물, 건강기능식품, 축산물에 들어있는 영양성분의 양(量) 등 영양에 관한 정보를 표시하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«나트륨 함량 비교 표시» : LegalTerm .foodLabeling :=
  ⟨"나트륨 함량 비교 표시", "제2조제9호", "\"나트륨 함량 비교 표시\"란 식품의 나트륨 함량을 동일하거나 유사한 유형의 식품의 나트륨 함량과 비교하여 소비자가 알아보기 쉽게 색상과 모양을 이용하여 표시하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«광고» : LegalTerm .foodLabeling :=
  ⟨"광고", "제2조제10호", "\"광고\"란 라디오ㆍ텔레비전ㆍ신문ㆍ잡지ㆍ인터넷ㆍ인쇄물ㆍ간판 또는 그 밖의 매체를 통하여 음성ㆍ음향ㆍ영상 등의 방법으로 식품등에 관한 정보를 나타내거나 알리는 행위를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«영업자» : LegalTerm .foodLabeling :=
  ⟨"영업자", "제2조제11호", "\"영업자\"란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「건강기능식품에 관한 법률」 제5조에 따라 허가를 받은 자 또는 같은 법 제6조에 따라 신고를 한 자\n나. 「식품위생법」 제37조제1항에 따라 허가를 받은 자 또는 같은 조 제4항에 따라 신고하거나 같은 조 제5항에 따라 등록을 한 자\n다. 「축산물 위생관리법」 제22조에 따라 허가를 받은 자 또는 같은 법 제24조에 따라 신고를 한 자\n라. 「수입식품안전관리 특별법」 제15조제1항에 따라 영업등록을 한 자"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«소비기한» : LegalTerm .foodLabeling :=
  ⟨"소비기한", "제2조제12호", "\"소비기한\"이란 식품등에 표시된 보관방법을 준수할 경우 섭취하여도 안전에 이상이 없는 기한을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«식품등표시광고자문위원회» : Institution .foodLabeling :=
  ⟨"식품등표시광고자문위원회", "제12조제1항", .optional, "식품의약품안전처장의 자문에 응하여 식품등의 표시 또는 광고 정책 등을 조사ㆍ심의하기 위하여 식품의약품안전처 소속으로 식품등표시광고자문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제3항. 실증자료 제출기한. 정당한 사유 인정과 식품의약품안전처장의 연장 결정은 구분한다. -/
abbrev substantiation (elapsed extra : Nat) (justified extended : Prop) : Prop :=
  elapsed ≤ 15 ∨ (justified ∧ extended ∧ elapsed ≤ 15 + extra)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 부당한 표시 또는 광고행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제9조제3항. 표시 또는 광고 내용의 실증 중 ‘15일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제10조제2항. 표시 또는 광고의 자율심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제4항. 표시 또는 광고의 자율심의 중 ‘30일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제7항. 표시 또는 광고의 자율심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조. 심의위원회의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조. 심의위원회의 설치ㆍ운영 중 ‘10명 이상 25명 이하’. -/
abbrev bound11 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 25

/-- 제11조. 심의위원회의 설치ㆍ운영 중 ‘1명 이상’. -/
abbrev bound11n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제11조. 심의위원회의 설치ㆍ운영 중 ‘3분의 1 미만’. -/
abbrev ratio11 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part < 1 * base

/-- 제13조의2제2항. 식품등의 표시ㆍ광고 모니터링 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조의2제3항. 식품등의 표시ㆍ광고 모니터링 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제1항. 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제3항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제3항. 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound16p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항. 품목 등의 제조정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 품목 등의 제조정지 중 ‘6개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항. 영업정지 등의 처분에 갈음하여 부과하는 과징금 처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제20조제1항. 부당한 표시ㆍ광고에 따른 과징금 부과 등 중 ‘2개월 이상’. -/
abbrev bound20p1 (months : Nat) : Prop :=
  months ≥ 2

/-- 제20조제1항. 부당한 표시ㆍ광고에 따른 과징금 부과 등 중 ‘2배 이하’. -/
abbrev bound20p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제26조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제26조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제26조제2항. 벌칙 중 ‘5년 이내’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조제2항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound26p2n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제26조제3항. 벌칙 중 ‘4배 이상 10배 이하’. -/
abbrev bound26p3 (multiple : Nat) : Prop :=
  multiple ≥ 4 ∧ multiple ≤ 10

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제27조. 벌칙 중 ‘5년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조. 벌칙 중 ‘3년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FoodLabeling
