import PlLaw.Ext

/-! DU/2016/2103: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2103
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2004/1843" => .obowiazujacy
  | "DU/2006/1584" => .uchylony
  | "DU/2016/1070" => .obowiazujacy
  | "DU/2016/1254" => .uchylony
  | "DU/2016/1259" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1749" => .uchylony
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2062" => .uchylony
  | "DU/2016/358" => .uchylony
  | "DU/2016/437" => .obowiazujacy
  | "DU/2016/718" => .uchylony
  | "DU/2016/846" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2001/1070"⟩, ⟨12, "DU/1997/679"⟩, ⟨15, "DU/1997/753"⟩, ⟨25, "DU/2016/846"⟩, ⟨25, "DU/2016/996"⟩, ⟨25, "DU/2016/1579"⟩, ⟨25, "DU/2016/1948"⟩, ⟨25, "DU/2002/1270"⟩, ⟨27, "DU/2004/1843"⟩, ⟨41, "DU/2016/177"⟩, ⟨41, "DU/2016/1579"⟩, ⟨46, "DU/2016/178"⟩, ⟨49, "DU/2016/437"⟩, ⟨50, "DU/2016/1070"⟩, ⟨57, "DU/2016/1948"⟩, ⟨57, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/2062"⟩, ⟨12, "DU/2006/1584"⟩, ⟨15, "DU/2016/358"⟩, ⟨25, "DU/2016/718"⟩, ⟨26, "DU/2016/1254"⟩, ⟨26, "DU/2002/2052"⟩, ⟨27, "DU/2016/1259"⟩, ⟨57, "DU/2016/1749"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2103
