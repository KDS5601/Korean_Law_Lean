import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자동차관리법 -/

namespace KoreanLaw.MotorVehicles

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .motorVehicles :=
  ⟨"자동차", "제2조제1호", "“자동차”란 원동기에 의하여 육상에서 이동할 목적으로 제작한 용구 또는 이에 견인되어 육상을 이동할 목적으로 제작한 용구(이하 “피견인자동차”라 한다)를 말한다. 다만, 대통령령으로 정하는 것은 제외한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«원동기» : LegalTerm .motorVehicles :=
  ⟨"원동기", "제2조제1호의2", "“원동기”란 자동차의 구동을 주목적으로 하는 내연기관이나 전동기 등 동력발생장치를 말한다."⟩

/-- 제2조제1호의3. 정의 선언. -/
def «정의».«자율주행자동차» : LegalTerm .motorVehicles :=
  ⟨"자율주행자동차", "제2조제1호의3", "“자율주행자동차”란 운전자 또는 승객의 조작 없이 자동차 스스로 운행이 가능한 자동차를 말한다."⟩

/-- 제2조제1호의4. 정의 선언. -/
def «정의».«미완성자동차» : LegalTerm .motorVehicles :=
  ⟨"미완성자동차", "제2조제1호의4", "“미완성자동차”란 차대 등 국토교통부령으로 정하는 최소한의 구조ㆍ장치를 갖춘 자동차로서 용법에 따라 사용이 가능하도록 추가적인 제작ㆍ조립 공정이 필요한 자동차를 말한다."⟩

/-- 제2조제1호의5. 정의 선언. -/
def «정의».«단계제작자동차» : LegalTerm .motorVehicles :=
  ⟨"단계제작자동차", "제2조제1호의5", "“단계제작자동차”란 미완성자동차를 이용하여 제2호에 따른 운행(용법에 따라 사용이 가능하도록 하는 것을 말한다)이 가능하도록 단계별로 제작된 자동차를 말한다."⟩

/-- 제2조제1호의6. 정의 선언. -/
def «정의».«구동축전지» : LegalTerm .motorVehicles :=
  ⟨"구동축전지", "제2조제1호의6", "“구동축전지”란 자동차의 구동을 목적으로 전기에너지를 저장하는 축전지 또는 이와 유사한 기능을 하는 전기에너지 저장매체를 말한다."⟩

/-- 제2조제1호의7. 정의 선언. -/
def «정의».«커넥티드자동차» : LegalTerm .motorVehicles :=
  ⟨"커넥티드자동차", "제2조제1호의7", "“커넥티드자동차”란 「국가통합교통체계효율화법」 제2조제3호에 따른 교통수단, 같은 조 제4호에 따른 교통시설, 그 밖의 장치ㆍ시설ㆍ장비ㆍ기기 등과 무선 정보통신 기술을 활용하여 정보를 송신 또는 수신하는 자동차를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«운행» : LegalTerm .motorVehicles :=
  ⟨"운행", "제2조제2호", "“운행”이란 사람 또는 화물의 운송 여부와 관계없이 자동차를 그 용법(用法)에 따라 사용하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자동차사용자» : LegalTerm .motorVehicles :=
  ⟨"자동차사용자", "제2조제3호", "“자동차사용자”란 자동차 소유자 또는 자동차 소유자로부터 자동차의 운행 등에 관한 사항을 위탁받은 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«형식» : LegalTerm .motorVehicles :=
  ⟨"형식", "제2조제4호", "“형식”이란 자동차의 구조와 장치에 관한 형상, 규격 및 성능 등을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«내압용기» : LegalTerm .motorVehicles :=
  ⟨"내압용기", "제2조제4호의2", "“내압용기”란 「고압가스 안전관리법」 제3조제2호에 따른 용기로서 고압가스를 연료로 사용하기 위하여 자동차에 장착하거나 장착할 목적으로 제작된 용기(용기밸브와 용기안전장치를 포함한다)를 말한다."⟩

