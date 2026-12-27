import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수도법 -/

namespace KoreanLaw.WaterSupply

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«원수» : LegalTerm .waterSupply :=
  ⟨"원수", "제3조제1호", "\"원수(原水)\"란 음용(飮用)ㆍ공업용 등으로 제공되는 자연 상태의 물을 말한다. 다만, 「농어촌정비법」 제2조제3호에 따른 농어촌용수는 제외하되 가뭄 등의 비상 시 대통령령으로 정하는 바에 따라 기후에너지환경부장관이 농림축산식품부장관 또는 해양수산부장관과 협의하여 원수로 사용하기로 한 경우에는 원수로 본다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«상수원» : LegalTerm .waterSupply :=
  ⟨"상수원", "제3조제2호", "\"상수원\"이란 음용ㆍ공업용 등으로 제공하기 위하여 취수시설(取水施設)을 설치한 지역의 하천ㆍ호소(湖沼)ㆍ지하수ㆍ해수(海水) 등을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«광역상수원» : LegalTerm .waterSupply :=
  ⟨"광역상수원", "제3조제3호", "\"광역상수원\"이란 둘 이상의 지방자치단체에 공급되는 상수원을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«정수» : LegalTerm .waterSupply :=
  ⟨"정수", "제3조제4호", "\"정수(淨水)\"란 원수를 음용ㆍ공업용 등의 용도에 맞게 처리한 물을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«수도» : LegalTerm .waterSupply :=
  ⟨"수도", "제3조제5호", "\"수도\"란 관로(管路), 그 밖의 공작물을 사용하여 원수나 정수를 공급하는 시설의 전부를 말하며, 일반수도ㆍ공업용수도 및 전용수도로 구분한다. 다만, 일시적인 목적으로 설치된 시설과 「농어촌정비법」 제2조제6호에 따른 농업생산기반시설은 제외한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«일반수도» : LegalTerm .waterSupply :=
  ⟨"일반수도", "제3조제6호", "\"일반수도\"란 광역상수도ㆍ지방상수도 및 마을상수도를 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«광역상수도» : LegalTerm .waterSupply :=
  ⟨"광역상수도", "제3조제7호", "\"광역상수도\"란 국가ㆍ지방자치단체ㆍ한국수자원공사 또는 기후에너지환경부장관이 인정하는 자가 둘 이상의 지방자치단체에 원수나 정수를 공급(제43조제4항에 따라 일반 수요자에게 공급하는 경우를 포함한다)하는 일반수도를 말한다. 이 경우 국가나 지방자치단체가 설치할 수 있는 광역상수도의 범위는 대통령령으로 정한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«지방상수도» : LegalTerm .waterSupply :=
  ⟨"지방상수도", "제3조제8호", "\"지방상수도\"란 지방자치단체 또는 상수도조합이 관할 지역주민, 인근 지방자치단체 또는 그 주민에게 원수나 정수를 공급하는 일반수도로서 광역상수도 및 마을상수도 외의 수도를 말한다."⟩

/-- 제3조제9호. 정의 선언. -/
def «정의».«마을상수도» : LegalTerm .waterSupply :=
  ⟨"마을상수도", "제3조제9호", "\"마을상수도\"란 지방자치단체 또는 상수도조합이 대통령령으로 정하는 수도시설에 따라 100명 이상 2천500명 이내의 급수인구에게 정수를 공급하는 일반수도로서 1일 공급량이 20세제곱미터 이상 500세제곱미터 미만인 수도 또는 이와 비슷한 규모의 수도로서 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수(광역시의 군수는 제외한다)가 지정하는 수도를 말한다."⟩

/-- 제3조제10호. 정의 선언. -/
def «정의».«공업용수도» : LegalTerm .waterSupply :=
  ⟨"공업용수도", "제3조제10호", "\"공업용수도\"란 공업용수도사업자가 원수 또는 정수를 공업용에 맞게 처리하여 공급하는 수도를 말한다."⟩

/-- 제3조제11호. 정의 선언. -/
def «정의».«전용수도» : LegalTerm .waterSupply :=
  ⟨"전용수도", "제3조제11호", "\"전용수도\"란 전용상수도와 전용공업용수도를 말한다."⟩

