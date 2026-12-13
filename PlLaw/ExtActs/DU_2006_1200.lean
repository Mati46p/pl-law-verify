import PlLaw.Ext

/-! DU/2006/1200: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1200
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2002/982" => .uchylony
  | "DU/2003/197" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2390" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/293" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2005/1110" => .obowiazujacy
  | "DU/2005/1201" => .uchylony
  | "DU/2005/1484" => .uchylony
  | "DU/2005/727" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2001/25"⟩, ⟨12, "DU/2006/1199"⟩, ⟨13, "DU/2006/1199"⟩, ⟨14, "DU/2006/1199"⟩, ⟨20, "DU/1997/602"⟩, ⟨21, "DU/1997/602"⟩, ⟨31, "DU/2006/1199"⟩, ⟨33, "DU/2006/1199"⟩, ⟨98, "DU/2004/2703"⟩, ⟨98, "DU/2005/727"⟩, ⟨135, "DU/2001/25"⟩, ⟨136, "DU/2001/25"⟩, ⟨254, "DU/1991/335"⟩, ⟨255, "DU/2004/386"⟩, ⟨255, "DU/2005/1110"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2004/1807"⟩, ⟨20, "DU/2005/908"⟩, ⟨98, "DU/2004/2390"⟩, ⟨98, "DU/2005/1484"⟩, ⟨137, "DU/2004/1807"⟩, ⟨254, "DU/2002/982"⟩, ⟨255, "DU/2003/197"⟩, ⟨255, "DU/2005/1201"⟩, ⟨255, "DU/1996/404"⟩, ⟨266, "DU/2004/293"⟩, ⟨266, "DU/2004/1808"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1200
