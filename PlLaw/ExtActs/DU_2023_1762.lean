import PlLaw.Ext

/-! DU/2023/1762: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1762
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/2376" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/478"⟩, ⟨24, "DU/1997/602"⟩, ⟨82, "DU/2015/478"⟩, ⟨121, "DU/2018/2073"⟩, ⟨442, "DU/1989/163"⟩, ⟨443, "DU/1994/414"⟩, ⟨446, "DU/1997/348"⟩, ⟨453, "DU/2015/478"⟩, ⟨454, "DU/2015/478"⟩, ⟨459, "DU/2015/478"⟩, ⟨460, "DU/2015/478"⟩, ⟨472, "DU/2015/478"⟩, ⟨492, "DU/1997/741"⟩, ⟨492, "DU/2015/478"⟩, ⟨493, "DU/2001/627"⟩, ⟨494, "DU/2004/2507"⟩, ⟨494, "DU/1982/210"⟩, ⟨494, "DU/2018/2073"⟩, ⟨494, "DU/2009/1240"⟩, ⟨495, "DU/2014/1200"⟩, ⟨496, "DU/2018/2073"⟩, ⟨499, "DU/2021/234"⟩, ⟨505, "DU/2021/1093"⟩, ⟨506, "DU/2021/2376"⟩, ⟨577, "DU/1982/210"⟩, ⟨633, "DU/1989/163"⟩, ⟨633, "DU/2001/627"⟩, ⟨633, "DU/2018/2073"⟩, ⟨633, "DU/2021/2376"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1762
