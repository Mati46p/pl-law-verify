import PlLaw.Ext

/-! DU/2018/1293: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1293
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1989/104"⟩, ⟨18, "DU/1994/83"⟩, ⟨31, "DU/2014/827"⟩, ⟨31, "DU/2002/1204"⟩, ⟨228, "DU/1994/591"⟩, ⟨278, "DU/1991/493"⟩, ⟨356, "DU/1960/168"⟩, ⟨357, "DU/1964/296"⟩, ⟨414, "DU/1960/168"⟩, ⟨460, "DU/1991/493"⟩, ⟨468, "DU/1960/168"⟩, ⟨526, "DU/1964/296"⟩, ⟨535, "DU/2017/1089"⟩, ⟨539, "DU/1994/591"⟩, ⟨570, "DU/2011/1092"⟩, ⟨587, "DU/2009/1540"⟩, ⟨588, "DU/1966/151"⟩, ⟨589, "DU/1960/168"⟩, ⟨609, "DU/1964/296"⟩, ⟨617, "DU/2018/646"⟩, ⟨664, "DU/2018/646"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1293
