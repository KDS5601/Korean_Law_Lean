import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 화학물질관리법 -/

namespace KoreanLaw.Chemicals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«화학물질» : LegalTerm .chemicals :=
  ⟨"화학물질", "제2조제1호", "\"화학물질\"이란 「화학물질의 등록 및 평가 등에 관한 법률」 제2조제1호에 따른 화학물질을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«인체급성유해성물질» : LegalTerm .chemicals :=
  ⟨"인체급성유해성물질", "제2조제2호", "\"인체급성유해성물질\"이란 「화학물질의 등록 및 평가 등에 관한 법률」 제2조제6호에 따른 인체급성유해성물질을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«인체만성유해성물질» : LegalTerm .chemicals :=
  ⟨"인체만성유해성물질", "제2조제2호의2", "\"인체만성유해성물질\"이란 「화학물질의 등록 및 평가 등에 관한 법률」 제2조제6호의2에 따른 인체만성유해성물질을 말한다."⟩

/-- 제2조제2호의3. 정의 선언. -/
def «정의».«생태유해성물질» : LegalTerm .chemicals :=
  ⟨"생태유해성물질", "제2조제2호의3", "\"생태유해성물질\"이란 「화학물질의 등록 및 평가 등에 관한 법률」 제2조제6호의3에 따른 생태유해성물질을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«허가물질» : LegalTerm .chemicals :=
  ⟨"허가물질", "제2조제3호", "\"허가물질\"이란 「화학물질의 등록 및 평가 등에 관한 법률」 제2조제7호에 따른 허가물질을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«제한물질» : LegalTerm .chemicals :=
  ⟨"제한물질", "제2조제4호", "\"제한물질\"이란 「화학물질의 등록 및 평가 등에 관한 법률」 제2조제8호에 따른 제한물질을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«금지물질» : LegalTerm .chemicals :=
  ⟨"금지물질", "제2조제5호", "\"금지물질\"이란 「화학물질의 등록 및 평가 등에 관한 법률」 제2조제9호에 따른 금지물질을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«사고대비물질» : LegalTerm .chemicals :=
  ⟨"사고대비물질", "제2조제6호", "\"사고대비물질\"이란 화학물질 중에서 급성독성(急性毒性)ㆍ폭발성 등이 강하여 화학사고의 발생 가능성이 높거나 화학사고가 발생한 경우에 그 피해 규모가 클 것으로 우려되는 화학물질로서 화학사고 대비가 필요하다고 인정하여 제39조에 따라 기후에너지환경부장관이 지정ㆍ고시한 화학물질을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«유해화학물질» : LegalTerm .chemicals :=
  ⟨"유해화학물질", "제2조제7호", "\"유해화학물질\"이란 인체급성유해성물질, 인체만성유해성물질, 생태유해성물질 및 사고대비물질을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«유해성» : LegalTerm .chemicals :=
  ⟨"유해성", "제2조제9호", "\"유해성\"이란 화학물질의 독성 등 사람의 건강이나 환경에 좋지 아니한 영향을 미치는 화학물질 고유의 성질을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«위해성» : LegalTerm .chemicals :=
  ⟨"위해성", "제2조제10호", "\"위해성\"이란 유해성이 있는 화학물질이 노출되는 경우 사람의 건강이나 환경에 피해를 줄 수 있는 정도를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«취급시설» : LegalTerm .chemicals :=
  ⟨"취급시설", "제2조제11호", "\"취급시설\"이란 화학물질을 제조, 보관ㆍ저장, 운반(항공기ㆍ선박ㆍ철도를 이용한 운반은 제외한다) 또는 사용하는 시설이나 설비를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«취급» : LegalTerm .chemicals :=
  ⟨"취급", "제2조제12호", "\"취급\"이란 화학물질을 제조, 수입, 판매, 보관ㆍ저장, 운반 또는 사용하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«화학사고» : LegalTerm .chemicals :=
  ⟨"화학사고", "제2조제13호", "\"화학사고\"란 시설의 교체 등 작업 시 작업자의 과실, 시설 결함ㆍ노후화, 자연재해, 운송사고 등으로 인하여 화학물질이 사람이나 환경에 유출ㆍ누출되어 발생하는 모든 상황을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«화학물질관리위원회» : Institution .chemicals :=
  ⟨"화학물질관리위원회", "제7조제1항", .required, "기본계획의 수립 등 화학물질 관리와 관련한 중요 사항을 심의하기 위하여 기후에너지환경부장관 소속으로 화학물질관리위원회(이하 \"관리위원회\"라 한다)를 둔다."⟩

/-- 제7조제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .chemicals :=
  ⟨"전문위원회", "제7조제6항", .optional, "관리위원회의 심의사항을 전문적으로 연구ㆍ검토하기 위하여 필요한 경우에는 관리위원회의 위원과 관련 분야의 전문가로 구성되는 분야별 전문위원회를 둘 수 있다."⟩

/-- 제12조제4항. 설치 선언. -/
def «설치».«화학물질정보공개심의위원회» : Institution .chemicals :=
  ⟨"화학물질정보공개심의위원회", "제12조제4항", .required, "제1항부터 제3항까지에 따른 화학물질 취급정보에 대한 공개 여부를 심의하기 위하여 관리위원회에 화학물질정보공개심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제36조제2항. 대통령령상 기준 과징금의 절반까지 가중ㆍ감경할 수 있는 금액 범위. -/