/-- 제3조제12호. 정의 선언. -/
def «정의».«전용상수도» : LegalTerm .waterSupply :=
  ⟨"전용상수도", "제3조제12호", "\"전용상수도\"란 100명 이상을 수용하는 기숙사, 임직원용 주택, 요양소 및 그 밖의 시설에서 사용되는 자가용의 수도와 수도사업에 제공되는 수도 외의 수도로서 100명 이상 5천명 이내의 급수인구(학교ㆍ교회 등의 유동인구를 포함한다)에 대하여 원수나 정수를 공급하는 수도를 말한다. 다만, 다른 수도에서 공급되는 물만을 상수원으로 하는 것 중 일일 급수량과 시설의 규모가 대통령령으로 정하는 기준에 못 미치는 것은 제외한다."⟩

/-- 제3조제13호. 정의 선언. -/
def «정의».«전용공업용수도» : LegalTerm .waterSupply :=
  ⟨"전용공업용수도", "제3조제13호", "\"전용공업용수도\"란 수도사업에 제공되는 수도 외의 수도로서 원수 또는 정수를 공업용에 맞게 처리하여 사용하는 수도를 말한다. 다만, 다른 수도에서 공급되는 물만을 상수원으로 하는 것 중 일일 급수량과 시설의 규모가 대통령령으로 정하는 기준에 못 미치는 것은 제외한다."⟩

/-- 제3조제14호. 정의 선언. -/
def «정의».«소규모급수시설» : LegalTerm .waterSupply :=
  ⟨"소규모급수시설", "제3조제14호", "\"소규모급수시설\"이란 주민이 공동으로 설치ㆍ관리하는 급수인구 100명 미만 또는 1일 공급량 20세제곱미터 미만인 급수시설 중 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수(광역시의 군수는 제외한다)가 지정하는 급수시설을 말한다."⟩

/-- 제3조제17호. 정의 선언. -/
def «정의».«수도시설» : LegalTerm .waterSupply :=
  ⟨"수도시설", "제3조제17호", "\"수도시설\"이란 원수나 정수를 공급하기 위한 취수(取水)ㆍ저수(貯水)ㆍ도수(導水)ㆍ정수(淨水)ㆍ송수(送水)ㆍ배수시설(配水施設), 급수설비, 그 밖에 수도에 관련된 시설을 말한다."⟩

/-- 제3조제18호. 정의 선언. -/
def «정의».«수도사업» : LegalTerm .waterSupply :=
  ⟨"수도사업", "제3조제18호", "\"수도사업\"이란 일반 수요자 또는 다른 수도사업자에게 수도를 이용하여 원수나 정수를 공급하는 사업을 말하며, 일반수도사업과 공업용수도사업으로 구분한다."⟩

/-- 제3조제19호. 정의 선언. -/
def «정의».«일반수도사업» : LegalTerm .waterSupply :=
  ⟨"일반수도사업", "제3조제19호", "\"일반수도사업\"이란 일반 수요자 또는 다른 수도사업자에게 일반수도를 사용하여 원수나 정수를 공급하는 사업을 말한다."⟩

/-- 제3조제20호. 정의 선언. -/
def «정의».«공업용수도사업» : LegalTerm .waterSupply :=
  ⟨"공업용수도사업", "제3조제20호", "\"공업용수도사업\"이란 일반 수요자 또는 다른 수도사업자에게 공업용수도를 사용하여 원수나 정수를 공급하는 사업을 말한다."⟩

/-- 제3조제21호. 정의 선언. -/
def «정의».«수도사업 통합» : LegalTerm .waterSupply :=
  ⟨"수도사업 통합", "제3조제21호", "\"수도사업 통합\"이란 수도사업의 경영합리화를 통하여 지속가능한 수도공급체계를 구축하고 지역 간 수도서비스 격차를 해소하기 위하여 둘 이상의 지방자치단체가 수도사업의 운영ㆍ관리를 일원화하는 것을 말한다."⟩

/-- 제3조제22호. 정의 선언. -/
def «정의».«수도사업자» : LegalTerm .waterSupply :=
  ⟨"수도사업자", "제3조제22호", "\"수도사업자\"란 일반수도사업자와 공업용수도사업자를 말한다."⟩

/-- 제3조제23호. 정의 선언. -/
def «정의».«일반수도사업자» : LegalTerm .waterSupply :=
  ⟨"일반수도사업자", "제3조제23호", "\"일반수도사업자\"란 제17조제1항에 따른 일반수도사업의 인가를 받아 경영하는 자를 말한다."⟩

/-- 제3조제24호. 정의 선언. -/
def «정의».«공업용수도사업자» : LegalTerm .waterSupply :=
  ⟨"공업용수도사업자", "제3조제24호", "\"공업용수도사업자\"란 제49조제1항에 따른 공업용수도사업의 인가를 받아 경영하는 자를 말한다."⟩

