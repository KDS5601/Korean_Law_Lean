import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전북특별자치도 설치 및 글로벌생명경제도시 조성을 위한 특별법 -/

namespace KoreanLaw.Jeonbuk

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«생명경제» : LegalTerm .jeonbuk :=
  ⟨"생명경제", "제2조제1호", "“생명경제”란 생명과 친환경 성장을 목표로 지속가능성을 유지하면서 공익적 부가가치를 창출하는 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«글로벌생명경제도시» : LegalTerm .jeonbuk :=
  ⟨"글로벌생명경제도시", "제2조제2호", "“글로벌생명경제도시”(이하 “생명경제도시”라 한다)란 생명경제 활동이 최대한 보장되도록 규제를 완화하고 국제적 기준을 적용하는 지역적 단위를 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«전북특별자치도 지원위원회» : Institution .jeonbuk :=
  ⟨"전북특별자치도 지원위원회", "제12조제1항", .required, "전북자치도의 원활한 출범을 지원하고 전북자치도가 실질적 지방분권 및 지역 경쟁력 제고에 기여할 수 있도록 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 전북특별자치도 지원위원회(이하 “지원위원회”라 한다)를 둔다. 이 경우 지원위원회는 필요한 경우에는 법률로 정하는 바에 따라 유사한 성격의 다른 위원회와 통합하여 구성ㆍ운영할 수 있다.\n1. 전북자치도의 중장기적 발전방안에 관한 사항\n2. 전북자치도의 행정 및 재정자주권 제고와 제4조제3항에 따른 행정적ㆍ재정적 지원방안 마련에 관한 사항\n3. 제5조제3항에 따른 협약 체결과 그 평가결과의 활용에 관한 사항\n4. 전북자치도의 행정규제자유화의 추진에 관한 사항\n5. 제33조에 따른 고령친화산업복합단지의 지정에 관한 사항\n6. 제77조에 따른 전북첨단과학기술단지의 조성에 관한 사항\n7. 특별지방행정기관의 이관과 그에 따른 조치에 관한 사항\n8. 제1호부터 제7호까지의 사항과 관련하여 도지사와 관계 중앙행정기관의 장과의 협의ㆍ조정에 관한 사항\n9. 그 밖에 지원위원회의 위원장, 도지사 또는 도교육감(「지방교육자치에 관한 법률」 제2조에 따른 교육ㆍ학예에 관한 사항으로 한정한다)이 필요하다고 인정하여 지원위원회에 부의하는 사항"⟩

/-- 제12조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .jeonbuk :=
  ⟨"실무위원회", "제12조제4항", .required, "지원위원회에서 심의할 안건에 대하여 검토하고 지원위원회로부터 위임받은 사항을 처리하기 위하여 실무위원회를 둔다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«글로벌생명경제도시 종합계획심의회» : Institution .jeonbuk :=
  ⟨"글로벌생명경제도시 종합계획심의회", "제17조제1항", .required, "종합계획에 관한 다음 각 호의 사항을 심의하기 위하여 전북자치도에 글로벌생명경제도시 종합계획심의회(이하 “종합계획심의회”라 한다)를 둔다.\n1. 종합계획 수립에 필요한 목표ㆍ지침과 기준에 관한 사항\n2. 종합계획의 종합적 조정에 관한 사항\n3. 종합계획에 대한 주민의견 반영과 주민참여에 관한 사항\n4. 개발이익의 지역 환원에 관한 사항\n5. 종합계획의 평가에 관한 사항\n6. 제50조에 따른 친환경 산악관광진흥지구의 지정ㆍ변경 및 해제에 관한 사항\n7. 제73조 및 제74조에 따른 전북자치도투자진흥지구의 지정 및 해제에 관한 사항\n8. 그 밖에 도조례로 정하는 사항"⟩

/-- 제36조제1항. 설치 선언. -/
def «설치».«고령친화산업진흥재단» : Institution .jeonbuk :=
  ⟨"고령친화산업진흥재단", "제36조제1항", .optional, "도지사는 고령친화산업진흥재단(이하 “재단”이라 한다)을 설립할 수 있다."⟩

/-- 제36조제5항. 설치 선언. -/
def «설치».«연구개발지원센터» : Institution .jeonbuk :=
  ⟨"연구개발지원센터", "제36조제5항", .optional, "재단은 제4항의 업무를 수행하기 위하여 도조례로 정하는 바에 따라 고령친화산업 연구개발지원센터를 둘 수 있다."⟩

