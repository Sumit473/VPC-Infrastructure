locals {
  ingress_rules = [
    { port = 22, description = "SSH from anywhere" },
    { port = 80, description = "HTTP from anywhere" }
  ]
}
