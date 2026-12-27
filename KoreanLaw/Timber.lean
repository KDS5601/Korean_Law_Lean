import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 목재의 지속가능한 이용에 관한 법률 -/

namespace KoreanLaw.Timber

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«목재» : LegalTerm .timber :=
  ⟨"목재", "제2조제1호", "“목재”란 「산림자원의 조성 및 관리에 관한 법률」에 따른 입목ㆍ죽을 벌채한 산물(원목 및 수입한 산물을 포함한다)을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«원목» : LegalTerm .timber :=
  ⟨"원목", "제2조제1호의2", "“원목”이란 벌채 후 제재(製材)하지 아니한 통나무를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«목재제품» : LegalTerm .timber :=
  ⟨"목재제품", "제2조제2호", "“목재제품”이란 목재 또는 목재와 다른 원료를 물리적ㆍ화학적으로 가공하여 생산된 제품(수입한 제품을 포함한다)으로서 대통령령으로 정하는 비율 이상의 목재가 포함된 제품을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«목재생산업» : LegalTerm .timber :=
  ⟨"목재생산업", "제2조제3호", "“목재생산업”이란 「산림자원의 조성 및 관리에 관한 법률」에 따른 입목ㆍ죽을 벌채ㆍ제재하거나 유통(원목 및 수입한 산물의 제재ㆍ유통을 포함한다)하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«목재산업» : LegalTerm .timber :=
  ⟨"목재산업", "제2조제4호", "“목재산업”이란 목재제품을 생산ㆍ판매하는 산업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«목재문화» : LegalTerm .timber :=
  ⟨"목재문화", "제2조제5호", "“목재문화”란 목재의 다양한 기능을 구현하는 목재제품을 선호하고 이용하는 사회구성원의 공통된 가치관ㆍ지식ㆍ규범과 생활양식을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«목재문화지수» : LegalTerm .timber :=
  ⟨"목재문화지수", "제2조제6호", "“목재문화지수”란 목재문화의 정착 및 진흥에 관한 정도를 수치로 표시한 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«목재교육» : LegalTerm .timber :=
  ⟨"목재교육", "제2조제7호", "“목재교육”이란 목재의 다양한 기능을 체계적으로 체험ㆍ학습함으로써 목재의 중요성을 이해하고 목재에 관한 지식을 습득하며 올바른 가치관을 가지게 하는 교육을 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«목재교육전문가» : LegalTerm .timber :=
  ⟨"목재교육전문가", "제2조제7호의2", "“목재교육전문가”란 목재교육전문가 양성기관에서 목재교육 전문과정 등을 이수한 후 제10조의5제1항부터 제3항까지에 따라 자격을 취득한 사람을 말한다."⟩

/-- 제2조제7호의3. 정의 선언. -/
def «정의».«목재교육전문가 양성기관» : LegalTerm .timber :=
  ⟨"목재교육전문가 양성기관", "제2조제7호의3", "“목재교육전문가 양성기관”이란 목재교육전문가를 양성하기 위하여 제10조의2제1항에 따라 지정된 기관, 시설 또는 단체를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«목재의 지속가능한 이용» : LegalTerm .timber :=
  ⟨"목재의 지속가능한 이용", "제2조제8호", "“목재의 지속가능한 이용”이란 목재문화를 진흥하고, 목재교육을 활성화하며, 목재제품을 체계적ㆍ안정적으로 공급함으로써 현재세대뿐만 아니라 미래세대의 사회적ㆍ경제적ㆍ문화적 및 정신적으로 다양한 목재수요를 충족하게 할 수 있도록 목재를 지속적으로 이용하는 것을 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«목재문화체험장» : LegalTerm .timber :=
  ⟨"목재문화체험장", "제2조제8호의2", "“목재문화체험장”이란 목재문화 체험과 목재교육을 위하여 조성된 시설과 공간을 말한다."⟩

