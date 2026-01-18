#define PY_SSIZE_T_CLEAN
#include <Python.h>

/* Python Integration */

static PyObject * build_vocab(PyObject *self, PyObject *args) {
  Py_BEGIN_ALLOW_THREADS
  Py_END_ALLOW_THREADS

  return PyDict_New();
}

static PyMethodDef _BuildMethods[] = {
  {"build_vocab", build_vocab, METH_VARARGS, "Build a vocabulary"},
  {NULL, NULL, 0, NULL},
};

static struct PyModuleDef _buildmodule =  {
  PyModuleDef_HEAD_INIT,
  "_build",
  NULL,
  -1,
  _BuildMethods,
};

PyMODINIT_FUNC
PyInit__build(void)
{
  return PyModule_Create(&_buildmodule);
}


/* Tokenizer Implementation */

// GPT2 pretokenization pattern
// '(?:[sdmt]|ll|ve|re)| ?\p{L}+| ?\p{N}+| ?[^\s\p{L}\p{N}]+|\s+(?!\S)|\s+
