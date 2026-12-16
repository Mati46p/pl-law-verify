import PlLaw.Ext

/-! DU/2015/1916: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1916
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2025/340" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/1997/943"⟩, ⟨23, "DU/2003/873"⟩, ⟨26, "DU/2004/2135"⟩, ⟨38, "DU/1996/492"⟩, ⟨69, "DU/2003/873"⟩, ⟨81, "DU/1974/141"⟩, ⟨110, "DU/1982/230"⟩, ⟨113, "DU/1982/230"⟩, ⟨118, "DU/2017/599"⟩, ⟨139, "DU/1974/141"⟩, ⟨142, "DU/2001/1198"⟩, ⟨148, "DU/1997/776"⟩, ⟨155, "DU/1964/93"⟩, ⟨158, "DU/1964/93"⟩, ⟨164, "DU/1964/93"⟩, ⟨176, "DU/1960/168"⟩, ⟨220, "DU/1974/141"⟩, ⟨223, "DU/2017/599"⟩, ⟨267, "DU/2004/2135"⟩, ⟨275, "DU/2004/2135"⟩, ⟨276, "DU/2004/2135"⟩, ⟨286, "DU/2014/827"⟩, ⟨287, "DU/2014/827"⟩, ⟨293, "DU/2006/1225"⟩, ⟨295, "DU/2009/11"⟩, ⟨363, "DU/1966/151"⟩, ⟨383, "DU/1997/926"⟩, ⟨389, "DU/2017/59"⟩, ⟨403, "DU/2003/873"⟩, ⟨442, "DU/2009/1240"⟩, ⟨461, "DU/2001/1148"⟩, ⟨462, "DU/1997/555"⟩, ⟨506, "DU/2025/340"⟩, ⟨511, "DU/2025/1698"⟩, ⟨515, "DU/2004/2135"⟩, ⟨516, "DU/1982/230"⟩, ⟨517, "DU/2005/1485"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1916
