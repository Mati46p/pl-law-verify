import PlLaw.Ext

/-! DU/2011/1241: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1241
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2006/1410"⟩, ⟨17, "DU/2022/2705"⟩, ⟨19, "DU/2006/1410"⟩, ⟨20, "DU/2022/2705"⟩, ⟨38, "DU/2006/1410"⟩, ⟨49, "DU/2006/1410"⟩, ⟨51, "DU/2006/1410"⟩, ⟨53, "DU/2006/1410"⟩, ⟨59, "DU/2006/1410"⟩, ⟨106, "DU/1974/141"⟩, ⟨108, "DU/1997/553"⟩, ⟨114, "DU/2021/2490"⟩, ⟨118, "DU/2021/2490"⟩, ⟨134, "DU/2023/658"⟩, ⟨135, "DU/1991/400"⟩, ⟨157, "DU/2003/873"⟩, ⟨160, "DU/2004/880"⟩, ⟨252, "DU/2006/1410"⟩, ⟨324, "DU/2001/1148"⟩, ⟨330, "DU/2006/1410"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1241
