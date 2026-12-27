import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법 -/

namespace KoreanLaw.Jeju

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«국제자유도시» : LegalTerm .jeju :=
  ⟨"국제자유도시", "제2조", "이 법에서 “국제자유도시”란 사람ㆍ상품ㆍ자본의 국제적 이동과 기업활동의 편의가 최대한 보장되도록 규제의 완화 및 국제적 기준이 적용되는 지역적 단위를 말한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«제주특별자치도 지원위원회» : Institution .jeju :=
  ⟨"제주특별자치도 지원위원회", "제17조제1항", .required, "제주자치도가 이 법의 목적을 달성할 수 있도록 제주자치도의 성과목표와 평가 및 국제자유도시의 조성에 관한 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 제주특별자치도 지원위원회(이하 “지원위원회”라 한다)를 둔다.\n1. 제주자치도의 조직ㆍ운영에 관한 기본계획의 수립 및 시행에 관한 사항\n2. 제주자치도의 행정 및 재정자주권 제고와 제4조제3항에 따른 행정적ㆍ재정적 우대 부여 방안 마련에 관한 사항\n3. 제5조제3항에 따른 협약 체결과 그 평가결과의 활용에 관한 사항\n4. 제19조에 따라 제출된 법률안 의견의 검토 등에 관한 사항\n5. 제20조에 따른 중앙행정기관 권한의 단계적 이양에 관한 사항\n6. 특별지방행정기관의 이관과 그에 따른 조치에 관한 사항\n7. 제주첨단과학기술단지의 지정ㆍ해제 및 개발에 관한 사항\n8. 제166조에 따른 제주국제자유도시 개발센터(이하 “개발센터”라 한다)의 사업추진과 발전방안, 개발센터와 지방자치단체 간 업무조정 등에 관한 사항\n9. 제주자치도의 행정규제자유화의 추진에 관한 사항\n10. 외국교육기관 및 외국의료기관의 유치와 설립 지원에 관한 사항\n11. 국제적 교육환경 조성에 관한 사항\n12. 제주자치도의 경관 관리에 관한 사항\n13. 제1호부터 제12호까지의 사항과 관련하여 도지사와 관계 중앙행정기관의 장과의 협의ㆍ조정에 관한 사항\n14. 그 밖에 지원위원회의 위원장 또는 도지사가 필요하다고 인정하여 회의에 부치는 사항"⟩

/-- 제17조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .jeju :=
  ⟨"실무위원회", "제17조제4항", .required, "지원위원회에서 심의할 안건을 검토하고 지원위원회로부터 위임받은 사항을 처리하기 위하여 실무위원회를 둔다."⟩

/-- 제38조제1항. 설치 선언. -/
def «설치».«도의회의원 선거구 획정위원회» : Institution .jeju :=
  ⟨"도의회의원 선거구 획정위원회", "제38조제1항", .required, "도의회의원 지역선거구의 공정한 획정을 위하여 제주자치도에 도의회의원 선거구 획정위원회를 둔다."⟩

/-- 제40조제2항. 설치 선언. -/
def «설치».«의정비심의위원회» : Institution .jeju :=
  ⟨"의정비심의위원회", "제40조제2항", .required, "제1항에 따른 비용의 종류와 지급기준을 심의ㆍ의결하기 위하여 도지사 소속으로 의정비심의위원회를 둔다."⟩

/-- 제43조제2항. 설치 선언. -/
def «설치».«특별위원회_제43조제2항» : Institution .jeju :=
  ⟨"특별위원회", "제43조제2항", .required, "도의회는 제1항에 따라 도지사가 인사청문의 실시를 요청한 사람에 대하여 인사청문을 실시하기 위하여 인사청문 특별위원회를 둔다."⟩

/-- 제43조제3항. 설치 선언. -/
def «설치».«특별위원회_제43조제3항» : Institution .jeju :=
  ⟨"특별위원회", "제43조제3항", .required, "도의회는 제131조제5항에 따라 감사위원회의 위원장에 대한 임명동의안을 심사하기 위하여 인사청문 특별위원회를 둔다."⟩

