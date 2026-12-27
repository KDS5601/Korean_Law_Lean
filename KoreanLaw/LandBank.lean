import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공토지의 비축에 관한 법률 -/

namespace KoreanLaw.LandBank

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공토지» : LegalTerm .landBank :=
  ⟨"공공토지", "제2조제1호", "“공공토지”란 다음 각 목의 어느 하나에 해당하는 토지를 말한다.\n가. 「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」 제4조에 따른 공익사업에 필요한 토지\n나. 토지시장 안정을 위한 수급조절용 토지\n다. 「공유수면 관리 및 매립에 관한 법률」 제2조제4호에 따라 조성된 매립지 및 매립예정지\n라. 「국유재산법」 제5조에 따른 국유재산 또는 「공유재산 및 물품 관리법」 제4조에 따른 공유재산으로서 「한국토지주택공사법」에 따른 한국토지주택공사(이하 “한국토지주택공사”라 한다)가 관계 법령에 따라 국가나 지방자치단체로부터 위탁받아 관리하는 토지\n마. 한국토지주택공사가 보유 중인 토지 중 장기 임대 또는 저가 공급 등 공익 목적에 제공하기 위하여 제9조에 따른 토지은행계정으로 전입되는 토지\n바. 그 밖에 제7조에 따른 공공토지비축심의위원회가 인정하는 토지"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«비축» : LegalTerm .landBank :=
  ⟨"비축", "제2조제2호", "“비축”이란 이 법에 따라 공공토지를 취득 및 관리하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«토지은행» : LegalTerm .landBank :=
  ⟨"토지은행", "제2조제3호", "“토지은행”이란 공공토지의 비축 및 공급을 위하여 제9조제1항에 따라 한국토지주택공사에 설치하는 토지은행계정을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«토지은행사업» : LegalTerm .landBank :=
  ⟨"토지은행사업", "제2조제4호", "“토지은행사업”이란 한국토지주택공사가 토지은행을 운용하여 수행하는 사업으로서 제11조 각 호의 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«비축대상토지» : LegalTerm .landBank :=
  ⟨"비축대상토지", "제2조제5호", "“비축대상토지”란 한국토지주택공사가 토지은행사업으로 취득할 공공토지를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«비축토지» : LegalTerm .landBank :=
  ⟨"비축토지", "제2조제6호", "“비축토지”란 한국토지주택공사가 토지은행사업으로 취득하여 관리하는 공공토지를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«취득» : LegalTerm .landBank :=
  ⟨"취득", "제2조제7호", "“취득”이란 비축대상토지를 매입ㆍ수용ㆍ수탁ㆍ교환하거나 토지은행계정으로 전입하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«관리» : LegalTerm .landBank :=
  ⟨"관리", "제2조제8호", "“관리”란 비축토지를 유지ㆍ보전하거나 비축토지의 가치를 증대시키는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공급» : LegalTerm .landBank :=
  ⟨"공급", "제2조제9호", "“공급”이란 비축토지를 임대ㆍ매각ㆍ교환ㆍ양여 등의 방법으로 공급대상자에게 제공하는 것을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«공공토지비축심의위원회» : Institution .landBank :=
  ⟨"공공토지비축심의위원회", "제7조제1항", .required, "공공토지의 비축 및 공급에 관한 중요 사항을 심의ㆍ의결하기 위하여 국토교통부장관 소속으로 공공토지비축심의위원회(이하 “토지비축위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 한국토지주택공사 이외의 자가 토지은행 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 공공토지비축 종합계획 중 ‘5년마다’. -/
abbrev cycle4p4 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 공공토지비축 시행계획 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 공공토지비축 시행계획 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제5항. 공공토지비축 시행계획 중 ‘매년’의 주기. -/
abbrev annual5p5 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 구성 및 운영 중 ‘20인 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제8조제2항제8호. 구성 및 운영 중 ‘5인 이상’. -/
abbrev bound8p2i8 (people : Nat) : Prop :=
  people ≥ 5

/-- 제17조제2항. 공공개발용 토지의 매수 청구 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제23조제3항. 전매 등의 제한 중 ‘3년 이내’. -/
abbrev bound23p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조. 벌칙 중 ‘3년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LandBank
