from io import StringIO

from tokenizer.build import build_vocab, TokenizerConfig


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
