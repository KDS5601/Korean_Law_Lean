import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 뉴스통신 진흥에 관한 법률 -/

namespace KoreanLaw.NewsAgencies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«뉴스통신» : LegalTerm .newsAgencies :=
  ⟨"뉴스통신", "제2조제1호", "“뉴스통신”이란 「전파법」에 따라 무선국(無線局)의 허가를 받거나 그 밖의 정보통신기술을 이용하여 외국의 뉴스통신사와 뉴스통신계약을 체결하고 국내외의 정치ㆍ경제ㆍ사회ㆍ문화ㆍ시사 등에 관한 보도ㆍ논평 및 여론 등을 전파하는 것을 목적으로 하는 유무선을 포괄한 송수신 또는 이를 목적으로 발행하는 간행물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«뉴스통신사업» : LegalTerm .newsAgencies :=
  ⟨"뉴스통신사업", "제2조제2호", "“뉴스통신사업”이란 뉴스통신을 업(業)으로 하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«뉴스통신사업자» : LegalTerm .newsAgencies :=
  ⟨"뉴스통신사업자", "제2조제3호", "“뉴스통신사업자”란 뉴스통신사업을 하기 위하여 제8조에 따라 등록한 자로서 뉴스통신을 경영하는 법인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«편집인» : LegalTerm .newsAgencies :=
  ⟨"편집인", "제2조제4호", "“편집인”이란 뉴스통신사업자가 선임(選任)한 사람으로서 뉴스통신의 편집에 관하여 책임을 지는 사람을 말한다."⟩

/-- 제9조의4제1항. 설치 선언. -/
def «설치».«등록취소심의위원회» : Institution .newsAgencies :=
  ⟨"등록취소심의위원회", "제9조의4제1항", .required, "제9조의3제2항에 따른 사업정지의 명령, 등록취소심판의 청구 및 같은 조 제5항에 따른 등록취소처분의 공정하고 객관적인 심의를 위하여 문화체육관광부장관 소속으로 등록취소심의위원회를 둔다."⟩

/-- 제18조의3제1항. 설치 선언. -/
def «설치».«편집위원회» : Institution .newsAgencies :=
  ⟨"편집위원회", "제18조의3제1항", .optional, "연합뉴스사는 편집위원회를 둘 수 있다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«뉴스통신진흥회» : Institution .newsAgencies :=
  ⟨"뉴스통신진흥회", "제23조제1항", .required, "뉴스통신의 진흥과 공적 책임을 실현하고 연합뉴스사의 독립성 및 공정성을 보장하기 위하여 뉴스통신진흥회를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제4항. 이사회 일반 의결은 재적 3분의 2 이상 출석과 출석 과반수 찬성, 연합뉴스사 대표이사 추천은 재적 3분의 2 이상 찬성이다. -/
abbrev resolution (recommendCEO : Bool) (v : Vote) : Prop :=
  v.valid ∧ (if recommendCEO then twoThirds v.yes v.total
    else twoThirds v.present v.total ∧ majority v.yes v.present)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제9조제2항. 결격사유 등 중 ‘1개월 이내’. -/
abbrev bound9p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제9조제4항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제4항제3호. 결격사유 등 중 ‘100분의 25 이상’. -/
abbrev ratio9p4i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 25 * base

/-- 제9조제5항. 결격사유 등 중 ‘15일 이내’. -/
abbrev bound9p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조의3제1항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의3제1항. 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound9s3p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조의3제2항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의3제2항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound9s3p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의3제3항. 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound9s3p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조의3제5항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의3제5항제1호. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound9s3p5i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의3제5항제2호. 등록취소 등 중 ‘1년 이상’. -/
abbrev bound9s3p5i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조의3제6항. 등록취소 등 중 ‘2년 이내’. -/
abbrev bound9s3p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조의5제2항. 외국 뉴스통신사의 국내 지사 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 임원의 선임 등 중 ‘5명 이내’. -/
abbrev bound14p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제18조의2제2항. 수용자의 권익 보호 중 ‘1회 이상’. -/
abbrev bound18s2p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조제1항. 경영목표와 운영계획 및 예산 중 ‘매년’의 주기. -/
abbrev annual21p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조제2항. 경영목표와 운영계획 및 예산 중 ‘매년’의 주기. -/
abbrev annual21p2 (years : Nat) : Prop :=
  years = 1

/-- 제22조제1항. 결산 및 경영실적 보고 중 ‘3개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조제2항. 결산 및 경영실적 보고 중 ‘매년’의 주기. -/
abbrev annual22p2 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems24p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제26조제2항. 임원 중 ‘30일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제4항. 이사회의 구성 등 중 ‘3분의 2 이상’. -/
abbrev ratio29p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제29조제4항. 이사회의 구성 등 중 ‘3분의 2 이상’. -/
abbrev ratio29p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제32조제3항. 뉴스통신진흥자금 중 ‘100분의 10 이내’. -/
abbrev ratio32p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제32조제4항. 뉴스통신진흥자금 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조의2제2항. 경영실적 평가 등 중 ‘매년’의 주기. -/
abbrev annual32s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제33조제2항. 예산서 및 결산서의 제출 중 ‘3개월 이내’. -/
abbrev bound33p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle33s2 (years : Nat) : Prop :=
  years = 3

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조. 벌칙 중 ‘1년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.NewsAgencies
