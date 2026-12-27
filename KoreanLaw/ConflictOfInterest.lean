import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공직자의 이해충돌 방지법 -/

namespace KoreanLaw.ConflictOfInterest

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .conflictOfInterest :=
  ⟨"공공기관", "제2조제1호", "“공공기관”이란 다음 각 목의 어느 하나에 해당하는 기관ㆍ단체를 말한다.\n가. 국회, 법원, 헌법재판소, 선거관리위원회, 감사원, 고위공직자범죄수사처, 국가인권위원회, 중앙행정기관(대통령 소속 기관과 국무총리 소속 기관을 포함한다)과 그 소속 기관\n나. 「지방자치법」에 따른 지방자치단체의 집행기관 및 지방의회\n다. 「지방교육자치에 관한 법률」에 따른 교육행정기관\n라. 「공직자윤리법」 제3조의2에 따른 공직유관단체\n마. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관\n바. 「초ㆍ중등교육법」, 「고등교육법」 또는 그 밖의 다른 법령에 따라 설치된 각급 국립ㆍ공립 학교"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공직자» : LegalTerm .conflictOfInterest :=
  ⟨"공직자", "제2조제2호", "“공직자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「국가공무원법」 또는 「지방공무원법」에 따른 공무원과 그 밖에 다른 법률에 따라 그 자격ㆍ임용ㆍ교육훈련ㆍ복무ㆍ보수ㆍ신분보장 등에 있어서 공무원으로 인정된 사람\n나. 제1호라목 또는 마목에 해당하는 공공기관의 장과 그 임직원\n다. 제1호바목에 해당하는 각급 국립ㆍ공립 학교의 장과 교직원"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«고위공직자» : LegalTerm .conflictOfInterest :=
  ⟨"고위공직자", "제2조제3호", "“고위공직자”란 다음 각 목의 어느 하나에 해당하는 공직자를 말한다.\n가. 대통령, 국무총리, 국무위원, 국회의원, 국가정보원의 원장 및 차장 등 국가의 정무직공무원\n나. 지방자치단체의 장, 지방의회의원 등 지방자치단체의 정무직공무원\n다. 일반직 1급 국가공무원(「국가공무원법」 제23조에 따라 배정된 직무등급이 가장 높은 등급의 직위에 임용된 고위공무원단에 속하는 일반직공무원을 포함한다) 및 지방공무원과 이에 상응하는 보수를 받는 별정직공무원(고위공무원단에 속하는 별정직공무원을 포함한다)\n라. 대통령령으로 정하는 외무공무원\n마. 고등법원 부장판사급 이상의 법관과 공소청 검사급 이상의 검사\n바. 중장 이상의 장성급(將星級) 장교\n사. 교육공무원 중 총장ㆍ부총장ㆍ학장(대학교의 학장은 제외한다) 및 전문대학의 장과 대학에 준하는 각종 학교의 장, 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도의 교육감\n아. 중대범죄수사청장 및 2급 이상의 중대범죄수사청수사관\n자. 치안감 이상의 경찰공무원 및 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도의 시ㆍ도경찰청장\n차. 소방정감 이상의 소방공무원\n카. 지방국세청장 및 3급 공무원 또는 고위공무원단에 속하는 공무원인 세관장\n타. 다목부터 바목까지, 아목, 자목 및 카목의 공무원으로 임명할 수 있는 직위 또는 이에 상당하는 직위에 임용된 「국가공무원법」 제26조의5 및 「지방공무원법」 제25조의5에 따른 임기제공무원. 다만, 라목ㆍ마목ㆍ아목ㆍ자목 및 카목 중 직위가 지정된 경우에는 그 직위에 임용된 「국가공무원법」 제26조의5 및 「지방공무원법」 제25조의5에 따른 임기제공무원만 해당한다.\n파. 공기업의 장ㆍ부기관장 및 상임감사, 한국은행의 총재ㆍ부총재ㆍ감사 및 금융통화위원회의 추천직 위원, 금융감독원의 원장ㆍ부원장ㆍ부원장보 및 감사, 농업협동조합중앙회ㆍ수산업협동조합중앙회의 회장 및 상임감사\n하. 그 밖에 대통령령으로 정하는 정부의 공무원 및 공직유관단체의 임원"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«이해충돌» : LegalTerm .conflictOfInterest :=
  ⟨"이해충돌", "제2조제4호", "“이해충돌”이란 공직자가 직무를 수행할 때에 자신의 사적 이해관계가 관련되어 공정하고 청렴한 직무수행이 저해되거나 저해될 우려가 있는 상황을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«직무관련자» : LegalTerm .conflictOfInterest :=
  ⟨"직무관련자", "제2조제5호", "“직무관련자”란 공직자가 법령(조례ㆍ규칙을 포함한다. 이하 같다) ㆍ기준(제1호라목부터 바목까지의 공공기관의 규정ㆍ사규 및 기준 등을 포함한다. 이하 같다)에 따라 수행하는 직무와 관련되는 자로서 다음 각 목의 어느 하나에 해당하는 개인ㆍ법인ㆍ단체 및 공직자를 말한다.\n가. 공직자의 직무수행과 관련하여 일정한 행위나 조치를 요구하는 개인이나 법인 또는 단체\n나. 공직자의 직무수행과 관련하여 이익 또는 불이익을 직접적으로 받는 개인이나 법인 또는 단체\n다. 공직자가 소속된 공공기관과 계약을 체결하거나 체결하려는 것이 명백한 개인이나 법인 또는 단체\n라. 공직자의 직무수행과 관련하여 이익 또는 불이익을 직접적으로 받는 다른 공직자. 다만, 공공기관이 이익 또는 불이익을 직접적으로 받는 경우에는 그 공공기관에 소속되어 해당 이익 또는 불이익과 관련된 업무를 담당하는 공직자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«사적이해관계자» : LegalTerm .conflictOfInterest :=
  ⟨"사적이해관계자", "제2조제6호", "“사적이해관계자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 공직자 자신 또는 그 가족(「민법」 제779조에 따른 가족을 말한다. 이하 같다)\n나. 공직자 자신 또는 그 가족이 임원ㆍ대표자ㆍ관리자 또는 사외이사로 재직하고 있는 법인 또는 단체\n다. 공직자 자신이나 그 가족이 대리하거나 고문ㆍ자문 등을 제공하는 개인이나 법인 또는 단체\n라. 공직자로 채용ㆍ임용되기 전 2년 이내에 공직자 자신이 재직하였던 법인 또는 단체\n마. 공직자로 채용ㆍ임용되기 전 2년 이내에 공직자 자신이 대리하거나 고문ㆍ자문 등을 제공하였던 개인이나 법인 또는 단체\n바. 공직자 자신 또는 그 가족이 대통령령으로 정하는 일정 비율 이상의 주식ㆍ지분 또는 자본금 등을 소유하고 있는 법인 또는 단체\n사. 최근 2년 이내에 퇴직한 공직자로서 퇴직일 전 2년 이내에 제5조제1항 각 호의 어느 하나에 해당하는 직무를 수행하는 공직자와 국회규칙, 대법원규칙, 헌법재판소규칙, 중앙선거관리위원회규칙 또는 대통령령으로 정하는 범위의 부서에서 같이 근무하였던 사람\n아. 그 밖에 공직자의 사적 이해관계와 관련되는 자로서 국회규칙, 대법원규칙, 헌법재판소규칙, 중앙선거관리위원회규칙 또는 대통령령으로 정하는 자"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«소속기관장» : LegalTerm .conflictOfInterest :=
  ⟨"소속기관장", "제2조제7호", "“소속기관장”이란 공직자가 소속된 공공기관의 장을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 부동산 보유 사실을 안 날 또는 매수 후 등기 완료일부터 해당 신고일까지의 기간. -/
