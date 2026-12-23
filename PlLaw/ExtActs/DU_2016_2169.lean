import PlLaw.Ext

/-! DU/2016/2169: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2169
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2014/1026" => .uchylony
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2016/1311" => .obowiazujacy
  | "DU/2016/1842" => .uchylony
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/1943" => .uchylony
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/1985" => .obowiazujacy
  | "DU/2016/615" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1933"⟩, ⟨10, "DU/2016/1954"⟩, ⟨10, "DU/2016/1985"⟩, ⟨10, "DU/1991/425"⟩, ⟨13, "DU/2014/1198"⟩, ⟨13, "DU/2016/615"⟩, ⟨13, "DU/2016/1311"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1842"⟩, ⟨0, "DU/2005/1365"⟩, ⟨10, "DU/2016/1943"⟩, ⟨13, "DU/2014/1026"⟩, ⟨13, "DU/1998/685"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2169
