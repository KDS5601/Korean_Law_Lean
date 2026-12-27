import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국민 평생 직업능력 개발법 -/

namespace KoreanLaw.VocationalSkills

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«직업능력개발훈련» : LegalTerm .vocationalSkills :=
  ⟨"직업능력개발훈련", "제2조제1호", "\"직업능력개발훈련\"이란 모든 국민에게 평생에 걸쳐 직업에 필요한 직무수행능력(지능정보화 및 포괄적 직업ㆍ직무기초능력을 포함한다)을 습득ㆍ향상시키기 위하여 실시하는 훈련을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«직업능력개발사업» : LegalTerm .vocationalSkills :=
  ⟨"직업능력개발사업", "제2조제2호", "\"직업능력개발사업\"이란 직업능력개발훈련, 직업ㆍ진로 상담 및 경력개발 지원, 직업능력개발훈련 과정ㆍ매체의 개발 및 직업능력개발에 관한 조사ㆍ연구 등을 하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«직업능력개발훈련시설» : LegalTerm .vocationalSkills :=
  ⟨"직업능력개발훈련시설", "제2조제3호", "\"직업능력개발훈련시설\"이란 다음 각 목의 시설을 말한다.\n가. 공공직업훈련시설: 국가ㆍ지방자치단체 및 대통령령으로 정하는 공공단체(이하 \"공공단체\"라 한다)가 직업능력개발훈련을 위하여 설치한 시설로서 제27조에 따라 고용노동부장관과 협의하거나 고용노동부장관의 승인을 받아 설치한 시설\n나. 지정직업훈련시설: 직업능력개발훈련을 위하여 설립ㆍ설치된 직업전문학교ㆍ실용전문학교 등의 시설로서 제28조에 따라 고용노동부장관이 지정한 시설"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .vocationalSkills :=
  ⟨"근로자", "제2조제4호", "\"근로자\"란 사업주에게 고용된 사람과 취업할 의사가 있는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기능대학» : LegalTerm .vocationalSkills :=
  ⟨"기능대학", "제2조제5호", "\"기능대학\"이란 「고등교육법」 제2조제4호에 따른 전문대학으로서 학위과정인 제40조에 따른 다기능기술자과정 또는 학위전공심화과정을 운영하면서 직업훈련과정을 병설운영하는 교육ㆍ훈련기관을 말한다."⟩

/-- 제22조의2제1항. 설치 선언. -/
def «설치».«인적자원개발위원회» : Institution .vocationalSkills :=
  ⟨"인적자원개발위원회", "제22조의2제1항", .optional, "고용노동부장관은 다음 각 호에 관한 사항을 심의하기 위하여 지역별로 인적자원개발위원회(이하 \"지역인적자원개발위원회\"라 한다)를 설치ㆍ운영할 수 있다.\n1. 지역 인력양성 기본계획의 수립\n2. 지역 내 인력 및 교육훈련 수요조사\n3. 지역 교육훈련기관 및 과정에 대한 현황 조사\n4. 지역 내 인적자원개발 관련 재원 배분 및 조정\n5. 지역 내 인력양성사업의 연계와 평가\n6. 해당 지역에서 중앙행정기관 및 지방자치단체가 실시하는 인력양성사업의 효율화를 위한 개선 및 예산 반영 의견 제시\n7. 그 밖에 지역의 인적자원개발 활성화를 위하여 필요한 사항으로서 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 직업능력개발기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 직업능력개발기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제9조제2항. 훈련계약과 권리ㆍ의무 중 ‘5년 이내’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조제2항. 직업능력개발훈련의 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조제2항. 직업능력개발훈련과정ㆍ계좌적합훈련과정의 인정 및 인정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제20조제1항. 사업주 및 사업주단체등에 대한 직업능력개발 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7

/-- 제20조제2항. 사업주 및 사업주단체등에 대한 직업능력개발 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조제1항. 산업부문별 직업능력개발사업 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item6

