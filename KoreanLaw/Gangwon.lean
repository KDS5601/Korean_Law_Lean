import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 강원특별자치도 설치 및 미래산업글로벌도시 조성을 위한 특별법 -/

namespace KoreanLaw.Gangwon

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«미래산업글로벌도시» : LegalTerm .gangwon :=
  ⟨"미래산업글로벌도시", "제2조제1호", "“미래산업글로벌도시”란 과학기술 혁신과 기후변화 등이 가져오는 새로운 산업사회로의 전환에 대응하여 첨단산업 육성, 자유로운 기업활동, 국제적인 수준의 인력양성, 지속가능한 환경관리 및 국제교류의 중심기능이 활성화되는 지역적 단위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«글로벌교육도시» : LegalTerm .gangwon :=
  ⟨"글로벌교육도시", "제2조제2호", "“글로벌교육도시”란 강원특별자치도의 미래산업글로벌도시에 필요한 인재 양성을 목적으로 제48조의4에 따라 지정된 지역을 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«강원특별자치도 지원위원회» : Institution .gangwon :=
  ⟨"강원특별자치도 지원위원회", "제11조제1항", .required, "강원자치도의 원활한 출범을 지원하고 강원자치도가 실질적 지방분권 및 지역 경쟁력 제고에 기여할 수 있도록 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 강원특별자치도 지원위원회(이하 “지원위원회”라 한다)를 둔다. 이 경우 지원위원회는 필요한 경우에는 법률이 정하는 바에 따라 유사한 성격의 다른 위원회와 통합하여 구성ㆍ운영할 수 있다.\n1. 강원자치도의 중장기적 발전방안에 관한 사항\n2. 강원자치도의 행정 및 재정자주권 제고와 제4조제3항에 따른 행정적ㆍ재정적 지원방안 마련에 관한 사항\n3. 제5조제3항에 따른 협약 체결과 그 평가결과의 활용에 관한 사항\n4. 강원자치도의 행정규제자유화의 추진에 관한 사항\n5. 강원첨단과학기술단지의 조성에 관한 사항\n6. 제1호부터 제5호까지의 사항과 관련하여 도지사와 관계 중앙행정기관의 장과의 협의ㆍ조정에 관한 사항\n6의2. 외국교육기관의 유치와 설립 지원에 관한 사항\n7. 그 밖에 지원위원회의 위원장 또는 도지사가 필요하다고 인정하여 지원위원회에 부의하는 사항"⟩

/-- 제11조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .gangwon :=
  ⟨"실무위원회", "제11조제4항", .required, "지원위원회에서 심의할 안건에 대하여 검토하고 지원위원회로부터 위임받은 사항을 처리하기 위하여 실무위원회를 둔다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«감사위원회» : Institution .gangwon :=
  ⟨"감사위원회", "제21조제1항", .required, "「지방자치법」 제190조(「지방교육자치에 관한 법률」 제3조에 따라 준용되는 경우를 포함한다), 「지방공무원법」 제81조에도 불구하고 감사대상 기관 및 그 기관에 속한 자의 제반 업무와 활동 등을 조사ㆍ점검ㆍ확인ㆍ분석ㆍ검증하고 제25조에 따라 그 결과를 처리하는 행위(이하 “자치감사”라 한다)를 수행하기 위하여 도지사 소속으로 감사위원회를 둔다."⟩

/-- 제48조의3제1항. 설치 선언. -/
def «설치».«공동급식센터» : Institution .gangwon :=
  ⟨"공동급식센터", "제48조의3제1항", .optional, "도교육감은 다음 각 호의 어느 하나에 해당하는 학교에 대한 학교급식을 위하여 필요한 경우에 「학교급식법」 및 「식품위생법」에도 불구하고 「학교급식법」 제5조에 따른 학교급식위원회의 심의를 거쳐 공동급식센터를 설치ㆍ운영할 수 있다.\n1. 「초ㆍ중등교육법」 제2조제1호부터 제4호까지의 어느 하나에 해당하는 학교 중 도조례로 정한 학생 수 이하의 학교\n2. 「유아교육법」 제2조제2호에 따른 유치원 중 도조례로 정한 원아 수 이하의 유치원\n3. 그 밖에 도교육감이 필요하다고 인정하는 학교"⟩

