import PlLaw.Ext

/-! DU/2007/427: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_427
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨30, "DU/1960/168"⟩, ⟨145, "DU/2015/349"⟩, ⟨163, "DU/1960/168"⟩, ⟨168, "DU/1960/168"⟩, ⟨173, "DU/1960/168"⟩, ⟨175, "DU/1960/168"⟩, ⟨176, "DU/1960/168"⟩, ⟨180, "DU/1960/168"⟩, ⟨183, "DU/1960/168"⟩, ⟨187, "DU/2002/1270"⟩, ⟨196, "DU/1964/93"⟩, ⟨234, "DU/2008/634"⟩, ⟨255, "DU/2008/634"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_427
