import PlLaw.Ext

/-! DU/2021/2333: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2333
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2018/1560"⟩, ⟨17, "DU/2010/675"⟩, ⟨17, "DU/1960/168"⟩, ⟨36, "DU/1960/168"⟩, ⟨41, "DU/2018/1560"⟩, ⟨42, "DU/2018/1560"⟩, ⟨43, "DU/2018/1560"⟩, ⟨44, "DU/2018/1560"⟩, ⟨45, "DU/2018/1560"⟩, ⟨46, "DU/2018/1560"⟩, ⟨49, "DU/2018/1560"⟩, ⟨66, "DU/1997/553"⟩, ⟨87, "DU/1997/1080"⟩, ⟨113, "DU/2018/1560"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2333