/-- 제3조제25호. 정의 선언. -/
def «정의».«상수도조합» : LegalTerm .waterSupply :=
  ⟨"상수도조합", "제3조제25호", "\"상수도조합\"이란 「지방자치법」 제176조에 따른 지방자치단체조합으로 둘 이상의 지방자치단체가 수도사업을 공동으로 운영ㆍ관리하기 위하여 설립한 법인을 말한다."⟩

/-- 제3조제26호. 정의 선언. -/
def «정의».«급수설비» : LegalTerm .waterSupply :=
  ⟨"급수설비", "제3조제26호", "\"급수설비\"란 수도사업자가 일반 수요자에게 원수나 정수를 공급하기 위하여 설치한 배수관으로부터 분기(分岐)하여 설치된 급수관(옥내급수관을 포함한다)ㆍ계량기ㆍ저수조(貯水槽)ㆍ수도꼭지, 그 밖에 급수를 위하여 필요한 기구(器具)를 말한다."⟩

/-- 제3조제27호. 정의 선언. -/
def «정의».«수도공사» : LegalTerm .waterSupply :=
  ⟨"수도공사", "제3조제27호", "\"수도공사\"란 수도시설을 신설ㆍ증설 또는 개조하는 공사를 말한다."⟩

/-- 제3조제28호. 정의 선언. -/
def «정의».«수도시설관리권» : LegalTerm .waterSupply :=
  ⟨"수도시설관리권", "제3조제28호", "\"수도시설관리권\"이란 수도시설을 유지ㆍ관리하고 그로부터 생산된 원수 또는 정수를 공급받는 자에게서 요금을 징수하는 권리를 말한다."⟩

/-- 제3조제29호. 정의 선언. -/
def «정의».«갱생» : LegalTerm .waterSupply :=
  ⟨"갱생", "제3조제29호", "\"갱생(更生)\"이란 관(管) 내부의 녹과 이물질을 제거한 후 코팅 등의 방법으로 통수(通水)기능을 회복하는 것을 말한다."⟩

/-- 제3조제30호. 정의 선언. -/
def «정의».«정수시설운영관리사» : LegalTerm .waterSupply :=
  ⟨"정수시설운영관리사", "제3조제30호", "\"정수시설운영관리사\"란 정수시설의 운영과 관리 업무를 수행하는 사람으로서 제24조에 따른 자격을 취득한 사람을 말한다."⟩

/-- 제3조제31호. 정의 선언. -/
def «정의».«상수도관망시설운영관리사» : LegalTerm .waterSupply :=
  ⟨"상수도관망시설운영관리사", "제3조제31호", "\"상수도관망시설운영관리사\"란 상수도관망 및 그 부속시설(이하 \"상수도관망시설\"이라 한다)의 운영과 관리 업무를 수행하는 사람으로서 제25조의2에 따른 자격을 취득한 사람을 말한다."⟩

/-- 제3조제32호. 정의 선언. -/
def «정의».«물 사용기기» : LegalTerm .waterSupply :=
  ⟨"물 사용기기", "제3조제32호", "\"물 사용기기\"란 급수설비를 통하여 공급받는 물을 이용하는 기기로서 전기세탁기와 식기세척기를 말한다."⟩

/-- 제3조제33호. 정의 선언. -/
def «정의».«절수설비» : LegalTerm .waterSupply :=
  ⟨"절수설비", "제3조제33호", "\"절수설비\"(節水設備)란 물을 적게 사용하도록 기후에너지환경부령으로 정하는 구조ㆍ규격 등의 기준에 맞게 제작된 수도꼭지 및 변기 등 기후에너지환경부령으로 정하는 설비를 말한다."⟩

/-- 제3조제34호. 정의 선언. -/
def «정의».«절수기기» : LegalTerm .waterSupply :=
  ⟨"절수기기", "제3조제34호", "\"절수기기\"란 물을 적게 사용하기 위하여 수도꼭지 및 변기 등 기후에너지환경부령으로 정하는 설비에 기후에너지환경부령으로 정하는 기준에 맞게 추가로 장착하는 기기를 말한다."⟩

/-- 제3조제35호. 정의 선언. -/
def «정의».«해수담수화시설» : LegalTerm .waterSupply :=
  ⟨"해수담수화시설", "제3조제35호", "\"해수담수화시설\"이란 정수를 공급하기 위하여 해수 또는 해수가 침투하여 염분을 포함한 지하수를 취수하여 담수화하는 수도시설을 말한다."⟩

