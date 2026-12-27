import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가유산수리 등에 관한 법률 -/

namespace KoreanLaw.HeritageRepair

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국가유산수리» : LegalTerm .heritageRepair :=
  ⟨"국가유산수리", "제2조제1호", "“국가유산수리”란 다음 각 목의 어느 하나에 해당하는 것의 보수ㆍ복원ㆍ정비 및 손상 방지를 위한 조치를 말한다.\n가. 「문화유산의 보존 및 활용에 관한 법률」 제2조제3항에 따른 지정문화유산, 「자연유산의 보존 및 활용에 관한 법률」 제2조제5호에 따른 천연기념물등\n나. 「문화유산의 보존 및 활용에 관한 법률」 제32조에 따른 임시지정문화유산, 「자연유산의 보존 및 활용에 관한 법률」 제16조에 따른 임시지정천연기념물 또는 임시지정명승\n다. 지정문화유산 및 천연기념물등(임시지정문화유산, 임시지정천연기념물 또는 임시지정명승을 포함한다)과 함께 전통문화를 구현ㆍ형성하고 있는 주위의 시설물 또는 조경으로서 대통령령으로 정하는 것"⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«보존처리» : LegalTerm .heritageRepair :=
  ⟨"보존처리", "제2조제1호의2", "“보존처리”란 국가유산 원형보존을 위하여 보존처리계획을 바탕으로 국가유산 손상 부위에 행하는 물리적ㆍ화학적 조치 등의 국가유산수리를 말한다."⟩

