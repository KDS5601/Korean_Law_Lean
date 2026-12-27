import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 통신비밀보호법 -/

namespace KoreanLaw.CommunicationsPrivacy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«통신» : LegalTerm .communicationsPrivacy :=
  ⟨"통신", "제2조제1호", "\"통신\"이라 함은 우편물 및 전기통신을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«우편물» : LegalTerm .communicationsPrivacy :=
  ⟨"우편물", "제2조제2호", "\"우편물\"이라 함은 우편법에 의한 통상우편물과 소포우편물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전기통신» : LegalTerm .communicationsPrivacy :=
  ⟨"전기통신", "제2조제3호", "\"전기통신\"이라 함은 전화ㆍ전자우편ㆍ회원제정보서비스ㆍ모사전송ㆍ무선호출 등과 같이 유선ㆍ무선ㆍ광선 및 기타의 전자적 방식에 의하여 모든 종류의 음향ㆍ문언ㆍ부호 또는 영상을 송신하거나 수신하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«당사자» : LegalTerm .communicationsPrivacy :=
  ⟨"당사자", "제2조제4호", "\"당사자\"라 함은 우편물의 발송인과 수취인, 전기통신의 송신인과 수신인을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«내국인» : LegalTerm .communicationsPrivacy :=
  ⟨"내국인", "제2조제5호", "\"내국인\"이라 함은 대한민국의 통치권이 사실상 행사되고 있는 지역에 주소 또는 거소를 두고 있는 대한민국 국민을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«검열» : LegalTerm .communicationsPrivacy :=
  ⟨"검열", "제2조제6호", "\"검열\"이라 함은 우편물에 대하여 당사자의 동의없이 이를 개봉하거나 기타의 방법으로 그 내용을 지득 또는 채록하거나 유치하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«감청» : LegalTerm .communicationsPrivacy :=
  ⟨"감청", "제2조제7호", "\"감청\"이라 함은 전기통신에 대하여 당사자의 동의없이 전자장치ㆍ기계장치등을 사용하여 통신의 음향ㆍ문언ㆍ부호ㆍ영상을 청취ㆍ공독하여 그 내용을 지득 또는 채록하거나 전기통신의 송ㆍ수신을 방해하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«감청설비» : LegalTerm .communicationsPrivacy :=
  ⟨"감청설비", "제2조제8호", "\"감청설비\"라 함은 대화 또는 전기통신의 감청에 사용될 수 있는 전자장치ㆍ기계장치 기타 설비를 말한다. 다만, 전기통신 기기ㆍ기구 또는 그 부품으로서 일반적으로 사용되는 것 및 청각교정을 위한 보청기 또는 이와 유사한 용도로 일반적으로 사용되는 것중에서, 대통령령이 정하는 것은 제외한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«불법감청설비탐지» : LegalTerm .communicationsPrivacy :=
  ⟨"불법감청설비탐지", "제2조제8호의2", "\"불법감청설비탐지\"라 함은 이 법의 규정에 의하지 아니하고 행하는 감청 또는 대화의 청취에 사용되는 설비를 탐지하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전자우편» : LegalTerm .communicationsPrivacy :=
  ⟨"전자우편", "제2조제9호", "\"전자우편\"이라 함은 컴퓨터 통신망을 통해서 메시지를 전송하는 것 또는 전송된 메시지를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«회원제정보서비스» : LegalTerm .communicationsPrivacy :=
  ⟨"회원제정보서비스", "제2조제10호", "\"회원제정보서비스\"라 함은 특정의 회원이나 계약자에게 제공하는 정보서비스 또는 그와 같은 네트워크의 방식을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«통신사실확인자료» : LegalTerm .communicationsPrivacy :=
  ⟨"통신사실확인자료", "제2조제11호", "\"통신사실확인자료\"라 함은 다음 각목의 어느 하나에 해당하는 전기통신사실에 관한 자료를 말한다.\n가. 가입자의 전기통신일시\n나. 전기통신개시ㆍ종료시간\n다. 발ㆍ착신 통신번호 등 상대방의 가입자번호\n라. 사용도수\n마. 컴퓨터통신 또는 인터넷의 사용자가 전기통신역무를 이용한 사실에 관한 컴퓨터통신 또는 인터넷의 로그기록자료\n바. 정보통신망에 접속된 정보통신기기의 위치를 확인할 수 있는 발신기지국의 위치추적자료\n사. 컴퓨터통신 또는 인터넷의 사용자가 정보통신망에 접속하기 위하여 사용하는 정보통신기기의 위치를 확인할 수 있는 접속지의 추적자료"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«단말기기 고유번호» : LegalTerm .communicationsPrivacy :=
  ⟨"단말기기 고유번호", "제2조제12호", "\"단말기기 고유번호\"라 함은 이동통신사업자와 이용계약이 체결된 개인의 이동전화 단말기기에 부여된 전자적 고유번호를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제5항. 긴급통신제한조치 중 ‘36시간 이내’. -/
