import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경영향평가법 -/

namespace KoreanLaw.EnvironmentalAssessment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전략환경영향평가» : LegalTerm .environmentalAssessment :=
  ⟨"전략환경영향평가", "제2조제1호", "“전략환경영향평가”란 환경에 영향을 미치는 계획을 수립할 때에 환경보전계획과의 부합 여부 확인 및 대안의 설정ㆍ분석 등을 통하여 환경적 측면에서 해당 계획의 적정성 및 입지의 타당성 등을 검토하여 국토의 지속가능한 발전을 도모하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«환경영향평가» : LegalTerm .environmentalAssessment :=
  ⟨"환경영향평가", "제2조제2호", "“환경영향평가”란 환경에 영향을 미치는 실시계획ㆍ시행계획 등의 허가ㆍ인가ㆍ승인ㆍ면허 또는 결정 등(이하 “승인등”이라 한다)을 할 때에 해당 사업이 환경에 미치는 영향을 미리 조사ㆍ예측ㆍ평가하여 해로운 환경영향을 피하거나 제거 또는 감소시킬 수 있는 방안을 마련하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소규모 환경영향평가» : LegalTerm .environmentalAssessment :=
  ⟨"소규모 환경영향평가", "제2조제3호", "“소규모 환경영향평가”란 환경보전이 필요한 지역이나 난개발(亂開發)이 우려되어 계획적 개발이 필요한 지역에서 개발사업을 시행할 때에 입지의 타당성과 환경에 미치는 영향을 미리 조사ㆍ예측ㆍ평가하여 환경보전방안을 마련하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«환경영향평가등» : LegalTerm .environmentalAssessment :=
  ⟨"환경영향평가등", "제2조제4호", "“환경영향평가등”이란 전략환경영향평가, 환경영향평가 및 소규모 환경영향평가를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«협의기준» : LegalTerm .environmentalAssessment :=
  ⟨"협의기준", "제2조제5호", "“협의기준”이란 사업의 시행으로 영향을 받게 되는 지역에서 다음 각 목의 어느 하나에 해당하는 기준으로는 「환경정책기본법」 제12조에 따른 환경기준을 유지하기 어렵거나 환경의 악화를 방지할 수 없다고 인정하여 사업자 또는 승인기관의 장이 해당 사업에 적용하기로 기후에너지환경부장관과 협의한 기준을 말한다.\n가. 「가축분뇨의 관리 및 이용에 관한 법률」 제13조에 따른 방류수수질기준\n나. 「대기환경보전법」 제16조에 따른 배출허용기준\n다. 「물환경보전법」 제12조제3항에 따른 방류수 수질기준\n라. 「물환경보전법」 제32조에 따른 배출허용기준\n마. 「폐기물관리법」 제31조제1항에 따른 폐기물처리시설의 관리기준\n바. 「하수도법」 제7조에 따른 방류수수질기준\n사. 「소음ㆍ진동관리법」 제7조에 따른 소음ㆍ진동의 배출허용기준\n아. 「소음ㆍ진동관리법」 제26조에 따른 교통소음ㆍ진동 관리기준\n자. 그 밖에 관계 법률에서 환경보전을 위하여 정하고 있는 오염물질의 배출기준"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«환경영향평가사» : LegalTerm .environmentalAssessment :=
  ⟨"환경영향평가사", "제2조제6호", "“환경영향평가사”란 환경 현황 조사, 환경영향 예측ㆍ분석, 환경보전방안의 설정 및 대안 평가 등을 통하여 환경영향평가서 등의 작성 등에 관한 업무를 수행하는 사람으로서 제63조제1항에 따른 자격을 취득한 사람을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«환경영향평가협의회» : Institution .environmentalAssessment :=
  ⟨"환경영향평가협의회", "제8조제1항", .required, "기후에너지환경부장관, 계획 수립기관의 장, 계획이나 사업에 대하여 승인등을 하는 기관의 장(이하 “승인기관의 장”이라 한다) 또는 승인등을 받지 아니하여도 되는 사업자는 다음 각 호의 사항을 심의하기 위하여 환경영향평가협의회를 구성ㆍ운영하여야 한다.\n1. 제11조와 제24조에 따른 평가 항목ㆍ범위 등의 결정에 관한 사항\n2. 제31조제2항에 따른 환경영향평가 협의 내용의 조정에 관한 사항\n3. 제51조제2항에 따른 약식절차에 의한 환경영향평가 실시 여부에 관한 사항\n4. 제52조제3항에 따른 의견 수렴 내용과 협의 내용의 조정에 관한 사항\n5. 제52조의2제1항에 따른 심층평가 대상과 제52조의3제2항에 따른 신속평가 대상 결정에 관한 사항\n6. 그 밖에 원활한 환경영향평가등을 위하여 필요한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제71조제1항. 설치 선언. -/
