import PlLaw.Ext

/-! DU/2003/721: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_721
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1985/60"⟩, ⟨9, "DU/2008/1227"⟩, ⟨14, "DU/1960/168"⟩, ⟨23, "DU/1994/414"⟩, ⟨26, "DU/1985/60"⟩, ⟨27, "DU/1985/60"⟩, ⟨28, "DU/1985/60"⟩, ⟨29, "DU/1985/60"⟩, ⟨30, "DU/1985/60"⟩, ⟨32, "DU/2008/1227"⟩, ⟨42, "DU/1997/44"⟩, ⟨47, "DU/2017/1566"⟩, ⟨58, "DU/1960/168"⟩, ⟨59, "DU/1960/168"⟩, ⟨80, "DU/1997/741"⟩, ⟨87, "DU/2008/1227"⟩, ⟨88, "DU/1960/168"⟩, ⟨101, "DU/1994/414"⟩, ⟨102, "DU/2015/1777"⟩, ⟨103, "DU/2008/1227"⟩, ⟨104, "DU/2014/40"⟩, ⟨162, "DU/2014/40"⟩, ⟨168, "DU/1991/444"⟩, ⟨177, "DU/1997/741"⟩, ⟨196, "DU/2017/1566"⟩, ⟨198, "DU/1964/93"⟩, ⟨201, "DU/1991/444"⟩, ⟨214, "DU/1991/444"⟩, ⟨224, "DU/1989/163"⟩, ⟨231, "DU/2022/655"⟩, ⟨255, "DU/1960/168"⟩, ⟨256, "DU/1960/168"⟩, ⟨259, "DU/2008/1227"⟩, ⟨262, "DU/1994/414"⟩, ⟨264, "DU/2001/627"⟩, ⟨264, "DU/1994/414"⟩, ⟨265, "DU/2001/627"⟩, ⟨266, "DU/2001/627"⟩, ⟨269, "DU/1994/414"⟩, ⟨272, "DU/2008/1227"⟩, ⟨272, "DU/2003/1568"⟩, ⟨272, "DU/2017/1566"⟩, ⟨272, "DU/1989/163"⟩, ⟨274, "DU/1989/163"⟩, ⟨284, "DU/2008/1227"⟩, ⟨288, "DU/1994/414"⟩, ⟨289, "DU/2017/1566"⟩, ⟨292, "DU/2019/2019"⟩, ⟨293, "DU/2019/2019"⟩, ⟨311, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_721
