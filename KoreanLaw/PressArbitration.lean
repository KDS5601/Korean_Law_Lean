import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 언론중재 및 피해구제 등에 관한 법률 -/

namespace KoreanLaw.PressArbitration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«언론» : LegalTerm .pressArbitration :=
  ⟨"언론", "제2조제1호", "\"언론\"이란 방송, 신문, 잡지 등 정기간행물, 뉴스통신 및 인터넷신문을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«방송» : LegalTerm .pressArbitration :=
  ⟨"방송", "제2조제2호", "\"방송\"이란 「방송법」 제2조제1호에 따른 텔레비전방송, 라디오방송, 데이터방송 및 이동멀티미디어방송을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«방송사업자» : LegalTerm .pressArbitration :=
  ⟨"방송사업자", "제2조제3호", "\"방송사업자\"란 「방송법」 제2조제3호에 따른 지상파방송사업자, 종합유선방송사업자, 위성방송사업자 및 방송채널사용사업자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«신문» : LegalTerm .pressArbitration :=
  ⟨"신문", "제2조제4호", "\"신문\"이란 「신문 등의 진흥에 관한 법률」 제2조제1호에 따른 신문을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«신문사업자» : LegalTerm .pressArbitration :=
  ⟨"신문사업자", "제2조제5호", "\"신문사업자\"란 「신문 등의 진흥에 관한 법률」 제2조제3호에 따른 신문사업자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«잡지 등 정기간행물» : LegalTerm .pressArbitration :=
  ⟨"잡지 등 정기간행물", "제2조제6호", "\"잡지 등 정기간행물\"이란 「잡지 등 정기간행물의 진흥에 관한 법률」 제2조제1호가목 및 라목에 따른 잡지 및 기타간행물을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«잡지 등 정기간행물사업자» : LegalTerm .pressArbitration :=
  ⟨"잡지 등 정기간행물사업자", "제2조제7호", "\"잡지 등 정기간행물사업자\"란 「잡지 등 정기간행물의 진흥에 관한 법률」 제2조제2호에 따른 정기간행물사업자 중 잡지 또는 기타간행물을 발행하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«뉴스통신» : LegalTerm .pressArbitration :=
  ⟨"뉴스통신", "제2조제8호", "\"뉴스통신\"이란 「뉴스통신 진흥에 관한 법률」 제2조제1호에 따른 뉴스통신을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«뉴스통신사업자» : LegalTerm .pressArbitration :=
  ⟨"뉴스통신사업자", "제2조제9호", "\"뉴스통신사업자\"란 「뉴스통신 진흥에 관한 법률」 제2조제3호에 따른 뉴스통신사업자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«인터넷신문» : LegalTerm .pressArbitration :=
  ⟨"인터넷신문", "제2조제10호", "\"인터넷신문\"이란 「신문 등의 진흥에 관한 법률」 제2조제2호에 따른 인터넷신문을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«인터넷신문사업자» : LegalTerm .pressArbitration :=
  ⟨"인터넷신문사업자", "제2조제11호", "\"인터넷신문사업자\"란 「신문 등의 진흥에 관한 법률」 제2조제4호에 따른 인터넷신문사업자를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«언론사» : LegalTerm .pressArbitration :=
  ⟨"언론사", "제2조제12호", "\"언론사\"란 방송사업자, 신문사업자, 잡지 등 정기간행물사업자, 뉴스통신사업자 및 인터넷신문사업자를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«언론사등의 대표자» : LegalTerm .pressArbitration :=
  ⟨"언론사등의 대표자", "제2조제13호", "\"언론사등의 대표자\"란 제14조제1항에 따른 언론사등의 경영에 관하여 법률상 대표권이 있는 자 또는 그와 같은 지위에 있는 자를 말한다. 다만, 외국 신문 또는 외국 잡지 등 정기간행물로서 국내에 지사 또는 지국이 있는 경우에는 「신문 등의 진흥에 관한 법률」 제28조에 따라 등록을 한 자 또는 「잡지 등 정기간행물의 진흥에 관한 법률」 제29조에 따라 등록을 한 자를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«사실적 주장» : LegalTerm .pressArbitration :=
  ⟨"사실적 주장", "제2조제14호", "\"사실적 주장\"이란 증거에 의하여 그 존재 여부를 판단할 수 있는 사실관계에 관한 주장을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«언론보도» : LegalTerm .pressArbitration :=
  ⟨"언론보도", "제2조제15호", "\"언론보도\"란 언론의 사실적 주장에 관한 보도를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«정정보도» : LegalTerm .pressArbitration :=
  ⟨"정정보도", "제2조제16호", "\"정정보도\"란 언론의 보도 내용의 전부 또는 일부가 진실하지 아니한 경우 이를 진실에 부합되게 고쳐서 보도하는 것을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«반론보도» : LegalTerm .pressArbitration :=
  ⟨"반론보도", "제2조제17호", "\"반론보도\"란 언론의 보도 내용의 진실 여부와 관계없이 그와 대립되는 반박적 주장을 보도하는 것을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«인터넷뉴스서비스» : LegalTerm .pressArbitration :=
  ⟨"인터넷뉴스서비스", "제2조제18호", "\"인터넷뉴스서비스\"란 언론의 기사를 인터넷을 통하여 계속적으로 제공하거나 매개하는 전자간행물을 말한다. 다만, 인터넷신문 및 인터넷 멀티미디어 방송, 그 밖에 대통령령으로 정하는 것은 제외한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«인터넷뉴스서비스사업자» : LegalTerm .pressArbitration :=
  ⟨"인터넷뉴스서비스사업자", "제2조제19호", "\"인터넷뉴스서비스사업자\"란 제18호에 따른 전자간행물을 경영하는 자를 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«인터넷 멀티미디어 방송» : LegalTerm .pressArbitration :=
  ⟨"인터넷 멀티미디어 방송", "제2조제20호", "\"인터넷 멀티미디어 방송\"이란 「인터넷 멀티미디어 방송사업법」 제2조제1호에 따른 인터넷 멀티미디어 방송을 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«인터넷 멀티미디어 방송사업자» : LegalTerm .pressArbitration :=
  ⟨"인터넷 멀티미디어 방송사업자", "제2조제21호", "\"인터넷 멀티미디어 방송사업자\"란 「인터넷 멀티미디어 방송사업법」 제2조제5호에 따른 인터넷 멀티미디어 방송사업자를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«언론중재위원회» : Institution .pressArbitration :=
  ⟨"언론중재위원회", "제7조제1항", .required, "언론등의 보도 또는 매개(이하 \"언론보도등\"이라 한다)로 인한 분쟁의 조정ㆍ중재 및 침해사항을 심의하기 위하여 언론중재위원회(이하 \"중재위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 언론등에 의한 피해구제의 원칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제3항. 사망자의 인격권 보호 중 ‘2명 이상’. -/
