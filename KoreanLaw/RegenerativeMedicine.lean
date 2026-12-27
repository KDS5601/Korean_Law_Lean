import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 첨단재생의료 및 첨단바이오의약품 안전 및 지원에 관한 법률 -/

namespace KoreanLaw.RegenerativeMedicine

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«첨단재생의료» : LegalTerm .regenerativeMedicine :=
  ⟨"첨단재생의료", "제2조제1호", "“첨단재생의료”란 사람의 신체 구조 또는 기능을 재생, 회복 또는 형성하거나 질병을 치료 또는 예방하기 위하여 인체세포등을 이용하여 실시하는 세포치료, 유전자치료, 조직공학치료 등 대통령령으로 정하는 것을 말한다. 다만, 세포ㆍ조직을 생물학적 특성이 유지되는 범위에서 단순분리, 세척, 냉동, 해동 등의 최소한의 조작을 통하여 시술하는 것으로서 대통령령으로 정하는 것은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«인체세포등» : LegalTerm .regenerativeMedicine :=
  ⟨"인체세포등", "제2조제2호", "“인체세포등”이란 인체에서 유래한 줄기세포ㆍ조혈모세포ㆍ체세포ㆍ면역세포, 이종세포 등 대통령령으로 정하는 세포, 조직, 장기 및 유전물질 등을 말한다. 다만, 「인체조직안전 및 관리 등에 관한 법률」 제3조제1호에 따른 인체조직과 「장기등 이식에 관한 법률」 제4조제1호에 따른 장기등은 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«첨단재생의료 임상연구» : LegalTerm .regenerativeMedicine :=
  ⟨"첨단재생의료 임상연구", "제2조제3호", "“첨단재생의료 임상연구”란 환자의 삶의 질 향상 및 질병 치료 기회 확대를 목적으로 사람을 대상으로 첨단재생의료에 관하여 실시하는 연구로서 다음 각 목의 구분에 따라 대통령령으로 정하는 연구를 말한다.\n가. 사람의 생명 및 건강에 미치는 영향이 불확실하거나 그 위험도가 큰 임상연구\n나. 사람의 생명 및 건강에 부정적인 영향을 미칠 우려가 있어 상당한 주의를 요하는 임상연구\n다. 사람의 생명 및 건강에 미치는 영향이 잘 알려져 있고 그 위험도가 미미한 임상연구"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«연구대상자» : LegalTerm .regenerativeMedicine :=
  ⟨"연구대상자", "제2조제4호", "“연구대상자”란 첨단재생의료 임상연구의 대상이 되는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«첨단재생의료 치료» : LegalTerm .regenerativeMedicine :=
  ⟨"첨단재생의료 치료", "제2조제5호", "“첨단재생의료 치료”란 「의료법」 제12조에 따른 의료행위가 이루어지는 과정에서 첨단재생의료를 이용하는 의학적 치료로서 다음 각 목의 구분에 따라 대통령령으로 정하는 치료를 말한다.\n가. 사람의 생명 및 건강에 미치는 영향이 불확실하거나 그 위험도가 큰 치료\n나. 사람의 생명 및 건강에 부정적인 영향을 미칠 우려가 있어 상당한 주의를 요하는 치료\n다. 사람의 생명 및 건강에 미치는 영향이 잘 알려져 있고 그 위험도가 미미한 치료"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«치료대상자» : LegalTerm .regenerativeMedicine :=
  ⟨"치료대상자", "제2조제6호", "“치료대상자”란 대체치료제가 없거나 생명을 위협하는 중대한 질환, 「희귀질환관리법」 제2조제1호에 따른 희귀질환, 그 밖에 난치질환 등을 가진 사람으로서 첨단재생의료 치료의 대상이 되는 사람을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«첨단바이오의약품» : LegalTerm .regenerativeMedicine :=
  ⟨"첨단바이오의약품", "제2조제7호", "“첨단바이오의약품”이란 「약사법」 제2조제4호에 따른 의약품으로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 세포치료제: 사람 또는 동물의 살아 있는 세포를 체외에서 배양ㆍ증식하거나 선별하는 등 물리적, 화학적 또는 생물학적 방법으로 조작하여 제조한 의약품. 다만, 생물학적 특성이 유지되는 범위에서 단순분리, 세척, 냉동, 해동 등의 최소한의 조작을 통하여 제조된 것으로서 총리령으로 정하는 것은 제외한다.\n나. 유전자치료제: 유전물질의 발현에 영향을 주기 위하여 투여하는 것으로서 유전물질을 함유한 의약품 또는 유전물질이 변형ㆍ도입된 세포를 함유한 의약품\n다. 조직공학제제: 조직의 재생, 복원 또는 대체 등을 목적으로 사람 또는 동물의 살아 있는 세포나 조직에 공학기술을 적용하여 제조한 의약품\n라. 첨단바이오융복합제제: 세포치료제, 유전자치료제, 조직공학제제와 「의료기기법」 제2조제1항에 따른 의료기기가 물리적ㆍ화학적으로 결합(융합, 복합, 조합 등을 포함한다)하여 이루어진 의약품. 다만, 주된 기능이 의료기기에 해당하는 경우는 제외한다.\n마. 그 밖에 세포나 조직 또는 유전물질 등을 함유하는 의약품으로서 총리령으로 정하는 의약품"⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«첨단재생의료 및 첨단바이오의약품 정책위원회» : Institution .regenerativeMedicine :=
  ⟨"첨단재생의료 및 첨단바이오의약품 정책위원회", "제7조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 보건복지부장관 소속으로 첨단재생의료 및 첨단바이오의약품 정책위원회(이하 “정책위원회”라 한다)를 둔다.\n1. 기본계획의 수립 및 그 집행의 조정에 관한 사항\n2. 기본계획 및 시행계획의 이행 점검에 관한 사항\n3. 첨단재생의료의 범위ㆍ분류에 관한 사항\n4. 첨단재생의료 임상연구 또는 첨단재생의료 치료(이하 “첨단재생의료 실시”라 한다)의 승인 대상 및 심의 기준에 관한 사항\n5. 첨단재생의료 임상연구의 장기추적조사 운영에 관한 사항\n6. 제10조에 따른 첨단재생의료실시기관 및 제15조에 따른 첨단재생의료세포처리시설의 지정ㆍ허가 등 운영에 관한 사항\n7. 첨단재생의료 및 첨단바이오의약품 분야의 전문인력 양성 및 활용에 관한 사항\n8. 그 밖에 첨단재생의료 및 첨단바이오의약품 분야의 지원 및 관리에 관하여 필요한 사항"⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«첨단재생의료 및 첨단바이오의약품 심의위원회» : Institution .regenerativeMedicine :=
  ⟨"첨단재생의료 및 첨단바이오의약품 심의위원회", "제13조제1항", .required, "보건복지부장관과 식품의약품안전처장은 첨단재생의료 연구계획ㆍ첨단재생의료 치료계획의 심의 및 첨단바이오의약품 평가에 대한 자문 업무를 수행하기 위하여 공동 소속으로 첨단재생의료 및 첨단바이오의약품 심의위원회를 둔다."⟩

