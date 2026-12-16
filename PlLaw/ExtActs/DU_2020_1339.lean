import PlLaw.Ext

/-! DU/2020/1339: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1339
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2018/646"⟩, ⟨35, "DU/2016/542"⟩, ⟨43, "DU/1997/553"⟩, ⟨80, "DU/1997/553"⟩, ⟨88, "DU/1997/553"⟩, ⟨100, "DU/1997/553"⟩, ⟨119, "DU/1997/553"⟩, ⟨134, "DU/1997/553"⟩, ⟨151, "DU/1997/553"⟩, ⟨161, "DU/1997/553"⟩, ⟨171, "DU/2016/542"⟩, ⟨174, "DU/2016/542"⟩, ⟨187, "DU/2016/542"⟩, ⟨188, "DU/2016/542"⟩, ⟨190, "DU/2016/542"⟩, ⟨193, "DU/2016/542"⟩, ⟨200, "DU/1997/553"⟩, ⟨201, "DU/2016/542"⟩, ⟨229, "DU/2018/646"⟩, ⟨239, "DU/1991/335"⟩, ⟨240, "DU/2000/1321"⟩, ⟨241, "DU/2002/1360"⟩, ⟨244, "DU/2011/981"⟩, ⟨263, "DU/2002/1360"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1339
