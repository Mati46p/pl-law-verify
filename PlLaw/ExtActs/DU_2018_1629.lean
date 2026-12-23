import PlLaw.Ext

/-! DU/2018/1629: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1629
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1964/93"⟩, ⟨12, "DU/1964/93"⟩, ⟨14, "DU/1995/702"⟩, ⟨32, "DU/2003/535"⟩, ⟨53, "DU/1964/59"⟩, ⟨65, "DU/1994/591"⟩, ⟨77, "DU/1995/702"⟩, ⟨95, "DU/1964/93"⟩, ⟨113, "DU/1974/141"⟩, ⟨120, "DU/1964/93"⟩, ⟨184, "DU/1964/93"⟩, ⟨217, "DU/1991/350"⟩, ⟨218, "DU/1998/930"⟩, ⟨219, "DU/2004/535"⟩, ⟨220, "DU/2006/1353"⟩, ⟨221, "DU/2009/11"⟩, ⟨222, "DU/2009/1540"⟩, ⟨223, "DU/2016/1206"⟩, ⟨224, "DU/2006/1635"⟩, ⟨258, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1629
