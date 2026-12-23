import PlLaw.Ext

/-! DU/2022/2581: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2581
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2014/915" => .obowiazujacy
  | "DU/2017/2070" => .uchylony
  | "DU/2019/178" => .uchylony
  | "DU/2020/287" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/275" => .uchylony
  | "DU/2022/1648" => .uchylony
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2151" => .uchylony
  | "DU/2022/2311" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2105"⟩, ⟨0, "DU/2022/2337"⟩, ⟨0, "DU/2014/827"⟩, ⟨39, "DU/2022/2311"⟩, ⟨39, "DU/1971/114"⟩, ⟨40, "DU/2022/1933"⟩, ⟨41, "DU/2002/1204"⟩, ⟨43, "DU/2007/331"⟩, ⟨48, "DU/2007/1206"⟩, ⟨60, "DU/2014/915"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/287"⟩, ⟨39, "DU/2022/2151"⟩, ⟨40, "DU/2022/1648"⟩, ⟨40, "DU/2004/1800"⟩, ⟨43, "DU/2021/275"⟩, ⟨48, "DU/2017/2070"⟩, ⟨60, "DU/2019/178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2581
