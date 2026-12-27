import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가인권위원회법 -/

namespace KoreanLaw.NationalHumanRights

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인권» : LegalTerm .nationalHumanRights :=
  ⟨"인권", "제2조제1호", "“인권”이란 「대한민국헌법」 및 법률에서 보장하거나 대한민국이 가입ㆍ비준한 국제인권조약 및 국제관습법에서 인정하는 인간으로서의 존엄과 가치 및 자유와 권리를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«구금ㆍ보호시설» : LegalTerm .nationalHumanRights :=
  ⟨"구금ㆍ보호시설", "제2조제2호", "“구금ㆍ보호시설”이란 다음 각 목에 해당하는 시설을 말한다.\n가. 교도소ㆍ소년교도소ㆍ구치소 및 그 지소, 보호감호소, 치료감호시설, 소년원 및 소년분류심사원\n나. 경찰서 유치장 및 사법경찰관리가 직무 수행을 위하여 사람을 조사하고 유치(留置)하거나 수용하는 데에 사용하는 시설\n다. 군 교도소(지소ㆍ미결수용실을 포함한다)\n라. 외국인 보호소\n마. 다수인 보호시설(많은 사람을 보호하고 수용하는 시설로서 대통령령으로 정하는 시설을 말한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«평등권 침해의 차별행위» : LegalTerm .nationalHumanRights :=
  ⟨"평등권 침해의 차별행위", "제2조제3호", "“평등권 침해의 차별행위”란 합리적인 이유 없이 성별, 종교, 장애, 나이, 사회적 신분, 출신 지역(출생지, 등록기준지, 성년이 되기 전의 주된 거주지 등을 말한다), 출신 국가, 출신 민족, 용모 등 신체 조건, 기혼ㆍ미혼ㆍ별거ㆍ이혼ㆍ사별ㆍ재혼ㆍ사실혼 등 혼인 여부, 임신 또는 출산, 가족 형태 또는 가족 상황, 인종, 피부색, 사상 또는 정치적 의견, 형의 효력이 실효된 전과(前科), 성적(性的) 지향, 학력, 병력(病歷) 등을 이유로 한 다음 각 목의 어느 하나에 해당하는 행위를 말한다. 다만, 현존하는 차별을 없애기 위하여 특정한 사람(특정한 사람들의 집단을 포함한다. 이하 이 조에서 같다)을 잠정적으로 우대하는 행위와 이를 내용으로 하는 법령의 제정ㆍ개정 및 정책의 수립ㆍ집행은 평등권 침해의 차별행위(이하 “차별행위”라 한다)로 보지 아니한다.\n가. 고용(모집, 채용, 교육, 배치, 승진, 임금 및 임금 외의 금품 지급, 자금의 융자, 정년, 퇴직, 해고 등을 포함한다)과 관련하여 특정한 사람을 우대ㆍ배제ㆍ구별하거나 불리하게 대우하는 행위\n나. 재화ㆍ용역ㆍ교통수단ㆍ상업시설ㆍ토지ㆍ주거시설의 공급이나 이용과 관련하여 특정한 사람을 우대ㆍ배제ㆍ구별하거나 불리하게 대우하는 행위\n다. 교육시설이나 직업훈련기관에서의 교육ㆍ훈련이나 그 이용과 관련하여 특정한 사람을 우대ㆍ배제ㆍ구별하거나 불리하게 대우하는 행위\n라. 성희롱[업무, 고용, 그 밖의 관계에서 공공기관(국가기관, 지방자치단체, 「초ㆍ중등교육법」 제2조, 「고등교육법」 제2조와 그 밖의 다른 법률에 따라 설치된 각급 학교, 「공직자윤리법」 제3조의2제1항에 따른 공직유관단체를 말한다)의 종사자, 사용자 또는 근로자가 그 직위를 이용하여 또는 업무 등과 관련하여 성적 언동 등으로 성적 굴욕감 또는 혐오감을 느끼게 하거나 성적 언동 또는 그 밖의 요구 등에 따르지 아니한다는 이유로 고용상의 불이익을 주는 것을 말한다] 행위"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«장애» : LegalTerm .nationalHumanRights :=
  ⟨"장애", "제2조제4호", "“장애”란 신체적ㆍ정신적ㆍ사회적 요인으로 장기간에 걸쳐 일상생활 또는 사회생활에 상당한 제약을 받는 상태를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«시민사회단체» : LegalTerm .nationalHumanRights :=
  ⟨"시민사회단체", "제2조제5호", "“시민사회단체”란 「비영리민간단체 지원법」 제4조에 따라 중앙행정기관의 장, 시ㆍ도지사나 특례시의 장에게 등록을 한 비영리민간단체, 「민법」 제32조에 따라 주무관청의 허가를 받은 비영리법인, 「공익법인의 설립ㆍ운영에 관한 법률」 제4조에 따라 주무관청의 설립허가를 받은 공익법인, 그 밖에 특별법에 따라 설립된 법인을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«군인등» : LegalTerm .nationalHumanRights :=
  ⟨"군인등", "제2조제6호", "“군인등”이란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「군인의 지위 및 복무에 관한 기본법」 제2조제1호에 따른 현역에 복무하는 장교ㆍ준사관ㆍ부사관 및 병(兵)\n나. 「군인의 지위 및 복무에 관한 기본법」 제3조에 따른 사관생도ㆍ사관후보생ㆍ준사관후보생ㆍ부사관후보생, 소집되어 군에 복무하는 예비역ㆍ보충역, 군무원"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«군인권침해» : LegalTerm .nationalHumanRights :=
  ⟨"군인권침해", "제2조제7호", "“군인권침해”란 제30조제1항에 따른 인권침해나 차별행위에 해당하는 경우로서 군인등의 복무 중 업무 수행 과정 또는 병영생활(「군인의 지위 및 복무에 관한 기본법」 제2조제5호에 따른 병영생활을 말한다)에서 발생하는 인권침해나 차별행위를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«군인권보호관» : LegalTerm .nationalHumanRights :=
  ⟨"군인권보호관", "제2조제8호", "“군인권보호관”이란 「군인의 지위 및 복무에 관한 기본법」 제42조에 따른 군인권보호관을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«국가인권위원회» : Institution .nationalHumanRights :=
  ⟨"국가인권위원회", "제3조제1항", .required, "이 법에서 정하는 인권의 보호와 향상을 위한 업무를 수행하기 위하여 국가인권위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .nationalHumanRights :=
  ⟨"소위원회", "제12조제1항", .optional, "위원회는 그 업무 중 일부를 수행하게 하기 위하여 상임위원회와 침해구제위원회, 차별시정위원회 등의 소위원회(이하 “소위원회”라 한다)를 둘 수 있다."⟩

