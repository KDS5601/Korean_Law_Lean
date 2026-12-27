import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산림보호법 -/

namespace KoreanLaw.ForestProtection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산림보호구역» : LegalTerm .forestProtection :=
  ⟨"산림보호구역", "제2조제1호", "\"산림보호구역\"이란 산림에서 생활환경ㆍ경관의 보호와 수원(水源) 함양, 재해 방지 및 산림유전자원의 보전ㆍ증진이 특별히 필요하여 지정ㆍ고시한 구역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«생태숲» : LegalTerm .forestProtection :=
  ⟨"생태숲", "제2조제2호", "\"생태숲\"이란 산림생태계가 안정되어 있거나 산림생물 다양성이 높아 특별히 현지내 보전ㆍ관리가 필요한 숲을 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«수목진료» : LegalTerm .forestProtection :=
  ⟨"수목진료", "제2조제6호의2", "\"수목진료\"란 수목의 피해를 진단ㆍ처방하고, 그 피해를 예방하거나 치료하기 위한 모든 활동을 말한다."⟩

/-- 제2조제6호의3. 정의 선언. -/
def «정의».«나무의사» : LegalTerm .forestProtection :=
  ⟨"나무의사", "제2조제6호의3", "\"나무의사\"란 수목진료를 담당하는 사람으로서 제21조의6제1항에 따라 나무의사 자격증을 발급받은 사람을 말한다."⟩

/-- 제2조제6호의4. 정의 선언. -/
def «정의».«수목치료기술자» : LegalTerm .forestProtection :=
  ⟨"수목치료기술자", "제2조제6호의4", "\"수목치료기술자\"란 나무의사의 진단ㆍ처방에 따라 예방과 치료를 담당하는 사람으로서 제21조의6제2항에 따라 수목치료기술자 자격증을 발급받은 사람을 말한다."⟩

/-- 제2조제6호의5. 정의 선언. -/
def «정의».«나무병원» : LegalTerm .forestProtection :=
  ⟨"나무병원", "제2조제6호의5", "\"나무병원\"이란 수목진료 사업을 하려는 자로서 제21조의9제2항에 따라 등록증을 발급받은 자를 말한다."⟩

/-- 제13조의5제1항. 설치 선언. -/
def «설치».«보호수 심의위원회» : Institution .forestProtection :=
  ⟨"보호수 심의위원회", "제13조의5제1항", .optional, "시ㆍ도지사 또는 지방산림청장은 보호수의 지정ㆍ지정해제 및 이전 등에 관한 업무의 전문성을 제고하기 위하여 보호수 심의위원회를 둘 수 있다."⟩

/-- 제21조의11제1항. 설치 선언. -/
def «설치».«한국나무의사협회» : Institution .forestProtection :=
  ⟨"한국나무의사협회", "제21조의11제1항", .optional, "나무의사는 나무의사의 복리 증진과 수목진료기술의 발전을 위하여 산림청장의 인가를 받아 한국나무의사협회(이하 이 조에서 \"협회\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제3항. 산림보호구역 지정 이의신청 접수 후 결정 기한 및 신청인 통지. -/
abbrev objection (daysToDecision : Nat) (notifiedPromptly : Prop) : Prop :=
  daysToDecision ≤ 20 ∧ notifiedPromptly

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제3항. 산림보호구역 지정의 고시 등 중 ‘20일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제9조제3항. 산림보호구역에서의 행위 제한 중 ‘15일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제10조의3제1항. 산림유전자원보호구역 관리기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle10s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조의3제2항. 산림유전자원보호구역 관리기본계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual10s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조의3제6항. 산림유전자원보호구역 관리기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle10s3p6 (years : Nat) : Prop :=
  years = 5

/-- 제10조의3제7항. 산림유전자원보호구역 관리기본계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual10s3p7 (years : Nat) : Prop :=
  years = 1

/-- 제10조의5제2항. 산림공익가치보전지불제협약의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조의6제1항. 산림공익가치보전지불제협약의 체결 등 중 ‘매년’의 주기. -/
abbrev annual10s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조의6제2항. 산림공익가치보전지불제협약의 체결 등 중 ‘매년’의 주기. -/
abbrev annual10s6p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조의7제2항. 산림공익가치보전지불금의 지급 및 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조의2제1항. 산림보호구역의 재지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제4항. 보호수의 지정ㆍ고시 중 ‘20일 이내’. -/
abbrev bound13p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제13조의2제3항. 보호수의 관리 및 이전 등 중 ‘매년’의 주기. -/
abbrev annual13s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제13조의2제4항. 보호수의 관리 및 이전 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조의3제2항. 보호수에 대한 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항. 입산통제구역의 지정 등 중 ‘3일 이내’. -/
abbrev bound15p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제16조. 산림오염 방지 등을 위한 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의3제2항. 보호종의 굴취ㆍ채취 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의5. 나무의사 등의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의6제6항. 나무의사 등의 자격증 발급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s6p6 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제21조의7제2항. 나무의사 등의 양성기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의7제3항. 나무의사 등의 양성기관 지정 등 중 ‘1년 이내’. -/
abbrev bound21s7p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조의7제3항. 나무의사 등의 양성기관 지정 등 중 ‘3년 이내’. -/
abbrev bound21s7p3n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조의10제1항. 나무병원의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s10p1 (item1 item2 item3 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제21조의10제1항제5호. 나무병원의 등록 취소 등 중 ‘3회 이상’. -/
abbrev bound21s10p1i5 (times : Nat) : Prop :=
  times ≥ 3

/-- 제21조의10제5항. 나무병원의 등록 취소 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount21s10p5 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제21조의13제3항. 나무의사의 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s13p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의14제1항. 보고ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의14제4항. 보고ㆍ검사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s14p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의15제2항. 수목진료정보체계의 구축ㆍ운영 중 각 호의 결합(모두). -/
abbrev allItems21s15p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제21조의15제3항. 수목진료정보체계의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s15p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의16제3항. 나무의사 등의 경력증명서 발급 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s16p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제46조제1항. 숲사랑지도원의 위촉 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조의2. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의3. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제1항. 벌칙 중 ‘7년 이상 15년 이하’. -/
abbrev bound53p1 (years : Nat) : Prop :=
  years ≥ 7 ∧ years ≤ 15

/-- 제54조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제54조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제54조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound54p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount54p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p5 (item1 item2 item3 item5 item6 item7 item7s2 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2

/-- 제54조제5항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount54p5 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제54조제6항. 벌칙 중 ‘10만원 미만’(원 단위). -/
abbrev amount54p6 (won : Nat) : Prop :=
  won < 100000

/-- 제54조제7항. 벌칙 중 ‘10년 이하’. -/
abbrev bound54p7 (years : Nat) : Prop :=
  years ≤ 10

/-- 제54조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제54조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound54s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제56조. 양벌규정 중 ‘2천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제56조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare56 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제57조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제57조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p3 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 item1s7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item1s7

/-- 제57조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount57p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제57조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제5항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount57p5 (won : Nat) : Prop :=
  won ≤ 200000

end KoreanLaw.ForestProtection
