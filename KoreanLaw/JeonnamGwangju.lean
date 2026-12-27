import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전남광주통합특별시 설치를 위한 특별법 -/

namespace KoreanLaw.JeonnamGwangju

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«광역생활권» : LegalTerm .jeonnamGwangju :=
  ⟨"광역생활권", "제2조", "이 법에서 “광역생활권”이란 전남광주통합특별시(이하 “통합특별시”라 한다) 관할구역 내 둘 이상의 시, 군, 구(구는 자치구를 말한다. 이하 같다)에 걸쳐 주민들이 일상생활에서 함께 이용하는 공간으로서 행정구역의 경계를 넘어 공동의 행정수요가 발생하는 생활 범위를 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«전남광주통합특별시 지원위원회» : Institution .jeonnamGwangju :=
  ⟨"전남광주통합특별시 지원위원회", "제12조제1항", .required, "통합특별시가 이 법의 목적을 달성할 수 있도록 통합특별시의 성과목표와 평가 및 인공지능ㆍ에너지ㆍ문화수도 조성 등에 관한 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 전남광주통합특별시 지원위원회(이하 “지원위원회”라 한다)를 둔다.\n1. 통합특별시의 기본계획의 수립ㆍ시행 및 발전방안에 관한 사항\n2. 통합특별시의 행정 및 재정 자주권 제고와 제4조제4항에 따른 행정적ㆍ재정적 지원에 관한 사항\n3. 제5조제4항에 따른 협약 체결과 그 평가결과의 활용에 관한 사항\n4. 제14조에 따른 규제자유화 추진에 관한 사항\n5. 제15조에 따라 제출된 법률안 의견의 검토 등에 관한 사항\n6. 제16조에 따른 중앙행정기관 권한의 단계적 이양에 관한 사항\n7. 특별지방행정기관 사무의 이관과 그에 따른 조치 등에 관한 사항\n8. 제150조에 따른 기본계획 수립ㆍ변경에 관한 사항\n9. 통합특별시의 교육자치 활성화에 관한 사항\n10. 제1호부터 제9호까지의 사항과 관련하여 통합특별시장, 통합특별시교육감과 관계 중앙행정기관의 장과의 협의ㆍ조정에 관한 사항\n11. 그 밖에 지원위원회의 위원장, 통합특별시장 또는 통합특별시교육감이 필요하다고 인정하여 회의에 부치는 사항"⟩

/-- 제12조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .jeonnamGwangju :=
  ⟨"실무위원회", "제12조제4항", .required, "지원위원회에서 심의할 안건에 대하여 검토하고 지원위원회로부터 위임받은 사항을 처리하기 위하여 실무위원회를 둔다."⟩

/-- 제17조제2항. 설치 선언. -/
def «설치».«전남광주자치분권심의위원회» : Institution .jeonnamGwangju :=
  ⟨"전남광주자치분권심의위원회", "제17조제2항", .required, "제1항에 따라 시ㆍ군ㆍ구로 이양할 사무를 발굴하고 심의하기 위하여 통합특별시장 소속으로 독립적인 전남광주자치분권심의위원회(이하 이 조에서 “위원회”라 한다)를 둔다. 이 경우 위원회는 위원장을 포함하여 20명 이내의 위원으로 구성하되, 민간 전문가와 시ㆍ군ㆍ구의 입장을 대변하는 인사가 과반수 이상 포함되어야 한다."⟩

/-- 제30조제2항. 설치 선언. -/
def «설치».«의정비심의위원회» : Institution .jeonnamGwangju :=
  ⟨"의정비심의위원회", "제30조제2항", .required, "제1항에 따른 비용의 종류와 지급기준을 심의ㆍ의결하기 위하여 통합특별시 소속으로 의정비심의위원회를 둔다."⟩

/-- 제36조제1항. 설치 선언. -/
def «설치».«통합특별시소방본부» : Institution .jeonnamGwangju :=
  ⟨"통합특별시소방본부", "제36조제1항", .required, "「소방기본법」 제2조 및 제3조에도 불구하고 통합특별시의 소방업무를 통합 수행하기 위하여 통합특별시장의 직속기관으로 통합특별시소방본부를 둔다."⟩

