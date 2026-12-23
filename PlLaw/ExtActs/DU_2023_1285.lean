import PlLaw.Ext

/-! DU/2023/1285: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1285
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1964/93"⟩, ⟨22, "DU/2014/827"⟩, ⟨97, "DU/1964/93"⟩, ⟨106, "DU/1964/93"⟩, ⟨208, "DU/2018/646"⟩, ⟨230, "DU/1997/553"⟩, ⟨231, "DU/1997/553"⟩, ⟨242, "DU/2018/646"⟩, ⟨248, "DU/1997/769"⟩, ⟨253, "DU/2001/25"⟩, ⟨260, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1285
