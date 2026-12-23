import PlLaw.Ext

/-! DU/2001/86: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_86
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/173" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨90, "DU/2001/1371"⟩, ⟨173, "DU/2005/565"⟩, ⟨182, "DU/1960/168"⟩, ⟨183, "DU/1960/168"⟩, ⟨188, "DU/1997/724"⟩, ⟨193, "DU/2005/565"⟩, ⟨195, "DU/1960/168"⟩, ⟨196, "DU/1960/168"⟩, ⟨210, "DU/1997/724"⟩, ⟨220, "DU/2005/565"⟩, ⟨222, "DU/1960/168"⟩, ⟨223, "DU/1960/168"⟩, ⟨231, "DU/1997/724"⟩, ⟨239, "DU/2005/565"⟩, ⟨241, "DU/1960/168"⟩, ⟨242, "DU/1960/168"⟩, ⟨257, "DU/1997/724"⟩, ⟨265, "DU/2005/565"⟩, ⟨267, "DU/1960/168"⟩, ⟨268, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨312, "DU/1950/173"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_86