/-- 제37조제2항. 설치 선언. -/
def «설치».«특별위원회_제37조제2항» : Institution .jeonnamGwangju :=
  ⟨"특별위원회", "제37조제2항", .required, "통합특별시의회는 제1항에 따라 통합특별시장이 인사청문의 실시를 요청한 사람에 대하여 인사청문을 실시하기 위하여 인사청문 특별위원회를 둔다."⟩

/-- 제37조제3항. 설치 선언. -/
def «설치».«특별위원회_제37조제3항» : Institution .jeonnamGwangju :=
  ⟨"특별위원회", "제37조제3항", .required, "통합특별시의회는 제88조제2항에 따른 감사위원장에 대한 임명동의안을 심사하기 위하여 인사청문 특별위원회를 둔다."⟩

/-- 제77조제4항. 설치 선언. -/
def «설치».«지역교육발전위원회» : Institution .jeonnamGwangju :=
  ⟨"지역교육발전위원회", "제77조제4항", .required, "교육장은 관할 지역의 교육 발전에 관한 사항을 협의하기 위하여 교육장과 시장ㆍ군수ㆍ구청장을 공동 위원장으로 하며, 학교운영위원회 위원, 지역 교육ㆍ산업 전문가, 지역 주민 등을 위원으로 하는 지역교육발전위원회를 구성ㆍ운영한다. 이 경우 지역교육발전위원회의 구성ㆍ운영에 필요한 사항은 통합특별시조례로 정한다."⟩

/-- 제88조제1항. 설치 선언. -/
def «설치».«감사위원회» : Institution .jeonnamGwangju :=
  ⟨"감사위원회", "제88조제1항", .qualified, "「지방자치법」 제190조 및 「지방공무원법」 제81조에도 불구하고 통합특별시와 그 소속기관 등 통합특별시조례로 정하는 기관(이하 “감사대상기관”이라 한다) 및 그 기관에 속한 사람의 모든 업무와 활동 등을 조사ㆍ점검ㆍ확인ㆍ분석ㆍ검증(이하 “자치감사”라 한다)하고 제92조에 따라 그 결과를 처리하는 행위를 수행하기 위하여 통합특별시장 소속으로 감사위원회를 둔다. 다만, 교육ㆍ학예 분야 사무와 기관 및 그 기관에 속한 자에 대한 감사는 통합특별시교육감이 임명한 통합특별시교육청 감사기구의 장이 수행한다."⟩

/-- 제97조제4항. 설치 선언. -/
def «설치».«통합심의위원회» : Institution .jeonnamGwangju :=
  ⟨"통합심의위원회", "제97조제4항", .optional, "통합특별시장은 통합심의를 효율적으로 운영하기 위하여 통합심의위원회를 설치ㆍ운영할 수 있다. 이 경우 통합심의위원회의 위원은 다음 각 호의 사람을 포함한다.\n1. 「경관법」에 따라 통합특별시에 설치된 경관위원회의 위원 중 해당 경관위원회 위원장이 추천하는 1명 이상의 사람\n2. 제3항제4호에 따른 교통영향평가 심의가 필요한 건축물을 심의할 경우 「도시교통정비 촉진법」 제17조제2항 각 호 외의 부분 본문에 따른 교통분야의 관계 전문가\n3. 「건축법」에 따라 통합특별시에 설치된 건축위원회의 위원 중 해당 건축위원회 위원장이 추천하는 1명 이상의 사람"⟩

/-- 제152조제1항. 설치 선언. -/
def «설치».«기본계획심의회» : Institution .jeonnamGwangju :=
  ⟨"기본계획심의회", "제152조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 통합특별시에 기본계획심의회(이하 “기본계획심의회”라 한다)를 둔다.\n1. 기본계획의 수립ㆍ변경 및 폐지에 관한 사항\n2. 기본계획의 종합적 조정에 관한 사항\n3. 기본계획에 대한 주민의견 반영과 주민참여에 관한 사항\n4. 개발이익의 지역 환원에 관한 사항\n5. 기본계획의 평가에 관한 사항\n6. 제164조 및 제165조에 따른 투자진흥지구의 지정 및 해제에 관한 사항\n7. 제277조에 따른 농촌활력촉진특구의 지정ㆍ변경 및 해제에 관한 사항\n8. 제380조에 따른 산림이용진흥지구의 지정ㆍ변경 및 해제에 관한 사항\n9. 그 밖에 통합특별시조례로 정하는 사항"⟩

