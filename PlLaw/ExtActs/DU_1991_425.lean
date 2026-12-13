import PlLaw.Ext

/-! DU/1991/425: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_425
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1956/52" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/160" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1972/114" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/253" => .uchylony
  | "DU/1987/178" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/197" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/506" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/287" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/1960/168"⟩, ⟨571, "DU/1982/19"⟩, ⟨571, "DU/1982/187"⟩, ⟨571, "DU/1982/214"⟩, ⟨571, "DU/1983/33"⟩, ⟨571, "DU/1988/132"⟩, ⟨571, "DU/1989/192"⟩, ⟨571, "DU/1990/197"⟩, ⟨571, "DU/1990/206"⟩, ⟨571, "DU/1990/423"⟩, ⟨628, "DU/1982/214"⟩, ⟨628, "DU/1984/187"⟩, ⟨628, "DU/1988/132"⟩, ⟨628, "DU/1989/178"⟩, ⟨628, "DU/1990/121"⟩, ⟨628, "DU/1991/234"⟩, ⟨628, "DU/1991/400"⟩, ⟨634, "DU/1989/154"⟩, ⟨634, "DU/1990/321"⟩, ⟨637, "DU/1989/155"⟩, ⟨637, "DU/1990/321"⟩, ⟨640, "DU/1991/287"⟩, ⟨641, "DU/1990/198"⟩, ⟨641, "DU/1990/253"⟩, ⟨670, "DU/1971/115"⟩, ⟨670, "DU/1989/192"⟩, ⟨671, "DU/1971/115"⟩, ⟨671, "DU/1975/234"⟩, ⟨671, "DU/1989/155"⟩, ⟨671, "DU/1989/192"⟩, ⟨671, "DU/1990/197"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨571, "DU/1989/24"⟩, ⟨628, "DU/1989/24"⟩, ⟨629, "DU/1987/178"⟩, ⟨629, "DU/1990/385"⟩, ⟨634, "DU/1990/297"⟩, ⟨634, "DU/1990/504"⟩, ⟨637, "DU/1990/297"⟩, ⟨637, "DU/1990/504"⟩, ⟨641, "DU/1990/506"⟩, ⟨670, "DU/1956/52"⟩, ⟨670, "DU/1961/160"⟩, ⟨671, "DU/1961/160"⟩, ⟨671, "DU/1972/114"⟩, ⟨671, "DU/1984/253"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_425
