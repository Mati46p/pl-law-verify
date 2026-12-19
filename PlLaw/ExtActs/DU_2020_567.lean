import PlLaw.Ext

/-! DU/2020/567: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_567
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2019/447" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/49"⟩, ⟨9, "DU/1997/152"⟩, ⟨14, "DU/1960/168"⟩, ⟨17, "DU/1997/681"⟩, ⟨28, "DU/2001/1381"⟩, ⟨57, "DU/2005/1411"⟩, ⟨58, "DU/2006/1410"⟩, ⟨59, "DU/2008/1570"⟩, ⟨81, "DU/2004/2135"⟩, ⟨103, "DU/2011/654"⟩, ⟨104, "DU/2011/1039"⟩, ⟨104, "DU/2008/1570"⟩, ⟨105, "DU/2015/1994"⟩, ⟨111, "DU/1960/168"⟩, ⟨113, "DU/2017/599"⟩, ⟨119, "DU/2018/2219"⟩, ⟨120, "DU/2019/447"⟩, ⟨122, "DU/2004/2135"⟩, ⟨124, "DU/2011/654"⟩, ⟨124, "DU/1999/636"⟩, ⟨132, "DU/2004/2135"⟩, ⟨133, "DU/2004/2135"⟩, ⟨134, "DU/2004/2135"⟩, ⟨135, "DU/2004/2135"⟩, ⟨136, "DU/2011/654"⟩, ⟨146, "DU/2010/618"⟩, ⟨158, "DU/2011/654"⟩, ⟨158, "DU/1960/168"⟩, ⟨169, "DU/1974/141"⟩, ⟨175, "DU/1997/553"⟩, ⟨175, "DU/2005/114"⟩, ⟨182, "DU/2008/1570"⟩, ⟨182, "DU/2005/1411"⟩, ⟨185, "DU/2004/2135"⟩, ⟨186, "DU/2006/1410"⟩, ⟨195, "DU/1985/49"⟩, ⟨195, "DU/2006/1410"⟩, ⟨195, "DU/2011/1039"⟩, ⟨195, "DU/2018/2219"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/2001/1083"⟩, ⟨195, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_567