/-- 제45조제1항. 설치 선언. -/
def «설치».«주민자치센터» : Institution .jeju :=
  ⟨"주민자치센터", "제45조제1항", .required, "읍ㆍ면ㆍ동에는 다음 각 호의 사항을 처리하기 위하여 주민자치센터를 설치한다.\n1. 주민의 편의와 복지 증진에 관한 사항\n2. 주민자치의 강화에 관한 사항\n3. 지역공동체의 형성에 관한 사항"⟩

/-- 제45조제2항. 설치 선언. -/
def «설치».«주민자치위원회» : Institution .jeju :=
  ⟨"주민자치위원회", "제45조제2항", .optional, "주민자치센터의 운영에 관한 사항을 심의하기 위하여 주민자치센터 관할구역별로 주민자치위원회를 둘 수 있다. 이 경우 주민자치위원회에는 각계각층의 주민대표가 고르게 참여하여야 한다."⟩

/-- 제47조제2항. 설치 선언. -/
def «설치».«인사위원회» : Institution .jeju :=
  ⟨"인사위원회", "제47조제2항", .optional, "「지방공무원법」 제7조제1항에도 불구하고 도조례로 정하는 바에 따라 행정시에 인사위원회(이하 “행정시인사위원회”라 한다)를, 교육지원청에 인사위원회(이하 “교육지원청인사위원회”라 한다)를 각각 둘 수 있다."⟩

/-- 제50조제2항. 정의 선언. -/
def «정의».«성과목표» : LegalTerm .jeju :=
  ⟨"성과목표", "제50조제2항", "제1항에서 “성과목표”란 평가대상기간이 끝날 때에 해당 공무원의 업무에 대한 근무실적과 성과 등이 도달되어야 하는 바람직한 상태를 말하고, “평가지표”란 성과목표의 달성 여부를 측정하기 위한 지표를 말한다."⟩

/-- 제80조제1항. 설치 선언. -/
def «설치».«교육지원청» : Institution .jeju :=
  ⟨"교육지원청", "제80조제1항", .required, "「지방교육자치에 관한 법률」 제34조제1항에도 불구하고 제주자치도의 교육ㆍ학예에 관한 사무를 분장하기 위하여 각 행정시를 관할구역으로 하는 교육지원청을 둔다."⟩

/-- 제108조제1항. 설치 선언. -/
def «설치».«자치경찰공무원 인사위원회» : Institution .jeju :=
  ⟨"자치경찰공무원 인사위원회", "제108조제1항", .required, "자치경찰공무원의 인사에 관한 사항을 심의ㆍ의결하기 위하여 자치경찰공무원 인사위원회(이하 “자치경찰인사위원회”라 한다)를 둔다."⟩

/-- 제131조제1항. 설치 선언. -/
def «설치».«감사위원회» : Institution .jeju :=
  ⟨"감사위원회", "제131조제1항", .required, "「지방자치법」 제190조(「지방교육자치에 관한 법률」 제3조에 따라 준용되는 경우를 포함한다) 및 「지방공무원법」 제81조에도 불구하고 제주특별자치도와 그 소속기관 등 도조례로 정하는 기관(이하 “감사대상기관”이라 한다) 및 그 기관에 속한 사람의 모든 업무와 활동 등을 조사ㆍ점검ㆍ확인ㆍ분석ㆍ검증하고 이 법 제135조에 따라 그 결과를 처리하는 사무(이하 “자치감사”라 한다)를 수행하기 위하여 도지사 소속으로 감사위원회(이하 “감사위원회”라 한다)를 둔다."⟩

/-- 제143조제3항. 설치 선언. -/
def «설치».«민자유치위원회» : Institution .jeju :=
  ⟨"민자유치위원회", "제143조제3항", .required, "제1항에 따른 민자유치추진계획을 심의하고 민자유치 활동을 지원하기 위하여 제주자치도에 민자유치위원회를 두며, 도지사 소속으로 민자유치지원본부를 설치한다."⟩

/-- 제143조제3항. 설치 선언. -/
def «설치».«민자유치지원본부» : Institution .jeju :=
  ⟨"민자유치지원본부", "제143조제3항", .required, "제1항에 따른 민자유치추진계획을 심의하고 민자유치 활동을 지원하기 위하여 제주자치도에 민자유치위원회를 두며, 도지사 소속으로 민자유치지원본부를 설치한다."⟩