/-- 제24조제2항. 직업능력개발훈련과정의 인정 및 인정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제25조제5항. 개인별 직무능력정보의 수집ㆍ제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조제3항. 직무능력의 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 공공직업훈련시설의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항제2호. 공공직업훈련시설의 설치 등 중 ‘1년 이상’. -/
abbrev bound27p2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조제1항제3호. 지정직업훈련시설 중 ‘1명 이상’. -/
abbrev bound28p1i3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제28조제3항. 지정직업훈련시설 중 ‘3개월 이상’. -/
abbrev bound28p3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제29조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제31조제1항. 지정직업훈련시설의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제31조제1항. 지정직업훈련시설의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제1항제5호. 지정직업훈련시설의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound31p1i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조제2항. 직업능력개발훈련법인의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제32조제2항제7호. 직업능력개발훈련법인의 설립 등 중 ‘6개월 이내’. -/
abbrev bound32p2i7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제2항제7호. 직업능력개발훈련법인의 설립 등 중 ‘1년 이상’. -/
abbrev bound32p2i7n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조제3항. 직업능력개발훈련법인의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조의2제3항. 직업능력개발훈련법인 해산의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio32s2p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제34조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조제5호. 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount34i5 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제35조제1항. 직업능력개발훈련교사의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제3항. 직업능력개발훈련교사의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조제3항제2호. 직업능력개발훈련교사의 양성 중 ‘3개월 이내’. -/
abbrev bound36p3i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조제3항제4호. 직업능력개발훈련교사의 양성 중 ‘1년 이상’. -/
abbrev bound36p3i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제41조제1항. 학점의 인정 및 학위수여 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제2항. 학점의 인정 및 학위수여 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제44조제2항제3호. 교원 등의 임용ㆍ정년ㆍ복무 등 중 ‘60세 이상’. -/
abbrev bound44p2i3 (age : Nat) : Prop :=
  age ≥ 60

/-- 제46조제1항. 사업계획의 제출 및 회계연도 등 중 ‘매년’의 주기. -/
abbrev annual46p1 (years : Nat) : Prop :=
  years = 1

/-- 제49조제1항. 인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항제3호. 인가의 취소 등 중 ‘2개월 이상’. -/
abbrev bound49p1i3 (months : Nat) : Prop :=
  months ≥ 2

/-- 제49조의2제1항. 학위전공심화과정 설치인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조의2제1항제3호. 학위전공심화과정 설치인가의 취소 등 중 ‘2개월 이상’. -/
abbrev bound49s2p1i3 (months : Nat) : Prop :=
  months ≥ 2

/-- 제55조제1항. 부정행위에 따른 지원ㆍ융자 또는 수강의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제2항. 부정행위에 따른 지원ㆍ융자 또는 수강의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 부정수급액 등의 반환 및 추가징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제2항. 부정수급액 등의 반환 및 추가징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제3항. 부정수급액 등의 반환 및 추가징수 중 ‘5배 이하’. -/
abbrev bound56p3 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제56조제4항. 부정수급액 등의 반환 및 추가징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조의2제1항. 직업능력개발훈련 위탁계약해지 등의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조의2제1항제1호. 직업능력개발훈련 위탁계약해지 등의 공표 중 ‘3년 이내’. -/
abbrev bound56s2p1i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제56조의2제1항제2호. 직업능력개발훈련 위탁계약해지 등의 공표 중 ‘3년 이내’. -/
abbrev bound56s2p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제56조의2제1항제2호. 직업능력개발훈련 위탁계약해지 등의 공표 중 ‘3회 이상’. -/
abbrev bound56s2p1i2n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제56조의2제2항. 직업능력개발훈련 위탁계약해지 등의 공표 중 ‘1개월 이상’. -/
abbrev bound56s2p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제58조제1항. 지도ㆍ감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제62조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제62조의3. 벌칙 중 ‘5년 이하’. -/
abbrev bound62s3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제62조의3. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount62s3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제62조의4. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조의4. 벌칙 중 ‘3년 이하’. -/
abbrev bound62s4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조의4. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62s4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제62조의5. 벌칙 중 ‘1년 이하’. -/
abbrev bound62s5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조의5. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62s5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조의6. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare62s6 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제63조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제63조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.VocationalSkills