/-- 제52조제1항. 설치 선언. -/
def «설치».«농지관리위원회» : Institution .gangwon :=
  ⟨"농지관리위원회", "제52조제1항", .required, "도지사는 「농지법」 제37조의3에도 불구하고 다음 각 호의 사항에 대한 자문을 응하게 하기 위하여 강원자치도에 농지관리위원회를 둔다.\n1. 강원자치도의 농지의 이용, 보전 등의 정책 수립에 관한 사항\n2. 제49조부터 제51조까지에 따른 촉진지구, 농업진흥지역 및 농지전용허가 등에 관한 사항\n3. 그 밖에 도지사가 필요하다고 인정하여 위원회에 부치는 사항"⟩

/-- 제66조제3항. 설치 선언. -/
def «설치».«자연경관심의위원회» : Institution .gangwon :=
  ⟨"자연경관심의위원회", "제66조제3항", .required, "제1항에 따른 협의를 요청받은 경우 이에 관한 전문적이고 효율적인 검토ㆍ심의를 위하여 도지사 소속하에 자연경관심의위원회를 둔다."⟩

/-- 제73조의2제1항. 설치 선언. -/
def «설치».«민ㆍ관ㆍ군 협력위원회_제73조의2제1항» : Institution .gangwon :=
  ⟨"민ㆍ관ㆍ군 협력위원회", "제73조의2제1항", .required, "강원자치도 내의 민ㆍ관ㆍ군 상생 및 원활한 업무추진을 위하여 강원자치도에 민ㆍ관ㆍ군 협력위원회(이하 “도 협력위원회”라 한다)를 둔다."⟩

/-- 제73조의2제5항. 설치 선언. -/
def «설치».«민ㆍ관ㆍ군 협력위원회_제73조의2제5항» : Institution .gangwon :=
  ⟨"민ㆍ관ㆍ군 협력위원회", "제73조의2제5항", .optional, "도 협력위원회의 원활한 운영을 위하여 시ㆍ군에 시장ㆍ군수, 관할부대의 장, 관계기관 등으로 구성된 시ㆍ군 민ㆍ관ㆍ군 협력위원회(이하 “시ㆍ군 협력위원회”라 한다)를 둘 수 있다."⟩

/-- 제74조제2항. 설치 선언. -/
def «설치».«사회협약위원회» : Institution .gangwon :=
  ⟨"사회협약위원회", "제74조제2항", .optional, "도지사는 제1항에 따른 분야별 사회협약의 체결과 관련된 다음 각 호의 사항에 대한 의견을 듣기 위하여 도조례로 정하는 바에 따라 사회협약위원회를 구성ㆍ운영할 수 있다.\n1. 직능별 사회협약 체결에 관한 사항\n2. 주민의 권익증진과 사회적 갈등의 해결을 위한 사항\n3. 그 밖에 도지사 또는 사회협약위원회의 위원장이 필요하다고 인정하여 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제44조의2제2항. 시행일부터 제1항 특례의 존속 재검토 주기. -/
abbrev review (reviewed : Prop) (years : Nat) : Prop :=
  years = 3 ∧ reviewed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제2항. 강원특별자치도 지원위원회의 설치 등 중 ‘25명 이상 35명 이하’. -/
abbrev bound11p2 (people : Nat) : Prop :=
  people ≥ 25 ∧ people ≤ 35

/-- 제11조제5항. 강원특별자치도 지원위원회의 설치 등 중 ‘30명 이내’. -/
abbrev bound11p5 (people : Nat) : Prop :=
  people ≤ 30

/-- 제13조제4항. 규제자유화의 추진 중 ‘5년 이내’. -/
abbrev bound13p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조. 주민투표에 관한 특례 중 ‘30분의 1 이상’. -/
abbrev ratio14 (part base : Nat) : Prop :=
  0 < base ∧ 30 * part ≥ 1 * base

/-- 제14조. 주민투표에 관한 특례 중 ‘5분의 1 이하’. -/
abbrev ratio14n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≤ 1 * base

/-- 제17조의2. 도의회의 정책지원 전문인력에 관한 특례 중 ‘2분의 1 이상’. -/
abbrev ratio17s2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제21조제3항. 감사위원회의 설치 및 직무 등 중 ‘7명 이내’. -/
abbrev bound21p3 (people : Nat) : Prop :=
  people ≤ 7

