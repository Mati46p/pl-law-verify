import PlLaw.Ext

/-! DU/1997/753: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_753
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1963/114" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1972/166" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1989/435" => .uchylony
  | "DU/1989/436" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/491" => .uchylony
  | "DU/1992/17" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/213" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/443" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1996/347" => .uchylony
  | "DU/1996/402" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/55" => .uchylony
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/688" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨139, "DU/1997/679"⟩, ⟨266, "DU/1997/678"⟩, ⟨267, "DU/1997/471"⟩, ⟨267, "DU/1997/604"⟩, ⟨267, "DU/1997/679"⟩, ⟨268, "DU/1997/557"⟩, ⟨268, "DU/1997/604"⟩, ⟨268, "DU/1997/679"⟩, ⟨272, "DU/1990/306"⟩, ⟨272, "DU/1993/213"⟩, ⟨278, "DU/1997/471"⟩, ⟨278, "DU/1997/604"⟩, ⟨278, "DU/1997/679"⟩, ⟨284, "DU/1997/678"⟩, ⟨285, "DU/1982/214"⟩, ⟨285, "DU/1984/187"⟩, ⟨285, "DU/1988/132"⟩, ⟨285, "DU/1989/178"⟩, ⟨285, "DU/1990/121"⟩, ⟨285, "DU/1991/234"⟩, ⟨285, "DU/1991/400"⟩, ⟨285, "DU/1991/425"⟩, ⟨285, "DU/1992/254"⟩, ⟨285, "DU/1992/451"⟩, ⟨285, "DU/1994/704"⟩, ⟨285, "DU/1995/640"⟩, ⟨285, "DU/1996/496"⟩, ⟨285, "DU/1997/604"⟩, ⟨285, "DU/1974/141"⟩, ⟨301, "DU/1995/443"⟩, ⟨301, "DU/1997/604"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨263, "DU/1992/17"⟩, ⟨263, "DU/1963/114"⟩, ⟨266, "DU/1997/55"⟩, ⟨266, "DU/1997/153"⟩, ⟨266, "DU/1997/688"⟩, ⟨266, "DU/1970/134"⟩, ⟨267, "DU/1994/25"⟩, ⟨267, "DU/1994/355"⟩, ⟨267, "DU/1994/421"⟩, ⟨267, "DU/1994/509"⟩, ⟨267, "DU/1995/163"⟩, ⟨267, "DU/1995/406"⟩, ⟨267, "DU/1985/137"⟩, ⟨268, "DU/1994/70"⟩, ⟨268, "DU/1994/509"⟩, ⟨268, "DU/1995/163"⟩, ⟨268, "DU/1985/138"⟩, ⟨272, "DU/1989/435"⟩, ⟨272, "DU/1996/347"⟩, ⟨278, "DU/1994/25"⟩, ⟨278, "DU/1994/355"⟩, ⟨278, "DU/1994/421"⟩, ⟨278, "DU/1994/509"⟩, ⟨278, "DU/1995/163"⟩, ⟨278, "DU/1995/406"⟩, ⟨278, "DU/1985/137"⟩, ⟨284, "DU/1997/55"⟩, ⟨284, "DU/1997/153"⟩, ⟨284, "DU/1997/688"⟩, ⟨284, "DU/1970/134"⟩, ⟨285, "DU/1989/24"⟩, ⟨285, "DU/1996/402"⟩, ⟨301, "DU/1972/166"⟩, ⟨301, "DU/1989/436"⟩, ⟨301, "DU/1991/491"⟩, ⟨301, "DU/1996/44"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_753
