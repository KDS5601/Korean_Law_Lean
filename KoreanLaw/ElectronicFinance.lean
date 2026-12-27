import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전자금융거래법 -/

namespace KoreanLaw.ElectronicFinance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전자금융거래» : LegalTerm .electronicFinance :=
  ⟨"전자금융거래", "제2조제1호", "“전자금융거래”라 함은 금융회사 또는 전자금융업자가 전자적 장치를 통하여 금융상품 및 서비스를 제공(이하 “전자금융업무”라 한다)하고, 이용자가 금융회사 또는 전자금융업자의 종사자와 직접 대면하거나 의사소통을 하지 아니하고 자동화된 방식으로 이를 이용하는 거래를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전자지급거래» : LegalTerm .electronicFinance :=
  ⟨"전자지급거래", "제2조제2호", "“전자지급거래”라 함은 자금을 주는 자(이하 “지급인”이라 한다)가 금융회사 또는 전자금융업자로 하여금 전자지급수단을 이용하여 자금을 받는 자(이하 “수취인”이라 한다)에게 자금을 이동하게 하는 전자금융거래를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«금융회사» : LegalTerm .electronicFinance :=
  ⟨"금융회사", "제2조제3호", "“금융회사”란 다음 각 목의 어느 하나에 해당하는 기관이나 단체 또는 사업자를 말한다.\n가. 「금융위원회의 설치 등에 관한 법률」 제38조제1호부터 제5호까지, 제7호 및 제8호에 해당하는 기관\n나. 「여신전문금융업법」에 따른 여신전문금융회사\n다. 「우체국예금ㆍ보험에 관한 법률」에 따른 체신관서\n라. 「새마을금고법」에 따른 새마을금고 및 새마을금고중앙회\n마. 그 밖에 법률의 규정에 따라 금융업 및 금융 관련 업무를 행하는 기관이나 단체 또는 사업자로서 대통령령이 정하는 자"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전자금융업자» : LegalTerm .electronicFinance :=
  ⟨"전자금융업자", "제2조제4호", "“전자금융업자”라 함은 제28조의 규정에 따라 허가를 받거나 등록을 한 자(금융회사는 제외한다)를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전자금융보조업자» : LegalTerm .electronicFinance :=
  ⟨"전자금융보조업자", "제2조제5호", "“전자금융보조업자”라 함은 금융회사 또는 전자금융업자를 위하여 전자금융거래를 보조하거나 그 일부를 대행하는 업무를 행하는 자 또는 결제중계시스템의 운영자로서 「금융위원회의 설치 등에 관한 법률」제3조에 따른 금융위원회(이하 “금융위원회”라 한다)가 정하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«결제중계시스템» : LegalTerm .electronicFinance :=
  ⟨"결제중계시스템", "제2조제6호", "“결제중계시스템”이라 함은 금융회사와 전자금융업자 사이에 전자금융거래정보를 전달하여 자금정산 및 결제에 관한 업무를 수행하는 금융정보처리운영체계를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .electronicFinance :=
  ⟨"이용자", "제2조제7호", "“이용자”라 함은 전자금융거래를 위하여 금융회사 또는 전자금융업자와 체결한 계약(이하 “전자금융거래계약”이라 한다)에 따라 전자금융거래를 이용하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«전자적 장치» : LegalTerm .electronicFinance :=
  ⟨"전자적 장치", "제2조제8호", "“전자적 장치”라 함은 전자금융거래정보를 전자적 방법으로 전송하거나 처리하는데 이용되는 장치로서 현금자동지급기, 자동입출금기, 지급용단말기, 컴퓨터, 전화기 그 밖에 전자적 방법으로 정보를 전송하거나 처리하는 장치를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전자문서» : LegalTerm .electronicFinance :=
  ⟨"전자문서", "제2조제9호", "“전자문서”라 함은 「전자문서 및 전자거래 기본법」 제2조제1호에 따른 작성, 송신ㆍ수신 또는 저장된 정보를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«접근매체» : LegalTerm .electronicFinance :=
  ⟨"접근매체", "제2조제10호", "“접근매체”라 함은 전자금융거래에 있어서 거래지시를 하거나 이용자 및 거래내용의 진실성과 정확성을 확보하기 위하여 사용되는 다음 각 목의 어느 하나에 해당하는 수단 또는 정보를 말한다.\n가. 전자식 카드 및 이에 준하는 전자적 정보\n나. 「전자서명법」 제2조제3호에 따른 전자서명생성정보 및 같은 조 제6호에 따른 인증서\n다. 금융회사 또는 전자금융업자에 등록된 이용자번호\n라. 이용자의 생체정보\n마. 가목 또는 나목의 수단이나 정보를 사용하는데 필요한 비밀번호"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«전자지급수단» : LegalTerm .electronicFinance :=
  ⟨"전자지급수단", "제2조제11호", "“전자지급수단”이라 함은 전자자금이체, 직불전자지급수단, 선불전자지급수단, 전자화폐, 신용카드, 전자채권 그 밖에 전자적 방법에 따른 지급수단을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«전자자금이체» : LegalTerm .electronicFinance :=
  ⟨"전자자금이체", "제2조제12호", "“전자자금이체”라 함은 지급인과 수취인 사이에 자금을 지급할 목적으로 금융회사 또는 전자금융업자에 개설된 계좌(금융회사에 연결된 계좌에 한한다. 이하 같다)에서 다른 계좌로 전자적 장치에 의하여 다음 각 목의 어느 하나에 해당하는 방법으로 자금을 이체하는 것을 말한다.\n가. 금융회사 또는 전자금융업자에 대한 지급인의 지급지시\n나. 금융회사 또는 전자금융업자에 대한 수취인의 추심지시(이하 “추심이체”라 한다)"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«직불전자지급수단» : LegalTerm .electronicFinance :=
  ⟨"직불전자지급수단", "제2조제13호", "“직불전자지급수단”이라 함은 이용자와 가맹점간에 전자적 방법에 따라 금융회사의 계좌에서 자금을 이체하는 등의 방법으로 재화 또는 용역의 제공과 그 대가의 지급을 동시에 이행할 수 있도록 금융회사 또는 전자금융업자가 발행한 증표(자금을 융통받을 수 있는 증표를 제외한다) 또는 그 증표에 관한 정보를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«선불전자지급수단» : LegalTerm .electronicFinance :=
  ⟨"선불전자지급수단", "제2조제14호", "“선불전자지급수단”이라 함은 이전 가능한 금전적 가치가 전자적 방법으로 저장되어 발행된 증표(전자적 방법으로 변환되어 저장된 증표를 포함한다) 또는 그 증표에 관한 정보로서 발행인(대통령령으로 정하는 특수관계인을 포함한다) 외의 제3자로부터 재화 또는 용역을 구입하고 그 대가를 지급하는데 사용되는 것을 말한다. 다만, 전자화폐를 제외한다.\n가. 삭제\n나. 삭제"⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«전자화폐» : LegalTerm .electronicFinance :=
  ⟨"전자화폐", "제2조제15호", "“전자화폐”라 함은 이전 가능한 금전적 가치가 전자적 방법으로 저장되어 발행된 증표 또는 그 증표에 관한 정보로서 다음 각 목의 요건을 모두 갖춘 것을 말한다.\n가. 대통령령이 정하는 기준 이상의 지역 및 가맹점에서 이용될 것\n나. 제14호 가목의 요건을 충족할 것\n다. 구입할 수 있는 재화 또는 용역의 범위가 5개 이상으로서 대통령령이 정하는 업종 수 이상일 것\n라. 현금 또는 예금과 동일한 가치로 교환되어 발행될 것\n마. 발행자에 의하여 현금 또는 예금으로 교환이 보장될 것"⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«전자채권» : LegalTerm .electronicFinance :=
  ⟨"전자채권", "제2조제16호", "“전자채권”이라 함은 다음 각 목의 요건을 갖춘 전자문서에 기재된 채권자의 금전채권을 말한다.\n가. 채무자가 채권자를 지정할 것\n나. 전자채권에 채무의 내용이 기재되어 있을 것\n다. 「전자서명법」 제2조제2호에 따른 전자서명(서명자의 실지명의를 확인할 수 있는 것을 말한다)이 있을 것\n라. 금융회사를 거쳐 제29조제1항의 규정에 따른 전자채권관리기관(이하 “전자채권관리기관”이라 한다)에 등록될 것\n마. 채무자가 채권자에게 가목 내지 다목의 요건을 모두 갖춘 전자문서를 「전자문서 및 전자거래 기본법」 제6조제1항에 따라 송신하고 채권자가 이를 같은 법 제6조제2항의 규정에 따라 수신할 것"⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«거래지시» : LegalTerm .electronicFinance :=
  ⟨"거래지시", "제2조제17호", "“거래지시”라 함은 이용자가 전자금융거래계약에 따라 금융회사 또는 전자금융업자에게 전자금융거래의 처리를 지시하는 것을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«오류» : LegalTerm .electronicFinance :=
  ⟨"오류", "제2조제18호", "“오류”라 함은 이용자의 고의 또는 과실 없이 전자금융거래가 전자금융거래계약 또는 이용자의 거래지시에 따라 이행되지 아니한 경우를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«전자지급결제대행» : LegalTerm .electronicFinance :=
  ⟨"전자지급결제대행", "제2조제19호", "“전자지급결제대행”이란 제3자 사이에서 이루어지는 재화의 공급 또는 용역의 제공에 대한 대가의 지급이 전자지급수단으로 이루어지는 경우에 그 대가를 수수하고 정산을 대행하는 것을 말한다. 다만, 「전자상거래 등에서의 소비자보호에 관한 법률」에 따른 통신판매중개 등 다른 업무를 영위하는 과정에서 부수적으로 대가를 수수하고 정산을 대행하는 경우는 제외한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«가맹점» : LegalTerm .electronicFinance :=
  ⟨"가맹점", "제2조제20호", "“가맹점”이란 다음 각 목의 자를 말한다.\n가. 금융회사 또는 전자금융업자와의 계약에 따라 직불전자지급수단이나 선불전자지급수단 또는 전자화폐에 의한 거래에 있어서 이용자에게 재화 또는 용역을 제공하는 자\n나. 금융회사 또는 전자금융업자와의 계약에 따라 이용자에게 재화 또는 용역을 제공하는 자를 위하여 직불전자지급수단이나 선불전자지급수단 또는 전자화폐에 의한 거래를 대행하는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«전자금융기반시설» : LegalTerm .electronicFinance :=
  ⟨"전자금융기반시설", "제2조제21호", "“전자금융기반시설”이란 전자금융거래에 이용되는 정보처리시스템 및 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«전자적 침해행위» : LegalTerm .electronicFinance :=
  ⟨"전자적 침해행위", "제2조제22호", "“전자적 침해행위”란 해킹, 컴퓨터 바이러스, 논리폭탄, 메일폭탄, 서비스 거부 또는 고출력 전자기파 등의 방법으로 전자금융기반시설을 공격하는 행위를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 거래내용의 확인 중 ‘2주 이내’. -/
