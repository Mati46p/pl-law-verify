import PlLaw.Ext

/-! DU/2021/2333: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2333
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2025/1017" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2018/1560"⟩, ⟨11, "DU/2025/1017"⟩, ⟨12, "DU/2018/1000"⟩, ⟨13, "DU/2007/590"⟩, ⟨20, "DU/2010/675"⟩, ⟨20, "DU/1960/168"⟩, ⟨39, "DU/1960/168"⟩, ⟨44, "DU/2018/1560"⟩, ⟨45, "DU/2018/1560"⟩, ⟨46, "DU/2018/1560"⟩, ⟨47, "DU/2018/1560"⟩, ⟨48, "DU/2018/1560"⟩, ⟨49, "DU/2018/1560"⟩, ⟨52, "DU/2018/1560"⟩, ⟨74, "DU/2016/1947"⟩, ⟨85, "DU/1997/553"⟩, ⟨106, "DU/1997/1080"⟩, ⟨145, "DU/2018/1560"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2333
