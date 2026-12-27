import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 하수도법 -/

namespace KoreanLaw.Sewerage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«하수» : LegalTerm .sewerage :=
  ⟨"하수", "제2조제1호", "\"하수\"라 함은 사람의 생활이나 경제활동으로 인하여 액체성 또는 고체성의 물질이 섞이어 오염된 물(이하 \"오수\"라 한다)과 건물ㆍ도로 그 밖의 시설물의 부지로부터 하수도로 유입되는 빗물ㆍ지하수를 말한다. 다만, 농작물의 경작으로 인한 것은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«분뇨» : LegalTerm .sewerage :=
  ⟨"분뇨", "제2조제2호", "\"분뇨\"라 함은 수거식 화장실에서 수거되는 액체성 또는 고체성의 오염물질(개인하수처리시설의 청소과정에서 발생하는 찌꺼기를 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«하수도» : LegalTerm .sewerage :=
  ⟨"하수도", "제2조제3호", "\"하수도\"란 하수와 분뇨를 유출 또는 처리하기 위하여 설치되는 하수관로ㆍ공공하수처리시설ㆍ간이공공하수처리시설ㆍ하수저류시설ㆍ분뇨처리시설ㆍ배수설비ㆍ개인하수처리시설 그 밖의 공작물ㆍ시설의 총체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공공하수도» : LegalTerm .sewerage :=
  ⟨"공공하수도", "제2조제4호", "\"공공하수도\"라 함은 지방자치단체가 설치 또는 관리하는 하수도를 말한다. 다만, 개인하수도는 제외한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«개인하수도» : LegalTerm .sewerage :=
  ⟨"개인하수도", "제2조제5호", "\"개인하수도\"라 함은 건물ㆍ시설 등의 설치자 또는 소유자가 해당 건물ㆍ시설 등에서 발생하는 하수를 유출 또는 처리하기 위하여 설치하는 배수설비ㆍ개인하수처리시설과 그 부대시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«하수관로» : LegalTerm .sewerage :=
  ⟨"하수관로", "제2조제6호", "\"하수관로\"란 하수를 공공하수처리시설ㆍ간이공공하수처리시설ㆍ하수저류시설로 이송하거나 하천ㆍ바다 그 밖의 공유수면으로 유출시키기 위하여 지방자치단체가 설치 또는 관리하는 관로와 그 부속시설을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«합류식하수관로» : LegalTerm .sewerage :=
  ⟨"합류식하수관로", "제2조제7호", "\"합류식하수관로\"란 오수와 하수도로 유입되는 빗물ㆍ지하수가 함께 흐르도록 하기 위한 하수관로를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«분류식하수관로» : LegalTerm .sewerage :=
  ⟨"분류식하수관로", "제2조제8호", "\"분류식하수관로\"란 오수와 하수도로 유입되는 빗물ㆍ지하수가 각각 구분되어 흐르도록 하기 위한 하수관로를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공공하수처리시설» : LegalTerm .sewerage :=
  ⟨"공공하수처리시설", "제2조제9호", "\"공공하수처리시설\"이라 함은 하수를 처리하여 하천ㆍ바다 그 밖의 공유수면에 방류하기 위하여 지방자치단체가 설치 또는 관리하는 처리시설과 이를 보완하는 시설을 말한다."⟩

/-- 제2조제9호의2. 정의 선언. -/
def «정의».«간이공공하수처리시설» : LegalTerm .sewerage :=
  ⟨"간이공공하수처리시설", "제2조제9호의2", "\"간이공공하수처리시설\"이란 강우(降雨)로 인하여 공공하수처리시설에 유입되는 하수가 일시적으로 늘어날 경우 하수를 신속히 처리하여 하천ㆍ바다, 그 밖의 공유수면에 방류하기 위하여 지방자치단체가 설치 또는 관리하는 처리시설과 이를 보완하는 시설을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«하수저류시설» : LegalTerm .sewerage :=
  ⟨"하수저류시설", "제2조제10호", "\"하수저류시설\"이란 하수관로로 유입된 하수에 포함된 오염물질이 하천ㆍ바다, 그 밖의 공유수면으로 방류되는 것을 줄이고 하수가 원활하게 유출될 수 있도록 하수를 일시적으로 저장하거나 오염물질을 제거 또는 감소하게 하는 시설(「하천법」 제2조제3호나목에 따른 시설과 「자연재해대책법」 제2조제6호에 따른 우수유출저감시설은 제외한다)을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«분뇨처리시설» : LegalTerm .sewerage :=
  ⟨"분뇨처리시설", "제2조제11호", "\"분뇨처리시설\"이라 함은 분뇨를 침전ㆍ분해 등의 방법으로 처리하는 시설을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«배수설비» : LegalTerm .sewerage :=
  ⟨"배수설비", "제2조제12호", "\"배수설비\"라 함은 건물ㆍ시설 등에서 발생하는 하수를 공공하수도에 유입시키기 위하여 설치하는 배수관과 그 밖의 배수시설을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«개인하수처리시설» : LegalTerm .sewerage :=
  ⟨"개인하수처리시설", "제2조제13호", "\"개인하수처리시설\"이라 함은 건물ㆍ시설 등에서 발생하는 오수를 침전ㆍ분해 등의 방법으로 처리하는 시설을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«배수구역» : LegalTerm .sewerage :=
  ⟨"배수구역", "제2조제14호", "\"배수구역\"이라 함은 공공하수도에 의하여 하수를 유출시킬 수 있는 지역으로서 제15조의 규정에 따라 공고된 구역을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«하수처리구역» : LegalTerm .sewerage :=
  ⟨"하수처리구역", "제2조제15호", "\"하수처리구역\"이라 함은 하수를 공공하수처리시설에 유입하여 처리할 수 있는 지역으로서 제15조의 규정에 따라 공고된 구역을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제41조제5항. 제1ㆍ3항에 따라 수집ㆍ운반한 분뇨의 처리 거부 금지와 부령상 예외. -/