/-- 제25조제1항. 자치감사결과의 처리 등 중 ‘60일 이내’. -/
abbrev bound25p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제26조제1항. 징계ㆍ문책 사유의 시효정지 등 중 ‘10일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제27조제2항. 비밀유지 및 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제3항. 비밀유지 및 신분보장 중 ‘3분의 2 이상’. -/
abbrev ratio27p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제31조제2항. 미래산업글로벌도시 종합계획 심의회 중 ‘23명 이내’. -/
abbrev bound31p2 (people : Nat) : Prop :=
  people ≤ 23

/-- 제35조제4항. 산림이용진흥지구 지정 중 ‘14일 이상’. -/
abbrev bound35p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제36조제2항. 진흥지구개발계획 중 각 호의 결합(모두). -/
abbrev allItems36p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제39조제1항. 사업시행자의 지정 취소 및 대체지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항제2호. 사업시행자의 지정 취소 및 대체지정 등 중 ‘1년 이내’. -/
abbrev bound39p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제2항. 실시계획의 수립 및 승인 등 중 각 호의 결합(모두). -/
abbrev allItems40p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제40조제4항. 실시계획의 수립 및 승인 등 중 ‘14일 이상’. -/
abbrev bound40p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제40조제5항. 실시계획의 수립 및 승인 등 중 ‘2년 이내’. -/
abbrev bound40p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제2항. 진흥지구 내 「산지관리법」 등 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제5항. 진흥지구 내 「산지관리법」 등 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의2제1항. 「출입국관리법」에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조의2제2항. 「출입국관리법」에 대한 특례 중 ‘3년마다’. -/
abbrev cycle44s2p2 (years : Nat) : Prop :=
  years = 3

/-- 제44조의2제3항. 「출입국관리법」에 대한 특례 중 ‘3년마다’. -/
abbrev cycle44s2p3 (years : Nat) : Prop :=
  years = 3

/-- 제48조의2제1항. 소규모학교 협동교육과정 운영의 특례 중 ‘60명 이하’. -/
abbrev bound48s2p1 (people : Nat) : Prop :=
  people ≤ 60

/-- 제48조의3제1항. 학교급식 운영에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조. 산림문화ㆍ휴양에 관한 특례 중 ‘1회 이상’. -/
abbrev bound57 (times : Nat) : Prop :=
  times ≥ 1

/-- 제58조제1항. 자유무역지역 지정에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems58p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제64조제1항. 환경영향평가 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제70조제4항. 「군사기지 및 군사시설 보호법」에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제73조의2제3항. 강원특별자치도 민ㆍ관ㆍ군 협력위원회 중 ‘40명 이내’. -/
abbrev bound73s2p3 (people : Nat) : Prop :=
  people ≤ 40

/-- 제73조의2제4항. 강원특별자치도 민ㆍ관ㆍ군 협력위원회 중 ‘매년’의 주기. -/
abbrev annual73s2p4 (years : Nat) : Prop :=
  years = 1

/-- 제73조의2제6항. 강원특별자치도 민ㆍ관ㆍ군 협력위원회 중 ‘1개월 이내’. -/
abbrev bound73s2p6 (months : Nat) : Prop :=
  months ≤ 1

/-- 제73조의11제2항. 건설사업자의 실태조사 등에 관한 특례 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation73s11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제73조의16제2항. 산림청 소관 국유림의 산지 내의 경석의 매각 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem73s16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조의19제2항. 경제자유구역의 공유재산의 임대 및 매각에 관한 특례 중 ‘20년 이내’. -/
abbrev bound73s19p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제77조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem77 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조. 환경분야에 관한 벌칙 중 ‘3년 이하’. -/
abbrev bound82 (years : Nat) : Prop :=
  years ≤ 3

/-- 제82조. 환경분야에 관한 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount82 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제83조. 감사위원회에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem83 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제83조. 감사위원회에 관한 벌칙 중 ‘1년 이하’. -/
abbrev bound83 (years : Nat) : Prop :=
  years ≤ 1

/-- 제83조. 감사위원회에 관한 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount83 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제84조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount84p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Gangwon
