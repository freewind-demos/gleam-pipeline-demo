import gleam/io
import gleam/int
import gleam/list

pub fn main() -> Nil {
  // 管道操作符 |> 将前一个函数的输出作为后一个函数的输入

  let numbers = [1, 2, 3, 4, 5]

  // 使用管道 - 链式调用
  let result2 = numbers
    |> list.map(fn(x) { x * 2 })
    |> list.filter(fn(x) { x > 4 })
    |> list.fold(0, int.add)
    |> int.to_string
  io.println("使用管道: " <> result2)

  // 管道 + 函数组合
  let process = fn(x: Int) -> Int {
    x
    |> int.add(10)
    |> fn(a) { a * 2 }  // 匿名函数代替 multiply
    |> fn(a) { a - 5 }  // 匿名函数代替 subtract
  }
  io.println("process(5) = " <> int.to_string(process(5)))

  // 使用匿名函数
  let numbers2 = [1, 2, 3, 4, 5]
  let result3 = numbers2
    |> list.map(fn(x) { x + 1 })
    |> list.map(fn(x) { x * 2 })
    |> list.fold(0, int.add)
    |> int.to_string
  io.println("匿名函数: " <> result3)

  io.println("=== Demo 完成 ===")
}
