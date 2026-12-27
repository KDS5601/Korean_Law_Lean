import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 채무자 회생 및 파산에 관한 법률 -/

namespace KoreanLaw.Insolvency

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제15조. 설치 선언. -/
def «설치».«관리위원회» : Institution .insolvency :=
  ⟨"관리위원회", "제15조", .required, "이 법의 규정에 의한 절차를 적정ㆍ신속하게 진행하기 위하여 대법원규칙이 정하는 회생법원에 관리위원회를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«채권자협의회» : Institution .insolvency :=
  ⟨"채권자협의회", "제20조제1항", .qualified, "관리위원회(관리위원회가 설치되지 아니한 때에는 법원을 말한다. 이하 이 조에서 같다)는 회생절차개시신청ㆍ간이회생절차개시신청 또는 파산신청이 있은 후 채무자의 주요채권자를 구성원으로 하는 채권자협의회를 구성하여야 한다. 다만, 채무자가 개인 또는 「중소기업기본법」 제2조제1항의 규정에 의한 중소기업자(이하 “중소기업자”라 한다)인 때에는 채권자협의회를 구성하지 아니할 수 있다."⟩

/-- 제293조의2제1호. 정의 선언. -/
def «정의».«영업소득자_제293조의2제1호» : LegalTerm .insolvency :=
  ⟨"영업소득자", "제293조의2제1호", "“영업소득자”란 부동산임대소득ㆍ사업소득ㆍ농업소득ㆍ임업소득, 그 밖에 이와 유사한 수입을 장래에 계속적으로 또는 반복하여 얻을 가능성이 있는 채무자를 말한다."⟩

/-- 제293조의2제2호. 정의 선언. -/
def «정의».«소액영업소득자» : LegalTerm .insolvency :=
  ⟨"소액영업소득자", "제293조의2제2호", "“소액영업소득자”란 회생절차개시의 신청 당시 회생채권 및 회생담보권의 총액이 50억원 이하의 범위에서 대통령령으로 정하는 금액 이하인 채무를 부담하는 영업소득자를 말한다."⟩

/-- 제293조의2제3호. 정의 선언. -/
def «정의».«간이회생절차» : LegalTerm .insolvency :=
  ⟨"간이회생절차", "제293조의2제3호", "“간이회생절차”란 이 장의 규정에 따라 소액영업소득자에게 적용되는 회생절차를 말한다."⟩

/-- 제579조제1호. 정의 선언. -/
def «정의».«개인채무자» : LegalTerm .insolvency :=
  ⟨"개인채무자", "제579조제1호", "“개인채무자”라 함은 파산의 원인인 사실이 있거나 그러한 사실이 생길 염려가 있는 자로서 개인회생절차개시의 신청 당시 다음 각목의 금액 이하의 채무를 부담하는 급여소득자 또는 영업소득자를 말한다.\n가. 유치권ㆍ질권ㆍ저당권ㆍ양도담보권ㆍ가등기담보권ㆍ「동산ㆍ채권 등의 담보에 관한 법률」에 따른 담보권ㆍ전세권 또는 우선특권으로 담보된 개인회생채권은 15억원\n나. 가목 외의 개인회생채권은 10억원"⟩

/-- 제579조제2호. 정의 선언. -/
def «정의».«급여소득자» : LegalTerm .insolvency :=
  ⟨"급여소득자", "제579조제2호", "“급여소득자”라 함은 급여ㆍ연금 그 밖에 이와 유사한 정기적이고 확실한 수입을 얻을 가능성이 있는 개인을 말한다."⟩

/-- 제579조제3호. 정의 선언. -/
def «정의».«영업소득자_제579조제3호» : LegalTerm .insolvency :=
  ⟨"영업소득자", "제579조제3호", "“영업소득자”라 함은 부동산임대소득ㆍ사업소득ㆍ농업소득ㆍ임업소득 그 밖에 이와 유사한 수입을 장래에 계속적으로 또는 반복하여 얻을 가능성이 있는 개인을 말한다."⟩

