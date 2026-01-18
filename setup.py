from setuptools import Extension, setup

setup(ext_modules=[
    Extension(
        name="piconet.tokenizer._build",
        sources=["src/piconet/tokenizer/_build.c"],
        extra_compile_args=["-O3"],
    )
])
