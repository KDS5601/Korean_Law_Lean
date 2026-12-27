import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 신문 등의 진흥에 관한 법률 -/

namespace KoreanLaw.Newspapers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«신문» : LegalTerm .newspapers :=
  ⟨"신문", "제2조제1호", "“신문”이란 정치ㆍ경제ㆍ사회ㆍ문화ㆍ산업ㆍ과학ㆍ종교ㆍ교육ㆍ체육 등 전체 분야 또는 특정 분야에 관한 보도ㆍ논평ㆍ여론 및 정보 등을 전파하기 위하여 같은 명칭으로 월 2회 이상 발행하는 간행물로서 다음 각 목의 것을 말한다.\n가. 일반일간신문: 정치ㆍ경제ㆍ사회ㆍ문화 등에 관한 보도ㆍ논평 및 여론 등을 전파하기 위하여 매일 발행하는 간행물\n나. 특수일간신문: 산업ㆍ과학ㆍ종교ㆍ교육 또는 체육 등 특정 분야(정치는 제외한다)에 국한된 사항의 보도ㆍ논평 및 여론 등을 전파하기 위하여 매일 발행하는 간행물\n다. 일반주간신문: 정치ㆍ경제ㆍ사회ㆍ문화 등에 관한 보도ㆍ논평 및 여론 등을 전파하기 위하여 매주 1회 발행하는 간행물(주 2회 또는 월 2회 이상 발행하는 것을 포함한다)\n라. 특수주간신문: 산업ㆍ과학ㆍ종교ㆍ교육 또는 체육 등 특정 분야(정치는 제외한다)에 국한된 사항의 보도ㆍ논평 및 여론 등을 전파하기 위하여 매주 1회 발행하는 간행물(주 2회 또는 월 2회 이상 발행하는 것을 포함한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«인터넷신문» : LegalTerm .newspapers :=
  ⟨"인터넷신문", "제2조제2호", "“인터넷신문”이란 컴퓨터 등 정보처리능력을 가진 장치와 통신망을 이용하여 정치ㆍ경제ㆍ사회ㆍ문화 등에 관한 보도ㆍ논평 및 여론ㆍ정보 등을 전파하기 위하여 간행하는 전자간행물로서 독자적 기사 생산과 지속적인 발행 등 대통령령으로 정하는 기준을 충족하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«신문사업자» : LegalTerm .newspapers :=
  ⟨"신문사업자", "제2조제3호", "“신문사업자”란 신문을 발행하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«인터넷신문사업자» : LegalTerm .newspapers :=
  ⟨"인터넷신문사업자", "제2조제4호", "“인터넷신문사업자”란 인터넷신문을 전자적으로 발행하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«인터넷뉴스서비스» : LegalTerm .newspapers :=
  ⟨"인터넷뉴스서비스", "제2조제5호", "“인터넷뉴스서비스”란 신문, 인터넷신문, 「뉴스통신진흥에 관한 법률」에 따른 뉴스통신, 「방송법」에 따른 방송 및 「잡지 등 정기간행물의 진흥에 관한 법률」에 따른 잡지 등의 기사를 인터넷을 통하여 계속적으로 제공하거나 매개하는 전자간행물을 말한다. 다만, 제2호의 인터넷신문 및 「인터넷 멀티미디어 방송사업법」 제2조제1호에 따른 인터넷 멀티미디어 방송, 그 밖에 대통령령으로 정하는 것은 제외한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«인터넷뉴스서비스사업자» : LegalTerm .newspapers :=
  ⟨"인터넷뉴스서비스사업자", "제2조제6호", "“인터넷뉴스서비스사업자”란 제5호에 따른 전자간행물을 경영하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«발행인» : LegalTerm .newspapers :=
  ⟨"발행인", "제2조제7호", "“발행인”이란 신문을 발행하거나 인터넷신문을 전자적으로 발행하는 대표자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«편집인» : LegalTerm .newspapers :=
  ⟨"편집인", "제2조제8호", "“편집인”이란 신문의 편집 또는 인터넷신문의 공표에 관하여 책임을 지는 사람을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«기사배열책임자» : LegalTerm .newspapers :=
  ⟨"기사배열책임자", "제2조제9호", "“기사배열책임자”란 인터넷뉴스서비스의 기사배열에 관하여 책임을 지는 사람을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«인쇄인» : LegalTerm .newspapers :=
  ⟨"인쇄인", "제2조제10호", "“인쇄인”이란 신문사업자가 선임한 자 또는 신문사업자와 인쇄계약을 체결한 자로서 그 신문의 인쇄에 관하여 책임을 지는 자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«지사» : LegalTerm .newspapers :=
  ⟨"지사", "제2조제11호", "“지사” 또는 “지국”이란 기사취재 등을 목적으로 신문의 발행소 소재지 외의 지역에 설치된 사무소를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«지국» : LegalTerm .newspapers :=
  ⟨"지국", "제2조제11호", "“지사” 또는 “지국”이란 기사취재 등을 목적으로 신문의 발행소 소재지 외의 지역에 설치된 사무소를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«독자» : LegalTerm .newspapers :=
  ⟨"독자", "제2조제12호", "“독자”란 신문을 유상 또는 무상으로 공급받는 자와 인터넷신문 또는 인터넷뉴스서비스를 유상 또는 무상으로 이용하는 자를 말한다."⟩

