import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군사법원법 -/

namespace KoreanLaw.MilitaryCourts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제4조의2제1항. 설치 선언. -/
def «설치».«군사법원운영위원회» : Institution .militaryCourts :=
  ⟨"군사법원운영위원회", "제4조의2제1항", .required, "군사법원 운영에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 국방부에 군사법원운영위원회를 둔다.\n1. 군판사의 임명 및 연임 동의에 관한 사항\n2. 제4조에 따른 군사법원규칙의 제정과 개정 등에 관한 사항\n3. 판례의 수집ㆍ간행에 관한 사항\n4. 다른 법령에 따라 군사법원운영위원회의 권한에 속하는 사항\n5. 군사법원 운영과 관련하여 특히 중요하다고 인정되는 사항으로서 국방부장관이 회의에 부치는 사항"⟩

/-- 제16조. 정의 선언. -/
def «정의».«관련사건» : LegalTerm .militaryCourts :=
  ⟨"관련사건", "제16조", "이 법에서 “관련사건”이란 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 1명이 범한 여러 건의 죄\n2. 여러 사람이 공동으로 범한 죄\n3. 여러 사람이 동시에 같은 장소에서 범한 죄\n4. 범인은닉죄, 증거인멸죄, 위증죄, 허위의 감정이나 통역 및 번역죄, 장물에 관한 죄, 반란불보고죄 및 이탈자비호죄와 그 본범(本犯)의 죄"⟩

/-- 제22조의2제1항. 설치 선언. -/
def «설치».«군판사인사위원회» : Institution .militaryCourts :=
  ⟨"군판사인사위원회", "제22조의2제1항", .required, "군판사의 인사에 관한 중요한 사항을 심의하기 위하여 국방부에 군판사인사위원회를 둔다."⟩

/-- 제109조. 정의 선언. -/
def «정의».«구속» : LegalTerm .militaryCourts :=
  ⟨"구속", "제109조", "이 법에서 “구속”이란 구인(拘引)과 구금(拘禁)을 포함한다."⟩

/-- 제232조의3제1항. 정의 선언. -/
def «정의».«상황이 긴급하여» : LegalTerm .militaryCourts :=
  ⟨"상황이 긴급하여", "제232조의3제1항", "군검사나 군사법경찰관은 피의자가 사형, 무기 또는 장기 3년 이상의 징역이나 금고에 해당하는 죄를 범하였다고 의심할 만한 상당한 이유가 있고, 다음 각 호의 어느 하나에 해당하는 사유가 있을 때 상황이 긴급하여 군사법원 군판사의 체포영장을 받을 수 없을 때에는 그 사유를 알리고 영장 없이 피의자를 체포할 수 있다. 이 경우 “상황이 긴급하여”란 피의자를 우연히 발견한 경우 등과 같이 체포영장을 받을 시간적 여유가 없는 경우를 말한다.\n1. 피의자가 증거를 없앨 우려가 있을 때\n2. 피의자가 도주하거나 도주할 우려가 있을 때"⟩

/-- 제534조의13. 정의 선언. -/
def «정의».«관할관이 지정한 사건» : LegalTerm .militaryCourts :=
  ⟨"관할관이 지정한 사건", "제534조의13", "제534조의12제1항 단서 및 같은 조 제3항 단서에서 “관할관이 지정한 사건”이란 각각 관할관이 다음 각 호의 어느 하나에 해당하는 죄로만 공소제기 된 사건 중 고도의 군사적 전문지식과 경험이 필요한 사건으로서 심판관을 재판관으로 임명할 필요가 있다고 지정한 사건을 말한다.\n1. 「군형법」에 규정된 죄(제2편제15장의 강간과 추행의 죄는 제외한다)\n2. 「군사기밀 보호법」에 규정된 죄"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조의2제6항. 군판사인사위원회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 신분적 재판권 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조제5항. 신분적 재판권 중 ‘7일 이내’. -/
