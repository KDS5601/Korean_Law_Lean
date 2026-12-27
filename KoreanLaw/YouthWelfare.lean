import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 청소년복지 지원법 -/

namespace KoreanLaw.YouthWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«청소년» : LegalTerm .youthWelfare :=
  ⟨"청소년", "제2조제1호", "\"청소년\"이란 「청소년기본법」 제3조제1호 본문에 해당하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«청소년복지» : LegalTerm .youthWelfare :=
  ⟨"청소년복지", "제2조제2호", "\"청소년복지\"란 「청소년기본법」 제3조제4호에 따른 청소년복지를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .youthWelfare :=
  ⟨"보호자", "제2조제3호", "\"보호자\"란 친권자, 법정대리인 또는 사실상 청소년을 양육하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«위기청소년» : LegalTerm .youthWelfare :=
  ⟨"위기청소년", "제2조제4호", "\"위기청소년\"이란 가정 문제가 있거나 학업 수행 또는 사회 적응에 어려움을 겪는 등 조화롭고 건강한 성장과 생활에 필요한 여건을 갖추지 못한 청소년을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«가정 밖 청소년» : LegalTerm .youthWelfare :=
  ⟨"가정 밖 청소년", "제2조제5호", "\"가정 밖 청소년\"이란 위기청소년 중에서 가정 내 갈등ㆍ학대ㆍ폭력ㆍ방임, 가정해체, 가출 등의 사유로 보호자로부터 이탈된 청소년으로서 사회적 보호 및 지원이 필요한 청소년을 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«고립ㆍ은둔 청소년» : LegalTerm .youthWelfare :=
  ⟨"고립ㆍ은둔 청소년", "제2조제5호의2", "\"고립ㆍ은둔 청소년\"이란 위기청소년 중에서 타인과의 교류가 거의 없거나 상당한 기간 이상 제한된 거주공간에서만 생활하여 일상생활이 현저히 곤란한 청소년을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«청소년부모» : LegalTerm .youthWelfare :=
  ⟨"청소년부모", "제2조제6호", "\"청소년부모\"란 자녀를 양육하는 부모가 모두 청소년인 사람을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«청소년복지심의위원회» : Institution .youthWelfare :=
  ⟨"청소년복지심의위원회", "제10조제1항", .optional, "지방자치단체의 장은 통합지원체계의 원활한 운영을 위하여 필요하다고 인정하는 경우에는 위기청소년의 복지 및 보호와 관련된 정책 등 대통령령으로 정하는 사항을 심의하는 청소년복지심의위원회(이하 \"심의위원회\"라 한다)를 둘 수 있다."⟩

/-- 제10조제3항. 설치 선언. -/
def «설치».«실무위원회» : Institution .youthWelfare :=
  ⟨"실무위원회", "제10조제3항", .optional, "심의위원회는 심의를 효율적으로 수행하기 위하여 필요하다고 인정하는 경우에는 실무위원회를 둘 수 있다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«청소년상담복지센터» : Institution .youthWelfare :=
  ⟨"청소년상담복지센터", "제29조제1항", .optional, "특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사 및 특별자치도지사(이하 \"시ㆍ도지사\"라 한다) 및 시장ㆍ군수ㆍ구청장은 청소년에 대한 상담ㆍ긴급구조ㆍ자활ㆍ의료지원 등의 업무를 수행하기 위하여 청소년상담복지센터를 설치ㆍ운영할 수 있다."⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«이주배경청소년지원센터» : Institution .youthWelfare :=
  ⟨"이주배경청소년지원센터", "제30조제1항", .optional, "국가 또는 지방자치단체는 이주배경청소년에 대한 지원을 위하여 대통령령으로 정하는 바에 따라 이주배경청소년지원센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle2s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제2조의2제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation2s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조제2항. 청소년의 우대 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제1항. 청소년증 중 ‘9세 이상 18세 이하’. -/
abbrev bound4p1 (age : Nat) : Prop :=
  age ≥ 9 ∧ age ≤ 18

/-- 제12조의2제2항. 위기청소년통합지원정보시스템의 구축 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제12조의2제3항. 위기청소년통합지원정보시스템의 구축 및 운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 특별지원의 신청 및 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조. 이주배경청소년에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의5제1항. 청소년부모에 대한 교육지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 예방적ㆍ회복적 보호지원의 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 예방적ㆍ회복적 보호지원의 실시 등 중 ‘6개월 이내’. -/
abbrev bound19p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems23p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제26조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound26p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제32조의2제2항. 가정 밖 청소년의 청소년쉼터 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 시설개선, 사업정지, 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제1항. 시설개선, 사업정지, 폐쇄 등 중 ‘1개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제43조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound43p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제3항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound43p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제44조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare44 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제45조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제45조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제45조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount45p3 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.YouthWelfare
