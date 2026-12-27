import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 축산법 -/

namespace KoreanLaw.Livestock

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가축» : LegalTerm .livestock :=
  ⟨"가축", "제2조제1호", "“가축”이란 사육하는 소ㆍ말ㆍ면양ㆍ염소[유산양(乳山羊: 젖을 생산하기 위해 사육하는 염소)을 포함한다. 이하 같다]ㆍ돼지ㆍ사슴ㆍ닭ㆍ오리ㆍ거위ㆍ칠면조ㆍ메추리ㆍ타조ㆍ꿩, 그 밖에 대통령령으로 정하는 동물(動物) 등을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«토종가축» : LegalTerm .livestock :=
  ⟨"토종가축", "제2조제1호의2", "“토종가축”이란 제1호의 가축 중 한우, 토종닭 등 예로부터 우리나라 고유의 유전특성과 순수혈통을 유지하며 사육되어 외래종과 분명히 구분되는 특징을 지니는 것으로 농림축산식품부령으로 정하는 바에 따라 인정된 품종의 가축을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«종축» : LegalTerm .livestock :=
  ⟨"종축", "제2조제2호", "“종축”이란 가축개량 및 번식에 활용되는 가축으로서 농림축산식품부령으로 정하는 기준에 해당하는 가축을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«축산물» : LegalTerm .livestock :=
  ⟨"축산물", "제2조제3호", "“축산물”이란 가축에서 생산된 고기ㆍ젖ㆍ알ㆍ꿀과 이들의 가공품ㆍ원피[가공 전의 가죽을 말하며, 원모피(原毛皮)를 포함한다]ㆍ원모, 뼈ㆍ뿔ㆍ내장 등 가축의 부산물, 로얄제리ㆍ화분ㆍ봉독ㆍ프로폴리스ㆍ밀랍 및 수벌의 번데기를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«축산업» : LegalTerm .livestock :=
  ⟨"축산업", "제2조제4호", "“축산업”이란 종축업ㆍ부화업ㆍ정액등처리업 및 가축사육업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«종축업» : LegalTerm .livestock :=
  ⟨"종축업", "제2조제5호", "“종축업”이란 종축을 사육하고, 그 종축에서 농림축산식품부령으로 정하는 번식용 가축 또는 씨알을 생산하여 판매(다른 사람에게 사육을 위탁하는 것을 포함한다)하는 업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«부화업» : LegalTerm .livestock :=
  ⟨"부화업", "제2조제6호", "“부화업”이란 닭, 오리 또는 메추리의 알을 인공부화 시설로 부화시켜 판매(다른 사람에게 사육을 위탁하는 것을 포함한다)하는 업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«정액등처리업» : LegalTerm .livestock :=
  ⟨"정액등처리업", "제2조제7호", "“정액등처리업”이란 종축에서 정액ㆍ난자 또는 수정란을 채취ㆍ처리하여 판매하는 업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«가축사육업» : LegalTerm .livestock :=
  ⟨"가축사육업", "제2조제8호", "“가축사육업”이란 판매할 목적으로 가축을 사육하거나 젖ㆍ알ㆍ꿀을 생산하는 업을 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«축사» : LegalTerm .livestock :=
  ⟨"축사", "제2조제8호의2", "“축사”란 가축을 사육하기 위한 우사ㆍ돈사ㆍ계사 등의 시설과 그 부속시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«가축거래상인» : LegalTerm .livestock :=
  ⟨"가축거래상인", "제2조제9호", "“가축거래상인”이란 소ㆍ돼지ㆍ닭ㆍ오리ㆍ염소, 그 밖에 대통령령으로 정하는 가축을 구매하거나 그 가축의 거래를 위탁받아 제3자에게 알선ㆍ판매 또는 양도하는 행위(이하 “가축거래”라 한다)를 업(業)으로 하는 자로서 제34조의2에 따라 등록한 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«국가축산클러스터» : LegalTerm .livestock :=
  ⟨"국가축산클러스터", "제2조제10호", "“국가축산클러스터”란 국가가 축산농가ㆍ축산업과 관련되어 있는 기업ㆍ연구소ㆍ대학 및 지원시설을 일정 지역에 집중시켜 상호연계를 통한 상승효과를 만들어 내기 위하여 형성한 집합체를 말한다."⟩

