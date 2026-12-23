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
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2019/447" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/49"⟩, ⟨9, "DU/1997/152"⟩, ⟨17, "DU/1997/681"⟩, ⟨28, "DU/2001/1381"⟩, ⟨57, "DU/2005/1411"⟩, ⟨58, "DU/2006/1410"⟩, ⟨59, "DU/2008/1570"⟩, ⟨102, "DU/2011/654"⟩, ⟨103, "DU/2011/1039"⟩, ⟨104, "DU/2015/1994"⟩, ⟨112, "DU/2017/599"⟩, ⟨118, "DU/2018/2219"⟩, ⟨119, "DU/2019/447"⟩, ⟨122, "DU/2020/374"⟩, ⟨131, "DU/2004/2135"⟩, ⟨132, "DU/2004/2135"⟩, ⟨133, "DU/2004/2135"⟩, ⟨134, "DU/2004/2135"⟩, ⟨135, "DU/2011/654"⟩, ⟨156, "DU/2011/654"⟩, ⟨156, "DU/1960/168"⟩, ⟨167, "DU/1974/141"⟩, ⟨173, "DU/1997/553"⟩, ⟨173, "DU/2005/114"⟩, ⟨180, "DU/2008/1570"⟩, ⟨180, "DU/2005/1411"⟩, ⟨183, "DU/2004/2135"⟩, ⟨184, "DU/2006/1410"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_567
