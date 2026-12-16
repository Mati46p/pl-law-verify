import PlLaw.Ext

/-! DU/2010/963: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_963
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/680" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2017/1566"⟩, ⟨26, "DU/2017/1566"⟩, ⟨27, "DU/2009/100"⟩, ⟨29, "DU/1997/741"⟩, ⟨34, "DU/1960/168"⟩, ⟨35, "DU/1960/168"⟩, ⟨48, "DU/1994/414"⟩, ⟨50, "DU/2005/1399"⟩, ⟨54, "DU/2003/1568"⟩, ⟨59, "DU/1991/351"⟩, ⟨59, "DU/2001/627"⟩, ⟨60, "DU/1997/44"⟩, ⟨61, "DU/2004/880"⟩, ⟨62, "DU/2008/1227"⟩, ⟨63, "DU/2008/1227"⟩, ⟨84, "DU/1997/741"⟩, ⟨86, "DU/2003/717"⟩, ⟨90, "DU/1960/168"⟩, ⟨118, "DU/2008/1227"⟩, ⟨128, "DU/1994/414"⟩, ⟨129, "DU/2015/1777"⟩, ⟨131, "DU/2003/717"⟩, ⟨133, "DU/1960/168"⟩, ⟨134, "DU/1960/168"⟩, ⟨137, "DU/2008/1227"⟩, ⟨138, "DU/1994/414"⟩, ⟨140, "DU/2008/1227"⟩, ⟨145, "DU/2014/40"⟩, ⟨159, "DU/1997/741"⟩, ⟨173, "DU/1997/741"⟩, ⟨174, "DU/2014/40"⟩, ⟨189, "DU/1994/414"⟩, ⟨207, "DU/2011/981"⟩, ⟨210, "DU/1989/163"⟩, ⟨224, "DU/2022/655"⟩, ⟨230, "DU/1997/741"⟩, ⟨232, "DU/1991/444"⟩, ⟨239, "DU/1997/741"⟩, ⟨241, "DU/2002/1270"⟩, ⟨246, "DU/2008/1227"⟩, ⟨248, "DU/2008/1227"⟩, ⟨251, "DU/2025/680"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_963