/-- 제2조제10호의2. 정의 선언. -/
def «정의».«축산환경» : LegalTerm .livestock :=
  ⟨"축산환경", "제2조제10호의2", "“축산환경”이란 축산업으로 인해 사람과 가축에 영향을 미치는 환경이나 상태를 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«축산발전심의위원회» : Institution .livestock :=
  ⟨"축산발전심의위원회", "제4조제1항", .required, "제3조에 따른 축산발전시책에 관한 사항을 심의하기 위하여 농림축산식품부장관 소속으로 축산발전심의위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제4조제3항. 설치 선언. -/
def «설치».«분과위원회» : Institution .livestock :=
  ⟨"분과위원회", "제4조제3항", .optional, "위원회의 업무를 효율적으로 추진하기 위하여 필요한 경우 분과위원회를 설치ㆍ운영할 수 있다."⟩

/-- 제5조의2. 설치 선언. -/
def «설치».«가축개량센터» : Institution .livestock :=
  ⟨"가축개량센터", "제5조의2", .optional, "시ㆍ도지사는 가축개량업무를 수행하는 가축개량센터를 설치ㆍ운영할 수 있다."⟩

/-- 제32조의3제1항. 설치 선언. -/
def «설치».«국가축산클러스터지원센터» : Institution .livestock :=
  ⟨"국가축산클러스터지원센터", "제32조의3제1항", .required, "농림축산식품부장관은 국가축산클러스터의 육성ㆍ관리와 참여 업체 및 기관들의 활동 지원을 위하여 국가축산클러스터지원센터(이하 이 조에서 “지원센터”라 한다)를 설립한다."⟩

/-- 제32조의4제1항. 설치 선언. -/
def «설치».«축산물수급조절협의회» : Institution .livestock :=
  ⟨"축산물수급조절협의회", "제32조의4제1항", .required, "가축 및 축산물(「낙농진흥법」 제2조제2호 및 제3호에 따른 원유 및 유제품과 「탄소중립에 따른 한우산업 전환 및 지원에 관한 법률」 제2조제1호에 따른 한우는 제외한다. 이하 이 조에서 같다)의 수급조절 및 가격안정과 관련된 중요 사항에 대한 자문(諮問)에 응하기 위하여 농림축산식품부장관 소속으로 축산물수급조절협의회(이하 “수급조절협의회”라 한다)를 둔다."⟩

/-- 제36조제1항. 설치 선언. -/
def «설치».«축산물품질평가원» : Institution .livestock :=
  ⟨"축산물품질평가원", "제36조제1항", .required, "축산물 등급판정ㆍ품질평가 및 유통 업무를 효율적으로 수행하기 위하여 축산물품질평가원(이하 “품질평가원”이라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조의2제2항. 축산업의 허가 등에 관한 정보의 통합 활용. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제32조의3제2항. 지원센터의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제55조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제53조 또는 제54조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제2항. 가축의 인공수정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 수정사의 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 수정사의 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 수정사의 면허취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조제1항. 수정사의 면허취소 등 중 ‘6개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제4항. 수정소의 개설신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제4항. 수정소의 개설신고 등 중 ‘30일 이내’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조. 정액 등의 사용제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제4항. 우수 정액등처리업체 등의 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 축산업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제6항. 축산업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제6항. 축산업의 허가 등 중 ‘30일 이내’. -/
