import PlLaw.Ext

/-! DU/2003/2081: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2081
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1997/590" => .uchylony
  | "DU/1998/94" => .uchylony
  | "DU/2000/1127" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/123" => .uchylony
  | "DU/2001/1362" => .uchylony
  | "DU/2001/854" => .uchylony
  | "DU/2003/1112" => .uchylony
  | "DU/2003/1304" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨84, "DU/2003/1304"⟩, ⟨84, "DU/1982/19"⟩, ⟨86, "DU/1991/234"⟩, ⟨88, "DU/2002/364"⟩, ⟨88, "DU/2003/874"⟩, ⟨88, "DU/2003/1568"⟩, ⟨88, "DU/1991/493"⟩, ⟨91, "DU/1994/163"⟩, ⟨101, "DU/2000/1127"⟩, ⟨104, "DU/2001/1148"⟩, ⟨104, "DU/2003/1031"⟩, ⟨105, "DU/2003/844"⟩, ⟨110, "DU/1974/141"⟩, ⟨112, "DU/1974/141"⟩, ⟨114, "DU/1974/141"⟩, ⟨115, "DU/1974/141"⟩, ⟨116, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/94"⟩, ⟨83, "DU/2001/1362"⟩, ⟨83, "DU/1981/23"⟩, ⟨84, "DU/2003/1112"⟩, ⟨84, "DU/2003/1966"⟩, ⟨85, "DU/1990/385"⟩, ⟨86, "DU/2001/854"⟩, ⟨87, "DU/1991/408"⟩, ⟨88, "DU/2001/123"⟩, ⟨91, "DU/1996/335"⟩, ⟨100, "DU/1997/590"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2081
