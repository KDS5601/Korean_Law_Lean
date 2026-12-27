import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 옥외광고물 등의 관리와 옥외광고산업 진흥에 관한 법률 -/

namespace KoreanLaw.OutdoorAds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«옥외광고물» : LegalTerm .outdoorAds :=
  ⟨"옥외광고물", "제2조제1호", "“옥외광고물”이란 공중에게 항상 또는 일정 기간 계속 노출되어 공중이 자유로이 통행하는 장소에서 볼 수 있는 것(대통령령으로 정하는 교통시설 또는 교통수단에 표시되는 것을 포함한다)으로서 간판ㆍ디지털광고물(디지털 디스플레이를 이용하여 정보ㆍ광고를 제공하는 것으로서 대통령령으로 정하는 것을 말한다)ㆍ입간판ㆍ현수막(懸垂幕)ㆍ벽보ㆍ전단(傳單)과 그 밖에 이와 유사한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«게시시설» : LegalTerm .outdoorAds :=
  ⟨"게시시설", "제2조제2호", "“게시시설”이란 광고탑ㆍ광고판과 그 밖의 인공구조물로서 옥외광고물(이하 “광고물”이라 한다)을 게시하거나 표시하기 위한 시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«옥외광고사업» : LegalTerm .outdoorAds :=
  ⟨"옥외광고사업", "제2조제3호", "“옥외광고사업”이란 광고물이나 게시시설을 제작ㆍ표시ㆍ설치하거나 옥외광고를 대행하는 영업을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«옥외광고심의위원회» : Institution .outdoorAds :=
  ⟨"옥외광고심의위원회", "제7조제1항", .required, "광고물등의 표시 또는 설치와 관련한 다음 각 호의 사항을 심의하기 위하여 시ㆍ도(특별자치시 및 특별자치도를 포함한다. 이하 이 조에서 같다) 또는 시ㆍ군ㆍ자치구에 각각 옥외광고심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 광고물등과 도시경관과의 조화에 관한 사항\n2. 광고물등의 디자인 개선에 관한 사항\n3. 그 밖에 광고물의 표시 또는 설치와 관련하여 대통령령으로 정하거나 시ㆍ도 또는 시ㆍ군ㆍ자치구 조례로 정하는 사항"⟩

/-- 제7조의2제1항. 설치 선언. -/
def «설치».«옥외광고정책위원회» : Institution .outdoorAds :=
  ⟨"옥외광고정책위원회", "제7조의2제1항", .required, "광고물등에 관한 다음 각 호의 사항을 심의하기 위하여 행정안전부장관 소속으로 옥외광고정책위원회(이하 “정책위원회”라 한다)를 둔다.\n1. 광고물등에 관한 중요 정책의 수립 및 제도 개선에 관한 사항\n2. 광고물 정비 및 관련 산업의 진흥을 위한 종합계획의 수립에 관한 사항\n3. 주민참여 및 민간단체 활동의 활성화를 위한 제도 및 기반조성에 관한 사항\n4. 광고물등의 표시 및 설치 등의 기준에 관한 사항\n4의2. 제4조의4제3항에 따라 시ㆍ도지사(특별자치시장 및 특별자치도지사를 포함한다)가 제출한 기본계획에 관한 사항\n5. 광고물등과 도시경관과의 조화 등을 위한 제도개선에 관한 사항\n6. 다른 법령 또는 국가등의 광고물의 기준 수립에 관한 사항\n7. 제6조제3항 단서에 따라 국가등이 하는 옥외광고사업에 관한 사항\n8. 그 밖에 광고물등의 제도와 관련하여 행정안전부장관 또는 위원장이 필요하다고 인정하는 사항"⟩

/-- 제11조의3제1항. 설치 선언. -/
def «설치».«옥외광고 사업자단체» : Institution .outdoorAds :=
  ⟨"옥외광고 사업자단체", "제11조의3제1항", .optional, "옥외광고사업자는 광고물등의 효율적인 관리와 옥외광고사업의 건전한 발전 및 종사자의 품위 향상을 위하여 옥외광고 사업자단체(이하 “단체”라 한다)를 설립할 수 있다."⟩

/-- 제11조의4제1항. 설치 선언. -/
def «설치».«한국옥외광고센터» : Institution .outdoorAds :=
  ⟨"한국옥외광고센터", "제11조의4제1항", .required, "옥외광고의 획기적 개선 및 관련 산업의 육성ㆍ발전을 전문적으로 지원하기 위하여 「한국지방재정공제회법」에 따라 설립된 한국지방재정공제회에 한국옥외광고센터(이하 “센터”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제4항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제2항에 따라 안전점검 업무를 위탁받은 자(그의 임직원을 포함한다). -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제19조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제17조의3 또는 제18조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 광고물등의 허가 또는 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제3조제9항. 광고물등의 허가 또는 신고 중 ‘20일 이내’. -/
abbrev bound3p9 (days : Nat) : Prop :=
  days ≤ 20

/-- 제3조의2제3항. 광역단위 광고물에 관한 허가 등 예외 중 ‘20일 이내’. -/
abbrev bound3s2p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제5조제1항. 금지광고물등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제5조제2항. 금지광고물등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제2항. 옥외광고심의위원회 중 ‘5명 이상 15명 이하’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 15

/-- 제7조의2제2항. 옥외광고정책위원회의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조의2제2항. 옥외광고정책위원회의 설치 중 ‘15명 이내’. -/
abbrev bound7s2p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조제1항. 적용 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제8조제1항. 적용 배제 중 ‘30일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의3제1항. 이행강제금 중 ‘500만원 이하’(원 단위). -/
abbrev amount10s3p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제10조의3제4항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound10s3p4 (times : Nat) : Prop :=
  times ≤ 2

/-- 제11조의2. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제11조의3제4항. 옥외광고 사업자단체의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제2항. 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조. 등록의 취소와 영업정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제14조. 등록의 취소와 영업정지 중 ‘6개월 이내’. -/
abbrev bound14 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제4호. 등록의 취소와 영업정지 중 ‘2회 이상’. -/
abbrev bound14i4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제15조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle17s2 (years : Nat) : Prop :=
  years = 3

/-- 제17조의3. 벌칙 중 ‘2년 이하’. -/
abbrev bound17s3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조의3. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount17s3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제18조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제19조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare19 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item1s2 item1s3 item2 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item5

/-- 제20조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제20조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.OutdoorAds
