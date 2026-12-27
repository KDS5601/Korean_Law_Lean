import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 아동ㆍ청소년의 성보호에 관한 법률 -/

namespace KoreanLaw.ChildSexProtection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«아동ㆍ청소년» : LegalTerm .childSexProtection :=
  ⟨"아동ㆍ청소년", "제2조제1호", "“아동ㆍ청소년”이란 19세 미만의 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«아동ㆍ청소년대상 성범죄» : LegalTerm .childSexProtection :=
  ⟨"아동ㆍ청소년대상 성범죄", "제2조제2호", "“아동ㆍ청소년대상 성범죄”란 다음 각 목의 어느 하나에 해당하는 죄를 말한다.\n가. 제7조, 제7조의2, 제8조, 제8조의2, 제9조부터 제11조까지, 제11조의2, 제12조부터 제15조까지 및 제15조의2의 죄\n나. 아동ㆍ청소년에 대한 「성폭력범죄의 처벌 등에 관한 특례법」 제3조부터 제15조까지의 죄\n다. 아동ㆍ청소년에 대한 「형법」 제297조, 제297조의2 및 제298조부터 제301조까지, 제301조의2, 제302조, 제303조, 제305조, 제339조 및 제342조(제339조의 미수범에 한정한다)의 죄\n라. 아동ㆍ청소년에 대한 「아동복지법」 제17조제2호의 죄"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«아동ㆍ청소년대상 성폭력범죄» : LegalTerm .childSexProtection :=
  ⟨"아동ㆍ청소년대상 성폭력범죄", "제2조제3호", "“아동ㆍ청소년대상 성폭력범죄”란 아동ㆍ청소년대상 성범죄에서 제11조, 제11조의2, 제12조부터 제15조까지 및 제15조의2의 죄를 제외한 죄를 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«성인대상 성범죄» : LegalTerm .childSexProtection :=
  ⟨"성인대상 성범죄", "제2조제3호의2", "“성인대상 성범죄”란 「성폭력범죄의 처벌 등에 관한 특례법」 제2조에 따른 성폭력범죄를 말한다. 다만, 아동ㆍ청소년에 대한 「형법」 제302조 및 제305조의 죄는 제외한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«아동ㆍ청소년의 성을 사는 행위» : LegalTerm .childSexProtection :=
  ⟨"아동ㆍ청소년의 성을 사는 행위", "제2조제4호", "“아동ㆍ청소년의 성을 사는 행위”란 아동ㆍ청소년, 아동ㆍ청소년의 성(性)을 사는 행위를 알선한 자 또는 아동ㆍ청소년을 실질적으로 보호ㆍ감독하는 자 등에게 금품이나 그 밖의 재산상 이익, 직무ㆍ편의제공 등 대가를 제공하거나 약속하고 다음 각 목의 어느 하나에 해당하는 행위를 아동ㆍ청소년을 대상으로 하거나 아동ㆍ청소년으로 하여금 하게 하는 것을 말한다.\n가. 성교 행위\n나. 구강ㆍ항문 등 신체의 일부나 도구를 이용한 유사 성교 행위\n다. 신체의 전부 또는 일부를 접촉ㆍ노출하는 행위로서 일반인의 성적 수치심이나 혐오감을 일으키는 행위\n라. 자위 행위"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«아동ㆍ청소년성착취물» : LegalTerm .childSexProtection :=
  ⟨"아동ㆍ청소년성착취물", "제2조제5호", "“아동ㆍ청소년성착취물”이란 아동ㆍ청소년 또는 아동ㆍ청소년으로 명백하게 인식될 수 있는 사람이나 표현물이 등장하여 제4호 각 목의 어느 하나에 해당하는 행위를 하거나 그 밖의 성적 행위를 하는 내용을 표현하는 것으로서 필름ㆍ비디오물ㆍ게임물 또는 컴퓨터나 그 밖의 통신매체를 통한 화상ㆍ영상 등의 형태로 된 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«피해아동ㆍ청소년» : LegalTerm .childSexProtection :=
  ⟨"피해아동ㆍ청소년", "제2조제6호", "“피해아동ㆍ청소년”이란 제2호나목부터 라목까지, 제7조, 제7조의2, 제8조, 제8조의2, 제9조부터 제11조까지, 제11조의2, 제12조부터 제15조까지 및 제15조의2의 죄의 피해자가 된 아동ㆍ청소년(제13조제1항의 죄의 상대방이 된 아동ㆍ청소년을 포함한다)을 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«성매매 피해아동ㆍ청소년» : LegalTerm .childSexProtection :=
  ⟨"성매매 피해아동ㆍ청소년", "제2조제6호의2", "“성매매 피해아동ㆍ청소년”이란 피해아동ㆍ청소년 중 제13조제1항의 죄의 상대방 또는 제13조제2항ㆍ제14조ㆍ제15조의 죄의 피해자가 된 아동ㆍ청소년을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«등록정보» : LegalTerm .childSexProtection :=
  ⟨"등록정보", "제2조제9호", "“등록정보”란 법무부장관이 「성폭력범죄의 처벌 등에 관한 특례법」 제42조제1항의 등록대상자에 대하여 같은 법 제44조제1항에 따라 등록한 정보를 말한다."⟩

