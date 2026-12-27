"""Offline regression tests for choosing effective editions and rebuilding partial rules."""
from contextlib import redirect_stdout
from io import StringIO
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

from bs4 import BeautifulSoup

import check_current as current
import import_laws as laws
import translate_rules as rules


class EditionTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.catalog = self.root / "editions.json"
        self.src = self.root / "Source"
        self.src.mkdir()
        self.listing = self.root / "lsCurrent.html"
        self.listing.write_text("""
            <input id="frm_efCheck" value="N"><p id="totCnt"><span>1</span></p>
            <table class="listTable"><tr><td class="tit">
            <a onclick="lawInfoPop('123','20240101','1','20250201','Y')">예시법</a>
            </td></tr></table>""", encoding="utf-8")
        (self.root / "constitution.html").write_text("""
            <input id="lsNm" value="대한민국헌법"><input id="lsiSeq" value="61603">
            <input id="frm_efYd" value="19880225">""", encoding="utf-8")

    def test_reject_scheduled_or_incomplete_results(self):
        self.assertEqual(current.current_editions(self.root)["예시법"], (123, "20250201"))
        html = self.listing.read_text(encoding="utf-8")
        for bad in [html.replace("'Y'", "'N'"), html.replace("value=\"N\"", "value=\"Y\""),
                    html.replace("<span>1</span>", "<span>0</span>")]:
            self.listing.write_text(bad, encoding="utf-8")
            with self.assertRaises(ValueError):
                current.current_editions(self.root)

    def test_separate_instrument_lists(self):
        html = self.listing.read_text(encoding="utf-8")
        other = self.root / "AB1.html"
        other.write_text('<input id="frm_lsCls" value="AB1">' +
                         html.replace("예시법", "예시법 시행령"), encoding="utf-8")
        self.assertEqual(current.current_list(self.root, "AB1"), {"예시법 시행령": (123, "20250201")})
        self.assertEqual(current.current_list(self.root), {"예시법": (123, "20250201")})
        other.write_text('<input id="frm_lsCls" value="AA1">' + html, encoding="utf-8")
        with self.assertRaises(ValueError):
            current.current_list(self.root, "AB1")

    def test_new_effective_date_and_lower_sequence(self):
        source = '''  ⟨⟨2, 3⟩, false, "", "제2조의3(나이)", #[
    ⟨.paragraph 1, "① 신청자는 10세 이상 14세 미만이어야 한다."⟩]⟩'''
        manual = "namespace KoreanLaw.Sample\n\ndef manual : Nat := 7\n\n"
        for seq, date in [(123, "20250101"), (456, "20250101"), (456, "20250201")]:
            row = ["Sample", "예시법", seq, date, 2, 3, 0, 1, "archive"]
            self.catalog.write_text(json.dumps({"예시": [row]}), encoding="utf-8")
            target = self.root / "Sample.lean"
            target.write_text(manual + rules.MARK + "\n-- 기존 추출문\n", encoding="utf-8")
            new = ["Sample", "예시법", 123, "20250201", 2, 3, 0, 1, "html"]
            with (patch.object(current.laws, "CATALOG", self.catalog),
                  patch.object(current.laws, "ROOT", self.src),
                  patch.object(current, "replacement", return_value=(new, source)) as convert,
                  patch.object(sys, "argv", ["check_current.py", "--html-dir", str(self.root), "--update"]),
                  redirect_stdout(StringIO())):
                current.main()
                current.main()
                convert.assert_called_once()
            result = target.read_text(encoding="utf-8")
            self.assertTrue(result.startswith(manual))
            self.assertIn("제2조의3제1항.", result)
            self.assertIn("age ≥ 10 ∧ age < 14", result)
            self.assertNotIn("기존 추출문", result)
            self.assertEqual(json.loads(self.catalog.read_text(encoding="utf-8"))["예시"], [new])

    def test_no_partial_writes_on_error(self):
        rows = [[module, title, 1, "20240101", 1, 1, 0, 1, "archive"]
                for module, title in [("First", "예시법"), ("Second", "다른법")]]
        original = json.dumps({"예시": rows})
        self.catalog.write_text(original, encoding="utf-8")
        (self.root / "First.lean").write_text("namespace First\nend First\n", encoding="utf-8")
        updated = {"예시법": (2, "20250101"), "다른법": (3, "20250101")}
        with (patch.object(current.laws, "CATALOG", self.catalog),
              patch.object(current.laws, "ROOT", self.src),
              patch.object(current, "current_editions", return_value=updated),
              patch.object(current, "replacement", side_effect=[(rows[0], "new"), ValueError()]),
              patch.object(sys, "argv", ["check_current.py", "--update"]),
              redirect_stdout(StringIO()), self.assertRaises(ValueError)):
            current.main()
        self.assertEqual(self.catalog.read_text(encoding="utf-8"), original)
        self.assertFalse((self.src / "First.lean").exists())


