import PlLaw.Ext

/-! DU/2014/827: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_827
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1176" => .uchylony
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1370" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1854" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/1172" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨46, "DU/2024/1221"⟩, ⟨48, "DU/2017/2361"⟩, ⟨49, "DU/2011/1370"⟩, ⟨56, "DU/2001/1381"⟩, ⟨61, "DU/2018/646"⟩, ⟨69, "DU/2007/1206"⟩, ⟨101, "DU/2024/1221"⟩, ⟨123, "DU/2007/1206"⟩, ⟨133, "DU/2007/1206"⟩, ⟨175, "DU/2018/649"⟩, ⟨175, "DU/2002/1204"⟩, ⟨277, "DU/2011/715"⟩, ⟨294, "DU/1997/934"⟩, ⟨294, "DU/2004/1207"⟩, ⟨296, "DU/2023/1285"⟩, ⟨297, "DU/2011/1175"⟩, ⟨299, "DU/1964/93"⟩, ⟨350, "DU/2024/1221"⟩, ⟨354, "DU/2021/1641"⟩, ⟨436, "DU/2014/827"⟩, ⟨453, "DU/2025/1172"⟩, ⟨454, "DU/2015/1854"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨432, "DU/2000/271"⟩, ⟨433, "DU/2002/1176"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_827
