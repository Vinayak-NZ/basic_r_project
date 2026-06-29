## ---- analyse-data

# take average of agreeableness variables
data_bfi_complete$a_mean <- 
  rowMeans(data_bfi_complete[, c("A1","A2","A3","A4","A5")])

# t-test for agreeableness (male vs female)
t_test_a_gender <- t.test(a_mean ~ gender_rl, 
                          data = data_bfi_complete)

# p-value check
isTRUE(t_test_a_gender$p.value < .05)