class ArticleTest(unittest.TestCase):
    def test_only_a_transfer_note_remains(self):
        body = BeautifulSoup("""
            <p class="pty1_p4"><label>제13조의2</label></p>
            <p class="pty1_de2">[제14조로 이동 &lt;2007. 12. 27.&gt;]</p>""", "lxml")
        article = laws.split_article(body, laws.lines(body))
        self.assertIn('⟨.note, "[제14조로 이동 <2007. 12. 27.>]"⟩', article)
        self.assertNotIn(".body", article)
        with self.assertRaises(ValueError):
            laws.split_article(body, "제13조의2\n[잘린 문장]")

    def test_deletion_in_plain_text(self):
        def marked(text):
            return laws.marked_deleted(BeautifulSoup("<p>" + text + "</p>", "lxml"))
        self.assertTrue(marked("제24조 삭제 &lt;1997ㆍ12ㆍ24&gt;"))
        self.assertFalse(marked("제24조(삭제 요청) 개인정보를 삭제하여야 한다."))

    def test_detail_numbers_preserve_original_parentheses(self):
        body = BeautifulSoup("""
            <p class="pty1_p4"><label>제2조</label> 다음과 같다.</p>
            <p class="pty1_de4_1">1) 첫째</p>
            <p class="pty1_de4_1">(12) 둘째</p>""", "lxml")
        article = laws.split_article(body, laws.lines(body))
        self.assertIn('⟨.detail 1, "1) 첫째"⟩', article)
        self.assertIn('⟨.detail 12, "(12) 둘째"⟩', article)

    def test_relocated_article_with_possessive(self):
        body = BeautifulSoup("""
            <p class="pty1_p4"><label>제42조</label></p>
            <p class="pty1_de2">[종전의 제42조는 제40조로 이동 &lt;2011. 5. 30.&gt;]</p>""", "lxml")
        article = laws.split_article(body, laws.lines(body))
        self.assertIn('.note, "[종전의 제42조는 제40조로 이동', article)
        self.assertNotIn(".body", article)

    def test_continuation_of_subitem_and_detail(self):
        body = BeautifulSoup("""
            <p class="pty1_p4"><label>제3조</label> 다음 각 호와 같다.</p>
            <p class="pty1_de2h">1. 재산</p>
            <p class="pty1_de3">가. 토지</p>
            <p class="pty1_de3">개별공시지가</p>
            <p class="pty1_de3">나. 주식</p>
            <p class="pty1_de4_1">1) 세율</p>
            <p class="pty1_de3">3억원 이하 20퍼센트</p>""", "lxml")
        article = laws.split_article(body, laws.lines(body))
        self.assertEqual(article.count(".subitem"), 2)
        self.assertIn(r'가. 토지\n개별공시지가', article)
        self.assertIn(r'.detail 1, "1) 세율\n3억원 이하 20퍼센트"', article)
        body.select_one(".pty1_de3").decompose()
        with self.assertRaises(ValueError):
            laws.split_article(body, laws.lines(body))

    def test_extended_paragraph_numbers(self):
        body = BeautifulSoup("""
            <p class="pty1_p4"><label>제9조</label> ① 첫 항이다.</p>
            <p class="pty1_de2_1">㉑ 3년 이상으로 한다.</p>
            <p class="pty1_de2_1">㊱ 4명 이하로 한다.</p>""", "lxml")
        article = laws.split_article(body, laws.lines(body))
        self.assertIn('.paragraph 21, "㉑', article)
        self.assertIn('.paragraph 36, "㊱', article)

    def test_unnumbered_body(self):
        source = '  ⟨⟨0, 0⟩, false, "", "본문", #[\n    ⟨.body, "서력기원으로 한다."⟩]⟩'
        row, = rules.articles(source)
        self.assertEqual(row[:2], ("본문", "0"))

    def test_lettered_detail_needs_parent(self):
        body = BeautifulSoup("""
            <p class="pty1_p4"><label>제2조</label> 다음과 같다.</p>
            <p class="pty1_de4_1">2) 세율</p>
            <p class="pty1_de4_1">가) 해당하는 경우</p>
            <p class="pty1_de4_1">나) 그 밖의 경우</p>""", "lxml")
        article = laws.split_article(body, laws.lines(body))
        self.assertIn(r'2) 세율\n가) 해당하는 경우\n나) 그 밖의 경우', article)
        body.select_one(".pty1_de4_1").decompose()
        with self.assertRaises(ValueError):
            laws.split_article(body, laws.lines(body))

    def test_tax_table_transcription(self):
        text = "종합소득 과세표준 세율\n10억원 초과 @@LATEX@@10억원을 초과하는 금액의 45퍼센트@@/LATEX@@"
        fixed = laws.accessible_table("123278409", text)
        self.assertIn("3억8,406만원 + (10억원을 초과하는 금액의 45퍼센트)", fixed)
        self.assertNotIn("@@", fixed)
        self.assertEqual(laws.accessible_table("123278409", fixed), fixed)
        with self.assertRaises(ValueError):
            laws.accessible_table("123278409", "종합소득 과세표준 세율\n1,400만원 이하 6퍼센트")
        with self.assertRaises(ValueError):
            laws.accessible_table("22185101", "공제액\n@@LATEX@@미완성")