/-- 제175조제4항. 설치 선언. -/
def «설치».«자연경관심의위원회» : Institution .jeonnamGwangju :=
  ⟨"자연경관심의위원회", "제175조제4항", .required, "통합특별시장은 자연경관영향 협의 등을 위하여 전문적이고 효율적인 검토ㆍ심의를 위하여 통합특별시 자연경관심의위원회를 둔다. 자연경관심의위원회의 구체적인 구성 및 운영에 관하여는 통합특별시조례로 정한다."⟩

/-- 제229조제2항. 설치 선언. -/
def «설치».«심의위원회» : Institution .jeonnamGwangju :=
  ⟨"심의위원회", "제229조제2항", .required, "제1항에 해당하는 발전사업의 허가ㆍ인가 등에 관한 사항을 심의하기 위하여 통합특별시장 소속으로 재생에너지 발전사업 심의위원회를 두되, 그 구성ㆍ운영 및 기능 등에 필요한 사항은 통합특별시조례로 정한다."⟩

/-- 제246조제3항. 정의 선언. -/
def «정의».«인공지능데이터뱅크» : LegalTerm .jeonnamGwangju :=
  ⟨"인공지능데이터뱅크", "제246조제3항", "이 조에서 “인공지능데이터뱅크”란 인공지능 학습ㆍ추론ㆍ검증 및 서비스 개발에 필요한 데이터를 수집ㆍ정제ㆍ결합ㆍ관리ㆍ제공하고, 개인정보 보호 및 데이터 안전성을 확보하기 위한 기술적ㆍ관리적 조치를 포함하는 공공 기반 데이터 관리ㆍ활용 플랫폼을 말한다."⟩

/-- 제291조제1항. 설치 선언. -/
def «설치».«농지관리위원회» : Institution .jeonnamGwangju :=
  ⟨"농지관리위원회", "제291조제1항", .required, "통합특별시장은 「농지법」 제37조의3에도 불구하고 다음 각 호의 사항에 대한 자문을 응하게 하기 위하여 통합특별시에 농지관리위원회를 둔다.\n1. 통합특별시 농지의 이용, 보전 등의 정책수립에 관한 사항\n2. 통합특별시에 지정된 촉진특구의 농업진흥지역 및 농지전용허가 등에 관한 사항\n3. 그 밖에 통합특별시장이 필요하다고 인정하여 농지관리위원회에 부치는 사항"⟩

/-- 제310조제4항. 설치 선언. -/
def «설치».«갯벌관리위원회» : Institution .jeonnamGwangju :=
  ⟨"갯벌관리위원회", "제310조제4항", .required, "「갯벌 및 그 주변지역의 지속가능한 관리와 복원에 관한 법률」 제7조에도 불구하고 다음 각 호의 사항을 심의하기 위하여 통합특별시에 전남광주통합특별시 갯벌관리위원회(이하 이 조에서 “위원회”라 한다)를 둔다.\n1. 관리구역의 지정ㆍ변경에 관한 사항\n2. 관리구역별 관리계획의 수립에 관한 사항\n3. 청정갯벌의 지정에 관한 사항\n4. 그 밖에 위원장이 필요하다고 인정하는 사항"⟩

