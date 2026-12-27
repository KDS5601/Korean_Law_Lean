import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중소기업 인력지원 특별법 -/

namespace KoreanLaw.SmeWorkforce

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중소기업» : LegalTerm .smeWorkforce :=
  ⟨"중소기업", "제2조제1호", "“중소기업”이란 「중소기업기본법」 제2조제1항에 따른 중소기업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«협동조합등» : LegalTerm .smeWorkforce :=
  ⟨"협동조합등", "제2조제2호", "“협동조합등”이란 「중소기업협동조합법」 제3조제1항에 따른 협동조합ㆍ사업협동조합ㆍ협동조합연합회 및 중소기업중앙회를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«인력구조 고도화사업» : LegalTerm .smeWorkforce :=
  ⟨"인력구조 고도화사업", "제2조제3호", "“인력구조 고도화사업”이란 중소기업 관련 단체 및 협동조합등이 고급인력의 확보, 인력관리의 개선, 근로시간의 단축 등을 목적으로 사업계획을 수립하고 실시하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«인식개선사업» : LegalTerm .smeWorkforce :=
  ⟨"인식개선사업", "제2조제4호", "“인식개선사업”이란 중소기업에 대한 정확한 정보제공, 대학생의 중소기업 체험학습, 교육ㆍ연수 프로그램 운영, 홍보 등 올바른 직업관 확립을 위하여 우수 중소기업을 발굴ㆍ홍보하고 중소기업으로의 인력유입을 촉진하기 위하여 실시하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«인재육성형 중소기업» : LegalTerm .smeWorkforce :=
  ⟨"인재육성형 중소기업", "제2조제5호", "“인재육성형 중소기업”이란 기술능력, 연구개발역량 등 전문적 지식과 기능을 지닌 우수인력을 채용하거나 교육훈련 투자 등을 통하여 인재를 모범적으로 육성하는 중소기업을 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«중소기업 청년근로자» : LegalTerm .smeWorkforce :=
  ⟨"중소기업 청년근로자", "제2조제5호의2", "“중소기업 청년근로자”란 중소기업의 대표자가 사업상 필요하여 신규채용하는 근로자로서 채용 시점의 연령이 15세 이상 34세 이하인 근로자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«중소기업 핵심인력» : LegalTerm .smeWorkforce :=
  ⟨"중소기업 핵심인력", "제2조제6호", "“중소기업 핵심인력”이란 직무 기여도가 높아 해당 중소기업의 대표자가 장기재직이 필요하다고 지정하는 근로자를 말한다."⟩

/-- 제35조의4제2항. 설치 선언. -/
def «설치».«기금운용위원회» : Institution .smeWorkforce :=
  ⟨"기금운용위원회", "제35조의4제2항", .required, "성과보상기금의 운용에 관한 사항을 심의하기 위하여 중소벤처기업진흥공단에 기금운용위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조의2제2항. 제1항 휴직 상한과 소속 기관장의 필요 인정에 따른 연장, 대학교원 잔여 임용기간 초과 허용. -/
abbrev leave (necessary faculty mayExceedAppointment : Prop) (initialMonths extraMonths : Nat) :
    Prop :=
  initialMonths ≤ 36 ∧ (extraMonths > 0 → necessary ∧ extraMonths ≤ 36) ∧ (faculty →
    mayExceedAppointment)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제5호의2. ‘중소기업 청년근로자’의 정의 중 ‘15세 이상 34세 이하’. -/
abbrev bound2i5s2 (age : Nat) : Prop :=
  age ≥ 15 ∧ age ≤ 34

/-- 제5조제1항. 중소기업 인력지원 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 중소기업 인력지원 기본계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 중소기업 인력지원 기본계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 중소기업 인력 및 인식개선 실태조사 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 중소기업 인력 및 인식개선 실태조사 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제4항. 중소기업 인력 및 인식개선 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 청년실업자의 중소기업 취업지원 중 ‘15세 이상 34세 이하’. -/
abbrev bound12p1 (age : Nat) : Prop :=
  age ≥ 15 ∧ age ≤ 34

/-- 제15조제1항. 겸임 또는 겸직에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의2제1항. 교육공무원등의 휴직 허용 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의2제2항. 교육공무원등의 휴직 허용 중 ‘3년 이내’. -/
abbrev bound15s2p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조의2제2항. 교육공무원등의 휴직 허용 중 ‘3년 이내’. -/
abbrev bound15s2p2n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조의2제3항. 교육공무원등의 휴직 허용 중 ‘6개월 이상’. -/
abbrev bound15s2p3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제18조의3제1항. 인재육성형 중소기업의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 고용창출사업의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제2항. 중소기업 인식개선사업 및 우수 중소기업 사례의 보급ㆍ확산 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 근로자의 창업 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1호. 근로자의 창업 지원 등 중 ‘10년 이상’. -/
abbrev bound28i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제28조제2호. 근로자의 창업 지원 등 중 ‘5년 이상’. -/
abbrev bound28i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제28조제3호. 근로자의 창업 지원 등 중 ‘3년 이상’. -/
abbrev bound28i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제28조제4호. 근로자의 창업 지원 등 중 ‘5년 이상’. -/
abbrev bound28i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제29조제1항. 우수근로자 등에 대한 지원 중 ‘5년 이상’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제29조제1항. 우수근로자 등에 대한 지원 중 ‘매년’의 주기. -/
abbrev annual29p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조제1항. 중소기업 근로자의 장기재직 지원 중 ‘5년 이상’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제30조제1항. 중소기업 근로자의 장기재직 지원 중 ‘3년 이상’. -/
abbrev bound30p1n2 (years : Nat) : Prop :=
  years ≥ 3

end KoreanLaw.SmeWorkforce
