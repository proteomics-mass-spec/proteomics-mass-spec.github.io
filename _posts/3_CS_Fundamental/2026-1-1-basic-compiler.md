---
layout: post
title: Glossary - Computer architecture
status: not_started
categories: computer_system
author: exma23
---

# 1. Compiler fundamentals
Compiler vs interpreter
Compiler architecture
Compiler frontend and backend
Compilation pipeline
Lexical analysis
Syntax analysis
Abstract syntax tree (AST)
Intermediate representation (IR)
Code generation
Runtime

# 2. Compiler optimization
Constant folding
Constant propagation
Dead code elimination
Common subexpression elimination
Loop optimization
Loop unrolling
Loop fusion
Function inlining
Instruction scheduling
Register allocation
Data-flow analysis
Static single assignment (SSA)

# 3. Intermediate representation
Abstract syntax tree vs IR
Control-flow graph
Data-flow graph
Static single assignment (SSA)
LLVM IR
MLIR
Lowering and transformation passes

# 4. JIT and compilation strategies
Ahead-of-time compilation (AOT)
Just-in-time compilation (JIT)
Tracing-based compilation
Bytecode-based compilation
Specialization
Dynamic shapes and static shapes
Compilation cache
Runtime code generation

# 5. Compiler for numerical computing
Array and tensor computation graphs
Operator fusion
Loop fusion
Kernel fusion
Automatic vectorization
Parallel code generation
CPU code generation
GPU code generation
Memory optimization
Kernel generation
Shape specialization

# 6. Python JIT compilers
Numba compiler architecture
Numba JIT compilation
LLVM backend
Numba parallelization
Python tracing and compilation

# 7. CuPy and GPU Kernel Compilation
CuPy ndarray and GPU execution
NumPy vs CuPy execution model
Element-wise and reduction operations
CuPy kernel generation
ElementwiseKernel
ReductionKernel
RawKernel
RawModule
CUDA C++ compilation with NVRTC
Runtime compilation and caching
Custom GPU kernel development
Kernel fusion
CPU-GPU data transfer
CUDA streams and asynchronous execution
GPU kernel performance optimization

# 8. PyTorch and PyTorch Compiler
PyTorch tensor operations
Eager execution model
Autograd and computational graph
Dynamic computational graphs
torch.compile
TorchDynamo
FX Graph
Graph capture and graph breaks
AOTAutograd
TorchInductor
Operator fusion and kernel fusion
Triton backend
CPU and GPU code generation
Compilation overhead and caching
Eager vs compiled execution
PyTorch compiler performance optimization

# 9. JAX Basics
JAX arrays and jax.numpy
Basic array operations
JAX vs PyTorch
JAX automatic differentiation (grad)
Vectorization with vmap
JIT compilation with jax.jit
Basic CPU and GPU execution

# 10. Reference for compiler labs
LLVM Kaleidoscope Tutorial
Numba Compiler Documentation
CuPy Documentation
PyTorch Compiler Documentation
JAX Documentation
Triton Tutorials