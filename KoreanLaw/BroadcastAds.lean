import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방송광고판매대행 등에 관한 법률 -/

namespace KoreanLaw.BroadcastAds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«방송광고» : LegalTerm .broadcastAds :=
  ⟨"방송광고", "제2조제1호", "“방송광고”란 「방송법」 제2조제21호에 따른 방송광고(「인터넷 멀티미디어 방송사업법」의 광고를 포함한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지상파방송사업자» : LegalTerm .broadcastAds :=
  ⟨"지상파방송사업자", "제2조제2호", "“지상파방송사업자”란 「방송법」 제2조제3호가목에 따른 지상파방송사업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지상파방송채널사용사업자» : LegalTerm .broadcastAds :=
  ⟨"지상파방송채널사용사업자", "제2조제3호", "“지상파방송채널사용사업자”란 「방송법」 제2조제3호라목에 따른 방송채널사용사업자 중에서 지상파방송사업자와 방송채널사용계약을 체결하여 그 채널을 사용하여 지상파방송을 행하는 방송채널사용사업자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«네트워크 지역지상파방송사업자» : LegalTerm .broadcastAds :=
  ⟨"네트워크 지역지상파방송사업자", "제2조제4호", "“네트워크 지역지상파방송사업자”란 지상파방송사업자로부터 방송(방송광고를 포함한다)을 수신받아 중계하고 이에 따라 방송광고매출을 배분받는 지역지상파방송사업자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«중소지상파방송사업자» : LegalTerm .broadcastAds :=
  ⟨"중소지상파방송사업자", "제2조제5호", "“중소지상파방송사업자”란 종교의 선교를 목적으로 하는 지상파방송사업자, 특별시 외의 지역 또는 특별시 일부와 특별시 외의 지역을 방송구역으로 하는 지상파방송사업자, 보도를 전문으로 편성하는 지상파방송사업자 등을 말한다. 다만, 제4호에 따른 네트워크 지역지상파방송사업자는 제외한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«종합편성방송채널사용사업자» : LegalTerm .broadcastAds :=
  ⟨"종합편성방송채널사용사업자", "제2조제6호", "“종합편성방송채널사용사업자”란 「방송법」 제9조제5항에 따라 종합편성을 행하는 방송채널 사업을 하기 위하여 방송미디어통신위원회의 승인을 받은 방송채널사용사업자 및 「인터넷 멀티미디어 방송사업법」 제18조제2항 단서에 따라 보도ㆍ교양ㆍ오락 등 다양한 분야를 종합적으로 편성한 콘텐츠를 제공하기 위하여 방송미디어통신위원회의 승인을 받은 사업자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«방송광고판매대행사업» : LegalTerm .broadcastAds :=
  ⟨"방송광고판매대행사업", "제2조제7호", "“방송광고판매대행사업”(이하 “광고판매대행사업”이라 한다)이란 지상파방송사업자, 지상파방송채널사용사업자 또는 종합편성방송채널사용사업자로부터 방송광고의 판매를 위탁받아 광고주 등에게 판매하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«방송광고판매대행사업자» : LegalTerm .broadcastAds :=
  ⟨"방송광고판매대행사업자", "제2조제8호", "“방송광고판매대행사업자”(이하 “광고판매대행자”라 한다)란 제7호의 광고판매대행사업을 하기 위하여 제6조제1항에 따라 허가를 받거나 같은 조 제2항에 따라 허가를 받은 것으로 의제된 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«방송광고대행자» : LegalTerm .broadcastAds :=
  ⟨"방송광고대행자", "제2조제9호", "“방송광고대행자”(이하 “광고대행자”라 한다)란 광고주로부터 위탁받아 광고판매대행자에게 방송광고를 의뢰하는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«광고주» : LegalTerm .broadcastAds :=
  ⟨"광고주", "제2조제10호", "“광고주”란 유형ㆍ무형의 재화나 용역 또는 행위, 사실 등에 대하여 판매 또는 홍보 등을 목적으로 방송광고를 제공하는 자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«방송광고 결합판매» : LegalTerm .broadcastAds :=
  ⟨"방송광고 결합판매", "제2조제11호", "“방송광고 결합판매”란 네트워크 지역지상파방송사업자와 중소지상파방송사업자의 방송광고를 다른 지상파방송사업자의 방송광고와 결합판매하는 행위를 말한다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«방송광고균형발전위원회» : Institution .broadcastAds :=
  ⟨"방송광고균형발전위원회", "제23조제1항", .required, "방송미디어통신위원회는 방송광고 균형발전을 위한 네트워크 지역지상파방송사업자와 중소지상파방송사업자에 대한 지원 및 이행실적 평가 등을 효율적으로 수행하기 위하여 방송광고균형발전위원회(이하 “위원회”라 한다)를 설치ㆍ운영한다."⟩

/-- 제24조. 설치 선언. -/
def «설치».«한국방송광고진흥공사» : Institution .broadcastAds :=
  ⟨"한국방송광고진흥공사", "제24조", .required, "광고판매대행, 방송광고 균형발전 및 방송광고산업 활성화 등을 위하여 한국방송광고진흥공사(이하 “공사”라 한다)를 설립한다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«방송광고판매대행사업협회» : Institution .broadcastAds :=
  ⟨"방송광고판매대행사업협회", "제35조제1항", .optional, "광고판매대행자 및 광고판매와 관련된 사업을 경영하는 자는 광고판매대행사업 진흥 및 광고산업 발전을 위하여 방송미디어통신위원회의 인가를 받아 방송광고판매대행사업협회(이하 이 조에서 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조제3항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제33조. 공사 이외의 자가 한국방송광고진흥공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제4항. 변경허가 등 중 ‘6개월 이내’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound11p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조제1항제6호. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound11p1i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제2항. 광고판매대행사업의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제4항. 광고판매대행자의 소유제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제6항. 광고판매대행자의 소유제한 등 중 ‘6개월 이내’. -/
abbrev bound13p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제3항. 광고판매대행자 등의 금지행위 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation15p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 방송광고 수수료 중 ‘100분의 20 이내’. -/
abbrev ratio16p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제16조제2항. 방송광고 수수료 중 ‘100분의 70 이상’. -/
abbrev ratio16p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제17조제1항. 회계정리 등 중 ‘3개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제20조제3항. 방송광고 결합판매 지원 중 ‘매년’의 주기. -/
abbrev annual20p3 (years : Nat) : Prop :=
  years = 1

/-- 제23조제2항제3호. 방송광고균형발전위원회 중 ‘5년 이상’. -/
abbrev bound23p2i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제23조제2항제4호. 방송광고균형발전위원회 중 ‘5년 이상’. -/
abbrev bound23p2i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제23조제2항제5호. 방송광고균형발전위원회 중 ‘5년 이상’. -/
abbrev bound23p2i5 (years : Nat) : Prop :=
  years ≥ 5

/-- 제31조제1항제2호. 손익금의 처리 중 ‘10분의 1 이상’. -/
abbrev ratio31p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제37조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 과징금 부과 및 징수 중 ‘5억원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제38조제2항. 과징금 부과 및 징수 중 ‘5억원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조. 벌칙 중 ‘2년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 벌칙 중 ‘1년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.BroadcastAds
