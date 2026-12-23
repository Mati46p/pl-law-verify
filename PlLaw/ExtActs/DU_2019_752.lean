import PlLaw.Ext

/-! DU/2019/752: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_752
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2010/1465" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2014/1001" => .uchylony
  | "DU/2014/1373" => .uchylony
  | "DU/2015/693" => .obowiazujacy
  | "DU/2017/2193" => .uchylony
  | "DU/2018/1270" => .uchylony
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1510" => .uchylony
  | "DU/2018/1552" => .obowiazujacy
  | "DU/2018/1990" => .uchylony
  | "DU/2018/2220" => .uchylony
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2322" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/276" => .uchylony
  | "DU/2018/690" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/39" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/577" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/75"⟩, ⟨26, "DU/2019/39"⟩, ⟨26, "DU/1974/117"⟩, ⟨29, "DU/1991/350"⟩, ⟨33, "DU/1994/537"⟩, ⟨40, "DU/2018/1552"⟩, ⟨40, "DU/2019/730"⟩, ⟨40, "DU/1996/395"⟩, ⟨44, "DU/2018/2244"⟩, ⟨44, "DU/2018/2322"⟩, ⟨44, "DU/2019/53"⟩, ⟨44, "DU/2019/60"⟩, ⟨44, "DU/2019/730"⟩, ⟨44, "DU/1997/602"⟩, ⟨45, "DU/2018/2245"⟩, ⟨45, "DU/2019/39"⟩, ⟨45, "DU/2019/730"⟩, ⟨45, "DU/1998/1118"⟩, ⟨49, "DU/2018/2354"⟩, ⟨49, "DU/2019/60"⟩, ⟨49, "DU/2019/303"⟩, ⟨49, "DU/2019/577"⟩, ⟨49, "DU/2019/730"⟩, ⟨49, "DU/2003/2255"⟩, ⟨54, "DU/2004/2135"⟩, ⟨58, "DU/2006/1824"⟩, ⟨58, "DU/2010/1465"⟩, ⟨58, "DU/2011/696"⟩, ⟨62, "DU/2019/730"⟩, ⟨62, "DU/2015/693"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/276"⟩, ⟨26, "DU/2017/2193"⟩, ⟨29, "DU/2018/1509"⟩, ⟨33, "DU/2014/1373"⟩, ⟨40, "DU/2014/1001"⟩, ⟨44, "DU/2018/1990"⟩, ⟨45, "DU/2018/1270"⟩, ⟨49, "DU/2018/2220"⟩, ⟨54, "DU/2018/1510"⟩, ⟨62, "DU/2018/690"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_752
