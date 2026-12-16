import PlLaw.Ext

/-! DU/1999/636: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_636
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/280" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2025/1083" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1998/887"⟩, ⟨11, "DU/2018/646"⟩, ⟨11, "DU/1998/887"⟩, ⟨29, "DU/2016/1948"⟩, ⟨69, "DU/1974/141"⟩, ⟨70, "DU/1974/141"⟩, ⟨80, "DU/1994/36"⟩, ⟨80, "DU/1994/214"⟩, ⟨95, "DU/1998/887"⟩, ⟨100, "DU/1994/36"⟩, ⟨109, "DU/1974/141"⟩, ⟨121, "DU/1998/887"⟩, ⟨127, "DU/1994/36"⟩, ⟨135, "DU/2016/1948"⟩, ⟨143, "DU/1998/887"⟩, ⟨147, "DU/1998/887"⟩, ⟨149, "DU/1974/141"⟩, ⟨151, "DU/1974/141"⟩, ⟨159, "DU/1974/141"⟩, ⟨161, "DU/1974/141"⟩, ⟨162, "DU/1974/141"⟩, ⟨163, "DU/1974/141"⟩, ⟨166, "DU/1974/141"⟩, ⟨167, "DU/1974/141"⟩, ⟨169, "DU/2003/2255"⟩, ⟨170, "DU/1998/887"⟩, ⟨174, "DU/1974/141"⟩, ⟨176, "DU/1998/887"⟩, ⟨183, "DU/2011/235"⟩, ⟨245, "DU/2002/1679"⟩, ⟨276, "DU/1998/887"⟩, ⟨282, "DU/2005/565"⟩, ⟨282, "DU/2020/2320"⟩, ⟨287, "DU/2011/654"⟩, ⟨288, "DU/2009/417"⟩, ⟨300, "DU/2011/657"⟩, ⟨305, "DU/2011/657"⟩, ⟨322, "DU/2009/417"⟩, ⟨354, "DU/2009/1708"⟩, ⟨358, "DU/2011/657"⟩, ⟨372, "DU/1998/887"⟩, ⟨373, "DU/1998/887"⟩, ⟨394, "DU/1998/887"⟩, ⟨397, "DU/1998/887"⟩, ⟨400, "DU/2020/2320"⟩, ⟨401, "DU/2020/2320"⟩, ⟨402, "DU/2012/1529"⟩, ⟨408, "DU/2002/1204"⟩, ⟨416, "DU/1974/141"⟩, ⟨438, "DU/1974/141"⟩, ⟨452, "DU/1960/168"⟩, ⟨453, "DU/1960/168"⟩, ⟨458, "DU/2011/657"⟩, ⟨459, "DU/2011/657"⟩, ⟨488, "DU/2016/1860"⟩, ⟨511, "DU/2011/1175"⟩, ⟨518, "DU/1998/1118"⟩, ⟨531, "DU/1974/141"⟩, ⟨534, "DU/1974/141"⟩, ⟨595, "DU/1974/141"⟩, ⟨622, "DU/2025/1083"⟩, ⟨624, "DU/2026/26"⟩, ⟨644, "DU/2026/441"⟩, ⟨657, "DU/2002/1673"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨614, "DU/1974/280"⟩, ⟨615, "DU/1975/232"⟩, ⟨617, "DU/1976/235"⟩, ⟨618, "DU/1989/156"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_636