def «설치».«환경영향평가협회» : Institution .environmentalAssessment :=
  ⟨"환경영향평가협회", "제71조제1항", .optional, "환경영향평가업자 및 환경영향평가등과 관련된 업무에 종사하는 자는 환경영향평가등에 관한 조사ㆍ연구ㆍ교육ㆍ홍보와 그 밖에 환경영향평가등과 관련된 업무의 건전한 발전을 위하여 환경영향평가협회(이하 이 장에서 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 전략환경영향평가의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제10조. 전략환경영향평가 대상 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제4항. 전략환경영향평가서의 검토 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제5항. 전략환경영향평가서의 검토 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 협의 내용의 통보기간 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 재협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 재협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 환경영향평가의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제23조. 환경영향평가 대상 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제3항. 평가 항목ㆍ범위 등의 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제3항. 주민 등의 의견 수렴 중 ‘20일 이상’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≥ 20

/-- 제25조제5항. 주민 등의 의견 수렴 중 각 호의 결합(모두). -/
abbrev allItems25p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제28조제4항. 환경영향평가서의 검토 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제5항. 환경영향평가서의 검토 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제6항. 환경영향평가서의 검토 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제4항. 협의 내용의 통보기간 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 재협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제37조제1항. 사업착공등의 통보 중 ‘3개월 이상’. -/
abbrev bound37p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제37조제1항. 사업착공등의 통보 중 ‘3개월 이상’. -/
abbrev bound37p1n2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제38조제2항. 협의 내용 등에 대한 이행의무의 승계 등 중 ‘30일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조제4항. 조치명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 재평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제2항. 소규모 환경영향평가의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제4항. 소규모 환경영향평가서의 작성 및 협의 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제3항. 소규모 환경영향평가서의 검토 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation45p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제45조제5항. 소규모 환경영향평가서의 검토 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조의2제1항. 심층평가 대상 결정 및 절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제2항. 환경영향평가의 대행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제56조의2제2항. 권리ㆍ의무의 승계 중 ‘1개월 이내’. -/
abbrev bound56s2p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제58조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제58조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound58p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제58조제1항제3호. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound58p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조제1항제4호. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound58p1i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제58조제1항제4호. 등록의 취소 등 중 ‘2년 이상’. -/
abbrev bound58p1i4n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제58조제1항제7호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound58p1i7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제61조제1항. 환경영향평가 대행 실적의 보고 등 중 ‘30일 이내’. -/
abbrev bound61p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제61조제3항. 환경영향평가 대행 실적의 보고 등 중 ‘매년’의 주기. -/
abbrev annual61p3 (years : Nat) : Prop :=
  years = 1

/-- 제62조의2제1항. 환경영향평가기술자의 육성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조의4제1항. 환경영향평가기술자의 인정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s4p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제63조제2항. 환경영향평가사 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제63조의2제1항. 환경영향평가사 자격시험 중 ‘1회 이상’. -/
abbrev bound63s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제63조의2제1항. 환경영향평가사 자격시험 중 ‘매년’의 주기. -/
abbrev annual63s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제65조제1항. 환경영향평가사의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제65조제1항제2호. 환경영향평가사의 자격취소 등 중 ‘1년 이내’. -/
abbrev bound65p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제66조제2항. 환경영향평가서등의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조의2제1항. 환경영향평가 협의 위반사실의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem66s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조. 벌칙 중 ‘5년 이하’. -/
abbrev bound73 (years : Nat) : Prop :=
  years ≤ 5

/-- 제73조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount73 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제74조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item1s2 item2 item3 item4 item4s2 item4s3 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7

/-- 제74조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound74p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제74조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount74p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제74조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p2 (item1 item2 item3 item3s2 item3s3 item4 item5 item5s2 item6 item6s2 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8

/-- 제74조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound74p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제74조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount74p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제75조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare75 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제76조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount76p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제76조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount76p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제76조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p3 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제76조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount76p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제76조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p4 (item1 item2 item3 item4 item5 item6 item8 item8s2 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item8s2 ∨ item9

/-- 제76조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount76p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제76조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조제5항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount76p5 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.EnvironmentalAssessment
