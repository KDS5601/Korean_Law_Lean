import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정당법 -/

namespace KoreanLaw.PoliticalParties

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«정당» : LegalTerm .politicalParties :=
  ⟨"정당", "제2조", "이 법에서 \"정당\"이라 함은 국민의 이익을 위하여 책임있는 정치적 주장이나 정책을 추진하고 공직선거의 후보자를 추천 또는 지지함으로써 국민의 정치적 의사형성에 참여함을 목적으로 하는 국민의 자발적 조직을 말한다."⟩

/-- 제29조제2항. 설치 선언. -/
def «설치».«예산결산위원회» : Institution .politicalParties :=
  ⟨"예산결산위원회", "제29조제2항", .required, "중앙당은 정당의 예산과 결산 및 그 내역에 관한 회계검사 등 정당의 재정에 관한 사항을 확인ㆍ검사하기 위하여 예산결산위원회를 두어야 한다."⟩

/-- 제30조제3항. 정의 선언. -/
def «정의».«유급사무직원» : LegalTerm .politicalParties :=
  ⟨"유급사무직원", "제30조제3항", "제1항에서 \"유급사무직원\"이라 함은 상근ㆍ비상근을 불문하고 월 15일 이상 정당에 고용되어 근로를 제공하고 임금ㆍ봉급ㆍ수당ㆍ활동비 그 밖에 어떠한 명칭으로든지 그 대가를 제공받는 자를 말한다. 이 경우 월 15일 미만의 근로를 제공하고 그 대가를 받은 사람(청소, 이사 등 일시적으로 단순노무를 제공한 일용근로자나 용역업체 직원 등은 제외한다)이 2명 이상인 때에는 그들의 근로일수를 모두 합하여 월 15일 이상 매 30일까지마다 1명을 유급사무직원수에 산입한다."⟩

/-- 제37조제3항. 설치 선언. -/
def «설치».«당원협의회» : Institution .politicalParties :=
  ⟨"당원협의회", "제37조제3항", .optional, "정당은 국회의원지역구 및 자치구ㆍ시ㆍ군, 읍ㆍ면ㆍ동별로 당원협의회를 둘 수 있다. 이 경우 정당은 당원협의회 등의 사무를 처리하기 위하여 국회의원지역구마다 사무소 1개소를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 발기인 중 ‘200명 이상’. -/
abbrev bound6 (people : Nat) : Prop :=
  people ≥ 200

/-- 제6조. 발기인 중 ‘100명 이상’. -/
abbrev bound6n2 (people : Nat) : Prop :=
  people ≥ 100

/-- 제7조제4항. 신고 중 ‘14일 이내’. -/
abbrev bound7p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제13조제2항. 시ㆍ도당의 등록신청사항 중 ‘18세 미만’. -/
abbrev bound13p2 (age : Nat) : Prop :=
  age < 18

/-- 제14조. 변경등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조. 변경등록 중 ‘14일 이내’. -/
abbrev bound14 (days : Nat) : Prop :=
  days ≤ 14

/-- 제15조. 등록신청의 심사 중 ‘2회 이상’. -/
abbrev bound15 (times : Nat) : Prop :=
  times ≥ 2

/-- 제16조제1항. 등록ㆍ등록증의 교부 및 공고 중 ‘7일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제20조제1항. 합당된 경우의 등록신청 중 ‘14일 이내’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제20조제2항. 합당된 경우의 등록신청 중 ‘120일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 120

/-- 제20조제3항. 합당된 경우의 등록신청 중 ‘2회 이상’. -/
abbrev bound20p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제20조제4항. 합당된 경우의 등록신청 중 ‘14일 이내’. -/
abbrev bound20p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제22조제1항. 발기인 및 당원의 자격 중 ‘16세 이상’. -/
abbrev bound22p1 (age : Nat) : Prop :=
  age ≥ 16

/-- 제23조제1항. 입당 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 입당 중 ‘18세 미만’. -/
abbrev bound23p1 (age : Nat) : Prop :=
  age < 18

/-- 제25조제1항. 탈당 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제3항. 탈당 중 ‘2일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제27조. 당원명부 등의 인계 중 ‘14일 이내’. -/
abbrev bound27 (days : Nat) : Prop :=
  days ≤ 14

/-- 제30조제1항. 정당의 유급사무직원수 제한 중 ‘100인 이내’. -/
abbrev bound30p1 (people : Nat) : Prop :=
  people ≤ 100

/-- 제30조제3항. 정당의 유급사무직원수 제한 중 ‘15일 이상’. -/
abbrev bound30p3 (days : Nat) : Prop :=
  days ≥ 15

/-- 제30조제3항. 정당의 유급사무직원수 제한 중 ‘15일 미만’. -/
abbrev bound30p3n2 (days : Nat) : Prop :=
  days < 15