abbrev bound2p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제3조의2제3항. 재판권 쟁의에 대한 재정의 신청 중 ‘7일 이내’. -/
abbrev bound3s2p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제3조의2제5항. 재판권 쟁의에 대한 재정의 신청 중 ‘7일 이내’. -/
abbrev bound3s2p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제3조의5제1항. 재정서의 송부 등 중 ‘2일 이내’. -/
abbrev bound3s5p1 (days : Nat) : Prop :=
  days ≤ 2

/-- 제3조의5제2항. 재정서의 송부 등 중 ‘3일 이내’. -/
abbrev bound3s5p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제4조의2제3항. 군사법원운영위원회 중 ‘3분의 2 이상’. -/
abbrev ratio4s2p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조. 관련사건의 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 관할이전의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의2. 관할지정의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의2제4항제7호. 군판사인사위원회 중 ‘1명 이상’. -/
abbrev bound22s2p4i7 (people : Nat) : Prop :=
  people ≥ 1

/-- 제22조의2제6항. 군판사인사위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes22s2p6 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제24조제1항. 군판사의 임용자격 중 ‘15년 이상’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제24조제2항. 군판사의 임용자격 중 ‘10년 이상’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제25조. 군판사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 군판사의 연임 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조의2제1항. 지휘ㆍ감독의 원칙 중 ‘24시간 이내’. -/
abbrev bound39s2p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제43조. 군사법경찰관 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제46조. 군사법경찰리 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조. 제척의 원인 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제49조제1항. 기피의 원인과 신청권자 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제2항. 기피신청의 관할 중 ‘3일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제68조의4제1항. 감치 등 중 ‘20일 이내’. -/
abbrev bound68s4p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제68조의4제1항. 감치 등 중 ‘100만원 이하’(원 단위). -/
abbrev amount68s4p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제68조의4제2항. 감치 등 중 ‘24시간 이내’. -/
abbrev bound68s4p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제78조. 군검사의 집행 지휘가 필요한 사건 중 ‘10일 이내’. -/
abbrev bound78 (days : Nat) : Prop :=
  days ≤ 10

/-- 제93조의2제2항. 재판확정기록의 열람ㆍ복사 중 각 호의 결합(어느 하나). -/
abbrev anyItem93s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제110조제1항. 구속의 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem110p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제110조제3항. 구속의 사유 중 ‘50만원 이하’(원 단위). -/
abbrev amount110p3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제111조. 구인의 효력 중 ‘24시간 이내’. -/
abbrev bound111 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제116조제1항. 촉탁에 따른 구속절차 중 ‘24시간 이내’. -/
abbrev bound116p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제140조의2제1항. 출석보증인에 대한 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount140s2p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제142조제2항. 보석조건의 변경과 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem142p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제142조제3항. 보석조건의 변경과 취소 등 중 ‘20일 이내’. -/
abbrev bound142p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제142조제3항. 보석조건의 변경과 취소 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount142p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제144조. 보증금의 반환 중 ‘7일 이내’. -/
abbrev bound144 (days : Nat) : Prop :=
  days ≤ 7

/-- 제167조. 야간집행 제한의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem167 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제189조. 근친자의 형사책임과 증언거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem189 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제193조제2항. 증인이 출석하지 아니한 경우의 과태료 등 중 ‘7일 이내’. -/
abbrev bound193p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제199조. 선서무능력 중 각 호의 결합(어느 하나). -/
abbrev anyItem199 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제201조제1항. 선서ㆍ증언의 거부와 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount201p1 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제204조의2제2항. 신뢰관계에 있는 사람의 동석 중 ‘13세 미만’. -/
abbrev bound204s2p2 (age : Nat) : Prop :=
  age < 13

