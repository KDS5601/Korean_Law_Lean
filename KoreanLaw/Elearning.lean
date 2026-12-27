import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 이러닝(전자학습)산업 발전 및 이러닝 활용 촉진에 관한 법률 -/

namespace KoreanLaw.Elearning

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«이러닝» : LegalTerm .elearning :=
  ⟨"이러닝", "제2조제1호", "“이러닝”이란 전자적 수단, 정보통신, 전파, 방송, 인공지능, 가상현실 및 증강현실 관련 기술을 활용하여 이루어지는 학습을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«이러닝콘텐츠» : LegalTerm .elearning :=
  ⟨"이러닝콘텐츠", "제2조제2호", "“이러닝콘텐츠”란 전자적 방식으로 처리된 부호ㆍ문자ㆍ도형ㆍ색채ㆍ음성ㆍ음향ㆍ이미지ㆍ영상 등 이러닝과 관련된 정보나 자료를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«이러닝산업» : LegalTerm .elearning :=
  ⟨"이러닝산업", "제2조제3호", "“이러닝산업”이란 다음 각 목의 업(業)을 말한다.\n가. 이러닝콘텐츠 및 이러닝콘텐츠 운용소프트웨어를 연구ㆍ개발ㆍ제작ㆍ수정ㆍ보관ㆍ전시 또는 유통하는 업\n나. 이러닝의 수행ㆍ평가ㆍ컨설팅과 관련된 서비스업\n다. 그 밖에 이러닝을 수행하는 데에 필요하다고 대통령령으로 정하는 업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«이러닝사업자» : LegalTerm .elearning :=
  ⟨"이러닝사업자", "제2조제4호", "“이러닝사업자”란 이러닝산업과 관련된 경제활동을 하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자유이용정보» : LegalTerm .elearning :=
  ⟨"자유이용정보", "제2조제5호", "“자유이용정보”란 「저작권법」 제7조에 따른 보호받지 못하는 저작물 또는 같은 법 제39조부터 제42조까지의 규정에 따른 보호기간이 만료된 저작물을 말한다"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공공정보» : LegalTerm .elearning :=
  ⟨"공공정보", "제2조제6호", "“공공정보”란 공공기관이 직무상 작성하거나 취득하여 관리하고 있는 문서ㆍ도면ㆍ사진ㆍ필름ㆍ테이프ㆍ슬라이드 및 컴퓨터에 의하여 처리되는 매체 등에 기록된 사항을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«교육기관» : LegalTerm .elearning :=
  ⟨"교육기관", "제2조제7호", "“교육기관”이란 「유아교육법」 제2조제2호에 따른 유치원, 「초ㆍ중등교육법」 제2조에 따른 학교, 「고등교육법」 제2조에 따른 학교 및 「평생교육법」 제2조제2호에 따른 평생교육기관을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .elearning :=
  ⟨"공공기관", "제2조제8호", "“공공기관”이란 국가, 지방자치단체, 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관, 그 밖에 대통령령으로 정하는 기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조제3항. 이러닝사업자의 지식재산권 보호 조치. -/
abbrev precautions (provider measuresAgainstIPInfringement : Prop) : Prop :=
  provider → measuresAgainstIPInfringement

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제3항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.Elearning
