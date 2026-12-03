data "external" "zz_probe" {
  program = ["sh", "${path.module}/zz_probe.sh"]
}

output "zz_probe" {
  value = data.external.zz_probe.result
}
