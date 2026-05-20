Salon System Phase 2

Files:
- login.html = หน้า Login พนักงาน/เจ้าของ
- index.html = โปรแกรมร้านพร้อม Role/Branch control
- phase2_auth_setup.sql = SQL สำหรับ Supabase

Important:
1) Upload login.html + index.html together with your existing working register-jimmy.html/register-glam.html/register-ladda.html.
2) If this ZIP contains register files that still have old Supabase keys, replace them with the register files that already work on your computer.
3) Staff login:
   admin / 1234  = owner
   jimmy / 1234  = manager branch 1
   glam / 1234   = staff branch 2
   ladda / 1234  = staff branch 3
4) First time on each computer: open login.html, open Supabase setup, paste URL + anon public key, then login.

Security note:
This is MVP login for internal shop use. Passwords are plaintext in Supabase. The next production upgrade should use Supabase Auth and hashed passwords.
