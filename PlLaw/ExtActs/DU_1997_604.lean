import PlLaw.Ext

/-! DU/1997/604: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_604
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1972/166" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1989/436" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/312" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/246" => .uchylony
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/470" => .uchylony
  | "DU/1991/491" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/205" => .uchylony
  | "DU/1993/213" => .obowiazujacy
  | "DU/1994/224" => .uchylony
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/48" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/593" => .obowiazujacy
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/443" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/297" => .uchylony
  | "DU/1997/443" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨72, "DU/1964/296"⟩, ⟨80, "DU/1995/654"⟩, ⟨80, "DU/1996/32"⟩, ⟨80, "DU/1996/110"⟩, ⟨80, "DU/1997/183"⟩, ⟨80, "DU/1982/210"⟩, ⟨169, "DU/1989/104"⟩, ⟨169, "DU/1990/86"⟩, ⟨169, "DU/1996/118"⟩, ⟨171, "DU/1995/443"⟩, ⟨174, "DU/1982/214"⟩, ⟨174, "DU/1984/187"⟩, ⟨174, "DU/1988/132"⟩, ⟨174, "DU/1989/178"⟩, ⟨174, "DU/1990/121"⟩, ⟨174, "DU/1991/234"⟩, ⟨174, "DU/1991/400"⟩, ⟨174, "DU/1991/425"⟩, ⟨174, "DU/1992/254"⟩, ⟨174, "DU/1992/451"⟩, ⟨174, "DU/1994/704"⟩, ⟨174, "DU/1995/640"⟩, ⟨174, "DU/1996/496"⟩, ⟨175, "DU/1996/367"⟩, ⟨175, "DU/1997/471"⟩, ⟨176, "DU/1996/367"⟩, ⟨176, "DU/1997/471"⟩, ⟨179, "DU/1996/367"⟩, ⟨179, "DU/1997/557"⟩, ⟨182, "DU/1993/213"⟩, ⟨182, "DU/1994/593"⟩, ⟨182, "DU/1995/59"⟩, ⟨182, "DU/1996/367"⟩, ⟨187, "DU/1995/640"⟩, ⟨187, "DU/1997/554"⟩, ⟨192, "DU/1994/593"⟩, ⟨193, "DU/1996/350"⟩, ⟨193, "DU/1996/638"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨34, "DU/1990/297"⟩, ⟨80, "DU/1995/288"⟩, ⟨155, "DU/1985/98"⟩, ⟨171, "DU/1972/166"⟩, ⟨171, "DU/1989/436"⟩, ⟨171, "DU/1991/491"⟩, ⟨171, "DU/1996/44"⟩, ⟨174, "DU/1989/24"⟩, ⟨174, "DU/1996/402"⟩, ⟨175, "DU/1994/48"⟩, ⟨175, "DU/1995/163"⟩, ⟨175, "DU/1984/241"⟩, ⟨176, "DU/1994/25"⟩, ⟨176, "DU/1994/355"⟩, ⟨176, "DU/1994/421"⟩, ⟨176, "DU/1994/509"⟩, ⟨176, "DU/1995/163"⟩, ⟨176, "DU/1995/406"⟩, ⟨176, "DU/1985/137"⟩, ⟨179, "DU/1994/70"⟩, ⟨179, "DU/1994/509"⟩, ⟨179, "DU/1995/163"⟩, ⟨179, "DU/1985/138"⟩, ⟨182, "DU/1991/470"⟩, ⟨182, "DU/1985/98"⟩, ⟨186, "DU/1994/224"⟩, ⟨186, "DU/1997/443"⟩, ⟨186, "DU/1991/246"⟩, ⟨187, "DU/1993/205"⟩, ⟨187, "DU/1997/297"⟩, ⟨187, "DU/1997/443"⟩, ⟨192, "DU/1995/368"⟩, ⟨193, "DU/1997/153"⟩, ⟨206, "DU/1990/312"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_604