/-- 제12조제3항. 설치 선언. -/
def «설치».«전문위원회» : Institution .nationalHumanRights :=
  ⟨"전문위원회", "제12조제3항", .optional, "상임위원회와 소위원회에는 심의 사항을 연구ㆍ검토하기 위하여 성ㆍ장애 등 분야별 전문위원회를 둘 수 있다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«징계위원회» : Institution .nationalHumanRights :=
  ⟨"징계위원회", "제17조제1항", .required, "위원회에 위원회 직원의 징계처분을 의결할 징계위원회를 둔다."⟩

/-- 제26조의2제1항. 설치 선언. -/
def «설치».«국가인권교육원» : Institution .nationalHumanRights :=
  ⟨"국가인권교육원", "제26조의2제1항", .required, "인권교육에 관한 업무를 체계적이고 통합적으로 지원하기 위하여 위원회에 국가인권교육원을 둔다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«인권도서관» : Institution .nationalHumanRights :=
  ⟨"인권도서관", "제27조제1항", .optional, "위원회는 인권도서관을 둘 수 있다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«조정위원회» : Institution .nationalHumanRights :=
  ⟨"조정위원회", "제41조제1항", .optional, "조정의 신속하고 공정한 처리를 위하여 위원회에 성ㆍ장애 등의 분야별로 조정위원회를 둘 수 있다."⟩

/-- 제50조의3제1항. 설치 선언. -/
def «설치».«군인권보호위원회» : Institution .nationalHumanRights :=
  ⟨"군인권보호위원회", "제50조의3제1항", .required, "위원회는 군인권침해 예방 및 군인등의 인권 보호 관련 업무를 수행하게 하기 위하여 군인권보호위원회(이하 “군인권보호위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 국가인권위원회 정원에 위원장과 상임위원이 포함된다. -/
abbrev composition (chair standing total : Nat) : Prop :=
  chair = 1 ∧ standing = 3 ∧ total = 11

/-- 제5조제2항. 임명권자와 선출·지명 주체별 인원. 국회와 대통령의 인원에 각각 상임위원을 포함한다. -/
abbrev appointments (assembly president chiefJustice assemblyStanding presidentStanding : Nat)
    (appointedByPresident : Prop) : Prop :=
  appointedByPresident ∧ assembly = 4 ∧ president = 4 ∧ chiefJustice = 3 ∧
    assemblyStanding = 2 ∧ presidentStanding = 1