/-- 제2조제1호의3. 정의 선언. -/
def «정의».«보존처리계획» : LegalTerm .heritageRepair :=
  ⟨"보존처리계획", "제2조제1호의3", "“보존처리계획”이란 인문학적ㆍ과학적 조사 및 분석을 통하여 국가유산의 손상 정도ㆍ범위를 파악하고 보존처리 방법 등을 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국가유산수리기술자» : LegalTerm .heritageRepair :=
  ⟨"국가유산수리기술자", "제2조제2호", "“국가유산수리기술자”란 국가유산수리에 관한 기술적인 업무를 담당하고 국가유산수리기능자의 작업을 지도ㆍ감독하는 사람으로서 제10조에 따른 국가유산수리기술자 자격증을 발급받은 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가유산수리기능자» : LegalTerm .heritageRepair :=
  ⟨"국가유산수리기능자", "제2조제3호", "“국가유산수리기능자”란 국가유산수리기술자의 지도ㆍ감독을 받아 국가유산수리에 관한 기능적인 업무를 담당하는 사람으로서 제12조에 따른 국가유산수리기능자 자격증을 발급받은 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국가유산수리업» : LegalTerm .heritageRepair :=
  ⟨"국가유산수리업", "제2조제4호", "“국가유산수리업”이란 이 법에 따른 국가유산수리를 업으로 하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«국가유산수리업자» : LegalTerm .heritageRepair :=
  ⟨"국가유산수리업자", "제2조제5호", "“국가유산수리업자”란 제14조에 따라 국가유산수리업의 등록을 하고 국가유산수리업을 영위하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«실측설계» : LegalTerm .heritageRepair :=
  ⟨"실측설계", "제2조제6호", "“실측설계”란 국가유산수리 또는 기록의 보존을 위하여 제1호 각 목의 것을 실측(實測)하거나 고증(考證) 조사 등을 통하여 실측도서나 설계도서 등을 작성하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«국가유산실측설계업» : LegalTerm .heritageRepair :=
  ⟨"국가유산실측설계업", "제2조제7호", "“국가유산실측설계업”이란 이 법에 따른 실측설계를 업으로 하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«국가유산실측설계업자» : LegalTerm .heritageRepair :=
  ⟨"국가유산실측설계업자", "제2조제8호", "“국가유산실측설계업자”란 제14조에 따라 국가유산실측설계업의 등록을 하고 국가유산실측설계업을 영위하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«감리» : LegalTerm .heritageRepair :=
  ⟨"감리", "제2조제9호", "“감리”란 국가유산수리에 관하여 다음 각 목의 어느 하나에 해당하는 업무를 말한다.\n가. 일반감리: 국가유산수리가 설계도서나 그 밖의 관계 서류 및 관계 법령의 내용대로 시행되는지를 확인하고 국가유산수리에 관하여 지도ㆍ감독하는 업무\n나. 책임감리: 일반감리와 관계 법령에 따라 발주자로서 행사하는 감독권한을 대행하는 업무"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«국가유산감리업» : LegalTerm .heritageRepair :=
  ⟨"국가유산감리업", "제2조제10호", "“국가유산감리업”이란 이 법에 따른 감리를 업으로 하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«국가유산감리업자» : LegalTerm .heritageRepair :=
  ⟨"국가유산감리업자", "제2조제11호", "“국가유산감리업자”란 제14조에 따라 국가유산감리업의 등록을 하고 국가유산감리업을 영위하는 자를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«국가유산감리원» : LegalTerm .heritageRepair :=
  ⟨"국가유산감리원", "제2조제12호", "“국가유산감리원”이란 국가유산수리기술자로서 국가유산감리업자 또는 제41조의2에 따른 전통건축수리기술진흥재단에 소속되어 국가유산수리의 감리를 업무로 하는 자를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«도급» : LegalTerm .heritageRepair :=
  ⟨"도급", "제2조제13호", "“도급”이란 원도급(原都給), 하도급(下都給), 위탁, 그 밖의 어떠한 명칭으로든 상대방에게 국가유산수리, 실측설계 또는 감리를 완성하여 주기로 약정하고, 다른 상대방은 그 일의 결과에 대하여 대가를 지급할 것을 약정하는 계약을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«발주자» : LegalTerm .heritageRepair :=
  ⟨"발주자", "제2조제14호", "“발주자”란 국가유산수리, 실측설계 또는 감리를 국가유산수리업자, 국가유산실측설계업자 또는 국가유산감리업자에게 도급하는 자를 말한다. 다만, 수급인(受給人)으로서 도급받은 국가유산수리를 하도급하는 자는 제외한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«수급인» : LegalTerm .heritageRepair :=
  ⟨"수급인", "제2조제15호", "“수급인”이란 발주자로부터 국가유산수리ㆍ실측설계 또는 감리를 도급받은 국가유산수리업자ㆍ국가유산실측설계업자 또는 국가유산감리업자를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«하도급» : LegalTerm .heritageRepair :=
  ⟨"하도급", "제2조제16호", "“하도급”이란 수급인이 도급받은 국가유산수리의 일부를 도급하기 위하여 제3자와 체결하는 계약을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«하수급인» : LegalTerm .heritageRepair :=
  ⟨"하수급인", "제2조제17호", "“하수급인”이란 수급인으로부터 국가유산수리를 하도급받은 자를 말한다."⟩

/-- 제4조의2제1항. 설치 선언. -/
def «설치».«국가유산수리기술위원회_제4조의2제1항» : Institution .heritageRepair :=
  ⟨"국가유산수리기술위원회", "제4조의2제1항", .required, "국가유산수리등에 관한 다음 각 호의 사항을 심의하기 위하여 국가유산청에 국가유산수리기술위원회(이하 “위원회”라 한다)를 둔다.\n1. 제4조제1항에 따른 기본계획에 관한 사항\n2. 제7조에 따른 국가유산수리등의 기준에 관한 사항\n3. 「문화유산의 보존 및 활용에 관한 법률」 제2조제3항제1호에 따른 국가지정문화유산, 「자연유산의 보존 및 활용에 관한 법률」 제2조제2호에 따른 천연기념물 및 같은 조 제3호에 따른 명승에 대한 국가유산수리등의 계획에 관한 사항\n4. 제33조의2제3항에 따른 설계승인 심사에 관하여 국가유산청장이 심의에 부치는 사항\n5. 그 밖에 국가유산수리등의 품질 향상을 위하여 대통령령으로 정하는 사항"⟩

