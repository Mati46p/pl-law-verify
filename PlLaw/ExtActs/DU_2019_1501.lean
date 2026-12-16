import PlLaw.Ext

/-! DU/2019/1501: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1501
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/1060" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1223"⟩, ⟨155, "DU/1966/151"⟩, ⟨160, "DU/1991/335"⟩, ⟨165, "DU/1997/602"⟩, ⟨166, "DU/1997/939"⟩, ⟨167, "DU/2001/627"⟩, ⟨189, "DU/2001/1189"⟩, ⟨190, "DU/2004/2507"⟩, ⟨191, "DU/2007/1033"⟩, ⟨195, "DU/2008/1227"⟩, ⟨196, "DU/2009/11"⟩, ⟨197, "DU/2009/1070"⟩, ⟨234, "DU/2009/1070"⟩, ⟨238, "DU/2011/1060"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1501