/-- 제23조제5항. 설치 선언. -/
def «설치».«수도관리위탁심의위원회» : Institution .waterSupply :=
  ⟨"수도관리위탁심의위원회", "제23조제5항", .required, "일반수도사업자는 수도관리업무의 위탁에 관한 사항을 심의하기 위하여 수도관리위탁심의위원회를 설치ㆍ운영하여야 한다."⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«수돗물평가위원회» : Institution .waterSupply :=
  ⟨"수돗물평가위원회", "제30조제1항", .required, "다음 각 호의 업무를 수행하기 위하여 수도사업자인 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도ㆍ시ㆍ군(광역시의 군은 제외한다)ㆍ상수도조합에 수돗물평가위원회(이하 이 조에서 \"위원회\"라 한다)를 둔다.\n1. 수돗물의 정기적 검사 실시 및 공표\n2. 수도사업자에 대한 수질 관리 및 수도시설의 운영에 관한 자문\n3. 제1호에 따른 검사 대상과 검사 지점의 선정"⟩

/-- 제56조제1항. 설치 선언. -/
def «설치».«한국상하수도협회» : Institution .waterSupply :=
  ⟨"한국상하수도협회", "제56조제1항", .optional, "수도사업자, 「하수도법」 제18조에 따른 공공하수도관리청, 수도(하수도를 포함한다. 이하 이 장에서 같다)와 관련된 사업을 경영하는 자, 수도와 관련된 학술ㆍ연구 분야에 종사하는 자, 그 밖에 대통령령으로 정하는 자는 수도에 관한 조사 연구, 기술 개발, 그 밖에 수도의 건전한 발전을 꾀하기 위하여 한국상하수도협회(이하 \"협회\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조의8제2항. 권고ㆍ명령 해제 신청의 결정기간과 부득이한 경우의 연장. -/
abbrev releaseDecision (elapsed extension : Nat) (unavoidable : Prop) : Prop :=
  extension ≤ 30 ∧ (0 < extension → unavoidable) ∧ elapsed ≤ 30 + extension

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제9호. ‘마을상수도’의 정의 중 ‘100명 이상’. -/
abbrev bound3i9 (people : Nat) : Prop :=
  people ≥ 100

/-- 제3조제12호. ‘전용상수도’의 정의 중 ‘100명 이상’. -/
abbrev bound3i12 (people : Nat) : Prop :=
  people ≥ 100

/-- 제3조제12호. ‘전용상수도’의 정의 중 ‘100명 이상’. -/
abbrev bound3i12n2 (people : Nat) : Prop :=
  people ≥ 100

/-- 제3조제14호. ‘소규모급수시설’의 정의 중 ‘100명 미만’. -/
abbrev bound3i14 (people : Nat) : Prop :=
  people < 100

/-- 제4조제1항. 국가수도기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 10

/-- 제4조제2항. 국가수도기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item12 item13 item14 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18 ∧ item19 ∧ item20

/-- 제5조제1항. 수도정비계획의 수립 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제5조제7항. 수도정비계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p7 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제5조의2제1항. 수도사업 통합계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제3항. 수도사업 통합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제1항. 물 수요 관리 목표제의 실시 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제4항. 상수원보호구역 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의3제2항. 상수원 정보관리체계 구축 및 운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의2제1항. 상수원보호구역에 대한 수질관리계획 중 ‘5년마다’. -/
abbrev cycle8s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조의2제3항. 상수원보호구역에 대한 수질관리계획 중 ‘매년’의 주기. -/
abbrev annual8s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제14조제2항. 수도용 자재와 제품의 인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의2제1항. 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조의2제1항. 인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound14s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조의3제2항. 검사기관의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems14s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제14조의4제1항. 검사기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의4제1항. 검사기관의 지정 취소 중 ‘6개월 이내’. -/
abbrev bound14s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조의4제1항제4호. 검사기관의 지정 취소 중 ‘1개월 이상’. -/
abbrev bound14s4p1i4 (months : Nat) : Prop :=
  months ≥ 1

/-- 제14조의4제2항. 검사기관의 지정 취소 중 ‘1년 이내’. -/
abbrev bound14s4p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조의5제1항. 제품등의 수거등의 권고 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의6제1항. 제품등의 수거등의 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의8제1항. 권고 등의 해제 신청 등 중 ‘30일 이내’. -/
abbrev bound14s8p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조의8제2항. 권고 등의 해제 신청 등 중 ‘30일 이내’. -/
abbrev bound14s8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조의2제1항. 물절약전문업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의3. 물절약전문업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의3제4호. 물절약전문업의 등록취소 등 중 ‘3년 이내’. -/
abbrev bound15s3i4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조의3제4호. 물절약전문업의 등록취소 등 중 ‘3년 이상’. -/
abbrev bound15s3i4n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제21조의4제1항. 상수도관망관리대행업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의5제1항. 상수도관망관리대행업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조의5제1항. 상수도관망관리대행업의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound21s5p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조의5제1항제2호. 상수도관망관리대행업의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound21s5p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조의5제1항제2호. 상수도관망관리대행업의 등록취소 등 중 ‘1년 이상’. -/
abbrev bound21s5p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제23조제6항. 수도시설 운영ㆍ관리 업무의 위탁 중 ‘15인 이내’. -/
abbrev bound23p6 (people : Nat) : Prop :=
  people ≤ 15