/-- 제579조제4호. 정의 선언. -/
def «정의».«가용소득» : LegalTerm .insolvency :=
  ⟨"가용소득", "제579조제4호", "“가용소득”이라 함은 다음 가목의 금액에서 나목 내지 라목의 금액을 공제한 나머지 금액을 말한다.\n가. 채무자가 수령하는 근로소득ㆍ연금소득ㆍ부동산임대소득ㆍ사업소득ㆍ농업소득ㆍ임업소득, 그 밖에 합리적으로 예상되는 모든 종류의 소득의 합계 금액\n나. 소득세ㆍ주민세 개인분ㆍ개인지방소득세ㆍ건강보험료, 그 밖에 이에 준하는 것으로서 대통령령이 정하는 금액\n다. 채무자 및 그 피부양자의 인간다운 생활을 유지하기 위하여 필요한 생계비로서, 「국민기초생활 보장법」 제6조의 규정에 따라 공표된 최저생계비, 채무자 및 그 피부양자의 연령, 피부양자의 수, 거주지역, 물가상황, 그 밖에 필요한 사항을 종합적으로 고려하여 법원이 정하는 금액\n라. 채무자가 영업에 종사하는 경우에 그 영업의 경영, 보존 및 계속을 위하여 필요한 비용"⟩

/-- 제628조제1호. 정의 선언. -/
def «정의».«외국도산절차» : LegalTerm .insolvency :=
  ⟨"외국도산절차", "제628조제1호", "“외국도산절차”라 함은 외국법원(이에 준하는 당국을 포함한다. 이하 같다)에 신청된 회생절차ㆍ파산절차 또는 개인회생절차 및 이와 유사한 절차를 말하며, 임시절차를 포함한다."⟩

/-- 제628조제2호. 정의 선언. -/
def «정의».«국내도산절차» : LegalTerm .insolvency :=
  ⟨"국내도산절차", "제628조제2호", "“국내도산절차”라 함은 대한민국 법원에 신청된 회생절차ㆍ파산절차 또는 개인회생절차를 말한다."⟩

/-- 제628조제3호. 정의 선언. -/
def «정의».«외국도산절차의 승인» : LegalTerm .insolvency :=
  ⟨"외국도산절차의 승인", "제628조제3호", "“외국도산절차의 승인”이라 함은 외국도산절차에 대하여 대한민국 내에 이 편의 지원처분을 할 수 있는 기초로서 승인하는 것을 말한다．"⟩

/-- 제628조제4호. 정의 선언. -/
def «정의».«지원절차» : LegalTerm .insolvency :=
  ⟨"지원절차", "제628조제4호", "“지원절차”라 함은 이 편에서 정하는 바에 의하여 외국도산절차의 승인신청에 관한 재판과 채무자의 대한민국 내에 있어서의 업무 및 재산에 관하여 당해 외국도산절차를 지원하기 위한 처분을 하는 절차를 말한다．"⟩

/-- 제628조제5호. 정의 선언. -/
def «정의».«외국도산절차의 대표자» : LegalTerm .insolvency :=
  ⟨"외국도산절차의 대표자", "제628조제5호", "“외국도산절차의 대표자”라 함은 외국법원에 의하여 외국도산절차의 관리자 또는 대표자로 인정된 자를 말한다."⟩

/-- 제628조제6호. 정의 선언. -/
def «정의».«국제도산관리인» : LegalTerm .insolvency :=
  ⟨"국제도산관리인", "제628조제6호", "“국제도산관리인”이라 함은 외국도산절차의 지원을 위하여 법원이 채무자의 재산에 대한 환가 및 배당 또는 채무자의 업무 및 재산에 대한 관리 및 처분권한의 전부 또는 일부를 부여한 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제5항. 관리위원회의 구성 등의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제4항. 재판관할 중 ‘300인 이상’. -/
abbrev bound3p4 (people : Nat) : Prop :=
  people ≥ 300

/-- 제13조제2항. 즉시항고 중 ‘14일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제16조제1항. 관리위원회의 구성 등 중 ‘3인 이상 15인 이내’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≥ 3 ∧ people ≤ 15

/-- 제16조제3항제2호. 관리위원회의 구성 등 중 ‘15년 이상’. -/
abbrev bound16p3i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제16조제3항제4호. 관리위원회의 구성 등 중 ‘7년 이상’. -/
abbrev bound16p3i4 (years : Nat) : Prop :=
  years ≥ 7