/-- 제324조제1항. 정의 선언. -/
def «정의».«공공의료 인프라등» : LegalTerm .jeonnamGwangju :=
  ⟨"공공의료 인프라등", "제324조제1항", "이 조에서 “공공의료 인프라등”이란 다음 각 호의 어느 하나에 해당하는 시설ㆍ인력ㆍ사업을 말한다.\n1. 「공공보건의료에 관한 법률」에 따른 공공보건의료 수행기관 및 책임의료기관과 그 기능 수행에 필요한 시설ㆍ장비ㆍ인력ㆍ연계체계\n2. 「공공보건의료에 관한 법률」, 「지방의료원의 설립 및 운영에 관한 법률」 등에 따른 공공보건의료기관의 신축ㆍ증축ㆍ이전, 노후시설 개보수 및 의료환경 개선 사업\n3. 「보건의료기본법」, 「응급의료에 관한 법률」 등에 따른 중증ㆍ응급ㆍ분만ㆍ소아ㆍ정신 의료 등 필수의료 제공을 위한 권역별 전문의료체계 및 협력 네트워크\n4. 「응급의료에 관한 법률」, 「감염병의 예방 및 관리에 관한 법률」 등에 따라 재난ㆍ응급 의료, 필수의료 제공, 감염병 대응 등을 위하여 국가 또는 통합특별시가 필요하다고 인정하는 공공병원 및 관련 기반시설\n5. 「응급의료에 관한 법률」에 따른 응급의료취약지에 소재한 응급의료기관의 운영 안정화 및 장비ㆍ인력 확충 기반 사업\n6. 「지역의사 양성 및 지원 등에 관한 법률」에 따른 지역의사의 양성 및 장기 근무 유도를 위한 정주여건 개선과 교육ㆍ연구ㆍ생활기반 등 지원 사업\n7. 「병역법」 및 「농어촌 등 보건의료를 위한 특별조치법」에 따라 의료취약지에 편입ㆍ배치되는 공중보건의사 인력\n8. 「암관리법」 제19조에 따라 지정된 통합특별시 소재 지역암센터의 시설ㆍ설비 등의 설치ㆍ확충, 증축ㆍ개축, 리모델링 등"⟩

/-- 제331조제1항. 설치 선언. -/
def «설치».«공공의료재단» : Institution .jeonnamGwangju :=
  ⟨"공공의료재단", "제331조제1항", .optional, "통합특별시장은 통합특별시에 주민의 건강 증진, 보건의료 여건 개선, 농촌 및 취약지역 의료 접근성의 실질적인 개선, 필수ㆍ공공의료 인력의 안정적ㆍ지속적 공급 체계의 구축 등 광역 의료체계 확충을 위한 공공의료재단을 설치ㆍ운영할 수 있다."⟩

/-- 제333조제1항. 설치 선언. -/
def «설치».«폭력학대신고대응센터» : Institution .jeonnamGwangju :=
  ⟨"폭력학대신고대응센터", "제333조제1항", .optional, "통합특별시장 및 시장ㆍ군수ㆍ구청장은 아동ㆍ노인ㆍ장애인 등 사회적 약자에 대한 학대 예방 및 피해자 보호를 효율적으로 수행하기 위하여 관계 행정기관, 경찰관서, 교육기관 및 관련 민간기관 등 유관기관과 협력하여 폭력학대신고대응센터를 설치ㆍ운영할 수 있다."⟩

/-- 제340조제1항. 정의 선언. -/
def «정의».«고등학교 졸업자» : LegalTerm .jeonnamGwangju :=
  ⟨"고등학교 졸업자", "제340조제1항", "이 조에서 “고등학교 졸업자”란 다음 각 호의 어느 하나에 해당하는 사람으로서 「고등교육법」 제2조에 따른 학교에 진학하지 아니한 사람을 말한다.\n1. 「초ㆍ중등교육법」 제2조제3호에 따른 고등학교 졸업자 및 졸업예정자\n2. 「초ㆍ중등교육법」에 따른 산업수요 맞춤형 고등학교 졸업자 및 졸업예정자\n3. 「초ㆍ중등교육법」에 따른 특성화고등학교 졸업자 및 졸업예정자\n4. 「초ㆍ중등교육법」 제2조제5호에 따른 고등기술학교 졸업자 및 졸업예정자\n5. 「초ㆍ중등교육법」에 따라 고등학교 졸업자와 동등한 학력을 인정받은 사람"⟩

/-- 제361조제1항. 설치 선언. -/
def «설치».«등록취소심의위원회» : Institution .jeonnamGwangju :=
  ⟨"등록취소심의위원회", "제361조제1항", .required, "「뉴스통신 진흥에 관한 법률」 제8조제1항ㆍ제2항, 제9조제5항, 제9조의3제1항ㆍ제2항ㆍ제5항ㆍ제7항, 제9조의5제1항ㆍ제2항 및 제37조제2항(이양된 권한에 따른 과태료의 부과ㆍ징수에 한정한다)에 따른 문화체육관광부장관의 권한은 통합특별시장의 권한으로 하며, 같은 법 제9조의4제1항에도 불구하고 통합특별시장 소속으로 등록취소심의위원회를 둔다."⟩

