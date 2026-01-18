import argparse

from contextlib import ExitStack
from dataclasses import dataclass
from typing import TextIO

import piconet.tokenizer._build as _build

from piconet.tokenizer.vocab import Vocab


@dataclass
class TokenizerConfig:
    vocab_size: int
    eod_token: str
    special_tokens: set[str]


def build_vocab(files: list[TextIO], config: TokenizerConfig) -> Vocab:
    return _build.build_vocab(files, config)


def _open_paths():
    "Walk through the list of data files & directories and open paths"
    ...


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("data", action="append")
    parser.add_argument("-s", "--vocab-size", type=int)
    parser.add_argument("-o", "--output", type=str)
    parser.add_argument("-e", "--end-of-doc-token", type=str, default="<|end|>")
    parser.add_argument("-t", "--special-token", type=str, action="append")
    args = parser.parse_args()

    exit_stack = ExitStack()
    with exit_stack:
        build_vocab(
            list(map(lambda x: exit_stack.enter_context(open(x)), args.data)),
            TokenizerConfig(
                vocab_size=args.vocab_size,
                eod_token=args.eod_token,
                special_tokens=set(args.special_token),
            ),
        )


if __name__ == "__main__":
    main()
