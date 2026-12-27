import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선원법 -/

namespace KoreanLaw.Seafarers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선원» : LegalTerm .seafarers :=
  ⟨"선원", "제2조제1호", "“선원”이란 이 법이 적용되는 선박에서 근로를 제공하기 위하여 고용된 사람을 말한다. 다만, 대통령령으로 정하는 사람은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선박소유자» : LegalTerm .seafarers :=
  ⟨"선박소유자", "제2조제2호", "“선박소유자”란 선주, 선주로부터 선박의 운항에 대한 책임을 위탁받고 이 법에 따른 선박소유자의 권리 및 책임과 의무를 인수하기로 동의한 선박관리업자, 대리인, 선체용선자(船體傭船者) 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«선장» : LegalTerm .seafarers :=
  ⟨"선장", "제2조제3호", "“선장”이란 해원(海員)을 지휘ㆍ감독하며 선박의 운항관리에 관하여 책임을 지는 선원을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해원» : LegalTerm .seafarers :=
  ⟨"해원", "제2조제4호", "“해원”이란 선박에서 근무하는 선장이 아닌 선원을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«직원» : LegalTerm .seafarers :=
  ⟨"직원", "제2조제5호", "“직원”이란 「선박직원법」 제2조제3호에 따른 항해사, 기관장, 기관사, 전자기관사, 통신장, 통신사, 운항장 및 운항사와 그 밖에 대통령령으로 정하는 해원을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«부원» : LegalTerm .seafarers :=
  ⟨"부원", "제2조제6호", "“부원”(部員)이란 직원이 아닌 해원을 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«유능부원» : LegalTerm .seafarers :=
  ⟨"유능부원", "제2조제6호의2", "“유능부원”이란 갑판부 또는 기관부의 항해당직을 담당하는 부원 중 해양수산부령으로 정하는 자격요건을 갖춘 부원을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«예비원» : LegalTerm .seafarers :=
  ⟨"예비원", "제2조제7호", "“예비원”이란 선박에서 근무하는 선원으로서 현재 승무(乘務) 중이 아닌 선원을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«항해선» : LegalTerm .seafarers :=
  ⟨"항해선", "제2조제8호", "“항해선”이란 내해, 「항만법」 제2조제4호에 따른 항만구역 내의 수역 또는 이에 근접한 수역 등으로서 해양수산부령으로 정하는 수역만을 항해하는 선박 외의 선박을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«선원근로계약» : LegalTerm .seafarers :=
  ⟨"선원근로계약", "제2조제9호", "“선원근로계약”이란 선원은 승선(乘船)하여 선박소유자에게 근로를 제공하고 선박소유자는 근로에 대하여 임금을 지급하는 것을 목적으로 체결된 계약을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«임금» : LegalTerm .seafarers :=
  ⟨"임금", "제2조제10호", "“임금”이란 선박소유자가 근로의 대가로 선원에게 임금, 봉급, 그 밖에 어떠한 명칭으로든 지급하는 모든 금전을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«통상임금» : LegalTerm .seafarers :=
  ⟨"통상임금", "제2조제11호", "“통상임금”이란 선원에게 정기적ㆍ일률적으로 일정한 근로 또는 총근로에 대하여 지급하기로 정하여진 시간급금액, 일급금액, 주급금액, 월급금액 또는 도급금액(都給金額)을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«승선평균임금» : LegalTerm .seafarers :=
  ⟨"승선평균임금", "제2조제12호", "“승선평균임금”이란 산정하여야 할 사유가 발생한 날 이전 승선기간(3개월을 초과하는 경우에는 최근 3개월로 한다)에 그 선원에게 지급된 임금 총액을 그 승선기간의 총일수로 나눈 금액을 말한다. 다만, 이 금액이 통상임금보다 적은 경우에는 통상임금을 승선평균임금으로 본다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«월 고정급» : LegalTerm .seafarers :=
  ⟨"월 고정급", "제2조제13호", "“월 고정급”이란 어선소유자가 어선원에게 매월 일정한 금액을 임금으로 지급하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«생산수당» : LegalTerm .seafarers :=
  ⟨"생산수당", "제2조제14호", "“생산수당”이란 어선소유자가 어선원에게 지급하는 임금으로 월 고정급 외에 단체협약, 취업규칙 또는 선원근로계약에서 정하는 바에 따라 어획금액이나 어획량을 기준으로 지급하는 금액을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«비율급» : LegalTerm .seafarers :=
  ⟨"비율급", "제2조제15호", "“비율급”(比率給)이란 어선소유자가 어선원에게 지급하는 임금으로서, 어획금액에서 대통령령으로 정하는 공동경비를 뺀 나머지 금액을 단체협약, 취업규칙 또는 선원근로계약에서 정하는 분배방법에 따라 배정한 금액을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«근로시간» : LegalTerm .seafarers :=
  ⟨"근로시간", "제2조제16호", "“근로시간”이란 선박을 위하여 선원이 근로하도록 요구되는 시간을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«휴식시간» : LegalTerm .seafarers :=
  ⟨"휴식시간", "제2조제17호", "“휴식시간”이란 근로시간 외의 시간(근로 중 잠시 쉬는 시간은 제외한다)을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«해양항만관청» : LegalTerm .seafarers :=
  ⟨"해양항만관청", "제2조제18호", "“해양항만관청”이란 해양수산부장관 및 대통령령으로 정하는 해양수산부 소속 기관의 장을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«선원신분증명서» : LegalTerm .seafarers :=
  ⟨"선원신분증명서", "제2조제19호", "“선원신분증명서”란 국제노동기구의 「2003년 선원신분증명서에 관한 협약 제185호」에 따라 발급하는 선원의 신분을 증명하기 위한 문서를 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«선원수첩» : LegalTerm .seafarers :=
  ⟨"선원수첩", "제2조제20호", "“선원수첩”이란 선원의 승무경력, 자격증명, 근로계약 등의 내용을 수록한 문서를 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«해사노동적합증서» : LegalTerm .seafarers :=
  ⟨"해사노동적합증서", "제2조제21호", "“해사노동적합증서”란 선원의 근로기준 및 생활 기준에 대한 검사 결과 이 법과 「2006 해사노동협약」(이하 “해사노동협약”이라 한다)에 따른 인증기준에 적합하다는 것을 증명하는 문서를 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«해사노동적합선언서» : LegalTerm .seafarers :=
  ⟨"해사노동적합선언서", "제2조제22호", "“해사노동적합선언서”란 해사노동협약을 이행하는 국내기준을 수록하고 그 기준을 준수하기 위하여 선박소유자가 채택한 조치사항이 이 법과 해사노동협약의 인증기준에 적합하다는 것을 승인하는 문서를 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«실습선원» : LegalTerm .seafarers :=
  ⟨"실습선원", "제2조제23호", "“실습선원”이란 「선박직원법」 제2조제4호의2의 해기사 실습생을 포함하여 선원이 될 목적으로 선박에 승선하여 실습하는 사람을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«선원노동위원회» : Institution .seafarers :=
  ⟨"선원노동위원회", "제4조제1항", .required, "「노동위원회법」 제2조제3항에 따른 특별노동위원회로서 해양수산부장관 소속으로 선원노동위원회를 둔다."⟩