/-- 제378조제3항. 설치 선언. -/
def «설치».«산림복지심의위원회» : Institution .jeonnamGwangju :=
  ⟨"산림복지심의위원회", "제378조제3항", .required, "제2항에 따라 통합특별시장에게 이양된 사무의 처리를 위하여 통합특별시장 소속으로 다음 각 호의 사항을 심의하는 산림복지심의위원회를 둔다. 이 경우 산림복지심의위원회의 구성 및 운영은 「산림복지 진흥에 관한 법률」에 따른다.\n1. 산림복지지구 지정 및 지정해제\n2. 산림복지단지 조성계획 및 실시계획의 승인"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제123조제2항. 민간투자사업의 지원. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제177조제4항. 탄소중립도시의 조성 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제2항. 전남광주통합특별시 지원위원회의 설치 중 ‘25명 이상 40명 이하’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≥ 25 ∧ people ≤ 40

/-- 제12조제5항. 전남광주통합특별시 지원위원회의 설치 중 ‘25명 이내’. -/
abbrev bound12p5 (people : Nat) : Prop :=
  people ≤ 25

/-- 제14조제4항. 규제자유화 추진 중 ‘5년 이내’. -/
abbrev bound14p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제1항. 법률안 의견 제출 및 입법반영 중 ‘3분의 2 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조제4항. 법률안 의견 제출 및 입법반영 중 ‘7일 이내’. -/
abbrev bound15p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제16조제2항. 중앙행정기관 권한의 단계적 이양 중 각 호의 결합(모두). -/
abbrev allItems16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제17조제2항. 통합특별시 사무의 단계적 이양 및 자치권 강화 특례 중 ‘20명 이내’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제17조제3항. 통합특별시 사무의 단계적 이양 및 자치권 강화 특례 중 ‘매년’의 주기. -/
abbrev annual17p3 (years : Nat) : Prop :=
  years = 1

/-- 제29조. 통합특별시의회의 정책지원 전문인력에 관한 특례 중 ‘2분의 1 이상’. -/
abbrev ratio29 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제43조제2항. 근무지 변경 공무원 등에 대한 지원 중 각 호의 결합(모두). -/
abbrev allItems43p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제49조. 주민투표에 관한 특례 중 ‘30분의 1 이상’. -/
abbrev ratio49 (part base : Nat) : Prop :=
  0 < base ∧ 30 * part ≥ 1 * base

/-- 제49조. 주민투표에 관한 특례 중 ‘5분의 1 이하’. -/
abbrev ratio49n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≤ 1 * base

/-- 제58조. 지방채 발행 특례 중 ‘3분의 2 이상’. -/
abbrev ratio58 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제74조제1항. 인구감소지역에 대한 영ㆍ유아교육 및 보육 지원 특례 중 ‘3세 미만’. -/
abbrev bound74p1 (age : Nat) : Prop :=
  age < 3

/-- 제83조제2항. 학생 모집정원에 관한 특례 중 ‘매년’의 주기. -/
abbrev annual83p2 (years : Nat) : Prop :=
  years = 1

/-- 제88조제2항. 감사위원회의 설치 및 직무 등 중 ‘7명 이내’. -/
abbrev bound88p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제91조제3항. 자치감사계획 등 중 ‘2주 이내’. -/
abbrev bound91p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제92조제1항. 자치감사 결과의 처리 등 중 ‘60일 이내’. -/
abbrev bound92p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제93조제1항. 징계ㆍ문책 사유의 시효정지 등 중 ‘10일 이내’. -/
abbrev bound93p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제94조제2항. 비밀유지 및 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제94조제3항. 비밀유지 및 신분보장 중 ‘3분의 2 이상’. -/
abbrev ratio94p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제97조제4항제1호. 건축에 관한 특례 중 ‘1명 이상’. -/
abbrev bound97p4i1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제97조제4항제3호. 건축에 관한 특례 중 ‘1명 이상’. -/
abbrev bound97p4i3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제100조. 개발행위에 관한 도시계획위원회 심의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem100 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제108조제1항. 가정어린이집 운영에 관한 공급 특례 중 ‘9년 이내’. -/
abbrev bound108p1 (years : Nat) : Prop :=
  years ≤ 9