/-- 제47조의2제1항. 설치 선언. -/
def «설치».«성매매 피해아동ㆍ청소년 지원센터» : Institution .childSexProtection :=
  ⟨"성매매 피해아동ㆍ청소년 지원센터", "제47조의2제1항", .optional, "성평등가족부장관 또는 시ㆍ도지사 및 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)은 성매매 피해아동ㆍ청소년의 보호를 위하여 성매매 피해아동ㆍ청소년 지원센터(이하 “성매매 피해아동ㆍ청소년 지원센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 제1호의 아동ㆍ청소년 연령 기준. -/
abbrev childOrYouth (age : Nat) : Prop :=
  age < 19

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘아동ㆍ청소년’의 정의 중 ‘19세 미만’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age < 19

/-- 제7조제1항. 아동ㆍ청소년에 대한 강간ㆍ강제추행 등 중 ‘5년 이상’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제2항. 아동ㆍ청소년에 대한 강간ㆍ강제추행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 아동ㆍ청소년에 대한 강간ㆍ강제추행 등 중 ‘5년 이상’. -/
abbrev bound7p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제3항. 아동ㆍ청소년에 대한 강간ㆍ강제추행 등 중 ‘2년 이상’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제7조제3항. 아동ㆍ청소년에 대한 강간ㆍ강제추행 등 중 ‘1천만원 이상’(원 단위). -/
abbrev amount7p3 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제7조제3항. 아동ㆍ청소년에 대한 강간ㆍ강제추행 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount7p3n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제7조의2. 예비, 음모 중 ‘3년 이하’. -/
abbrev bound7s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제8조제1항. 장애인인 아동ㆍ청소년에 대한 간음 등 중 ‘19세 이상’. -/
abbrev bound8p1 (age : Nat) : Prop :=
  age ≥ 19

/-- 제8조제1항. 장애인인 아동ㆍ청소년에 대한 간음 등 중 ‘13세 이상’. -/
abbrev bound8p1n2 (age : Nat) : Prop :=
  age ≥ 13

/-- 제8조제1항. 장애인인 아동ㆍ청소년에 대한 간음 등 중 ‘13세 이상’. -/
abbrev bound8p1n3 (age : Nat) : Prop :=
  age ≥ 13

/-- 제8조제1항. 장애인인 아동ㆍ청소년에 대한 간음 등 중 ‘3년 이상’. -/
abbrev bound8p1n4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제8조제2항. 장애인인 아동ㆍ청소년에 대한 간음 등 중 ‘19세 이상’. -/
abbrev bound8p2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제8조제2항. 장애인인 아동ㆍ청소년에 대한 간음 등 중 ‘13세 이상’. -/
abbrev bound8p2n2 (age : Nat) : Prop :=
  age ≥ 13

/-- 제8조제2항. 장애인인 아동ㆍ청소년에 대한 간음 등 중 ‘13세 이상’. -/
abbrev bound8p2n3 (age : Nat) : Prop :=
  age ≥ 13

/-- 제8조제2항. 장애인인 아동ㆍ청소년에 대한 간음 등 중 ‘10년 이하’. -/
abbrev bound8p2n4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제8조제2항. 장애인인 아동ㆍ청소년에 대한 간음 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount8p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제8조의2제1항. 13세 이상 16세 미만 아동ㆍ청소년에 대한 간음 등 중 ‘19세 이상’. -/
abbrev bound8s2p1 (age : Nat) : Prop :=
  age ≥ 19

/-- 제8조의2제1항. 13세 이상 16세 미만 아동ㆍ청소년에 대한 간음 등 중 ‘13세 이상 16세 미만’. -/
abbrev bound8s2p1n2 (age : Nat) : Prop :=
  age ≥ 13 ∧ age < 16

/-- 제8조의2제1항. 13세 이상 16세 미만 아동ㆍ청소년에 대한 간음 등 중 ‘16세 미만’. -/
abbrev bound8s2p1n3 (age : Nat) : Prop :=
  age < 16

