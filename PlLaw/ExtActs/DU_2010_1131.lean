import PlLaw.Ext

/-! DU/2010/1131: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1131
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/85" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2005/565"⟩, ⟨55, "DU/2011/1092"⟩, ⟨180, "DU/2005/565"⟩, ⟨181, "DU/2023/1234"⟩, ⟨232, "DU/2023/1234"⟩, ⟨238, "DU/2010/1427"⟩, ⟨299, "DU/2005/565"⟩, ⟨337, "DU/2005/565"⟩, ⟨419, "DU/1983/173"⟩, ⟨463, "DU/2002/676"⟩, ⟨530, "DU/1983/173"⟩, ⟨546, "DU/2005/565"⟩, ⟨548, "DU/2005/565"⟩, ⟨590, "DU/2018/2215"⟩, ⟨615, "DU/2024/1221"⟩, ⟨616, "DU/2011/1175"⟩, ⟨617, "DU/1997/939"⟩, ⟨618, "DU/2012/855"⟩, ⟨619, "DU/2016/1579"⟩, ⟨620, "DU/2011/715"⟩, ⟨621, "DU/2016/1579"⟩, ⟨622, "DU/2005/1538"⟩, ⟨623, "DU/2004/1546"⟩, ⟨624, "DU/2005/565"⟩, ⟨625, "DU/2005/565"⟩, ⟨653, "DU/2005/565"⟩, ⟨667, "DU/1998/1118"⟩, ⟨677, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨687, "DU/1974/85"⟩, ⟨688, "DU/1974/85"⟩, ⟨694, "DU/1974/85"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1131