/-- 제166조. 설치 선언. -/
def «설치».«개발센터» : Institution .jeju :=
  ⟨"개발센터", "제166조", .required, "국제자유도시 개발사업의 효율적 추진을 위하여 제주국제자유도시 개발센터를 설립한다."⟩

/-- 제263조제1항. 설치 선언. -/
def «설치».«등록취소심의위원회» : Institution .jeju :=
  ⟨"등록취소심의위원회", "제263조제1항", .required, "「뉴스통신 진흥에 관한 법률」 제8조제1항ㆍ제2항, 제9조제5항, 제9조의3제1항ㆍ제2항ㆍ제5항ㆍ제7항, 제9조의5제1항ㆍ제2항 및 제37조제2항(이양된 권한에 따른 과태료의 부과ㆍ징수에 한정한다)에 따른 문화체육관광부장관의 권한은 도지사의 권한으로 하며, 같은 법 제9조의4제1항에도 불구하고 도지사 소속으로 등록취소심의위원회를 둔다."⟩

/-- 제273조제3항. 설치 선언. -/
def «설치».«육성위원회» : Institution .jeju :=
  ⟨"육성위원회", "제273조제3항", .required, "친환경농업계획과 친환경농업에 관한 주요사항 등을 심의하기 위하여 도지사 소속으로 친환경농업 육성위원회를 둔다."⟩

/-- 제306조제3항. 설치 선언. -/
def «설치».«심의위원회_제306조제3항» : Institution .jeju :=
  ⟨"심의위원회", "제306조제3항", .required, "제307조에 따른 의료기관의 허가와 보건의료 발전계획의 수립 등에 관한 사항을 심의하기 위하여 도지사 소속으로 보건의료정책 심의위원회를 둔다."⟩

/-- 제351조의2제3항. 설치 선언. -/
def «설치».«환경자원총량관리위원회» : Institution .jeju :=
  ⟨"환경자원총량관리위원회", "제351조의2제3항", .required, "제1항에 따른 환경자원총량의 설정, 환경자원총량유지ㆍ관리계획의 수립ㆍ시행 및 제2항에 따른 환경자원 등급 분류에 관한 사항을 심의하기 위하여 도지사 소속으로 환경자원총량관리위원회를 둔다."⟩

/-- 제364조제2항. 설치 선언. -/
def «설치».«심의위원회_제364조제2항» : Institution .jeju :=
  ⟨"심의위원회", "제364조제2항", .required, "도지사는 제1항에 따른 협의를 위하여 제출한 평가서를 검토할 때 제1항 단서에 따른 기후에너지환경부장관의 의견을 듣는 사업 외의 사업에 대해서는 환경영향평가전문기관의 의견을 들어야 하며, 그 심의를 위하여 제주자치도 환경영향평가 심의위원회(이하 “평가심의위원회”라 한다)를 둔다."⟩

/-- 제385조. 설치 선언. -/
def «설치».«통합물관리위원회» : Institution .jeju :=
  ⟨"통합물관리위원회", "제385조", .required, "도지사는 다음 각 호의 어느 하나에 해당하는 사항에 대한 자문을 하기 위하여 통합물관리위원회를 두되, 통합물관리위원회의 구성과 운영 등에 필요한 사항은 도조례로 정한다.\n1. 지하수의 기초조사와 통합물관리기본계획의 수립ㆍ변경에 관한 사항\n1의2. 제주자치도의 물관리 관련 각종 계획이 통합물관리기본계획과 부합하는지에 관한 사항\n2. 제379조제3항에 따른 지하수영향조사서 또는 「먹는물관리법」 제13조에 따른 환경영향조사서의 심사\n3. 제382조에 따른 지하수자원 특별관리구역의 지정과 변경에 관한 사항\n4. 제388조에 따른 지하수관리특별회계의 운용에 관한 사항\n5. 제389조제1항에 따른 농업용수종합계획의 수립에 관한 사항\n6. 그 밖에 지하수와 대체 수자원의 개발ㆍ이용 및 보전ㆍ관리에 관한 사항"⟩

