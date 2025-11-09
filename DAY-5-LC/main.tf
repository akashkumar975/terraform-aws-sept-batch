resource "aws_instance" "first_instance" {

  
  ami           =  "ami-02f97949d306b597a" #"ami-0c55b159cbfafe1f0"#
  instance_type = "t2.micro"
  tags = {
    Name = "Dev"
  }

lifecycle {
    ignore_changes =[tags] 
  }

}