/-- 제16조제5항. 관리위원회의 구성 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes16p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제19조제3항. 관리위원의 행위에 대한 이의신청 중 ‘3일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제19조의2제1항. 보고서의 발간 및 국회 상임위원회 보고 중 ‘매년’의 주기. -/
abbrev annual19s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제2항. 채권자협의회의 구성 중 ‘10인 이내’. -/
abbrev bound20p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제24조제3항. 등기된 권리에 관한 등기 등의 촉탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제2항. 가압류ㆍ가처분 그 밖의 보전처분 중 ‘7일 이내’. -/
abbrev bound43p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제50조제1항제1호. 회생절차개시결정과 동시에 정하여야 할 사항 중 ‘2주 이상’. -/
abbrev bound50p1i1 (weeks : Nat) : Prop :=
  weeks ≥ 2

/-- 제50조제1항제2호. 회생절차개시결정과 동시에 정하여야 할 사항 중 ‘1주 이상’. -/
abbrev bound50p1i2 (weeks : Nat) : Prop :=
  weeks ≥ 1

/-- 제50조제1항제3호. 회생절차개시결정과 동시에 정하여야 할 사항 중 ‘1주 이상’. -/
abbrev bound50p1i3 (weeks : Nat) : Prop :=
  weeks ≥ 1

/-- 제50조제1항제4호. 회생절차개시결정과 동시에 정하여야 할 사항 중 ‘4개월 이하’. -/
abbrev bound50p1i4 (months : Nat) : Prop :=
  months ≤ 4

/-- 제50조제1항제4호. 회생절차개시결정과 동시에 정하여야 할 사항 중 ‘2개월 이하’. -/
abbrev bound50p1i4n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제50조제3항. 회생절차개시결정과 동시에 정하여야 할 사항 중 ‘2개월 이내’. -/
abbrev bound50p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제58조제3항. 다른 절차의 중지 등 중 ‘1년 이내’. -/
abbrev bound58p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제98조제2항. 관리인 보고를 위한 관계인집회 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제100조제1항제3호. 부인할 수 있는 행위 중 ‘60일 이내’. -/
abbrev bound100p1i3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제119조제2항. 쌍방미이행 쌍무계약에 관한 선택 중 ‘30일 이내’. -/
abbrev bound119p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제140조제2항. 벌금ㆍ조세 등의 감면 중 ‘3년 이하’. -/
abbrev bound140p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제179조제1항제8호의2. 공익채권이 되는 청구권 중 ‘20일 이내’. -/
abbrev bound179p1i8s2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제205조제4항. 주식회사 또는 유한회사의 자본감소 중 ‘3주 이상’. -/
abbrev bound205p4 (weeks : Nat) : Prop :=
  weeks ≥ 3

/-- 제205조제4항. 주식회사 또는 유한회사의 자본감소 중 ‘3분의 2이상’. -/
abbrev ratio205p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제221조. 회생채권자 등의 회생계획안 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem221 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제223조제1항. 회생계획안의 사전제출 중 ‘2분의 1이상’. -/
abbrev ratio223p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제231조의2제1항. 회생계획안의 배제에 대한 특칙 중 각 호의 결합(모두). -/
abbrev allItems231s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제231조의2제2항. 회생계획안의 배제에 대한 특칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem231s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제237조제1호. 가결의 요건 중 ‘3분의 2이상’. -/
abbrev ratio237i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제237조제3호. 가결의 요건 중 ‘2분의 1이상’. -/
abbrev ratio237i3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제238조제1호. 속행기일의 지정 중 ‘3분의 1이상’. -/
abbrev ratio238i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제238조제2호. 속행기일의 지정 중 ‘2분의 1이상’. -/
abbrev ratio238i2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제238조제3호. 속행기일의 지정 중 ‘3분의 1이상’. -/
abbrev ratio238i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제239조제3항. 가결의 시기 중 ‘1년 이내’. -/
abbrev bound239p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제244조제3항. 동의하지 아니하는 조가 있는 경우의 인가 중 ‘1인 이상’. -/
abbrev bound244p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제257조제3항. 회생계획의 수행 중 ‘매년’의 주기. -/
abbrev annual257p3 (years : Nat) : Prop :=
  years = 1

