import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 연구실 안전환경 조성에 관한 법률 -/

namespace KoreanLaw.LaboratorySafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대학ㆍ연구기관등» : LegalTerm .laboratorySafety :=
  ⟨"대학ㆍ연구기관등", "제2조제1호", "\"대학ㆍ연구기관등\"이란 다음 각 목의 기관을 말한다.\n가. 「고등교육법」 제2조에 따른 대학ㆍ산업대학ㆍ교육대학ㆍ전문대학ㆍ방송대학ㆍ통신대학ㆍ방송통신대학ㆍ사이버대학 및 기술대학, 같은 법 제29조에 따른 대학원, 같은 법 제30조에 따른 대학원대학, 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제33조에 따른 대학원대학, 「국민 평생 직업능력 개발법」 제39조에 따른 기능대학, 「한국과학기술원법」에 따른 한국과학기술원, 「광주과학기술원법」에 따른 광주과학기술원, 「대구경북과학기술원법」에 따른 대구경북과학기술원 및 「울산과학기술원법」에 따른 울산과학기술원\n나. 국ㆍ공립연구기관\n다. 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」의 적용을 받는 연구기관\n라. 「특정연구기관 육성법」의 적용을 받는 특정연구기관\n마. 「기업부설연구소등의 연구개발 지원에 관한 법률」 제7조제1항에 따라 인정받은 기업부설연구소 또는 연구개발전담부서\n바. 「민법」 또는 다른 법률에 따라 설립된 과학기술분야의 법인인 연구기관\n사. 중앙행정기관 및 지방자치단체의 소속 기관 중 직제에 연구활동 기능이 있고, 연구활동을 위한 연구실을 운영하는 기관"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«연구실» : LegalTerm .laboratorySafety :=
  ⟨"연구실", "제2조제2호", "\"연구실\"이란 대학ㆍ연구기관등이 연구활동을 위하여 시설ㆍ장비ㆍ연구재료 등을 갖추어 설치한 실험실ㆍ실습실ㆍ실험준비실을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연구활동» : LegalTerm .laboratorySafety :=
  ⟨"연구활동", "제2조제3호", "\"연구활동\"이란 과학기술분야의 지식을 축적하거나 새로운 적용방법을 찾아내기 위하여 축적된 지식을 활용하는 체계적이고 창조적인 활동(실험ㆍ실습 등을 포함한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«연구주체의 장» : LegalTerm .laboratorySafety :=
  ⟨"연구주체의 장", "제2조제4호", "\"연구주체의 장\"이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 대학ㆍ연구기관등의 대표자\n나. 대학ㆍ연구기관등의 연구실의 소유자\n다. 제1호사목에 해당하는 소속 기관의 장"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«연구실안전환경관리자» : LegalTerm .laboratorySafety :=
  ⟨"연구실안전환경관리자", "제2조제5호", "\"연구실안전환경관리자\"란 각 대학ㆍ연구기관등에서 연구실 안전과 관련한 기술적인 사항에 대하여 연구주체의 장을 보좌하고 연구실책임자 등 연구활동종사자에게 조언ㆍ지도하는 업무를 수행하는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«연구실책임자» : LegalTerm .laboratorySafety :=
  ⟨"연구실책임자", "제2조제6호", "\"연구실책임자\"란 연구실 소속 연구활동종사자를 직접 지도ㆍ관리ㆍ감독하는 연구활동종사자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«연구실안전관리담당자» : LegalTerm .laboratorySafety :=
  ⟨"연구실안전관리담당자", "제2조제7호", "\"연구실안전관리담당자\"란 각 연구실에서 안전관리 및 연구실사고 예방 업무를 수행하는 연구활동종사자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«연구활동종사자» : LegalTerm .laboratorySafety :=
  ⟨"연구활동종사자", "제2조제8호", "\"연구활동종사자\"란 제3호에 따른 연구활동에 종사하는 사람으로서 각 대학ㆍ연구기관등에 소속된 연구원ㆍ대학생ㆍ대학원생 및 연구보조원 등을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«연구실안전관리사» : LegalTerm .laboratorySafety :=
  ⟨"연구실안전관리사", "제2조제9호", "\"연구실안전관리사\"란 제34조제1항에 따라 연구실안전관리사 자격시험에 합격하여 자격증을 발급받은 사람을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«안전점검» : LegalTerm .laboratorySafety :=
  ⟨"안전점검", "제2조제10호", "\"안전점검\"이란 연구실 안전관리에 관한 경험과 기술을 갖춘 자가 육안 또는 점검기구 등을 활용하여 연구실에 내재된 유해인자를 조사하는 행위를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«정밀안전진단» : LegalTerm .laboratorySafety :=
  ⟨"정밀안전진단", "제2조제11호", "\"정밀안전진단\"이란 연구실사고를 예방하기 위하여 잠재적 위험성의 발견과 그 개선대책의 수립을 목적으로 실시하는 조사ㆍ평가를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«연구실사고» : LegalTerm .laboratorySafety :=
  ⟨"연구실사고", "제2조제12호", "\"연구실사고\"란 연구실 또는 연구활동이 수행되는 공간에서 연구활동과 관련하여 연구활동종사자가 부상ㆍ질병ㆍ신체장해ㆍ사망 등 생명 및 신체상의 손해를 입거나 연구실의 시설ㆍ장비 등이 훼손되는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«중대연구실사고» : LegalTerm .laboratorySafety :=
  ⟨"중대연구실사고", "제2조제13호", "\"중대연구실사고\"란 연구실사고 중 손해 또는 훼손의 정도가 심한 사고로서 사망사고 등 과학기술정보통신부령으로 정하는 사고를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«유해인자» : LegalTerm .laboratorySafety :=
  ⟨"유해인자", "제2조제14호", "\"유해인자\"란 화학적ㆍ물리적ㆍ생물학적 위험요인 등 연구실사고를 발생시키거나 연구활동종사자의 건강을 저해할 가능성이 있는 인자를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«연구실안전심의위원회» : Institution .laboratorySafety :=
  ⟨"연구실안전심의위원회", "제7조제1항", .required, "과학기술정보통신부장관은 연구실 안전환경 조성에 관한 다음 각 호의 사항을 심의하기 위하여 연구실안전심의위원회(이하 \"심의위원회\"라 한다)를 설치ㆍ운영한다.\n1. 기본계획 수립ㆍ시행에 관한 사항\n2. 연구실 안전환경 조성에 관한 주요정책의 총괄ㆍ조정에 관한 사항\n3. 연구실사고 예방 및 대응에 관한 사항\n4. 연구실 안전점검 및 정밀안전진단 지침에 관한 사항\n5. 그 밖에 연구실 안전환경 조성에 관하여 위원장이 회의에 부치는 사항"⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«연구실안전관리위원회» : Institution .laboratorySafety :=
  ⟨"연구실안전관리위원회", "제11조제1항", .required, "연구주체의 장은 연구실 안전과 관련된 주요사항을 협의하기 위하여 연구실안전관리위원회를 구성ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 연구실 안전환경 조성 기본계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 연구실 안전환경 조성 기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제2항. 연구실안전심의위원회 중 ‘15명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조제5항. 연구실 안전관리의 정보화 중 ‘1회 이상’. -/
