import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기업부설연구소등의 연구개발 지원에 관한 법률 -/

namespace KoreanLaw.CorporateLabs

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기업부설연구소» : LegalTerm .corporateLabs :=
  ⟨"기업부설연구소", "제2조제1호", "\"기업부설연구소\"란 다음 각 목의 기업(이하 \"기업\"이라 한다)이 연구개발을 수행하기 위하여 설립ㆍ운영하는 부설 연구기관으로서 제7조에 따른 인정을 받은 기업부설 연구기관을 말한다.\n가. 「상법」 제169조의 회사로서 같은 법 제172조에 따라 성립한 회사\n나. 「중소기업기본법」 제2조에 따른 중소기업\n다. 「지방공기업법」 제49조에 따른 지방공사와 같은 법 제76조에 따른 지방공단\n라. 「공공기관의 운영에 관한 법률」 제5조에 따른 공기업\n마. 「산업기술연구조합 육성법」에 따른 산업기술연구조합\n바. 그 밖에 재화 및 서비스의 생산ㆍ판매 등 영업활동을 하는 기관ㆍ단체로서 대통령령으로 정하는 기관ㆍ단체"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«연구개발전담부서» : LegalTerm .corporateLabs :=
  ⟨"연구개발전담부서", "제2조제2호", "\"연구개발전담부서\"란 기업에서 연구개발을 전담하여 수행하는 부서로서 제7조에 따른 인정을 받은 기업의 연구개발부서를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공공연구기관» : LegalTerm .corporateLabs :=
  ⟨"공공연구기관", "제2조제3호", "\"공공연구기관\"이란 다음 각 목의 기관ㆍ단체를 말한다.\n가. 「고등교육법」 제2조에 따른 학교\n나. 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제2조에 따른 정부출연연구기관\n다. 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제2조에 따른 과학기술분야 정부출연연구기관\n라. 「지방자치단체출연 연구원의 설립 및 운영에 관한 법률」 제2조에 따른 지방자치단체출연 연구원\n마. 「특정연구기관 육성법」 제2조에 따른 특정연구기관\n바. 중앙행정기관 및 지방자치단체의 소속기관 중 직제에 연구개발 기능이 있고, 연구개발을 위한 연구실을 운영하는 기관"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제5항. 인정기준 미달 시 보완명령 의무 및 보완기간 하한. -/
abbrev remedy (fails ordered : Prop) (months : Nat) : Prop :=
  fails → ordered ∧ months ≥ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 통계작성 및 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제5항. 기업부설연구소등의 인정 중 ‘1개월 이상’. -/
abbrev bound7p5 (months : Nat) : Prop :=
  months ≥ 1

/-- 제8조제1항. 기업부설연구소등의 인정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제8조제1항제5호. 기업부설연구소등의 인정취소 중 ‘1년 이내’. -/
abbrev bound8p1i5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제3호. 기업부설연구소등의 준수사항 중 ‘매년’의 주기. -/
abbrev annual9i3 (years : Nat) : Prop :=
  years = 1

/-- 제10조. 기업부설연구소등의 인정 등에 관한 부정행위 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제4항. 우수 기업부설연구소의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조. 유공자 포상 및 기술개발인의 날 지정 중 ‘매년’의 주기. -/
abbrev annual18 (years : Nat) : Prop :=
  years = 1

/-- 제19조제4항. 기업 연구개발 지원센터 중 ‘3개월 이내’. -/
abbrev bound19p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조제4항. 기업 연구개발 지원센터 중 ‘6개월 이내’. -/
abbrev bound19p4n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항. 자료 제공의 요청 및 비밀유지의무 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조. 벌칙 중 ‘3년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제27조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제27조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount27p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.CorporateLabs
