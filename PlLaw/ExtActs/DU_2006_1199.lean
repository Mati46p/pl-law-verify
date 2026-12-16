import PlLaw.Ext

/-! DU/2006/1199: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1199
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1934" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2025/303" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2021/255"⟩, ⟨10, "DU/2007/343"⟩, ⟨28, "DU/2015/478"⟩, ⟨43, "DU/2006/1200"⟩, ⟨44, "DU/2006/1200"⟩, ⟨44, "DU/1997/348"⟩, ⟨44, "DU/2013/21"⟩, ⟨44, "DU/2015/478"⟩, ⟨52, "DU/2015/478"⟩, ⟨57, "DU/2006/1200"⟩, ⟨58, "DU/2006/1200"⟩, ⟨58, "DU/2018/317"⟩, ⟨58, "DU/2003/789"⟩, ⟨59, "DU/2018/317"⟩, ⟨60, "DU/2003/789"⟩, ⟨60, "DU/1997/348"⟩, ⟨61, "DU/1984/268"⟩, ⟨61, "DU/1991/350"⟩, ⟨61, "DU/1992/86"⟩, ⟨63, "DU/2018/646"⟩, ⟨71, "DU/2009/11"⟩, ⟨73, "DU/2009/11"⟩, ⟨77, "DU/2013/21"⟩, ⟨84, "DU/2013/21"⟩, ⟨86, "DU/2015/478"⟩, ⟨87, "DU/2015/478"⟩, ⟨89, "DU/2015/478"⟩, ⟨90, "DU/2015/478"⟩, ⟨94, "DU/2015/478"⟩, ⟨99, "DU/2015/478"⟩, ⟨101, "DU/2015/478"⟩, ⟨102, "DU/2015/478"⟩, ⟨108, "DU/1984/268"⟩, ⟨109, "DU/2000/983"⟩, ⟨112, "DU/1960/168"⟩, ⟨116, "DU/2015/478"⟩, ⟨117, "DU/2018/646"⟩, ⟨119, "DU/2018/646"⟩, ⟨193, "DU/2018/646"⟩, ⟨194, "DU/2018/649"⟩, ⟨253, "DU/2009/11"⟩, ⟨302, "DU/2015/478"⟩, ⟨308, "DU/2015/478"⟩, ⟨322, "DU/2002/1204"⟩, ⟨378, "DU/1997/553"⟩, ⟨445, "DU/2001/25"⟩, ⟨446, "DU/1997/348"⟩, ⟨451, "DU/2015/478"⟩, ⟨459, "DU/2015/478"⟩, ⟨460, "DU/2015/478"⟩, ⟨461, "DU/2015/478"⟩, ⟨462, "DU/2015/478"⟩, ⟨463, "DU/2015/478"⟩, ⟨470, "DU/2004/880"⟩, ⟨483, "DU/2015/478"⟩, ⟨483, "DU/2001/627"⟩, ⟨486, "DU/2015/478"⟩, ⟨487, "DU/2015/478"⟩, ⟨490, "DU/1991/444"⟩, ⟨495, "DU/2015/478"⟩, ⟨503, "DU/2015/478"⟩, ⟨557, "DU/2018/646"⟩, ⟨558, "DU/2018/649"⟩, ⟨613, "DU/2018/646"⟩, ⟨614, "DU/2018/649"⟩, ⟨620, "DU/2016/542"⟩, ⟨772, "DU/1997/553"⟩, ⟨811, "DU/1997/553"⟩, ⟨813, "DU/2018/317"⟩, ⟨828, "DU/1997/553"⟩, ⟨834, "DU/1997/553"⟩, ⟨837, "DU/2015/478"⟩, ⟨942, "DU/2006/1199"⟩, ⟨944, "DU/1996/622"⟩, ⟨945, "DU/2013/21"⟩, ⟨966, "DU/2015/478"⟩, ⟨967, "DU/2011/981"⟩, ⟨974, "DU/2006/1199"⟩, ⟨974, "DU/2011/981"⟩, ⟨974, "DU/2015/478"⟩, ⟨974, "DU/2025/303"⟩, ⟨1008, "DU/2024/834"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨941, "DU/2003/1934"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1199