/-- 제293조의2제2호. ‘소액영업소득자’의 정의 중 ‘50억원 이하’(원 단위). -/
abbrev amount293s2i2 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제293조의4제1항. 간이회생절차개시의 신청 중 ‘5년 이내’. -/
abbrev bound293s4p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제293조의5제3항. 간이회생절차개시의 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem293s5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제293조의8제1호. 회생계획안의 가결 요건에 관한 특례 중 ‘3분의 2 이상’. -/
abbrev ratio293s8i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제312조제1항제1호. 파산선고와 동시에 정하여야 하는 사항 중 ‘2주 이상’. -/
abbrev bound312p1i1 (weeks : Nat) : Prop :=
  weeks ≥ 2

/-- 제312조제1항제3호. 파산선고와 동시에 정하여야 하는 사항 중 ‘1주 이상’. -/
abbrev bound312p1i3 (weeks : Nat) : Prop :=
  weeks ≥ 1

/-- 제327조제1항제1호. 책임제한절차폐지의 경우의 조치 중 ‘1주 이상’. -/
abbrev bound327p1i1 (weeks : Nat) : Prop :=
  weeks ≥ 1

/-- 제327조제1항제2호. 책임제한절차폐지의 경우의 조치 중 ‘1주 이상’. -/
abbrev bound327p1i2 (weeks : Nat) : Prop :=
  weeks ≥ 1

/-- 제367조. 소집 중 ‘5분의 1이상’. -/
abbrev ratio367 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제378조제1항. 직무집행의 방법 중 ‘3인 이상’. -/
abbrev bound378p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제383조제3항. 파산재단에 속하지 아니하는 재산 중 ‘14일 이내’. -/
abbrev bound383p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제383조제4항. 파산재단에 속하지 아니하는 재산 중 ‘14일 이내’. -/
abbrev bound383p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제391조제3호. 부인할 수 있는 행위 중 ‘60일 이내’. -/
abbrev bound391i3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제492조. 법원의 허가를 받아야 하는 행위 중 ‘1천만원 미만’(원 단위). -/
abbrev amount492 (won : Nat) : Prop :=
  won < 10000000

/-- 제512조제1항. 이의있는 채권자 및 별제권자의 배당제외 중 ‘14일 이내’. -/
abbrev bound512p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제514조제1항. 배당표에 대한 이의 중 ‘7일 이내’. -/
abbrev bound514p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제521조. 최후배당의 배당제외기간 중 ‘14일 이상 30일 이내’. -/
abbrev bound521 (days : Nat) : Prop :=
  days ≥ 14 ∧ days ≤ 30

/-- 제536조제1항. 원상회복의 신청 중 ‘7일 이내’. -/
abbrev bound536p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제543조제1항. 채권자의 이의신청 중 ‘14일 이내’. -/
abbrev bound543p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제549조제1항. 간이파산의 요건 중 ‘5억원 미만’(원 단위). -/
abbrev amount549p1 (won : Nat) : Prop :=
  won < 500000000

/-- 제550조제1항. 파산절차 중의 간이파산결정 중 ‘5억원 미만’(원 단위). -/
abbrev amount550p1 (won : Nat) : Prop :=
  won < 500000000

/-- 제551조. 간이파산의 취소 중 ‘5억원 이상’(원 단위). -/
abbrev amount551 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제556조제2항. 면책신청 중 ‘30일 이내’. -/
abbrev bound556p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제564조제1항제2호. 면책허가 중 ‘1년 이내’. -/
abbrev bound564p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제569조제1항. 면책의 취소 중 ‘1년 이내’. -/
abbrev bound569p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제589조제2항제6호. 개인회생절차개시신청서 중 ‘10년 이내’. -/
abbrev bound589p2i6 (years : Nat) : Prop :=
  years ≤ 10

/-- 제595조제5호. 개인회생절차개시신청의 기각사유 중 ‘5년 이내’. -/
abbrev bound595i5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제596조제2항제1호. 개인회생절차의 개시결정 중 ‘2주 이상’. -/
abbrev bound596p2i1 (weeks : Nat) : Prop :=
  weeks ≥ 2

/-- 제596조제2항제2호. 개인회생절차의 개시결정 중 ‘2주 이상’. -/
abbrev bound596p2i2 (weeks : Nat) : Prop :=
  weeks ≥ 2