abbrev bound7p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제8조제2항. 오류의 정정 등 중 ‘2주 이내’. -/
abbrev bound8p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제8조제3항. 오류의 정정 등 중 ‘2주 이내’. -/
abbrev bound8p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제9조제1항. 금융회사 또는 전자금융업자의 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 금융회사 또는 전자금융업자의 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 지급의 효력발생시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항. 선불전자지급수단의 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항제3호. 선불전자지급수단의 환급 중 ‘100분의 20 미만’. -/
abbrev ratio19p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 20 * base

/-- 제20조제1항. 전자채권양도의 대항요건 중 각 호의 결합(모두). -/
abbrev allItems20p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제21조제4항. 안전성의 확보의무 중 ‘매년’의 주기. -/
abbrev annual21p4 (years : Nat) : Prop :=
  years = 1

/-- 제21조의4. 전자적 침해행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 전자금융거래기록의 생성ㆍ보존 및 파기 중 ‘5년 이내’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제1항. 약관의 제정 및 변경 중 ‘10일 이내’. -/
abbrev bound25p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제25조의2제1항. 선불충전금의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제1항. 선불충전금의 보호 중 ‘100분의 50 이상’. -/
abbrev ratio25s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제25조의2제7항. 선불충전금의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조의4제1항. 정산대상금액의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의4제6항. 정산대상금액의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s4p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조. 전자금융거래정보의 제공 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 자본금 중 ‘50억원 이상’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제30조제2항. 자본금 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 자본금 중 ‘20억원 이상’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≥ 2000000000

