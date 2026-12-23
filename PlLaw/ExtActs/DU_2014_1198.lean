import PlLaw.Ext

/-! DU/2014/1198: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1198
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/2003/2217" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨337, "DU/1982/19"⟩, ⟨343, "DU/1991/425"⟩, ⟨375, "DU/1994/163"⟩, ⟨376, "DU/1997/776"⟩, ⟨404, "DU/2003/2255"⟩, ⟨406, "DU/2006/1354"⟩, ⟨407, "DU/2007/1378"⟩, ⟨409, "DU/2010/616"⟩, ⟨410, "DU/2010/617"⟩, ⟨411, "DU/2010/618"⟩, ⟨416, "DU/2010/619"⟩, ⟨423, "DU/2011/814"⟩, ⟨432, "DU/2011/887"⟩, ⟨477, "DU/1995/439"⟩, ⟨509, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/1365"⟩, ⟨334, "DU/1967/220"⟩, ⟨377, "DU/1998/685"⟩, ⟨378, "DU/2003/595"⟩, ⟨400, "DU/2003/2217"⟩, ⟨405, "DU/2004/1800"⟩, ⟨408, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1198
