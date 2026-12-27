import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전기공사업법 -/

namespace KoreanLaw.ElectricalWork

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전기공사» : LegalTerm .electricalWork :=
  ⟨"전기공사", "제2조제1호", "“전기공사”란 다음 각 목의 어느 하나에 해당하는 설비 등을 설치ㆍ유지ㆍ보수ㆍ해체하는 공사 및 이에 따른 부대공사로서 대통령령으로 정하는 것을 말한다.\n가. 「전기사업법」 제2조제16호에 따른 전기설비\n나. 전력 사용 장소에서 전력을 이용하기 위한 전기계장설비(電氣計裝設備)\n다. 전기에 의한 신호표지\n라. 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제3호에 따른 재생에너지 설비와 「수소경제 육성 및 수소 안전관리에 관한 법률」 제2조제6호 및 제12호에 따른 연료전지등 및 수소에너지 설비 중 전기를 생산하는 설비\n마. 「지능형전력망의 구축 및 이용촉진에 관한 법률」 제2조제2호에 따른 지능형전력망 중 전기설비"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공사업» : LegalTerm .electricalWork :=
  ⟨"공사업", "제2조제2호", "“공사업(工事業)”이란 도급이나 그 밖에 어떠한 명칭이든 상관없이 전기공사를 업(業)으로 하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공사업자» : LegalTerm .electricalWork :=
  ⟨"공사업자", "제2조제3호", "“공사업자(工事業者)”란 제4조제1항에 따라 공사업의 등록을 한 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«발주자» : LegalTerm .electricalWork :=
  ⟨"발주자", "제2조제4호", "“발주자(發注者)”란 전기공사를 공사업자에게 도급을 주는 자를 말한다. 다만, 수급인으로서 도급받은 전기공사를 하도급 주는 자는 제외한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«도급» : LegalTerm .electricalWork :=
  ⟨"도급", "제2조제5호", "“도급(都給)”이란 원도급(原都給), 하도급, 위탁, 그 밖에 어떠한 명칭이든 상관없이 전기공사를 완성할 것을 약정하고, 상대방이 그 일의 결과에 대하여 대가를 지급할 것을 약정하는 계약을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«하도급» : LegalTerm .electricalWork :=
  ⟨"하도급", "제2조제6호", "“하도급(下都給)”이란 도급받은 전기공사의 전부 또는 일부를 수급인이 제3자와 체결하는 계약을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«수급인» : LegalTerm .electricalWork :=
  ⟨"수급인", "제2조제7호", "“수급인(受給人)”이란 발주자로부터 전기공사를 도급받은 공사업자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«하수급인» : LegalTerm .electricalWork :=
  ⟨"하수급인", "제2조제8호", "“하수급인(下受給人)”이란 수급인으로부터 전기공사를 하도급받은 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전기공사기술자» : LegalTerm .electricalWork :=
  ⟨"전기공사기술자", "제2조제9호", "“전기공사기술자”란 다음 각 목의 어느 하나에 해당하는 사람으로서 제17조의2에 따라 기후에너지환경부장관의 인정을 받은 사람을 말한다.\n가. 「국가기술자격법」에 따른 전기 분야의 기술자격을 취득한 사람\n나. 일정한 학력과 전기 분야에 관한 경력을 가진 사람"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«전기공사관리» : LegalTerm .electricalWork :=
  ⟨"전기공사관리", "제2조제10호", "“전기공사관리”란 전기공사에 관한 기획, 타당성 조사ㆍ분석, 설계, 조달, 계약, 시공관리, 감리, 평가, 사후관리 등에 관한 관리를 수행하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«시공책임형 전기공사관리» : LegalTerm .electricalWork :=
  ⟨"시공책임형 전기공사관리", "제2조제11호", "“시공책임형 전기공사관리”란 전기공사업자가 시공 이전 단계에서 전기공사관리 업무를 수행하고 아울러 시공 단계에서 발주자와 시공 및 전기공사관리에 대한 별도의 계약을 통하여 전기공사의 종합적인 계획ㆍ관리 및 조정을 하면서 미리 정한 공사금액과 공사기간 내에서 전기설비를 시공하는 것을 말한다. 다만, 「전력기술관리법」에 따른 설계 및 공사감리는 시공책임형 전기공사관리 계약의 범위에서 제외한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조의2제3항. 경력수첩 대여에 대한 인정 정지 재량의 범위. -/
abbrev suspension (recognizedTechnician lentRecordBook suspensionPermitted : Prop) (years : Nat) :
    Prop :=
  recognizedTechnician ∧ lentRecordBook ∧ years ≤ 3 → suspensionPermitted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제3항. 영업정지처분 등을 받은 후의 계속공사 중 ‘30일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제1항. 공사업의 양도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제3항. 공사업의 양도 등 중 ‘3개월 이내’. -/
abbrev bound7p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조제3항. 전기공사 및 시공책임형 전기공사관리의 분리발주 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2제2항. 전기공사 수급인의 하자담보책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조. 지정교육훈련기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2호. 지정교육훈련기관의 지정취소 중 ‘3개월 이상’. -/
abbrev bound21i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제22조의3제2항. 공사업자의 손해보험 가입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제28조제1항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item2s2 item3 item4 item4s2 item5 item6 item6s2 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8

/-- 제28조제1항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound28p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제1항제7호. 등록취소 등 중 ‘1년 이내’. -/
abbrev bound28p1i7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항제7호. 등록취소 등 중 ‘1년 이상’. -/
abbrev bound28p1i7n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조제1항제8호. 등록취소 등 중 ‘3회 이상’. -/
abbrev bound28p1i8 (times : Nat) : Prop :=
  times ≥ 3

/-- 제28조제2항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제3항. 등록취소 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제38조제2항. 공사업의 진흥시책 중 각 호의 결합(모두). -/
abbrev allItems38p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제40조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제40조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제40조제2항. 벌칙 중 ‘1년 이상’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제40조제2항. 벌칙 중 ‘3년 이상’. -/
abbrev bound40p2n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제40조제2항. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제40조제2항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount40p2n2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제40조제2항. 벌칙 중 ‘3천만원 이상’(원 단위). -/
abbrev amount40p2n3 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제40조제2항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount40p2n4 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제41조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제41조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound41p2n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제41조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount41p2n2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제41조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound41s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조의2. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item4 item5 item6 item7 : Prop) : Prop :=
  item4 ∨ item5 ∨ item6 ∨ item7

/-- 제42조. 벌칙 중 ‘1년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제43조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제45조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제46조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제46조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ElectricalWork
