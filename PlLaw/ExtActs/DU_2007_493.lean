import PlLaw.Ext

/-! DU/2007/493: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_493
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1897" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1792" => .uchylony
  | "DU/2019/1862" => .uchylony
  | "DU/2019/1900" => .uchylony
  | "DU/2019/2169" => .uchylony
  | "DU/2019/706" => .uchylony
  | "DU/2020/1064" => .uchylony
  | "DU/2020/1219" => .uchylony
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1337" => .obowiazujacy
  | "DU/2020/1339" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1439" => .uchylony
  | "DU/2020/154" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/2018" => .uchylony
  | "DU/2020/256" => .uchylony
  | "DU/2020/283" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/310" => .uchylony
  | "DU/2020/322" => .obowiazujacy
  | "DU/2020/425" => .obowiazujacy
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/55" => .uchylony
  | "DU/2020/680" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/729" => .uchylony
  | "DU/2020/782" => .obowiazujacy
  | "DU/2020/797" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/956" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/493"⟩, ⟨1, "DU/2020/284"⟩, ⟨2, "DU/2020/1337"⟩, ⟨4, "DU/2020/284"⟩, ⟨5, "DU/2020/1337"⟩, ⟨15, "DU/1996/622"⟩, ⟨16, "DU/2020/1378"⟩, ⟨16, "DU/2020/1565"⟩, ⟨16, "DU/2001/627"⟩, ⟨19, "DU/2020/875"⟩, ⟨19, "DU/2013/21"⟩, ⟨22, "DU/2020/284"⟩, ⟨22, "DU/2020/695"⟩, ⟨22, "DU/2020/782"⟩, ⟨22, "DU/2020/875"⟩, ⟨22, "DU/2020/1378"⟩, ⟨22, "DU/2017/1566"⟩, ⟨26, "DU/2020/322"⟩, ⟨26, "DU/2001/811"⟩, ⟨32, "DU/2008/865"⟩, ⟨33, "DU/2020/1339"⟩, ⟨33, "DU/2011/981"⟩, ⟨37, "DU/2020/284"⟩, ⟨37, "DU/2020/425"⟩, ⟨37, "DU/2013/455"⟩, ⟨40, "DU/2020/875"⟩, ⟨40, "DU/2011/1367"⟩, ⟨42, "DU/2011/1368"⟩, ⟨48, "DU/2002/558"⟩, ⟨50, "DU/2020/284"⟩, ⟨50, "DU/2020/322"⟩, ⟨50, "DU/2001/18"⟩, ⟨53, "DU/2001/627"⟩, ⟨56, "DU/2020/471"⟩, ⟨56, "DU/2020/1378"⟩, ⟨56, "DU/2004/880"⟩, ⟨66, "DU/2004/880"⟩, ⟨67, "DU/2001/627"⟩, ⟨74, "DU/2001/627"⟩, ⟨75, "DU/2001/627"⟩, ⟨77, "DU/2001/627"⟩, ⟨78, "DU/2001/627"⟩, ⟨79, "DU/2001/627"⟩, ⟨81, "DU/2020/284"⟩, ⟨81, "DU/2020/322"⟩, ⟨81, "DU/2020/471"⟩, ⟨81, "DU/2020/1378"⟩, ⟨81, "DU/2004/880"⟩, ⟨81, "DU/2008/1227"⟩, ⟨82, "DU/2020/284"⟩, ⟨82, "DU/2020/1378"⟩, ⟨82, "DU/1991/131"⟩, ⟨84, "DU/2001/627"⟩, ⟨126, "DU/2001/627"⟩, ⟨132, "DU/2001/627"⟩, ⟨139, "DU/2001/627"⟩, ⟨144, "DU/2001/627"⟩, ⟨158, "DU/2020/695"⟩, ⟨158, "DU/2020/1298"⟩, ⟨158, "DU/1960/168"⟩, ⟨170, "DU/2001/627"⟩, ⟨171, "DU/2001/627"⟩, ⟨172, "DU/2001/627"⟩, ⟨176, "DU/2001/627"⟩, ⟨192, "DU/2001/627"⟩, ⟨196, "DU/2001/627"⟩, ⟨204, "DU/2001/627"⟩, ⟨219, "DU/2001/627"⟩, ⟨236, "DU/2001/627"⟩, ⟨242, "DU/1960/168"⟩, ⟨261, "DU/1964/93"⟩, ⟨270, "DU/2020/1423"⟩, ⟨270, "DU/1997/926"⟩, ⟨280, "DU/2001/627"⟩, ⟨324, "DU/2001/627"⟩, ⟨337, "DU/2020/956"⟩, ⟨337, "DU/2020/1423"⟩, ⟨337, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1862"⟩, ⟨15, "DU/2020/1439"⟩, ⟨16, "DU/2020/1219"⟩, ⟨19, "DU/2020/797"⟩, ⟨22, "DU/2020/310"⟩, ⟨26, "DU/2019/706"⟩, ⟨32, "DU/2020/2018"⟩, ⟨33, "DU/2020/1064"⟩, ⟨37, "DU/2019/1900"⟩, ⟨40, "DU/2020/154"⟩, ⟨42, "DU/2020/680"⟩, ⟨48, "DU/2017/1897"⟩, ⟨50, "DU/2019/1792"⟩, ⟨56, "DU/2020/55"⟩, ⟨81, "DU/2020/283"⟩, ⟨82, "DU/2019/2169"⟩, ⟨82, "DU/2001/1229"⟩, ⟨158, "DU/2020/256"⟩, ⟨270, "DU/2020/1325"⟩, ⟨337, "DU/2020/729"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_493