/-- 제55조의4제3항. 설치 선언. -/
def «설치».«임금체불정보심의위원회» : Institution .seafarers :=
  ⟨"임금체불정보심의위원회", "제55조의4제3항", .required, "제1항에 따른 체불선박소유자의 인적사항 등에 대한 공개 여부를 심의하기 위하여 해양수산부에 임금체불정보심의위원회(이하 이 조에서 “위원회”라 한다)를 둔다. 이 경우 위원회의 구성ㆍ운영 등에 필요한 사항은 해양수산부령으로 정한다."⟩

/-- 제107조제5항. 설치 선언. -/
def «설치».«선원정책위원회» : Institution .seafarers :=
  ⟨"선원정책위원회", "제107조제5항", .required, "선원에 관한 다음 각 호의 사항을 심의하기 위하여 해양수산부에 선원정책위원회를 둔다.\n1. 선원정책기본계획의 수립ㆍ변경에 관한 사항\n2. 선원정책의 성과평가 및 개선에 관한 사항\n3. 국제기구 등으로부터 요청된 선원정책에 관한 사항\n4. 그 밖에 선원복지ㆍ선원인력의 수급 및 교육훈련에 관한 사항으로서 해양수산부장관이 필요하다고 인정하는 사항"⟩

/-- 제142조제1항. 설치 선언. -/
def «설치».«한국선원복지고용센터» : Institution .seafarers :=
  ⟨"한국선원복지고용센터", "제142조제1항", .required, "해양수산부장관은 선원의 복지 증진과 고용 촉진 및 직업안정을 위하여 한국선원복지고용센터(이하 “센터”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제67조제1항. 선박소유자 고용 총승선 선원 대비 예비원 최소 비율과 비항해선 별도 규정. -/
