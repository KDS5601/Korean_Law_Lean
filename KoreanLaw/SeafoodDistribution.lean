import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수산물 유통의 관리 및 지원에 관한 법률 -/

namespace KoreanLaw.SeafoodDistribution

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수산물» : LegalTerm .seafoodDistribution :=
  ⟨"수산물", "제2조제1호", "“수산물”이란 수산업활동으로 생산되는 산물로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수산물유통산업» : LegalTerm .seafoodDistribution :=
  ⟨"수산물유통산업", "제2조제2호", "“수산물유통산업”이란 수산물의 도매ㆍ소매 및 이를 경영하기 위한 보관ㆍ배송ㆍ포장과 이와 관련된 정보ㆍ용역의 제공 등을 목적으로 하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수산물유통사업자» : LegalTerm .seafoodDistribution :=
  ⟨"수산물유통사업자", "제2조제3호", "“수산물유통사업자”란 수산물유통산업을 영위하는 자 또는 그와의 계약에 따라 수산물유통산업을 수행하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수산물산지위판장» : LegalTerm .seafoodDistribution :=
  ⟨"수산물산지위판장", "제2조제4호", "“수산물산지위판장”이란 「수산업협동조합법」에 따른 지구별 수산업협동조합, 업종별 수산업협동조합 및 수산물가공 수산업협동조합, 수산업협동조합중앙회, 그 밖에 대통령령으로 정하는 생산자단체와 생산자가 수산물을 도매하기 위하여 제10조에 따라 개설하는 시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산지중도매인» : LegalTerm .seafoodDistribution :=
  ⟨"산지중도매인", "제2조제5호", "“산지중도매인”(産地仲都賣人)이란 수산물산지위판장 개설자의 지정을 받아 다음 각 목의 영업을 하는 자를 말한다.\n가. 수산물산지위판장에 상장된 수산물을 매수하여 도매하거나 매매를 중개하는 영업\n나. 수산물산지위판장 개설자로부터 허가를 받은 비상장 수산물을 매수 또는 위탁받아 도매하거나 매매를 중개하는 영업"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«산지매매참가인» : LegalTerm .seafoodDistribution :=
  ⟨"산지매매참가인", "제2조제6호", "“산지매매참가인”이란 수산물산지위판장 개설자에게 신고를 하고 수산물산지위판장에 상장된 수산물을 직접 매수하는 자로서 산지중도매인이 아닌 가공업자ㆍ소매업자ㆍ수출업자 또는 소비자단체 등 수산물의 수요자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«산지경매사» : LegalTerm .seafoodDistribution :=
  ⟨"산지경매사", "제2조제7호", "“산지경매사”란 해양수산부장관이 실시하는 산지경매사 자격시험에 합격하고, 수산물산지위판장에 상장된 수산물의 가격 평가 및 경락자 결정 등의 업무를 수행하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«수산물전자거래» : LegalTerm .seafoodDistribution :=
  ⟨"수산물전자거래", "제2조제8호", "“수산물전자거래”란 수산물을 「전자문서 및 전자거래 기본법」 제2조제5호에 따른 전자거래의 방법으로 거래하는 것을 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«수산물유통발전협의회» : Institution .seafoodDistribution :=
  ⟨"수산물유통발전협의회", "제9조제1항", .optional, "해양수산부장관은 수산물유통산업 발전에 관한 다음 각 호의 사항을 관계 행정기관과 협의하기 위하여 수산물유통발전협의회를 구성ㆍ운영할 수 있다.\n1. 기본계획 및 연도별시행계획의 수립\n2. 수산물 유통체계의 효율화\n3. 수산물유통산업의 발전을 위한 정책 사항\n4. 수산물 수급관리\n5. 그 밖에 해양수산부장관이 수산물유통산업 발전과 관련하여 협의가 필요하다고 인정하는 사항"⟩

/-- 제53조제1항. 설치 선언. -/
def «설치».«수산물 유통협회» : Institution .seafoodDistribution :=
  ⟨"수산물 유통협회", "제53조제1항", .optional, "수산물유통사업자는 수산물유통산업의 건전한 발전과 공동의 이익을 도모하기 위하여 대통령령으로 정하는 바에 따라 해양수산부장관의 인가를 받아 수산물 유통협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제16조제5항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
산지경매사. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제1항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조. 위판장 개설구역 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 산지중도매인의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조제5항. 산지중도매인의 지정 중 ‘5년 이상 10년 이하’. -/
abbrev bound14p5 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 10

/-- 제14조제5항. 산지중도매인의 지정 중 ‘3년 이상 10년 이하’. -/
abbrev bound14p5n2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 10

/-- 제16조제2항. 산지경매사의 임면 및 업무 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제1항. 위판장의 평가 중 ‘2년마다’. -/
abbrev cycle21p1 (years : Nat) : Prop :=
  years = 2

/-- 제26조제1항. 허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제2항. 허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제26조제2항. 허가 등의 취소 등 중 ‘6개월 이내’. -/
abbrev bound26p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제3항. 허가 등의 취소 등 중 ‘6개월 이내’. -/
abbrev bound26p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제4항. 허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제4항. 허가 등의 취소 등 중 ‘6개월 이내’. -/
abbrev bound26p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제1항. 수산물 이력추적관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제3항. 수산물 이력추적관리 중 ‘1개월 이내’. -/
abbrev bound27p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제28조제2항. 이력추적관리 등록의 유효기간 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제2항. 이력추적관리 자료의 제출 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조제1항. 이력추적관리 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조제1항. 이력추적관리 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound30p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조. 이력표시수산물에 대한 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 수산업관측 중 ‘매년’의 주기. -/
abbrev annual38p1 (years : Nat) : Prop :=
  years = 1

/-- 제56조제1항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제57조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제59조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조. 벌칙 중 ‘3년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제60조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제60조. 벌칙 중 ‘2년 이하’. -/
abbrev bound60 (years : Nat) : Prop :=
  years ≤ 2

/-- 제60조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount60 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제61조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제61조. 벌칙 중 ‘1년 이하’. -/
abbrev bound61 (years : Nat) : Prop :=
  years ≤ 1

/-- 제61조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare62 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제63조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount63p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SeafoodDistribution
