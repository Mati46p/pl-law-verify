import PlLaw.Ext

/-! DU/2021/1981: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1981
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/2529" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/195"⟩, ⟨28, "DU/2011/887"⟩, ⟨81, "DU/2011/1175"⟩, ⟨104, "DU/1964/296"⟩, ⟨105, "DU/1966/151"⟩, ⟨106, "DU/1991/350"⟩, ⟨107, "DU/1996/32"⟩, ⟨107, "DU/2018/2529"⟩, ⟨107, "DU/2019/1622"⟩, ⟨108, "DU/1997/776"⟩, ⟨109, "DU/1998/887"⟩, ⟨110, "DU/1998/1118"⟩, ⟨117, "DU/2003/2255"⟩, ⟨120, "DU/2004/593"⟩, ⟨121, "DU/2016/195"⟩, ⟨125, "DU/2004/2135"⟩, ⟨132, "DU/2007/1378"⟩, ⟨135, "DU/2009/1240"⟩, ⟨136, "DU/2011/814"⟩, ⟨139, "DU/2011/887"⟩, ⟨178, "DU/2003/844"⟩, ⟨182, "DU/1964/296"⟩, ⟨182, "DU/1996/32"⟩, ⟨182, "DU/1998/887"⟩, ⟨182, "DU/2004/593"⟩, ⟨182, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1981
