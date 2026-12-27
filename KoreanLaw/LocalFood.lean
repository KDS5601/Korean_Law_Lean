import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역농산물 이용촉진 등 농산물 직거래 활성화에 관한 법률 -/

namespace KoreanLaw.LocalFood

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농산물» : LegalTerm .localFood :=
  ⟨"농산물", "제2조제1호", "“농산물”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제6호가목에 따른 농산물과 대통령령으로 정하는 농산물가공품을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역농산물» : LegalTerm .localFood :=
  ⟨"지역농산물", "제2조제2호", "“지역농산물”이란 특별자치시ㆍ특별자치도ㆍ시ㆍ군ㆍ구(구는 “자치구”를 말한다. 이하 같다)에서 생산ㆍ가공된 농산물로서 해당 지역에서 유통ㆍ판매되는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농산물 직거래» : LegalTerm .localFood :=
  ⟨"농산물 직거래", "제2조제3호", "“농산물 직거래”란 생산자와 소비자가 직접 거래하거나, 중간 유통단계를 한 번만 거쳐 거래하는 것으로서 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 자신이 생산한 농산물을 소비자에게 직접 판매하는 행위\n나. 생산자로부터 농산물의 판매를 위탁받아 소비자에게 판매하는 행위\n다. 생산자로부터 농산물을 구입한 자가 이를 소비자에게 직접 판매하는 행위\n라. 소비자로부터 농산물의 구입을 위탁받아 생산자로부터 이를 직접 구입하는 행위\n마. 그 밖에 대통령령으로 정하는 농산물 거래 행위"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«농업인» : LegalTerm .localFood :=
  ⟨"농업인", "제2조제4호", "“농업인”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«생산자» : LegalTerm .localFood :=
  ⟨"생산자", "제2조제5호", "“생산자”란 농산물을 생산하는 농업인 등 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«생산자단체» : LegalTerm .localFood :=
  ⟨"생산자단체", "제2조제6호", "“생산자단체”란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제4호에 따른 생산자단체를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«농산물 직거래사업장» : LegalTerm .localFood :=
  ⟨"농산물 직거래사업장", "제2조제7호", "“농산물 직거래사업장”이란 농산물 직거래가 이루어지는 사업장으로서 농산물 직매장, 농산물 직거래 장터, 농산물 인터넷 쇼핑몰, 농산물 공동체 직거래장 등 대통령령으로 정하는 사업장을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«농산물 직거래사업자» : LegalTerm .localFood :=
  ⟨"농산물 직거래사업자", "제2조제8호", "“농산물 직거래사업자”란 농산물 직거래를 업(業)으로 하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«지역농산물 취급사업자» : LegalTerm .localFood :=
  ⟨"지역농산물 취급사업자", "제2조제9호", "“지역농산물 취급사업자”란 지역농산물의 유통ㆍ가공을 업으로 하는 자로서 대통령령으로 정하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제1항. 지정일부터 지정 유효기간. -/
abbrev duration (years : Nat) : Prop :=
  years = 2

/-- 제31조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제30조제2항에 따라 위탁받은 업무에 종사하는 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 시행계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 시행계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제7조제2항. 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제4항. 전문기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제4항제4호. 전문기관의 지정 중 ‘1년 이상’. -/
abbrev bound10p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제1항. 구매실적의 제출 및 평가 등 중 ‘3개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조제4항. 광역직거래센터 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제2항. 지정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제5항. 지정의 신청 등 중 ‘1개월 이내’. -/
abbrev bound22p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제25조제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제1항. 지정의 취소 등 중 ‘3개월 이내’. -/
abbrev bound25p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제28조제3항. 지정기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 벌칙 중 ‘3년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제34조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.LocalFood
