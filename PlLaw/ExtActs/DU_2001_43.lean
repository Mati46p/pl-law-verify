import PlLaw.Ext

/-! DU/2001/43: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_43
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/108" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨18, "DU/1964/93"⟩, ⟨45, "DU/1985/91"⟩, ⟨48, "DU/1985/91"⟩, ⟨118, "DU/2017/1566"⟩, ⟨144, "DU/2024/731"⟩, ⟨154, "DU/1960/168"⟩, ⟨168, "DU/2019/125"⟩, ⟨231, "DU/1984/272"⟩, ⟨271, "DU/2018/1137"⟩, ⟨295, "DU/2007/1170"⟩, ⟨303, "DU/2018/1137"⟩, ⟨350, "DU/2018/1137"⟩, ⟨350, "DU/2011/1368"⟩, ⟨530, "DU/2018/646"⟩, ⟨588, "DU/2018/646"⟩, ⟨911, "DU/1974/141"⟩, ⟨939, "DU/1974/141"⟩, ⟨1026, "DU/1982/230"⟩, ⟨1030, "DU/1997/602"⟩, ⟨1037, "DU/1960/168"⟩, ⟨1130, "DU/2018/646"⟩, ⟨1206, "DU/2010/857"⟩, ⟨1289, "DU/2011/1367"⟩, ⟨1305, "DU/2017/1566"⟩, ⟨1305, "DU/2008/1227"⟩, ⟨1498, "DU/2001/43"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1496, "DU/1950/108"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_43