abbrev disclosure (held purchased : Prop) (daysSinceKnowledge daysSinceRegistration : Nat) : Prop :=
  (held → daysSinceKnowledge ≤ 14) ∧ (purchased → daysSinceRegistration ≤ 14)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 사적이해관계자의 신고 및 회피ㆍ기피 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제5조제1항. 사적이해관계자의 신고 및 회피ㆍ기피 신청 중 ‘14일 이내’. -/
abbrev bound5p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제5조제3항. 사적이해관계자의 신고 및 회피ㆍ기피 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 공공기관 직무 관련 부동산 보유ㆍ매수 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제3항. 공공기관 직무 관련 부동산 보유ㆍ매수 신고 중 ‘14일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제6조제3항. 공공기관 직무 관련 부동산 보유ㆍ매수 신고 중 ‘14일 이내’. -/
abbrev bound6p3n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제7조제1항. 사적이해관계자의 신고 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제2항. 사적이해관계자의 신고 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 고위공직자의 민간 부문 업무활동 내역 제출 및 공개 중 ‘3년 이내’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제8조제1항. 고위공직자의 민간 부문 업무활동 내역 제출 및 공개 중 ‘30일 이내’. -/
abbrev bound8p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제2항. 고위공직자의 민간 부문 업무활동 내역 제출 및 공개 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제9조제1항. 직무관련자와의 거래 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 직무관련자와의 거래 신고 중 ‘14일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조제2항. 직무관련자와의 거래 신고 중 ‘14일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제1항. 가족 채용 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제2항. 가족 채용 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 수의계약 체결 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제16조제1항. 공무수행사인의 공무수행과 관련된 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 위반행위의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 위반행위의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항. 위반행위 신고의 처리 중 ‘10일 이내’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제19조제7항. 위반행위 신고의 처리 중 ‘30일 이내’. -/
abbrev bound19p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제8항. 위반행위 신고의 처리 중 ‘7일 이내’. -/
abbrev bound19p8 (days : Nat) : Prop :=
  days ≤ 7

/-- 제20조제1항. 신고자 등의 보호ㆍ보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제7항. 신고자 등의 보호ㆍ보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조. 비밀누설 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 교육 및 홍보 등 중 ‘1회 이상’. -/
abbrev bound24p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제24조제1항. 교육 및 홍보 등 중 ‘매년’의 주기. -/
abbrev annual24p1 (years : Nat) : Prop :=
  years = 1

/-- 제27조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제27조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제27조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제27조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound27p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount27p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p3 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ConflictOfInterest