/-- 제2조제8호의3. 정의 선언. -/
def «정의».«목재등급평가사» : LegalTerm .timber :=
  ⟨"목재등급평가사", "제2조제8호의3", "“목재등급평가사”란 이 법에 따른 자격을 갖춘 사람으로서 제20조제2항에 따른 목재제품의 규격ㆍ품질을 검사하거나 대통령령으로 정하는 바에 따라 목재제품을 평가하여 등급을 구분하는 사람을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«탄소저장량» : LegalTerm .timber :=
  ⟨"탄소저장량", "제2조제9호", "“탄소저장량”이란 목재제품에 저장된 탄소의 양을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«지역 간벌재» : LegalTerm .timber :=
  ⟨"지역 간벌재", "제2조제10호", "“지역 간벌재”란 해당 특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 “시ㆍ도”라 한다) 지역 또는 연접된 시ㆍ도 지역 내에서 생산된 목재를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«지역 간벌재 이용제품» : LegalTerm .timber :=
  ⟨"지역 간벌재 이용제품", "제2조제11호", "“지역 간벌재 이용제품”이란 목재제품에 사용된 목재의 양 중 해당 목재제품의 생산장이 소재하는 시ㆍ도 지역 또는 연접된 시ㆍ도 지역 내에서 생산된 간벌재를 사용한 비율이 대통령령으로 정하는 비율 이상인 목재제품을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«미이용 산림바이오매스» : LegalTerm .timber :=
  ⟨"미이용 산림바이오매스", "제2조제12호", "“미이용 산림바이오매스”란 국내에서 생산된 목재 중 산림 내에 남아 있거나 부가가치가 높지 아니하여 이용이 원활하지 아니한 산물로서 농림축산식품부령으로 정하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«산림바이오매스 에너지» : LegalTerm .timber :=
  ⟨"산림바이오매스 에너지", "제2조제13호", "“산림바이오매스 에너지”란 「탄소흡수원 유지 및 증진에 관한 법률」 제2조제7호에 따른 산림바이오매스 에너지를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«지속가능한 목재이용위원회» : Institution .timber :=
  ⟨"지속가능한 목재이용위원회", "제9조제1항", .required, "목재이용을 지속적으로 활성화하기 위하여 산림청장 소속으로 지속가능한 목재이용위원회(이하 “목재이용위원회”라 한다)를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«목재문화진흥회» : Institution .timber :=
  ⟨"목재문화진흥회", "제16조제1항", .required, "목재문화의 진흥, 목재교육의 활성화 및 목재의 지속가능한 이용을 촉진하기 위하여 산림청장 소속으로 목재문화진흥회(이하 “진흥회”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제3항. 목재생산업자에게 검사 일시·이유·내용 사전 통지와 목적 달성 불가 예외. -/
abbrev inspection (purposeDefeated notified : Prop) (daysBefore : Nat) : Prop :=
  ¬purposeDefeated → notified ∧ daysBefore ≥ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제5항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p5 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 지역계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제1항. 통계ㆍ실태조사 및 정보체계의 구축ㆍ운영 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 통계ㆍ실태조사 및 정보체계의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 지속가능한 목재이용위원회 중 ‘20명 이내’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조의2제2항. 목재교육전문가 양성기관의 지정 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의2제3항. 목재교육전문가 양성기관의 지정 및 취소 등 중 ‘1년 이내’. -/
abbrev bound10s2p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조의2제3항. 목재교육전문가 양성기관의 지정 및 취소 등 중 ‘3년 이내’. -/
abbrev bound10s2p3n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조의4제2항. 인증의 변경 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의5제4항. 목재교육전문가의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의5제4항. 목재교육전문가의 자격 등 중 ‘3년 이내’. -/
abbrev bound10s5p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조의6. 목재교육전문가의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제1항. 목재문화지수의 측정 및 공표 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 목재문화지수의 측정 및 공표 중 ‘매년’의 주기. -/
abbrev annual11p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조제3항. 목재제품 신기술의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 우선구매 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item4 item5 : Prop) : Prop :=
  item4 ∨ item5

/-- 제19조제4항. 우선구매 중 ‘3년 이내’. -/
abbrev bound19p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조의2제2항. 수입신고 중 ‘3일 이내’. -/
abbrev bound19s2p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제19조의3제2항. 수입검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의4제2항. 목재등급평가사의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항. 목재제품의 규격ㆍ품질 기준의 고시 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제8항. 목재제품의 규격ㆍ품질 기준의 고시 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제8항. 목재제품의 규격ㆍ품질 기준의 고시 및 검사 등 중 ‘6개월 이내’. -/
abbrev bound20p8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제4항. 규격ㆍ품질검사 판정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조제5항. 목재생산업의 등록 등 중 ‘15일 이내’. -/
abbrev bound24p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제25조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제26조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound26p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항제2호. 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound26p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제26조의2제1항. 과징금 처분 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조제5항. 기술인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제5항제3호. 기술인력의 양성 중 ‘1년 이내’. -/
abbrev bound31p5i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제5항제3호. 기술인력의 양성 중 ‘1년 이상’. -/
abbrev bound31p5i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조제5항. 목구조기술자 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제5항. 목구조기술자 중 ‘3년 이내’. -/
abbrev bound32p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 목재이용명예감시원 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조의3제5항. 미이용 산림바이오매스의 수집 허가 등 중 ‘7일 이내’. -/
abbrev bound36s3p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제36조의3제5항. 미이용 산림바이오매스의 수집 허가 등 중 ‘5일 이내’. -/
abbrev bound36s3p5n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제36조의3제7항. 미이용 산림바이오매스의 수집 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s3p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조의4제2항. 미이용 산림바이오매스의 증명 등 중 ‘7일 이내’. -/
abbrev bound36s4p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제36조의4제3항. 미이용 산림바이오매스의 증명 등 중 ‘6개월 이내’. -/
abbrev bound36s4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조의5제1항. 산림바이오매스에너지센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조의6제1항. 센터의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item5 item5s2 item5s3 item5s4 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제42조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 item3s2 item3s3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5

/-- 제45조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item2 item3 item4 item5 item6 item8 item9 item10 item11 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제45조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제45조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p2 (item1 item2 item3 item4 item5 item5s2 item6s2 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제45조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound45p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제47조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제3항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 200000

end KoreanLaw.Timber