/-- 제8조의2제1항. 13세 이상 16세 미만 아동ㆍ청소년에 대한 간음 등 중 ‘3년 이상’. -/
abbrev bound8s2p1n4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제8조의2제2항. 13세 이상 16세 미만 아동ㆍ청소년에 대한 간음 등 중 ‘19세 이상’. -/
abbrev bound8s2p2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제8조의2제2항. 13세 이상 16세 미만 아동ㆍ청소년에 대한 간음 등 중 ‘13세 이상 16세 미만’. -/
abbrev bound8s2p2n2 (age : Nat) : Prop :=
  age ≥ 13 ∧ age < 16

/-- 제8조의2제2항. 13세 이상 16세 미만 아동ㆍ청소년에 대한 간음 등 중 ‘10년 이하’. -/
abbrev bound8s2p2n3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제8조의2제2항. 13세 이상 16세 미만 아동ㆍ청소년에 대한 간음 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount8s2p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제9조. 강간 등 상해ㆍ치상 중 ‘7년 이상’. -/
abbrev bound9 (years : Nat) : Prop :=
  years ≥ 7

/-- 제10조제2항. 강간 등 살인ㆍ치사 중 ‘10년 이상’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제11조제1항. 아동ㆍ청소년성착취물의 제작ㆍ배포 등 중 ‘5년 이상’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제11조제2항. 아동ㆍ청소년성착취물의 제작ㆍ배포 등 중 ‘5년 이상’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제11조제3항. 아동ㆍ청소년성착취물의 제작ㆍ배포 등 중 ‘3년 이상’. -/
abbrev bound11p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제4항. 아동ㆍ청소년성착취물의 제작ㆍ배포 등 중 ‘3년 이상’. -/
abbrev bound11p4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제5항. 아동ㆍ청소년성착취물의 제작ㆍ배포 등 중 ‘1년 이상’. -/
abbrev bound11p5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조의2제1항. 아동ㆍ청소년성착취물을 이용한 협박ㆍ강요 중 ‘3년 이상’. -/
abbrev bound11s2p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조의2제2항. 아동ㆍ청소년성착취물을 이용한 협박ㆍ강요 중 ‘5년 이상’. -/
abbrev bound11s2p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제12조제1항. 아동ㆍ청소년 매매행위 중 ‘5년 이상’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제13조제1항. 아동ㆍ청소년의 성을 사는 행위 등 중 ‘1년 이상 10년 이하’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제13조제1항. 아동ㆍ청소년의 성을 사는 행위 등 중 ‘2천만원 이상’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≥ 20000000

/-- 제13조제1항. 아동ㆍ청소년의 성을 사는 행위 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount13p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제13조제2항. 아동ㆍ청소년의 성을 사는 행위 등 중 ‘3년 이하’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제13조제2항. 아동ㆍ청소년의 성을 사는 행위 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount13p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제13조제3항. 아동ㆍ청소년의 성을 사는 행위 등 중 ‘16세 미만’. -/
abbrev bound13p3 (age : Nat) : Prop :=
  age < 16

/-- 제14조제1항. 아동ㆍ청소년에 대한 강요행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 아동ㆍ청소년에 대한 강요행위 등 중 ‘5년 이상’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제14조제2항. 아동ㆍ청소년에 대한 강요행위 등 중 ‘7년 이상’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제14조제3항. 아동ㆍ청소년에 대한 강요행위 등 중 ‘7년 이하’. -/
abbrev bound14p3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제14조제3항. 아동ㆍ청소년에 대한 강요행위 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제15조제1항. 알선영업행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 알선영업행위 등 중 ‘7년 이상’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제15조제2항. 알선영업행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 알선영업행위 등 중 ‘7년 이하’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제15조제2항. 알선영업행위 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount15p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제15조제3항. 알선영업행위 등 중 ‘5년 이하’. -/
abbrev bound15p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제3항. 알선영업행위 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조의2제1항. 아동ㆍ청소년에 대한 성착취 목적 대화 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조의2제1항. 아동ㆍ청소년에 대한 성착취 목적 대화 등 중 ‘19세 이상’. -/
abbrev bound15s2p1 (age : Nat) : Prop :=
  age ≥ 19

/-- 제15조의2제1항. 아동ㆍ청소년에 대한 성착취 목적 대화 등 중 ‘3년 이하’. -/
abbrev bound15s2p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조의2제1항. 아동ㆍ청소년에 대한 성착취 목적 대화 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조의2제2항. 아동ㆍ청소년에 대한 성착취 목적 대화 등 중 ‘19세 이상’. -/
abbrev bound15s2p2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제15조의2제2항. 아동ㆍ청소년에 대한 성착취 목적 대화 등 중 ‘16세 미만’. -/
abbrev bound15s2p2n2 (age : Nat) : Prop :=
  age < 16

