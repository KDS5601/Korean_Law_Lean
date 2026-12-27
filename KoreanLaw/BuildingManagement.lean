import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건축물관리법 -/

namespace KoreanLaw.BuildingManagement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«건축물» : LegalTerm .buildingManagement :=
  ⟨"건축물", "제2조제1호", "“건축물”이란 「건축법」 제2조제1항제2호에 따른 건축물을 말한다. 다만, 「건축법」 제3조제1항 각 호의 어느 하나에 해당하는 건축물은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«건축물관리» : LegalTerm .buildingManagement :=
  ⟨"건축물관리", "제2조제2호", "“건축물관리”란 관리자가 해당 건축물이 멸실될 때까지 유지ㆍ점검ㆍ보수ㆍ보강 또는 해체하는 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관리자» : LegalTerm .buildingManagement :=
  ⟨"관리자", "제2조제3호", "“관리자”란 관계 법령에 따라 해당 건축물의 관리자로 규정된 자 또는 해당 건축물의 소유자를 말한다. 이 경우 해당 건축물의 소유자와의 관리계약 등에 따라 건축물의 관리책임을 진 자는 관리자로 본다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«생애이력 정보» : LegalTerm .buildingManagement :=
  ⟨"생애이력 정보", "제2조제4호", "“생애이력 정보”란 건축물의 기획ㆍ설계, 시공, 유지관리, 멸실 등 건축물의 생애 동안에 생산되는 문서정보와 도면정보 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«건축물관리계획» : LegalTerm .buildingManagement :=
  ⟨"건축물관리계획", "제2조제5호", "“건축물관리계획”이란 건축물의 안전을 확보하고 사용가치를 유지ㆍ향상시키기 위하여 제11조에 따라 수립되는 계획을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«화재안전성능보강» : LegalTerm .buildingManagement :=
  ⟨"화재안전성능보강", "제2조제6호", "“화재안전성능보강”이란 「건축법」 제22조에 따른 사용승인(이하 “사용승인”이라 한다)을 받은 건축물에 대하여 마감재의 교체, 방화구획의 보완, 스프링클러 등 소화설비의 설치 등 화재안전시설ㆍ설비의 보강을 통하여 화재 시 건축물의 안전성능을 개선하는 모든 행위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«해체» : LegalTerm .buildingManagement :=
  ⟨"해체", "제2조제7호", "“해체”란 건축물을 건축ㆍ대수선ㆍ리모델링하거나 멸실시키기 위하여 건축물 전체 또는 일부를 파괴하거나 절단하여 제거하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«멸실» : LegalTerm .buildingManagement :=
  ⟨"멸실", "제2조제8호", "“멸실”이란 건축물이 해체, 노후화 및 재해 등으로 효용 및 형체를 완전히 상실한 상태를 말한다."⟩

/-- 제40조제2항. 설치 선언. -/
def «설치».«지역건축물관리지원센터» : Institution .buildingManagement :=
  ⟨"지역건축물관리지원센터", "제40조제2항", .optional, "특별자치시장ㆍ특별자치도지사 또는 시장ㆍ군수ㆍ구청장은 제1항에 따른 기술지원, 정보제공, 안전대책의 수립 등을 위하여 필요한 경우에는 지역건축물관리지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제46조제4항. 설치 선언. -/
def «설치».«중앙건축물사고조사위원회» : Institution .buildingManagement :=
  ⟨"중앙건축물사고조사위원회", "제46조제4항", .optional, "국토교통부장관은 대통령령으로 정하는 규모 이상의 피해가 발생한 건축물의 사고조사 등을 위하여 필요하다고 인정되는 때에는 중앙건축물사고조사위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제46조제5항. 설치 선언. -/
def «설치».«건축물사고조사위원회» : Institution .buildingManagement :=
  ⟨"건축물사고조사위원회", "제46조제5항", .optional, "특별자치시장ㆍ특별자치도지사 또는 시장ㆍ군수ㆍ구청장은 관할 건축물에 대한 붕괴ㆍ파손 등의 사고조사 등을 위하여 필요하다고 인정되는 때에는 건축물사고조사위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제50조제3항. 설치 선언. -/
def «설치».«건축물관리점검 평가위원회» : Institution .buildingManagement :=
  ⟨"건축물관리점검 평가위원회", "제50조제3항", .required, "제2항제3호에 따른 건축물관리점검 결과의 평가에 관한 권한을 위탁받은 기관은 평가의 공정성과 전문성을 확보하기 위하여 건축물관리점검 평가위원회를 설치하고 그 심의를 거쳐야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제3항. 사용승인부터 최초 점검까지의 기한과 점검 개시일 기준 주기(년). -/
abbrev inspectionSchedule (firstAfterYears intervalYears : Nat) : Prop :=
  firstAfterYears ≤ 5 ∧ intervalYears = 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 관리자 등의 의무 중 ‘매년’의 주기. -/
abbrev annual4p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제3항. 건축물 생애이력 정보체계 구축 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 건축물 생애이력 정보의 공개 및 활용 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 건축물 생애관리대장 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제5항. 건축물관리계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle11p5 (years : Nat) : Prop :=
  years = 3

/-- 제13조제3항. 정기점검의 실시 중 ‘5년 이내’. -/
abbrev bound13p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제1항. 긴급점검의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 긴급점검의 실시 중 ‘1개월 이내’. -/
abbrev bound14p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제15조제1항. 소규모 노후 건축물등 점검의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항제1호. 소규모 노후 건축물등 점검의 실시 중 ‘30년 이상’. -/
abbrev bound15p1i1 (years : Nat) : Prop :=
  years ≥ 30

/-- 제16조제2항. 안전진단의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 건축물관리점검기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제5항. 건축물관리점검기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 건축물관리점검의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 건축물관리점검 결과의 보고 중 ‘30일 이내’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제1항. 건축물관리점검기관에 대한 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 건축물관리점검기관에 대한 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound25p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제1항. 건축물관리점검기관에 대한 영업정지 등 중 ‘1억원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제27조제2항. 기존 건축물의 화재안전성능보강 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제30조제2항. 건축물 해체의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제4항. 건축물 해체의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제5항. 건축물 해체의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제6항. 건축물 해체의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제2항. 해체공사 착공신고 등 중 ‘7일 이내’. -/
abbrev bound30s2p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제31조제2항. 건축물 해체공사감리자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제4항. 건축물 해체공사감리자의 지정 등 중 ‘1년 이내’. -/
abbrev bound31p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제5항. 해체공사감리자의 업무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 건축물 해체공사 완료신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 건축물 해체공사 완료신고 중 ‘30일 이내’. -/
abbrev bound33p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조제1항. 건축물의 멸실신고 중 ‘30일 이내’. -/
abbrev bound34p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제41조제1항. 건축물에 대한 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 빈 건축물 정비 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조. 빈 건축물 정비 중 ‘1년 이상’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≥ 1

/-- 제42조. 빈 건축물 정비 중 ‘60일 이내’. -/
abbrev bound42n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제43조제2항. 빈 건축물 정비 절차 등 중 ‘1회 이상’. -/
abbrev bound43p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제44조제2항. 공공건축물의 재난예방 중 ‘30일 이내’. -/
abbrev bound44p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21

/-- 제51조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound51p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제51조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제51조제2항. 벌칙 중 ‘1년 이상’. -/
abbrev bound51p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제51조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제51조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound51s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제51조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount51s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제52조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제52조. 벌칙 중 ‘1년 이하’. -/
abbrev bound52 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제54조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount54p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제54조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제54조제4항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount54p4 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.BuildingManagement