abbrev bound22p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제6항제2호. 축산업의 허가 등 중 ‘3년 이상’. -/
abbrev bound22p6i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제22조제8항. 축산업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의2제2항. 축산업의 허가 등에 관한 정보의 통합 활용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제1항. 축산업 허가 등의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제2항. 영업의 승계 중 ‘30일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제1항. 축산업의 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제25조제1항. 축산업의 허가취소 등 중 ‘1년 이내’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제1항제2호. 축산업의 허가취소 등 중 ‘1년 이내’. -/
abbrev bound25p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제1항제2호. 축산업의 허가취소 등 중 ‘1년 이상’. -/
abbrev bound25p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제2항. 축산업의 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제2항. 축산업의 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound25p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제2항제2호. 축산업의 허가취소 등 중 ‘2년 이내’. -/
abbrev bound25p2i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제2항제2호. 축산업의 허가취소 등 중 ‘1년 이상’. -/
abbrev bound25p2i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제2항제4호. 축산업의 허가취소 등 중 ‘1년 이내’. -/
abbrev bound25p2i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제3항. 축산업의 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound25p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조의2제1항. 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount25s2p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제28조제1항. 축산업 허가를 받은 자 등에 대한 정기점검 등 중 ‘1회 이상’. -/
abbrev bound28p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제28조제3항. 축산업 허가를 받은 자 등에 대한 정기점검 등 중 ‘30일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제32조의2제2항. 국가축산클러스터의 지원ㆍ육성 중 각 호의 결합(모두). -/
abbrev allItems32s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제32조의4제3항. 축산물수급조절협의회의 설치 및 기능 등 중 ‘15명 이내’. -/
abbrev bound32s4p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제33조의2제1항. 축산업 허가자 등의 교육 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의2제3항. 축산업 허가자 등의 교육 의무 중 ‘1회 이상’. -/
abbrev bound33s2p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제33조의2제3항. 축산업 허가자 등의 교육 의무 중 ‘1회 이상’. -/
abbrev bound33s2p3n2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제33조의3제2항. 교육기관등의 지정 및 취소 중 ‘매년’의 주기. -/
abbrev annual33s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제33조의3제3항. 교육기관등의 지정 및 취소 중 ‘매년’의 주기. -/
abbrev annual33s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제33조의3제5항. 교육기관등의 지정 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조의3제5항제4호. 교육기관등의 지정 및 취소 중 ‘2년 이상’. -/
abbrev bound33s3p5i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제34조제1항. 가축시장의 개설 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의2제2항. 가축거래상인의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조의2제2항. 가축거래상인의 등록 중 ‘30일 이내’. -/
abbrev bound34s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조의3. 가축거래상인 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조의4. 가축거래상인의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제34조의4. 가축거래상인의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound34s4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조의4제6호. 가축거래상인의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound34s4i6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조의4제7호. 가축거래상인의 등록취소 등 중 ‘2년 이내’. -/
abbrev bound34s4i7 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조의4제7호. 가축거래상인의 등록취소 등 중 ‘2년 이상’. -/
abbrev bound34s4i7n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제37조제2항. 축산물품질평가사 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제2항제2호. 축산물품질평가사 중 ‘3년 이상’. -/
abbrev bound37p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제41조제1항. 영업정지 처분 등의 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조의3제2항. 무항생제축산물의 인증 신청 및 심사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조의3제2항제1호. 무항생제축산물의 인증 신청 및 심사 등 중 ‘3회 이상’. -/
abbrev bound42s3p2i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제42조의7제1항. 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조의7제1항. 인증의 취소 등 중 ‘1년 이내’. -/
abbrev bound42s7p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조의9제1항. 인증 등에 관한 부정행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제42조의10제1항. 인증품 및 인증사업자의 사후관리 중 ‘매년’의 주기. -/
abbrev annual42s10p1 (years : Nat) : Prop :=
  years = 1

/-- 제42조의10제8항제1호. 인증품 및 인증사업자의 사후관리 중 ‘1년 이내’. -/
abbrev bound42s10p8i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조의10제8항제2호. 인증품 및 인증사업자의 사후관리 중 ‘1년 이내’. -/
abbrev bound42s10p8i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조의10제9항. 인증품 및 인증사업자의 사후관리 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation42s10p9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조의11제1항. 인증사업자 등의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조의11제3항. 인증사업자 등의 승계 중 ‘1개월 이내’. -/
abbrev bound42s11p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제42조의13제1항. 축산환경 개선계획 수립 중 ‘5년마다’. -/
abbrev cycle42s13p1 (years : Nat) : Prop :=
  years = 5

/-- 제42조의13제2항. 축산환경 개선계획 수립 중 ‘5년마다’. -/
abbrev cycle42s13p2 (years : Nat) : Prop :=
  years = 5

/-- 제42조의13제3항. 축산환경 개선계획 수립 중 ‘1년마다’. -/
abbrev cycle42s13p3 (years : Nat) : Prop :=
  years = 1

/-- 제49조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21

/-- 제53조. 벌칙 중 ‘3년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 3

/-- 제53조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item1s2 item1s3 item2 item2s2 item3 item4s2 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제54조. 벌칙 중 ‘1년 이하’. -/
abbrev bound54 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제55조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare55 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제56조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제56조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제56조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제56조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount56p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Livestock
