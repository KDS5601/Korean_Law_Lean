import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 잡지 등 정기간행물의 진흥에 관한 법률 -/

namespace KoreanLaw.Periodicals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«정기간행물» : LegalTerm .periodicals :=
  ⟨"정기간행물", "제2조제1호", "“정기간행물”이란 동일한 제호로 연 2회 이상 계속적으로 발행하는 간행물로서 「신문 등의 진흥에 관한 법률」 제2조에 따른 신문을 제외한 다음 각 목의 것을 말한다.\n가. 잡지 : 정치ㆍ경제ㆍ사회ㆍ문화ㆍ시사ㆍ산업ㆍ과학ㆍ종교ㆍ교육ㆍ체육 등 전체분야 또는 특정분야에 관한 보도ㆍ논평ㆍ여론 및 정보 등을 전파하기 위하여 동일한 제호로 월 1회 이하 정기적으로 발행하는 책자 형태의 간행물\n나. 정보간행물 : 보도ㆍ논평 또는 여론 형성의 목적 없이 일상생활 또는 특정사항에 대한 안내ㆍ고지 등 정보전달의 목적으로 발행되는 간행물\n다. 전자간행물 : 통신망을 이용하지 아니하고 컴퓨터 등의 정보처리장치를 이용하여 읽거나 보고 들을 수 있도록 전자적으로 발행한 간행물\n라. 기타간행물 : 월 1회 이하 발행되는 간행물 중 책자 형태가 아닌 간행물"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정기간행물사업자» : LegalTerm .periodicals :=
  ⟨"정기간행물사업자", "제2조제2호", "“정기간행물사업자”란 정기간행물을 발행하는 자로서 제15조제1항 또는 제16조제1항에 따라 등록을 하거나 신고를 한 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«발행인» : LegalTerm .periodicals :=
  ⟨"발행인", "제2조제3호", "“발행인”이란 정기간행물을 발행하는 대표자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«편집인» : LegalTerm .periodicals :=
  ⟨"편집인", "제2조제4호", "“편집인”이란 정기간행물의 편집에 관하여 책임을 지는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지사» : LegalTerm .periodicals :=
  ⟨"지사", "제2조제5호", "“지사” 또는 “지국”이란 기사취재 등을 목적으로 정기간행물의 발행소 소재지 외의 지역에 설치된 사무소를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지국» : LegalTerm .periodicals :=
  ⟨"지국", "제2조제5호", "“지사” 또는 “지국”이란 기사취재 등을 목적으로 정기간행물의 발행소 소재지 외의 지역에 설치된 사무소를 말한다."⟩

/-- 제9조. 설치 선언. -/
def «설치».«정기간행물자문위원회» : Institution .periodicals :=
  ⟨"정기간행물자문위원회", "제9조", .optional, "정기간행물의 건전한 발전과 정기간행물산업의 진흥을 위하여 문화체육관광부에 정기간행물자문위원회(이하 “위원회”라 한다)를 둘 수 있다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«등록ㆍ신고취소심의위원회» : Institution .periodicals :=
  ⟨"등록ㆍ신고취소심의위원회", "제26조제1항", .required, "제24조에 따른 발행정지 명령, 취소심판 청구 및 제25조에 따른 등록ㆍ신고취소처분의 공정하고 객관적인 심의를 위하여 등록ㆍ신고관청 소속으로 등록ㆍ신고취소심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조제2항. 등록·신고관청의 제1항 신고 수리 여부 통지. -/
abbrev acceptance (received informed : Prop) (daysFromReceipt : Nat) : Prop :=
  received → informed ∧ daysFromReceipt ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘정기간행물’의 정의 중 ‘2회 이상’. -/
abbrev bound2i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제7조제1항. 정기간행물 진흥시책의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 정기간행물 진흥시책의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제10조제3항제4호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound10p3i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제13조제1항. 우수 정기간행물에 대한 지원 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제2항. 신고 중 ‘25일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 25

/-- 제17조제1항. 폐업 및 직권 말소 중 ‘1개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제20조제1항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제20조제2항. 결격사유 등 중 ‘1개월 이내’. -/
abbrev bound20p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제20조제3항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제3항제3호. 결격사유 등 중 ‘100분의 50 이상’. -/
abbrev ratio20p3i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제21조. 외국자금의 출자 중 ‘15일 이내’. -/
abbrev bound21 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조제1항. 영업의 승계 중 ‘30일 이내’. -/
abbrev bound22p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제2항. 영업의 승계 중 ‘20일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제24조제1항. 등록ㆍ신고취소의 심판청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 등록ㆍ신고취소의 심판청구 등 중 ‘3개월 이하’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조제1항. 등록ㆍ신고취소의 심판청구 등 중 ‘3회 이하’. -/
abbrev bound24p1n2 (times : Nat) : Prop :=
  times ≤ 3

/-- 제24조제2항. 등록ㆍ신고취소의 심판청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 등록ㆍ신고취소의 심판청구 등 중 ‘6개월 이하’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제2항. 등록ㆍ신고취소의 심판청구 등 중 ‘6회 이하’. -/
abbrev bound24p2n2 (times : Nat) : Prop :=
  times ≤ 6

/-- 제24조제3항. 등록ㆍ신고취소의 심판청구 등 중 ‘3개월 이내’. -/
abbrev bound24p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조. 직권 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제2호. 직권 취소 중 ‘1년 이상’. -/
abbrev bound25i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제2호. 직권 취소 중 ‘2년 이상’. -/
abbrev bound25i2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제28조. 정기간행물 제호의 사용제한 중 ‘2년 이내’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제2항. 외국 정기간행물 지사 등의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조. 벌칙 중 ‘1년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제33조제1항. 과태료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제1항. 과태료 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제33조제2항. 과태료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 과태료 등 중 ‘300만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Periodicals