/-- 제30조제3항. 정당의 유급사무직원수 제한 중 ‘2명 이상’. -/
abbrev bound30p3n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제30조제3항. 정당의 유급사무직원수 제한 중 ‘15일 이상’. -/
abbrev bound30p3n4 (days : Nat) : Prop :=
  days ≥ 15

/-- 제30조제4항. 정당의 유급사무직원수 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조. 정당소속 국회의원의 제명 중 ‘2분의 1 이상’. -/
abbrev ratio33 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제35조제1항. 정기보고 중 ‘매년’의 주기. -/
abbrev annual35p1 (years : Nat) : Prop :=
  years = 1

/-- 제35조제2항. 정기보고 중 ‘14일 이내’. -/
abbrev bound35p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제35조제3항. 정기보고 중 ‘매년’의 주기. -/
abbrev annual35p3 (years : Nat) : Prop :=
  years = 1

/-- 제35조제4항. 정기보고 중 ‘매년’의 주기. -/
abbrev annual35p4 (years : Nat) : Prop :=
  years = 1

/-- 제39조제1항. 정책토론회 중 ‘2회 이상’. -/
abbrev bound39p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제39조의2제1항. 정책선거 활성화를 위한 공익광고 중 ‘5회 이상’. -/
abbrev bound39s2p1 (times : Nat) : Prop :=
  times ≥ 5

/-- 제39조의2제2항. 정책선거 활성화를 위한 공익광고 중 ‘1회 이상’. -/
abbrev bound39s2p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제44조제1항. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항제3호. 등록의 취소 중 ‘100분의 2 이상’. -/
abbrev ratio44p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 2 * base

/-- 제49조제1항. 당대표경선등의 자유방해죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 당대표경선등의 자유방해죄 중 ‘5년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조제1항. 당대표경선등의 자유방해죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제2항제1호. 당대표경선등의 자유방해죄 중 ‘3년 이상’. -/
abbrev bound49p2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제49조제2항제2호. 당대표경선등의 자유방해죄 중 ‘7년 이하’. -/
abbrev bound49p2i2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제49조제2항제3호. 당대표경선등의 자유방해죄 중 ‘2년 이하’. -/
abbrev bound49p2i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제50조제1항. 당대표경선등의 매수 및 이해유도죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제1항. 당대표경선등의 매수 및 이해유도죄 중 ‘3년 이하’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조제1항. 당대표경선등의 매수 및 이해유도죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제50조제2항. 당대표경선등의 매수 및 이해유도죄 중 ‘5년 이하’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조제2항. 당대표경선등의 매수 및 이해유도죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제52조제1항. 당대표경선등의 허위사실공표죄 중 ‘3년 이하’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제52조제1항. 당대표경선등의 허위사실공표죄 중 ‘6백만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제52조제2항. 당대표경선등의 허위사실공표죄 중 ‘5년 이하’. -/
abbrev bound52p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제52조제2항. 당대표경선등의 허위사실공표죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조. 위법으로 발기인이나 당원이 된 죄 중 ‘1년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조. 위법으로 발기인이나 당원이 된 죄 중 ‘100만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제54조. 입당강요죄 등 중 ‘2년 이하’. -/
abbrev bound54 (years : Nat) : Prop :=
  years ≤ 2

/-- 제54조. 입당강요죄 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제55조. 위법으로 정당에 가입한 죄 중 ‘1년 이하’. -/
abbrev bound55 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조. 위법으로 정당에 가입한 죄 중 ‘100만원 이하’(원 단위). -/
abbrev amount55 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제56조. 당원명부 강제열람죄 중 ‘5년 이하’. -/
abbrev bound56 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조. 보고불이행 등의 죄 중 ‘2년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 2

/-- 제57조. 보고불이행 등의 죄 중 ‘200만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제58조. 공무상 지득한 사실누설죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조. 공무상 지득한 사실누설죄 등 중 ‘3년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조제1항. 허위등록신청죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조제1항. 허위등록신청죄 등 중 ‘2년 이하’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제59조제1항. 허위등록신청죄 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제59조제2항. 허위등록신청죄 등 중 ‘1년 이하’. -/
abbrev bound59p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조제2항. 허위등록신청죄 등 중 ‘100만원 이하’(원 단위). -/
abbrev amount59p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제60조제1항. 각종 의무해태죄 중 ‘1년 이하’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제60조제1항. 각종 의무해태죄 중 ‘50만원 이상’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≥ 500000

/-- 제60조제1항. 각종 의무해태죄 중 ‘300만원 이하’(원 단위). -/
abbrev amount60p1n2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제60조제2항. 각종 의무해태죄 중 ‘100만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제60조제3항. 각종 의무해태죄 중 ‘2년 이하’. -/
abbrev bound60p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제60조제3항. 각종 의무해태죄 중 ‘200만원 이하’(원 단위). -/
abbrev amount60p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제61조제1항. 창당방해 등의 죄 중 ‘7년 이하’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제61조제1항. 창당방해 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제62조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.PoliticalParties
