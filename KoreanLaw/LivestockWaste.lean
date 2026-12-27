import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가축분뇨의 관리 및 이용에 관한 법률 -/

namespace KoreanLaw.LivestockWaste

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가축» : LegalTerm .livestockWaste :=
  ⟨"가축", "제2조제1호", "“가축”이란 소ㆍ돼지ㆍ말ㆍ닭, 그 밖에 대통령령으로 정하는 사육동물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가축분뇨» : LegalTerm .livestockWaste :=
  ⟨"가축분뇨", "제2조제2호", "“가축분뇨”란 가축이 배설하는 분(糞)ㆍ요(尿) 및 가축사육 과정에서 사용된 물 등이 분ㆍ요에 섞인 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«배출시설» : LegalTerm .livestockWaste :=
  ⟨"배출시설", "제2조제3호", "“배출시설”이란 가축의 사육으로 인하여 가축분뇨가 발생하는 시설 및 장소 등으로서 축사ㆍ운동장, 그 밖에 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«자원화시설» : LegalTerm .livestockWaste :=
  ⟨"자원화시설", "제2조제4호", "“자원화시설”이란 가축분뇨를 퇴비ㆍ액비 또는 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호바목에 따른 바이오에너지로 만드는(이하 “자원화”라 한다) 시설을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«가축분뇨 고체연료» : LegalTerm .livestockWaste :=
  ⟨"가축분뇨 고체연료", "제2조제4호의2", "“가축분뇨 고체연료”란 가축분뇨를 분리ㆍ건조ㆍ성형 등을 거쳐 고체상의 연료로 제조한 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«퇴비» : LegalTerm .livestockWaste :=
  ⟨"퇴비", "제2조제5호", "“퇴비”(堆肥)란 가축분뇨를 발효시켜 만든 비료성분이 있는 물질 중 액비를 제외한 물질로서 농림축산식품부령으로 정하는 기준에 적합한 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«액비» : LegalTerm .livestockWaste :=
  ⟨"액비", "제2조제6호", "“액비”(液肥)란 가축분뇨를 액체 상태로 발효시켜 만든 비료성분이 있는 물질로서 농림축산식품부령으로 정하는 기준에 적합한 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«정화시설» : LegalTerm .livestockWaste :=
  ⟨"정화시설", "제2조제7호", "“정화시설”(淨化施設)이란 가축분뇨를 침전ㆍ분해 등 기후에너지환경부령으로 정하는 방법에 따라 정화(이하 “정화”라 한다)하는 시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«처리시설» : LegalTerm .livestockWaste :=
  ⟨"처리시설", "제2조제8호", "“처리시설”이란 가축분뇨를 자원화 또는 정화(이하 “처리”라 한다)하는 자원화시설 또는 정화시설을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공공처리시설» : LegalTerm .livestockWaste :=
  ⟨"공공처리시설", "제2조제9호", "“공공처리시설”이란 다음 각 목의 시설을 말한다.\n가. 지방자치단체의 장이 설치하는 처리시설\n나. 「농업협동조합법」 제2조에 따른 조합 및 중앙회(농협경제지주회사를 포함한다. 이하 “농협조합”이라 한다)가 제24조제3항에 따라 특별시장ㆍ광역시장ㆍ도지사(이하 “시ㆍ도지사”라 한다), 특별자치시장 또는 특별자치도지사의 승인을 받아 설치하는 자원화시설"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«생산자단체» : LegalTerm .livestockWaste :=
  ⟨"생산자단체", "제2조제10호", "“생산자단체”란 다음 각 목의 어느 하나에 해당하는 단체를 말한다.\n가. 농협조합\n나. 축산업자를 조합원으로 하는 「협동조합 기본법」 제2조에 따른 협동조합ㆍ협동조합연합회ㆍ사회적협동조합 및 사회적협동조합연합회\n다. 축산업자를 조합원으로 하는 「중소기업협동조합법」 제3조에 따른 중소기업협동조합 중 협동조합ㆍ사업협동조합ㆍ협동조합연합회\n라. 축산업자를 구성원으로 하는 비영리법인"⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«유통협의체» : Institution .livestockWaste :=
  ⟨"유통협의체", "제22조제1항", .optional, "시장ㆍ군수ㆍ구청장은 관할구역에서 생산되는 퇴비ㆍ액비의 이용 및 유통을 촉진하기 위하여 축산업자ㆍ경작농가ㆍ생산자단체 등으로 구성되는 유통협의체(이하 “퇴비ㆍ액비유통협의체”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제38조의2제1항. 설치 선언. -/
