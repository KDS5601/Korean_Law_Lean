import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군형법 -/

namespace KoreanLaw.MilitaryCrimes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조제2항. 정의 선언. -/
def «정의».«군인» : LegalTerm .militaryCrimes :=
  ⟨"군인", "제1조제2항", "제1항에서 “군인”이란 현역에 복무하는 장교, 준사관, 부사관 및 병(兵)을 말한다. 다만, 전환복무(轉換服務) 중인 병은 제외한다."⟩

/-- 제2조제1호. 정의 선언. -/
def «정의».«상관» : LegalTerm .militaryCrimes :=
  ⟨"상관", "제2조제1호", "“상관”이란 명령복종 관계에서 명령권을 가진 사람을 말한다. 명령복종 관계가 없는 경우의 상위 계급자와 상위 서열자는 상관에 준한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지휘관» : LegalTerm .militaryCrimes :=
  ⟨"지휘관", "제2조제2호", "“지휘관”이란 중대 이상 단위부대의 장과 함선(艦船)부대의 장 또는 함정(艦艇) 및 항공기를 지휘하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«초병» : LegalTerm .militaryCrimes :=
  ⟨"초병", "제2조제3호", "“초병(哨兵)”이란 경계를 그 고유의 임무로 하여 지상, 해상 또는 공중에 책임 범위를 정하여 배치된 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«부대» : LegalTerm .militaryCrimes :=
  ⟨"부대", "제2조제4호", "“부대”란 군대, 군의 기관 및 학교와 전시(戰時) 또는 사변 시에 이에 준하여 특별히 설치하는 기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«적전» : LegalTerm .militaryCrimes :=
  ⟨"적전", "제2조제5호", "“적전(敵前)”이란 적에 대하여 공격ㆍ방어의 전투행동을 개시하기 직전과 개시 후의 상태 또는 적과 직접 대치하여 적의 습격을 경계하는 상태를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전시» : LegalTerm .militaryCrimes :=
  ⟨"전시", "제2조제6호", "“전시”란 상대국이나 교전단체에 대하여 선전포고나 대적(對敵)행위를 한 때부터 그 상대국이나 교전단체와 휴전협정이 성립된 때까지의 기간을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«사변» : LegalTerm .militaryCrimes :=
  ⟨"사변", "제2조제7호", "“사변”이란 전시에 준하는 동란(動亂)상태로서 전국 또는 지역별로 계엄이 선포된 기간을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제60조제3항. 집단을 이루지 않은 제1항 공동범의 동일 단위 형 가중분 상한. -/
abbrev jointOffense (groupFormed offense : Prop) (people baseUnits increment : Nat) : Prop :=
  ¬groupFormed ∧ people ≥ 2 ∧ offense → 2 * increment ≤ baseUnits

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제1조제3항. 적용대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem1p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제1조제4항. 적용대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem1p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제5조제2호. 반란 중 ‘7년 이상’. -/
abbrev bound5i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제5조제3호. 반란 중 ‘7년 이하’. -/
abbrev bound5i3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제8조제1항. 예비, 음모, 선동, 선전 중 ‘5년 이상’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제1항. 반란 불보고 중 ‘2년 이하’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제2항. 반란 불보고 중 ‘7년 이하’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제13조제3항. 간첩 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조. 일반이적 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제14조. 일반이적 중 ‘5년 이상’. -/
abbrev bound14 (years : Nat) : Prop :=
  years ≥ 5

/-- 제16조제1항. 예비, 음모, 선동, 선전 중 ‘3년 이상’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제20조. 불법 진퇴 중 ‘7년 이상’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≥ 7

/-- 제24조제2호. 직무유기 중 ‘5년 이상’. -/
abbrev bound24i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제24조제3호. 직무유기 중 ‘3년 이하’. -/
abbrev bound24i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 예비, 음모 중 ‘3년 이상’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≥ 3

