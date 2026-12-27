import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어업인 삶의 질 향상 및 농어촌지역 개발촉진에 관한 특별법 -/

namespace KoreanLaw.RuralLife

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«농어촌» : LegalTerm .ruralLife :=
  ⟨"농어촌", "제3조제1호", "“농어촌”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호와 「수산업ㆍ어촌 발전 기본법」 제3조제6호에 따른 지역을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«농어업» : LegalTerm .ruralLife :=
  ⟨"농어업", "제3조제2호", "“농어업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업과 「수산업ㆍ어촌 발전 기본법」 제3조제1호가목에 따른 어업 및 같은 호 마목에 따른 양식업을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«농어업인등» : LegalTerm .ruralLife :=
  ⟨"농어업인등", "제3조제3호", "“농어업인등”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인과 농촌 주민 및 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인과 어촌주민을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«농어촌학교» : LegalTerm .ruralLife :=
  ⟨"농어촌학교", "제3조제4호", "“농어촌학교”란 「유아교육법」 제2조제2호 및 「초ㆍ중등교육법」 제2조에 따른 학교 중 농어촌에 있는 학교를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«공공서비스» : LegalTerm .ruralLife :=
  ⟨"공공서비스", "제3조제5호", "“공공서비스”란 주거ㆍ교통ㆍ교육ㆍ보건의료ㆍ복지ㆍ문화ㆍ정보통신 서비스 및 그 밖에 이에 준하는 서비스를 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«농어촌서비스기준» : LegalTerm .ruralLife :=
  ⟨"농어촌서비스기준", "제3조제6호", "“농어촌서비스기준”이란 농어업인등이 일상생활을 하는 데 요구되는 공공서비스 중 대통령령으로 정하는 서비스 항목과 그 항목별 목표치를 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«농어업인 삶의 질 향상 및 농어촌 지역개발위원회» : Institution .ruralLife :=
  ⟨"농어업인 삶의 질 향상 및 농어촌 지역개발위원회", "제10조제1항", .required, "농어업인등의 복지증진, 농어촌의 교육여건 개선 및 지역개발에 관한 정책을 총괄ㆍ조정하기 위하여 국무총리 소속으로 농어업인 삶의 질 향상 및 농어촌 지역개발위원회를 둔다."⟩

/-- 제10조제8항. 설치 선언. -/
def «설치».«농어촌지역개발실무위원회» : Institution .ruralLife :=
  ⟨"농어촌지역개발실무위원회", "제10조제8항", .required, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 농림축산식품부장관을 위원장으로 하는 농어업인 삶의 질 향상 및 농어촌지역개발실무위원회(이하 “실무위원회”라 한다)를 둔다."⟩

/-- 제10조의2제1항. 설치 선언. -/
def «설치».«삶의 질 향상 및 농어촌 지역개발위원회» : Institution .ruralLife :=
  ⟨"삶의 질 향상 및 농어촌 지역개발위원회", "제10조의2제1항", .qualified, "시ㆍ도계획 및 시ㆍ군ㆍ구계획의 수립ㆍ변경과 그 밖에 관할 농어촌지역의 개발에 관한 중요 사항을 심의하고, 그 추진실적을 점검ㆍ평가하기 위하여 시ㆍ도지사 소속으로 시ㆍ도 농어업인 삶의 질 향상 및 농어촌 지역개발위원회(이하 “시ㆍ도 위원회”라 한다)를, 시장ㆍ군수ㆍ구청장 소속으로 시ㆍ군ㆍ구 농어업인 삶의 질 향상 및 농어촌 지역개발위원회(이하 “시ㆍ군ㆍ구 위원회”라 한다)를 각각 둔다. 다만, 시ㆍ도 위원회 또는 시ㆍ군ㆍ구 위원회를 설치ㆍ운영하기 어려운 경우에는 「농업ㆍ농촌 및 식품산업 기본법」 제15조에 따른 농업ㆍ농촌및식품산업정책심의회 또는 「수산업ㆍ어촌 발전 기본법」 제8조에 따른 수산업ㆍ어촌정책심의회가 그 기능을 수행할 수 있다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«농어촌 교육발전 지역협의회» : Institution .ruralLife :=
  ⟨"농어촌 교육발전 지역협의회", "제27조제1항", .required, "농어촌학교의 교육여건 개선, 농어촌 주민의 평생교육 진흥(시ㆍ도지사 소관 사항은 제외한다) 등과 관련된 시책을 효율적으로 추진하기 위하여 광역시ㆍ특별자치시ㆍ도ㆍ특별자치도의 교육감 소속으로 농어촌 교육발전 지역협의회를 둔다."⟩

/-- 제38조의2제1항. 설치 선언. -/
def «설치».«농어촌 지역발전협의회» : Institution .ruralLife :=
  ⟨"농어촌 지역발전협의회", "제38조의2제1항", .optional, "제38조에 따른 지역종합개발계획의 수립 및 집행에 관하여 특별자치도지사ㆍ시장ㆍ군수ㆍ구청장의 자문에 응하기 위하여 특별자치도지사ㆍ시장ㆍ군수ㆍ구청장 소속으로 농어촌 지역발전협의회(이하 “협의회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제3항. 농어업인 삶의 질 향상 및 농어촌 지역개발위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 30

/-- 제46조제4항. 전문지원기관의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 농어업인 삶의 질 향상 및 농어촌 지역개발 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제1항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제2항. 기본계획 및 시행계획의 통보 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 시ㆍ도계획 및 시ㆍ군ㆍ구계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 시ㆍ도계획 및 시ㆍ군ㆍ구계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p2 (years : Nat) : Prop :=
  years = 5

/-- 제8조제1항. 농어업인등에 대한 복지실태 등 조사 중 ‘5년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제2항. 기본계획 등의 평가 중 ‘매년’의 주기. -/
abbrev annual9p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조제3항. 농어업인 삶의 질 향상 및 농어촌 지역개발위원회 중 ‘30명 이내’. -/
abbrev bound10p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제14조제3항. 농어업인 질환의 예방ㆍ치료 등 지원 중 ‘매년’의 주기. -/
abbrev annual14p3 (years : Nat) : Prop :=
  years = 1

/-- 제19조의5제1항. 자동차손해배상에서 농어업인에 대한 지급액의 보장 등 중 ‘70세 이상’. -/
abbrev bound19s5p1 (age : Nat) : Prop :=
  age ≥ 70

/-- 제19조의5제2항. 자동차손해배상에서 농어업인에 대한 지급액의 보장 등 중 ‘매년’의 주기. -/
abbrev annual19s5p2 (years : Nat) : Prop :=
  years = 1

/-- 제30조의2제3항. 국가중요농업유산의 보전ㆍ활용 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조의2제2항. 농업ㆍ농촌공간정보 등의 종합정보체계 구축 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation32s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제38조의2제2항. 농어촌 지역발전협의회의 구성ㆍ운영 중 ‘50명 이내’. -/
abbrev bound38s2p2 (people : Nat) : Prop :=
  people ≤ 50

/-- 제42조제2항. 기본계획 및 시행계획의 국회 보고 등 중 ‘매년’의 주기. -/
abbrev annual42p2 (years : Nat) : Prop :=
  years = 1

/-- 제42조제3항. 기본계획 및 시행계획의 국회 보고 등 중 ‘1개월 이내’. -/
abbrev bound42p3 (months : Nat) : Prop :=
  months ≤ 1

end KoreanLaw.RuralLife