class RuleTest(unittest.TestCase):
    def test_shared_predicate_and_local_definition(self):
        names = rules.declarations.defined_names
        self.assertEqual(names("정의",
            '② 이 법에서 연령을 표시한 경우 “○○세부터”란 그 해의 처음을, “○○세까지”란 그 해의 끝을 말한다.'),
            ["○○세부터", "○○세까지"])
        self.assertEqual(names("보수", '제1항의 “기본급여”란 봉급을, “특별급여”란 수당을 말한다.'),
                         ["기본급여", "특별급여"])
        self.assertEqual(names("기본원칙", '사용을 금지한다. 이 경우 “사적 경비”라 함은 생활비를 말한다.'),
                         ["사적 경비"])
        self.assertEqual(names("기본원칙", '“사적 경비”로 지출하여서는 아니 된다.'), [])

    def test_distinct_local_bodies_and_people(self):
        clauses = [
            ("제1조", "", "설치", [("body", "시ㆍ군ㆍ구 인구감소지역대응위원회(이하 “시ㆍ군ㆍ구위원회”라 한다)를, "
              "시ㆍ도지사 소속으로 시ㆍ도 인구감소지역대응위원회(이하 “시ㆍ도위원회”라 한다)를 조례로 정하는 바에 따라 둘 수 있다.")]),
            ("제2조", "", "설치", [("body", "여성농업인육성정책심의회(이하 “심의회”라 한다)를 각각 둔다.")]),
            ("제3조", "", "설립", [("body", "직능단체 연합회(이하 “연합회”라 한다)를 설립할 수 있다.")]),
            ("제4조", "", "재판연구원", [("body", "각급 법원에 재판연구원을 둘 수 있다.")]),
            ("제5조", "", "설치", [("body", "군사경찰실이나 군사경찰단을 둔다.")]),
        ]
        self.assertCountEqual([(x.name, x.kind) for x in rules.declarations.symbols(clauses)], [
            ("시ㆍ군ㆍ구 인구감소지역대응위원회", "optional"), ("시ㆍ도 인구감소지역대응위원회", "optional"),
            ("여성농업인육성정책심의회", "required"), ("직능단체 연합회", "optional"),
            ("군사경찰실", "qualified"), ("군사경찰단", "qualified")])

    def test_appointed_bodies_and_optional_branches(self):
        clauses = [
            ("제1조", "", "설치", [("body", "행정안전부장관 소속으로 중대범죄수사청을 둔다.")]),
            ("제2조", "", "설치", [("body", "지방중대범죄수사청(이하 “지방수사청”이라 한다)을 둘 수 있다.")]),
            ("제3조", "", "구성", [("body", "학교운영위원회를 구성ㆍ운영하여야 한다.")]),
            ("제4조", "", "지원", [("body", "자동화지원센터와 정보화지원센터를 설치ㆍ운영할 수 있다.")]),
            ("제5조", "", "보고", [("body", "학교운영위원회를 두고 있는 기관은 보고한다.")]),
            ("제6조", "", "설치", [("body", "육군에 육군본부, 해군에 해군본부, 공군에 공군본부를 두고, 해병대에 해병대사령부를 둔다.")]),
        ]
        self.assertCountEqual([(x.name, x.kind) for x in rules.declarations.symbols(clauses)], [
            ("중대범죄수사청", "required"), ("지방중대범죄수사청", "optional"),
            ("학교운영위원회", "required"), ("자동화지원센터", "optional"), ("정보화지원센터", "optional"),
            ("육군본부", "required"), ("해군본부", "required"), ("공군본부", "required"), ("해병대사령부", "required")])

    def test_council_and_institutions(self):
        clauses = [
            ("제1조", "", "설치", [("body", "총무처 소속으로 자문협의회를 둘 수 있다.")]),
            ("제2조", "", "설립", [("body", "자료진흥원(이하 “진흥원”이라 한다)을 설립한다.")]),
            ("제3조", "", "설치", [("body", "가청은 가원에, 나청은 나원에 대응하여 각각 설치한다.")]),
            ("제4조", "", "보고", [("body", "자문협의회에 보고하고 자료진흥원에 통지한다.")]),
        ]
        self.assertCountEqual([(x.name, x.kind) for x in rules.declarations.symbols(clauses)],
                              [("자문협의회", "optional"), ("자료진흥원", "required"),
                               ("가청", "required"), ("나청", "required")])

    def test_old_definitions_without_headings(self):
        names = rules.declarations.defined_names
        self.assertEqual(names("제2조", "본법에서 귀속재산이라 함은 이양된 재산을 지칭한다."), ["귀속재산"])
        self.assertEqual(names("정의", "본법에서 상법이라 함은 신법을 말하며 구법이라 함은 종전 법을 말한다."),
                         ["상법", "구법"])
        self.assertEqual(names("제3조", "본법에서 규정한 재산을 말한다."), [])

    def test_declarations_without_partial_rules(self):
        manual = "namespace KoreanLaw.Sample\n\ndef manual : Nat := 7\n\nend KoreanLaw.Sample\n"
        source = '''  ⟨⟨2, 0⟩, false, "", "제2조(정의)", #[
    ⟨.body, "이 법에서 사용하는 용어의 뜻은 다음과 같다."⟩,
    ⟨.item ⟨1, 0⟩, "1. “분쟁”이란 다음 각 목의 사유를 말한다. 다만, 합의가 있으면 제외한다."⟩,
    ⟨.subitem "가", "가. 계약의 해지"⟩,
    ⟨.item ⟨1, 2⟩, "1의2. “재결(裁決)”이란 위원회의 판단을 말한다."⟩]⟩'''
        result = rules.refresh("Sample", manual, source)
        self.assertEqual(result, rules.refresh("Sample", result, source))
        self.assertIn("def «정의».«분쟁» : LegalTerm .sample", result)
        self.assertIn("합의가 있으면 제외한다.\\n가. 계약의 해지", result)
        self.assertIn('⟨"재결", "제2조제1호의2"', result)
        self.assertNotIn("«재결(裁決)»", result)
        changed = rules.refresh("Sample", result, source.replace("분쟁", "다툼"))
        self.assertNotIn("분쟁", changed)
        self.assertIn("«다툼»", changed)
        self.assertIn("def manual : Nat := 7", changed)
        self.assertNotIn("LegalTerm", rules.refresh("Sample", changed, source.replace("false", "true")))
        with self.assertRaises(ValueError):
            rules.refresh("Sample", result.replace(rules.declarations.END, ""), source)

    def test_institutions_are_distinct_and_keep_conditions(self):
        clauses = [
            ("제1조", "", "목적", [("body", "이 법은 가위원회를 설치하고 그 운영에 관하여 규정함을 목적으로 한다.")]),
            ("제2조제1항", "", "분쟁 조정위원회의 설치", [
                ("paragraph 1", "① 중앙 분쟁 조정위원회를 두고, 지방 분쟁 조정위원회를 둔다.")]),
            ("제2조제2항", "", "분쟁 조정위원회의 설치", [
                ("paragraph 2", "② 분과위원회 및 소위원회를 둘 수 있다.")]),
            ("제3조", "", "설치", [("body", "가위원회를 둔다. 다만, 다른 기관에서 대행할 수 있다.")]),
            ("제4조", "", "보고", [("body", "가위원회를 두고 있는 기관은 관련 사항을 보고한다.")]),
            ("제5조", "", "관할", [("body", "도지사에 두는 나위원회에서 심리ㆍ재결한다."),
                              ("item ⟨1, 0⟩", "1. 소속 행정청")]),
        ]
        symbols = list(rules.declarations.symbols(clauses))
        self.assertCountEqual([(s.name, s.kind) for s in symbols], [
            ("중앙 분쟁 조정위원회", "required"), ("지방 분쟁 조정위원회", "required"),
            ("분과위원회", "optional"), ("소위원회", "optional"),
            ("가위원회", "qualified"), ("나위원회", "jurisdiction")])
        self.assertIn("1. 소속 행정청", symbols[-1].wording)
        repeated = [("제6조제" + str(i) + "항", "", "설치", [("body", "가위원회를 둔다.")])
                    for i in (1, 2)]
        first, second = rules.declarations.render("Sample", repeated)
        self.assertIn("«가위원회_제6조제1항»", first)
        self.assertIn("«가위원회_제6조제2항»", second)

    def test_deleted_entries_and_alternatives(self):
        source = '''  ⟨⟨1, 0⟩, true, "", "제1조", #[
    ⟨.body, "삭제 <2023. 1. 1.>"⟩]⟩,
  ⟨⟨2, 0⟩, false, "", "제2조(선택)", #[
    ⟨.body, "다음 각 호의 어느 하나에 해당하는 경우"⟩,
    ⟨.item ⟨1, 0⟩, "1. 신청"⟩,
    ⟨.item ⟨1, 2⟩, "1의2. 동의"⟩,
    ⟨.item ⟨2, 0⟩, "2. 삭제"⟩]⟩
  addenda := #[
    "부칙 5년 이내"
  ]'''
        blocks = list(rules.blocks(source))
        self.assertEqual(len(blocks), 1)
        self.assertIn("item1 ∨ item1s2", blocks[0])
        self.assertNotIn("item2", blocks[0])

    def test_definition_names_on_partial_rules(self):
        source = '''  ⟨⟨2, 0⟩, false, "", "제2조(정의)", #[
    ⟨.body, "이 법에서 사용하는 용어의 뜻은 다음과 같다."⟩,
    ⟨.item ⟨1, 0⟩, "1. “아동”이란 18세 미만인 사람을 말한다."⟩,
    ⟨.item ⟨1, 2⟩, "1의2. “청년”이란 19세 이상 34세 이하인 사람을 말한다."⟩]⟩'''
        child, youth = rules.blocks(source)
        self.assertIn("제2조제1호. ‘아동’의 정의 중 ‘18세 미만’", child)
        self.assertIn("제2조제1호의2. ‘청년’의 정의 중 ‘19세 이상 34세 이하’", youth)
        self.assertEqual(rules.condition_label("정의", '6. "가족" 또는 "유족"이란 사람'),
                         "‘가족’ 또는 ‘유족’의 정의")
        self.assertEqual(rules.condition_label("조정의 신청", '“신청자”는 20세'), "조정의 신청")

    def test_units(self):
        text = "3천만원 이하, 4분의 1 이상, 5년마다, 1억 2천만원 이하, 1년 6개월 이하"
        self.assertEqual([item[-1] for item in rules.local_rules("", text)],
                         ["won ≤ 30000000", "0 < base ∧ 4 * part ≥ 1 * base", "years = 5"])


if __name__ == "__main__":
    unittest.main()
