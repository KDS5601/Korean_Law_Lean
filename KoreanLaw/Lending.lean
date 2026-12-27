import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대부업 등의 등록 및 금융이용자 보호에 관한 법률 -/

namespace KoreanLaw.Lending

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대부업» : LegalTerm .lending :=
  ⟨"대부업", "제2조제1호", "\"대부업\"이란 이익을 얻을 목적으로 계속적이거나 반복적으로 금전을 대부(어음할인ㆍ양도담보, 그 밖에 이와 비슷한 방법을 통한 금전의 교부를 포함한다. 이하 \"대부\"라 한다)하는 것을 업(業)으로 하거나, 이익을 얻을 목적으로 계속적이거나 반복적으로 다음 각 목의 어느 하나에 해당하는 자로부터 대부계약에 따른 채권을 양도받아 이를 추심(이하 \"대부채권매입추심\"이라 한다)하는 것을 업으로 하는 것을 말한다. 다만, 대부의 성격 등을 고려하여 대통령령으로 정하는 경우는 제외한다.\n가. 제3조에 따라 대부업의 등록을 한 자(이하 \"대부업자\"라 한다)\n나. 여신금융기관"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대부중개업» : LegalTerm .lending :=
  ⟨"대부중개업", "제2조제2호", "\"대부중개업\"이란 이익을 얻을 목적으로 계속적이거나 반복적으로 금전의 대부를 실질적으로 알선하거나 중개하는 것을 업으로 하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대부중개업자» : LegalTerm .lending :=
  ⟨"대부중개업자", "제2조제3호", "\"대부중개업자\"란 제3조에 따라 대부중개업의 등록을 한 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«여신금융기관» : LegalTerm .lending :=
  ⟨"여신금융기관", "제2조제4호", "\"여신금융기관\"이란 대통령령으로 정하는 법령에 따라 인가 또는 허가 등을 받아 대부업을 하는 금융기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«대주주» : LegalTerm .lending :=
  ⟨"대주주", "제2조제5호", "\"대주주\"란 다음 각 목의 어느 하나에 해당하는 주주를 말한다.\n가. 최대주주: 대부업자 또는 대부중개업자(이하 \"대부업자등\"이라 한다)의 의결권 있는 발행주식 총수 또는 출자지분을 기준으로 본인 및 그와 대통령령으로 정하는 특수한 관계에 있는 자(이하 \"특수관계인\"이라 한다)가 누구의 명의로 하든지 자기의 계산으로 소유하는 주식 또는 출자지분을 합하여 그 수가 가장 많은 경우의 그 본인\n나. 주요주주: 다음의 어느 하나에 해당하는 자\n1) 누구의 명의로 하든지 자기의 계산으로 대부업자등의 의결권 있는 발행주식 총수 또는 출자지분의 100분의 10 이상의 주식 또는 출자지분을 소유하는 자\n2) 임원의 임면 등의 방법으로 대부업자등의 주요 경영사항에 대하여 사실상의 영향력을 행사하는 주주 또는 출자자로서 대통령령으로 정하는 자"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«자기자본» : LegalTerm .lending :=
  ⟨"자기자본", "제2조제6호", "\"자기자본\"이란 납입자본금ㆍ자본잉여금 및 이익잉여금 등의 합계액으로서 대통령령으로 정하는 금액을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«불법사금융업자» : LegalTerm .lending :=
  ⟨"불법사금융업자", "제2조제7호", "\"불법사금융업자\"란 제3조에 따른 대부업의 등록 또는 제3조의2에 따른 등록갱신을 하지 아니하고 사실상 대부업을 영위하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«불법사금융중개업자» : LegalTerm .lending :=
  ⟨"불법사금융중개업자", "제2조제8호", "\"불법사금융중개업자\"란 제3조에 따른 대부중개업의 등록 또는 제3조의2에 따른 등록갱신을 하지 아니하고 사실상 대부중개업을 영위하는 자를 말한다."⟩