/-- 제2조제4호의3. 정의 선언. -/
def «정의».«자동차 사이버공격ㆍ위협» : LegalTerm .motorVehicles :=
  ⟨"자동차 사이버공격ㆍ위협", "제2조제4호의3", "“자동차 사이버공격ㆍ위협”이란 해킹, 컴퓨터바이러스, 서비스 거부, 전자기파 등 전자적 수단으로 자동차의 부품ㆍ장치ㆍ정보통신기기 또는 이와 관련된 정보시스템을 침입ㆍ교란ㆍ마비ㆍ파괴하거나 자동차의 소프트웨어, 자동차제어 정보 등을 위조ㆍ변조ㆍ훼손ㆍ유출하는 행위 및 그와 관련된 위협을 말한다."⟩

/-- 제2조제4호의4. 정의 선언. -/
def «정의».«자동차 사이버보안 관리체계» : LegalTerm .motorVehicles :=
  ⟨"자동차 사이버보안 관리체계", "제2조제4호의4", "“자동차 사이버보안 관리체계”란 자동차 사이버공격ㆍ위협으로부터 자동차를 보호하기 위한 관리적ㆍ기술적ㆍ물리적 보호조치를 포함한 종합적 관리체계를 말한다."⟩

/-- 제2조제4호의5. 정의 선언. -/
def «정의».«소프트웨어» : LegalTerm .motorVehicles :=
  ⟨"소프트웨어", "제2조제4호의5", "“소프트웨어”란 「소프트웨어 진흥법」 제2조제1호에 따른 소프트웨어로서 자동차에 설치되는 것을 말한다."⟩

/-- 제2조제4호의6. 정의 선언. -/
def «정의».«소프트웨어 업데이트» : LegalTerm .motorVehicles :=
  ⟨"소프트웨어 업데이트", "제2조제4호의6", "“소프트웨어 업데이트”란 소프트웨어를 변경, 추가 또는 삭제하는 것을 말한다."⟩

