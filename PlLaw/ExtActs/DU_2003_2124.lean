import PlLaw.Ext

/-! DU/2003/2124: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2124
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/131" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/838" => .uchylony
  | "DU/2001/1192" => .uchylony
  | "DU/2001/1300" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2002/968" => .uchylony
  | "DU/2002/982" => .uchylony
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/627"⟩, ⟨27, "DU/1966/151"⟩, ⟨32, "DU/1985/60"⟩, ⟨35, "DU/1991/335"⟩, ⟨36, "DU/1992/86"⟩, ⟨38, "DU/2002/1824"⟩, ⟨47, "DU/1997/741"⟩, ⟨52, "DU/2001/627"⟩, ⟨53, "DU/2003/594"⟩, ⟨56, "DU/2003/721"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1192"⟩, ⟨27, "DU/2002/968"⟩, ⟨32, "DU/2000/838"⟩, ⟨35, "DU/2002/982"⟩, ⟨36, "DU/2000/654"⟩, ⟨37, "DU/2000/131"⟩, ⟨37, "DU/1995/18"⟩, ⟨38, "DU/2001/1300"⟩, ⟨38, "DU/1995/420"⟩, ⟨47, "DU/2000/543"⟩, ⟨48, "DU/1997/780"⟩, ⟨51, "DU/1999/802"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2124