abbrev reserveCrew (seagoing separateRule : Prop) (aboard reserveCount : Nat) : Prop :=
  ¬(¬seagoing ∧ separateRule) → 10 * reserveCount ≥ aboard

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제1항. 선원의 날 중 ‘매년’의 주기. -/
abbrev annual4s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 선장의 직접 지휘 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 비상배치표 및 훈련 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조. 선박 운항에 관한 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조제1항. 해원의 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조제2항. 해원의 징계 중 ‘10일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제22조제4항. 해원의 징계 중 ‘10명 이내’. -/
abbrev bound22p4 (people : Nat) : Prop :=
  people ≤ 10

/-- 제25조. 쟁의행위의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제2항. 선원근로계약의 해지 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 선원근로계약 해지의 예고 중 ‘30일 이상’. -/
abbrev bound33p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제36조. 선원근로계약 종료의 특례 중 ‘72시간 이상’. -/
abbrev bound36 (hours : Nat) : Prop :=
  hours ≥ 72

/-- 제37조. 실업수당 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 송환 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 송환 중 ‘6개월 이상’. -/
abbrev bound38p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제42조의2제1항. 유기구제보험 등의 가입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조의2제1항제2호. 유기구제보험 등의 가입 등 중 ‘2개월 이상’. -/
abbrev bound42s2p1i2 (months : Nat) : Prop :=
  months ≥ 2

/-- 제42조의4제2항. 유기구제보험등의 해지 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제1항. 선원수첩의 발급 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조. 선원수첩의 실효 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제6항. 선원신분증명서 중 ‘5년마다’. -/
abbrev cycle48p6 (years : Nat) : Prop :=
  years = 5

/-- 제52조제2항. 임금의 지급 중 ‘1회 이상’. -/
abbrev bound52p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제55조제1항. 퇴직금제도 중 ‘1년 이상’. -/
abbrev bound55p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제55조제3항. 퇴직금제도 중 ‘1년 이상’. -/
abbrev bound55p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제55조제3항. 퇴직금제도 중 ‘1년 미만’. -/
abbrev bound55p3n2 (years : Nat) : Prop :=
  years < 1

/-- 제55조제3항. 퇴직금제도 중 ‘6개월 미만’. -/
abbrev bound55p3n3 (months : Nat) : Prop :=
  months < 6

/-- 제55조제3항. 퇴직금제도 중 ‘6개월 이상’. -/
abbrev bound55p3n4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제55조제3항. 퇴직금제도 중 ‘1년 미만’. -/
abbrev bound55p3n5 (years : Nat) : Prop :=
  years < 1

/-- 제55조제5항. 퇴직금제도 중 ‘6개월 이상’. -/
abbrev bound55p5 (months : Nat) : Prop :=
  months ≥ 6

/-- 제55조제5항. 퇴직금제도 중 ‘1년 미만’. -/
abbrev bound55p5n2 (years : Nat) : Prop :=
  years < 1