/-- 제5조. 설치 선언. -/
def «설치».«편집위원회» : Institution .newspapers :=
  ⟨"편집위원회", "제5조", .optional, "일반일간신문사업자는 편집위원회를 둘 수 있다."⟩

/-- 제6조제2항. 설치 선언. -/
def «설치».«독자권익위원회» : Institution .newspapers :=
  ⟨"독자권익위원회", "제6조제2항", .optional, "신문사업자ㆍ인터넷신문사업자 및 인터넷뉴스서비스사업자는 독자의 권익을 보호하기 위한 자문기구로 독자권익위원회를 둘 수 있다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«등록취소심의위원회» : Institution .newspapers :=
  ⟨"등록취소심의위원회", "제24조제1항", .required, "제22조제2항에 따른 발행정지의 명령ㆍ등록취소심판의 청구 및 제23조에 따른 등록취소처분의 공정하고 객관적인 심의를 위하여 시ㆍ도지사 소속으로 등록취소심의위원회를 둔다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«한국언론진흥재단» : Institution .newspapers :=
  ⟨"한국언론진흥재단", "제29조제1항", .required, "신문 및 인터넷신문의 건전한 발전과 읽기문화 확산 및 신문 산업의 진흥을 위하여 한국언론진흥재단을 둔다."⟩

/-- 제36조제2항. 설치 선언. -/
def «설치».«언론진흥기금관리위원회» : Institution .newspapers :=
  ⟨"언론진흥기금관리위원회", "제36조제2항", .required, "언론진흥기금의 관리ㆍ운용에 관한 종합적인 사항을 심의하게 하기 위하여 한국언론진흥재단에 언론진흥기금관리위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 제9조 등록자의 영업 폐쇄일부터 시·도지사에 대한 폐업신고. -/
abbrev closure (registered closed reportedWithinMonth : Prop) : Prop :=
  registered ∧ closed → reportedWithinMonth

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘신문’의 정의 중 ‘2회 이상’. -/
abbrev bound2i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제9조제3항제1호. 등록 중 ‘3회 이상’. -/
abbrev bound9p3i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제9조제3항제2호. 등록 중 ‘2회 이상’. -/
abbrev bound9p3i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제11조제1항. 폐업 및 직권말소 중 ‘1개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제1항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제13조제2항. 결격사유 등 중 ‘1개월 이내’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제4항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조. 외국자금의 출자 중 ‘15일 이내’. -/
abbrev bound15 (days : Nat) : Prop :=
  days ≤ 15

/-- 제19조제2항. 소유제한 위반 시 조치 등 중 ‘6개월 이내’. -/
abbrev bound19p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제1항. 신문등의 발행정지 및 등록취소의 심판청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 신문등의 발행정지 및 등록취소의 심판청구 중 ‘3개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조제2항. 신문등의 발행정지 및 등록취소의 심판청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 신문등의 발행정지 및 등록취소의 심판청구 중 ‘6개월 이내’. -/
abbrev bound22p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제3항. 신문등의 발행정지 및 등록취소의 심판청구 중 ‘3개월 이내’. -/
abbrev bound22p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조. 직권등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1호. 직권등록취소 중 ‘6개월 이내’. -/
abbrev bound23i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제2호. 직권등록취소 중 ‘1년 이상’. -/
abbrev bound23i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조. 신문등 명칭의 사용제한 중 ‘2년 이내’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제1항. 과징금 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제28조제2항. 외국신문의 지사 등의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 임원 중 ‘9인 이내’. -/
abbrev bound30p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제32조제2항. 운영재원 등 중 ‘매년’의 주기. -/
abbrev annual32p2 (years : Nat) : Prop :=
  years = 1

/-- 제32조제3항. 운영재원 등 중 ‘2개월 이내’. -/
abbrev bound32p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제35조제3항. 언론진흥기금의 용도 등 중 ‘매년’의 주기. -/
abbrev annual35p3 (years : Nat) : Prop :=
  years = 1

/-- 제38조. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation38 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제38조의3. 규제의 재검토 중 ‘2년마다’. -/
abbrev cycle38s3 (years : Nat) : Prop :=
  years = 2

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제39조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제39조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Newspapers