/-- 제206조의2. 비디오 등 중계장치 등에 의한 증인신문 중 각 호의 결합(어느 하나). -/
abbrev anyItem206s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제226조제4항. 증거보전의 청구와 그 절차 중 ‘3일 이내’. -/
abbrev bound226p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제227조의11제2항. 무죄판결과 비용보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem227s11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제227조의12제2항. 비용보상의 절차 등 중 ‘5년 이내’. -/
abbrev bound227s12p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제227조의13제2항. 비용보상의 범위 중 ‘2명 이상’. -/
abbrev bound227s13p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제228조제2항. 군검사, 군사법경찰관의 수사 중 ‘48시간 이내’. -/
abbrev bound228p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제228조의3제3항. 재판권이 군사법원에 있지 아니한 범죄의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem228s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제230조제1항. 군검사의 체포ㆍ구속장소 감찰 중 ‘1회 이상’. -/
abbrev bound230p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제232조의2제1항. 영장에 의한 체포 중 ‘50만원 이하’(원 단위). -/
abbrev amount232s2p1 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제232조의2제5항. 영장에 의한 체포 중 ‘48시간 이내’. -/
abbrev bound232s2p5 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제232조의3제1항. 긴급체포 중 각 호의 결합(어느 하나). -/
abbrev anyItem232s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제232조의3제1항. 긴급체포 중 ‘3년 이상’. -/
abbrev bound232s3p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제232조의4제1항. 긴급체포와 영장청구기간 중 ‘48시간 이내’. -/
abbrev bound232s4p1 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제232조의4제4항. 긴급체포와 영장청구기간 중 ‘30일 이내’. -/
abbrev bound232s4p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제235조의2제2항. 변호인의 참여 등 중 ‘2명 이상’. -/
abbrev bound235s2p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제236조의5. 장애인 등 특별히 보호하여야 할 사람에 대한 특칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem236s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제238조제1항. 구속 중 ‘50만원 이하’(원 단위). -/
abbrev amount238p1 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제239조. 군사법경찰관의 구속기간 중 ‘10일 이내’. -/
abbrev bound239 (days : Nat) : Prop :=
  days ≤ 10

/-- 제240조. 군검사의 구속기간 중 ‘10일 이내’. -/
abbrev bound240 (days : Nat) : Prop :=
  days ≤ 10

/-- 제247조제2항. 현행범과 준현행범 중 각 호의 결합(어느 하나). -/
abbrev anyItem247p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제251조. 경미한 사건과 현행범의 체포 중 ‘50만원 이하’(원 단위). -/
abbrev amount251 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제252조제3항. 체포와 구속의 적부심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem252p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제252조제4항. 체포와 구속의 적부심사 중 ‘48시간 이내’. -/
abbrev bound252p4 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제253조제2항. 재체포 및 재구속의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem253p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제253조의2제1항. 보증금의 몰취 중 각 호의 결합(어느 하나). -/
abbrev anyItem253s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제256조제1항. 영장 없이 하는 강제처분 중 ‘24시간 이내’. -/
abbrev bound256p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제256조제2항. 영장 없이 하는 강제처분 중 ‘48시간 이내’. -/
abbrev bound256p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제270조. 고소권자의 지정 중 ‘10일 이내’. -/
abbrev bound270 (days : Nat) : Prop :=
  days ≤ 10

/-- 제283조제2항. 군사법경찰관의 사건송치 중 각 호의 결합(어느 하나). -/
abbrev anyItem283p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제285조. 군검사의 사건처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem285 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제291조제1항제3호. 공소시효의 기간 중 ‘10년 이상’. -/
abbrev bound291p1i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제291조제1항제4호. 공소시효의 기간 중 ‘10년 미만’. -/
abbrev bound291p1i4 (years : Nat) : Prop :=
  years < 10

/-- 제291조제1항제5호. 공소시효의 기간 중 ‘5년 미만’. -/
abbrev bound291p1i5 (years : Nat) : Prop :=
  years < 5