/-- 제55조의2. 금품 청산 중 ‘14일 이내’. -/
abbrev bound55s2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제55조의3제1항. 미지급 임금에 대한 지연이자 중 ‘14일 이내’. -/
abbrev bound55s3p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제55조의3제1항. 미지급 임금에 대한 지연이자 중 ‘100분의 40 이내’. -/
abbrev ratio55s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제55조의4제1항. 체불선박소유자 명단 공개 중 ‘3년 이내’. -/
abbrev bound55s4p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제55조의4제1항. 체불선박소유자 명단 공개 중 ‘2회 이상’. -/
abbrev bound55s4p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제55조의4제1항. 체불선박소유자 명단 공개 중 ‘1년 이내’. -/
abbrev bound55s4p1n3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조의4제1항. 체불선박소유자 명단 공개 중 ‘3천만원 이상’(원 단위). -/
abbrev amount55s4p1 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제55조의4제2항. 체불선박소유자 명단 공개 중 ‘3개월 이상’. -/
abbrev bound55s4p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제55조의5제1항. 임금등 체불자료의 제공 중 ‘3년 이내’. -/
abbrev bound55s5p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제55조의5제1항. 임금등 체불자료의 제공 중 ‘2회 이상’. -/
abbrev bound55s5p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제55조의5제1항. 임금등 체불자료의 제공 중 ‘1년 이내’. -/
abbrev bound55s5p1n3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조의5제1항. 임금등 체불자료의 제공 중 ‘2천만원 이상’(원 단위). -/
abbrev amount55s5p1 (won : Nat) : Prop :=
  won ≥ 20000000

/-- 제60조제3항. 근로시간 및 휴식시간 중 ‘10시간 이상’. -/
abbrev bound60p3 (hours : Nat) : Prop :=
  hours ≥ 10

/-- 제60조제3항. 근로시간 및 휴식시간 중 ‘77시간 이상’. -/
abbrev bound60p3n2 (hours : Nat) : Prop :=
  hours ≥ 77

/-- 제60조제3항. 근로시간 및 휴식시간 중 ‘10시간 이상’. -/
abbrev bound60p3n3 (hours : Nat) : Prop :=
  hours ≥ 10

/-- 제60조제3항. 근로시간 및 휴식시간 중 ‘6시간 이상’. -/
abbrev bound60p3n4 (hours : Nat) : Prop :=
  hours ≥ 6

/-- 제60조제8항. 근로시간 및 휴식시간 중 ‘1일 이상’. -/
abbrev bound60p8 (days : Nat) : Prop :=
  days ≥ 1

/-- 제61조. 소년선원의 근로시간 등 중 ‘18세 미만’. -/
abbrev bound61 (age : Nat) : Prop :=
  age < 18

/-- 제61조의2제1항. 실습선원의 실습시간 및 휴식시간 등 중 ‘40시간 이내’. -/
abbrev bound61s2p1 (hours : Nat) : Prop :=
  hours ≤ 40

/-- 제61조의2제1항. 실습선원의 실습시간 및 휴식시간 등 중 ‘6시간 이내’. -/
abbrev bound61s2p1n2 (hours : Nat) : Prop :=
  hours ≤ 6

/-- 제61조의2제1항. 실습선원의 실습시간 및 휴식시간 등 중 ‘16시간 이내’. -/
abbrev bound61s2p1n3 (hours : Nat) : Prop :=
  hours ≤ 16

/-- 제61조의2제2항. 실습선원의 실습시간 및 휴식시간 등 중 ‘8시간 이상’. -/
abbrev bound61s2p2 (hours : Nat) : Prop :=
  hours ≥ 8

/-- 제61조의2제3항. 실습선원의 실습시간 및 휴식시간 등 중 ‘1일 이상’. -/
abbrev bound61s2p3 (days : Nat) : Prop :=
  days ≥ 1

/-- 제62조제1항. 시간외근로수당 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제2항. 자격요건을 갖춘 선원의 승무 중 ‘16시간 이상’. -/
abbrev bound64p2 (hours : Nat) : Prop :=
  hours ≥ 16

/-- 제64조제2항. 자격요건을 갖춘 선원의 승무 중 ‘3명 이상’. -/
abbrev bound64p2n2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제68조제1항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제69조제1항. 유급휴가 중 ‘4개월 이내’. -/
abbrev bound69p1 (months : Nat) : Prop :=
  months ≤ 4

/-- 제69조제5항. 유급휴가 중 ‘18세 미만’. -/
abbrev bound69p5 (age : Nat) : Prop :=
  age < 18

