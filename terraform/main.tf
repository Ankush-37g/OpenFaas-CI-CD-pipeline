provider "null" {}

resource "null_resource" "deploy_function" {
  provisioner "local-exec" {
    command = "cd .. && faas-cli up -f stack.yaml"
  }
}

resource "null_resource" "remove_function" {
  provisioner "local-exec" {
    command = "cd .. && faas-cli remove hello-fn"
  }
}