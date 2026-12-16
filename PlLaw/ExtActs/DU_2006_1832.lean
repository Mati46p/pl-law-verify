import PlLaw.Ext

/-! DU/2006/1832: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1832
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1999/689" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/86" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨131, "DU/1991/464"⟩, ⟨142, "DU/1995/433"⟩, ⟨155, "DU/1999/689"⟩, ⟨158, "DU/2000/1158"⟩, ⟨166, "DU/2000/1321"⟩, ⟨171, "DU/2001/86"⟩, ⟨172, "DU/2001/627"⟩, ⟨175, "DU/2002/1360"⟩, ⟨178, "DU/2003/1153"⟩, ⟨179, "DU/2004/386"⟩, ⟨182, "DU/2004/1206"⟩, ⟨183, "DU/2004/2507"⟩, ⟨193, "DU/2005/1111"⟩, ⟨201, "DU/2006/1592"⟩, ⟨204, "DU/2004/1206"⟩, ⟨208, "DU/2004/1206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/2104"⟩, ⟨139, "DU/1994/2"⟩, ⟨145, "DU/1996/405"⟩, ⟨197, "DU/2006/1217"⟩, ⟨200, "DU/2006/1218"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1832