/-- 제70조제2항. 유급휴가의 일수 중 ‘15일 이내’. -/
abbrev bound70p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제70조제3항. 유급휴가의 일수 중 ‘2년 이상’. -/
abbrev bound70p3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제70조제5항. 유급휴가의 일수 중 ‘1개월 미만’. -/
abbrev bound70p5 (months : Nat) : Prop :=
  months < 1

/-- 제70조제5항. 유급휴가의 일수 중 ‘1일 미만’. -/
abbrev bound70p5n2 (days : Nat) : Prop :=
  days < 1

/-- 제71조. 유급휴가 사용일수의 계산 중 각 호의 결합(어느 하나). -/
abbrev anyItem71 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조제1항. 어선원의 유급휴가에 대한 특례 중 ‘1년 이상’. -/
abbrev bound74p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제75조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제79조제1항. 선내 안전ㆍ보건 및 사고예방 기준 중 각 호의 결합(모두). -/
abbrev allItems79p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제84조. 의사의 승무 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제84조제1호. 의사의 승무 중 ‘100명 이상’. -/
abbrev bound84i1 (people : Nat) : Prop :=
  people ≥ 100

/-- 제85조제1항. 의료관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조제2항. 의료관리자 중 ‘18세 미만’. -/
abbrev bound85p2 (age : Nat) : Prop :=
  age < 18

/-- 제86조제1항. 응급처치 담당자 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제1항제2호. 응급처치 담당자 중 ‘13명 이상’. -/
abbrev bound86p1i2 (people : Nat) : Prop :=
  people ≥ 13

/-- 제91조제1항. 사용제한 중 ‘16세 미만’. -/
abbrev bound91p1 (age : Nat) : Prop :=
  age < 16

/-- 제91조제2항. 사용제한 중 ‘18세 미만’. -/
abbrev bound91p2 (age : Nat) : Prop :=
  age < 18

/-- 제91조제3항. 사용제한 중 ‘18세 미만’. -/
abbrev bound91p3 (age : Nat) : Prop :=
  age < 18

/-- 제92조제1항. 야간작업의 금지 중 ‘18세 미만’. -/
abbrev bound92p1 (age : Nat) : Prop :=
  age < 18

/-- 제104조제2항. 해양항만관청의 심사ㆍ조정 중 ‘1개월 이내’. -/
abbrev bound104p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제105조제2항. 선원노동위원회의 심사와 중재 중 ‘1개월 이내’. -/
abbrev bound105p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제106조의2제2항. 재해보상보험등의 해지 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제107조제1항. 선원정책기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle107p1 (years : Nat) : Prop :=
  years = 5

/-- 제107조제2항. 선원정책기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems107p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제107조제3항. 선원정책기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual107p3 (years : Nat) : Prop :=
  years = 1

/-- 제107조제6항. 선원정책기본계획의 수립 등 중 ‘20명 이내’. -/
abbrev bound107p6 (people : Nat) : Prop :=
  people ≤ 20

/-- 제107조제6항. 선원정책기본계획의 수립 등 중 ‘3분의 1 이상’. -/
abbrev ratio107p6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제123조제1항. 선원의 근로기준 등에 대한 검사 중 ‘3년마다’. -/
abbrev cycle123p1 (years : Nat) : Prop :=
  years = 3

/-- 제133조제4항. 외국선박의 점검 절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem133p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제135조. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem135 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제140조제6항. 인증검사업무 등의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem140p6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제140조제6항. 인증검사업무 등의 대행 중 ‘6개월 이내’. -/
abbrev bound140p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제141조제1항. 인증검사 결과 통지에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound141p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제144조제1항. 임원 중 ‘13명 이내’. -/
abbrev bound144p1 (people : Nat) : Prop :=
  people ≤ 13

