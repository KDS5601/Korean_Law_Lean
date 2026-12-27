import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 디자인보호법 -/

namespace KoreanLaw.DesignProtection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«디자인» : LegalTerm .designProtection :=
  ⟨"디자인", "제2조제1호", "“디자인”이란 물품[물품의 부분, 글자체 및 화상(畫像)을 포함한다. 이하 같다]의 형상ㆍ모양ㆍ색채 또는 이들을 결합한 것으로서 시각을 통하여 미감(美感)을 일으키게 하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«글자체» : LegalTerm .designProtection :=
  ⟨"글자체", "제2조제2호", "“글자체”란 기록이나 표시 또는 인쇄 등에 사용하기 위하여 공통적인 특징을 가진 형태로 만들어진 한 벌의 글자꼴(숫자, 문장부호 및 기호 등의 형태를 포함한다)을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«화상» : LegalTerm .designProtection :=
  ⟨"화상", "제2조제2호의2", "“화상”이란 디지털 기술 또는 전자적 방식으로 표현되는 도형ㆍ기호 등[기기(器機)의 조작에 이용되거나 기능이 발휘되는 것에 한정하고, 화상의 부분을 포함한다]을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«등록디자인» : LegalTerm .designProtection :=
  ⟨"등록디자인", "제2조제3호", "“등록디자인”이란 디자인등록을 받은 디자인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«디자인등록» : LegalTerm .designProtection :=
  ⟨"디자인등록", "제2조제4호", "“디자인등록”이란 디자인심사등록 및 디자인일부심사등록을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«디자인심사등록» : LegalTerm .designProtection :=
  ⟨"디자인심사등록", "제2조제5호", "“디자인심사등록”이란 디자인등록출원이 디자인등록요건을 모두 갖추고 있는지를 심사하여 등록하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«디자인일부심사등록» : LegalTerm .designProtection :=
  ⟨"디자인일부심사등록", "제2조제6호", "“디자인일부심사등록”이란 디자인등록출원이 디자인등록요건 중 일부만을 갖추고 있는지를 심사하여 등록하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«실시» : LegalTerm .designProtection :=
  ⟨"실시", "제2조제7호", "“실시”란 다음 각 목의 구분에 따른 행위를 말한다.\n가. 디자인의 대상이 물품(화상은 제외한다)인 경우 그 물품을 생산ㆍ사용ㆍ양도ㆍ대여ㆍ수출 또는 수입하거나 그 물품을 양도 또는 대여하기 위하여 청약(양도나 대여를 위한 전시를 포함한다. 이하 같다)하는 행위\n나. 디자인의 대상이 화상인 경우 그 화상을 생산ㆍ사용 또는 전기통신회선을 통한 방법으로 제공하거나 그 화상을 전기통신회선을 통한 방법으로 제공하기 위하여 청약(전기통신회선을 통한 방법으로 제공하기 위한 전시를 포함한다. 이하 같다)하는 행위 또는 그 화상을 저장한 매체를 양도ㆍ대여ㆍ수출ㆍ수입하거나 그 화상을 저장한 매체를 양도ㆍ대여하기 위하여 청약(양도나 대여를 위한 전시를 포함한다. 이하 같다)하는 행위"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제139조제2항. 제척ㆍ기피 신청을 받은 심판관의 해당 심판 관여 금지. 의견 진술은 허용한다. -/
abbrev barredFromDecision (exclusion challenge : Prop) : Prop :=
  exclusion ∨ challenge

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 디자인등록을 받을 수 있는 자 중 ‘2명 이상’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제11조. 개별대리 중 ‘2인 이상’. -/
abbrev bound11 (people : Nat) : Prop :=
  people ≥ 2

/-- 제13조제1항. 복수당사자의 대표 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 복수당사자의 대표 중 ‘2인 이상’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조제1항. 기간의 연장 등 중 ‘30일 이내’. -/
abbrev bound17p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제2항. 절차의 무효 중 ‘2개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제19조. 절차의 추후 보완 중 ‘2개월 이내’. -/
abbrev bound19 (months : Nat) : Prop :=
  months ≤ 2

