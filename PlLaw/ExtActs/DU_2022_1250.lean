import PlLaw.Ext

/-! DU/2022/1250: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1250
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1987/101" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1361" => .uchylony
  | "DU/2005/1679" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2020/1344" => .uchylony
  | "DU/2020/1893" => .uchylony
  | "DU/2020/1955" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1648" => .obowiazujacy
  | "DU/2021/1873" => .obowiazujacy
  | "DU/2021/1973" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2127" => .obowiazujacy
  | "DU/2021/2151" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/491" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2021/888" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1113" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1250" => .obowiazujacy
  | "DU/2022/457" => .uchylony
  | "DU/2022/515" => .uchylony
  | "DU/2022/699" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2022/1250"⟩, ⟨17, "DU/1995/243"⟩, ⟨18, "DU/2021/2127"⟩, ⟨18, "DU/2021/2269"⟩, ⟨18, "DU/2022/1079"⟩, ⟨18, "DU/2013/21"⟩, ⟨18, "DU/2001/627"⟩, ⟨22, "DU/1987/101"⟩, ⟨22, "DU/1987/102"⟩, ⟨22, "DU/2005/1679"⟩, ⟨22, "DU/2005/1680"⟩, ⟨23, "DU/2011/1368"⟩, ⟨25, "DU/2021/1873"⟩, ⟨25, "DU/1997/44"⟩, ⟨27, "DU/1997/44"⟩, ⟨38, "DU/2021/2151"⟩, ⟨38, "DU/2022/974"⟩, ⟨38, "DU/2009/666"⟩, ⟨38, "DU/2015/1688"⟩, ⟨45, "DU/2002/1204"⟩, ⟨64, "DU/2002/1204"⟩, ⟨89, "DU/1997/44"⟩, ⟨122, "DU/1997/44"⟩, ⟨150, "DU/2021/1648"⟩, ⟨150, "DU/2021/2151"⟩, ⟨150, "DU/1996/622"⟩, ⟨160, "DU/1996/622"⟩, ⟨184, "DU/1997/44"⟩, ⟨195, "DU/1997/44"⟩, ⟨232, "DU/1997/44"⟩, ⟨258, "DU/2001/1148"⟩, ⟨273, "DU/2021/1491"⟩, ⟨273, "DU/2021/2052"⟩, ⟨273, "DU/1960/168"⟩, ⟨275, "DU/2022/1079"⟩, ⟨275, "DU/1991/131"⟩, ⟨275, "DU/2022/1250"⟩, ⟨276, "DU/1995/243"⟩, ⟨280, "DU/2022/1250"⟩, ⟨289, "DU/2013/21"⟩, ⟨289, "DU/2022/1250"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2020/1955"⟩, ⟨18, "DU/2022/699"⟩, ⟨18, "DU/2021/1973"⟩, ⟨23, "DU/2022/515"⟩, ⟨25, "DU/2021/491"⟩, ⟨38, "DU/2022/1113"⟩, ⟨38, "DU/2020/1893"⟩, ⟨45, "DU/2020/344"⟩, ⟨150, "DU/2021/888"⟩, ⟨258, "DU/2022/1124"⟩, ⟨273, "DU/2021/735"⟩, ⟨275, "DU/2022/457"⟩, ⟨276, "DU/2020/1955"⟩, ⟨280, "DU/2002/1361"⟩, ⟨283, "DU/2002/1361"⟩, ⟨289, "DU/2022/699"⟩, ⟨305, "DU/2020/1344"⟩, ⟨305, "DU/2002/1361"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1250