/-- 제427조의2제2항. 설치 선언. -/
def «설치».«수급조절위원회» : Institution .jeju :=
  ⟨"수급조절위원회", "제427조의2제2항", .required, "제1항의 수급조절계획을 심의하기 위하여 도지사 소속으로 자동차대여사업 수급조절위원회(이하 이 조에서 “수급조절위원회”라 한다)를 둔다."⟩

/-- 제435조제1항. 설치 선언. -/
def «설치».«교통시설 심의위원회» : Institution .jeju :=
  ⟨"교통시설 심의위원회", "제435조제1항", .required, "안전하고 원활한 교통을 확보하기 위하여 도지사 소속으로 제주자치도 교통시설 심의위원회(이하 이 조에서 “교통시설심의위원회”라 한다)를 둔다."⟩

/-- 제458조제2항. 설치 선언. -/
def «설치».«사회협약위원회» : Institution .jeju :=
  ⟨"사회협약위원회", "제458조제2항", .optional, "도지사는 제1항에 따른 분야별 사회협약의 체결과 관련된 다음 각 호의 사항에 대한 의견을 듣기 위하여 도조례로 정하는 바에 따라 사회협약위원회를 구성ㆍ운영할 수 있다.\n1. 직능별 사회협약 체결에 관한 사항\n2. 주민의 권익증진과 사회적 갈등의 해결을 위한 사항\n3. 그 밖에 도지사 또는 사회협약위원회의 위원장이 필요하다고 인정하여 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제168조제1항. 개발센터의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제180조. 개발센터 이외의 자가 제주국제자유도시 개발센터 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제257조제1항. 향토문화예술의 진흥. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조. 행정시장의 퇴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 제주특별자치도 지원위원회의 설치 등 중 ‘35명 이내’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≤ 35

/-- 제17조제5항. 제주특별자치도 지원위원회의 설치 등 중 ‘30명 이내’. -/
abbrev bound17p5 (people : Nat) : Prop :=
  people ≤ 30

/-- 제19조제1항. 법률안 의견 제출 및 입법반영 중 ‘3분의 2 이상’. -/
abbrev ratio19p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제19조제4항. 법률안 의견 제출 및 입법반영 중 ‘7일 이내’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제20조제2항. 중앙행정기관 권한의 단계적 이양 중 각 호의 결합(모두). -/
abbrev allItems20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제22조제4항. 규제자유화의 추진 중 ‘5년 이내’. -/
abbrev bound22p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조제2항. 주민투표에 관한 특례 중 ‘50분의 1 이상’. -/
abbrev ratio28p2 (part base : Nat) : Prop :=
  0 < base ∧ 50 * part ≥ 1 * base

/-- 제28조제2항. 주민투표에 관한 특례 중 ‘5분의 1 이하’. -/
abbrev ratio28p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≤ 1 * base

/-- 제31조제1항. 주민소환투표의 대상 및 청구에 관한 특례 중 ‘100분의 10 이상’. -/
abbrev ratio31p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제31조제2항. 주민소환투표의 대상 및 청구에 관한 특례 중 ‘2분의 1 이상’. -/
abbrev ratio31p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제31조제2항. 주민소환투표의 대상 및 청구에 관한 특례 중 ‘100분의 1 이상’. -/
abbrev ratio31p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제31조제2항. 주민소환투표의 대상 및 청구에 관한 특례 중 ‘100분의 1 이상’. -/
abbrev ratio31p2n3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제31조제4항. 주민소환투표의 대상 및 청구에 관한 특례 중 ‘2분의 1 이상’. -/
abbrev ratio31p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제31조제4항. 주민소환투표의 대상 및 청구에 관한 특례 중 ‘100분의 1 이상’. -/
abbrev ratio31p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제31조제4항. 주민소환투표의 대상 및 청구에 관한 특례 중 ‘100분의 1 이상’. -/
abbrev ratio31p4n3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제36조제1항. 도의회의원의 정수에 관한 특례 중 ‘45명 이내’. -/
abbrev bound36p1 (people : Nat) : Prop :=
  people ≤ 45

/-- 제36조제2항. 도의회의원의 정수에 관한 특례 중 ‘100분의 25 이상’. -/
abbrev ratio36p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 25 * base

/-- 제50조제3항. 직무성과계약제 중 ‘3개월 미만’. -/
abbrev bound50p3 (months : Nat) : Prop :=
  months < 3

