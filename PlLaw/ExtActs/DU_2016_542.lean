import PlLaw.Ext

/-! DU/2016/542: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_542
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2006/1700" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2002/1007"⟩, ⟨9, "DU/2004/881"⟩, ⟨10, "DU/2006/1700"⟩, ⟨15, "DU/2011/1367"⟩, ⟨16, "DU/2002/1112"⟩, ⟨201, "DU/2002/1204"⟩, ⟨254, "DU/2001/636"⟩, ⟨355, "DU/1974/141"⟩, ⟨365, "DU/2000/306"⟩, ⟨410, "DU/1974/141"⟩, ⟨419, "DU/1974/141"⟩, ⟨537, "DU/2018/646"⟩, ⟨538, "DU/1960/168"⟩, ⟨539, "DU/1997/926"⟩, ⟨591, "DU/1997/926"⟩, ⟨827, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_542