/-- 제27조제2호. 지휘관의 수소 이탈 중 ‘5년 이상’. -/
abbrev bound27i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제27조제3호. 지휘관의 수소 이탈 중 ‘3년 이하’. -/
abbrev bound27i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제1호. 초병의 수소 이탈 중 ‘10년 이상’. -/
abbrev bound28i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제28조제2호. 초병의 수소 이탈 중 ‘1년 이상’. -/
abbrev bound28i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조제3호. 초병의 수소 이탈 중 ‘2년 이하’. -/
abbrev bound28i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제1항제1호. 군무 이탈 중 ‘10년 이상’. -/
abbrev bound30p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제30조제1항제2호. 군무 이탈 중 ‘5년 이상’. -/
abbrev bound30p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제30조제1항제3호. 군무 이탈 중 ‘1년 이상 10년 이하’. -/
abbrev bound30p1i3 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제32조제1호. 이탈자 비호 중 ‘5년 이하’. -/
abbrev bound32i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조제2호. 이탈자 비호 중 ‘3년 이하’. -/
abbrev bound32i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조. 근무 태만 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조. 근무 태만 중 ‘1년 이상’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≥ 1

/-- 제36조제1호. 비행군기 문란 중 ‘1년 이상’. -/
abbrev bound36i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제36조제2호. 비행군기 문란 중 ‘3년 이하’. -/
abbrev bound36i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제3호. 비행군기 문란 중 ‘1년 이하’. -/
abbrev bound36i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조제1호. 위계로 인한 항행 위험 중 ‘5년 이상’. -/
abbrev bound37i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제37조제2호. 위계로 인한 항행 위험 중 ‘2년 이상’. -/
abbrev bound37i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제38조제1항제1호. 거짓 명령, 통보, 보고 중 ‘5년 이상’. -/
abbrev bound38p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제38조제1항제2호. 거짓 명령, 통보, 보고 중 ‘7년 이하’. -/
abbrev bound38p1i2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제38조제1항제3호. 거짓 명령, 통보, 보고 중 ‘1년 이하’. -/
abbrev bound38p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제1항제1호. 초령 위반 중 ‘2년 이상’. -/
abbrev bound40p1i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제40조제1항제2호. 초령 위반 중 ‘5년 이하’. -/
abbrev bound40p1i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조제1항제3호. 초령 위반 중 ‘2년 이하’. -/
abbrev bound40p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조제1항제1호. 근무 기피 목적의 사술 중 ‘5년 이상’. -/
abbrev bound41p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제41조제1항제2호. 근무 기피 목적의 사술 중 ‘3년 이하’. -/
abbrev bound41p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제2항제1호. 근무 기피 목적의 사술 중 ‘10년 이하’. -/
abbrev bound41p2i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제41조제2항제2호. 근무 기피 목적의 사술 중 ‘1년 이하’. -/
abbrev bound41p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제1항. 유해 음식물 공급 중 ‘10년 이하’. -/
abbrev bound42p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제42조제2항. 유해 음식물 공급 중 ‘5년 이상’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제42조제3항. 유해 음식물 공급 중 ‘5년 이하’. -/
abbrev bound42p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제42조제4항. 유해 음식물 공급 중 ‘5년 이상’. -/
abbrev bound42p4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제43조. 출병 거부 중 ‘7년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 7

/-- 제44조제1호. 항명 중 ‘10년 이상’. -/
abbrev bound44i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제44조제2호. 항명 중 ‘1년 이상 7년 이하’. -/
abbrev bound44i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 7

/-- 제44조제3호. 항명 중 ‘3년 이하’. -/
abbrev bound44i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제2호. 집단 항명 중 ‘7년 이상’. -/
abbrev bound45i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제45조제2호. 집단 항명 중 ‘1년 이상’. -/
abbrev bound45i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제45조제3호. 집단 항명 중 ‘3년 이상’. -/
abbrev bound45i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제45조제3호. 집단 항명 중 ‘7년 이하’. -/
abbrev bound45i3n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제46조. 상관의 제지 불복종 중 ‘3년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조. 명령 위반 중 ‘2년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 2

