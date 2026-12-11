group_a = c(65, 68, 70, 66, 69, 67, 71, 64)
group_b = c(72, 75, 78, 74, 77, 76, 73, 79)
cat("Mean of group a: ", mean(group_a), "\n")
cat("Mean of group b: ", mean(group_b), "\n")
result = t.test(group_a, group_b, alternative = "two.sided", var.equal = FALSE, 
                conf.level = 0.95)
print(result)
if(result$p.value<0.05){
  cat("Reject HO: the population mean differ \n")
}else{
  cat("Do not reject HO: insufficient evidence of a difference in population in mean\n")
}
