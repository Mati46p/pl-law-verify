import PlLaw.Ext

/-! DU/1991/31: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_31
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/50" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/461" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2003/1840" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/2290" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/1757" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1994/414"⟩, ⟨13, "DU/2003/717"⟩, ⟨14, "DU/2018/646"⟩, ⟨21, "DU/2018/646"⟩, ⟨25, "DU/1994/414"⟩, ⟨27, "DU/1964/93"⟩, ⟨44, "DU/2003/1840"⟩, ⟨48, "DU/2003/721"⟩, ⟨62, "DU/2017/1529"⟩, ⟨76, "DU/1994/388"⟩, ⟨89, "DU/1997/741"⟩, ⟨97, "DU/2015/1777"⟩, ⟨117, "DU/2012/1529"⟩, ⟨117, "DU/1997/926"⟩, ⟨136, "DU/2003/789"⟩, ⟨138, "DU/2003/789"⟩, ⟨142, "DU/2003/789"⟩, ⟨144, "DU/2003/789"⟩, ⟨145, "DU/2003/789"⟩, ⟨160, "DU/2017/1566"⟩, ⟨168, "DU/2014/40"⟩, ⟨169, "DU/2000/983"⟩, ⟨172, "DU/2018/2073"⟩, ⟨172, "DU/2003/789"⟩, ⟨178, "DU/2010/619"⟩, ⟨179, "DU/1997/776"⟩, ⟨185, "DU/2003/1840"⟩, ⟨308, "DU/2021/2290"⟩, ⟨312, "DU/2005/1399"⟩, ⟨314, "DU/2005/1399"⟩, ⟨359, "DU/1997/776"⟩, ⟨403, "DU/1991/31"⟩, ⟨404, "DU/2003/789"⟩, ⟨406, "DU/2024/1757"⟩, ⟨413, "DU/1996/461"⟩, ⟨418, "DU/2024/1572"⟩, ⟨419, "DU/2024/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨402, "DU/1985/50"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_31