/-- 제48조제1호. 상관에 대한 폭행, 협박 중 ‘1년 이상 10년 이하’. -/
abbrev bound48i1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제48조제2호. 상관에 대한 폭행, 협박 중 ‘5년 이하’. -/
abbrev bound48i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조제1항제1호. 상관에 대한 집단 폭행, 협박 등 중 ‘10년 이상’. -/
abbrev bound49p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제49조제1항제1호. 상관에 대한 집단 폭행, 협박 등 중 ‘3년 이상’. -/
abbrev bound49p1i1n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제49조제1항제2호. 상관에 대한 집단 폭행, 협박 등 중 ‘5년 이상’. -/
abbrev bound49p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제49조제1항제2호. 상관에 대한 집단 폭행, 협박 등 중 ‘1년 이상’. -/
abbrev bound49p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제49조제2항. 상관에 대한 집단 폭행, 협박 등 중 ‘2명 이상’. -/
abbrev bound49p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제50조제1호. 상관에 대한 특수 폭행, 협박 중 ‘5년 이상’. -/
abbrev bound50i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제50조제2호. 상관에 대한 특수 폭행, 협박 중 ‘2년 이상’. -/
abbrev bound50i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제52조제1항제1호. 상관에 대한 폭행치사상 중 ‘10년 이상’. -/
abbrev bound52p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제52조제1항제2호. 상관에 대한 폭행치사상 중 ‘5년 이상’. -/
abbrev bound52p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제52조제1항제3호. 상관에 대한 폭행치사상 중 ‘5년 이상’. -/
abbrev bound52p1i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제52조제2항제1호. 상관에 대한 폭행치사상 중 ‘3년 이상’. -/
abbrev bound52p2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조제2항제2호. 상관에 대한 폭행치사상 중 ‘1년 이상’. -/
abbrev bound52p2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제52조의2제1호. 상관에 대한 상해 중 ‘3년 이상’. -/
abbrev bound52s2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조의2제2호. 상관에 대한 상해 중 ‘1년 이상’. -/
abbrev bound52s2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제52조의3제1항제1호. 상관에 대한 집단상해 등 중 ‘10년 이상’. -/
abbrev bound52s3p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제52조의3제1항제1호. 상관에 대한 집단상해 등 중 ‘5년 이상’. -/
abbrev bound52s3p1i1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제52조의3제1항제2호. 상관에 대한 집단상해 등 중 ‘7년 이상’. -/
abbrev bound52s3p1i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제52조의3제1항제2호. 상관에 대한 집단상해 등 중 ‘3년 이상’. -/
abbrev bound52s3p1i2n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조의3제2항. 상관에 대한 집단상해 등 중 ‘2명 이상’. -/
abbrev bound52s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제52조의4제1호. 상관에 대한 특수상해 중 ‘10년 이상’. -/
abbrev bound52s4i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제52조의4제2호. 상관에 대한 특수상해 중 ‘3년 이상’. -/
abbrev bound52s4i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조의5제1호. 상관에 대한 중상해 중 ‘10년 이상’. -/
abbrev bound52s5i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제52조의5제2호. 상관에 대한 중상해 중 ‘3년 이상’. -/
abbrev bound52s5i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조의5제2호. 상관에 대한 중상해 중 ‘7년 이상’. -/
abbrev bound52s5i2n2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제52조의5제3호. 상관에 대한 중상해 중 ‘3년 이상’. -/
abbrev bound52s5i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조의6제1호. 상관에 대한 상해치사 중 ‘10년 이상’. -/
abbrev bound52s6i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제52조의6제2호. 상관에 대한 상해치사 중 ‘5년 이상’. -/
abbrev bound52s6i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제52조의6제3호. 상관에 대한 상해치사 중 ‘5년 이상’. -/
abbrev bound52s6i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제53조제2항. 상관 살해와 예비, 음모 중 ‘1년 이상’. -/
abbrev bound53p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제54조제1호. 초병에 대한 폭행, 협박 중 ‘7년 이하’. -/
abbrev bound54i1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제54조제2호. 초병에 대한 폭행, 협박 중 ‘5년 이하’. -/
abbrev bound54i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제55조제1항제1호. 초병에 대한 집단 폭행, 협박 등 중 ‘5년 이상’. -/
abbrev bound55p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제55조제1항제1호. 초병에 대한 집단 폭행, 협박 등 중 ‘3년 이상’. -/
abbrev bound55p1i1n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제55조제1항제2호. 초병에 대한 집단 폭행, 협박 등 중 ‘2년 이상’. -/
abbrev bound55p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제55조제1항제2호. 초병에 대한 집단 폭행, 협박 등 중 ‘1년 이상’. -/
abbrev bound55p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제55조제2항. 초병에 대한 집단 폭행, 협박 등 중 ‘2명 이상’. -/
abbrev bound55p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제56조제1호. 초병에 대한 특수 폭행, 협박 중 ‘3년 이상’. -/
abbrev bound56i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제56조제2호. 초병에 대한 특수 폭행, 협박 중 ‘1년 이상’. -/
abbrev bound56i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제58조제1항제1호. 초병에 대한 폭행치사상 중 ‘5년 이상’. -/
abbrev bound58p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조제1항제2호. 초병에 대한 폭행치사상 중 ‘3년 이상’. -/
abbrev bound58p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제58조제1항제2호. 초병에 대한 폭행치사상 중 ‘5년 이상’. -/
abbrev bound58p1i2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조제1항제3호. 초병에 대한 폭행치사상 중 ‘3년 이상’. -/
abbrev bound58p1i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제58조제1항제3호. 초병에 대한 폭행치사상 중 ‘5년 이상’. -/
abbrev bound58p1i3n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조제2항제1호. 초병에 대한 폭행치사상 중 ‘3년 이상’. -/
abbrev bound58p2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제58조제2항제1호. 초병에 대한 폭행치사상 중 ‘5년 이상’. -/
abbrev bound58p2i1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조제2항제2호. 초병에 대한 폭행치사상 중 ‘1년 이상’. -/
abbrev bound58p2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제58조의2제1호. 초병에 대한 상해 중 ‘3년 이상’. -/
abbrev bound58s2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제58조의2제2호. 초병에 대한 상해 중 ‘1년 이상’. -/
abbrev bound58s2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제58조의3제1항제1호. 초병에 대한 집단상해 등 중 ‘7년 이상’. -/
abbrev bound58s3p1i1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제58조의3제1항제1호. 초병에 대한 집단상해 등 중 ‘5년 이상’. -/
abbrev bound58s3p1i1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조의3제1항제2호. 초병에 대한 집단상해 등 중 ‘5년 이상’. -/
abbrev bound58s3p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조의3제1항제2호. 초병에 대한 집단상해 등 중 ‘3년 이상’. -/
abbrev bound58s3p1i2n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제58조의3제2항. 초병에 대한 집단상해 등 중 ‘2명 이상’. -/
abbrev bound58s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제58조의4제1호. 초병에 대한 특수상해 중 ‘5년 이상’. -/
abbrev bound58s4i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조의4제2호. 초병에 대한 특수상해 중 ‘3년 이상’. -/
abbrev bound58s4i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제58조의5제1호. 초병에 대한 중상해 중 ‘5년 이상’. -/
abbrev bound58s5i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조의5제2호. 초병에 대한 중상해 중 ‘2년 이상’. -/
abbrev bound58s5i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제58조의6제1호. 초병에 대한 상해치사 중 ‘5년 이상’. -/
abbrev bound58s6i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조의6제2호. 초병에 대한 상해치사 중 ‘3년 이상’. -/
abbrev bound58s6i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제58조의6제2호. 초병에 대한 상해치사 중 ‘5년 이상’. -/
abbrev bound58s6i2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조의6제3호. 초병에 대한 상해치사 중 ‘3년 이상’. -/
abbrev bound58s6i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제58조의6제3호. 초병에 대한 상해치사 중 ‘5년 이상’. -/
abbrev bound58s6i3n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제59조제2항. 초병살해와 예비, 음모 중 ‘1년 이상 10년 이하’. -/
abbrev bound59p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제60조제1항제1호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘7년 이하’. -/
abbrev bound60p1i1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제60조제1항제2호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘5년 이하’. -/
abbrev bound60p1i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제60조제1항제2호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p1i2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제2항제1호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘3년 이상’. -/
abbrev bound60p2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제60조제2항제2호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘1년 이상’. -/
abbrev bound60p2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제60조제3항. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘2명 이상’. -/
abbrev bound60p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제60조제4항제1호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘5년 이상’. -/
abbrev bound60p4i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제60조제4항제2호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘3년 이상’. -/
abbrev bound60p4i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제60조제4항제2호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘5년 이상’. -/
abbrev bound60p4i2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제60조제4항제3호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘3년 이상’. -/
abbrev bound60p4i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제60조제4항제3호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘5년 이상’. -/
abbrev bound60p4i3n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제60조제5항제1호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘3년 이상’. -/
abbrev bound60p5i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제60조제5항제2호. 직무수행 중인 군인등에 대한 폭행, 협박 등 중 ‘1년 이상’. -/
abbrev bound60p5i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제60조의2제1호. 직무수행 중인 군인등에 대한 상해 중 ‘3년 이상’. -/
abbrev bound60s2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제60조의2제2호. 직무수행 중인 군인등에 대한 상해 중 ‘1년 이상’. -/
abbrev bound60s2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제60조의3제1항제1호. 직무수행 중인 군인등에 대한 집단상해 등 중 ‘5년 이상’. -/
abbrev bound60s3p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제60조의3제1항제2호. 직무수행 중인 군인등에 대한 집단상해 등 중 ‘3년 이상’. -/
abbrev bound60s3p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제60조의3제2항. 직무수행 중인 군인등에 대한 집단상해 등 중 ‘2명 이상’. -/
abbrev bound60s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제60조의4제1호. 직무수행 중인 군인등에 대한 중상해 중 ‘5년 이상’. -/
abbrev bound60s4i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제60조의4제2호. 직무수행 중인 군인등에 대한 중상해 중 ‘2년 이상’. -/
abbrev bound60s4i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제60조의5제1호. 직무수행 중인 군인등에 대한 상해치사 중 ‘5년 이상’. -/
abbrev bound60s5i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제60조의5제2호. 직무수행 중인 군인등에 대한 상해치사 중 ‘3년 이상’. -/
abbrev bound60s5i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제60조의5제2호. 직무수행 중인 군인등에 대한 상해치사 중 ‘5년 이상’. -/
abbrev bound60s5i2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제60조의5제3호. 직무수행 중인 군인등에 대한 상해치사 중 ‘3년 이상’. -/
abbrev bound60s5i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제60조의5제3호. 직무수행 중인 군인등에 대한 상해치사 중 ‘5년 이상’. -/
abbrev bound60s5i3n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제60조의6. 군인등에 대한 폭행죄, 협박죄의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제61조제1호. 특수소요 중 ‘3년 이상’. -/
abbrev bound61i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제61조제2호. 특수소요 중 ‘1년 이상 10년 이하’. -/
abbrev bound61i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제61조제3호. 특수소요 중 ‘2년 이하’. -/
abbrev bound61i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제62조제1항. 가혹행위 중 ‘5년 이하’. -/
abbrev bound62p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제62조제2항. 가혹행위 중 ‘3년 이하’. -/
abbrev bound62p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조제2항. 가혹행위 중 ‘700만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 7000000

