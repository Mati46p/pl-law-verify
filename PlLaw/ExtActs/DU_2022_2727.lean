import PlLaw.Ext

/-! DU/2022/2727: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2727
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2021/36" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨84, "DU/2005/565"⟩, ⟨175, "DU/2004/287"⟩, ⟨177, "DU/1991/27"⟩, ⟨179, "DU/1991/27"⟩, ⟨194, "DU/2021/36"⟩, ⟨207, "DU/2004/76"⟩, ⟨285, "DU/2015/349"⟩, ⟨287, "DU/2023/412"⟩, ⟨325, "DU/2012/1529"⟩, ⟨328, "DU/2004/287"⟩, ⟨331, "DU/2004/287"⟩, ⟨332, "DU/2004/287"⟩, ⟨336, "DU/2004/287"⟩, ⟨341, "DU/2004/287"⟩, ⟨383, "DU/2012/1529"⟩, ⟨456, "DU/1960/168"⟩, ⟨533, "DU/2004/287"⟩, ⟨539, "DU/2001/1148"⟩, ⟨568, "DU/2004/625"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨589, "DU/2004/872"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2727