abbrev bound8p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제8조제5항. 연구실 안전관리의 정보화 중 ‘매년’의 주기. -/
abbrev annual8p5 (years : Nat) : Prop :=
  years = 1

/-- 제8조제6항. 연구실 안전관리의 정보화 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항제1호. 연구실안전환경관리자의 지정 중 ‘1명 이상’. -/
abbrev bound10p1i1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조제1항제2호. 연구실안전환경관리자의 지정 중 ‘2명 이상’. -/
abbrev bound10p1i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제10조제1항제3호. 연구실안전환경관리자의 지정 중 ‘3명 이상’. -/
abbrev bound10p1i3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제10조제2항. 연구실안전환경관리자의 지정 중 ‘10명 미만’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people < 10

/-- 제10조제3항. 연구실안전환경관리자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제4항. 연구실안전환경관리자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 연구실안전관리위원회 중 ‘2분의 1 이상’. -/
abbrev ratio11p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제13조제1항. 안전점검 및 정밀안전진단 지침 중 각 호의 결합(모두). -/
abbrev allItems13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제14조제3항. 안전점검의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 정밀안전진단의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 안전점검 및 정밀안전진단 실시 결과의 보고 및 공표 중 ‘7일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제4항. 안전점검 및 정밀안전진단 대행기관의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제17조제4항. 안전점검 및 정밀안전진단 대행기관의 등록 등 중 ‘6개월 이내’. -/
abbrev bound17p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제4항제4호. 안전점검 및 정밀안전진단 대행기관의 등록 등 중 ‘6개월 이내’. -/
abbrev bound17p4i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제2항. 비용의 부담 등 중 ‘매년’의 주기. -/
abbrev annual22p2 (years : Nat) : Prop :=
  years = 1

/-- 제23조. 연구실사고 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 연구실 사용제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제2항. 보험가입 등 중 ‘매년’의 주기. -/
abbrev annual26p2 (years : Nat) : Prop :=
  years = 1

/-- 제28조제3항. 안전관리 우수연구실 인증제 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제3항제2호. 안전관리 우수연구실 인증제 중 ‘1년 이상’. -/
abbrev bound28p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제30조제2항. 권역별연구안전지원센터의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제36조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제1항. 자격의 취소ㆍ정지처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제42조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제2항. 벌칙 중 ‘3년 이상 10년 이하’. -/
abbrev bound43p2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 10

/-- 제44조. 벌칙 중 ‘1년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제45조제2항. 양벌규정 중 ‘1억원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제45조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제46조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount46p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LaboratorySafety
