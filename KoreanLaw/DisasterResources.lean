import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재난관리자원의 관리 등에 관한 법률 -/

namespace KoreanLaw.DisasterResources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재난관리자원» : LegalTerm .disasterResources :=
  ⟨"재난관리자원", "제2조제1호", "“재난관리자원”이란 「재난 및 안전관리 기본법」(이하 “기본법”이라 한다) 제3조제3호에 따른 재난관리(이하 “재난관리”라 한다)를 위하여 필요한 물품, 재산 및 인력 등 물적ㆍ인적 자원을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재난관리물품» : LegalTerm .disasterResources :=
  ⟨"재난관리물품", "제2조제2호", "“재난관리물품”이란 다음 각 목의 어느 하나에 해당하는 물품으로서 재난관리자원으로 관리하는 물품을 말한다.\n가. 「물품관리법」 제2조제1항에 따른 물품\n나. 「공유재산 및 물품 관리법」 제2조제2호에 따른 물품\n다. 그 밖에 가목 및 나목에 준하는 물품으로서 대통령령으로 정하는 물품"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재난관리재산» : LegalTerm .disasterResources :=
  ⟨"재난관리재산", "제2조제3호", "“재난관리재산”이란 다음 각 목의 어느 하나에 해당하는 재산으로서 재난관리자원으로 관리하는 재산을 말한다.\n가. 「국유재산법」 제5조제1항제1호부터 제3호까지에 해당하는 국유재산\n나. 「공유재산 및 물품 관리법」 제4조제1항제1호부터 제3호까지에 해당하는 공유재산\n다. 그 밖에 가목 및 나목에 준하는 재산으로서 대통령령으로 정하는 재산"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«재난관리인력» : LegalTerm .disasterResources :=
  ⟨"재난관리인력", "제2조제4호", "“재난관리인력”이란 제10호에 따른 관리기관 및 제42조제2항에 따라 관리기관의 장이 미리 협의하거나 협약한 기관ㆍ단체 또는 법인에 소속된 다음 각 목의 어느 하나에 해당하는 인력으로서 재난관리자원으로 관리하는 인력을 말한다.\n가. 「국가기술자격법」이나 그 밖의 법령(외국의 법령을 포함한다)에 따른 자격이나 면허를 취득한 사람\n나. 「자원봉사활동 기본법」 제3조제2호에 따른 자원봉사자\n다. 그 밖에 재난관리에 관한 학식과 경험이 풍부한 사람"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공급업자» : LegalTerm .disasterResources :=
  ⟨"공급업자", "제2조제5호", "“공급업자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 재난관리자원의 제조를 업(業)으로 하는 자\n나. 재난관리자원의 판매, 대여 또는 임대를 업으로 하는 자\n다. 재난관리자원을 사용ㆍ활용하는 용역의 제공을 업으로 하는 자"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공급망관리» : LegalTerm .disasterResources :=
  ⟨"공급망관리", "제2조제6호", "“공급망관리”란 재난관리자원 또는 재난관리자원에 관한 정보가 공급업자로부터 사용자에게 전달되는 일련의 과정을 감독하여 처리ㆍ관리하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공급망관리체계» : LegalTerm .disasterResources :=
  ⟨"공급망관리체계", "제2조제7호", "“공급망관리체계”란 효율적인 공급망관리 활동을 위하여 시설ㆍ장비ㆍ정보ㆍ조직 및 인력 등이 서로 유기적으로 기능을 발휘할 수 있도록 연계된 집합체를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«재난관리물류» : LegalTerm .disasterResources :=
  ⟨"재난관리물류", "제2조제8호", "“재난관리물류”란 재난관리자원이 공급업자로부터 생산ㆍ조달되어 사용자에게 전달되거나 사용자로부터 회수되어 폐기될 때까지 이루어지는 운송ㆍ보관 및 하역(荷役) 등과 이에 부가되는 가공ㆍ조립ㆍ분류ㆍ수리ㆍ포장ㆍ상표부착ㆍ판매ㆍ정보통신 등을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«재난관리물류체계» : LegalTerm .disasterResources :=
  ⟨"재난관리물류체계", "제2조제9호", "“재난관리물류체계”란 효율적인 재난관리물류 활동을 위하여 시설ㆍ장비ㆍ정보ㆍ조직 및 인력 등이 서로 유기적으로 기능을 발휘할 수 있도록 연계된 집합체를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«관리기관» : LegalTerm .disasterResources :=
  ⟨"관리기관", "제2조제10호", "“관리기관”이란 다음 각 목의 기관을 말한다.\n가. 기본법 제3조제5호에 따른 재난관리책임기관\n나. 「공공기관의 운영에 관한 법률」에 따른 공공기관으로서 소관 재난관리자원의 체계적ㆍ효율적인 관리를 위하여 대통령령으로 정하는 공공기관\n다. 「지방공기업법」에 따른 지방공기업으로서 소관 재난관리자원의 체계적ㆍ효율적인 관리를 위하여 대통령령으로 정하는 지방공기업"⟩

/-- 제45조제1항. 설치 선언. -/
def «설치».«지역 재난관리자원 통합관리센터» : Institution .disasterResources :=
  ⟨"지역 재난관리자원 통합관리센터", "제45조제1항", .required, "시ㆍ도지사는 제44조제1항에 따라 관할구역의 재난관리자원을 통합 관리할 때에는 대통령령으로 정하는 바에 따라 지역 재난관리자원 통합관리센터(이하 “지역자원통합관리센터”라 한다)를 설치ㆍ운영하여야 한다."⟩

/-- 제47조제1항. 설치 선언. -/
def «설치».«국가 재난관리자원 통합관리정보센터» : Institution .disasterResources :=
  ⟨"국가 재난관리자원 통합관리정보센터", "제47조제1항", .optional, "행정안전부장관은 자원통합관리시스템을 구축ㆍ운영하고 재난관리자원에 관한 정보를 가공ㆍ축적ㆍ제공하는 통합관리정보체계를 갖추기 위하여 국가 재난관리자원 통합관리정보센터(이하 “국가자원통합관리정보센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제4항. 국가재난관리지원기업 이외의 자가 국가재난관리지원기업 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제62조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
정보센터운영기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 공급망관리정보의 입력 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 재난관리물품의 비축관리계획 등 중 ‘매년’의 주기. -/
abbrev annual28p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조제4항. 재난관리물품의 비축관리기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제2항. 재난관리물품에 대한 불용의 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 불용품의 양여 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 재난관리재산의 관리계획 등 중 ‘매년’의 주기. -/
abbrev annual41p1 (years : Nat) : Prop :=
  years = 1

/-- 제47조제2항. 국가 재난관리자원 통합관리정보센터의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조. 정보센터운영기관 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제1항. 중앙재난안전대책본부장의 동원명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제1항. 재난관리자원의 동원훈련 중 ‘1회 이상’. -/
abbrev bound55p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제55조제1항. 재난관리자원의 동원훈련 중 ‘매년’의 주기. -/
abbrev annual55p1 (years : Nat) : Prop :=
  years = 1

/-- 제56조제2항. 재난관리주관기관의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제63조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound63p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제63조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제63조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound63p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount63p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제63조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound63p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제63조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare64 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제65조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DisasterResources