/-- 제30조제3항제1호. 자본금 중 ‘30억원 이하’(원 단위). -/
abbrev amount30p3i1 (won : Nat) : Prop :=
  won ≤ 3000000000

/-- 제30조제3항제1호. 자본금 중 ‘3억원 이상’(원 단위). -/
abbrev amount30p3i1n2 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제30조제3항제2호. 자본금 중 ‘30억원 초과’(원 단위). -/
abbrev amount30p3i2 (won : Nat) : Prop :=
  won > 3000000000

/-- 제30조제3항제2호. 자본금 중 ‘300억원 이하’(원 단위). -/
abbrev amount30p3i2n2 (won : Nat) : Prop :=
  won ≤ 30000000000

/-- 제30조제3항제2호. 자본금 중 ‘5억원 이상’(원 단위). -/
abbrev amount30p3i2n3 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제30조제3항제3호. 자본금 중 ‘10억원 이상’(원 단위). -/
abbrev amount30p3i3 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제31조제1항. 허가 및 등록의 요건 중 각 호의 결합(모두). -/
abbrev allItems31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제32조. 허가와 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제33조의3. 변경허가ㆍ변경등록 중 ‘15일 이내’. -/
abbrev bound33s3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제37조제3항. 가맹점의 준수사항 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제2항. 가맹점의 모집 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제6항. 감독 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 허가와 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제43조제1항제4호. 허가와 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound43p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제43조제2항. 허가와 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제1항. 합병ㆍ해산ㆍ폐업 등의 인가 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제1항. 과징금 중 ‘50억원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제46조제2항. 과징금 중 ‘5천만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조제2항. 전자금융거래 통계조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation47p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제49조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제49조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제49조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제49조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제4항. 벌칙 중 ‘5년 이하’. -/
abbrev bound49p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p5 (item5 item6 item6s2 item7 item8 item9 item9s2 item10 : Prop) : Prop :=
  item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10

/-- 제49조제5항. 벌칙 중 ‘3년 이하’. -/
abbrev bound49p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제5항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount49p5 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제49조제6항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p6 (item3 item4 item5 item6 : Prop) : Prop :=
  item3 ∨ item4 ∨ item5 ∨ item6

/-- 제49조제6항. 벌칙 중 ‘1년 이하’. -/
abbrev bound49p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제6항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p6 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제50조제2항. 양벌규정 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제51조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제51조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제51조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제51조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item12

/-- 제51조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51p3 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ElectronicFinance
