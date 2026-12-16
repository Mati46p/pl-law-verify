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
  | "DU/2025/1795" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨85, "DU/2005/565"⟩, ⟨175, "DU/2004/287"⟩, ⟨177, "DU/1991/27"⟩, ⟨191, "DU/2021/36"⟩, ⟨205, "DU/2004/76"⟩, ⟨282, "DU/2015/349"⟩, ⟨284, "DU/2023/412"⟩, ⟨319, "DU/2012/1529"⟩, ⟨322, "DU/2004/287"⟩, ⟨325, "DU/2004/287"⟩, ⟨326, "DU/2004/287"⟩, ⟨330, "DU/2004/287"⟩, ⟨335, "DU/2004/287"⟩, ⟨378, "DU/2012/1529"⟩, ⟨455, "DU/1960/168"⟩, ⟨530, "DU/2004/287"⟩, ⟨533, "DU/2001/1148"⟩, ⟨557, "DU/2004/625"⟩, ⟨591, "DU/2025/1795"⟩, ⟨610, "DU/2004/76"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨580, "DU/2004/872"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2727
