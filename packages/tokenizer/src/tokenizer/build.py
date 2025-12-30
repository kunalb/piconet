import argparse

from typing import TextIO


def build_vocab(files: list[TextIO]):
    ...


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("data", action="append")
    parser.add_argument("-s", "--vocab-size", type=int)
    parser.add_argument("-o", "--output", type=str)
    args = parser.parse_args()


    build_vocab(args.data, )


if __name__ == "__main__":
    main()