/-- 제601조제3항. 선임 및 해임 중 ‘1인 이상’. -/
abbrev bound601p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제610조제1항. 변제계획안의 제출 및 수정 중 ‘14일 이내’. -/
abbrev bound610p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제626조제2항. 면책의 취소 중 ‘1년 이내’. -/
abbrev bound626p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제643조제1항. 사기회생죄 중 ‘10년 이하’. -/
abbrev bound643p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제643조제1항. 사기회생죄 중 ‘1억원 이하’(원 단위). -/
abbrev amount643p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제643조제2항. 사기회생죄 중 ‘5년 이하’. -/
abbrev bound643p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제643조제2항. 사기회생죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount643p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제643조제3항. 사기회생죄 중 ‘5년 이하’. -/
abbrev bound643p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제643조제3항. 사기회생죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount643p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제644조. 제3자의 사기회생죄 중 ‘5년 이하’. -/
abbrev bound644 (years : Nat) : Prop :=
  years ≤ 5

/-- 제644조. 제3자의 사기회생죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount644 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제644조의2. 사기회생죄에 대한 특칙 중 ‘5년 이하’. -/
abbrev bound644s2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제644조의2. 사기회생죄에 대한 특칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount644s2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제645조제1항. 회생수뢰죄 중 ‘5년 이하’. -/
abbrev bound645p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제645조제1항. 회생수뢰죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount645p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제645조제2항. 회생수뢰죄 중 ‘5년 이하’. -/
abbrev bound645p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제645조제2항. 회생수뢰죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount645p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제646조. 회생증뢰죄 중 ‘5년 이하’. -/
abbrev bound646 (years : Nat) : Prop :=
  years ≤ 5

/-- 제646조. 회생증뢰죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount646 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제647조. 경영참여금지위반죄 중 ‘3년 이하’. -/
abbrev bound647 (years : Nat) : Prop :=
  years ≤ 3

/-- 제647조. 경영참여금지위반죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount647 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제648조제1항. 무허가행위 등의 죄 중 ‘3년 이하’. -/
abbrev bound648p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제648조제1항. 무허가행위 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount648p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제648조제2항. 무허가행위 등의 죄 중 ‘1년 이하’. -/
abbrev bound648p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제648조제2항. 무허가행위 등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount648p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제649조. 보고와 검사거절의 죄 중 ‘1년 이하’. -/
abbrev bound649 (years : Nat) : Prop :=
  years ≤ 1

/-- 제649조. 보고와 검사거절의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount649 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제650조제1항. 사기파산죄 중 ‘10년 이하’. -/
abbrev bound650p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제650조제1항. 사기파산죄 중 ‘1억원 이하’(원 단위). -/
abbrev amount650p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제650조제2항. 사기파산죄 중 ‘10년 이하’. -/
abbrev bound650p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제650조제2항. 사기파산죄 중 ‘1억원 이하’(원 단위). -/
abbrev amount650p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제651조제1항. 과태파산죄 중 ‘5년 이하’. -/
abbrev bound651p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제651조제1항. 과태파산죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount651p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제651조제2항. 과태파산죄 중 ‘5년 이하’. -/
abbrev bound651p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제651조제2항. 과태파산죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount651p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제654조. 제3자의 사기파산죄 중 ‘10년 이하’. -/
abbrev bound654 (years : Nat) : Prop :=
  years ≤ 10

/-- 제654조. 제3자의 사기파산죄 중 ‘1억원 이하’(원 단위). -/
abbrev amount654 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제655조제1항. 파산수뢰죄 중 ‘5년 이하’. -/
abbrev bound655p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제655조제1항. 파산수뢰죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount655p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제656조. 파산증뢰죄 중 ‘3년 이하’. -/
abbrev bound656 (years : Nat) : Prop :=
  years ≤ 3

/-- 제656조. 파산증뢰죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount656 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제657조. 재산조회결과의 목적외사용죄 중 ‘2년 이하’. -/
abbrev bound657 (years : Nat) : Prop :=
  years ≤ 2

/-- 제657조. 재산조회결과의 목적외사용죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount657 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제658조. 설명의무위반죄 중 ‘1년 이하’. -/
abbrev bound658 (years : Nat) : Prop :=
  years ≤ 1

/-- 제658조. 설명의무위반죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount658 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제660조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount660p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제660조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount660p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제660조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount660p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제660조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount660p4 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Insolvency