/-- 제291조제1항제5호. 공소시효의 기간 중 ‘10년 이상’. -/
abbrev bound291p1i5n2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제291조제1항제6호. 공소시효의 기간 중 ‘5년 이상’. -/
abbrev bound291p1i6 (years : Nat) : Prop :=
  years ≥ 5

/-- 제291조제1항제7호. 공소시효의 기간 중 ‘5년 미만’. -/
abbrev bound291p1i7 (years : Nat) : Prop :=
  years < 5

/-- 제298조. 고소 등에 따른 사건의 처리 중 ‘3개월 이내’. -/
abbrev bound298 (months : Nat) : Prop :=
  months ≤ 3

/-- 제299조제1항. 고소인 등에 대한 처분통지 중 ‘7일 이내’. -/
abbrev bound299p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제300조. 고소인 등에 대한 불기소 이유 설명 중 ‘7일 이내’. -/
abbrev bound300 (days : Nat) : Prop :=
  days ≤ 7

/-- 제301조제2항. 재정신청 중 ‘30일 이내’. -/
abbrev bound301p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제303조제1항제2호. 군검사 소속 군검찰부의 장의 처리 중 ‘7일 이내’. -/
abbrev bound303p1i2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제303조제2항제2호. 군검사 소속 군검찰부의 장의 처리 중 ‘30일 이내’. -/
abbrev bound303p2i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제304조제1항. 심리와 결정 중 ‘10일 이내’. -/
abbrev bound304p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제304조제2항. 심리와 결정 중 ‘3개월 이내’. -/
abbrev bound304p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제309조의2제1항. 의견서의 제출 중 ‘7일 이내’. -/
abbrev bound309s2p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제309조의3제4항. 공소제기 후 군검사가 보관하고 있는 서류 등의 열람ㆍ복사 중 ‘48시간 이내’. -/
abbrev bound309s3p4 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제309조의12. 공판준비절차의 종결 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem309s12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제309조의13제1항. 공판준비기일 종결의 효과 중 각 호의 결합(어느 하나). -/
abbrev anyItem309s13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제309조의16제2항. 열람ㆍ복사된 서류등의 남용 금지 중 ‘1년 이하’. -/
abbrev bound309s16p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제309조의16제2항. 열람ㆍ복사된 서류등의 남용 금지 중 ‘1천만원 이하’(원 단위). -/
abbrev amount309s16p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제310조의2제2항. 집중심리 중 ‘2일 이상’. -/
abbrev bound310s2p2 (days : Nat) : Prop :=
  days ≥ 2

/-- 제310조의2제4항. 집중심리 중 ‘14일 이내’. -/
abbrev bound310s2p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제312조제1항. 제1회 공판기일과 유예기간 중 ‘5일 이상’. -/
abbrev bound312p1 (days : Nat) : Prop :=
  days ≥ 5

