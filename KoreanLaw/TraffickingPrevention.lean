import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인신매매등방지 및 피해자보호 등에 관한 법률 -/

namespace KoreanLaw.TraffickingPrevention

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인신매매등» : LegalTerm .traffickingPrevention :=
  ⟨"인신매매등", "제2조제1호", "“인신매매등”이란 성매매와 성적 착취, 노동력 착취, 장기적출 등의 착취를 목적으로 다음 각 목의 어느 하나에 해당하는 행위를 하여 사람을 모집, 운송, 전달, 은닉, 인계 또는 인수하는 것을 말한다. 다만, 「아동ㆍ청소년의 성보호에 관한 법률」 제2조제1호에 따른 아동ㆍ청소년(이하 “아동ㆍ청소년”이라 한다) 또는 「장애인복지법」 제2조에 따른 장애인(이하 “장애인”이라 한다)을 모집, 운송, 전달, 은닉, 인계 또는 인수하는 경우에는 다음 각 목의 어느 하나에 해당하는 행위를 요하지 아니한다.\n가. 사람을 폭행, 협박, 강요, 체포ㆍ감금, 약취ㆍ유인ㆍ매매하는 행위\n나. 사람에게 위계 또는 위력을 행사하거나 사람의 궁박한 상태를 이용하는 행위\n다. 업무관계, 고용관계, 그 밖의 관계로 인하여 사람을 보호ㆍ감독하는 자에게 금품이나 재산상의 이익을 제공하거나 제공하기로 약속하는 행위"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«인신매매등범죄» : LegalTerm .traffickingPrevention :=
  ⟨"인신매매등범죄", "제2조제2호", "“인신매매등범죄”란 인신매매등으로서 다음 각 목의 어느 하나에 해당하는 죄를 말한다.\n가. 「형법」 제2편제28장 유기와 학대의 죄 중 제274조(아동혹사)의 죄, 제31장 약취(略取), 유인(誘引) 및 인신매매의 죄 중 제287조(미성년자의 약취, 유인), 제288조(추행 등 목적 약취, 유인 등), 제289조(인신매매), 제290조(약취, 유인, 매매, 이송 등 상해ㆍ치상), 제291조(약취, 유인, 매매, 이송 등 살인ㆍ치사), 제292조(약취, 유인, 매매, 이송된 사람의 수수ㆍ은닉 등), 제294조(미수범) 및 제296조(예비, 음모)의 죄\n나. 「성매매알선 등 행위의 처벌에 관한 법률」 제18조 및 제23조(미수범)의 죄(같은 법 제18조의 미수범에 한한다)\n다. 「아동ㆍ청소년의 성보호에 관한 법률」 제12조(아동ㆍ청소년 매매행위)부터 제15조(알선영업행위 등)까지의 죄\n라. 「청소년 보호법」 제55조부터 제57조까지의 죄\n마. 「아동복지법」 제71조제1항제1호, 제2호(같은 법 제17조제7호 및 제8호에 해당하는 행위에 한한다), 제3호(같은 법 제17조제10호에 해당하는 행위에 한한다) 및 제4호의 죄\n바. 「근로기준법」 제107조(같은 법 제7조에 해당하는 행위에 한한다)의 죄\n사. 「선원법」 제167조제3호의 죄\n아. 「장애인복지법」 제86조제2항제2호의 죄\n자. 「정신건강증진 및 정신질환자 복지서비스 지원에 관한 법률」 제85조제5호의 죄\n차. 「노숙인 등의 복지 및 자립지원에 관한 법률」 제26조제1항의 죄\n카. 「장기등 이식에 관한 법률」 제44조(같은 조 제1항제2호부터 제6호까지, 제8호 및 제9호의 죄에 한한다), 제45조 및 제48조(같은 조 제3호부터 제7호의 죄에 한한다)의 죄\n타. 가목부터 카목까지의 죄로서 다른 법률에 따라 가중처벌되는 죄"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«인신매매등방지정책조정협의회» : Institution .traffickingPrevention :=
  ⟨"인신매매등방지정책조정협의회", "제9조제1항", .required, "다음 각 호의 사항을 심의하고 관계 부처 간 협력ㆍ조정을 하기 위하여 교육부장관 소속으로 인신매매등방지정책조정협의회(이하 “정책협의회”라 한다)를 둔다.\n1. 종합계획의 수립ㆍ시행에 관한 사항\n2. 인신매매등 예방ㆍ방지 및 피해자 보호ㆍ지원 정책의 분야별 주요 시책에 관한 사항\n3. 인신매매등 예방ㆍ방지 및 피해자 보호ㆍ지원 정책의 개발과 자문에 관한 사항\n4. 그 밖에 위원장이 인신매매등 예방ㆍ방지 및 피해자 보호ㆍ지원을 위하여 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용 대상 인신매매등피해자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 인신매매등 방지 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 인신매매등 방지 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제8조제3항. 인신매매등 방지 종합계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조제5항. 인신매매등 방지 종합계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p5 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 인신매매등방지정책조정협의회 중 ‘15인 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제10조제1항. 인신매매등 실태조사 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제2항. 인신매매등 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 교육 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제21조제2항. 신고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제33조제4항제1호. 지원시설의 설치ㆍ운영 등 중 ‘1년 이내’. -/
abbrev bound33p4i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제4항제2호. 지원시설의 설치ㆍ운영 등 중 ‘2년 이내’. -/
abbrev bound33p4i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제4항제5호. 지원시설의 설치ㆍ운영 등 중 ‘2년 이내’. -/
abbrev bound33p4i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조제1항. 지원시설의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제1항. 지원시설 등의 평가 중 ‘3년마다’. -/
abbrev cycle38p1 (years : Nat) : Prop :=
  years = 3

/-- 제48조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제48조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound48p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제48조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제48조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound48p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare49 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제50조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제50조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.TraffickingPrevention