/-- 제110조. 조정대상지역의 지정 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem110 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제114조제3항. 「군사기지 및 군사시설 보호법」에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem114p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제123조제2항. 민간투자사업의 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation123p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제125조제2항. 대도시권 교통혼잡도로 개선사업에 관한 특례 중 ‘100분의 50 이상’. -/
abbrev ratio125p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제130조제1항. 여객자동차운송플랫폼사업자 재정지원 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem130p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제130조제2항. 여객자동차운송플랫폼사업자 재정지원 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem130p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제136조제1항. 지방관리항만 지원에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem136p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제150조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems150p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18 ∧ item19 ∧ item20

/-- 제150조제4항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle150p4 (years : Nat) : Prop :=
  years = 5

/-- 제152조제2항. 기본계획심의회 중 ‘20명 이내’. -/
abbrev bound152p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제155조. 개발사업의 시행자 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem155 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제156조제5항. 개발사업의 시행승인 등 중 ‘1년 이내’. -/
abbrev bound156p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제157조제7항. 인허가등의 의제 중 ‘30일 이내’. -/
abbrev bound157p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제167조제2항. 국유재산ㆍ공유재산의 임대 및 매각의 특례 중 ‘30년 이내’. -/
abbrev bound167p2 (years : Nat) : Prop :=
  years ≤ 30

/-- 제170조제1항제2호. 연구개발특구의 변경에 관한 특례 중 ‘100분의 10 미만’. -/
abbrev ratio170p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 10 * base

/-- 제177조제4항. 탄소중립도시의 조성 등 중 ‘5년마다’. -/
abbrev cycle177p4 (years : Nat) : Prop :=
  years = 5

/-- 제181조제1항. 정의로운전환 특별지구 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem181p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제184조제2항. 국가기간산업경쟁력 회복을 위한 국가의 책무 중 각 호의 결합(모두). -/
abbrev allItems184p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제205조제1항. 미래첨단산업 산학협력 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem205p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제221조제3항. 소상공인에 대한 국가 종합지원 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem221p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제224조제3항. 청년창업기업 진흥기금에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem224p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제241조제4항. 지방공기업의 신ㆍ재생에너지사업 출자ㆍ사채발행 한도 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem241p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제247조제2항. 인공지능ㆍ에너지 융합 특화산업도시의 연계 육성 및 지원 중 ‘3년마다’. -/
abbrev cycle247p2 (years : Nat) : Prop :=
  years = 3

/-- 제249조제1항. 디지털 트윈 정책 시뮬레이션 중 ‘100억원 이상’(원 단위). -/
abbrev amount249p1 (won : Nat) : Prop :=
  won ≥ 10000000000

/-- 제253조제1항. 미래모빌리티 클러스터 조성 특례 중 각 호의 결합(모두). -/
abbrev allItems253p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제253조제3항. 미래모빌리티 클러스터 조성 특례 중 ‘30일 이내’. -/
abbrev bound253p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제253조제5항. 미래모빌리티 클러스터 조성 특례 중 ‘30일 이내’. -/
abbrev bound253p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제272조제2항. 푸드테크산업 기본계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual272p2 (years : Nat) : Prop :=
  years = 1

/-- 제310조제1항. 갯벌관리구역 지정 및 해양생태계 보전 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem310p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제310조제5항. 갯벌관리구역 지정 및 해양생태계 보전 등에 관한 특례 중 ‘20명 이내’. -/
abbrev bound310p5 (people : Nat) : Prop :=
  people ≤ 20

/-- 제322조제1항. 지역 활력 증진을 위한 주민 기본생활 지원 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem322p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제324조제1항. 공공의료 인프라등 확충에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem324p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제327조제1항. 외국인 근로자의 정주여건 개선 및 지원 특례 중 ‘5년마다’. -/
abbrev cycle327p1 (years : Nat) : Prop :=
  years = 5