/-- 제16조. 피해자 등에 대한 강요행위 중 ‘7년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 7

/-- 제20조제3항. 공소시효에 관한 특례 중 ‘13세 미만’. -/
abbrev bound20p3 (age : Nat) : Prop :=
  age < 13

/-- 제21조제5항. 형벌과 수강명령 등의 병과 중 ‘6개월 이내’. -/
abbrev bound21p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제5항. 수사 및 재판 절차 등에서의 배려 중 ‘19세미만’. -/
abbrev bound25p5 (age : Nat) : Prop :=
  age < 19

/-- 제25조의2제1항. 아동ㆍ청소년대상 디지털 성범죄의 수사 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제25조의4제2항. 아동ㆍ청소년대상 디지털 성범죄에 대한 긴급 신분비공개수사 중 ‘48시간 이내’. -/
abbrev bound25s4p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제25조의5제2항. 아동ㆍ청소년대상 디지털 성범죄에 대한 긴급 신분위장수사 중 ‘48시간 이내’. -/
abbrev bound25s5p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제25조의6. 아동ㆍ청소년대상 디지털 성범죄에 대한 신분비공개수사 또는 신분위장수사로 수집한 증거 및 자료 등의 사용제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의2제1항. 영상녹화물의 증거능력 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제4항. 비밀누설 금지 중 ‘7년 이하’. -/
abbrev bound31p4 (years : Nat) : Prop :=
  years ≤ 7

/-- 제31조제4항. 비밀누설 금지 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31p4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조. 양벌규정 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제2항. 아동ㆍ청소년대상 성범죄의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item13s2 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item13s2 ∨ item14 ∨ item15 ∨ item16

/-- 제38조제3항. 성매매 피해아동ㆍ청소년에 대한 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제3항. 피해아동ㆍ청소년 등에 대한 보호처분의 판결 등 중 ‘3회 이내’. -/
abbrev bound42p3 (times : Nat) : Prop :=
  times ≤ 3

/-- 제42조제3항. 피해아동ㆍ청소년 등에 대한 보호처분의 판결 등 중 ‘6개월 이내’. -/
abbrev bound42p3n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조제1항. 가해아동ㆍ청소년의 처리 중 ‘10세 이상 14세 미만’. -/
abbrev bound44p1 (age : Nat) : Prop :=
  age ≥ 10 ∧ age < 14

/-- 제44조제2항. 가해아동ㆍ청소년의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제2항. 가해아동ㆍ청소년의 처리 중 ‘14세 이상 16세 미만’. -/
abbrev bound44p2 (age : Nat) : Prop :=
  age ≥ 14 ∧ age < 16

/-- 제49조제1항. 등록정보의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제1항. 등록정보의 고지 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제3항제1호. 등록정보의 고지 중 ‘1개월 이내’. -/
abbrev bound50p3i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제50조제3항제2호. 등록정보의 고지 중 ‘1개월 이내’. -/
abbrev bound50p3i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제50조제3항제3호. 등록정보의 고지 중 ‘1개월 이내’. -/
abbrev bound50p3i3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제51조제2항. 고지명령의 집행 중 ‘14일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제52조제2항. 공개명령의 집행 중 ‘14일 이내’. -/
abbrev bound52p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제53조제1항. 계도 및 범죄정보의 공표 중 ‘2회 이상’. -/
abbrev bound53p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제57조제1항. 성범죄의 경력자 점검ㆍ확인 중 ‘1회 이상’. -/
abbrev bound57p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제57조제3항. 성범죄의 경력자 점검ㆍ확인 중 ‘1회 이상’. -/
abbrev bound57p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제57조제4항. 성범죄의 경력자 점검ㆍ확인 중 ‘1회 이상’. -/
abbrev bound57p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제58조제3항. 취업자의 해임요구 등 중 ‘1개월 이내’. -/
abbrev bound58p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제61조제3항. 보호관찰 중 ‘2년 이상 5년 이하’. -/
abbrev bound61p3 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 5

/-- 제63조제2항. 보호관찰 대상자의 신고 의무 중 ‘10일 이내’. -/
abbrev bound63p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제65조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제65조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제65조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound65p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제65조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제65조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound65p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound65p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제4항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount65p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제65조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조. 벌칙 중 ‘3년 이하’. -/
abbrev bound66 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제2항제2호. 과태료 중 ‘1개월 이내’. -/
abbrev bound67p2i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제67조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount67p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제67조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount67p4 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ChildSexProtection
