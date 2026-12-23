import PlLaw.Ext

/-! DU/2013/983: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_983
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/992" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/291" => .uchylony
  | "DU/2009/1227" => .uchylony
  | "DU/2009/1585" => .uchylony
  | "DU/2011/235" => .obowiazujacy
  | "DU/2013/672" => .uchylony
  | "DU/2013/675" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨21, "DU/1991/24"⟩, ⟨27, "DU/2003/2255"⟩, ⟨30, "DU/2013/675"⟩, ⟨33, "DU/2004/2135"⟩, ⟨42, "DU/2011/235"⟩, ⟨45, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/1585"⟩, ⟨21, "DU/2008/291"⟩, ⟨27, "DU/2006/992"⟩, ⟨30, "DU/2013/672"⟩, ⟨30, "DU/2004/1807"⟩, ⟨33, "DU/2008/1027"⟩, ⟨45, "DU/2009/1227"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_983