/-- 제52조제1항. 적격심사제 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항제2호. 적격심사제 중 ‘2년 이상’. -/
abbrev bound52p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제52조제1항제2호. 적격심사제 중 ‘3년 이상’. -/
abbrev bound52p1i2n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제52조제2항. 적격심사제 중 ‘6개월 이내’. -/
abbrev bound52p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제52조제2항. 적격심사제 중 ‘3개월 이내’. -/
abbrev bound52p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제55조제2항. 특별승급에 관한 특례 중 ‘매년’의 주기. -/
abbrev annual55p2 (years : Nat) : Prop :=
  years = 1

/-- 제60조. 분야별 보직관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조제2항. 도교육감의 피선거자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조제2항. 도교육감의 피선거자격 중 ‘5년 이상’. -/
abbrev bound75p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제75조제2항. 도교육감의 피선거자격 중 ‘5년 이상’. -/
abbrev bound75p2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제76조. 도교육감의 퇴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem76 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조. 지방채 등의 발행에 관한 특례 중 ‘3분의 2 이상’. -/
abbrev ratio85 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제89조제3항. 자치경찰단장의 임명 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제89조제3항제4호. 자치경찰단장의 임명 중 ‘5년 이상’. -/
abbrev bound89p3i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제92조제1항. 자치경찰 활동의 목표 설정 및 평가 중 ‘매년’의 주기. -/
abbrev annual92p1 (years : Nat) : Prop :=
  years = 1

/-- 제92조제2항. 자치경찰 활동의 목표 설정 및 평가 중 ‘매년’의 주기. -/
abbrev annual92p2 (years : Nat) : Prop :=
  years = 1

/-- 제102조. 조례 및 규칙 등의 통보 중 ‘10일 이내’. -/
abbrev bound102 (days : Nat) : Prop :=
  days ≤ 10

/-- 제110조제2항. 신규임용 중 각 호의 결합(어느 하나). -/
abbrev anyItem110p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제110조제2항제2호. 신규임용 중 ‘2년 이내’. -/
abbrev bound110p2i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제110조제2항제4호. 신규임용 중 ‘5년 이상’. -/
abbrev bound110p2i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제111조제2항. 국가경찰공무원과 자치경찰공무원 간의 인사교류 등 중 ‘매년’의 주기. -/
abbrev annual111p2 (years : Nat) : Prop :=
  years = 1

/-- 제116조제1항. 직권면직 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제123조제5항. 세율 조정에 관한 특례 중 ‘500원 미만’(원 단위). -/
abbrev amount123p5 (won : Nat) : Prop :=
  won < 500

/-- 제126조. 지방채 등의 발행 특례 중 ‘3분의 2 이상’. -/
abbrev ratio126 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제129조제2항. 지방공기업의 관리에 관한 특례 중 ‘100분의 25 이내’. -/
abbrev ratio129p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 25 * base

/-- 제129조제2항제1호. 지방공기업의 관리에 관한 특례 중 ‘1년 이상’. -/
abbrev bound129p2i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제129조제2항제2호. 지방공기업의 관리에 관한 특례 중 ‘100분의 10 이상’. -/
abbrev ratio129p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제131조제2항. 감사위원회의 설치 및 직무 등 중 ‘7명 이내’. -/
abbrev bound131p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제134조제3항. 자치감사계획 등 중 ‘2주 이내’. -/
abbrev bound134p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제135조제1항. 자치감사결과의 처리 등 중 ‘60일 이내’. -/
abbrev bound135p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제136조제1항. 징계ㆍ문책사유의 시효정지 등 중 ‘10일 이내’. -/
abbrev bound136p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제137조제2항. 비밀유지 및 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem137p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제137조제3항. 비밀유지 및 신분보장 중 ‘3분의 2 이상’. -/
abbrev ratio137p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제139조제5항. 감사 등에 관한 특례 중 ‘60일 이내’. -/
abbrev bound139p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제144조제2항. 제주국제자유도시 종합계획 심의회 중 ‘23명 이내’. -/
abbrev bound144p2 (people : Nat) : Prop :=
  people ≤ 23

