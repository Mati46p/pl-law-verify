import PlLaw.Ext

/-! DU/2003/2020: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2020
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1997/369" => .uchylony
  | "DU/1998/575" => .uchylony
  | "DU/1999/752" => .uchylony
  | "DU/2001/1350" => .uchylony
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1398" => .uchylony
  | "DU/2002/2019" => .obowiazujacy
  | "DU/2003/1144" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1652" => .obowiazujacy
  | "DU/2003/718" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨68, "DU/1985/49"⟩, ⟨71, "DU/2002/2019"⟩, ⟨77, "DU/2003/1144"⟩, ⟨78, "DU/2001/44"⟩, ⟨78, "DU/2001/1802"⟩, ⟨78, "DU/2002/1145"⟩, ⟨78, "DU/2002/1360"⟩, ⟨79, "DU/2002/1145"⟩, ⟨83, "DU/2002/1360"⟩, ⟨83, "DU/2003/718"⟩, ⟨83, "DU/2003/1652"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/634"⟩, ⟨68, "DU/1998/575"⟩, ⟨71, "DU/2002/1398"⟩, ⟨71, "DU/2003/1188"⟩, ⟨71, "DU/2003/1299"⟩, ⟨71, "DU/1995/446"⟩, ⟨72, "DU/1999/752"⟩, ⟨72, "DU/1997/369"⟩, ⟨77, "DU/2001/1350"⟩, ⟨83, "DU/2003/1188"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2020
