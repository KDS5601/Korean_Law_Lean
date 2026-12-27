import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 태권도 진흥 및 태권도공원 조성 등에 관한 법률 -/

namespace KoreanLaw.Taekwondo

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«태권도지도자» : LegalTerm .taekwondo :=
  ⟨"태권도지도자", "제2조제1호", "\"태권도지도자\"란 태권도 교육 및 경기를 위하여 「국민체육진흥법」 제11조제2항에 따라 일정한 자격이 부여된 사람으로서 제19조에 따른 국기원 승단심사를 거친 4단 이상 태권도 단증을 보유한 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«태권도시설» : LegalTerm .taekwondo :=
  ⟨"태권도시설", "제2조제2호", "\"태권도시설\"이란 태권도 수련ㆍ경기ㆍ연구ㆍ전시 등 태권도 활동에 이용되는 시설과 그 부대시설물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«태권도단체» : LegalTerm .taekwondo :=
  ⟨"태권도단체", "제2조제3호", "\"태권도단체\"란 태권도의 발전ㆍ교육ㆍ국제교류 등을 주된 목적으로 설립된 국제기구ㆍ법인 또는 단체를 말한다."⟩

/-- 제13조제4항. 설치 선언. -/
def «설치».«민자유치위원회» : Institution .taekwondo :=
  ⟨"민자유치위원회", "제13조제4항", .required, "민자유치추진계획의 심의 및 민자유치 활동의 지원 등을 위하여 전북특별자치도에 민자유치위원회를 두며, 전북특별자치도지사 소속으로 민자유치본부를 설치할 수 있다."⟩

/-- 제13조제4항. 설치 선언. -/
def «설치».«민자유치본부» : Institution .taekwondo :=
  ⟨"민자유치본부", "제13조제4항", .optional, "민자유치추진계획의 심의 및 민자유치 활동의 지원 등을 위하여 전북특별자치도에 민자유치위원회를 두며, 전북특별자치도지사 소속으로 민자유치본부를 설치할 수 있다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«태권도진흥재단» : Institution .taekwondo :=
  ⟨"태권도진흥재단", "제20조제1항", .required, "공원의 조성ㆍ운영 및 태권도 진흥을 위한 다음 각 호의 지원 사업 등을 효율적으로 수행하기 위하여 문화체육관광부장관의 인가를 받아 태권도진흥재단(이하 \"재단\"이라 한다)을 설립한다.\n1. 공원의 조성 및 운영에 관한 사업\n2. 태권도 진흥을 위한 조사ㆍ연구 사업\n3. 태권도 보존ㆍ보급ㆍ홍보에 관한 사업\n4. 태권도 진흥을 위한 각종 지원 사업\n5. 공원시설 임대에 관한 사업\n6. 태권도 용품ㆍ콘텐츠 개발 등 관련 산업 육성 지원\n7. 그 밖에 문화체육관광부장관이 인정하는 사업\n8. 제1호부터 제7호까지의 사업에 부대되는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제4항. 제2항 민간사업자의 공유재산 대부·사용·수익 기간과 매회 갱신 상한. -/
abbrev publicProperty (renewable renewing : Prop) (initialYears renewalYears : Nat) : Prop :=
  (initialYears ≤ 20 ∧ renewable) ∧ (renewing → renewalYears ≤ 20)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 진흥기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 진흥기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제1항. 태권도의 날 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제3항. 기본계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems11p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제17조제4항. 국ㆍ공유재산의 대부ㆍ사용 등 중 ‘20년 이내’. -/
abbrev bound17p4 (years : Nat) : Prop :=
  years ≤ 20

/-- 제20조제5항. 태권도진흥재단 중 ‘25인 이내’. -/
abbrev bound20p5 (people : Nat) : Prop :=
  people ≤ 25

/-- 제21조의2제1항. 태권도대사범의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems21s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제21조의2제3항. 태권도대사범의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Taekwondo