/-- 제148조제2항. 지도ㆍ감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem148p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제152조의3제1항. 임금채권 등의 우선변제 중 각 호의 결합(어느 하나). -/
abbrev anyItem152s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제152조의3제2항. 임금채권 등의 우선변제 중 각 호의 결합(어느 하나). -/
abbrev anyItem152s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제154조. 외국정부에 대한 협조 중 각 호의 결합(어느 하나). -/
abbrev anyItem154 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제159조의2제1항. 자료제공의 요청 및 정보시스템 등의 이용 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation159s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제160조. 벌칙 중 ‘1년 이상 5년 이하’. -/
abbrev bound160 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제160조. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount160 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제160조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount160n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제161조제1호. 벌칙 중 ‘3년 이상’. -/
abbrev bound161i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제161조제2호. 벌칙 중 ‘3년 이상’. -/
abbrev bound161i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제161조제3호. 벌칙 중 ‘1년 이상 5년 이하’. -/
abbrev bound161i3 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제161조제4호. 벌칙 중 ‘1년 이하’. -/
abbrev bound161i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제161조제4호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount161i4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제162조제1호. 벌칙 중 ‘3년 이상’. -/
abbrev bound162i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제162조제2호. 벌칙 중 ‘1년 이상 5년 이하’. -/
abbrev bound162i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제162조제3호. 벌칙 중 ‘1년 이하’. -/
abbrev bound162i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제162조제3호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount162i3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제163조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem163 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제163조. 벌칙 중 ‘3년 이하’. -/
abbrev bound163 (years : Nat) : Prop :=
  years ≤ 3

/-- 제163조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount163 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제164조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem164 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제164조. 벌칙 중 ‘1년 이하’. -/
abbrev bound164 (years : Nat) : Prop :=
  years ≤ 1

/-- 제164조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount164 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제165조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound165p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제165조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount165p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제165조제2항제1호. 벌칙 중 ‘3년 이하’. -/
abbrev bound165p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제165조제2항제2호. 벌칙 중 ‘1년 이하’. -/
abbrev bound165p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제165조제2항제2호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount165p2i2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제166조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem166 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제166조. 벌칙 중 ‘1년 이하’. -/
abbrev bound166 (years : Nat) : Prop :=
  years ≤ 1

/-- 제167조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem167 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제167조. 벌칙 중 ‘5년 이하’. -/
abbrev bound167 (years : Nat) : Prop :=
  years ≤ 5

/-- 제167조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount167 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제168조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem168p1 (item1 item1s2 item1s3 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제168조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound168p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제168조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount168p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제169조. 벌칙 중 ‘3년 이하’. -/
abbrev bound169 (years : Nat) : Prop :=
  years ≤ 3

/-- 제169조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount169 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제170조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem170 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제170조. 벌칙 중 ‘2년 이하’. -/
abbrev bound170 (years : Nat) : Prop :=
  years ≤ 2

/-- 제170조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount170 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제170조제8호. 벌칙 중 ‘16세 미만’. -/
abbrev bound170i8 (age : Nat) : Prop :=
  age < 16

/-- 제170조제9호. 벌칙 중 ‘18세 미만’. -/
abbrev bound170i9 (age : Nat) : Prop :=
  age < 18

/-- 제171조. 벌칙 중 ‘2년 이하’. -/
abbrev bound171 (years : Nat) : Prop :=
  years ≤ 2

/-- 제171조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount171 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제172조. 벌칙 중 ‘1년 이하’. -/
abbrev bound172 (years : Nat) : Prop :=
  years ≤ 1

/-- 제172조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount172 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제173조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem173p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item10 item10s2 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제173조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound173p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제173조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount173p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제174조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem174 (item1 item2 item3 item4 item4s2 item4s3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5

/-- 제174조. 벌칙 중 ‘1년 이하’. -/
abbrev bound174 (years : Nat) : Prop :=
  years ≤ 1

/-- 제174조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount174 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제174조제4호의2. 벌칙 중 ‘16세 미만’. -/
abbrev bound174i4s2 (age : Nat) : Prop :=
  age < 16

/-- 제175조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount175p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제176조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount176 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제177조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem177 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제177조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount177 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제178조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare178 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제179조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제179조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount179p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제179조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p2 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제179조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount179p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제179조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p3 (item1 item2 item3 item4 item5 item5s2 item6 item6s2 item6s3 item6s4 item6s5 item7 item9 item10 item11 item12 item12s2 item13 item13s2 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item6s5 ∨ item7 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13 ∨ item13s2 ∨ item14 ∨ item15 ∨ item16

/-- 제179조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount179p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제179조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제179조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount179p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Seafarers
