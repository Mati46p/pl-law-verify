import PlLaw.Ext

/-! DU/1983/207: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1983_207
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1975/228" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1369" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/2018/2215"⟩, ⟨21, "DU/2023/1843"⟩, ⟨22, "DU/1998/887"⟩, ⟨23, "DU/2018/1089"⟩, ⟨24, "DU/2023/326"⟩, ⟨25, "DU/2023/1369"⟩, ⟨31, "DU/2023/1114"⟩, ⟨49, "DU/2005/1418"⟩, ⟨82, "DU/1997/926"⟩, ⟨111, "DU/1964/93"⟩, ⟨118, "DU/2004/1546"⟩, ⟨152, "DU/2011/887"⟩, ⟨223, "DU/2011/1385"⟩, ⟨224, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨226, "DU/1975/228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1983_207
