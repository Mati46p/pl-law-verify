import PlLaw.Ext

/-! DU/1997/724: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_724
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1932/417" => .uchylony
  | "DU/1969/95" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/115" => .obowiazujacy
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨239, "DU/1971/114"⟩, ⟨239, "DU/1982/125"⟩, ⟨239, "DU/1983/203"⟩, ⟨239, "DU/1985/60"⟩, ⟨239, "DU/1985/100"⟩, ⟨239, "DU/1986/193"⟩, ⟨239, "DU/1988/135"⟩, ⟨239, "DU/1989/180"⟩, ⟨239, "DU/1990/422"⟩, ⟨239, "DU/1992/101"⟩, ⟨239, "DU/1994/600"⟩, ⟨239, "DU/1995/29"⟩, ⟨239, "DU/1995/310"⟩, ⟨239, "DU/1997/349"⟩, ⟨239, "DU/1997/539"⟩, ⟨239, "DU/1997/602"⟩, ⟨239, "DU/1997/661"⟩, ⟨241, "DU/1971/115"⟩, ⟨241, "DU/1997/554"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨239, "DU/1981/124"⟩, ⟨239, "DU/1983/35"⟩, ⟨239, "DU/1984/275"⟩, ⟨239, "DU/1988/324"⟩, ⟨239, "DU/1990/297"⟩, ⟨239, "DU/1990/504"⟩, ⟨239, "DU/1991/332"⟩, ⟨239, "DU/1991/408"⟩, ⟨239, "DU/1997/369"⟩, ⟨239, "DU/1997/677"⟩, ⟨241, "DU/1932/417"⟩, ⟨241, "DU/1969/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_724
