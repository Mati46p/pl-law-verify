import PlLaw.Ext

/-! DU/2001/43: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_43
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/108" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨45, "DU/1985/91"⟩, ⟨49, "DU/1985/91"⟩, ⟨120, "DU/2017/1566"⟩, ⟨145, "DU/2024/731"⟩, ⟨155, "DU/1960/168"⟩, ⟨169, "DU/2019/125"⟩, ⟨233, "DU/1984/272"⟩, ⟨273, "DU/2018/1137"⟩, ⟨297, "DU/2007/1170"⟩, ⟨305, "DU/2018/1137"⟩, ⟨352, "DU/2018/1137"⟩, ⟨352, "DU/2011/1368"⟩, ⟨537, "DU/2018/646"⟩, ⟨595, "DU/2018/646"⟩, ⟨924, "DU/1974/141"⟩, ⟨953, "DU/1974/141"⟩, ⟨1040, "DU/1982/230"⟩, ⟨1044, "DU/1997/602"⟩, ⟨1051, "DU/1960/168"⟩, ⟨1145, "DU/2018/646"⟩, ⟨1225, "DU/2010/857"⟩, ⟨1310, "DU/2011/1367"⟩, ⟨1326, "DU/2017/1566"⟩, ⟨1326, "DU/2008/1227"⟩, ⟨1514, "DU/2001/43"⟩, ⟨1525, "DU/2024/731"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1512, "DU/1950/108"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_43
