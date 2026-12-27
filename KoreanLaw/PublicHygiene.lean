import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공중위생관리법 -/

namespace KoreanLaw.PublicHygiene

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«공중위생영업» : LegalTerm .publicHygiene :=
  ⟨"공중위생영업", "제2조제1항제1호", "“공중위생영업”이라 함은 다수인을 대상으로 위생관리서비스를 제공하는 영업으로서 숙박업ㆍ목욕장업ㆍ이용업ㆍ미용업ㆍ세탁업ㆍ건물위생관리업을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«숙박업» : LegalTerm .publicHygiene :=
  ⟨"숙박업", "제2조제1항제2호", "“숙박업”이라 함은 손님이 잠을 자고 머물 수 있도록 시설 및 설비등의 서비스를 제공하는 영업을 말한다. 다만, 농어촌에 소재하는 민박등 대통령령이 정하는 경우를 제외한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«목욕장업» : LegalTerm .publicHygiene :=
  ⟨"목욕장업", "제2조제1항제3호", "“목욕장업”이라 함은 다음 각목의 어느 하나에 해당하는 서비스를 손님에게 제공하는 영업을 말한다. 다만, 숙박업 영업소에 부설된 욕실 등 대통령령이 정하는 경우를 제외한다.\n가. 물로 목욕을 할 수 있는 시설 및 설비 등의 서비스\n나. 맥반석ㆍ황토ㆍ옥 등을 직접 또는 간접 가열하여 발생되는 열기 또는 원적외선 등을 이용하여 땀을 낼 수 있는 시설 및 설비 등의 서비스"⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«이용업» : LegalTerm .publicHygiene :=
  ⟨"이용업", "제2조제1항제4호", "“이용업”이라 함은 손님의 머리카락 또는 수염을 깎거나 다듬는 등의 방법으로 손님의 용모를 단정하게 하는 영업을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«미용업» : LegalTerm .publicHygiene :=
  ⟨"미용업", "제2조제1항제5호", "“미용업”이라 함은 손님의 얼굴, 머리, 피부 및 손톱ㆍ발톱 등을 손질하여 손님의 외모를 아름답게 꾸미는 다음 각 목의 영업을 말한다.\n가. 일반미용업: 파마ㆍ머리카락자르기ㆍ머리카락모양내기ㆍ머리피부손질ㆍ머리카락염색ㆍ머리감기, 의료기기나 의약품을 사용하지 아니하는 눈썹손질을 하는 영업\n나. 피부미용업: 의료기기나 의약품을 사용하지 아니하는 피부상태분석ㆍ피부관리ㆍ제모(除毛)ㆍ눈썹손질을 하는 영업\n다. 네일미용업: 손톱과 발톱을 손질ㆍ화장(化粧)하는 영업\n라. 화장ㆍ분장 미용업: 얼굴 등 신체의 화장, 분장 및 의료기기나 의약품을 사용하지 아니하는 눈썹손질을 하는 영업\n마. 그 밖에 대통령령으로 정하는 세부 영업\n바. 종합미용업 : 가목부터 마목까지의 업무를 모두 하는 영업"⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«세탁업» : LegalTerm .publicHygiene :=
  ⟨"세탁업", "제2조제1항제6호", "“세탁업”이라 함은 의류 기타 섬유제품이나 피혁제품등을 세탁하는 영업을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«건물위생관리업» : LegalTerm .publicHygiene :=
  ⟨"건물위생관리업", "제2조제1항제7호", "“건물위생관리업”이라 함은 공중이 이용하는 건축물ㆍ시설물등의 청결유지와 실내공기정화를 위한 청소등을 대행하는 영업을 말한다."⟩

/-- 제16조. 설치 선언. -/
def «설치».«영업자단체» : Institution .publicHygiene :=
  ⟨"영업자단체", "제16조", .optional, "공중위생영업자는 공중위생과 국민보건의 향상을 기하고 그 영업의 건전한 발전을 도모하기 위하여 영업의 종류별로 전국적인 조직을 가지는 영업자단체를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 폐업한 공중위생영업자의 신고기한과 영업정지 등 기간의 신고 금지. -/
abbrev closureReport (daysSinceClosure : Nat) (underSuspension : Prop) : Prop :=
  daysSinceClosure ≤ 20 ∧ ¬underSuspension

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 공중위생영업의 신고 및 폐업신고 중 ‘20일 이내’. -/
abbrev bound3p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제3조제3항. 공중위생영업의 신고 및 폐업신고 중 ‘3개월 이내’. -/
abbrev bound3p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조제1항제3호. 이용사 및 미용사의 면허등 중 ‘1년 이상’. -/
abbrev bound6p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제6조의2제1항. 위생사의 면허 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의2제2항. 위생사의 면허 등 중 ‘1회 이상’. -/
abbrev bound6s2p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제6조의2제2항. 위생사의 면허 등 중 ‘매년’의 주기. -/
abbrev annual6s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제7항. 위생사의 면허 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2제1항. 위생사 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조. 위생지도 및 개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 공중위생영업소의 폐쇄등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제11조제2항. 공중위생영업소의 폐쇄등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제4항. 공중위생영업소의 폐쇄등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제4항제1호. 공중위생영업소의 폐쇄등 중 ‘6개월 이상’. -/
abbrev bound11p4i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제11조의2제1항. 과징금처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount11s2p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제12조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제17조제1항. 위생교육 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 위생교육 중 ‘6개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제20조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조제4항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount20p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제21조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare21 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제22조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제22조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount22p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제22조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount22p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.PublicHygiene
