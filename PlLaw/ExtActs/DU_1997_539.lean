import PlLaw.Ext

/-! DU/1997/539: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_539
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1968/63" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/129" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/180" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1996/722" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨169, "DU/1971/114"⟩, ⟨169, "DU/1982/125"⟩, ⟨169, "DU/1983/203"⟩, ⟨169, "DU/1985/60"⟩, ⟨169, "DU/1985/100"⟩, ⟨169, "DU/1986/193"⟩, ⟨169, "DU/1988/135"⟩, ⟨169, "DU/1989/180"⟩, ⟨169, "DU/1990/422"⟩, ⟨169, "DU/1992/101"⟩, ⟨169, "DU/1994/600"⟩, ⟨169, "DU/1995/29"⟩, ⟨169, "DU/1995/310"⟩, ⟨169, "DU/1997/349"⟩, ⟨171, "DU/1989/155"⟩, ⟨171, "DU/1989/192"⟩, ⟨171, "DU/1990/198"⟩, ⟨171, "DU/1996/722"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨169, "DU/1981/124"⟩, ⟨169, "DU/1983/35"⟩, ⟨169, "DU/1984/275"⟩, ⟨169, "DU/1988/324"⟩, ⟨169, "DU/1990/297"⟩, ⟨169, "DU/1990/504"⟩, ⟨169, "DU/1991/332"⟩, ⟨169, "DU/1991/408"⟩, ⟨169, "DU/1997/369"⟩, ⟨171, "DU/1968/63"⟩, ⟨171, "DU/1984/129"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_539
