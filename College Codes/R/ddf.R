group_a = c(70, 75, 68, 72, 74, 71, 69)
group_b = c(78, 82, 80, 76, 85, 79, 83)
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
