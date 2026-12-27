import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인터넷 멀티미디어 방송사업법 -/

namespace KoreanLaw.InternetBroadcasting

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인터넷 멀티미디어 방송» : LegalTerm .internetBroadcasting :=
  ⟨"인터넷 멀티미디어 방송", "제2조제1호", "“인터넷 멀티미디어 방송”이란 광대역통합정보통신망등(자가 소유 또는 임차 여부를 불문하고, 「전파법」제10조제1항제1호에 따라 기간통신사업을 영위하기 위하여 할당받은 주파수를 이용하는 서비스에 사용되는 전기통신회선설비는 제외한다)을 이용하여 양방향성을 가진 인터넷 프로토콜 방식으로 일정한 서비스 품질이 보장되는 가운데 텔레비전 수상기 등을 통하여 이용자에게 실시간 방송프로그램을 포함하여 데이터ㆍ영상ㆍ음성ㆍ음향 및 전자상거래 등의 콘텐츠를 복합적으로 제공하는 방송을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«광대역통합정보통신망등» : LegalTerm .internetBroadcasting :=
  ⟨"광대역통합정보통신망등", "제2조제2호", "“광대역통합정보통신망등”이란 「지능정보화 기본법」 제2조제9호에 따른 초연결지능정보통신망과 「전기통신사업법」 제2조제3호에 따른 전기통신회선설비를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«실시간 방송프로그램» : LegalTerm .internetBroadcasting :=
  ⟨"실시간 방송프로그램", "제2조제3호", "“실시간 방송프로그램”이란 인터넷 멀티미디어 방송 콘텐츠사업자 또는 「방송법」 제2조제3호에 따른 방송사업자가 편성하여 송신 또는 제공하는 방송프로그램으로서 그 내용과 편성에 변경을 가하지 아니하고 동시에 제공하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«인터넷 멀티미디어 방송사업» : LegalTerm .internetBroadcasting :=
  ⟨"인터넷 멀티미디어 방송사업", "제2조제4호", "“인터넷 멀티미디어 방송사업”이란 다음 각 목의 사업을 말한다.\n가. 인터넷 멀티미디어 방송 제공사업 : 인터넷 멀티미디어 방송에 제공하기 위하여 제18조제1항에 따라 콘텐츠를 공급받은 인터넷 멀티미디어 방송 제공사업자가 해당 콘텐츠를 이용자에게 제공하는 사업\n나. 인터넷 멀티미디어 방송 콘텐츠사업 : 인터넷 멀티미디어 방송 제공사업자에게 인터넷 멀티미디어 콘텐츠를 공급하는 사업"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«인터넷 멀티미디어 방송사업자» : LegalTerm .internetBroadcasting :=
  ⟨"인터넷 멀티미디어 방송사업자", "제2조제5호", "“인터넷 멀티미디어 방송사업자”란 다음 각 목의 사업자를 말한다.\n가. 인터넷 멀티미디어 방송 제공사업자 : 인터넷 멀티미디어 방송 제공사업을 하기 위하여 제4조제1항에 따른 허가를 받은 자\n나. 인터넷 멀티미디어 방송 콘텐츠사업자 : 인터넷 멀티미디어 방송 콘텐츠사업을 하기 위하여 제18조제2항에 따라 신고ㆍ등록하거나 승인을 받은 자"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제6항. 특별한 결격사유가 없을 때 방송미디어통신위원회의 허가 기한. -/
abbrev permitTime (specialDisqualification : Prop) (months : Nat) : Prop :=
  ¬specialDisqualification → months ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제6항. 인터넷 멀티미디어 방송 제공사업의 허가 등 중 ‘3개월 이내’. -/
abbrev bound4p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제3항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 외국인의 주식소유 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항제3호. 외국인의 주식소유 제한 등 중 ‘100분의 15 이상’. -/
abbrev ratio9p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제9조제1항제3호. 외국인의 주식소유 제한 등 중 ‘100분의 1 미만’. -/
abbrev ratio9p1i3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 1 * base

/-- 제9조제2항. 외국인의 주식소유 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 초과소유 주주 등에 관한 제한 등 중 ‘6개월 이내’. -/
abbrev bound10p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 변경허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 시장점유율 제한 등 중 ‘6개월 이내’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제2항. 이용약관의 신고 등 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제15조제3항. 이용약관의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제2항. 인터넷 멀티미디어 방송 서비스의 품질 평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제17조제2항. 금지행위 중 ‘5억원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제17조제2항. 금지행위 중 ‘100분의 2 이하’. -/
abbrev ratio17p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 2 * base

/-- 제24조제1항. 허가취소 및 사업정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 허가취소 및 사업정지 중 ‘1년 이내’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제1항제2호. 허가취소 및 사업정지 중 ‘1년 이내’. -/
abbrev bound24p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제1항제2호. 허가취소 및 사업정지 중 ‘1년 이상’. -/
abbrev bound24p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제1항. 과징금 중 ‘100분의 3 이하’. -/
abbrev ratio25p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제26조제1항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item1s2 item2 item3 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제28조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InternetBroadcasting
