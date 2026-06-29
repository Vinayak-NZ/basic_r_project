## ---- process-data

# label gender variable
data_bfi$gender_rl <- ifelse(data_bfi$gender == 1, "male", "female")

# remove responses with missingness
data_bfi_complete <- data_bfi[complete.cases(data_bfi), ]