/-- 제325조. 경미사건 등과 피고인의 불출석 중 각 호의 결합(어느 하나). -/
abbrev anyItem325 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제325조제1호. 경미사건 등과 피고인의 불출석 중 ‘500만원 이하’(원 단위). -/
abbrev amount325i1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제325조제3호. 경미사건 등과 피고인의 불출석 중 ‘3년 이하’. -/
abbrev bound325i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제326조의2제1항. 장애인 등 특별히 보호하여야 할 사람에 대한 특칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem326s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제326조의3. 군검사의 불출석 중 ‘2회 이상’. -/
abbrev bound326s3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제372조의2제3항. 판결선고기일 중 ‘14일 이내’. -/
abbrev bound372s2p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제381조. 면소의 판결 중 각 호의 결합(어느 하나). -/
abbrev anyItem381 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제382조. 공소기각의 판결 중 각 호의 결합(어느 하나). -/
abbrev anyItem382 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제383조제1항. 공소기각의 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem383p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제414조. 항소할 수 있는 판결 중 각 호의 결합(어느 하나). -/
abbrev anyItem414 (item1 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제418조. 소송기록과 증거물의 송부 중 ‘14일 이내’. -/
abbrev bound418 (days : Nat) : Prop :=
  days ≤ 14

/-- 제420조제1항. 항소이유서 중 ‘20일 이내’. -/
abbrev bound420p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제421조제2항. 답변서 중 ‘10일 이내’. -/
abbrev bound421p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제422조제1항. 항소기각의 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem422p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제442조. 상고할 수 있는 판결 중 각 호의 결합(어느 하나). -/
abbrev anyItem442 (item1 item4 item5 item7 : Prop) : Prop :=
  item1 ∨ item4 ∨ item5 ∨ item7

/-- 제442조제7호. 상고할 수 있는 판결 중 ‘10년 이상’. -/
abbrev bound442i7 (years : Nat) : Prop :=
  years ≥ 10

/-- 제443조제1항. 비약적 상고 중 각 호의 결합(어느 하나). -/
abbrev anyItem443p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제451조제2항. 판결정정의 신청 중 ‘10일 이내’. -/
abbrev bound451p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제458조제2항. 원심군사법원의 경정결정 중 ‘3일 이내’. -/
abbrev bound458p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제460조제3항. 소송기록 등의 송부 중 ‘5일 이내’. -/
abbrev bound460p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제465조제1항. 준항고 중 각 호의 결합(어느 하나). -/
abbrev anyItem465p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제465조제3항. 준항고 중 ‘7일 이내’. -/
abbrev bound465p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제469조. 재심이유 중 각 호의 결합(어느 하나). -/
abbrev anyItem469 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제473조. 재심청구권자 중 각 호의 결합(어느 하나). -/
abbrev anyItem473 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제488조제2항. 재심의 심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem488p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제501조의5. 약식명령의 방식 중 ‘7일 이내’. -/
abbrev bound501s5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제501조의7제1항. 정식재판의 청구 중 ‘7일 이내’. -/
abbrev bound501s7p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제501조의14. 즉결심판의 대상 중 ‘20만원 이하’(원 단위). -/
abbrev amount501s14 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제501조의24제1항. 즉결심판의 선고 중 ‘7일 이내’. -/
abbrev bound501s24p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제501조의24제4항. 즉결심판의 선고 중 ‘7일 이내’. -/
abbrev bound501s24p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제501조의27제1항. 정식재판의 청구 중 ‘7일 이내’. -/
abbrev bound501s27p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제501조의27제2항. 정식재판의 청구 중 ‘7일 이내’. -/
abbrev bound501s27p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제501조의27제3항. 정식재판의 청구 중 ‘7일 이내’. -/
abbrev bound501s27p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제508조제1항. 사형집행명령의 기간 중 ‘6개월 이내’. -/
abbrev bound508p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제509조. 사형집행의 시기 중 ‘5일 이내’. -/
abbrev bound509 (days : Nat) : Prop :=
  days ≤ 5

/-- 제514조제1항. 자유형집행의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem514p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제514조제1항제3호. 자유형집행의 정지 중 ‘6개월 이상’. -/
abbrev bound514p1i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제514조제1항제5호. 자유형집행의 정지 중 ‘70세 이상’. -/
abbrev bound514p1i5 (age : Nat) : Prop :=
  age ≥ 70

/-- 제526조제1항. 몰수물의 교부 중 ‘3개월 이내’. -/
abbrev bound526p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제528조제2항. 환부 불능과 공고 중 ‘3개월 이내’. -/
abbrev bound528p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제534조. 특례규정 중 각 호의 결합(어느 하나). -/
abbrev anyItem534 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제534조의7제2항. 보통군사법원의 판결에 대한 관할관의 확인조치 중 ‘10일 이내’. -/
abbrev bound534s7p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제534조의7제2항. 보통군사법원의 판결에 대한 관할관의 확인조치 중 ‘5일 이내’. -/
abbrev bound534s7p2n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제534조의13. 관할관이 지정한 사건의 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem534s13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.MilitaryCourts
