import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시와 농어촌 간의 교류촉진에 관한 법률 -/

namespace KoreanLaw.RuralExchange

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농어촌» : LegalTerm .ruralExchange :=
  ⟨"농어촌", "제2조제1호", "“농어촌”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호에 따른 농촌 지역과 「수산업ㆍ어촌 발전 기본법」 제3조제6호에 따른 어촌 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«마을» : LegalTerm .ruralExchange :=
  ⟨"마을", "제2조제4호", "“마을”이란 농어촌으로서 「지방자치법」 제3조제3항에 따른 동(洞)ㆍ리(里) 또는 같은 법 제7조제4항에 따른 행정동ㆍ리를 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«마을협의회» : LegalTerm .ruralExchange :=
  ⟨"마을협의회", "제2조제4호의2", "“마을협의회”란 농어촌체험ㆍ휴양마을사업을 운영하기 위하여 하나 또는 둘 이상 마을의 주민들로 구성된 협의체를 말한다."⟩

/-- 제2조제4호의3. 정의 선언. -/
def «정의».«어촌계» : LegalTerm .ruralExchange :=
  ⟨"어촌계", "제2조제4호의3", "“어촌계”란 「수산업협동조합법」 제15조에 따라 설립된 단체를 말한다."⟩

/-- 제2조제4호의4. 정의 선언. -/
def «정의».«마을공동시설» : LegalTerm .ruralExchange :=
  ⟨"마을공동시설", "제2조제4호의4", "“마을공동시설”이란 마을 주민 또는 어촌계 구성원이 공동으로 이용하는 시설로서 다음 각 목의 어느 하나에 해당하는 자가 소유하는 폐교, 마을회관, 체험관, 경로당, 건강관리실과 그 밖에 이와 유사한 시설을 말한다.\n가. 국가 또는 지방자치단체\n나. 마을 또는 어촌계\n다. 마을협의회 또는 어촌계가 농어촌체험ㆍ휴양마을사업을 운영하기 위하여 설립한 법인"⟩

/-- 제2조제4호의5. 정의 선언. -/
def «정의».«가구» : LegalTerm .ruralExchange :=
  ⟨"가구", "제2조제4호의5", "“가구”란 「주민등록법」 제7조제1항에 따른 세대별 주민등록표에 기재된 사람으로 구성되어 거주와 생계를 함께 하는 생활단위를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농어촌체험ㆍ휴양마을사업» : LegalTerm .ruralExchange :=
  ⟨"농어촌체험ㆍ휴양마을사업", "제2조제5호", "“농어촌체험ㆍ휴양마을사업”이란 마을협의회 또는 어촌계가 마을의 자연환경, 전통문화 등 부존자원(賦存資源)을 활용하여 도시민에게 생활체험ㆍ휴양공간 프로그램을 제공하고 이와 함께 지역 농림수산물 등을 판매하거나 숙박 또는 음식 등의 서비스를 제공하는 업(業)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«농어촌체험ㆍ휴양마을사업자» : LegalTerm .ruralExchange :=
  ⟨"농어촌체험ㆍ휴양마을사업자", "제2조제6호", "“농어촌체험ㆍ휴양마을사업자”란 제5조에 따라 농어촌체험ㆍ휴양마을사업을 운영하는 자로 지정을 받은 마을협의회 또는 어촌계를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«관광농원사업» : LegalTerm .ruralExchange :=
  ⟨"관광농원사업", "제2조제7호", "“관광농원사업”이란 「농어촌정비법」 제2조제16호나목의 업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«도시와 농어촌 교류» : LegalTerm .ruralExchange :=
  ⟨"도시와 농어촌 교류", "제2조제8호", "“도시와 농어촌 교류”란 농어촌체험ㆍ휴양마을사업, 관광농원사업 등을 통하여 도시와 농어촌 간에 이루어지는 인적 교류와 농림수산물 등의 상품, 생활체험ㆍ휴양서비스, 정보 또는 문화 등의 교환ㆍ거래 및 제공 등을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«도농자매결연» : LegalTerm .ruralExchange :=
  ⟨"도농자매결연", "제2조제9호", "“도농자매결연”이란 도시의 주민ㆍ기업ㆍ단체ㆍ기관과 마을의 주민ㆍ단체(어촌계를 포함한다) 간에 도시와 농어촌 교류(이하 “도농교류”라 한다)를 목적으로 일정한 행위를 할 것을 약속하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«농어촌정주지원» : LegalTerm .ruralExchange :=
  ⟨"농어촌정주지원", "제2조제10호", "“농어촌정주(定住)지원”이란 농어촌으로 이주하여 정착하려는 도시민에게 정보와 교육을 제공하고 정주 대상 마을의 정비 등에 필요한 지원을 하는 행위를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제2항. 농어촌체험ㆍ휴양마을사업자의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제26조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
농림축산식품부장관 또는 해양수산부장관이 제26조제2항에 따라 위탁한 업무에 종사하는 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 도농교류의 날 중 ‘매년’의 주기. -/
abbrev annual3s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항제3호. 농어촌체험ㆍ휴양마을사업자의 지정 중 ‘3분의 1 이상’. -/
abbrev ratio5p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제11조제1항. 농어촌체험ㆍ휴양마을사업자의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조제1항. 농어촌체험ㆍ휴양마을사업자의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항제7호. 농어촌체험ㆍ휴양마을사업자의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound11p1i7 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조제3항. 도농교류지원기구의 지정 중 ‘60일 이내’. -/
abbrev bound21p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제22조제1항. 도농교류지원기구의 지정취소 등 중 ‘2개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제22조제2항. 도농교류지원기구의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제2항제2호. 도농교류지원기구의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound22p2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound27 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제28조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제28조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount28p3 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.RuralExchange