/-- 제13조제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .regenerativeMedicine :=
  ⟨"전문위원회", "제13조제6항", .optional, "심의위원회는 첨단재생의료 실시의 유형 및 방법, 인체세포등의 종류 등에 따라 분야별 또는 지역별 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제5항. 세포처리시설 폐업·휴업·재개 시 식품의약품안전처장 신고와 1개월 미만 휴업 예외. -/
abbrev notification (closing suspending resuming shortSuspension notified : Prop) (days : Nat) :
    Prop :=
  closing ∨ ((suspending ∨ resuming) ∧ ¬shortSuspension) → notified ∧ days ≤ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제1항. 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 첨단재생의료 및 첨단바이오의약품 정책위원회 중 ‘21명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 21

/-- 제7조제4항. 첨단재생의료 및 첨단바이오의약품 정책위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2. 첨단재생의료 임상연구의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 첨단재생의료 및 첨단바이오의약품 심의위원회 중 ‘25명 이내’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제13조제4항. 첨단재생의료 및 첨단바이오의약품 심의위원회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제5항. 첨단재생의료 및 첨단바이오의약품 심의위원회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제5항. 첨단재생의료세포처리시설 중 ‘7일 이내’. -/
abbrev bound15p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제15조제5항. 첨단재생의료세포처리시설 중 ‘1개월 미만’. -/
abbrev bound15p5n2 (months : Nat) : Prop :=
  months < 1

/-- 제15조제6항. 첨단재생의료세포처리시설 중 ‘3년마다’. -/
abbrev cycle15p6 (years : Nat) : Prop :=
  years = 3

/-- 제22조제1항. 자료제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제6항. 첨단바이오의약품의 제조업허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p6 (item1 item2 item3 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제23조제8항. 첨단바이오의약품의 제조업허가 등 중 ‘3년마다’. -/
abbrev cycle23p8 (years : Nat) : Prop :=
  years = 3

/-- 제27조제4항. 첨단바이오의약품의 수입 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 인체세포등 관리업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제3항. 인체세포등 관리업의 허가 등 중 ‘7일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제28조제3항. 인체세포등 관리업의 허가 등 중 ‘1개월 미만’. -/
abbrev bound28p3n2 (months : Nat) : Prop :=
  months < 1

/-- 제28조제4항. 인체세포등 관리업의 허가 등 중 ‘3년마다’. -/
abbrev cycle28p4 (years : Nat) : Prop :=
  years = 3

/-- 제28조제4항. 인체세포등 관리업의 허가 등 중 ‘3년마다’. -/
abbrev cycle28p4n2 (years : Nat) : Prop :=
  years = 3

/-- 제33조제1항. 자료제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제2항. 신속처리 대상 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제3항. 신속처리 대상 지정 중 ‘60일 이내’. -/
abbrev bound36p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제38조. 신속처리 대상 지정 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제1항. 허가 등의 취소와 업무정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제42조제2항. 허가 등의 취소와 업무정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제42조제2항제4호. 허가 등의 취소와 업무정지 등 중 ‘6개월 이내’. -/
abbrev bound42p2i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제2항제5호. 허가 등의 취소와 업무정지 등 중 ‘6개월 이내’. -/
abbrev bound42p2i5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제45조제5항. 업무정지처분을 갈음하여 부과하는 과징금처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제5항. 업무정지처분을 갈음하여 부과하는 과징금처분 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation45p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제57조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제57조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound57p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제58조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제59조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제59조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제59조제3항. 벌칙 중 ‘3년 이내’. -/
abbrev bound59p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제60조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount60 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제61조. 자격정지의 병과 중 ‘10년 이하’. -/
abbrev bound61 (years : Nat) : Prop :=
  years ≤ 10

/-- 제63조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제63조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount63p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제63조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount63p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.RegenerativeMedicine
