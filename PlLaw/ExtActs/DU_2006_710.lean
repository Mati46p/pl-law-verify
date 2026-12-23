import PlLaw.Ext

/-! DU/2006/710: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_710
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/711" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨50, "DU/2006/709"⟩, ⟨51, "DU/2011/1203"⟩, ⟨112, "DU/1974/141"⟩, ⟨117, "DU/1974/141"⟩, ⟨118, "DU/2006/709"⟩, ⟨350, "DU/1998/887"⟩, ⟨351, "DU/2021/2333"⟩, ⟨353, "DU/1998/1118"⟩, ⟨359, "DU/1974/141"⟩, ⟨464, "DU/1960/168"⟩, ⟨545, "DU/1964/93"⟩, ⟨545, "DU/2001/733"⟩, ⟨567, "DU/1995/433"⟩, ⟨581, "DU/1997/553"⟩, ⟨588, "DU/1997/776"⟩, ⟨592, "DU/2001/733"⟩, ⟨593, "DU/1966/151"⟩, ⟨643, "DU/2021/2333"⟩, ⟨650, "DU/2021/2333"⟩, ⟨651, "DU/2021/2333"⟩, ⟨652, "DU/2021/2333"⟩, ⟨653, "DU/2021/2333"⟩, ⟨654, "DU/2021/2333"⟩, ⟨655, "DU/2021/2333"⟩, ⟨660, "DU/2021/2333"⟩, ⟨661, "DU/2021/2333"⟩, ⟨667, "DU/2021/2333"⟩, ⟨675, "DU/1994/214"⟩, ⟨780, "DU/1998/1118"⟩, ⟨783, "DU/1974/141"⟩, ⟨784, "DU/1974/141"⟩, ⟨786, "DU/1974/141"⟩, ⟨787, "DU/1974/141"⟩, ⟨788, "DU/1974/141"⟩, ⟨790, "DU/1974/141"⟩, ⟨791, "DU/1974/141"⟩, ⟨792, "DU/1974/141"⟩, ⟨799, "DU/1999/636"⟩, ⟨804, "DU/2011/235"⟩, ⟨827, "DU/1999/636"⟩, ⟨829, "DU/1999/636"⟩, ⟨834, "DU/1999/636"⟩, ⟨887, "DU/2021/2333"⟩, ⟨957, "DU/2001/1148"⟩, ⟨1007, "DU/1997/555"⟩, ⟨1143, "DU/1997/555"⟩, ⟨1166, "DU/1997/555"⟩, ⟨1188, "DU/1997/553"⟩, ⟨1189, "DU/2006/711"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_710
