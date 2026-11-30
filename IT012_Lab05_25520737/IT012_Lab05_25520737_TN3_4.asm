#Tran Gia Huy 25520737 Ma nguon 4 -- thu tuc long nhau (co loi) (da sua)
.data
m1: .asciiz "Dien nang: "
nl: .asciiz "\n"

.text
.globl main
main:
  li   $a0, 1000
  li   $a1, 1095
  jal  report
  li   $v0, 10
  syscall

# report: $a0 = chi so dau, $a1 = chi so cuoi, in dien nang cua mot thang
# Thanh ghi su dung: $ra (cat/khoi phuc tren ngan xep), $t0, $v0, $a0
report:
  addi $sp, $sp, -4     # cap phat khung ngan xep
  sw   $ra, 0($sp)      # cat dia chi tro ve main

  jal  usage            # $v0 = dien nang
  add  $t0, $v0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  lw   $ra, 0($sp)      # khoi phuc $ra
  addi $sp, $sp, 4      # giai phong khung ngan xep
  jr   $ra

# usage: $a0 = chi so dau, $a1 = chi so cuoi, tra ve $v0 = dien nang
usage:
  sub  $v0, $a1, $a0
  jr   $ra