/-- 제45조제3항. 고발 수령 후 3개월 내 수사 완료·통지와 수사 미완료 시 사유 명시. -/
abbrev investigation (finishedInTime notifiedInTime reasonsGiven : Prop) : Prop :=
  (finishedInTime → notifiedInTime) ∧ (¬finishedInTime → reasonsGiven)

/-- 제7조제1항. 국가인권위원장과 위원의 한 임기와 연임 제한. -/
abbrev memberTerm (years renewals : Nat) : Prop :=
  years = 3 ∧ renewals ≤ 1

/-- 제7조제3항. 결원 후임 위원의 임기는 그 임명일부터 새로 시작한다. 3년 임기를 전임자의 잔여기간으로 줄이지 않는다. -/
abbrev successor (years renewals : Nat) : Prop :=
  memberTerm years renewals

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제3항제1호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound5p3i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조제3항제2호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound5p3i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조제3항제3호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound5p3i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제2항. 위원장 및 위원의 임기 중 ‘30일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조. 위원의 신분 보장 중 ‘3분의 2 이상’. -/
abbrev ratio8 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항. 상임위원회 및 소위원회 중 ‘3명 이상 5명 이하’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≥ 3 ∧ people ≤ 5

/-- 제13조제2항. 회의 의사 및 의결정족수 중 ‘3명 이상’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제13조제2항. 회의 의사 및 의결정족수 중 ‘3명 이상’. -/
abbrev bound13p2n2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제25조제3항. 정책과 관행의 개선 또는 시정 권고 중 ‘90일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제30조제1항. 위원회의 조사대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 진정의 각하 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제32조제1항제4호. 진정의 각하 등 중 ‘1년 이상’. -/
abbrev bound32p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제36조제3항. 조사의 방법 중 ‘14일 이내’. -/
abbrev bound36p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제36조제7항. 조사의 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 위원의 제척 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항. 진정의 기각 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항. 조정위원회의 설치와 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항제1호. 조정위원회의 설치와 구성 중 ‘10년 이상’. -/
abbrev bound41p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제41조제2항제2호. 조정위원회의 설치와 구성 중 ‘10년 이상’. -/
abbrev bound41p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제41조제2항제3호. 조정위원회의 설치와 구성 중 ‘10년 이상’. -/
abbrev bound41p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제42조제4항. 조정위원회의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제6항. 조정위원회의 조정 중 ‘14일 이내’. -/
abbrev bound42p6 (days : Nat) : Prop :=
  days ≤ 14

/-- 제45조제3항. 고발 및 징계권고 중 ‘3개월 이내’. -/
abbrev bound45p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제45조제3항. 고발 및 징계권고 중 ‘3개월 이내’. -/
abbrev bound45p3n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제48조제1항. 긴급구제 조치의 권고 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제49조의4제4항. 전자적 송달 등 중 ‘14일 이내’. -/
abbrev bound49s4p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제50조의7제1항. 진정의 각하에 대한 특례 중 ‘1년 이상’. -/
abbrev bound50s7p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제50조의7제1항. 진정의 각하에 대한 특례 중 ‘1년 이상’. -/
abbrev bound50s7p1n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제50조의9제3항. 피해자 보호조치 중 ‘3일 이내’. -/
abbrev bound50s9p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제56조제1항. 인권옹호 업무방해 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제1항. 인권옹호 업무방해 중 ‘5년 이하’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제56조제1항. 인권옹호 업무방해 중 ‘3천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제57조. 진정서 작성 등의 방해 중 ‘3년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조. 진정서 작성 등의 방해 중 ‘3천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제58조. 자격 사칭 중 ‘2년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 2

/-- 제58조. 자격 사칭 중 ‘700만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 7000000

/-- 제59조. 비밀누설 중 ‘2년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 2

/-- 제59조. 비밀누설 중 ‘5년 이하’. -/
abbrev bound59n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제59조. 비밀누설 중 ‘2천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제60조. 긴급구제 조치 방해 중 ‘1년 이하’. -/
abbrev bound60 (years : Nat) : Prop :=
  years ≤ 1

/-- 제60조. 긴급구제 조치 방해 중 ‘500만원 이하’(원 단위). -/
abbrev amount60 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제61조. 비밀침해 중 ‘1년 이하’. -/
abbrev bound61 (years : Nat) : Prop :=
  years ≤ 1

/-- 제61조. 비밀침해 중 ‘3천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount63p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.NationalHumanRights
