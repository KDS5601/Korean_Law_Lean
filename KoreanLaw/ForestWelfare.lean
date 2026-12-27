import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산림복지 진흥에 관한 법률 -/

namespace KoreanLaw.ForestWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산림복지» : LegalTerm .forestWelfare :=
  ⟨"산림복지", "제2조제1호", "“산림복지”란 국민에게 산림을 기반으로 하는 산림복지서비스를 제공함으로써 국민의 복리 증진에 기여하기 위한 경제적ㆍ사회적ㆍ정서적 지원을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산림복지서비스» : LegalTerm .forestWelfare :=
  ⟨"산림복지서비스", "제2조제2호", "“산림복지서비스”란 산림문화ㆍ휴양, 산림교육 및 치유 등 산림을 기반으로 하여 제공하는 서비스를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산림복지소외자» : LegalTerm .forestWelfare :=
  ⟨"산림복지소외자", "제2조제3호", "“산림복지소외자”란 「국민기초생활 보장법」 제2조제2호에 따른 수급자, 그 밖에 소득수준이 낮은 저소득층 등 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«산림복지서비스이용권» : LegalTerm .forestWelfare :=
  ⟨"산림복지서비스이용권", "제2조제4호", "“산림복지서비스이용권”이란 산림복지소외자가 각종 산림복지서비스를 이용할 수 있도록 금액이나 수량이 기재(전자적 또는 자기적 방법에 의한 기록을 포함한다. 이하 같다)된 증표를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산림복지서비스제공자» : LegalTerm .forestWelfare :=
  ⟨"산림복지서비스제공자", "제2조제5호", "“산림복지서비스제공자”란 산림복지서비스이용권을 산림복지서비스 제공에 활용하기 위하여 제10조에 따라 산림청장에게 등록한 기관 또는 단체를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«산림복지전문가» : LegalTerm .forestWelfare :=
  ⟨"산림복지전문가", "제2조제6호", "“산림복지전문가”란 산림복지서비스를 제공하는 다음 각 목의 사람을 말한다.\n가. 「산림교육의 활성화에 관한 법률」 제2조제2호가목에 따른 숲해설가\n나. 「산림교육의 활성화에 관한 법률」 제2조제2호나목에 따른 유아숲지도사\n다. 「산림교육의 활성화에 관한 법률」 제2조제2호다목에 따른 숲길등산지도사\n라. 「산림문화ㆍ휴양에 관한 법률」 제11조의2에 따른 산림치유지도사\n마. 「산림문화ㆍ휴양에 관한 법률」 제12조에 따른 산림레포츠지도사\n바. 그 밖에 가목부터 마목까지에 준하는 사람으로서 대통령령으로 정하는 사람"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«산림복지전문업» : LegalTerm .forestWelfare :=
  ⟨"산림복지전문업", "제2조제7호", "“산림복지전문업”이란 숲해설, 산림치유 등 산림복지서비스 제공을 영업의 수단으로 하는 업으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«산림복지지구» : LegalTerm .forestWelfare :=
  ⟨"산림복지지구", "제2조제8호", "“산림복지지구”란 산림자원을 활용한 산림복지서비스를 제공하기 위하여 산림청장이 지정한 지역을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«산림복지시설» : LegalTerm .forestWelfare :=
  ⟨"산림복지시설", "제2조제9호", "“산림복지시설”이란 산림복지서비스를 제공하기 위하여 조성된 다음 각 목의 시설을 말한다.\n가. 「산림문화ㆍ휴양에 관한 법률」에 따른 자연휴양림, 산림욕장, 치유의 숲, 숲길\n나. 「산림교육의 활성화에 관한 법률」에 따른 유아숲체험원 또는 산림교육센터\n다. 그 밖에 산림복지서비스 제공 및 산림복지단지 운영에 직접 관련된 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«산림복지단지» : LegalTerm .forestWelfare :=
  ⟨"산림복지단지", "제2조제10호", "“산림복지단지”란 산림복지지구에서 산림복지서비스를 제공하기 위하여 다수의 산림복지시설로 조성된 지역을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«산림복지심의위원회» : Institution .forestWelfare :=
  ⟨"산림복지심의위원회", "제8조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 산림청장 소속으로 산림복지심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 진흥계획의 수립 및 변경\n2. 삭제\n3. 산림복지지구 지정, 변경 및 지정해제\n4. 산림복지단지 실시계획의 승인\n5. 제49조에 따른 한국산림복지진흥원 운영과 관련하여 위원장이 위원회의 심의에 부치는 사항\n6. 그 밖에 산림복지에 관한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제49조제1항. 설치 선언. -/
