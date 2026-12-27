import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농업기계화 촉진법 -/

namespace KoreanLaw.FarmMachinery

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농업기계» : LegalTerm .farmMachinery :=
  ⟨"농업기계", "제2조제1호", "“농업기계”란 다음 각 목에 해당하는 것으로서 농림축산식품부령으로 정하는 것을 말한다.\n가. 농림축산물의 생산에 사용되는 기계ㆍ설비 및 그 부속 기자재\n나. 농림축산물과 그 부산물의 생산 후 처리작업에 사용되는 기계ㆍ설비 및 그 부속 기자재\n다. 농림축산물 생산시설의 환경 제어와 자동화에 사용되는 기계ㆍ설비 및 그 부속 기자재\n라. 그 밖에 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업과 같은 조 제8호에 따른 식품산업(농림축산물을 보관, 수송 및 판매하는 산업은 제외한다)에 사용되는 기계ㆍ설비 및 그 부속 기자재"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농업기계화사업» : LegalTerm .farmMachinery :=
  ⟨"농업기계화사업", "제2조제2호", "“농업기계화사업”이란 농업기계의 연구, 조사, 개발, 생산, 보급, 이용, 기술훈련, 사후관리, 안전관리 등을 통하여 농업생산기술의 향상과 농업의 구조 및 경영 개선을 도모하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«검정» : LegalTerm .farmMachinery :=
  ⟨"검정", "제2조제3호", "“검정”이란 농업기계가 특정표준이나 시험방법 또는 기준에 적합한지를 객관적으로 시험ㆍ확인하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«폐기» : LegalTerm .farmMachinery :=
  ⟨"폐기", "제2조제4호", "“폐기”란 농업기계를 해체하여 그 기능을 유지할 수 없도록 압축ㆍ파쇄(破碎) 또는 절단하거나, 농업기계를 해체하지 아니하고 바로 압축ㆍ파쇄하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농업기계해체재활용업» : LegalTerm .farmMachinery :=
  ⟨"농업기계해체재활용업", "제2조제5호", "“농업기계해체재활용업”이란 폐기 요청된 농업기계의 인수(引受), 수리를 목적으로 한 재사용 가능 부품의 회수 및 폐기를 업(業)으로 하는 것을 말한다."⟩

/-- 제6조의3제1항. 설치 선언. -/
def «설치».«농업기계화 정책심의회» : Institution .farmMachinery :=
  ⟨"농업기계화 정책심의회", "제6조의3제1항", .required, "농업기계화와 농업기계화사업의 촉진에 관한 사항 등을 심의하기 위하여 농림축산식품부장관 소속으로 농업기계화 정책심의회(이하 “심의회”라 한다)를 둔다."⟩

/-- 제6조의3제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .farmMachinery :=
  ⟨"분과위원회", "제6조의3제5항", .optional, "심의회의 원활한 운영을 위하여 심의회에 분야별로 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조의3제3항. 농업기계화 정책심의회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 15

/-- 제17조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제12조의3제1항에 따라 농업기계의 검정 업무를 대행하는 검정대행기관의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 농업기계화 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 농업기계화 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item1s2 item2 item3 item3s2 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item1s2 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item4s2 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제4항. 농업기계화 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제5조제7항. 농업기계화 기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조의2제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의3제3항. 농업기계화 정책심의회 중 ‘15명 이내’. -/
abbrev bound6s3p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조의3제4항. 농업기계화 정책심의회 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의6제1항. 농업기계해체재활용업자의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조의6제1항. 농업기계해체재활용업자의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound9s6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의7제1항제1호. 중고거래의 신고 중 ‘15일 이내’. -/
abbrev bound9s7p1i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조의7제1항제2호. 중고거래의 신고 중 ‘15일 이내’. -/
abbrev bound9s7p1i2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조의7제1항제3호. 중고거래의 신고 중 ‘15일 이내’. -/
abbrev bound9s7p1i3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조의2제1항. 농업기계의 교환 또는 환불 요건 중 각 호의 결합(모두). -/
abbrev allItems11s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제11조의2제1항. 농업기계의 교환 또는 환불 요건 중 ‘2년 이내’. -/
abbrev bound11s2p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조의2제1항제2호. 농업기계의 교환 또는 환불 요건 중 ‘2년 이내’. -/
abbrev bound11s2p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조의2제1항. 안전교육 중 ‘매년’의 주기. -/
abbrev annual12s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조의3제4항. 검정대행기관의 지정 중 ‘3년마다’. -/
abbrev cycle12s3p4 (years : Nat) : Prop :=
  years = 3

/-- 제12조의4제1항. 검정대행기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조의4제1항. 검정대행기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound12s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제19조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제19조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제19조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount19p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FarmMachinery
