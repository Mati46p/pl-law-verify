import PlLaw.Ext

/-! DU/1996/350: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_350
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1985/173" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/556" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/361" => .obowiazujacy
  | "DU/2004/1202" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2011/113" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨85, "DU/1971/114"⟩, ⟨85, "DU/2001/1148"⟩, ⟨199, "DU/1998/1118"⟩, ⟨199, "DU/1991/24"⟩, ⟨200, "DU/1994/36"⟩, ⟨200, "DU/1994/214"⟩, ⟨247, "DU/1981/101"⟩, ⟨273, "DU/2006/708"⟩, ⟨283, "DU/1974/141"⟩, ⟨299, "DU/1974/141"⟩, ⟨326, "DU/2023/1234"⟩, ⟨340, "DU/1996/350"⟩, ⟨344, "DU/1996/350"⟩, ⟨359, "DU/2011/113"⟩, ⟨360, "DU/2026/542"⟩, ⟨362, "DU/1997/555"⟩, ⟨362, "DU/1997/556"⟩, ⟨363, "DU/2002/361"⟩, ⟨364, "DU/2018/730"⟩, ⟨365, "DU/2002/1679"⟩, ⟨366, "DU/2004/1202"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨87, "DU/2001/499"⟩, ⟨336, "DU/1985/173"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_350