/-- 제4조의2제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .heritageRepair :=
  ⟨"분과위원회", "제4조의2제4항", .optional, "제1항 각 호의 사항에 대하여 국가유산 종류별로 업무를 나누어 심의하기 위하여 위원회에 분과위원회를 둘 수 있다."⟩

/-- 제4조의3제1항. 설치 선언. -/
def «설치».«국가유산수리기술위원회_제4조의3제1항» : Institution .heritageRepair :=
  ⟨"국가유산수리기술위원회", "제4조의3제1항", .optional, "시ㆍ도지사는 관할 구역의 국가유산수리등에 관한 다음 각 호의 사항을 심의하기 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다)에 국가유산수리기술위원회(이하 “시ㆍ도유산수리기술위원회”라 한다)를 둘 수 있다.\n1. 「문화유산의 보존 및 활용에 관한 법률」 제2조제3항제2호에 따른 시ㆍ도지정문화유산 및 같은 항 제3호에 따른 문화유산자료, 「자연유산의 보존 및 활용에 관한 법률」 제2조제4호에 따른 시ㆍ도자연유산에 대한 국가유산수리등의 계획에 관한 사항\n2. 그 밖에 국가유산수리등의 품질 향상을 위하여 조례로 정하는 사항"⟩

/-- 제41조의2제1항. 설치 선언. -/
def «설치».«전통건축수리기술진흥재단» : Institution .heritageRepair :=
  ⟨"전통건축수리기술진흥재단", "제41조의2제1항", .required, "전통건축 수리기술의 진흥을 위한 다음 각 호의 사업을 종합적ㆍ체계적으로 수행하기 위하여 국가유산청 산하에 전통건축수리기술진흥재단(이하 “재단”이라 한다)을 설립한다.\n1. 전통건축의 부재(部材: 구조물의 뼈대로 사용하기 위하여 가공한 목재ㆍ석재 등)와 재료 등의 수집ㆍ보존 및 조사ㆍ연구ㆍ전시\n2. 전통재료의 수급관리, 보급확대 및 산업화 지원\n3. 전통수리 기법의 조사ㆍ연구 및 전승 활성화\n4. 국가유산수리(국가유산수리의 중요도와 난이도가 높거나 긴급한 조치가 필요한 경우로서 대통령령으로 정하는 경우에 한정한다)\n5. 제38조제2항에 따른 일반감리 또는 책임감리\n6. 북한의 전통건축에 대한 조사ㆍ연구 및 보존 지원\n7. 국가유산청장 또는 지방자치단체의 장이 위탁하는 사업\n8. 그 밖에 재단의 설립 목적에 필요한 사업"⟩

/-- 제42조제1항. 설치 선언. -/
def «설치».«국가유산수리협회» : Institution .heritageRepair :=
  ⟨"국가유산수리협회", "제42조제1항", .optional, "국가유산수리업자등은 품위의 유지, 기술의 향상 등 국가유산수리등과 관련된 사업의 건전한 발전과 공제사업 등을 위하여 국가유산수리협회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가유산수리등의 계획 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 국가유산수리등의 계획 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 국가유산수리기술위원회 중 ‘30명 이내’. -/
abbrev bound4s2p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제4조의2제3항. 국가유산수리기술위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의2제3항제2호. 국가유산수리기술위원회 중 ‘10년 이상’. -/
abbrev bound4s2p3i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제4조의2제3항제3호. 국가유산수리기술위원회 중 ‘10년 이상’. -/
abbrev bound4s2p3i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조의3제3항. 전통재료 수급계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조의5. 전통재료 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제3항. 국가유산수리기술자 중 ‘1회 이상’. -/
abbrev bound8p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제8조제3항. 국가유산수리기술자 중 ‘매년’의 주기. -/
abbrev annual8p3 (years : Nat) : Prop :=
  years = 1

