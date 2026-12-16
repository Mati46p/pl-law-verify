import PlLaw.Ext

/-! DU/2019/492: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_492
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/792" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2259"⟩, ⟨85, "DU/1995/792"⟩, ⟨86, "DU/1996/561"⟩, ⟨91, "DU/2016/2259"⟩, ⟨92, "DU/2016/2259"⟩, ⟨99, "DU/1997/43"⟩, ⟨105, "DU/1997/348"⟩, ⟨106, "DU/1997/484"⟩, ⟨107, "DU/1997/679"⟩, ⟨112, "DU/1997/741"⟩, ⟨118, "DU/1997/926"⟩, ⟨119, "DU/2000/306"⟩, ⟨120, "DU/2000/948"⟩, ⟨128, "DU/2003/594"⟩, ⟨129, "DU/2011/654"⟩, ⟨130, "DU/2015/1322"⟩, ⟨135, "DU/2015/1272"⟩, ⟨144, "DU/2016/781"⟩, ⟨166, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_492
