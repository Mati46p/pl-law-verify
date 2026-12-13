import PlLaw.Ext

/-! DU/2016/677: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_677
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1987/123" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2014/1648" => .uchylony
  | "DU/2015/1064" => .uchylony
  | "DU/2015/1096" => .uchylony
  | "DU/2015/1605" => .uchylony
  | "DU/2015/2086" => .uchylony
  | "DU/2015/2135" => .uchylony
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2016/152" => .uchylony
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1987/123"⟩, ⟨1, "DU/1995/59"⟩, ⟨2, "DU/1996/350"⟩, ⟨8, "DU/2015/2281"⟩, ⟨8, "DU/2016/195"⟩, ⟨9, "DU/2016/178"⟩, ⟨9, "DU/1998/1016"⟩, ⟨10, "DU/2000/69"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1648"⟩, ⟨0, "DU/2015/1064"⟩, ⟨1, "DU/2015/1096"⟩, ⟨2, "DU/2015/1605"⟩, ⟨8, "DU/2015/2135"⟩, ⟨8, "DU/1997/883"⟩, ⟨9, "DU/2016/152"⟩, ⟨10, "DU/2015/2086"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_677
