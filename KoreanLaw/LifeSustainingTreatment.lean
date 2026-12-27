import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 호스피스ㆍ완화의료 및 임종과정에 있는 환자의 연명의료결정에 관한 법률 -/

namespace KoreanLaw.LifeSustainingTreatment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«임종과정» : LegalTerm .lifeSustainingTreatment :=
  ⟨"임종과정", "제2조제1호", "\"임종과정\"이란 회생의 가능성이 없고, 치료에도 불구하고 회복되지 아니하며, 급속도로 증상이 악화되어 사망에 임박한 상태를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«임종과정에 있는 환자» : LegalTerm .lifeSustainingTreatment :=
  ⟨"임종과정에 있는 환자", "제2조제2호", "\"임종과정에 있는 환자\"란 제16조에 따라 담당의사와 해당 분야의 전문의 1명으로부터 임종과정에 있다는 의학적 판단을 받은 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«말기환자» : LegalTerm .lifeSustainingTreatment :=
  ⟨"말기환자", "제2조제3호", "\"말기환자(末期患者)\"란 적극적인 치료에도 불구하고 근원적인 회복의 가능성이 없고 점차 증상이 악화되어 보건복지부령으로 정하는 절차와 기준에 따라 담당의사와 해당 분야의 전문의 1명으로부터 수개월 이내에 사망할 것으로 예상되는 진단을 받은 환자를 말한다.\n가. 삭제\n나. 삭제\n다. 삭제\n라. 삭제\n마. 삭제"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«연명의료» : LegalTerm .lifeSustainingTreatment :=
  ⟨"연명의료", "제2조제4호", "\"연명의료\"란 임종과정에 있는 환자에게 하는 심폐소생술, 혈액 투석, 항암제 투여, 인공호흡기 착용 및 그 밖에 대통령령으로 정하는 의학적 시술로서 치료효과 없이 임종과정의 기간만을 연장하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«연명의료중단등결정» : LegalTerm .lifeSustainingTreatment :=
  ⟨"연명의료중단등결정", "제2조제5호", "\"연명의료중단등결정\"이란 임종과정에 있는 환자에 대한 연명의료를 시행하지 아니하거나 중단하기로 하는 결정을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«호스피스ㆍ완화의료» : LegalTerm .lifeSustainingTreatment :=
  ⟨"호스피스ㆍ완화의료", "제2조제6호", "\"호스피스ㆍ완화의료\"(이하 \"호스피스\"라 한다)란 다음 각 목의 어느 하나에 해당하는 질환으로 말기환자로 진단을 받은 환자 또는 임종과정에 있는 환자(이하 \"호스피스대상환자\"라 한다)와 그 가족에게 통증과 증상의 완화 등을 포함한 신체적, 심리사회적, 영적 영역에 대한 종합적인 평가와 치료를 목적으로 하는 의료를 말한다.\n가. 암\n나. 후천성면역결핍증\n다. 만성 폐쇄성 호흡기질환\n라. 만성 간경화\n마. 그 밖에 보건복지부령으로 정하는 질환"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«담당의사» : LegalTerm .lifeSustainingTreatment :=
  ⟨"담당의사", "제2조제7호", "\"담당의사\"란 「의료법」에 따른 의사로서 말기환자 또는 임종과정에 있는 환자(이하 \"말기환자등\"이라 한다)를 직접 진료하는 의사를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«연명의료계획서» : LegalTerm .lifeSustainingTreatment :=
  ⟨"연명의료계획서", "제2조제8호", "\"연명의료계획서\"란 말기환자등의 의사에 따라 담당의사가 환자에 대한 연명의료중단등결정 및 호스피스에 관한 사항을 계획하여 문서(전자문서를 포함한다)로 작성한 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«사전연명의료의향서» : LegalTerm .lifeSustainingTreatment :=
  ⟨"사전연명의료의향서", "제2조제9호", "\"사전연명의료의향서\"란 19세 이상인 사람이 자신의 연명의료중단등결정 및 호스피스에 관한 의사를 직접 문서(전자문서를 포함한다)로 작성한 것을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«국가호스피스연명의료위원회» : Institution .lifeSustainingTreatment :=
  ⟨"국가호스피스연명의료위원회", "제8조제1항", .required, "보건복지부는 종합계획 및 시행계획을 심의하기 위하여 보건복지부장관 소속으로 국가호스피스연명의료위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«의료기관윤리위원회» : Institution .lifeSustainingTreatment :=
  ⟨"의료기관윤리위원회", "제14조제1항", .required, "연명의료중단등결정 및 그 이행에 관한 업무를 수행하려는 의료기관은 보건복지부령으로 정하는 바에 따라 해당 의료기관에 의료기관윤리위원회(이하 \"윤리위원회\"라 한다)를 설치하고 이를 보건복지부장관에게 등록하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제9호. ‘사전연명의료의향서’의 정의 중 ‘19세 이상’. -/
abbrev bound2i9 (age : Nat) : Prop :=
  age ≥ 19

/-- 제6조제1항. 호스피스의 날 지정 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 종합계획의 시행ㆍ수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 종합계획의 시행ㆍ수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제4항. 종합계획의 시행ㆍ수립 중 ‘매년’의 주기. -/
abbrev annual7p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 국가호스피스연명의료위원회 중 ‘15인 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제10조제4항. 연명의료계획서의 작성ㆍ등록 등 중 각 호의 결합(모두). -/
abbrev allItems10p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제11조제5항. 사전연명의료의향서 등록기관 중 ‘1개월 이상’. -/
abbrev bound11p5 (months : Nat) : Prop :=
  months ≥ 1

/-- 제11조제6항. 사전연명의료의향서 등록기관 중 ‘1개월 이상’. -/
abbrev bound11p6 (months : Nat) : Prop :=
  months ≥ 1

/-- 제12조제3항. 사전연명의료의향서의 작성ㆍ등록 등 중 각 호의 결합(모두). -/
abbrev allItems12p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제12조제8항. 사전연명의료의향서의 작성ㆍ등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항. 등록기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제2항. 등록기관의 지정 취소 중 ‘2년 이내’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조제3항. 의료기관윤리위원회의 설치 및 운영 등 중 ‘5명 이상’. -/
abbrev bound14p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제14조제3항. 의료기관윤리위원회의 설치 및 운영 등 중 ‘2명 이상’. -/
abbrev bound14p3n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조제7항. 의료기관윤리위원회의 설치 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조. 연명의료중단등결정 이행의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 환자의 의사 확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항제3호. 환자의 의사 확인 중 ‘19세 이상’. -/
abbrev bound17p1i3 (age : Nat) : Prop :=
  age ≥ 19

/-- 제17조제1항제3호. 환자의 의사 확인 중 ‘19세 이상’. -/
abbrev bound17p1i3n2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제17조제1항제3호. 환자의 의사 확인 중 ‘2명 이상’. -/
abbrev bound17p1i3n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제1항. 환자의 의사를 확인할 수 없는 경우의 연명의료중단등결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항제2호. 환자의 의사를 확인할 수 없는 경우의 연명의료중단등결정 중 ‘19세 이상’. -/
abbrev bound18p1i2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제22조. 자료제공의 협조 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제3항. 중앙호스피스센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제3항. 권역별호스피스센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의2제5항. 호스피스종합정보시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조제1항. 호스피스전문기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 호스피스전문기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound30p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조제3항. 호스피스전문기관의 지정 취소 등 중 ‘2년 이내’. -/
abbrev bound30p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제39조. 벌칙 중 ‘3년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조제2항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제41조. 자격정지의 병과 중 ‘7년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 7

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제43조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.LifeSustainingTreatment