abbrev adjustmentRange (base adjusted : Nat) : Prop :=
  base ≤ 2 * adjusted ∧ 2 * adjusted ≤ 3 * base

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제6조제1항. 화학물질의 관리에 관한 기본계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 화학물질의 관리에 관한 기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제2항. 화학물질관리위원회 중 ‘30명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제7조제5항. 화학물질관리위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes7p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제1항. 화학물질확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item3s2 item3s3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제1항. 화학물질 통계조사 및 정보체계 구축ㆍ운영 중 ‘2년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 2

/-- 제10조제3항. 화학물질 통계조사 및 정보체계 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 화학물질 배출량조사 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조의2제1항. 화학물질 배출저감계획서의 작성ㆍ제출 등 중 ‘5년마다’. -/
abbrev cycle11s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제14조제1항. 취급자의 개인보호장구 착용 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항. 허가물질의 제조ㆍ수입ㆍ사용 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제9항. 허가물질의 제조ㆍ수입ㆍ사용 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 제한물질 또는 금지물질의 수출승인 등 중 ‘매년’의 주기. -/
abbrev annual21p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제3항. 화학사고예방관리계획서의 작성ㆍ제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제4항. 화학사고예방관리계획서의 작성ㆍ제출 중 ‘5년마다’. -/
abbrev cycle23p4 (years : Nat) : Prop :=
  years = 5

/-- 제23조의3제1항. 화학사고예방관리계획서의 지역사회 고지 중 ‘1회 이상’. -/
abbrev bound23s3p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제23조의3제1항. 화학사고예방관리계획서의 지역사회 고지 중 ‘1개월 이내’. -/
abbrev bound23s3p1n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제23조의3제1항. 화학사고예방관리계획서의 지역사회 고지 중 ‘매년’의 주기. -/
abbrev annual23s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제4항. 취급시설의 배치ㆍ설치 및 관리 기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제5항. 취급시설의 배치ㆍ설치 및 관리 기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 취급시설 개선명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 취급시설 등의 자체 점검 중 ‘1회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제28조의2제1항. 유해화학물질 통신판매 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조. 유해화학물질 영업허가 등의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조의3제1항. 시약 판매업 또는 취급시설 없는 유해화학물질 판매업의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 유해화학물질 영업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제3항. 유해화학물질관리자 중 ‘30일 이내’. -/
abbrev bound32p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제32조제3항. 유해화학물질관리자 중 ‘30일 이내’. -/
abbrev bound32p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제32조제3항. 유해화학물질관리자 중 ‘30일 이내’. -/
abbrev bound32p3n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조제4항. 유해화학물질 취급중단 및 휴업ㆍ폐업 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조의2제1항. 유해화학물질 영업자에 대한 개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item8s2 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제35조제1항. 유해화학물질 영업허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제1항제5호. 유해화학물질 영업허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound35p1i5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항제6호. 유해화학물질 영업허가의 취소 등 중 ‘3회 이상’. -/
abbrev bound35p1i6 (times : Nat) : Prop :=
  times ≥ 3

/-- 제35조제2항. 유해화학물질 영업허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound35p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제2항제14호. 유해화학물질 영업허가의 취소 등 중 ‘2년 이내’. -/
abbrev bound35p2i14 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조제2항제14호. 유해화학물질 영업허가의 취소 등 중 ‘2년 이상’. -/
abbrev bound35p2i14n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제36조제1항. 영업정지 처분을 갈음하여 부과하는 과징금 처분 중 ‘100분의 5 이하’. -/
abbrev ratio36p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제37조제1항. 권리ㆍ의무의 승계 중 ‘90일 이내’. -/
abbrev bound37p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제37조제2항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제4항. 권리ㆍ의무의 승계 중 ‘30일 이내’. -/
abbrev bound37p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제39조. 사고대비물질의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조의3. 자료 제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48s3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제50조제1항. 서류의 기록ㆍ보존 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item6s2 item6s3 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7

/-- 제53조제5항. 화학물질 관리에 관한 협회 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item2s2 item2s3 item3 item3s2 item5 item6 item7 item8 item9 item10 item11 item11s2 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item12 ∨ item13

/-- 제57조. 벌칙 중 ‘10년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 10

/-- 제57조. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item2s2 item3 item3s2 item3s3 item3s4 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제58조. 벌칙 중 ‘5년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제59조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 item4 item6 item7 item8 item9 item10 item10s2 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12

/-- 제59조. 벌칙 중 ‘3년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제60조. 벌칙 중 ‘2년 이하’. -/
abbrev bound60 (years : Nat) : Prop :=
  years ≤ 2

/-- 제60조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount60 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제61조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item1s2 item2 item3 item3s2 item3s3 item3s4 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item4s2 ∨ item5

/-- 제61조. 벌칙 중 ‘1년 이하’. -/
abbrev bound61 (years : Nat) : Prop :=
  years ≤ 1

/-- 제61조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item1s2 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound62 (months : Nat) : Prop :=
  months ≤ 6

/-- 제62조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제63조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare63 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제64조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item3s7 item4 item5 item5s2 item6 item7 item8 item9 item10 item10s2 item10s3 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item3s7 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item10s3 ∨ item11

/-- 제64조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item1s2 item1s3 item1s4 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제64조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Chemicals
