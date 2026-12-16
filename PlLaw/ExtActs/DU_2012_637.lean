import PlLaw.Ext

/-! DU/2012/637: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_637
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1118"⟩, ⟨35, "DU/1991/24"⟩, ⟨52, "DU/1994/214"⟩, ⟨53, "DU/1997/753"⟩, ⟨63, "DU/1998/887"⟩, ⟨77, "DU/2001/1070"⟩, ⟨84, "DU/2002/1673"⟩, ⟨89, "DU/2004/1252"⟩, ⟨92, "DU/2008/1507"⟩, ⟨104, "DU/2008/1656"⟩, ⟨105, "DU/2009/800"⟩, ⟨108, "DU/1991/24"⟩, ⟨120, "DU/1974/141"⟩, ⟨121, "DU/1974/141"⟩, ⟨124, "DU/1998/1118"⟩, ⟨126, "DU/2006/1658"⟩, ⟨129, "DU/1997/753"⟩, ⟨129, "DU/2002/1673"⟩, ⟨129, "DU/2004/1252"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/1985/138"⟩, ⟨85, "DU/2002/2052"⟩, ⟨88, "DU/2004/1001"⟩, ⟨129, "DU/1985/138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_637
