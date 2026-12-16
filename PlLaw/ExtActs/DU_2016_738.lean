import PlLaw.Ext

/-! DU/2016/738: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_738
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/5" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1960/168"⟩, ⟨18, "DU/2015/1274"⟩, ⟨25, "DU/1997/776"⟩, ⟨27, "DU/1991/75"⟩, ⟨29, "DU/2014/1863"⟩, ⟨54, "DU/2015/1274"⟩, ⟨210, "DU/1966/151"⟩, ⟨227, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨161, "DU/2001/1403"⟩, ⟨166, "DU/2001/1403"⟩, ⟨306, "DU/1991/5"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_738