abbrev mustNotRefuse (operating collectedAsRequired ministerialReason : Prop) : Prop :=
  operating ∧ collectedAsRequired ∧ ¬ministerialReason

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 국가하수도종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제4조의2제3항. 유역하수도정비계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제4조의2제6항. 유역하수도정비계획의 수립 중 ‘5년마다’. -/
abbrev cycle4s2p6 (years : Nat) : Prop :=
  years = 5

/-- 제4조의4제1항. 하수관로 유지관리계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual4s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조의4제2항. 하수관로 유지관리계획 수립 등 중 ‘1회 이상’. -/
abbrev bound4s4p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제5조제3항. 하수도정비기본계획의 수립권자 등 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 item7 item8 item8s2 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item5s2 ∧ item5s3 ∧ item6 ∧ item7 ∧ item8 ∧ item8s2 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제6조제3항. 하수도정비기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p3 (years : Nat) : Prop :=
  years = 5

/-- 제17조제2항. 인가ㆍ허가 등의 의제 중 ‘30일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제2항. 공공하수도의 운영ㆍ관리 및 손괴ㆍ방해행위 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의2제1항. 공공하수도 관리대행업 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의3. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조의4제1항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s4p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제19조의4제1항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound19s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조의4제1항제2호. 등록취소 등 중 ‘1년 이내’. -/
abbrev bound19s4p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조의4제1항제2호. 등록취소 등 중 ‘1년 이상’. -/
abbrev bound19s4p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조의4제1항제7호. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound19s4p1i7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조의4제2항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의4제2항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound19s4p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조의5제2항. 관리대행 계약체결 및 계약해지 중 ‘6개월 이내’. -/
abbrev bound19s5p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조의6제1항. 관리대행업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의6제2항. 관리대행업자의 지위승계 중 ‘6개월 이내’. -/
abbrev bound19s6p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제1항. 기술진단 등 중 ‘5년마다’. -/
abbrev cycle20p1 (years : Nat) : Prop :=
  years = 5

/-- 제20조의3. 기술진단전문기관 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조의4제1항. 기술진단전문기관의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s4p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제20조의4제1항. 기술진단전문기관의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound20s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조의4제1항제2호. 기술진단전문기관의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound20s4p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조의4제1항제2호. 기술진단전문기관의 등록취소 등 중 ‘1년 이상’. -/
abbrev bound20s4p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제20조의4제1항제6호. 기술진단전문기관의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound20s4p1i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제1항. 기술진단전문기관의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제2항. 기술진단전문기관의 지위승계 중 ‘6개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항. 제해시설의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 공사의 중지명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제2항. 조치명령 및 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제3항. 조치명령 및 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제6항. 배수설비의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제7항. 배수설비의 설치 등 중 ‘5일 이내’. -/
abbrev bound27p7 (days : Nat) : Prop :=
  days ≤ 5

/-- 제28조. 공공하수도 유입제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 배수설비 등에 대한 조치명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 개인하수처리시설의 설계ㆍ시공 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제2항. 개인하수처리시설의 설계ㆍ시공 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 개인하수처리시설의 운영ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제8항. 개인하수처리시설의 운영ㆍ관리 중 ‘3일 이내’. -/
abbrev bound39p8 (days : Nat) : Prop :=
  days ≤ 3

/-- 제45조제3항. 분뇨수집ㆍ운반업 중 ‘1개월 이내’. -/
abbrev bound45p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제45조제4항. 분뇨수집ㆍ운반업 중 ‘6개월 이내’. -/
abbrev bound45p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조제2항. 분뇨수집ㆍ운반업자의 지위 승계 중 ‘6개월 이내’. -/
abbrev bound46p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제48조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item12 ∨ item13

/-- 제49조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound49p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제49조제1항제3호. 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound49p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제1항제3호. 허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound49p1i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제49조제1항제9호. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound49p1i9 (months : Nat) : Prop :=
  months ≤ 6

/-- 제50조제1항. 과징금 중 ‘2억원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제50조제2항. 과징금 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조제3항. 과징금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item15

/-- 제54조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound54p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제54조제1항제3호. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound54p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제1항제3호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound54p1i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제54조제1항제10호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound54p1i10 (months : Nat) : Prop :=
  months ≤ 6

/-- 제65조제4항. 사용료 등 중 ‘1개월 이내’. -/
abbrev bound65p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제70조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제71조제1항. 영업허가의 취소 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제71조제1항. 영업허가의 취소 요청 등 중 ‘6개월 이내’. -/
abbrev bound71p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제71조제1항제1호. 영업허가의 취소 요청 등 중 ‘2회 이상’. -/
abbrev bound71p1i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제71조제2항. 영업허가의 취소 요청 등 중 ‘6개월 이내’. -/
abbrev bound71p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제71조제3항. 영업허가의 취소 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation71p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제72조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem72 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제75조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조. 벌칙 중 ‘5년 이하’. -/
abbrev bound75 (years : Nat) : Prop :=
  years ≤ 5

/-- 제75조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount75 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제76조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem76 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제76조. 벌칙 중 ‘2년 이하’. -/
abbrev bound76 (years : Nat) : Prop :=
  years ≤ 2

/-- 제76조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount76 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제77조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem77 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제77조. 벌칙 중 ‘1년 이하’. -/
abbrev bound77 (years : Nat) : Prop :=
  years ≤ 1

/-- 제77조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount77 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제78조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount78 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제79조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare79 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제80조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제80조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount80p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제80조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제80조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount80p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제80조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount80p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제80조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제80조제5항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount80p5 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.Sewerage