/-- 제146조제2항. 사업시행예정자 지정 중 ‘2년 이내’. -/
abbrev bound146p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제147조제7항. 개발사업의 시행승인 등 중 ‘1년 이내’. -/
abbrev bound147p7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제148조제3항. 인ㆍ허가 등의 의제 중 ‘30일 이내’. -/
abbrev bound148p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제151조제1항. 제한적 토지수용 중 각 호의 결합(어느 하나). -/
abbrev anyItem151p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제151조제1항. 제한적 토지수용 중 ‘3분의 2 이상’. -/
abbrev ratio151p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제151조제1항. 제한적 토지수용 중 ‘2분의 1 이상’. -/
abbrev ratio151p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제158조제1항. 특별개발우대사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem158p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제158조제1항제1호. 특별개발우대사업 중 ‘100분의 50 이상’. -/
abbrev ratio158p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제158조제1항제1호. 특별개발우대사업 중 ‘100분의 80 이상’. -/
abbrev ratio158p1i1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제162조제1항. 제주투자진흥지구의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem162p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제163조의2제1항. 투자진흥지구의 지정 해지 중 각 호의 결합(모두). -/
abbrev allItems163s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제165조제2항. 국유재산ㆍ공유재산의 임대 및 매각의 특례 중 ‘50년 이내’. -/
abbrev bound165p2 (years : Nat) : Prop :=
  years ≤ 50

/-- 제169조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems169p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제172조제1항. 임원 중 ‘11명 이내’. -/
abbrev bound172p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제172조제1항. 임원 중 ‘2분의 1 미만’. -/
abbrev ratio172p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part < 1 * base

/-- 제176조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem176 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제187조. 결산보고 중 ‘2개월 이내’. -/
abbrev bound187 (months : Nat) : Prop :=
  months ≤ 2

/-- 제198조제4항. 체류지역 확대 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem198p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제235조제4항. 세계평화의 섬의 지정 중 ‘10년 이내’. -/
abbrev bound235p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제236조제2항. 민군복합형 관광미항 관련 지역발전계획 수립 중 각 호의 결합(모두). -/
abbrev allItems236p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제243조제1항. 외국인투자의 촉진을 위한 「관광진흥법」 적용의 특례 중 각 호의 결합(모두). -/
abbrev allItems243p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제243조제5항. 외국인투자의 촉진을 위한 「관광진흥법」 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem243p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제248조. 제주관광진흥기금 운용계획안의 수립 중 ‘매년’의 주기. -/
abbrev annual248 (years : Nat) : Prop :=
  years = 1

/-- 제251조제5항. 휴양펜션업의 등록 등 중 ‘1개월 이내’. -/
abbrev bound251p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제251조제6항. 휴양펜션업의 등록 등 중 ‘15일 이내’. -/
abbrev bound251p6 (days : Nat) : Prop :=
  days ≤ 15

/-- 제251조제9항. 휴양펜션업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem251p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제251조제9항. 휴양펜션업의 등록 등 중 ‘6개월 이내’. -/
abbrev bound251p9 (months : Nat) : Prop :=
  months ≤ 6

/-- 제257조제1항. 향토문화예술의 진흥 중 ‘5년마다’. -/
abbrev cycle257p1 (years : Nat) : Prop :=
  years = 5

/-- 제257조제2항. 향토문화예술의 진흥 중 각 호의 결합(모두). -/
abbrev allItems257p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제267조제2항. 농업ㆍ임업ㆍ축산업ㆍ수산업 및 식품산업의 진흥 중 각 호의 결합(모두). -/
abbrev allItems267p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제273조제1항. 친환경농업 육성계획 등에 관한 특례 중 ‘5년마다’. -/
abbrev cycle273p1 (years : Nat) : Prop :=
  years = 5

/-- 제304조제3항. 풍력자원의 공공적 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem304p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제306조제1항. 보건의료 발전계획의 수립 등 중 ‘4년마다’. -/
abbrev cycle306p1 (years : Nat) : Prop :=
  years = 4

/-- 제306조제1항. 보건의료 발전계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual306p1 (years : Nat) : Prop :=
  years = 1

/-- 제351조의3제2항. 세계환경중심도시 조성 중 ‘10년마다’. -/
abbrev cycle351s3p2 (years : Nat) : Prop :=
  years = 10

