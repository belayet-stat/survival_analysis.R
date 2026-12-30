# ১. প্রয়োজনীয় প্যাকেজ ইনস্টল ও লোড
install.packages(c("survival", "survminer", "dplyr"))
library(survival)
library(survminer)
library(dplyr)

# ২. ডেটাসেট লোড
data(lung)

# ৩. Kaplan-Meier Survival Curve তৈরি ও প্লট
km_fit <- survfit(Surv(time, status) ~ sex, data = lung)
ggsurvplot(km_fit, 
           data = lung, 
           pval = TRUE, 
           conf.int = TRUE,
           risk.table = TRUE,
           legend.labs = c("Male", "Female"),
           title = "Kaplan-Meier Survival Curve by Sex")

# ৪. Cox Proportional Hazards Model
cox_model <- coxph(Surv(time, status) ~ age + sex + ph.ecog, data = lung)
summary(cox_model)