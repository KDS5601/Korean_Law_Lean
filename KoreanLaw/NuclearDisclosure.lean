import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 원자력안전 정보공개 및 소통에 관한 법률 -/

namespace KoreanLaw.NuclearDisclosure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«원자력안전정보» : LegalTerm .nuclearDisclosure :=
  ⟨"원자력안전정보", "제2조제1항제1호", "“원자력안전정보”란 다음 각 목의 정보를 말한다.\n가. 「원자력안전법」 제2조제5호에 따른 방사성물질 또는 그에 따라 오염된 물질(이하 “방사성물질등”이라 한다)의 사용ㆍ취급ㆍ저장ㆍ보관ㆍ처리ㆍ배출ㆍ처분ㆍ운반ㆍ폐기와 그 밖의 관리에 관한 정보\n나. 「원자력안전법」 제2조제20호에 따른 원자력이용시설(같은 법 제30조에 따른 교육용의 원자로 및 관계시설은 제외한다. 이하 “원자력이용시설”이라 한다)에 대한 건설ㆍ운영 허가에 관한 정보\n다. 「생활주변방사선 안전관리법」 제2조제1호에 따른 생활주변방사선, 같은 조 제2호에 따른 원료물질, 같은 조 제3호에 따른 공정부산물 및 같은 조 제4호에 따른 가공제품의 안전관리에 관한 정보\n라. 그 밖에 원자력의 연구ㆍ개발ㆍ생산ㆍ이용 등에 관한 정보로서 대통령령으로 정하는 정보"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«원자력안전정보관계기관» : LegalTerm .nuclearDisclosure :=
  ⟨"원자력안전정보관계기관", "제2조제1항제2호", "“원자력안전정보관계기관”이란 다음 각 목의 기관을 말한다.\n가. 「원자력 손해배상법」 제2조제1항제3호가목부터 사목까지의 어느 하나에 해당하는 자(교육용 원자로 및 관계시설의 건설허가 또는 운영허가를 받은 기관은 제외한다. 이하 “원자력사업자”라 한다)\n나. 제5조제1항에 따른 원자력안전정보공유센터\n다. 「원자력안전법」 제6조에 따라 설립된 한국원자력통제기술원\n라. 「원자력안전법」 제7조의2에 따라 설립된 한국원자력안전재단\n마. 「한국원자력안전기술원법」에 따라 설립된 한국원자력안전기술원"⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«공개» : LegalTerm .nuclearDisclosure :=
  ⟨"공개", "제2조제1항제3호", "“공개”란 정부와 원자력안전정보관계기관이 이 법에 따라 원자력안전정보를 열람하게 하거나 그 사본ㆍ복제물을 교부하는 것 또는 「전자정부법」 제2조제10호에 따른 정보통신망(이하 “정보통신망”이라 한다)을 통하여 정보를 공시하거나 제공하는 것 등을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«주변지역» : LegalTerm .nuclearDisclosure :=
  ⟨"주변지역", "제2조제1항제4호", "“주변지역”이란 「원자력시설 등의 방호 및 방사능 방재 대책법」 제20조의2제1항제1호에 따른 예방적보호조치구역을 말한다. 다만, 연구용원자로 및 관계시설의 경우에는 방사선비상계획구역을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«원자력안전협의회» : Institution .nuclearDisclosure :=
  ⟨"원자력안전협의회", "제13조제1항", .required, "원자력안전위원회는 주변지역을 관할하는 지방자치단체 및 지역 주민과의 원자력안전정보의 공개 및 소통을 위하여 해당 시ㆍ군ㆍ구(자치구를 말한다. 이하 “시ㆍ군ㆍ구”라 한다) 또는 해당 시ㆍ군ㆍ구를 관할하는 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도와 주민대표 등이 참여하는 원자력안전협의회(이하 “협의회”라 한다)를 구성ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제1항. 정보공유센터 이외의 자가 원자력안전정보공유센터 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 원자력안전정보공유센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제3항. 원자력안전정보공유센터 중 ‘6개월 이내’. -/
abbrev bound5p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제19조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제19조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound19p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount19p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare20 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제21조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.NuclearDisclosure