/-- 제43조제2항. 설치 선언. -/
def «설치».«지원센터» : Institution .jeonbuk :=
  ⟨"지원센터", "제43조제2항", .optional, "도지사는 전북자치도의 문화산업을 진흥하기 위하여 다음 각 호의 사업을 추진하는 지원센터를 설치ㆍ운영할 수 있다.\n1. 문화산업진흥 및 기업유치, 입주지원을 위하여 필요한 정보의 수집 및 제공\n2. 문화산업진흥지구에 입주한 기업의 각종 지원\n3. 문화산업과 신기술을 접목한 각종 사업의 진흥\n4. 그 밖에 문화산업진흥에 필요한 각종 사업"⟩

/-- 제61조제3항. 설치 선언. -/
def «설치».«산림복지심의위원회» : Institution .jeonbuk :=
  ⟨"산림복지심의위원회", "제61조제3항", .required, "제2항에 따라 도지사에게 이양된 사무의 처리를 위하여 도지사 소속으로 다음 각 호의 사항을 심의하는 산림복지심의위원회를 둔다. 이 경우 산림복지심의위원회의 구성 및 운영은 「산림복지 진흥에 관한 법률」을 준용한다.\n1. 산림복지지구 지정 및 지정해제\n2. 산림복지단지 조성계획 및 실시계획의 승인"⟩

/-- 제78조제1항. 설치 선언. -/
def «설치».«정보통신창업지원센터» : Institution .jeonbuk :=
  ⟨"정보통신창업지원센터", "제78조제1항", .optional, "도지사는 혁신역량과 성장 가능성이 있는 정보통신기업 등의 창업을 촉진하기 위하여 전북자치도 내에 정보통신창업지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제94조제3항. 설치 선언. -/
def «설치».«자연경관심의위원회» : Institution .jeonbuk :=
  ⟨"자연경관심의위원회", "제94조제3항", .required, "제1항에 따른 협의를 요청받은 경우 이에 관한 전문적이고 효율적인 검토ㆍ심의를 위하여 도조례로 정하는 바에 따라 전북자치도에 자연경관심의위원회를 둔다."⟩

/-- 제109조제2항. 설치 선언. -/
def «설치».«사회협약위원회» : Institution .jeonbuk :=
  ⟨"사회협약위원회", "제109조제2항", .optional, "도지사는 제1항에 따른 분야별 사회협약의 체결과 관련된 다음 각 호의 사항에 대한 의견을 듣기 위하여 도조례로 정하는 바에 따라 사회협약위원회를 구성ㆍ운영할 수 있다.\n1. 직능별 사회협약 체결에 관한 사항\n2. 주민의 권익증진과 사회적 갈등의 해결을 위한 사항\n3. 그 밖에 도지사 또는 사회협약위원회의 위원장이 필요하다고 인정하여 회의에 부치는 사항"⟩

/-- 제117조제1항. 설치 선언. -/
def «설치».«감사위원회» : Institution .jeonbuk :=
  ⟨"감사위원회", "제117조제1항", .required, "「지방자치법」 제190조(「지방교육자치에 관한 법률」 제3조에 따라 준용되는 경우를 포함한다) 및 「지방공무원법」 제81조에도 불구하고 감사대상 기관 및 그 기관에 속한 자의 제반 업무와 활동 등을 조사ㆍ점검ㆍ확인ㆍ분석ㆍ검증하고 제121조에 따라 그 결과를 처리하는 행위(이하 “자치감사”라 한다)를 수행하기 위하여 도지사 소속으로 감사위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조제1항. 복합단지 진흥계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제2항. 전북특별자치도 지원위원회의 설치 등 중 ‘25명 이상 35명 이하’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≥ 25 ∧ people ≤ 35

/-- 제12조제5항. 전북특별자치도 지원위원회의 설치 등 중 ‘30명 이내’. -/
abbrev bound12p5 (people : Nat) : Prop :=
  people ≤ 30

/-- 제12조의2제1항. 법률안 의견 제출 및 입법 반영 중 ‘3분의 2 이상’. -/
abbrev ratio12s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제12조의2제4항. 법률안 의견 제출 및 입법 반영 중 ‘7일 이내’. -/
abbrev bound12s2p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제14조제4항. 규제자유화의 추진 중 ‘5년 이내’. -/
abbrev bound14p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제2항. 글로벌생명경제도시 종합계획심의회 중 ‘20명 이내’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제18조제1항. 농생명산업 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle18p1 (years : Nat) : Prop :=
  years = 5

