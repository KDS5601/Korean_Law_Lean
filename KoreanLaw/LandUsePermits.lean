import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 토지이용 인ㆍ허가 절차 간소화를 위한 특별법 -/

namespace KoreanLaw.LandUsePermits

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«토지이용» : LegalTerm .landUsePermits :=
  ⟨"토지이용", "제2조제1호", "“토지이용”이란 토지의 사회적ㆍ경제적 가치를 증대시키기 위한 다음 각 목의 행위를 말한다.\n가. 「국토의 계획 및 이용에 관한 법률」 제56조에 따른 개발행위\n나. 「건축법」 제2조제1항제8호의 건축 및 같은 항 제9호의 대수선\n다. 「산업집적활성화 및 공장설립에 관한 법률」 제13조에 따른 공장설립등"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«토지이용 인ㆍ허가» : LegalTerm .landUsePermits :=
  ⟨"토지이용 인ㆍ허가", "제2조제2호", "“토지이용 인ㆍ허가”란 제3조 각 호의 허가ㆍ승인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«토지이용 인ㆍ허가권자» : LegalTerm .landUsePermits :=
  ⟨"토지이용 인ㆍ허가권자", "제2조제3호", "“토지이용 인ㆍ허가권자”란 제3조 각 호의 법률에 따라 토지이용 인ㆍ허가 여부를 결정할 수 있는 소관 행정기관의 장을 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«토지이용 인ㆍ허가 전담센터» : Institution .landUsePermits :=
  ⟨"토지이용 인ㆍ허가 전담센터", "제15조제1항", .optional, "토지이용 인ㆍ허가권자는 토지이용 인ㆍ허가 업무를 수행하거나 지원하기 위하여 토지이용 인ㆍ허가 전담센터를 설치ㆍ운영할 수 있다. 이 경우 별도의 토지이용 인ㆍ허가 전담센터를 설치하지 아니한 경우에는 기존 부서를 활용하여 제2항의 업무를 수행하게 하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제3항. 사전심의를 위한 협의 요청일부터 소관 위원회의 심의 완료기한. -/
abbrev advanceReview (requested complete : Prop) (days : Nat) : Prop :=
  requested → complete ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 성과보고 및 평가 중 ‘2년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 2

/-- 제8조제3항. 상담ㆍ자문 지원 중 ‘7일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제9조제2항. 사전심의 중 ‘30일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제3항. 사전심의 중 ‘30일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제6항. 사전심의 중 ‘2년 이내’. -/
abbrev bound9p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제7항. 사전심의 중 ‘10일 이내’. -/
abbrev bound9p7 (days : Nat) : Prop :=
  days ≤ 10

/-- 제9조제7항. 사전심의 중 ‘10일 이내’. -/
abbrev bound9p7n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제11조제1항제1호. 토지이용 인ㆍ허가 협의기간 등 중 ‘10일 이내’. -/
abbrev bound11p1i1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제11조제1항제1호. 토지이용 인ㆍ허가 협의기간 등 중 ‘30일 이내’. -/
abbrev bound11p1i1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제1항제2호. 토지이용 인ㆍ허가 협의기간 등 중 ‘30일 이내’. -/
abbrev bound11p1i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제2항. 통합심의위원회 중 ‘10일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제12조제4항. 통합심의위원회 중 ‘20명 이내’. -/
abbrev bound12p4 (people : Nat) : Prop :=
  people ≤ 20

/-- 제12조제7항. 통합심의위원회 중 ‘1명 이상’. -/
abbrev bound12p7 (people : Nat) : Prop :=
  people ≥ 1

/-- 제13조제1항. 합동조정회의 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조. 토지이용 인ㆍ허가 조정의 신청 중 ‘3회 이상’. -/
abbrev bound14 (times : Nat) : Prop :=
  times ≥ 3

end KoreanLaw.LandUsePermits
