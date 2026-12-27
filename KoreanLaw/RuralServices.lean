import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농촌 지역 공동체 기반 경제ㆍ사회 서비스 활성화에 관한 법률 -/

namespace KoreanLaw.RuralServices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농촌» : LegalTerm .ruralServices :=
  ⟨"농촌", "제2조제1호", "“농촌”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호에 따른 농촌을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농촌 경제ㆍ사회 서비스» : LegalTerm .ruralServices :=
  ⟨"농촌 경제ㆍ사회 서비스", "제2조제2호", "“농촌 경제ㆍ사회 서비스”란 농촌 주민 등이 일상생활을 하는 데 필요한 다음 각 목의 서비스를 말한다.\n가. 일자리ㆍ소득 관련 서비스\n나. 「농어업인 삶의 질 향상 및 농어촌지역 개발촉진에 관한 특별법」 제3조제5호에 따른 공공서비스와 「사회보장기본법」 제3조제4호에 따른 사회서비스 중 고용ㆍ주거ㆍ교통ㆍ교육ㆍ보건의료ㆍ복지ㆍ환경ㆍ문화ㆍ정보통신 서비스 및 그 밖에 이에 준하는 서비스"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농촌 서비스 공동체» : LegalTerm .ruralServices :=
  ⟨"농촌 서비스 공동체", "제2조제3호", "“농촌 서비스 공동체”란 농촌 경제ㆍ사회 서비스 부족 문제 등을 해결하는 데 기여하기 위하여 농촌 주민 등이 자발적으로 결성한 단체로 제9조에 따른 농촌 서비스 지역 공동체와 제12조에 따른 농촌 서비스 특화 공동체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사회적 농업» : LegalTerm .ruralServices :=
  ⟨"사회적 농업", "제2조제4호", "“사회적 농업”이란 농업을 통하여 「사회적기업 육성법」 제2조제2호에 따른 취약계층 및 그 밖에 대통령령으로 정하는 사람에게 돌봄, 치유, 교육 및 고용 등의 서비스를 제공하는 활동을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사회적 농장» : LegalTerm .ruralServices :=
  ⟨"사회적 농장", "제2조제5호", "“사회적 농장”이란 사회적 농업을 실천하는 법인 또는 단체로서 제13조제1항에 따라 지정받은 농장을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«농촌 재능나눔활동» : LegalTerm .ruralServices :=
  ⟨"농촌 재능나눔활동", "제2조제6호", "“농촌 재능나눔활동”이란 농촌 경제ㆍ사회 서비스 부족 문제 등 해결에 기여함에 있어서는 개인이나 단체가 가진 지식ㆍ경험ㆍ기술 등 재능을 자발적으로 제공하는 활동을 말한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«농촌 경제ㆍ사회 서비스 활성화 지역위원회» : Institution .ruralServices :=
  ⟨"농촌 경제ㆍ사회 서비스 활성화 지역위원회", "제17조제1항", .optional, "시장ㆍ군수ㆍ구청장은 기초지방자치단체 차원에서 지역 내 농촌 경제ㆍ사회 서비스 활성화를 위한 정책을 발굴하고 중요한 사항을 심의하기 위하여 농촌 경제ㆍ사회 서비스 활성화 지역위원회(이하 “지역위원회”라 한다)를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제2항. 지역위원회 규모 및 위원장 호선. -/
abbrev composition (electedFromMembers : Prop) (members chairs : Nat) : Prop :=
  chairs = 1 ∧ 5 ≤ members ∧ members ≤ 10 ∧ electedFromMembers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 활성화 계획의 수립 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 활성화 계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제1항. 시ㆍ도 계획 및 시ㆍ군 계획의 수립 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제2항. 시ㆍ도 계획 및 시ㆍ군 계획의 수립 중 ‘3년마다’. -/
abbrev cycle6p2 (years : Nat) : Prop :=
  years = 3

/-- 제8조제4항. 농촌 주민 등의 역량 강화 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제4항. 농촌 주민 등의 역량 강화 지원 중 ‘6개월 이내’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제8조제4항제4호. 농촌 주민 등의 역량 강화 지원 중 ‘1년 이상’. -/
abbrev bound8p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제2항. 농촌 서비스 지역 공동체의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제11조제1항. 농촌 서비스 지역 공동체의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항제3호. 농촌 서비스 지역 공동체의 지정 취소 중 ‘1년 이상’. -/
abbrev bound11p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조제2항. 농촌 서비스 특화 공동체 육성 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제12조제2항제1호. 농촌 서비스 특화 공동체 육성 중 ‘5인 이상’. -/
abbrev bound12p2i1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제13조제1항. 사회적 농장 지정 등 중 각 호의 결합(모두). -/
abbrev allItems13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제13조제4항. 사회적 농장 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제4항제3호. 사회적 농장 지정 등 중 ‘1년 이상’. -/
abbrev bound13p4i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제2항. 농촌 경제ㆍ사회 서비스 활성화 전국지원기관 중 각 호의 결합(모두). -/
abbrev allItems16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제16조제6항. 농촌 경제ㆍ사회 서비스 활성화 전국지원기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제6항. 농촌 경제ㆍ사회 서비스 활성화 전국지원기관 중 ‘6개월 이내’. -/
abbrev bound16p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제2항. 농촌 경제ㆍ사회 서비스 활성화 지역위원회 중 ‘5명 이상 10명 이내’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 10

/-- 제17조제3항. 농촌 경제ㆍ사회 서비스 활성화 지역위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항. 농촌 경제ㆍ사회 서비스 활성화 지역지원기관 중 각 호의 결합(모두). -/
abbrev allItems18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제18조제6항. 농촌 경제ㆍ사회 서비스 활성화 지역지원기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제6항. 농촌 경제ㆍ사회 서비스 활성화 지역지원기관 중 ‘6개월 이내’. -/
abbrev bound18p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RuralServices