/-- 제2조제4호의7. 정의 선언. -/
def «정의».«페달오조작방지장치» : LegalTerm .motorVehicles :=
  ⟨"페달오조작방지장치", "제2조제4호의7", "“페달오조작방지장치”란 운전자의 가속페달 오조작을 감지하여 의도하지 아니한 급가속을 제어하는 장치를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«폐차» : LegalTerm .motorVehicles :=
  ⟨"폐차", "제2조제5호", "“폐차”란 자동차를 해체하여 국토교통부령으로 정하는 자동차의 장치를 그 성능을 유지할 수 없도록 압축ㆍ파쇄(破碎) 또는 절단하거나 자동차를 해체하지 아니하고 바로 압축ㆍ파쇄하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«자동차관리사업» : LegalTerm .motorVehicles :=
  ⟨"자동차관리사업", "제2조제6호", "“자동차관리사업”이란 자동차매매업ㆍ자동차정비업 및 자동차해체재활용업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«자동차매매업» : LegalTerm .motorVehicles :=
  ⟨"자동차매매업", "제2조제7호", "“자동차매매업”이란 자동차[신조차(新造車)와 이륜자동차는 제외한다]의 매매 또는 매매 알선 및 그 등록 신청의 대행을 업(業)으로 하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«자동차정비업» : LegalTerm .motorVehicles :=
  ⟨"자동차정비업", "제2조제8호", "“자동차정비업”이란 자동차(이륜자동차는 제외한다)의 점검작업, 정비작업 또는 튜닝작업을 업으로 하는 것을 말한다. 다만, 국토교통부령으로 정하는 작업은 제외한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«자동차해체재활용업» : LegalTerm .motorVehicles :=
  ⟨"자동차해체재활용업", "제2조제9호", "“자동차해체재활용업”이란 폐차 요청된 자동차(이륜자동차는 제외한다)의 인수(引受), 재사용 가능한 부품의 회수, 폐차 및 그 말소등록신청의 대행을 업으로 하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«사고기록장치» : LegalTerm .motorVehicles :=
  ⟨"사고기록장치", "제2조제10호", "“사고기록장치”란 자동차의 충돌 등 국토교통부령으로 정하는 사고 전후 일정한 시간 동안 자동차의 운행정보를 저장하고 저장된 정보를 확인할 수 있는 장치 또는 기능을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«자동차의 튜닝» : LegalTerm .motorVehicles :=
  ⟨"자동차의 튜닝", "제2조제11호", "“자동차의 튜닝”이란 자동차의 구조ㆍ장치의 일부를 변경하거나 자동차에 부착물을 추가하는 것을 말한다. 다만, 자동차의 구조ㆍ장치의 물리적 변경 없이 소프트웨어 업데이트만 하는 경우는 제외한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«표준정비시간» : LegalTerm .motorVehicles :=
  ⟨"표준정비시간", "제2조제12호", "“표준정비시간”이란 자동차정비사업자 단체가 정하여 공개하고 사용하는 정비작업별 평균 정비시간을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«전손 처리 자동차» : LegalTerm .motorVehicles :=
  ⟨"전손 처리 자동차", "제2조제13호", "“전손(全損) 처리 자동차”란 피보험자동차가 완전히 파손, 멸실 또는 오손되어 수리할 수 없는 상태이거나 피보험자동차에 생긴 손해액과 보험회사가 부담하기로 한 비용의 합산액이 보험가액 이상인 자동차로서 「보험업법」 제2조에 따른 보험회사(이하 “보험회사”라 한다)가 다음 각 목으로 분류 처리한 경우를 말한다.\n가. 도난 또는 분실 자동차로 분류한 경우\n나. 수리가 가능한 자동차로 분류한 경우\n다. 수리가 불가능하여 폐차하기로 분류한 경우"⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«자동차경매» : LegalTerm .motorVehicles :=
  ⟨"자동차경매", "제2조제14호", "“자동차경매”란 제60조에 따라 경매장을 개설하여 자동차(신조차와 이륜자동차는 제외한다)를 경매(競賣)의 방식(「전자문서 및 전자거래 기본법」 제2조제5호에 따른 전자거래를 통한 경매를 포함한다)으로 처리하는 것을 말한다."⟩

/-- 제47조의7제1항. 설치 선언. -/
def «설치».«자동차안전ㆍ하자심의위원회» : Institution .motorVehicles :=
  ⟨"자동차안전ㆍ하자심의위원회", "제47조의7제1항", .required, "교환ㆍ환불중재 등의 업무를 수행하고 제작 결함의 시정 등과 관련한 사항의 심의 등을 하기 위하여 국토교통부에 자동차안전ㆍ하자심의위원회를 둔다."⟩

/-- 제47조의7제3항. 설치 선언. -/
def «설치».«소위원회» : Institution .motorVehicles :=
  ⟨"소위원회", "제47조의7제3항", .optional, "자동차안전ㆍ하자심의위원회는 제2항 각 호의 업무를 효율적으로 수행하기 위하여 대통령령으로 정하는 바에 따라 분과위원회 또는 소위원회를 둘 수 있다. 이 경우 분과위원회 또는 소위원회의 의결은 자동차안전ㆍ하자심의위원회의 의결로 본다."⟩

/-- 제47조의7제3항. 설치 선언. -/
def «설치».«분과위원회» : Institution .motorVehicles :=
  ⟨"분과위원회", "제47조의7제3항", .optional, "자동차안전ㆍ하자심의위원회는 제2항 각 호의 업무를 효율적으로 수행하기 위하여 대통령령으로 정하는 바에 따라 분과위원회 또는 소위원회를 둘 수 있다. 이 경우 분과위원회 또는 소위원회의 의결은 자동차안전ㆍ하자심의위원회의 의결로 본다."⟩