/-- 제351조의3제3항. 세계환경중심도시 조성 중 각 호의 결합(모두). -/
abbrev allItems351s3p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제355조제1항. 절대보전지역 중 각 호의 결합(어느 하나). -/
abbrev anyItem355p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제356조제1항. 상대보전지역 중 각 호의 결합(어느 하나). -/
abbrev anyItem356p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제358조제2항. 관리보전지역에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem358p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제358조제2항제1호. 관리보전지역에서의 행위제한 중 ‘2배 이하’. -/
abbrev bound358p2i1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제358조의2제1항. 원상회복 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem358s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제362조제1항. 토지의 매수청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem362p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제362조제4항. 토지의 매수청구 등 중 ‘10년 이내’. -/
abbrev bound362p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제362조제7항. 토지의 매수청구 등 중 ‘4년 이내’. -/
abbrev bound362p7 (years : Nat) : Prop :=
  years ≤ 4

/-- 제379조제1항. 지하수개발ㆍ이용허가 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem379p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제380조제1항. 지하수개발ㆍ이용허가의 제한 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem380p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제380조제1항제3호. 지하수개발ㆍ이용허가의 제한 및 취소 중 ‘100분의 98 이상’. -/
abbrev ratio380p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 98 * base

/-- 제380조제2항. 지하수개발ㆍ이용허가의 제한 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem380p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제380조제3항. 지하수개발ㆍ이용허가의 제한 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem380p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제381조제1항. 지하수 취수량 제한 및 이용중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem381p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제381조제3항. 지하수 취수량 제한 및 이용중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem381p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제381조제3항제2호. 지하수 취수량 제한 및 이용중지 등 중 ‘6개월 이상’. -/
abbrev bound381p3i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제382조제1항. 지하수자원 특별관리구역의 지정 및 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem382p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제384조제1항. 지하수 관측망의 설치ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem384p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제385조. 통합물관리위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem385 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제387조제1항. 지하수원수대금의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem387p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제387조제2항. 지하수원수대금의 부과ㆍ징수 등 중 ‘5배 이내’. -/
abbrev bound387p2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제388조제1항. 지하수관리특별회계의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem388p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제389조제2항. 농업용수종합계획의 수립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem389p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제392조제3항. 온천관리에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem392p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제402조제3항. 산업재해보상보험 등에 관한 특례 중 ‘60세 이상’. -/
abbrev bound402p3 (age : Nat) : Prop :=
  age ≥ 60

/-- 제402조제3항. 산업재해보상보험 등에 관한 특례 중 ‘60세 이상’. -/
abbrev bound402p3n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제405조제4항. 제주지방노동위원회 이관에 따른 특례 중 ‘2명 이상’. -/
abbrev bound405p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제411조제2항. 시설물의 안전 관리 등에 관한 특례 중 ‘30일 이내’. -/
abbrev bound411p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제428조제5항. 자동차 관리에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem428p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제434조제4항. 교통안전 및 시설 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem434p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제435조제2항. 교통시설심의위원회 중 ‘6명 이상 10명 이하’. -/
abbrev bound435p2 (people : Nat) : Prop :=
  people ≥ 6 ∧ people ≤ 10

