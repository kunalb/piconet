import re

from io import StringIO

from piconet.tokenizer.build import build_vocab, TokenizerConfig


# GPT2_PRETOKENIZE_PATTERN = re.compile(r"""'(?:[sdmt]|ll|ve|re)| ?\p{L}+| ?\p{N}+| ?[^\s\p{L}\p{N}]+|\s+(?!\S)|\s+""")


EXAMPLE_TEXT="""low low low low low
lower lower widest widest widest
newest newest newest newest newest newest
"""


def test_example():
    vocab_input = StringIO(EXAMPLE_TEXT)
    vocab = build_vocab(
        files=[vocab_input],
        config=TokenizerConfig(
            vocab_size=256 + 1 + 6,
            eod_token="<|EOD|>",
            special_tokens=set(),
        )
    )
    assert(len(vocab) == 263)


def test_build_vocab():
    vocab_input = StringIO("some words repeated with worlds")
    vocab = build_vocab(
        [vocab_input],
        TokenizerConfig(
            vocab_size=260,
            eod_token="<|EOD|>",
            special_tokens=set(),
        )
    )
    assert(len(vocab) == 260)
