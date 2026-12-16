import PlLaw.Ext

/-! DU/2009/741: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_741
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2009/741" => .obowiazujacy
  | "DU/2011/1110" => .obowiazujacy
  | "DU/2011/622" => .obowiazujacy
  | "DU/2014/496" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2325" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2020/252" => .obowiazujacy
  | "DU/2020/256" => .uchylony
  | "DU/2020/53" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2009/741"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2011/622"⟩, ⟨1, "DU/2011/1110"⟩, ⟨2, "DU/2014/496"⟩, ⟨3, "DU/2019/730"⟩, ⟨5, "DU/2009/741"⟩, ⟨5, "DU/1991/350"⟩, ⟨6, "DU/2011/622"⟩, ⟨6, "DU/2011/1110"⟩, ⟨7, "DU/2014/496"⟩, ⟨8, "DU/2019/730"⟩, ⟨25, "DU/2020/252"⟩, ⟨25, "DU/1998/1118"⟩, ⟨34, "DU/1960/168"⟩, ⟨35, "DU/2002/1270"⟩, ⟨37, "DU/1960/168"⟩, ⟨45, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2000/176"⟩, ⟨25, "DU/2020/53"⟩, ⟨34, "DU/2020/256"⟩, ⟨35, "DU/2019/2325"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_741
