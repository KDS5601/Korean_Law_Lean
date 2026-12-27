import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 무형유산의 보전 및 진흥에 관한 법률 -/

namespace KoreanLaw.IntangibleHeritage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«무형유산» : LegalTerm .intangibleHeritage :=
  ⟨"무형유산", "제2조제1호", "“무형유산”이란 「국가유산기본법」 제3조제4호에 해당하는 유산으로서 다음 각 목의 것을 말한다.\n가. 전통적 공연ㆍ예술\n나. 공예, 미술 등에 관한 전통기술\n다. 한의약, 농경ㆍ어로 등에 관한 전통지식\n라. 구전 전통 및 표현\n마. 의식주 등 전통적 생활관습\n바. 민간신앙 등 사회적 의식(儀式)\n사. 전통적 놀이ㆍ축제 및 기예ㆍ무예"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전형» : LegalTerm .intangibleHeritage :=
  ⟨"전형", "제2조제2호", "“전형(典型)”이란 해당 무형유산의 가치를 구성하는 본질적인 특징으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보유자» : LegalTerm .intangibleHeritage :=
  ⟨"보유자", "제2조제3호", "“보유자”란 제17조제1항 또는 제32조제2항에 따라 인정되어 무형유산의 기능, 예능 등을 대통령령으로 정하는 바에 따라 전형대로 체득ㆍ실현할 수 있는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보유단체» : LegalTerm .intangibleHeritage :=
  ⟨"보유단체", "제2조제4호", "“보유단체”란 제17조제1항 또는 제32조제2항에 따라 인정되어 무형유산의 기능, 예능 등을 대통령령으로 정하는 바에 따라 전형대로 체득ㆍ실현할 수 있는 단체를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전승교육사» : LegalTerm .intangibleHeritage :=
  ⟨"전승교육사", "제2조제5호", "“전승교육사”란 제19조제1항에 따라 인정되어 전수교육을 실시하는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«이수자» : LegalTerm .intangibleHeritage :=
  ⟨"이수자", "제2조제6호", "“이수자”란 제26조제1항에 따라 전수교육 이수증을 받은 사람을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«전승자» : LegalTerm .intangibleHeritage :=
  ⟨"전승자", "제2조제7호", "“전승자”란 제3호부터 제6호까지의 어느 하나에 해당하는 사람 또는 단체를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«명예보유자» : LegalTerm .intangibleHeritage :=
  ⟨"명예보유자", "제2조제8호", "“명예보유자”란 국가무형유산의 보유자 중에서 제18조제1항에 따라 인정된 사람 및 전승교육사 중에서 제18조제2항에 따라 인정된 사람을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전수교육» : LegalTerm .intangibleHeritage :=
  ⟨"전수교육", "제2조제9호", "“전수교육”이란 제25조 또는 제30조에 따라 보유자 및 보유단체, 전승교육사, 전수교육학교가 실시하는 교육을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«전승공예품» : LegalTerm .intangibleHeritage :=
  ⟨"전승공예품", "제2조제10호", "“전승공예품”이란 무형유산 중 전통기술 분야의 전승자가 해당 기능을 사용하여 제작한 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«전승공동체» : LegalTerm .intangibleHeritage :=
  ⟨"전승공동체", "제2조제12호", "“전승공동체”란 제17조제1항 단서에 따라 보유자, 보유단체를 인정하기 어려운 경우로서 무형유산을 지역적 또는 역사적으로 공유하며 일정한 유대감 및 정체성을 가지고 자발적으로 무형유산을 실현ㆍ향유함으로써 전승하고 있는 공동체를 말한다."⟩

/-- 제46조. 설치 선언. -/
def «설치».«한국무형유산진흥센터» : Institution .intangibleHeritage :=
  ⟨"한국무형유산진흥센터", "제46조", .required, "국가유산청장은 무형유산의 진흥에 관한 사업과 활동을 효율적으로 지원하기 위하여 「국가유산기본법」 제32조에 따른 국가유산진흥원에 한국무형유산진흥센터를 둔다."⟩

/-- 제47조제1항. 설치 선언. -/
def «설치».«유네스코 아시아ㆍ태평양 무형문화유산 국제정보네트워킹센터» : Institution .intangibleHeritage :=
  ⟨"유네스코 아시아ㆍ태평양 무형문화유산 국제정보네트워킹센터", "제47조제1항", .required, "유네스코의 「무형문화유산의 보호를 위한 협약」(이하 “유네스코 협약”이라 한다) 이행을 장려하고, 아시아ㆍ태평양 지역 등의 무형유산 보호활동 등을 지원하기 위하여 국가유산청 산하에 유네스코 아시아ㆍ태평양 무형문화유산 국제정보네트워킹센터(이하 “유네스코 아ㆍ태무형유산센터”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조. 국가무형유산 전승자·명예보유자의 성명 또는 주소 변경 신고. -/
abbrev report (nameChange addressChange reported : Prop) (daysFromChange : Nat) : Prop :=
  nameChange ∨ addressChange → reported ∧ daysFromChange ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 기본원칙 중 각 호의 결합(모두). -/
abbrev allItems3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제7조제1항. 무형유산기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항. 국가무형유산 등의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 명예보유자의 인정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 명예보유자의 인정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의2. 전승자 등의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 전승자 등의 인정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제21조제1항제8호. 전승자 등의 인정 해제 중 ‘1회 이상’. -/
abbrev bound21p1i8 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조제1항제8호. 전승자 등의 인정 해제 중 ‘매년’의 주기. -/
abbrev annual21p1i8 (years : Nat) : Prop :=
  years = 1

/-- 제22조제1항. 정기조사 등 중 ‘5년마다’. -/
abbrev cycle22p1 (years : Nat) : Prop :=
  years = 5

/-- 제22조제3항. 정기조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조. 신고 사항 중 ‘15일 이내’. -/
abbrev bound23 (days : Nat) : Prop :=
  days ≤ 15

/-- 제28조제1항. 국가무형유산의 공개의무 등 중 ‘1회 이상’. -/
abbrev bound28p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제28조제1항. 국가무형유산의 공개의무 등 중 ‘매년’의 주기. -/
abbrev annual28p1 (years : Nat) : Prop :=
  years = 1

/-- 제33조. 보고 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조. 보고 사항 중 ‘15일 이내’. -/
abbrev bound33 (days : Nat) : Prop :=
  days ≤ 15

/-- 제42조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조의2제1항. 전승공예품의 우선구매 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제1항. 관계 전문가 등의 조사 중 ‘3명 이상’. -/
abbrev bound53p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제55조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제56조. 행정명령 위반 등의 죄 중 ‘3년 이하’. -/
abbrev bound56 (years : Nat) : Prop :=
  years ≤ 3

/-- 제56조. 행정명령 위반 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제57조. 관리행위 방해 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조. 관리행위 방해 등의 죄 중 ‘2년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 2

/-- 제57조. 관리행위 방해 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제58조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.IntangibleHeritage
