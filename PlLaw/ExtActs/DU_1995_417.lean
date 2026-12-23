import PlLaw.Ext

/-! DU/1995/417: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_417
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1965/290" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1976/122" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/81" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1984/242" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1986/180" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/59"⟩, ⟨0, "DU/1975/234"⟩, ⟨0, "DU/1990/198"⟩, ⟨1, "DU/1964/93"⟩, ⟨1, "DU/1971/252"⟩, ⟨1, "DU/1982/81"⟩, ⟨1, "DU/1982/147"⟩, ⟨1, "DU/1982/210"⟩, ⟨1, "DU/1989/11"⟩, ⟨1, "DU/1990/198"⟩, ⟨1, "DU/1990/321"⟩, ⟨1, "DU/1991/464"⟩, ⟨1, "DU/1991/496"⟩, ⟨1, "DU/1993/78"⟩, ⟨1, "DU/1994/388"⟩, ⟨2, "DU/1964/296"⟩, ⟨2, "DU/1965/113"⟩, ⟨2, "DU/1975/234"⟩, ⟨2, "DU/1982/82"⟩, ⟨2, "DU/1982/210"⟩, ⟨2, "DU/1983/33"⟩, ⟨2, "DU/1985/86"⟩, ⟨2, "DU/1987/123"⟩, ⟨2, "DU/1990/198"⟩, ⟨2, "DU/1990/306"⟩, ⟨2, "DU/1990/318"⟩, ⟨2, "DU/1991/24"⟩, ⟨2, "DU/1991/92"⟩, ⟨2, "DU/1991/496"⟩, ⟨2, "DU/1993/53"⟩, ⟨7, "DU/1988/132"⟩, ⟨7, "DU/1989/154"⟩, ⟨7, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1986/180"⟩, ⟨1, "DU/1976/122"⟩, ⟨1, "DU/1984/242"⟩, ⟨1, "DU/1985/99"⟩, ⟨1, "DU/1990/464"⟩, ⟨1, "DU/1994/96"⟩, ⟨1, "DU/1994/509"⟩, ⟨2, "DU/1974/157"⟩, ⟨2, "DU/1974/231"⟩, ⟨2, "DU/1984/241"⟩, ⟨2, "DU/1988/324"⟩, ⟨2, "DU/1989/21"⟩, ⟨2, "DU/1989/175"⟩, ⟨2, "DU/1990/88"⟩, ⟨2, "DU/1990/464"⟩, ⟨2, "DU/1994/509"⟩, ⟨6, "DU/1965/290"⟩, ⟨7, "DU/1986/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_417
