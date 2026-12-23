import PlLaw.Ext

/-! DU/2002/1269: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1269
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2002/1270"⟩, ⟨34, "DU/2002/1270"⟩, ⟨63, "DU/2001/1070"⟩, ⟨64, "DU/2001/1070"⟩, ⟨76, "DU/2001/1070"⟩, ⟨162, "DU/2018/5"⟩, ⟨163, "DU/1998/1125"⟩, ⟨242, "DU/2001/1070"⟩, ⟨243, "DU/2018/5"⟩, ⟨244, "DU/2002/1271"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1269