abbrev bound8p5 (hours : Nat) : Prop :=
  hours ≤ 36

/-- 제8조제6항. 긴급통신제한조치 중 ‘7일 이내’. -/
abbrev bound8p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조제10항. 긴급통신제한조치 중 ‘36시간 이내’. -/
abbrev bound8p10 (hours : Nat) : Prop :=
  hours ≤ 36

/-- 제9조의2제1항. 통신제한조치의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의2제1항. 통신제한조치의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s2p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의2제2항. 통신제한조치의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의2제3항. 통신제한조치의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의2제6항. 통신제한조치의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s2p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의3제1항. 압수ㆍ수색ㆍ검증의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의3제1항. 압수ㆍ수색ㆍ검증의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s3p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의3제2항. 압수ㆍ수색ㆍ검증의 집행에 관한 통지 중 ‘30일 이내’. -/
abbrev bound9s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제5항. 감청설비에 대한 인가 및 인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의4. 불법감청설비탐지업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조의5. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조의5. 등록의 취소 중 ‘6개월 이내’. -/
abbrev bound10s5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조의2제1항. 범죄수사를 위하여 인터넷 회선에 대한 통신제한조치로 취득한 자료의 관리 중 ‘14일 이내’. -/
abbrev bound12s2p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제12조의2제2항. 범죄수사를 위하여 인터넷 회선에 대한 통신제한조치로 취득한 자료의 관리 중 ‘14일 이내’. -/
abbrev bound12s2p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제12조의2제2항. 범죄수사를 위하여 인터넷 회선에 대한 통신제한조치로 취득한 자료의 관리 중 ‘7일 이내’. -/
abbrev bound12s2p2n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제12조의2제5항. 범죄수사를 위하여 인터넷 회선에 대한 통신제한조치로 취득한 자료의 관리 중 ‘7일 이내’. -/
abbrev bound12s2p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제12조의2제6항. 범죄수사를 위하여 인터넷 회선에 대한 통신제한조치로 취득한 자료의 관리 중 ‘7일 이내’. -/
abbrev bound12s2p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조제2항. 범죄수사 등을 위한 통신사실 확인자료제공의 절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의3제1항제1호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제1항제1호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제1항제2호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제1항제2호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제1항제3호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제1항제4호. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p1i4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제2항. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의3제4항. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의3제6항. 범죄수사 등을 위한 통신사실 확인자료제공의 통지 중 ‘30일 이내’. -/
abbrev bound13s3p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조의4제1항. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount15s4p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제15조의4제2항. 이행강제금 중 ‘30일 이내’. -/
abbrev bound15s4p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조의4제5항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound15s4p5 (times : Nat) : Prop :=
  times ≤ 2

/-- 제16조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제16조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound16p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제16조제3항. 벌칙 중 ‘7년 이하’. -/
abbrev bound16p3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제16조제4항. 벌칙 중 ‘5년 이하’. -/
abbrev bound16p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5s2 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5s2

/-- 제17조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CommunicationsPrivacy
