import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애인복지법 -/

namespace KoreanLaw.Disability

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«장애인» : LegalTerm .disability :=
  ⟨"장애인", "제2조제1항", "\"장애인\"이란 신체적ㆍ정신적 장애로 오랫동안 일상생활이나 사회생활에서 상당한 제약을 받는 자를 말한다."⟩

/-- 제2조제2항제1호. 정의 선언. -/
def «정의».«신체적 장애» : LegalTerm .disability :=
  ⟨"신체적 장애", "제2조제2항제1호", "\"신체적 장애\"란 주요 외부 신체 기능의 장애, 내부기관의 장애 등을 말한다."⟩

/-- 제2조제2항제2호. 정의 선언. -/
def «정의».«정신적 장애» : LegalTerm .disability :=
  ⟨"정신적 장애", "제2조제2항제2호", "\"정신적 장애\"란 발달장애 또는 정신 질환으로 발생하는 장애를 말한다."⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«장애인학대» : LegalTerm .disability :=
  ⟨"장애인학대", "제2조제3항", "\"장애인학대\"란 장애인에 대하여 신체적ㆍ정신적ㆍ정서적ㆍ언어적ㆍ성적 폭력이나 가혹행위, 경제적 착취, 유기 또는 방임을 하는 것을 말한다."⟩

/-- 제2조제4항. 정의 선언. -/
def «정의».«장애인학대관련범죄» : LegalTerm .disability :=
  ⟨"장애인학대관련범죄", "제2조제4항", "\"장애인학대관련범죄\"란 장애인학대로서 다음 각 호의 어느 하나에 해당하는 죄를 말한다.\n1. 「형법」 제2편제24장 살인의 죄 중 제250조(살인, 존속살해), 제252조(촉탁, 승낙에 의한 살인 등), 제253조(위계 등에 의한 촉탁살인 등) 및 제254조(미수범)의 죄\n2. 「형법」 제2편제25장 상해와 폭행의 죄 중 제257조(상해, 존속상해), 제258조(중상해, 존속중상해), 제258조의2(특수상해), 제259조(상해치사), 제260조(폭행, 존속폭행)제1항ㆍ제2항, 제261조(특수폭행) 및 262조(폭행치사상)의 죄\n3. 「형법」 제2편제28장 유기와 학대의 죄 중 제271조(유기, 존속유기)제1항ㆍ제2항, 제272조(영아유기), 제273조(학대, 존속학대), 제274조(아동혹사) 및 제275조(유기등 치사상)의 죄\n4. 「형법」 제2편제29장 체포와 감금의 죄 중 제276조(체포, 감금, 존속체포, 존속감금), 제277조(중체포, 중감금, 존속중체포, 존속중감금), 제278조(특수체포, 특수감금), 제280조(미수범) 및 제281조(체포ㆍ감금등의 치사상)의 죄\n5. 「형법」 제2편제30장 협박의 죄 중 제283조(협박, 존속협박)제1항ㆍ제2항, 제284조(특수협박) 및 제286조(미수범)의 죄\n6. 「형법」 제2편제31장 약취, 유인 및 인신매매의 죄 중 제287조(미성년자의 약취, 유인), 제288조(추행 등 목적 약취, 유인 등), 제289조(인신매매) 및 제290조(약취, 유인, 매매, 이송 등 상해ㆍ치상), 제291조(약취, 유인, 매매, 이송 등 살인ㆍ치사) 및 제292조(약취, 유인, 매매, 이송된 사람의 수수ㆍ은닉 등) 및 제294조(미수범)의 죄\n7. 「형법」 제2편제32장 강간과 추행의 죄 중 제297조(강간), 제297조의2(유사강간), 제298조(강제추행), 제299조(준강간, 준강제추행), 제300조(미수범), 제301조(강간 등 상해ㆍ치상), 제301조의2(강간등 살인ㆍ치사), 제302조(미성년자 등에 대한 간음), 제303조(업무상위력 등에 의한 간음) 및 제305조(미성년자에 대한 간음, 추행)의 죄\n8. 「형법」 제2편제33장 명예에 관한 죄 중 제307조(명예훼손), 제309조(출판물 등에 의한 명예훼손) 및 제311조(모욕)의 죄\n9. 「형법」 제2편제36장 주거침입의 죄 중 제321조(주거ㆍ신체 수색)의 죄\n10. 「형법」 제2편제37장 권리행사를 방해하는 죄 중 제324조(강요) 및 제324조의5(미수범)(제324조의 죄에만 해당한다)의 죄\n11. 「형법」 제2편제39장 사기와 공갈의 죄 중 제347조(사기), 제347조의2(컴퓨터등 사용사기), 제348조(준사기), 제350조(공갈), 제350조의2(특수공갈) 및 제352조(미수범)의 죄\n12. 「형법」 제2편제40장 횡령과 배임의 죄 중 제355조(횡령, 배임), 제356조(업무상의 횡령과 배임) 및 제357조(배임수증재)의 죄\n13. 「형법」 제2편제42장 손괴의 죄 중 제366조(재물손괴등)의 죄\n14. 제86조제1항ㆍ제2항, 같은 조 제3항제3호, 같은 조 제4항제2호 및 같은 조 제5항의 죄\n15. 「성매매알선 등 행위의 처벌에 관한 법률」 제18조 및 제23조(제18조의 죄에만 해당한다)의 죄\n16. 「장애인차별금지 및 권리구제 등에 관한 법률」 제49조제1항의 죄\n17. 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제70조제1항 및 제2항의 죄\n18. 「정신건강증진 및 정신질환자 복지서비스 지원에 관한 법률」 제84조제1호 및 제11호의 죄\n19. 제1호부터 제18호까지의 죄로서 다른 법률에 따라 가중처벌되는 죄"⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«장애인정책조정위원회» : Institution .disability :=
  ⟨"장애인정책조정위원회", "제11조제1항", .required, "장애인 종합정책을 수립하고 관계 부처 간의 의견을 조정하며 그 정책의 이행을 감독ㆍ평가하기 위하여 국무총리 소속하에 장애인정책조정위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제11조제4항. 설치 선언. -/
def «설치».«장애인정책조정실무위원회» : Institution .disability :=
  ⟨"장애인정책조정실무위원회", "제11조제4항", .required, "위원회는 제2항의 사항을 미리 검토하고 관계 기관 사이의 협조 사항을 정리하기 위하여 위원회에 장애인정책조정실무위원회(이하 \"실무위원회\"라 한다)를 둔다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«지방장애인복지위원회» : Institution .disability :=
  ⟨"지방장애인복지위원회", "제13조제1항", .required, "장애인복지 관련 사업의 기획ㆍ조사ㆍ실시 등을 하는 데에 필요한 사항을 심의하기 위하여 지방자치단체에 지방장애인복지위원회를 둔다."⟩

/-- 제62조의2제1항. 설치 선언. -/
def «설치».«중앙수어통역센터» : Institution .disability :=
  ⟨"중앙수어통역센터", "제62조의2제1항", .optional, "보건복지부장관은 수어통역에 관한 정책ㆍ제도의 조사, 관련 시설의 운영지침 수립 및 관련 전문인력 양성 등의 업무를 수행하기 위하여 문화체육관광부장관과 협의를 거쳐 중앙수어통역센터를 설치ㆍ운영할 수 있다."⟩

/-- 제64조제1항. 설치 선언. -/
def «설치».«장애인복지단체협의회» : Institution .disability :=
  ⟨"장애인복지단체협의회", "제64조제1항", .optional, "장애인복지단체의 활동을 지원하고 장애인의 복지를 향상하기 위하여 장애인복지단체협의회(이하 \"협의회\"라 한다)를 설립할 수 있다."⟩

/-- 제65조제1항. 정의 선언. -/
def «정의».«장애인보조기구» : LegalTerm .disability :=
  ⟨"장애인보조기구", "제65조제1항", "\"장애인보조기구\"란 장애인이 장애의 예방ㆍ보완과 기능 향상을 위하여 사용하는 의지(義肢)ㆍ보조기 및 그 밖에 보건복지부장관이 정하는 보장구와 일상생활의 편의 증진을 위하여 사용하는 생활용품을 말한다."⟩

/-- 제80조의2제1항. 설치 선언. -/
def «설치».«한국언어재활사협회» : Institution .disability :=
  ⟨"한국언어재활사협회", "제80조의2제1항", .optional, "언어재활사는 언어재활에 관한 전문지식과 기술을 개발ㆍ보급하고 언어재활사의 자질향상을 위한 교육훈련 및 언어재활사의 복지증진을 도모하기 위하여 한국언어재활사협회를 설립할 수 있다."⟩

/-- 제80조의3제1항. 설치 선언. -/
def «설치».«한국장애인재활상담사협회» : Institution .disability :=
  ⟨"한국장애인재활상담사협회", "제80조의3제1항", .optional, "장애인재활상담사는 장애인재활에 관한 전문지식과 기술을 개발ㆍ보급하고 장애인재활상담사의 자질향상을 위한 교육훈련 및 장애인재활상담사의 복지증진을 도모하기 위하여 한국장애인재활상담사협회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1항. 장애인의 정의 등. -/
abbrev disability (physicalImpairment mentalImpairment longTerm substantialDailyLimitation substantialSocialLimitation : Prop) : Prop :=
  (physicalImpairment ∨ mentalImpairment) ∧ longTerm ∧ (substantialDailyLimitation ∨ substantialSocialLimitation)

/-- 제2조제2항. 장애인의 정의 등 중 각 호의 결합(어느 하나). -/
abbrev items2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조제4항. 장애인의 정의 등 중 각 호의 결합(어느 하나). -/
abbrev items2p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제10조의2제1항. 장애인정책종합계획 중 수치 기준 ‘5년마다’. -/
abbrev bound10s2p1 (years : Nat) : Prop := years = 5

/-- 제10조의2제2항. 장애인정책종합계획 중 각 호의 결합(모두). -/
abbrev items10s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제10조의2제3항. 장애인정책종합계획 중 주기 ‘매년’. -/
def intervalYears10s2p3 : Nat := 1

/-- 제10조의2제5항. 장애인정책종합계획 중 주기 ‘매년’. -/
def intervalYears10s2p5 : Nat := 1

/-- 제25조제2항. 사회적 인식개선 등 중 주기 ‘매년’. -/
def intervalYears25p2 : Nat := 1

/-- 제25조제3항. 사회적 인식개선 등 중 주기 ‘매년’. -/
def intervalYears25p3 : Nat := 1

/-- 제25조의2제3항. 인식개선교육의 위탁 등 중 수치 기준 ‘1명 이상’. -/
abbrev bound25s2p3 (people : Nat) : Prop := 1 ≤ people

/-- 제25조의2제4항. 인식개선교육의 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev items25s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제3항. 장애인 가족 지원 중 각 호의 결합(어느 하나). -/
abbrev items30s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 실태조사 중 수치 기준 ‘3년마다’. -/
abbrev bound31p1 (years : Nat) : Prop := years = 3

/-- 제32조의2제1항. 재외동포 및 외국인의 장애인 등록 중 각 호의 결합(어느 하나). -/
abbrev items32s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조의3제1항. 장애인 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev items32s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조의3제2항. 장애인 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev items32s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제2항. 국유ㆍ공유 재산의 우선매각이나 유상ㆍ무상 대여 중 수치 기준 ‘2년 이내’. -/
abbrev bound48p2 (years : Nat) : Prop := years ≤ 2

/-- 제51조제1항. 자녀교육비 및 장애수당등의 환수 중 각 호의 결합(어느 하나). -/
abbrev items51p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조의3제6항. 장애인관련기관에의 취업제한 등 중 수치 기준 ‘1회 이상’. -/
abbrev bound59s3p6 (times : Nat) : Prop := 1 ≤ times

/-- 제59조의3제11항. 장애인관련기관에의 취업제한 등 중 수치 기준 ‘3개월 이내’. -/
abbrev bound59s3p11 (months : Nat) : Prop := months ≤ 3

/-- 제59조의4제2항. 장애인학대 및 장애인 대상 성범죄 신고의무와 절차 중 각 호의 결합(어느 하나). -/
abbrev items59s4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 item23 item24 item25 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22 ∨ item23 ∨ item24 ∨ item25

/-- 제59조의7제2항. 응급조치의무 등 중 각 호의 결합(어느 하나). -/
abbrev items59s7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제59조의9. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev items59s9 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제59조의17제1항. 장애인권익옹호기관의 성과평가 등 중 수치 기준 ‘3년마다’. -/
abbrev bound59s17p1 (years : Nat) : Prop := years = 3

/-- 제60조의5제2항. 상속인 없는 재산의 처리 중 수치 기준 ‘3개월 이상’. -/
abbrev bound60s5p2 (months : Nat) : Prop := 3 ≤ months

/-- 제62조제1항. 시설의 개선, 사업의 정지, 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev items62p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제69조제1항. 의지ㆍ보조기제조업의 개설사실의 통보 등 중 수치 기준 ‘7일 이내’. -/
abbrev bound69p1 (days : Nat) : Prop := days ≤ 7

/-- 제69조제2항. 의지ㆍ보조기제조업의 개설사실의 통보 등 중 수치 기준 ‘1명 이상’. -/
abbrev bound69p2 (people : Nat) : Prop := 1 ≤ people

/-- 제70조제1항. 의지ㆍ보조기 제조업소의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev items70p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조제1항. 의지ㆍ보조기 기사자격증 교부 등 중 각 호의 결합(어느 하나). -/
abbrev items72p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제74조제1항. 응시자격 제한 등 중 각 호의 결합(어느 하나). -/
abbrev items74p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제76조. 자격취소 중 각 호의 결합(어느 하나). -/
abbrev items76 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제77조. 자격정지 중 각 호의 결합(어느 하나). -/
abbrev items77 (item1 item1s2 item1s3 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2

/-- 제77조. 자격정지 중 수치 기준 ‘6개월 이내’. -/
abbrev bound77 (months : Nat) : Prop := months ≤ 6

/-- 제83조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev items83s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제84조제2항. 이의신청 중 수치 기준 ‘90일 이내’. -/
abbrev bound84p2_1 (days : Nat) : Prop := days ≤ 90

/-- 제84조제2항. 이의신청 중 수치 기준 ‘60일 이내’. -/
abbrev bound84p2_2 (days : Nat) : Prop := days ≤ 60

/-- 제84조제3항. 이의신청 중 수치 기준 ‘30일 이내’. -/
abbrev bound84p3 (days : Nat) : Prop := days ≤ 30

/-- 제86조제1항. 벌칙 중 수치 기준 ‘10년 이하’. -/
abbrev bound86p1_1 (years : Nat) : Prop := years ≤ 10

/-- 제86조제1항. 벌칙 중 수치 기준 ‘1억원 이하’. -/
abbrev bound86p1_2 (hundredMillionWon : Nat) : Prop := hundredMillionWon ≤ 1

/-- 제86조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items86p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제2항. 벌칙 중 수치 기준 ‘7년 이하’. -/
abbrev bound86p2_1 (years : Nat) : Prop := years ≤ 7

/-- 제86조제2항. 벌칙 중 수치 기준 ‘7천만원 이하’. -/
abbrev bound86p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 7

/-- 제86조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items86p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제3항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound86p3_1 (years : Nat) : Prop := years ≤ 5

/-- 제86조제3항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound86p3_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제86조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items86p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제4항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound86p4_1 (years : Nat) : Prop := years ≤ 3

/-- 제86조제4항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound86p4_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제86조제5항. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound86p5_1 (years : Nat) : Prop := years ≤ 1

/-- 제86조제5항. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound86p5_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제86조의2제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items86s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조의2제1항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound86s2p1_1 (years : Nat) : Prop := years ≤ 2

/-- 제86조의2제1항. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound86s2p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제86조의2제2항. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound86s2p2_1 (years : Nat) : Prop := years ≤ 1

/-- 제86조의2제2항. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound86s2p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제87조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound87_1 (years : Nat) : Prop := years ≤ 1

/-- 제87조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound87_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제88조. 벌칙 중 수치 기준 ‘500만원 이하’. -/
abbrev bound88 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제90조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items90p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제90조제1항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound90p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제90조제2항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound90p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제90조제3항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound90p3 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

end KoreanLaw.Disability
