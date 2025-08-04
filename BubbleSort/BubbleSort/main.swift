import Foundation

func bubbleSort(_ nums: inout [Int]) {
  let n = nums.count
  var swapped: Bool
  
  for i in 0..<n { // 1<5
    swapped = false
    
    for j in 0..<(n-i-1) { //5-2-1 = 2
      if nums[j] > nums[j+1] { // 1, 2
        let temp = nums[j]
        nums[j] = nums[j+1]
        nums[j+1] = temp
        swapped = true // 12, 22, 25, 34, 64
      }
    }
    
    if !swapped {
      break
    }
  }
}

var numbers = [64, 34, 25, 12, 22]
print("Before sorting: \(numbers)")
bubbleSort(&numbers)
print("After sorting: \(numbers)")