def «설치».«축산환경관리원» : Institution .livestockWaste :=
  ⟨"축산환경관리원", "제38조의2제1항", .qualified, "농림축산식품부장관은 축산업자의 친환경적인 가축사육환경 조성 및 가축분뇨의 자원화를 통한 이용촉진을 효율적으로 수행하기 위하여 축산환경관리원(이하 “관리원”이라 한다)을 둔다. 다만, 제4항에 따른 관리원의 사업에 대하여는 기후에너지환경부장관과 협의하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조제3항. 시장·군수·구청장의 제2항 변경신고 수리 여부 통지. -/
abbrev changeNotice (received informed : Prop) (daysFromReceipt : Nat) : Prop :=
  received → informed ∧ daysFromReceipt ≤ 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 가축분뇨관리기본계획 등 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제5조제3항. 가축분뇨관리기본계획 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 가축사육의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제4항. 가축사육의 제한 등 중 ‘1년 이상’. -/
abbrev bound8p4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제4항. 환경친화축산농장의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항. 처리시설의 설치의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 배출시설설치자 등의 지위승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 배출시설 등의 준공검사 등 중 ‘15일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제15조의2제1항. 가축분뇨 고체연료의 사용신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2제1항제2호. 가축분뇨 고체연료의 사용신고 등 중 ‘1년 이상’. -/
abbrev bound15s2p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제1항. 처리시설의 설계ㆍ시공 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 배출시설 및 처리시설의 관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제18조제1항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제18조제1항. 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항제2호. 허가취소 등 중 ‘3년 이상’. -/
abbrev bound18p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제18조의2제1항. 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount18s2p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제19조제1항. 퇴비ㆍ액비의 이용촉진계획 수립 등 중 ‘2년마다’. -/
abbrev cycle19p1 (years : Nat) : Prop :=
  years = 2

/-- 제24조제6항. 공공처리시설의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제7항. 공공처리시설의 운영 등 중 ‘5년마다’. -/
abbrev cycle25p7 (years : Nat) : Prop :=
  years = 5

/-- 제25조제9항. 공공처리시설의 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p9 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제25조제10항. 공공처리시설의 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제6항. 가축분뇨의 재활용신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제6항. 가축분뇨의 재활용신고 등 중 ‘6개월 이내’. -/
abbrev bound27p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제3항. 가축분뇨관련영업 중 ‘1개월 이내’. -/
abbrev bound28p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제28조제4항. 가축분뇨관련영업 중 ‘6개월 이내’. -/
abbrev bound28p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제8항. 가축분뇨관련영업 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제2항. 허가ㆍ신고에 따른 지위의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제3항. 허가ㆍ신고에 따른 지위의 승계 중 ‘6개월 이내’. -/
abbrev bound29p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제32조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound32p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항제2호. 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound32p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제1항제2호. 허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound32p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조제1항제15호. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound32p1i15 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조제1항. 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제34조제3항. 처리시설 설계ㆍ시공업의 등록 등 중 ‘10일 이내’. -/
abbrev bound34p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제35조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제35조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항제5호. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound35p1i5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제1항제5호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound35p1i5n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제35조제1항제8호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound35p1i8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조제1항. 가축분뇨업무담당자의 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 보고ㆍ검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제1항. 가축분뇨관리 및 처리 실적의 보고 중 ‘매년’의 주기. -/
abbrev annual44p1 (years : Nat) : Prop :=
  years = 1

/-- 제45조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제46조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제48조. 벌칙 중 ‘5년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제49조. 벌칙 중 ‘2년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 2

/-- 제49조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제50조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제50조. 벌칙 중 ‘1년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제51조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount51 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제52조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare52 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제53조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제53조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제53조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount53p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.LivestockWaste