/-- 제64조제1항. 상관 모욕 등 중 ‘2년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조제2항. 상관 모욕 등 중 ‘3년 이하’. -/
abbrev bound64p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제64조제3항. 상관 모욕 등 중 ‘3년 이하’. -/
abbrev bound64p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제64조제4항. 상관 모욕 등 중 ‘5년 이하’. -/
abbrev bound64p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제65조. 초병 모욕 중 ‘1년 이하’. -/
abbrev bound65 (years : Nat) : Prop :=
  years ≤ 1

/-- 제66조제1항. 군용시설 등에 대한 방화 중 ‘10년 이상’. -/
abbrev bound66p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제66조제2항제1호. 군용시설 등에 대한 방화 중 ‘7년 이상’. -/
abbrev bound66p2i1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제66조제2항제2호. 군용시설 등에 대한 방화 중 ‘5년 이상’. -/
abbrev bound66p2i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제67조제1호. 노적 군용물에 대한 방화 중 ‘7년 이상’. -/
abbrev bound67i1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제67조제2호. 노적 군용물에 대한 방화 중 ‘3년 이상’. -/
abbrev bound67i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제69조. 군용시설 등 손괴 중 ‘2년 이상’. -/
abbrev bound69 (years : Nat) : Prop :=
  years ≥ 2

