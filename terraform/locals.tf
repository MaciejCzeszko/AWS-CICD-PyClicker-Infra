locals {
  my_ip = trim(data.http.myip.response_body,  " \t\r\n")
}