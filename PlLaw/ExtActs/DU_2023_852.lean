import PlLaw.Ext

/-! DU/2023/852: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_852
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/689" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/2262" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2007/331"⟩, ⟨60, "DU/1997/555"⟩, ⟨94, "DU/1964/296"⟩, ⟨100, "DU/1966/151"⟩, ⟨101, "DU/2007/331"⟩, ⟨113, "DU/1997/553"⟩, ⟨114, "DU/1997/776"⟩, ⟨114, "DU/2021/255"⟩, ⟨116, "DU/1999/689"⟩, ⟨116, "DU/2019/2019"⟩, ⟨118, "DU/2013/403"⟩, ⟨119, "DU/2020/374"⟩, ⟨120, "DU/2021/2262"⟩, ⟨134, "DU/2021/255"⟩, ⟨136, "DU/1960/168"⟩, ⟨137, "DU/2021/255"⟩, ⟨148, "DU/1964/296"⟩, ⟨148, "DU/1997/776"⟩, ⟨148, "DU/2003/2255"⟩, ⟨148, "DU/2021/2262"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_852