/-- 제70조. 노획물 훼손 중 ‘1년 이상 10년 이하’. -/
abbrev bound70 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제71조제1항. 함선ㆍ항공기의 복몰 또는 손괴 중 ‘5년 이상’. -/
abbrev bound71p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제71조제3항. 함선ㆍ항공기의 복몰 또는 손괴 중 ‘10년 이상’. -/
abbrev bound71p3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제73조제1항. 과실범 중 ‘5년 이하’. -/
abbrev bound73p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제73조제1항. 과실범 중 ‘300만원 이하’(원 단위). -/
abbrev amount73p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제73조제2항. 과실범 중 ‘7년 이하’. -/
abbrev bound73p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제73조제2항. 과실범 중 ‘500만원 이하’(원 단위). -/
abbrev amount73p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제74조. 군용물 분실 중 ‘5년 이하’. -/
abbrev bound74 (years : Nat) : Prop :=
  years ≤ 5

/-- 제74조. 군용물 분실 중 ‘300만원 이하’(원 단위). -/
abbrev amount74 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제75조제1항제1호. 군용물 등 범죄에 대한 형의 가중 중 ‘5년 이상’. -/
abbrev bound75p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제75조제1항제2호. 군용물 등 범죄에 대한 형의 가중 중 ‘1년 이상’. -/
abbrev bound75p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제75조제3항. 군용물 등 범죄에 대한 형의 가중 중 ‘3천만원 이하’(원 단위). -/
abbrev amount75p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제76조. 예비, 음모 중 ‘7년 이하’. -/
abbrev bound76 (years : Nat) : Prop :=
  years ≤ 7

