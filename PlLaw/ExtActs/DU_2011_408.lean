import PlLaw.Ext

/-! DU/2011/408: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_408
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2018/646"⟩, ⟨37, "DU/1974/141"⟩, ⟨47, "DU/2005/114"⟩, ⟨52, "DU/1974/141"⟩, ⟨53, "DU/2000/306"⟩, ⟨114, "DU/2009/1240"⟩, ⟨124, "DU/2018/1668"⟩, ⟨124, "DU/2010/617"⟩, ⟨126, "DU/2009/1240"⟩, ⟨140, "DU/1994/591"⟩, ⟨153, "DU/1994/163"⟩, ⟨160, "DU/1994/83"⟩, ⟨161, "DU/1991/350"⟩, ⟨163, "DU/1974/141"⟩, ⟨173, "DU/1994/163"⟩, ⟨175, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_408
