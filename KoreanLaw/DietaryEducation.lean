import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 식생활교육지원법 -/

namespace KoreanLaw.DietaryEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«식생활» : LegalTerm .dietaryEducation :=
  ⟨"식생활", "제2조제1호", "\"식생활\"이란 식품의 생산, 조리, 가공, 식사용구, 상차림, 식습관, 식사예절, 식품의 선택과 소비 등 음식물의 섭취와 관련된 유ㆍ무형의 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«식생활 교육» : LegalTerm .dietaryEducation :=
  ⟨"식생활 교육", "제2조제2호", "\"식생활 교육\"이란 개인 또는 집단으로 하여금 올바른 식생활을 자발적으로 실천할 수 있도록 하는 교육을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전통 식생활 문화» : LegalTerm .dietaryEducation :=
  ⟨"전통 식생활 문화", "제2조제3호", "\"전통 식생활 문화\"란 우리 민족 고유의 식생활과 관련된 생활양식이나 행동양식으로서 국가적 차원에서 진흥시킬만한 전통적이고 문화적 가치가 있다고 인정되는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«학교» : LegalTerm .dietaryEducation :=
  ⟨"학교", "제2조제4호", "\"학교\"란 「유아교육법」 제2조와 「초ㆍ중등교육법」 제2조에 따른 학교를 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«국가 식생활 교육 위원회» : Institution .dietaryEducation :=
  ⟨"국가 식생활 교육 위원회", "제18조제1항", .required, "식생활 교육에 관한 제2항 각 호의 사항을 심의하기 위하여 농림축산식품부장관 소속으로 국가 식생활 교육 위원회(이하 \"국가위원회\"라 한다)를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구 식생활 교육 위원회» : Institution .dietaryEducation :=
  ⟨"시ㆍ군ㆍ구 식생활 교육 위원회", "제20조제1항", .optional, "시ㆍ도계획 및 시ㆍ군ㆍ구계획의 심의, 추진 실적 점검과 평가 등을 위하여 시ㆍ도 식생활 교육 위원회(이하 \"시ㆍ도위원회\"라 한다)와 시ㆍ군ㆍ구 식생활 교육 위원회(이하 \"시ㆍ군ㆍ구위원회\"라 한다)를 둘 수 있다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«시ㆍ도 식생활 교육 위원회» : Institution .dietaryEducation :=
  ⟨"시ㆍ도 식생활 교육 위원회", "제20조제1항", .optional, "시ㆍ도계획 및 시ㆍ군ㆍ구계획의 심의, 추진 실적 점검과 평가 등을 위하여 시ㆍ도 식생활 교육 위원회(이하 \"시ㆍ도위원회\"라 한다)와 시ㆍ군ㆍ구 식생활 교육 위원회(이하 \"시ㆍ군ㆍ구위원회\"라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제14조제1항. 식생활 교육 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle14p1 (years : Nat) : Prop :=
  years = 5

/-- 제16조제1항. 시ㆍ도계획 및 시ㆍ군ㆍ구계획의 수립 중 ‘5년마다’. -/
abbrev cycle16p1 (years : Nat) : Prop :=
  years = 5

/-- 제16조제2항. 시ㆍ도계획 및 시ㆍ군ㆍ구계획의 수립 중 ‘5년마다’. -/
abbrev cycle16p2 (years : Nat) : Prop :=
  years = 5

/-- 제17조제1항. 식생활 교육의 평가 등 중 ‘5년마다’. -/
abbrev cycle17p1 (years : Nat) : Prop :=
  years = 5

/-- 제18조제3항. 국가 식생활 교육 위원회 중 ‘25명 이내’. -/
abbrev bound18p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제19조제2항. 공공기관에 대한 협조 요청 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation19p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제2항. 시ㆍ도 및 시ㆍ군ㆍ구 식생활 교육 위원회 중 ‘20명 이내’. -/
abbrev bound20p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제25조의2제5항. 식생활교육지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조의2제5항제3호. 식생활교육지원센터의 지정 등 중 ‘3개월 이상’. -/
abbrev bound25s2p5i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제26조제1항. 학교 및 어린이집에서의 식생활 교육 중 각 호의 결합(모두). -/
abbrev allItems26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제26조제1항. 학교 및 어린이집에서의 식생활 교육 중 ‘2회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제26조제1항. 학교 및 어린이집에서의 식생활 교육 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제27조제1항. 우수체험공간 등의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항제2호. 우수체험공간 등의 지정취소 중 ‘1년 이상’. -/
abbrev bound27p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.DietaryEducation
