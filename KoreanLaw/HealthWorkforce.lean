import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보건의료인력지원법 -/

namespace KoreanLaw.HealthWorkforce

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«보건의료서비스» : LegalTerm .healthWorkforce :=
  ⟨"보건의료서비스", "제2조제1호", "\"보건의료서비스\"란 국민의 건강을 보호ㆍ증진하기 위하여 보건의료인이 행하는 모든 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보건의료기관» : LegalTerm .healthWorkforce :=
  ⟨"보건의료기관", "제2조제2호", "\"보건의료기관\"이란 다음 각 목의 기관이나 시설을 말한다.\n가. 「의료법」에 따른 의료기관\n나. 「약사법」에 따른 약국\n다. 「지역보건법」에 따른 보건소ㆍ보건의료원 및 보건지소\n라. 「농어촌 등 보건의료를 위한 특별조치법」에 따른 보건진료소\n마. 그 밖에 보건의료인이 공중 또는 특정 다수인을 위하여 보건의료서비스를 행하는 시설이나 기관으로서 대통령령으로 정하는 시설이나 기관"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보건의료인력» : LegalTerm .healthWorkforce :=
  ⟨"보건의료인력", "제2조제3호", "\"보건의료인력\"이란 다음 각 목의 면허ㆍ자격 등을 취득한 사람을 말한다.\n가. 「의료법」에 따른 의사, 치과의사, 한의사 및 조산사와 「간호법」에 따른 간호사 및 간호조무사\n나. 「약사법」에 따른 약사 및 한약사\n다. 「의료기사 등에 관한 법률」에 따른 의료기사, 보건의료정보관리사 및 안경사\n라. 「응급의료에 관한 법률」에 따른 응급구조사\n마. 「국민영양관리법」에 따른 영양사 등 보건의료 관계 법령에서 정하는 바에 따라 면허ㆍ자격 등을 취득한 사람으로서 대통령령으로 정하는 사람"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보건의료기관 종사자» : LegalTerm .healthWorkforce :=
  ⟨"보건의료기관 종사자", "제2조제4호", "\"보건의료기관 종사자\"란 제3호의 보건의료인력 외의 사람으로서 보건의료기관에서 보건의료서비스 외의 업무에 종사하는 사람을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«보건의료인력정책심의위원회» : Institution .healthWorkforce :=
  ⟨"보건의료인력정책심의위원회", "제8조제1항", .required, "보건의료인력에 관한 주요 시책을 심의하기 위하여 보건복지부장관 소속으로 보건의료인력정책심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 보건의료인력 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 보건의료인력 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제1항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조제3항. 보건의료인력정책심의위원회 중 ‘25명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제9조제4항. 보건의료인력의 수급관리 중 ‘매년’의 주기. -/
abbrev annual9p4 (years : Nat) : Prop :=
  years = 1

/-- 제9조제5항. 보건의료인력의 수급관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제3항. 통합정보시스템 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제4항. 보건의료인력지원전문기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제4항. 보건의료인력지원전문기관 중 ‘1년 이내’. -/
abbrev bound17p4 (years : Nat) : Prop :=
  years ≤ 1

end KoreanLaw.HealthWorkforce