/-- 제34조제1항. 복합단지 진흥계획의 수립 중 ‘5년마다’. -/
abbrev cycle34p1 (years : Nat) : Prop :=
  years = 5

/-- 제34조제2항. 복합단지 진흥계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems34p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제36조제3항. 고령친화산업진흥재단의 설립 및 지원 중 각 호의 결합(모두). -/
abbrev allItems36p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제40조제1항. 대체부품인증기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제1항. 대체부품인증기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound40p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제41조의2제1항. 자동차 임시운행허가 특례 중 ‘40일 이내’. -/
abbrev bound41s2p1 (days : Nat) : Prop :=
  days ≤ 40

/-- 제50조제4항. 친환경 산악관광진흥지구 지정 중 ‘14일 이상’. -/
abbrev bound50p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제51조제2항. 산악관광진흥지구개발계획 중 각 호의 결합(모두). -/
abbrev allItems51p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제53조제1항. 산악관광사업 시행자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제54조제1항. 사업시행자의 지정 취소 및 대체지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제1항제2호. 사업시행자의 지정 취소 및 대체지정 등 중 ‘1년 이내’. -/
abbrev bound54p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조제2항. 산악관광사업 실시계획의 수립ㆍ승인 등 중 각 호의 결합(모두). -/
abbrev allItems55p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제55조제4항. 산악관광사업 실시계획의 수립ㆍ승인 등 중 ‘14일 이상’. -/
abbrev bound55p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제55조제5항. 산악관광사업 실시계획의 수립ㆍ승인 등 중 ‘2년 이내’. -/
abbrev bound55p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제57조제2항. 산악관광진흥지구 내 「산지관리법」 등 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제4항. 산악관광진흥지구 내 「산지관리법」 등 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조제1항. 산림문화ㆍ휴양ㆍ복지 특례 중 ‘1회 이상’. -/
abbrev bound61p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제61조제2항. 산림문화ㆍ휴양ㆍ복지 특례 중 ‘1회 이상’. -/
abbrev bound61p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제67조제2항. 대학 학생정원에 관한 특례 중 ‘매년’의 주기. -/
abbrev annual67p2 (years : Nat) : Prop :=
  years = 1

/-- 제72조제1항. 부동산간접투자 활성화 등 금융 특례 중 각 호의 결합(모두). -/
abbrev allItems72p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제72조제1항제1호. 부동산간접투자 활성화 등 금융 특례 중 ‘100분의 50 이상’. -/
abbrev ratio72p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제75조. 연구산업진흥단지 지정 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조제1항제2호. 연구개발특구의 변경 특례 중 ‘100분의 10 미만’. -/
abbrev ratio76p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 10 * base

/-- 제106조. 주민투표 특례 중 ‘30분의 1 이상’. -/
abbrev ratio106 (part base : Nat) : Prop :=
  0 < base ∧ 30 * part ≥ 1 * base

/-- 제106조. 주민투표 특례 중 ‘5분의 1 이하’. -/
abbrev ratio106n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≤ 1 * base

/-- 제117조제3항. 감사위원회의 설치 및 직무 등 중 ‘7명 이내’. -/
abbrev bound117p3 (people : Nat) : Prop :=
  people ≤ 7

/-- 제121조제1항. 자치감사 결과의 처리 등 중 ‘60일 이내’. -/
abbrev bound121p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제122조제1항. 징계ㆍ문책 사유의 시효정지 등 중 ‘10일 이내’. -/
abbrev bound122p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제123조제2항. 비밀유지 및 신분보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem123p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제123조제3항. 비밀유지 및 신분보장 등 중 ‘3분의 2 이상’. -/
abbrev ratio123p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제125조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem125 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제126조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem126p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제130조. 감사위원회에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem130 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제130조. 감사위원회에 관한 벌칙 중 ‘1년 이하’. -/
abbrev bound130 (years : Nat) : Prop :=
  years ≤ 1

/-- 제130조. 감사위원회에 관한 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount130 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제131조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount131p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제131조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem131p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제131조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount131p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제131조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount131p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Jeonbuk