/-- 제9조. 국가유산수리기술자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제3항. 국가유산수리기능자 자격시험 등 중 ‘1회 이상’. -/
abbrev bound11p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제11조제3항. 국가유산수리기능자 자격시험 등 중 ‘매년’의 주기. -/
abbrev annual11p3 (years : Nat) : Prop :=
  years = 1

/-- 제14조제2항. 국가유산수리업자등의 등록 중 ‘30일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제3항. 국가유산수리업자등의 등록 중 ‘10일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제15조. 국가유산수리업자등의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제17조제1항. 국가유산수리업의 양도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 국가유산수리업의 양도 등 중 ‘10일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제5항. 국가유산수리업의 양도 등 중 ‘30일 이상’. -/
abbrev bound17p5 (days : Nat) : Prop :=
  days ≥ 30

/-- 제19조. 국가유산수리업 양도의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제3항. 국가유산수리업의 상속 중 ‘3개월 이내’. -/
abbrev bound20p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조제4항. 등록취소 처분 등을 받은 후의 국가유산수리 중 ‘30일 이내’. -/
abbrev bound22p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조의2제1항. 하도급계약의 적정성 심사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 하도급 대금의 지급 등 중 ‘15일 이내’. -/
abbrev bound28p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제29조제1항. 하도급 대금의 직접 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 검사 및 인도 중 ‘10일 이내’. -/
abbrev bound31p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제33조제1항. 국가유산수리기술자의 배치 중 ‘1명 이상’. -/
abbrev bound33p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제33조의2제1항. 국가유산수리의 설계승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의3제1항. 국가유산수리 현황의 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조의2제2항. 국가유산수리업자등의 손해배상책임을 위한 보험 또는 공제의 가입 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 국가유산수리업자의 하자담보책임 중 ‘10년 이내’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제35조제2항. 국가유산수리업자의 하자담보책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제3항. 국가유산수리업자의 하자담보책임 중 ‘3분의 2 미만’. -/
abbrev ratio35p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part < 2 * base

/-- 제36조제1항. 국가유산수리 보고서의 작성 중 ‘60일 이내’. -/
abbrev bound36p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제36조제3항. 국가유산수리 보고서의 작성 중 ‘30일 이내’. -/
abbrev bound36p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조의5제2항. 보존처리의 수행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제6항. 감리의 시행 등 중 ‘30일 이내’. -/
abbrev bound38p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조제2항. 국가유산감리원에 대한 시정조치 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation40p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조. 감리의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 국가유산수리협회 설립의 인가절차 등 중 ‘10명 이상’. -/
abbrev bound43p1 (people : Nat) : Prop :=
  people ≥ 10

/-- 제43조제1항. 국가유산수리협회 설립의 인가절차 등 중 ‘3분의 1 이상’. -/
abbrev ratio43p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제46조제1항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제47조제1항. 국가유산수리기술자의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item7s2 item8 item8s2 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11

/-- 제47조제1항. 국가유산수리기술자의 자격취소 등 중 ‘3년 이내’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제1항. 국가유산수리업자등의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item2s2 item3 item4 item4s2 item5 item6 item7 item8 item8s2 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제49조제1항. 국가유산수리업자등의 등록취소 등 중 ‘3년 이내’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제1항제5호. 국가유산수리업자등의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound49p1i5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제49조제1항제5호. 국가유산수리업자등의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound49p1i5n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제51조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제52조. 직무상 알게 된 사실의 누설 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조의2제2항. 국가유산수리시스템의 구축 및 운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation54s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제55조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제58조. 벌칙 중 ‘3년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제59조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item1s2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제59조. 벌칙 중 ‘1년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제60조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount60 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제61조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare61 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제62조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item6s2 item6s3 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제62조제1항. 과태료 중 ‘250만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 2500000

end KoreanLaw.HeritageRepair
