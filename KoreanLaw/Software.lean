import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소프트웨어 진흥법 -/

namespace KoreanLaw.Software

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소프트웨어» : LegalTerm .software :=
  ⟨"소프트웨어", "제2조제1호", "“소프트웨어”란 컴퓨터, 통신, 자동화 등의 장비와 그 주변장치에 대하여 명령ㆍ제어ㆍ입력ㆍ처리ㆍ저장ㆍ출력ㆍ상호작용이 가능하게 하는 지시ㆍ명령(음성이나 영상정보 등을 포함한다)의 집합과 이를 작성하기 위하여 사용된 기술서(記述書)나 그 밖의 관련 자료를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소프트웨어산업» : LegalTerm .software :=
  ⟨"소프트웨어산업", "제2조제2호", "“소프트웨어산업”이란 소프트웨어의 개발, 제작, 생산, 유통, 운영 및 유지ㆍ관리 등과 그 밖에 소프트웨어와 관련된 서비스를 제공하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소프트웨어사업» : LegalTerm .software :=
  ⟨"소프트웨어사업", "제2조제3호", "“소프트웨어사업”이란 소프트웨어산업과 관련된 경제활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소프트웨어사업자» : LegalTerm .software :=
  ⟨"소프트웨어사업자", "제2조제4호", "“소프트웨어사업자”란 소프트웨어사업을 하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«소프트웨어프로세스» : LegalTerm .software :=
  ⟨"소프트웨어프로세스", "제2조제5호", "“소프트웨어프로세스”란 소프트웨어를 개발하고 유지ㆍ관리하는 방법, 절차 및 활동 등을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«소프트웨어융합» : LegalTerm .software :=
  ⟨"소프트웨어융합", "제2조제6호", "“소프트웨어융합”이란 소프트웨어와 다른 분야 간 기술 또는 서비스의 결합이나 복합을 통하여 새로운 사회적ㆍ시장적 가치를 창출하는 창의적이고 혁신적인 활동 및 현상을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«소프트웨어개발보안» : LegalTerm .software :=
  ⟨"소프트웨어개발보안", "제2조제7호", "“소프트웨어개발보안”이란 소프트웨어를 개발하거나 변경할 때 소프트웨어의 보안 취약점을 최소화하기 위한 일련의 보안 활동을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«소프트웨어안전» : LegalTerm .software :=
  ⟨"소프트웨어안전", "제2조제8호", "“소프트웨어안전”이란 외부로부터의 침해행위가 없는 상태에서 소프트웨어의 내부적인 오작동 및 안전기능(사전 위험분석 등을 통하여 위험발생을 방지하는 기능을 말한다) 미비 등으로 인하여 발생할 수 있는 사고로부터 사람의 생명이나 신체에 대한 위험에 충분한 대비가 되어 있는 상태를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«소프트웨어교육» : LegalTerm .software :=
  ⟨"소프트웨어교육", "제2조제9호", "“소프트웨어교육”이란 소프트웨어의 활용 및 구현을 통하여 창의적 문제해결 능력을 키우고 소프트웨어의 가치를 인식하게 하며, 올바른 소프트웨어 활용 문화를 확산하는 것을 목적으로 하는 모든 형태의 교육을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«소프트웨어기술자» : LegalTerm .software :=
  ⟨"소프트웨어기술자", "제2조제10호", "“소프트웨어기술자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「국가기술자격법」에 따라 정보기술 분야의 국가기술자격을 취득한 사람\n나. 소프트웨어 분야에서 대통령령으로 정하는 학력이나 경력을 가진 사람"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«상용소프트웨어» : LegalTerm .software :=
  ⟨"상용소프트웨어", "제2조제11호", "“상용(商用)소프트웨어”란 상업적 목적으로 개발되어 완성된 형태로 판매ㆍ제공되는 소프트웨어를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«도급» : LegalTerm .software :=
  ⟨"도급", "제2조제12호", "“도급”이란 원도급, 하도급, 위탁 등 명칭에 관계없이 소프트웨어사업을 완성할 것을 약정하고, 상대방이 그 일의 결과에 대하여 대가를 지급할 것을 약정하는 계약을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«하도급» : LegalTerm .software :=
  ⟨"하도급", "제2조제13호", "“하도급”이란 도급받은 소프트웨어사업을 다시 도급하기 위하여 수급인이 다른 소프트웨어사업자와 체결하는 계약을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«수급인» : LegalTerm .software :=
  ⟨"수급인", "제2조제14호", "“수급인”이란 발주자로부터 소프트웨어사업을 도급받은 소프트웨어사업자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«하수급인» : LegalTerm .software :=
  ⟨"하수급인", "제2조제15호", "“하수급인”이란 수급인으로부터 소프트웨어사업을 하도급받은 소프트웨어사업자를 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«한국소프트웨어산업협회» : Institution .software :=
  ⟨"한국소프트웨어산업협회", "제10조제1항", .optional, "소프트웨어사업자는 소프트웨어산업의 건전한 발전과 소프트웨어사업자의 공동이익을 도모하기 위하여 한국소프트웨어산업협회(이하 이 조에서 “협회”라 한다)를 설립할 수 있다."⟩