/-- 제22조. 절차의 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제27조. 외국인의 권리능력 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 디자인등록의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 디자인등록의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조. 디자인등록을 받을 수 없는 디자인 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 관련디자인 중 ‘3년 이내’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 신규성 상실의 예외 중 ‘12개월 이내’. -/
abbrev bound36p1 (months : Nat) : Prop :=
  months ≤ 12

/-- 제43조제1항. 비밀디자인 중 ‘3년 이내’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제43조제4항. 비밀디자인 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조. 절차의 보정 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제4항제3호. 출원의 보정과 요지변경 중 ‘30일 이내’. -/
abbrev bound48p4i3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제50조제1항. 출원의 분할 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제5항. 출원의 분할 중 ‘30일 이내’. -/
abbrev bound50p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제51조제2항. 조약에 따른 우선권 주장 중 ‘6개월 이내’. -/
abbrev bound51p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제51조제4항. 조약에 따른 우선권 주장 중 ‘3개월 이내’. -/
abbrev bound51p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제51조제5항. 조약에 따른 우선권 주장 중 ‘2개월 이내’. -/
abbrev bound51p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제51조의2제1항. 우선권 주장의 보정 및 추가 중 ‘3개월 이내’. -/
abbrev bound51s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제51조의3제1항. 우선권 주장 기간의 연장 중 ‘2개월 이내’. -/
abbrev bound51s3p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제53조제6항. 출원공개의 효과 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제60조제1항. 전문기관 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound60p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제61조제1항. 우선심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조제1항. 디자인등록거절결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제2항. 디자인등록거절결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제3항. 디자인등록거절결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제63조제1항. 거절이유통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조제1항. 디자인일부심사등록 이의신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조. 디자인일부심사등록 이의신청 이유 등의 보정 중 ‘30일 이내’. -/
abbrev bound69 (days : Nat) : Prop :=
  days ≤ 30

/-- 제79조제1항. 디자인등록료 중 ‘매년’의 주기. -/
abbrev annual79p1 (years : Nat) : Prop :=
  years = 1

/-- 제82조제1항. 등록료의 추가납부 등 중 ‘6개월 이내’. -/
abbrev bound82p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제83조제2항. 등록료의 보전 중 ‘1개월 이내’. -/
abbrev bound83p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제84조제1항. 등록료의 추가납부 또는 보전에 의한 디자인등록출원과 디자인권의 회복 등 중 ‘2개월 이내’. -/
abbrev bound84p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제84조제3항. 등록료의 추가납부 또는 보전에 의한 디자인등록출원과 디자인권의 회복 등 중 ‘3개월 이내’. -/
abbrev bound84p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제86조제1항. 등록료 및 수수료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제2항. 등록료 및 수수료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조제1항. 등록료 및 수수료의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제87조제1항제3호. 등록료 및 수수료의 반환 중 ‘1개월 이내’. -/
abbrev bound87p1i3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제90조제2항. 디자인권의 설정등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제94조제1항. 디자인권의 효력이 미치지 아니하는 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제94조제2항. 디자인권의 효력이 미치지 아니하는 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제100조의2제1항. 디자인권의 이전청구에 따른 이전등록 전의 실시에 의한 통상실시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem100s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제101조. 선출원에 따른 통상실시권 중 각 호의 결합(모두). -/
abbrev allItems101 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제102조제1항. 무효심판청구 등록 전의 실시에 의한 통상실시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제102조제2항. 무효심판청구 등록 전의 실시에 의한 통상실시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제119조. 보정각하결정에 대한 심판 중 ‘3개월 이내’. -/
abbrev bound119 (months : Nat) : Prop :=
  months ≤ 3

/-- 제120조. 디자인등록거절결정 또는 디자인등록취소결정에 대한 심판 중 ‘3개월 이내’. -/
abbrev bound120 (months : Nat) : Prop :=
  months ≤ 3

