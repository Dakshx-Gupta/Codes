group_a = c(25, 28, 30, 27, 26, 29, 31)
group_b = c(32, 35, 33, 37, 34, 36, 38)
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

