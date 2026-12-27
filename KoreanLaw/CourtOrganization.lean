import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 법원조직법 -/

namespace KoreanLaw.CourtOrganization

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제20조의2. 설치 선언. -/
def «설치».«사법정책연구원» : Institution .courtOrganization :=
  ⟨"사법정책연구원", "제20조의2", .required, "사법제도 및 재판제도의 개선에 관한 연구를 하기 위하여 대법원에 사법정책연구원을 둔다."⟩

/-- 제21조. 설치 선언. -/
def «설치».«법원공무원교육원» : Institution .courtOrganization :=
  ⟨"법원공무원교육원", "제21조", .required, "법원직원ㆍ집행관 등의 연수 및 양성에 관한 사무를 관장하기 위하여 대법원에 법원공무원교육원을 둔다."⟩

/-- 제22조. 설치 선언. -/
def «설치».«법원도서관» : Institution .courtOrganization :=
  ⟨"법원도서관", "제22조", .required, "재판사무의 지원 및 법률문화의 창달을 위한 판례ㆍ법령ㆍ문헌ㆍ사료 등 정보를 조사ㆍ수집ㆍ편찬하고 이를 관리ㆍ제공하기 위하여 대법원에 법원도서관을 둔다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«사법정책자문위원회» : Institution .courtOrganization :=
  ⟨"사법정책자문위원회", "제25조제1항", .optional, "대법원장은 필요하다고 인정할 경우에는 대법원장의 자문기관으로 사법정책자문위원회를 둘 수 있다."⟩

/-- 제25조의2제1항. 설치 선언. -/
def «설치».«법관인사위원회» : Institution .courtOrganization :=
  ⟨"법관인사위원회", "제25조의2제1항", .required, "법관의 인사에 관한 중요 사항을 심의하기 위하여 대법원에 법관인사위원회(이하 “인사위원회”라 한다)를 둔다."⟩

/-- 제41조의2제1항. 설치 선언. -/
def «설치».«대법관후보추천위원회» : Institution .courtOrganization :=
  ⟨"대법관후보추천위원회", "제41조의2제1항", .required, "대법원장이 제청할 대법관 후보자의 추천을 위하여 대법원에 대법관후보추천위원회(이하 “추천위원회”라 한다)를 둔다."⟩

/-- 제48조제1항. 설치 선언. -/
def «설치».«법관징계위원회» : Institution .courtOrganization :=
  ⟨"법관징계위원회", "제48조제1항", .required, "대법원에 법관징계위원회를 둔다."⟩

/-- 제74조의5제1항. 설치 선언. -/
def «설치».«운영위원회_제74조의5제1항» : Institution .courtOrganization :=
  ⟨"운영위원회", "제74조의5제1항", .required, "사법연수원에 교육의 기본방향, 교과과정, 그 밖에 대법원규칙으로 정하는 사법연수원의 운영과 교육에 관한 중요 사항을 심의하기 위하여 운영위원회를 둔다."⟩

/-- 제76조의6제1항. 설치 선언. -/
def «설치».«운영위원회_제76조의6제1항» : Institution .courtOrganization :=
  ⟨"운영위원회", "제76조의6제1항", .required, "사법정책연구원의 운영과 연구에 관한 중요사항을 심의하기 위하여 사법정책연구원에 운영위원회를 둔다."⟩

/-- 제81조의2제1항. 설치 선언. -/
def «설치».«양형위원회» : Institution .courtOrganization :=
  ⟨"양형위원회", "제81조의2제1항", .required, "형(刑)을 정할 때 국민의 건전한 상식을 반영하고 국민이 신뢰할 수 있는 공정하고 객관적인 양형(量刑)을 실현하기 위하여 대법원에 양형위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1항. 헌법상 예외를 제외한 법률상 쟁송의 심판. -/
abbrev jurisdiction (dispute constitutionalException courtAdjudicates : Prop) :=
  dispute ∧ ¬ constitutionalException → courtAdjudicates

/-- 제3조제1항. 법원의 일곱 종류. -/
inductive Court where
  | supreme | high | patent | district | family | administrative | bankruptcy
  deriving Repr, DecidableEq

/-- 제4조제2항. 대법원장 포함 대법관 수. -/
def justicesIncludingChief : Nat := 14

/-- 제7조제1항 본문. 대법원 합의체의 구성 인원 기준. -/
abbrev fullBench (participating total : Nat) :=
  0 < total ∧ participating ≤ total ∧ twoThirds participating total

/-- 제8조. 해당 사건에서 상급심 판단의 기속력. -/
abbrev binding (higherCourtRuling sameCase bindsLowerCourt : Prop) :=
  higherCourtRuling ∧ sameCase → bindsLowerCourt

/-- 제11조. 최고법원. -/
def highestCourt : Court := .supreme

/-- 제12조. 대법원 소재지. -/
def seat : String := "서울특별시"

/-- 제16조제2항. 대법관회의 개의 및 의결의 인원 요건. -/
abbrev resolution (v : Vote) := v.valid ∧ twoThirds v.present v.total ∧ majority v.yes v.present

/-- 제41조제1항·제2항. 대법원장과 대법관의 임명 절차. -/
abbrev chiefAppointment (assemblyConsent presidentAppoints : Prop) :=
  assemblyConsent ∧ presidentAppoints
abbrev justiceAppointment (chiefRecommends assemblyConsent presidentAppoints : Prop) :=
  chiefRecommends ∧ assemblyConsent ∧ presidentAppoints

/-- 제45조제1항·제2항. 대법원장의 중임 금지와 대법관의 연임 가능. -/
abbrev chiefTerm (years : Nat) (secondTerm : Prop) := years = 6 ∧ ¬ secondTerm
abbrev justiceTerm (years : Nat) (mayRenew : Prop) := years = 6 ∧ mayRenew

/-- 제57조제1항. 심리 비공개 결정의 사유. -/
abbrev closedHearingGround (riskSecurity riskOrder riskMorals : Prop) :=
  riskSecurity ∨ riskOrder ∨ riskMorals

end KoreanLaw.CourtOrganization
