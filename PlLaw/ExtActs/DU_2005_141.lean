import PlLaw.Ext

/-! DU/2005/141: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_141
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1956/254" => .uchylony
  | "DU/1963/328" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/577" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2001/1591" => .uchylony
  | "DU/2001/476" => .obowiazujacy
  | "DU/2001/872" => .uchylony
  | "DU/2003/148" => .uchylony
  | "DU/2003/1548" => .uchylony
  | "DU/2003/1612" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1203" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2531" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/2781" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨91, "DU/1990/95"⟩, ⟨92, "DU/2003/1612"⟩, ⟨121, "DU/2004/2703"⟩, ⟨121, "DU/2004/2781"⟩, ⟨121, "DU/1991/425"⟩, ⟨135, "DU/2003/873"⟩, ⟨135, "DU/2004/593"⟩, ⟨135, "DU/2004/1203"⟩, ⟨135, "DU/2004/2135"⟩, ⟨237, "DU/1974/141"⟩, ⟨248, "DU/1998/668"⟩, ⟨248, "DU/1998/757"⟩, ⟨248, "DU/2001/476"⟩, ⟨249, "DU/2004/2703"⟩, ⟨249, "DU/2004/2781"⟩, ⟨249, "DU/1991/425"⟩, ⟨250, "DU/1993/34"⟩, ⟨255, "DU/1997/943"⟩, ⟨258, "DU/1999/999"⟩, ⟨259, "DU/2003/1612"⟩, ⟨262, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨91, "DU/2001/1591"⟩, ⟨121, "DU/2004/2572"⟩, ⟨137, "DU/2003/148"⟩, ⟨137, "DU/1998/1014"⟩, ⟨166, "DU/2001/872"⟩, ⟨166, "DU/1998/577"⟩, ⟨248, "DU/1963/328"⟩, ⟨248, "DU/1956/254"⟩, ⟨249, "DU/2004/2572"⟩, ⟨250, "DU/2004/2531"⟩, ⟨255, "DU/2003/1548"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_141
