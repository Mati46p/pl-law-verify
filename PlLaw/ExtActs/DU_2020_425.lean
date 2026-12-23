import PlLaw.Ext

/-! DU/2020/425: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_425
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2020/424" => .obowiazujacy
  | "DU/2022/1370" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2020/424"⟩, ⟨8, "DU/2013/455"⟩, ⟨11, "DU/2012/1512"⟩, ⟨12, "DU/2001/811"⟩, ⟨14, "DU/2007/1033"⟩, ⟨33, "DU/1974/141"⟩, ⟨97, "DU/2020/424"⟩, ⟨120, "DU/1960/168"⟩, ⟨224, "DU/1964/93"⟩, ⟨292, "DU/2011/1039"⟩, ⟨297, "DU/2004/76"⟩, ⟨298, "DU/2020/424"⟩, ⟨304, "DU/2004/76"⟩, ⟨316, "DU/2007/1033"⟩, ⟨317, "DU/2002/1204"⟩, ⟨317, "DU/2005/565"⟩, ⟨326, "DU/2022/1370"⟩, ⟨327, "DU/2022/1370"⟩, ⟨330, "DU/2004/76"⟩, ⟨339, "DU/2012/1512"⟩, ⟨419, "DU/2001/1148"⟩, ⟨466, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨425, "DU/2004/94"⟩, ⟨430, "DU/2004/94"⟩, ⟨431, "DU/2004/94"⟩, ⟨432, "DU/2004/94"⟩, ⟨433, "DU/2004/94"⟩, ⟨434, "DU/2004/94"⟩, ⟨436, "DU/2004/94"⟩, ⟨437, "DU/2004/94"⟩, ⟨438, "DU/2004/94"⟩, ⟨440, "DU/2004/94"⟩, ⟨441, "DU/2004/94"⟩, ⟨444, "DU/2004/94"⟩, ⟨445, "DU/2004/94"⟩, ⟨447, "DU/2004/94"⟩, ⟨448, "DU/2004/94"⟩, ⟨450, "DU/2004/94"⟩, ⟨451, "DU/2004/94"⟩, ⟨452, "DU/2004/94"⟩, ⟨453, "DU/2004/94"⟩, ⟨486, "DU/2004/94"⟩, ⟨487, "DU/2004/94"⟩, ⟨488, "DU/2004/94"⟩, ⟨489, "DU/2004/94"⟩, ⟨490, "DU/2004/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_425
