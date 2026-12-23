import PlLaw.Ext

/-! DU/2000/1321: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1321
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1987/202" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2020/1339" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2023/919" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/1960/168"⟩, ⟨32, "DU/1960/168"⟩, ⟨33, "DU/1960/168"⟩, ⟨34, "DU/1960/168"⟩, ⟨35, "DU/1960/168"⟩, ⟨58, "DU/2018/649"⟩, ⟨67, "DU/2005/565"⟩, ⟨116, "DU/2011/1367"⟩, ⟨178, "DU/1999/1063"⟩, ⟨197, "DU/1997/553"⟩, ⟨200, "DU/1998/1118"⟩, ⟨283, "DU/2015/478"⟩, ⟨284, "DU/1997/348"⟩, ⟨285, "DU/2018/317"⟩, ⟨286, "DU/2016/961"⟩, ⟨287, "DU/2018/1560"⟩, ⟨291, "DU/1991/493"⟩, ⟨292, "DU/2018/1668"⟩, ⟨341, "DU/1964/93"⟩, ⟨384, "DU/2011/1367"⟩, ⟨389, "DU/1997/602"⟩, ⟨390, "DU/1997/348"⟩, ⟨391, "DU/2018/317"⟩, ⟨392, "DU/2018/317"⟩, ⟨393, "DU/2018/317"⟩, ⟨398, "DU/2020/1339"⟩, ⟨399, "DU/2023/919"⟩, ⟨446, "DU/2000/306"⟩, ⟨475, "DU/2012/1529"⟩, ⟨475, "DU/2020/2320"⟩, ⟨543, "DU/2002/1204"⟩, ⟨564, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨553, "DU/1987/202"⟩, ⟨579, "DU/1987/202"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1321