/-- 제15조의2제1항. 설치 선언. -/
def «설치».«대부업정책협의회» : Institution .lending :=
  ⟨"대부업정책협의회", "제15조의2제1항", .required, "대부업등 관련 정책을 종합적인 관점에서 일관성 있게 수립ㆍ추진하고, 관계 행정기관 간의 협의가 필요한 사항을 효율적으로 협의ㆍ조정하기 위하여 금융위원회에 대부업정책협의회를 둔다."⟩

/-- 제15조의2제2항. 설치 선언. -/
def «설치».«대부업정책실무협의회» : Institution .lending :=
  ⟨"대부업정책실무협의회", "제15조의2제2항", .optional, "대부업정책협의회는 회의의 효율적 운영을 위하여 대부업정책실무협의회를 둘 수 있다."⟩

/-- 제15조의2제3항. 설치 선언. -/
def «설치».«대부업관계기관협의회» : Institution .lending :=
  ⟨"대부업관계기관협의회", "제15조의2제3항", .required, "대부업등 관련 업무의 효율적 수행과 위법행위의 효과적 예방ㆍ단속에 관한 사항을 협의하기 위하여 시ㆍ도에 대부업관계기관협의회를 둔다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«분쟁조정위원회» : Institution .lending :=
  ⟨"분쟁조정위원회", "제18조제1항", .required, "시ㆍ도지사에게 등록된 대부업자등과 거래상대방 간의 분쟁을 해결하기 위하여 해당 영업소를 관할하는 시ㆍ도지사 소속으로 분쟁조정위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제3조제4항제1호. 등록 등 중 ‘30일 이내’. -/
abbrev bound3p4i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조제1항. 임원 등의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제5조제1항. 변경등록 등 중 ‘15일 이내’. -/
abbrev bound5p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제6조의2제3항. 중요 사항의 자필 기재 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제1항. 대부계약의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2제1항제4호. 대부계약의 효력 중 ‘3배 이상’. -/
abbrev bound8s2p1i4 (multiple : Nat) : Prop :=
  multiple ≥ 3

/-- 제8조의2제2항. 대부계약의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 대부조건의 게시와 광고 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제3항. 대부조건의 게시와 광고 중 각 호의 결합(모두). -/
abbrev allItems9p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조의5제1항. 고용 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의7제2항. 대부업 이용자 보호기준 중 ‘1명 이상’. -/
abbrev bound9s7p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조제6항. 대주주와의 거래제한 등 중 ‘1개월 이내’. -/
abbrev bound10p6 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제1항. 영업정지 및 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 영업정지 및 등록취소 등 중 ‘1년 이내’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제2항. 영업정지 및 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제13조제6항. 영업정지 및 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조. 등록취소 등에 따른 거래의 종결 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의4제3항. 과징금의 납부기한 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s4p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항. 대부업자의 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조의2제1항. 행정처분 사실 등의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제1항제1호. 행정처분 사실 등의 공개 중 ‘5년 이내’. -/
abbrev bound16s2p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조의2제1항제2호. 행정처분 사실 등의 공개 중 ‘5년 이내’. -/
abbrev bound16s2p1i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조의4제2항. 정관 중 각 호의 결합(모두). -/
abbrev allItems18s4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제18조의10제1항. 협회에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조의10제2항. 협회에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조의10제3항. 협회에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s10p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제18조의10제5항. 협회에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s10p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의12제1항. 처분 또는 조치에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound18s12p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조의12제2항. 처분 또는 조치에 대한 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound18s12p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제18조의12제2항. 처분 또는 조치에 대한 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound18s12p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제19조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제19조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제19조제2항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제19조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound19p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제19조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount19p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제19조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제19조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound19p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare20 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제21조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item10s2 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12

/-- 제21조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제21조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item4 item5 item6 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item9 ∨ item10

/-- 제21조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Lending
