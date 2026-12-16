import PlLaw.Ext

/-! DU/1999/321: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_321
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/84" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1999/321" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/925" => .uchylony
  | "DU/2004/219" => .uchylony
  | "DU/2009/1218" => .uchylony
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2015/2008" => .uchylony
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/296" => .uchylony
  | "DU/2016/437" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/718"⟩, ⟨0, "DU/1999/321"⟩, ⟨1, "DU/2010/1228"⟩, ⟨2, "DU/2016/178"⟩, ⟨4, "DU/2010/1228"⟩, ⟨5, "DU/2016/178"⟩, ⟨111, "DU/2016/177"⟩, ⟨114, "DU/1984/24"⟩, ⟨116, "DU/2002/1679"⟩, ⟨122, "DU/2003/1692"⟩, ⟨122, "DU/2010/472"⟩, ⟨122, "DU/2010/1228"⟩, ⟨122, "DU/2016/437"⟩, ⟨122, "DU/1982/84"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/296"⟩, ⟨0, "DU/2009/1218"⟩, ⟨116, "DU/2015/2008"⟩, ⟨122, "DU/2002/925"⟩, ⟨122, "DU/2004/219"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_321
