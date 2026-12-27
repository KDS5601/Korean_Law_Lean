import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산림문화ㆍ휴양에 관한 법률 -/

namespace KoreanLaw.ForestRecreation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산림문화» : LegalTerm .forestRecreation :=
  ⟨"산림문화", "제2조제1호", "\"산림문화\"란 산림과 인간의 상호작용으로 형성되는 정신적ㆍ물질적 산물의 총체로서 산림과 관련한 전통과 유산 및 생활양식 등과 산림을 활용하여 보고, 즐기고, 체험하고, 창작하는 모든 활동을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«산림휴양» : LegalTerm .forestRecreation :=
  ⟨"산림휴양", "제2조제1호의2", "\"산림휴양\"이란 산림 안에서 이루어지는 심신의 휴식 및 치유 등을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«자연휴양림» : LegalTerm .forestRecreation :=
  ⟨"자연휴양림", "제2조제2호", "\"자연휴양림\"이라 함은 국민의 정서함양ㆍ보건휴양 및 산림교육 등을 위하여 조성한 산림(휴양시설과 그 토지를 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산림욕장» : LegalTerm .forestRecreation :=
  ⟨"산림욕장", "제2조제3호", "\"산림욕장\"(山林浴場)이란 국민의 건강증진을 위하여 산림 안에서 맑은 공기를 호흡하고 접촉하며 산책 및 체력단련 등을 할 수 있도록 조성한 산림(시설과 그 토지를 포함한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«산림치유» : LegalTerm .forestRecreation :=
  ⟨"산림치유", "제2조제4호", "\"산림치유\"란 향기, 경관 등 자연의 다양한 요소를 활용하여 인체의 면역력을 높이고 건강을 증진시키는 활동을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«치유의 숲» : LegalTerm .forestRecreation :=
  ⟨"치유의 숲", "제2조제5호", "\"치유의 숲\"이란 산림치유를 할 수 있도록 조성한 산림(시설과 그 토지를 포함한다)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«숲길» : LegalTerm .forestRecreation :=
  ⟨"숲길", "제2조제6호", "\"숲길\"이란 등산ㆍ트레킹ㆍ레저스포츠ㆍ탐방 또는 휴양ㆍ치유 등의 활동을 위하여 제23조에 따라 산림에 조성한 길(이와 연결된 산림 밖의 길을 포함한다)을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«산림문화자산» : LegalTerm .forestRecreation :=
  ⟨"산림문화자산", "제2조제7호", "\"산림문화자산\"이란 산림 또는 산림과 관련되어 형성된 것으로서 생태적ㆍ경관적ㆍ정서적으로 보존할 가치가 큰 유형ㆍ무형의 자산을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«숲속야영장» : LegalTerm .forestRecreation :=
  ⟨"숲속야영장", "제2조제8호", "\"숲속야영장\"이란 산림 안에서 텐트와 자동차 등을 이용하여 야영을 할 수 있도록 적합한 시설을 갖추어 조성한 공간(시설과 토지를 포함한다)을 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«산림레포츠» : LegalTerm .forestRecreation :=
  ⟨"산림레포츠", "제2조제8호의2", "\"산림레포츠\"란 산림 안에서 이루어지는 모험형ㆍ체험형 레저스포츠를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«산림레포츠시설» : LegalTerm .forestRecreation :=
  ⟨"산림레포츠시설", "제2조제9호", "\"산림레포츠시설\"이란 산림레포츠에 지속적으로 이용되는 시설과 그 부대시설을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«숲경영체험림» : LegalTerm .forestRecreation :=
  ⟨"숲경영체험림", "제2조제10호", "\"숲경영체험림\"이란 임업(「임업 및 산촌 진흥촉진에 관한 법률」 제2조제1호에 따른 영림업 또는 임산물생산업에 한정한다. 이하 같다) 경영을 체험할 수 있도록 조성한 산림(산림문화ㆍ휴양을 위한 시설과 토지를 포함한다)을 말한다."⟩

/-- 제6조의2제1항. 설치 선언. -/
def «설치».«산림문화ㆍ휴양발전 지역협의회» : Institution .forestRecreation :=
  ⟨"산림문화ㆍ휴양발전 지역협의회", "제6조의2제1항", .optional, "지방자치단체의 장은 산림문화ㆍ휴양서비스의 활성화와 산림문화ㆍ휴양자원의 보전ㆍ이용ㆍ관리 등을 위하여 지역사회의 주민단체, 자원봉사자, 관계 전문가 및 공공기관이 참여하는 산림문화ㆍ휴양발전 지역협의회를 구성ㆍ운영할 수 있다."⟩

/-- 제27조의2제1항. 설치 선언. -/
def «설치».«한국등산ㆍ트레킹지원센터» : Institution .forestRecreation :=
  ⟨"한국등산ㆍ트레킹지원센터", "제27조의2제1항", .optional, "산림청장은 건전한 등산ㆍ트레킹문화의 확산과 국민의 등산ㆍ트레킹 활동을 지원하기 위하여 한국등산ㆍ트레킹지원센터(이하 \"센터\"라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제37조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제35조제3항 또는 제5항제1호ㆍ제2호 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 산림문화ㆍ휴양기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 산림문화ㆍ휴양기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조제3항. 산림문화ㆍ휴양기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle4p3 (years : Nat) : Prop :=
  years = 5

/-- 제4조제11항. 산림문화ㆍ휴양기본계획의 수립ㆍ시행 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p11 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조의2제4항. 산림치유지도사 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의4제4항. 산림치유지도사 양성기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s4p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의4제5항. 산림치유지도사 양성기관 지정 등 중 ‘1년 이내’. -/
abbrev bound11s4p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조의4제5항. 산림치유지도사 양성기관 지정 등 중 ‘3년 이내’. -/
abbrev bound11s4p5n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제11조의5. 산림치유지도사의 자격 취소 및 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항. 자연휴양림조성계획의 승인취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5

/-- 제16조제1항제2호. 자연휴양림조성계획의 승인취소 등 중 ‘1년 이내’. -/
abbrev bound16p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제1항제2호. 자연휴양림조성계획의 승인취소 등 중 ‘1년 이상’. -/
abbrev bound16p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제1항. 자연휴양림의 지정해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 산림욕장등조성계획의 승인취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항제2호. 산림욕장등조성계획의 승인취소 등 중 ‘1년 이내’. -/
abbrev bound21p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제1항제2호. 산림욕장등조성계획의 승인취소 등 중 ‘1년 이상’. -/
abbrev bound21p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조의6. 자연휴양림등에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의3제1항. 숲길기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle22s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제22조의3제2항. 숲길기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems22s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제22조의3제5항. 숲길기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual22s3p5 (years : Nat) : Prop :=
  years = 1

/-- 제23조의5. 숲길 주변에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조. 숲길의 조성 등에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조의5제4항. 산림문화진흥 전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s5p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조의5제4항. 산림문화진흥 전문기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound28s5p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조의5제4항제3호. 산림문화진흥 전문기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound28s5p4i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조제3항. 산림문화자산의 지정 및 지정해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조의2. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조의3. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 벌칙 중 ‘7년 이상 15년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≥ 7 ∧ years ≤ 15

/-- 제35조제2항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제35조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound35p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제35조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제35조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound35p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound35p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제38조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제38조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount38p3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제38조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p4 (item2 item3 item4 item5 item6 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제38조제4항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount38p4 (won : Nat) : Prop :=
  won ≤ 200000

end KoreanLaw.ForestRecreation