/-- 제50조제1항. 설치 선언. -/
def «설치».«소프트웨어사업 과업심의위원회» : Institution .software :=
  ⟨"소프트웨어사업 과업심의위원회", "제50조제1항", .required, "국가기관등의 장은 소프트웨어사업의 추진에 관한 다음 각 호의 사항을 심의하기 위하여 소프트웨어사업 과업심의위원회(이하 “과업심의위원회”라 한다)를 두어야 한다.\n1. 과업내용의 확정\n2. 과업내용 변경의 확정 및 이에 따른 계약금액ㆍ계약기간 조정"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조제1항. 소프트웨어프로세스 품질인증의 기본 유효기간과 대통령령에 따른 연장(개월). -/
abbrev validity (extendedByDecree : Prop) (termMonths : Nat) : Prop :=
  termMonths = 36 ∨ (extendedByDecree ∧ 36 < termMonths)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제9조제3항. 지역별 소프트웨어산업 진흥 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제3항제2호. 지역별 소프트웨어산업 진흥 중 ‘3개월 이상’. -/
abbrev bound9p3i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제11조제3항. 소프트웨어진흥시설 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제6항. 소프트웨어진흥시설 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제4항. 소프트웨어진흥단지 지정ㆍ조성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제5항. 소프트웨어 품질인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제5항제2호. 소프트웨어 품질인증 등 중 ‘3개월 이상’. -/
abbrev bound20p5i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제21조제5항. 소프트웨어프로세스 품질인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제5항제2호. 소프트웨어프로세스 품질인증 중 ‘3개월 이상’. -/
abbrev bound21p5i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제22조제3항. 소프트웨어인력 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제3항제2호. 소프트웨어인력 양성 중 ‘3개월 이상’. -/
abbrev bound22p3i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제26조제1항. 연구활동의 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제3항. 공정계약의 원칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제2항. 민간투자형 소프트웨어사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의3제1항. 임대형 민자 소프트웨어사업 정부지급금추계서의 작성 중 ‘매년’의 주기. -/
abbrev annual40s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제41조제1항. 소프트웨어사업의 수요 예보 중 ‘2회 이상’. -/
abbrev bound41p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제41조제2항. 소프트웨어사업의 수요 예보 중 ‘2회 이상’. -/
abbrev bound41p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제48조제2항. 중소 소프트웨어사업자의 사업 참여 지원 중 ‘1년 이상’. -/
abbrev bound48p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제48조제3항. 중소 소프트웨어사업자의 사업 참여 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조제2항. 하도급 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제4항. 상용소프트웨어 품질성능 평가시험 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제4항제2호. 상용소프트웨어 품질성능 평가시험 중 ‘3개월 이상’. -/
abbrev bound55p4i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제56조제2항. 소프트웨어사업 품질관리 등 중 ‘매년’의 주기. -/
abbrev annual56p2 (years : Nat) : Prop :=
  years = 1

/-- 제57조제3항. 소프트웨어사업 관리ㆍ감독 및 개선권고 중 ‘1개월 이내’. -/
abbrev bound57p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제58조제3항. 소프트웨어사업자 실적 등 관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation58p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제60조제1항. 소프트웨어사업의 하자담보책임 중 ‘1년 이내’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제60조제2항. 소프트웨어사업의 하자담보책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제4항. 소프트웨어공제조합의 설립 중 ‘3개월 이내’. -/
abbrev bound61p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제68조제1항. 공제조합의 지분취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제74조제2항. 출연금 환수 중 ‘30일 이내’. -/
abbrev bound74p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제75조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제77조. 벌칙 중 ‘3년 이하’. -/
abbrev bound77 (years : Nat) : Prop :=
  years ≤ 3

/-- 제77조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount77 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제78조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare78 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제79조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount79p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Software