def «설치».«한국산림복지진흥원» : Institution .forestWelfare :=
  ⟨"한국산림복지진흥원", "제49조제1항", .required, "산림복지단지의 조성ㆍ운영 등 산림복지서비스 활성화를 위하여 한국산림복지진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제3항. 산림복지심의위원회 전체 위촉·추천 위원 중 특정 성 비율 상한과 위원장 인정 예외. -/
abbrev composition (chairRecognizedException : Prop) (appointedOrRecommended sameSex : Nat) : Prop
    :=
  ¬chairRecognizedException → 10 * sameSex ≤ 6 * appointedOrRecommended

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 산림복지진흥계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제5항. 산림복지진흥계획 중 ‘30일 이내’. -/
abbrev bound5p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조제3항. 실태조사 및 통계 작성 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 산림복지심의위원회의 설치 중 ‘20명 이상 30명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≥ 20 ∧ people ≤ 30

/-- 제8조제4항제1호. 산림복지심의위원회의 설치 중 ‘6명 이내’. -/
abbrev bound8p4i1 (people : Nat) : Prop :=
  people ≤ 6

/-- 제8조제4항제2호. 산림복지심의위원회의 설치 중 ‘3명 이상 6명 이내’. -/
abbrev bound8p4i2 (people : Nat) : Prop :=
  people ≥ 3 ∧ people ≤ 6

/-- 제8조제4항제5호. 산림복지심의위원회의 설치 중 ‘2명 이내’. -/
abbrev bound8p4i5 (people : Nat) : Prop :=
  people ≤ 2

/-- 제8조제4항제6호. 산림복지심의위원회의 설치 중 ‘2명 이내’. -/
abbrev bound8p4i6 (people : Nat) : Prop :=
  people ≤ 2

/-- 제8조제4항제7호. 산림복지심의위원회의 설치 중 ‘7명 이내’. -/
abbrev bound8p4i7 (people : Nat) : Prop :=
  people ≤ 7

/-- 제8조제4항제8호. 산림복지심의위원회의 설치 중 ‘3명 이내’. -/
abbrev bound8p4i8 (people : Nat) : Prop :=
  people ≤ 3

/-- 제8조제4항제9호. 산림복지심의위원회의 설치 중 ‘2명 이내’. -/
abbrev bound8p4i9 (people : Nat) : Prop :=
  people ≤ 2

/-- 제9조제1항. 산림복지서비스이용권 제공계획 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 산림복지서비스제공자의 등록 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item3s2 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제11조제1항. 산림복지서비스제공자의 등록 취소 중 ‘6개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항제2호. 산림복지서비스제공자의 등록 취소 중 ‘1년 이내’. -/
abbrev bound11p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제1항제2호. 산림복지서비스제공자의 등록 취소 중 ‘1년 이상’. -/
abbrev bound11p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조제2항. 산림복지서비스제공자의 등록 취소 중 ‘2년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조의2제1항. 과징금 처분 중 ‘1천만원 이하’(원 단위). -/
abbrev amount11s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조제1항. 산림복지전문업의 등록 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제1항. 산림복지전문업의 등록 취소 중 ‘6개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제2항. 산림복지전문업의 등록 취소 중 ‘2년 이내’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조의3제1항. 산림복지전문업의 휴업ㆍ폐업 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제2항. 산림복지서비스이용자의 비용부담 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 산림복지서비스이용권의 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제3항. 산림복지서비스이용권의 발급 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조제1항. 산림복지지구의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항제1호. 산림복지지구의 지정 해제 중 ‘2년 이내’. -/
abbrev bound29p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제2항제1호. 산림복지단지의 생태적 산지이용기준 중 ‘100분의 60 이상’. -/
abbrev ratio31p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 60 * base

/-- 제31조제2항제3호. 산림복지단지의 생태적 산지이용기준 중 ‘100분의 30 이하’. -/
abbrev ratio31p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제35조제3항. 산림복지단지 실시계획의 승인 중 각 호의 결합(모두). -/
abbrev allItems35p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제36조. 실시계획의 승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조. 부담금의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제1항. 산림복지단지 조성공사의 시정명령 중 ‘6개월 이내’. -/
abbrev bound47p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제48조제3항. 준공검사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제50조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems50p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제56조제3항. 예산과 결산 중 ‘3개월 이내’. -/
abbrev bound56p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제59조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item3 item4 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item6

/-- 제60조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item3 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item5 ∨ item6

/-- 제62조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조. 비밀 누설의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제64조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제64조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound64p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제64조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제64조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제64조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound64p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제66조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ForestWelfare
