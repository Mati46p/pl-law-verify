import PlLaw.Ext

/-! DU/2020/1517: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1517
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨91, "DU/2019/53"⟩, ⟨92, "DU/2018/957"⟩, ⟨126, "DU/1971/114"⟩, ⟨127, "DU/1997/553"⟩, ⟨128, "DU/2005/202"⟩, ⟨147, "DU/2005/565"⟩, ⟨150, "DU/2007/1378"⟩, ⟨151, "DU/2010/1131"⟩, ⟨152, "DU/2011/151"⟩, ⟨159, "DU/1960/168"⟩, ⟨165, "DU/2018/957"⟩, ⟨166, "DU/2019/53"⟩, ⟨167, "DU/2019/2019"⟩, ⟨201, "DU/2018/957"⟩, ⟨228, "DU/1971/114"⟩, ⟨228, "DU/2007/1378"⟩, ⟨228, "DU/2019/53"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1517