/-- 제340조제1항. 지방공기업 및 지역 전략산업 고등학교 졸업자 고용촉진 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem340p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제340조제3항. 지방공기업 및 지역 전략산업 고등학교 졸업자 고용촉진 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem340p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제340조제3항. 지방공기업 및 지역 전략산업 고등학교 졸업자 고용촉진 특례 중 ‘20명 이상’. -/
abbrev bound340p3 (people : Nat) : Prop :=
  people ≥ 20

/-- 제340조제3항. 지방공기업 및 지역 전략산업 고등학교 졸업자 고용촉진 특례 중 ‘100분의 20 이상’. -/
abbrev ratio340p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제340조제3항. 지방공기업 및 지역 전략산업 고등학교 졸업자 고용촉진 특례 중 ‘매년’의 주기. -/
abbrev annual340p3 (years : Nat) : Prop :=
  years = 1

/-- 제340조제5항. 지방공기업 및 지역 전략산업 고등학교 졸업자 고용촉진 특례 중 ‘매년’의 주기. -/
abbrev annual340p5 (years : Nat) : Prop :=
  years = 1

/-- 제346조제2항. 민주시민교육의 진흥에 관한 특례 중 ‘4년마다’. -/
abbrev cycle346p2 (years : Nat) : Prop :=
  years = 4

/-- 제346조제2항. 민주시민교육의 진흥에 관한 특례 중 ‘매년’의 주기. -/
abbrev annual346p2 (years : Nat) : Prop :=
  years = 1

/-- 제346조제4항. 민주시민교육의 진흥에 관한 특례 중 ‘매년’의 주기. -/
abbrev annual346p4 (years : Nat) : Prop :=
  years = 1

/-- 제349조제1항. 문화예술의 진흥 중 ‘5년마다’. -/
abbrev cycle349p1 (years : Nat) : Prop :=
  years = 5

/-- 제349조제2항. 문화예술의 진흥 중 각 호의 결합(모두). -/
abbrev allItems349p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제366조제3항. 통합특별시관광진흥개발기금의 관리ㆍ운용 중 ‘매년’의 주기. -/
abbrev annual366p3 (years : Nat) : Prop :=
  years = 1

/-- 제378조제1항. 산림문화ㆍ휴양ㆍ복지에 관한 특례 중 ‘1회 이상’. -/
abbrev bound378p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제378조제2항. 산림문화ㆍ휴양ㆍ복지에 관한 특례 중 ‘1회 이상’. -/
abbrev bound378p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제380조제4항. 산림이용진흥지구 지정 등 중 ‘14일 이상’. -/
abbrev bound380p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제381조제2항. 진흥지구개발계획 중 각 호의 결합(모두). -/
abbrev allItems381p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제384조제1항. 산림이용진흥사업 시행자의 지정 취소 및 대체지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem384p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제384조제1항제2호. 산림이용진흥사업 시행자의 지정 취소 및 대체지정 중 ‘1년 이내’. -/
abbrev bound384p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제385조제2항. 진흥지구 실시계획의 수립 및 승인 중 각 호의 결합(모두). -/
abbrev allItems385p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제385조제4항. 진흥지구 실시계획의 수립 및 승인 중 ‘14일 이상’. -/
abbrev bound385p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제385조제5항. 진흥지구 실시계획의 수립 및 승인 중 ‘2년 이내’. -/
abbrev bound385p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제386조제2항. 진흥지구 내 「산지관리법」 등 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem386p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제386조제4항. 진흥지구 내 「산지관리법」 등 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem386p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제402조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem402p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제406조. 외국교육기관에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem406 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제406조. 외국교육기관에 관한 벌칙 중 ‘3년 이하’. -/
abbrev bound406 (years : Nat) : Prop :=
  years ≤ 3

/-- 제406조. 외국교육기관에 관한 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount406 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제407조. 감사위원회에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem407 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제407조. 감사위원회에 관한 벌칙 중 ‘1년 이하’. -/
abbrev bound407 (years : Nat) : Prop :=
  years ≤ 1

/-- 제407조. 감사위원회에 관한 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount407 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제408조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount408p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.JeonnamGwangju
