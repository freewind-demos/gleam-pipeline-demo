# Gleam 管道操作

## 简介

本 Demo 展示 Gleam 语言中管道操作符 `|>` 的用法。

管道操作符是函数式编程中的重要特性，可以让代码更具可读性。

## 基本原理

管道操作符 `|>` 将前一个函数的输出作为后一个函数的输入，实现链式调用。

## 启动和使用

### 运行环境

- Gleam 1.0+

### 运行

```bash
gleam run
```

## 教程

### 不用管道（嵌套调用）

```gleam
let result = int.to_string(list.fold(list.map(numbers, fn(x) { x * 2 }), 0, int.add))
```

这种写法需要从内向外阅读，代码可读性差。

### 使用管道（链式调用）

```gleam
let result = numbers
  |> list.map(fn(x) { x * 2 })
  |> list.filter(fn(x) { x > 4 })
  |> list.fold(0, int.add)
  |> int.to_string
```

管道操作符让代码从左到右依次执行，更符合自然阅读顺序。

### 管道优势

1. **可读性更好** - 从左到右依次执行
2. **易于调试** - 每一步都可以单独测试
3. **函数组合** - 便于组合简单函数构建复杂逻辑

## 关键代码详解

```gleam
import gleam/io
import gleam/int
import gleam/list

pub fn main() -> Nil {
  let numbers = [1, 2, 3, 4, 5]

  // 使用管道 - 链式调用
  let result = numbers
    |> list.map(fn(x) { x * 2 })      // [2, 4, 6, 8, 10]
    |> list.filter(fn(x) { x > 4 })    // [6, 8, 10]
    |> list.fold(0, int.add)           // 24
    |> int.to_string                   // "24"
  io.println("使用管道: " <> result)

  // 管道 + 匿名函数组合
  let process = fn(x: Int) -> Int {
    x
    |> int.add(10)    // +10
    |> fn(a) { a * 2 }  // *2
    |> fn(a) { a - 5 }  // -5
  }
  io.println("process(5) = " <> int.to_string(process(5)))
}
```

## 总结

- 管道操作符 `|>` 将前一个函数的输出作为后一个函数的输入
- 使代码从左到右依次执行，提高可读性
- 是函数式编程中函数组合的重要工具
- 可以与匿名函数、高阶函数配合使用