/-- 제446조. 검사와 자료제출 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem446 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제461조제4항. 개발센터 등에 대한 출연 등 중 ‘2분의 1 이상’. -/
abbrev ratio461p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제462조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem462 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제463조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem463p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제468조제1항. 자치경찰에 관한 벌칙 중 ‘3년 이상’. -/
abbrev bound468p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제468조제1항. 자치경찰에 관한 벌칙 중 ‘7년 이하’. -/
abbrev bound468p1n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제468조제2항. 자치경찰에 관한 벌칙 중 ‘7년 이하’. -/
abbrev bound468p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제469조제1항. 주민소환투표에 관한 벌칙 중 ‘5년 이하’. -/
abbrev bound469p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제469조제2항. 주민소환투표에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem469p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제469조제2항. 주민소환투표에 관한 벌칙 중 ‘5년 이하’. -/
abbrev bound469p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제469조제2항. 주민소환투표에 관한 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount469p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제469조제3항. 주민소환투표에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem469p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제469조제3항. 주민소환투표에 관한 벌칙 중 ‘3년 이하’. -/
abbrev bound469p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제469조제3항. 주민소환투표에 관한 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount469p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제469조제4항. 주민소환투표에 관한 벌칙 중 ‘3년 이하’. -/
abbrev bound469p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제469조제4항. 주민소환투표에 관한 벌칙 중 ‘600만원 이하’(원 단위). -/
abbrev amount469p4 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제469조제5항. 주민소환투표에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem469p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제469조제5항. 주민소환투표에 관한 벌칙 중 ‘2년 이하’. -/
abbrev bound469p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제469조제5항. 주민소환투표에 관한 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount469p5 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제469조제6항. 주민소환투표에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem469p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제469조제6항. 주민소환투표에 관한 벌칙 중 ‘1년 이하’. -/
abbrev bound469p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제469조제6항. 주민소환투표에 관한 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount469p6 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제469조제7항. 주민소환투표에 관한 벌칙 중 ‘1년 이하’. -/
abbrev bound469p7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제469조제7항. 주민소환투표에 관한 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount469p7 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제470조제1항. 출입국관리분야에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem470p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제470조제1항. 출입국관리분야에 관한 벌칙 중 ‘7년 이하’. -/
abbrev bound470p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제470조제1항. 출입국관리분야에 관한 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount470p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제470조제2항. 출입국관리분야에 관한 벌칙 중 ‘5년 이하’. -/
abbrev bound470p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제470조제2항. 출입국관리분야에 관한 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount470p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제470조제3항. 출입국관리분야에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem470p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제470조제3항. 출입국관리분야에 관한 벌칙 중 ‘3년 이하’. -/
abbrev bound470p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제470조제3항. 출입국관리분야에 관한 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount470p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제470조제4항. 출입국관리분야에 관한 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount470p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제470조제5항. 출입국관리분야에 관한 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount470p5 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제471조. 관광분야에 관한 벌칙 중 ‘2년 이하’. -/
abbrev bound471 (years : Nat) : Prop :=
  years ≤ 2

/-- 제471조. 관광분야에 관한 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount471 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제472조제1항. 의료분야에 관한 벌칙 중 ‘5년 이하’. -/
abbrev bound472p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제472조제1항. 의료분야에 관한 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount472p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제472조제2항. 의료분야에 관한 벌칙 중 ‘1년 이하’. -/
abbrev bound472p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제472조제2항. 의료분야에 관한 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount472p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제473조제1항. 환경분야에 관한 벌칙 중 ‘5년 이하’. -/
abbrev bound473p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제473조제1항. 환경분야에 관한 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount473p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제473조제2항. 환경분야에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem473p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제473조제2항. 환경분야에 관한 벌칙 중 ‘2년 이하’. -/
abbrev bound473p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제473조제2항. 환경분야에 관한 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount473p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제474조. 자치감사에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem474 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제474조. 자치감사에 관한 벌칙 중 ‘1년 이하’. -/
abbrev bound474 (years : Nat) : Prop :=
  years ≤ 1

/-- 제474조. 자치감사에 관한 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount474 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제475조제1항. 국제학교에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem475p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제475조제1항. 국제학교에 관한 벌칙 중 ‘3년 이하’. -/
abbrev bound475p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제475조제1항. 국제학교에 관한 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount475p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제475조제2항. 국제학교에 관한 벌칙 중 ‘1년 이하’. -/
abbrev bound475p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제475조제2항. 국제학교에 관한 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount475p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제476조제1항. 그 밖의 벌칙 중 ‘2년 이하’. -/
abbrev bound476p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제476조제1항. 그 밖의 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount476p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제476조제2항. 그 밖의 벌칙 중 ‘2년 이하’. -/
abbrev bound476p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제476조제2항. 그 밖의 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount476p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제476조제3항. 그 밖의 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount476p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제478조. 양벌규정 중 ‘1천만원 이하’(원 단위). -/
abbrev amount478 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제478조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare478 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제480조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem480p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제480조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount480p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제480조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem480p2 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제480조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount480p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제480조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem480p3 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제480조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount480p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제480조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem480p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제480조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount480p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제480조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem480p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제480조제5항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount480p5 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제480조제6항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem480p6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제480조제6항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount480p6 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Jeju
