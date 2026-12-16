import PlLaw.Ext

/-! DU/1991/351: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_351
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1975/106" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1692" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2024/1907"⟩, ⟨40, "DU/1998/1118"⟩, ⟨43, "DU/1991/400"⟩, ⟨44, "DU/2018/1668"⟩, ⟨45, "DU/2009/1240"⟩, ⟨46, "DU/1991/400"⟩, ⟨47, "DU/2010/618"⟩, ⟨66, "DU/1994/414"⟩, ⟨79, "DU/1994/414"⟩, ⟨80, "DU/1994/414"⟩, ⟨82, "DU/1994/414"⟩, ⟨162, "DU/1960/168"⟩, ⟨181, "DU/1991/400"⟩, ⟨183, "DU/1994/414"⟩, ⟨188, "DU/1998/1118"⟩, ⟨279, "DU/1998/1118"⟩, ⟨282, "DU/1991/400"⟩, ⟨283, "DU/2018/1668"⟩, ⟨284, "DU/2009/1240"⟩, ⟨285, "DU/1991/400"⟩, ⟨286, "DU/2010/618"⟩, ⟨344, "DU/1960/168"⟩, ⟨383, "DU/2006/1410"⟩, ⟨398, "DU/2007/590"⟩, ⟨423, "DU/2007/590"⟩, ⟨427, "DU/2013/1635"⟩, ⟨434, "DU/2013/1635"⟩, ⟨459, "DU/2024/1221"⟩, ⟨460, "DU/1989/163"⟩, ⟨570, "DU/1991/400"⟩, ⟨591, "DU/2021/2490"⟩, ⟨616, "DU/2024/1907"⟩, ⟨623, "DU/2024/1222"⟩, ⟨626, "DU/2024/1692"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨614, "DU/1975/106"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_351