/-- 제68조의14제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .motorVehicles :=
  ⟨"공제조합", "제68조의14제1항", .optional, "자동차매매업자는 상호 간의 협동조직을 통하여 자율적인 경제활동을 도모하고 자동차매매업 운영에 필요한 각종 보증과 자금 융자 및 자동차매매 관련 손해배상 등을 위하여 국토교통부장관의 인가를 받아 공제조합(이하 “공제조합”이라 한다)을 설립할 수 있다."⟩

/-- 제68조의15제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .motorVehicles :=
  ⟨"운영위원회", "제68조의15제1항", .required, "공제조합은 제68조의17에 따른 사업에 관한 사항을 심의ㆍ의결하고 그 업무 집행을 감독하기 위하여 운영위원회를 둔다."⟩

/-- 제85조제1항. 정의 선언. -/
def «정의».«범칙행위» : LegalTerm .motorVehicles :=
  ⟨"범칙행위", "제85조제1항", "이 장에서 “범칙행위”란 제79조제13호(자동차정비업자가 제53조제1항에 따라 등록한 범위를 경미하게 위반하여 점검ㆍ정비를 하는 경우만 해당한다), 제80조제1호 또는 제81조제8호의 죄에 해당하는 위반행위를 뜻하며, 그 구체적인 범위는 대통령령으로 정한다."⟩

/-- 제85조제2항. 정의 선언. -/
def «정의».«범칙자» : LegalTerm .motorVehicles :=
  ⟨"범칙자", "제85조제2항", "이 장에서 “범칙자”란 범칙행위를 한 사람으로서 다음 각 호의 어느 하나에 해당하지 아니하는 사람을 뜻한다.\n1. 범칙행위를 한 날부터 1년 이내에 동일한 위반행위를 한 사람\n2. 도난자동차 또는 제34조를 위반한 자동차에 대하여 튜닝을 한 자동차정비업자\n3. 자동차등록번호판을 제거하거나 차대번호를 훼손하여 자동차를 방치한 사람\n4. 그 밖에 죄를 범한 동기, 수단 및 결과 등을 헤아려 통고처분을 하는 것이 타당하지 아니하다고 인정되는 사람"⟩

/-- 제85조제3항. 정의 선언. -/
def «정의».«범칙금» : LegalTerm .motorVehicles :=
  ⟨"범칙금", "제85조제3항", "이 장에서 “범칙금”이란 범칙자가 제86조에 따라 통고처분을 한 시ㆍ군 또는 구의 금고에 내야 할 금전을 뜻한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제35조의4제4항. 지정권자의 운행구역 지정 해제일 90일 전 고시. -/
abbrev revocation (intendsRevocation noticeNinetyDaysBefore : Prop) : Prop :=
  intendsRevocation → noticeNinetyDaysBefore

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항제1호. 자동차의 종류 중 ‘10인 이하’. -/
abbrev bound3p1i1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제3조제1항제2호. 자동차의 종류 중 ‘11인 이상’. -/
abbrev bound3p1i2 (people : Nat) : Prop :=
  people ≥ 11

/-- 제4조의2제1항. 자동차정책기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 자동차정책기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item4s2 ∧ item5

