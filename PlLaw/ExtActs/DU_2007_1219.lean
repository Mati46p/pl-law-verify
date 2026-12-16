import PlLaw.Ext

/-! DU/2007/1219: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1219
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/792" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2017/1121" => .uchylony
  | "DU/2017/1372" => .uchylony
  | "DU/2018/1380" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1580" => .uchylony
  | "DU/2019/1843" => .uchylony
  | "DU/2019/2325" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/1333" => .uchylony
  | "DU/2020/1363" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1526" => .uchylony
  | "DU/2020/16" => .uchylony
  | "DU/2020/1662" => .uchylony
  | "DU/2020/256" => .uchylony
  | "DU/2020/282" => .uchylony
  | "DU/2020/283" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/322" => .obowiazujacy
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/55" => .uchylony
  | "DU/2020/65" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/782" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/284"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/1219"⟩, ⟨1, "DU/2020/284"⟩, ⟨10, "DU/2003/721"⟩, ⟨11, "DU/2020/471"⟩, ⟨11, "DU/2009/340"⟩, ⟨81, "DU/1994/414"⟩, ⟨103, "DU/1995/792"⟩, ⟨104, "DU/2000/1037"⟩, ⟨114, "DU/2020/1086"⟩, ⟨158, "DU/2020/284"⟩, ⟨158, "DU/2020/322"⟩, ⟨158, "DU/2020/471"⟩, ⟨158, "DU/2020/1378"⟩, ⟨158, "DU/2008/1227"⟩, ⟨160, "DU/2005/1399"⟩, ⟨164, "DU/2020/782"⟩, ⟨164, "DU/2020/1378"⟩, ⟨164, "DU/2003/1568"⟩, ⟨166, "DU/2019/1495"⟩, ⟨166, "DU/2020/284"⟩, ⟨166, "DU/2020/1378"⟩, ⟨166, "DU/2002/1112"⟩, ⟨171, "DU/2020/471"⟩, ⟨171, "DU/2020/1378"⟩, ⟨171, "DU/2004/880"⟩, ⟨200, "DU/1994/414"⟩, ⟨223, "DU/2020/284"⟩, ⟨223, "DU/2020/471"⟩, ⟨223, "DU/2020/782"⟩, ⟨223, "DU/1997/741"⟩, ⟨238, "DU/1997/741"⟩, ⟨247, "DU/2002/1270"⟩, ⟨252, "DU/2020/695"⟩, ⟨252, "DU/2020/1298"⟩, ⟨252, "DU/1994/414"⟩, ⟨252, "DU/1960/168"⟩, ⟨253, "DU/1960/168"⟩, ⟨256, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1372"⟩, ⟨10, "DU/2020/1363"⟩, ⟨11, "DU/2018/1380"⟩, ⟨81, "DU/2020/1333"⟩, ⟨103, "DU/2020/16"⟩, ⟨104, "DU/2020/1526"⟩, ⟨114, "DU/2019/1843"⟩, ⟨114, "DU/2004/177"⟩, ⟨158, "DU/2020/283"⟩, ⟨160, "DU/2020/1662"⟩, ⟨164, "DU/2020/282"⟩, ⟨166, "DU/2019/1580"⟩, ⟨171, "DU/2020/55"⟩, ⟨223, "DU/2020/65"⟩, ⟨231, "DU/2017/1121"⟩, ⟨231, "DU/2001/1229"⟩, ⟨247, "DU/2019/2325"⟩, ⟨252, "DU/2020/256"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1219
