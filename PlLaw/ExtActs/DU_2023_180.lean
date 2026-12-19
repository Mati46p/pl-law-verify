import PlLaw.Ext

/-! DU/2023/180: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_180
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2023/180" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2018/723"⟩, ⟨15, "DU/1997/939"⟩, ⟨16, "DU/2012/855"⟩, ⟨17, "DU/2011/1175"⟩, ⟨18, "DU/2005/1538"⟩, ⟨19, "DU/1997/938"⟩, ⟨20, "DU/2018/646"⟩, ⟨21, "DU/2018/649"⟩, ⟨22, "DU/1997/926"⟩, ⟨24, "DU/2011/1175"⟩, ⟨31, "DU/2011/1175"⟩, ⟨33, "DU/2005/1538"⟩, ⟨38, "DU/2009/1240"⟩, ⟨165, "DU/2006/708"⟩, ⟨166, "DU/2016/1947"⟩, ⟨170, "DU/2017/648"⟩, ⟨175, "DU/1990/179"⟩, ⟨180, "DU/1996/491"⟩, ⟨198, "DU/2005/565"⟩, ⟨223, "DU/2016/177"⟩, ⟨224, "DU/2001/1070"⟩, ⟨260, "DU/1960/168"⟩, ⟨271, "DU/1997/926"⟩, ⟨274, "DU/1990/179"⟩, ⟨276, "DU/2023/180"⟩, ⟨278, "DU/2023/180"⟩, ⟨281, "DU/1997/939"⟩, ⟨284, "DU/2005/1538"⟩, ⟨285, "DU/2006/1119"⟩, ⟨290, "DU/2012/855"⟩, ⟨295, "DU/2011/1371"⟩, ⟨309, "DU/2016/1947"⟩, ⟨316, "DU/2023/180"⟩, ⟨317, "DU/2018/723"⟩, ⟨377, "DU/1997/926"⟩, ⟨377, "DU/2012/855"⟩, ⟨377, "DU/2016/1947"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_180