/-- 제24조제4항. 정수시설운영관리사 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항. 정수시설운영관리사의 자격 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 정수시설운영관리사의 자격 취소 등 중 ‘3년 이내’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조의2제2항. 상수도관망시설운영관리사 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조의3제1항. 상수도관망시설운영관리사의 자격 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조의3제1항. 상수도관망시설운영관리사의 자격 취소 등 중 ‘3년 이내’. -/
abbrev bound25s3p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제1항. 수질기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제4항. 수질기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 정수처리기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의2제1항. 수돗물 먹는 실태조사 중 ‘3년마다’. -/
abbrev cycle29s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제29조의2제2항. 수돗물 먹는 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조제2항. 수돗물평가위원회 중 ‘매년’의 주기. -/
abbrev annual30p2 (years : Nat) : Prop :=
  years = 1

/-- 제31조제1항. 수돗물품질보고서 중 ‘1회 이상’. -/
abbrev bound31p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제31조제1항. 수돗물품질보고서 중 ‘매년’의 주기. -/
abbrev annual31p1 (years : Nat) : Prop :=
  years = 1

/-- 제33조제4항. 위생상의 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제33조의3제1항. 정수장 위생안전 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제4항. 저수조청소업의 신고 중 ‘1년 이내’. -/
abbrev bound34p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제1항. 저수조청소업의 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 저수조청소업의 영업정지 등 중 ‘3개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조제1항. 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제3항. 공급규정 중 ‘3개월 이내’. -/
abbrev bound38p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제38조제4항. 공급규정 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제3항. 급수 의무 중 ‘2개월 이상’. -/
abbrev bound39p3 (months : Nat) : Prop :=
  months ≥ 2

/-- 제44조제1항. 수도시설등의 매수 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제3항. 마을상수도 중 ‘매년’의 주기. -/
abbrev annual47p3 (years : Nat) : Prop :=
  years = 1

/-- 제55조제5항. 소규모급수시설 중 ‘매년’의 주기. -/
abbrev annual55p5 (years : Nat) : Prop :=
  years = 1

/-- 제63조제1항. 법령 위반자 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제2항. 법령 위반자 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 item23 item24 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22 ∨ item23 ∨ item24

/-- 제64조제5항. 개선 명령 등 중 ‘1개월 이내’. -/
abbrev bound64p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제74조제1항. 수도시설에 대한 기술진단 등 중 ‘5년마다’. -/
abbrev cycle74p1 (years : Nat) : Prop :=
  years = 5

/-- 제74조의2제2항. 기술진단 결과의 평가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation74s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제77조의2. 국유재산의 무상사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제79조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item1s2 item2 item2s2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제81조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem81 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조. 벌칙 중 ‘5년 이하’. -/
abbrev bound81 (years : Nat) : Prop :=
  years ≤ 5

/-- 제81조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount81 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제82조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem82 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조. 벌칙 중 ‘3년 이하’. -/
abbrev bound82 (years : Nat) : Prop :=
  years ≤ 3

/-- 제82조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount82 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제83조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem83 (item1 item1s2 item1s3 item1s4 item1s5 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제83조. 벌칙 중 ‘2년 이하’. -/
abbrev bound83 (years : Nat) : Prop :=
  years ≤ 2

/-- 제83조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount83 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제84조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item1s2 item2 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item4

/-- 제84조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount84 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제85조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem85 (item1 item1s2 item3 item4 item5 item7 item8 item9 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item3 ∨ item4 ∨ item5 ∨ item7 ∨ item8 ∨ item9 ∨ item11 ∨ item12 ∨ item13

/-- 제85조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount85 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제86조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare86 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제87조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount87p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제87조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제87조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount87p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제87조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p3 (item2 item3s2 item3s3 item3s4 item4 item4s2 item4s3 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item2 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제87조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount87p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제87조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p4 (item1 item2 item4 item5 item5s2 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제87조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount87p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.WaterSupply