/-- 제121조제1항. 디자인등록의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem121p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제125조제2항. 공동심판의 청구 등 중 ‘2인 이상’. -/
abbrev bound125p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제128조제1항. 심판청구서 등의 각하 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem128p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제128조제5항. 심판청구서 등의 각하 등 중 ‘7일 이내’. -/
abbrev bound128p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제135조. 심판관의 제척 중 각 호의 결합(어느 하나). -/
abbrev anyItem135 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제138조제2항. 제척 또는 기피의 소명 중 ‘3일 이내’. -/
abbrev bound138p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제150조제5항. 심결 중 ‘20일 이내’. -/
abbrev bound150p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제160조제1항. 재심청구의 기간 중 ‘30일 이내’. -/
abbrev bound160p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제161조제1항. 재심에 의하여 회복한 디자인권의 효력 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem161p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제161조제2항. 재심에 의하여 회복한 디자인권의 효력 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem161p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제166조제3항. 심결 등에 대한 소 중 ‘30일 이내’. -/
abbrev bound166p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제170조제2항. 대가에 관한 불복의 소 중 ‘30일 이내’. -/
abbrev bound170p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제174조. 국제출원을 할 수 있는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem174 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제174조. 국제출원을 할 수 있는 자 중 ‘2인 이상’. -/
abbrev bound174 (people : Nat) : Prop :=
  people ≥ 2

/-- 제175조제2항제2호. 국제출원의 절차 중 ‘2인 이상’. -/
abbrev bound175p2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제177조제2항. 기재사항의 확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem177p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제185조제1항. 국제등록공개의 연기가 신청된 국제디자인등록출원의 열람 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem185p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제199조제2항. 디자인권 존속기간 등의 특례 중 ‘5년마다’. -/
abbrev cycle199p2 (years : Nat) : Prop :=
  years = 5

/-- 제207조제1항. 디자인등록출원ㆍ심사ㆍ심판 등에 관한 서류의 반출 및 공개금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem207p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제215조. 허위표시의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem215 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제220조제1항. 침해죄 중 ‘7년 이하’. -/
abbrev bound220p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제220조제1항. 침해죄 중 ‘1억원 이하’(원 단위). -/
abbrev amount220p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제221조제1항. 위증죄 중 ‘5년 이하’. -/
abbrev bound221p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제221조제1항. 위증죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount221p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제222조. 허위표시의 죄 중 ‘3년 이하’. -/
abbrev bound222 (years : Nat) : Prop :=
  years ≤ 3

/-- 제222조. 허위표시의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount222 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제223조. 거짓행위의 죄 중 ‘3년 이하’. -/
abbrev bound223 (years : Nat) : Prop :=
  years ≤ 3

/-- 제223조. 거짓행위의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount223 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제224조제1항. 비밀유지명령위반죄 중 ‘5년 이하’. -/
abbrev bound224p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제224조제1항. 비밀유지명령위반죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount224p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제225조제1항. 비밀누설죄 등 중 ‘5년 이하’. -/
abbrev bound225p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제225조제1항. 비밀누설죄 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount225p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제225조제2항. 비밀누설죄 등 중 ‘5년 이하’. -/
abbrev bound225p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제225조제2항. 비밀누설죄 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount225p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제225조제3항. 비밀누설죄 등 중 ‘2년 이하’. -/
abbrev bound225p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제225조제3항. 비밀누설죄 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount225p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제225조제4항. 비밀누설죄 등 중 ‘2년 이하’. -/
abbrev bound225p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제225조제4항. 비밀누설죄 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount225p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제227조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare227 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제227조제1호. 양벌규정 중 ‘3억원 이하’(원 단위). -/
abbrev amount227i1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제227조제2호. 양벌규정 중 ‘6천만원 이하’(원 단위). -/
abbrev amount227i2 (won : Nat) : Prop :=
  won ≤ 60000000

/-- 제229조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem229p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제229조제1항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount229p1 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.DesignProtection