/-- 제8조제1항. 신규등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조. 신규등록의 거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제2항. 자동차등록번호판 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 말소등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제13조제3항. 말소등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제3항제6호. 말소등록 중 ‘1년 이상’. -/
abbrev bound13p3i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제7항. 말소등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제12항. 말소등록 중 각 호의 결합(모두). -/
abbrev allItems13p12 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제13조제12항제1호. 말소등록 중 ‘100분의 50 이상’. -/
abbrev ratio13p12i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제13조제12항제2호. 말소등록 중 ‘90일 이내’. -/
abbrev bound13p12i2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제14조. 압류등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 등록번호판발급대행자에 대한 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제21조제1항. 등록번호판발급대행자에 대한 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제2항. 표기를 지우는 행위 등의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의2제2항. 자동차의 운행정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 자동차의 운행 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제26조제1항. 자동차의 강제 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의3제1항. 자동차 또는 자동차부품의 제작 또는 판매 등의 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p1 (item1 item1s2 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제30조의4. 자동차자기인증의 면제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조의6제1항. 대체부품인증기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s6p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제30조의6제1항. 대체부품인증기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound30s6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조의7제4항. 핵심장치등의 안전성인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의7제4항제3호. 핵심장치등의 안전성인증 중 ‘2년 이내’. -/
abbrev bound30s7p4i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조의8제3항. 핵심장치등의 안전성인증 절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의11제1항. 자동차 사이버보안 관리체계 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조의11제1항. 자동차 사이버보안 관리체계 인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound30s11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조제14항. 제작 결함의 시정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의2제1항. 자체 시정한 자동차 소유자에 대한 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의3제5항. 자동차 사고조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation31s3p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조의4제1항. 튜닝부품인증기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s4p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제34조의4제1항. 튜닝부품인증기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound34s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항. 자동차의 무단 해체ㆍ조작 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의9제1항. 내압용기의 제조 또는 판매의 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 점검 및 정비 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제3항. 점검 및 정비 명령 등 중 ‘1년 이상’. -/
abbrev bound37p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제45조의3제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s3p1 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 item10 item10s2 item11 item12 item12s2 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제45조의3제1항. 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound45s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조제2항. 검사기술인력의 직무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제47조제5항. 택시미터의 검정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p5 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제47조제5항. 택시미터의 검정 등 중 ‘6개월 이내’. -/
abbrev bound47p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조의2제1항. 자동차의 교환 또는 환불 요건 중 각 호의 결합(모두). -/
abbrev allItems47s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제47조의2제1항. 자동차의 교환 또는 환불 요건 중 ‘2년 이내’. -/
abbrev bound47s2p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조의2제1항제3호. 자동차의 교환 또는 환불 요건 중 ‘1년 이내’. -/
abbrev bound47s2p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조의3. 하자의 추정 중 ‘1년 이내’. -/
abbrev bound47s3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조의4제1항. 교환 또는 환불을 위한 중재 신청 등 중 각 호의 결합(모두). -/
abbrev allItems47s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제47조의4제3항. 교환 또는 환불을 위한 중재 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s4p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조의8제1항. 자동차안전ㆍ하자심의위원회 구성 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s8p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제47조의8제1항. 자동차안전ㆍ하자심의위원회 구성 및 운영 등 중 ‘100명 이내’. -/
abbrev bound47s8p1 (people : Nat) : Prop :=
  people ≤ 100

/-- 제47조의8제1항제1호. 자동차안전ㆍ하자심의위원회 구성 및 운영 등 중 ‘10년 이상’. -/
abbrev bound47s8p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제47조의8제1항제5호. 자동차안전ㆍ하자심의위원회 구성 및 운영 등 중 ‘10년 이상’. -/
abbrev bound47s8p1i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제47조의8제1항제6호. 자동차안전ㆍ하자심의위원회 구성 및 운영 등 중 ‘10년 이상’. -/
abbrev bound47s8p1i6 (years : Nat) : Prop :=
  years ≥ 10

/-- 제47조의8제1항제7호. 자동차안전ㆍ하자심의위원회 구성 및 운영 등 중 ‘10년 이상’. -/
abbrev bound47s8p1i7 (years : Nat) : Prop :=
  years ≥ 10

/-- 제47조의8제3항. 자동차안전ㆍ하자심의위원회 구성 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s8p3 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제47조의8제5항. 자동차안전ㆍ하자심의위원회 구성 및 운영 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes47s8p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제47조의10제2항. 자동차안전ㆍ하자심의위원회 위원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s10p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제47조의10제2항제7호. 자동차안전ㆍ하자심의위원회 위원의 결격사유 등 중 ‘3년 이내’. -/
abbrev bound47s10p2i7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조의10제2항제8호. 자동차안전ㆍ하자심의위원회 위원의 결격사유 등 중 ‘2년 이내’. -/
abbrev bound47s10p2i8 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조의10제2항제9호. 자동차안전ㆍ하자심의위원회 위원의 결격사유 등 중 ‘2년 이내’. -/
abbrev bound47s10p2i9 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조의10제2항제10호. 자동차안전ㆍ하자심의위원회 위원의 결격사유 등 중 ‘2년 이내’. -/
abbrev bound47s10p2i10 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조의11제2항. 자동차안전ㆍ하자심의위원회의 심의결과에 대한 재심의 중 ‘3분의 2 이상’. -/
abbrev ratio47s11p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제47조의11제2항. 자동차안전ㆍ하자심의위원회의 심의결과에 대한 재심의 중 ‘3분의 2 이상’. -/
abbrev ratio47s11p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제51조의4제1항. 이륜자동차검사대행자 등의 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제51조의4제1항. 이륜자동차검사대행자 등의 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound51s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제51조의5제2항. 이륜자동차검사 기술인력의 직무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제54조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제2항. 결격사유 중 ‘3개월 이내’. -/
abbrev bound54p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제57조의2제1항. 폐차 수집ㆍ알선 등의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제1항제1호. 자동차관리사업자 등의 고지 및 관리의 의무 등 중 ‘120일 이내’. -/
abbrev bound58p1i1 (days : Nat) : Prop :=
  days ≤ 120

/-- 제58조의3제3항. 자동차관리사업자의 손해배상책임 중 ‘1년 이내’. -/
abbrev bound58s3p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조의6제1항. 매매 계약의 해제 등 중 ‘30일 이내’. -/
abbrev bound58s6p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제58조의6제1항. 매매 계약의 해제 등 중 ‘90일 이내’. -/
abbrev bound58s6p1n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제59조제1항. 매매용 자동차의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조제3항. 자동차관리사업자의 수수료 등 중 ‘30일 이내’. -/
abbrev bound65p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제66조제1항. 사업의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제66조제1항. 사업의 취소ㆍ정지 중 ‘6개월 이내’. -/
abbrev bound66p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제66조제1항제2호. 사업의 취소ㆍ정지 중 ‘6개월 이내’. -/
abbrev bound66p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제66조제1항제2호. 사업의 취소ㆍ정지 중 ‘1년 이상’. -/
abbrev bound66p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제66조제2항. 사업의 취소ㆍ정지 중 ‘6개월 이내’. -/
abbrev bound66p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제66조제4항. 사업의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제66조제4항. 사업의 취소ㆍ정지 중 ‘6개월 이내’. -/
abbrev bound66p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제66조제5항. 사업의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p5 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제66조제5항. 사업의 취소ㆍ정지 중 ‘6개월 이내’. -/
abbrev bound66p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제66조제5항제3호. 사업의 취소ㆍ정지 중 ‘6개월 이내’. -/
abbrev bound66p5i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제66조제5항제3호. 사업의 취소ㆍ정지 중 ‘1년 이상’. -/
abbrev bound66p5i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제67조제3항. 사업자단체의 설립 중 ‘5분의 1 이상’. -/
abbrev ratio67p3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제67조제3항. 사업자단체의 설립 중 ‘3분의 1 이상’. -/
abbrev ratio67p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제68조의3제2항. 국제조화 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems68s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제68조의4제4항. 전담기관의 지정 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem68s4p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조의7제1항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem68s7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조의9제2항. 자동차서비스복합단지 개발에 관한 국가 기본계획 수립 중 각 호의 결합(모두). -/
abbrev allItems68s9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제68조의11제5호. 자동차서비스복합단지 개발사업의 시행자 중 ‘3분의 2 이상’. -/
abbrev ratio68s11i5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제68조의15제2항. 공제조합의 운영위원회 중 ‘25명 이내’. -/
abbrev bound68s15p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제68조의16제1항. 운영위원회 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem68s16p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제68조의20제1항. 공제조합의 지분 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68s20p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제68조의23. 공제조합 임직원에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68s23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조의3제2항. 자동차정비 전문인력의 육성 및 관리 중 각 호의 결합(모두). -/
abbrev allItems69s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제69조의4제2항. 자동차 인터넷 표시ㆍ광고의 모니터링 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation69s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제69조의4제3항. 자동차 인터넷 표시ㆍ광고의 모니터링 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation69s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제73조제1항. 위반행위에 대한 금지조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제74조제1항. 과징금의 부과 중 ‘1천만원 이하’(원 단위). -/
abbrev amount74p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제74조제1항. 과징금의 부과 중 ‘5천만원 이하’(원 단위). -/
abbrev amount74p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제74조제2항. 과징금의 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제74조제3항. 과징금의 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p3 (item1 item2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item5 ∨ item6

/-- 제75조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 item3 item3s2 item3s3 item3s4 item4 item5 item5s2 item5s3 item5s4 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6 ∨ item6s2 ∨ item7

/-- 제77조의2. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s2 (item1 item2 item2s2 item2s3 item2s4 item2s5 item2s6 item2s7 item3 item3s2 item3s3 item3s4 item4 item5 item6 item7 item7s2 item7s3 item7s4 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item2s5 ∨ item2s6 ∨ item2s7 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item9

/-- 제78조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem78 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조. 벌칙 중 ‘10년 이하’. -/
abbrev bound78 (years : Nat) : Prop :=
  years ≤ 10

/-- 제78조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount78 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제78조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem78s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조의2. 벌칙 중 ‘5년 이하’. -/
abbrev bound78s2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제78조의2. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount78s2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제79조. 벌칙 중 ‘3년 이하’. -/
abbrev bound79 (years : Nat) : Prop :=
  years ≤ 3

/-- 제79조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount79 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제80조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem80 (item1 item2 item3 item4 item4s2 item4s3 item5 item5s2 item5s3 item5s4 item6 item7 item7s2 item8 item8s2 item9 item9s2 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item8s2 ∨ item9 ∨ item9s2 ∨ item10

/-- 제80조. 벌칙 중 ‘2년 이하’. -/
abbrev bound80 (years : Nat) : Prop :=
  years ≤ 2

/-- 제80조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount80 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제81조. 벌칙 중 ‘1년 이하’. -/
abbrev bound81 (years : Nat) : Prop :=
  years ≤ 1

/-- 제81조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount81 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제82조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem82 (item1s2 item2 item2s2 item3 item4 item4s2 item5 item5s2 item5s3 item5s4 item5s5 item6 item7 item8 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item5s5 ∨ item6 ∨ item7 ∨ item8

/-- 제82조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount82 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제83조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare83 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제84조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제84조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount84p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제84조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p2 (item1s2 item1s3 item2s2 item2s3 item3 item3s2 item4 item4s2 item4s3 item4s4 item5 item6 item7 : Prop) : Prop :=
  item1s2 ∨ item1s3 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5 ∨ item6 ∨ item7

/-- 제84조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount84p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제84조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p3 (item1 item2 item3 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제84조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount84p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제84조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount84p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제84조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p5 (item2 item2s2 item3 item6s2 item7s2 item8 item9 item10 : Prop) : Prop :=
  item2 ∨ item2s2 ∨ item3 ∨ item6s2 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10

/-- 제84조제5항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount84p5 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제85조제2항. 통칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제85조제2항제1호. 통칙 중 ‘1년 이내’. -/
abbrev bound85p2i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제87조제1항. 범칙금의 납부 중 ‘10일 이내’. -/
abbrev bound87p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제87조제1항. 범칙금의 납부 중 ‘5일 이내’. -/
abbrev bound87p1n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제88조제2항. 통고처분의 효과 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.MotorVehicles