/-- 제78조제1호. 초소 침범 중 ‘1년 이상 5년 이하’. -/
abbrev bound78i1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제78조제2호. 초소 침범 중 ‘3년 이하’. -/
abbrev bound78i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제3호. 초소 침범 중 ‘1년 이하’. -/
abbrev bound78i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조. 무단 이탈 중 ‘1년 이하’. -/
abbrev bound79 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조. 무단 이탈 중 ‘300만원 이하’(원 단위). -/
abbrev amount79 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제80조제1항. 군사기밀 누설 중 ‘10년 이하’. -/
abbrev bound80p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제80조제2항. 군사기밀 누설 중 ‘3년 이하’. -/
abbrev bound80p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제80조제2항. 군사기밀 누설 중 ‘700만원 이하’(원 단위). -/
abbrev amount80p2 (won : Nat) : Prop :=
  won ≤ 7000000

/-- 제81조. 암호 부정사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem81 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조. 암호 부정사용 중 ‘2년 이상’. -/
abbrev bound81 (years : Nat) : Prop :=
  years ≥ 2

/-- 제82조제1항. 약탈 중 ‘3년 이상’. -/
abbrev bound82p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제82조제2항. 약탈 중 ‘1년 이상’. -/
abbrev bound82p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제83조제2항. 약탈로 인한 치사상 중 ‘7년 이상’. -/
abbrev bound83p2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제86조. 포로 중 ‘2년 이하’. -/
abbrev bound86 (years : Nat) : Prop :=
  years ≤ 2

/-- 제87조. 간수자의 포로 도주 원조 중 ‘3년 이상’. -/
abbrev bound87 (years : Nat) : Prop :=
  years ≥ 3

/-- 제88조제1항. 포로 도주 원조 중 ‘10년 이하’. -/
abbrev bound88p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제88조제2항. 포로 도주 원조 중 ‘7년 이하’. -/
abbrev bound88p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제89조. 포로 탈취 중 ‘2년 이상’. -/
abbrev bound89 (years : Nat) : Prop :=
  years ≥ 2

/-- 제90조. 도주포로 비호 중 ‘5년 이하’. -/
abbrev bound90 (years : Nat) : Prop :=
  years ≤ 5

/-- 제92조. 강간 중 ‘5년 이상’. -/
abbrev bound92 (years : Nat) : Prop :=
  years ≥ 5

/-- 제92조의2. 유사강간 중 ‘3년 이상’. -/
abbrev bound92s2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제92조의3. 강제추행 중 ‘1년 이상’. -/
abbrev bound92s3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제92조의6. 추행 중 ‘2년 이하’. -/
abbrev bound92s6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제92조의7. 강간 등 상해ㆍ치상 중 ‘7년 이상’. -/
abbrev bound92s7 (years : Nat) : Prop :=
  years ≥ 7

/-- 제92조의8. 강간 등 살인ㆍ치사 중 ‘10년 이상’. -/
abbrev bound92s8 (years : Nat) : Prop :=
  years ≥ 10

/-- 제93조. 부하범죄 부진정 중 ‘3년 이하’. -/
abbrev bound93 (years : Nat) : Prop :=
  years ≤ 3

/-- 제94조제1항. 정치 관여 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제94조제1항. 정치 관여 중 ‘5년 이하’. -/
abbrev bound94p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제94조제1항. 정치 관여 중 ‘5년 이하’. -/
abbrev bound94p1n2 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.MilitaryCrimes