abbrev bound5s2p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조제5항. 고충처리인 중 ‘매년’의 주기. -/
abbrev annual6p5 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 언론중재위원회의 설치 중 ‘40명 이상 90명 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≥ 40 ∧ people ≤ 90

/-- 제7조제3항. 언론중재위원회의 설치 중 ‘5분의 1 이상’. -/
abbrev ratio7p3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제7조제3항제3호. 언론중재위원회의 설치 중 ‘10년 이상’. -/
abbrev bound7p3i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제4항. 언론중재위원회의 설치 중 ‘2명 이내’. -/
abbrev bound7p4 (people : Nat) : Prop :=
  people ≤ 2

/-- 제7조제4항. 언론중재위원회의 설치 중 ‘2명 이내’. -/
abbrev bound7p4n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제7조제9항. 언론중재위원회의 설치 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes7p9 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제8조제2항. 중재위원의 직무상 독립과 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제1항. 중재부 중 ‘5명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제10조제1항. 중재위원의 제척 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의2. 중재위원회의 활동 보고 중 ‘매년’의 주기. -/
abbrev annual11s2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 정정보도 청구의 요건 중 ‘3개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조제2항. 정정보도청구권의 행사 중 ‘3일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제15조제4항. 정정보도청구권의 행사 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제1항. 추후보도청구권 중 ‘3개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제3항. 조정신청 중 ‘14일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조제2항. 조정 중 ‘14일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조제4항. 조정 중 ‘3일 이내’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제22조제1항. 직권조정결정 중 ‘21일 이내’. -/
abbrev bound22p1 (days : Nat) : Prop :=
  days ≤ 21

/-- 제22조제3항. 직권조정결정 중 ‘7일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제23조. 조정에 의한 합의 등의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 재판 중 ‘3개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제5항. 시정권고 중 ‘7일 이내’. -/
abbrev bound32p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.PressArbitration
