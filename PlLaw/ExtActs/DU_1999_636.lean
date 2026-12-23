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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1998/887"⟩, ⟨11, "DU/2018/646"⟩, ⟨11, "DU/1998/887"⟩, ⟨29, "DU/2016/1948"⟩, ⟨69, "DU/1974/141"⟩, ⟨70, "DU/1974/141"⟩, ⟨80, "DU/1994/36"⟩, ⟨80, "DU/1994/214"⟩, ⟨105, "DU/1994/36"⟩, ⟨114, "DU/1974/141"⟩, ⟨133, "DU/1994/36"⟩, ⟨141, "DU/2016/1948"⟩, ⟨149, "DU/1998/887"⟩, ⟨152, "DU/1998/887"⟩, ⟨154, "DU/1974/141"⟩, ⟨156, "DU/1974/141"⟩, ⟨164, "DU/1974/141"⟩, ⟨166, "DU/1974/141"⟩, ⟨167, "DU/1974/141"⟩, ⟨168, "DU/1974/141"⟩, ⟨171, "DU/1974/141"⟩, ⟨172, "DU/1974/141"⟩, ⟨174, "DU/2003/2255"⟩, ⟨175, "DU/1998/887"⟩, ⟨179, "DU/1974/141"⟩, ⟨181, "DU/1998/887"⟩, ⟨188, "DU/2011/235"⟩, ⟨249, "DU/2002/1679"⟩, ⟨281, "DU/1998/887"⟩, ⟨287, "DU/2005/565"⟩, ⟨287, "DU/2020/2320"⟩, ⟨292, "DU/2011/654"⟩, ⟨293, "DU/2009/417"⟩, ⟨305, "DU/2011/657"⟩, ⟨310, "DU/2011/657"⟩, ⟨327, "DU/2009/417"⟩, ⟨361, "DU/2009/1708"⟩, ⟨365, "DU/2011/657"⟩, ⟨379, "DU/1998/887"⟩, ⟨380, "DU/1998/887"⟩, ⟨401, "DU/1998/887"⟩, ⟨408, "DU/2020/2320"⟩, ⟨409, "DU/2020/2320"⟩, ⟨410, "DU/2012/1529"⟩, ⟨416, "DU/2002/1204"⟩, ⟨424, "DU/1974/141"⟩, ⟨445, "DU/1974/141"⟩, ⟨458, "DU/1960/168"⟩, ⟨460, "DU/1960/168"⟩, ⟨461, "DU/1960/168"⟩, ⟨466, "DU/2011/657"⟩, ⟨467, "DU/2011/657"⟩, ⟨507, "DU/2016/1860"⟩, ⟨532, "DU/2011/1175"⟩, ⟨539, "DU/1998/1118"⟩, ⟨556, "DU/1974/141"⟩, ⟨560, "DU/1974/141"⟩, ⟨619, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨645, "DU/1974/280"⟩, ⟨646, "DU/1975/232"⟩, ⟨648, "DU/1976/235"⟩, ⟨649, "DU/1989/156"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_636
