import PlLaw.Ext

/-! DU/2015/1418: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1418
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1995/528" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2015/1418" => .obowiazujacy
  | "DU/2017/1139" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2018/108" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/305" => .obowiazujacy
  | "DU/2018/357" => .obowiazujacy
  | "DU/2018/4" => .obowiazujacy
  | "DU/2018/416" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1418"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2017/1139"⟩, ⟨2, "DU/2018/416"⟩, ⟨4, "DU/2015/1418"⟩, ⟨5, "DU/2017/1139"⟩, ⟨6, "DU/2018/416"⟩, ⟨18, "DU/1995/528"⟩, ⟨18, "DU/1999/1085"⟩, ⟨109, "DU/2018/4"⟩, ⟨109, "DU/2018/138"⟩, ⟨109, "DU/2018/305"⟩, ⟨109, "DU/2018/357"⟩, ⟨109, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨109, "DU/2018/108"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1418
