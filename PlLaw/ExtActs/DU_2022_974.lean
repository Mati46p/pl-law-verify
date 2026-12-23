import PlLaw.Ext

/-! DU/2022/974: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_974
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/1997/152"⟩, ⟨31, "DU/2011/654"⟩, ⟨34, "DU/2011/654"⟩, ⟨53, "DU/2001/1381"⟩, ⟨91, "DU/2002/1204"⟩, ⟨97, "DU/2024/1221"⟩, ⟨109, "DU/2001/1198"⟩, ⟨112, "DU/2001/1198"⟩, ⟨132, "DU/2018/649"⟩, ⟨150, "DU/2014/827"⟩, ⟨168, "DU/2010/1131"⟩, ⟨175, "DU/2004/2702"⟩, ⟨179, "DU/2010/1131"⟩, ⟨179, "DU/2005/565"⟩, ⟨213, "DU/2010/1131"⟩, ⟨242, "DU/2009/419"⟩, ⟨249, "DU/1997/152"⟩, ⟨257, "DU/1997/152"⟩, ⟨286, "DU/1960/168"⟩, ⟨295, "DU/2001/1381"⟩, ⟨303, "DU/1997/152"⟩, ⟨311, "DU/1997/152"⟩, ⟨336, "DU/1960/168"⟩, ⟨342, "DU/2001/1381"⟩, ⟨417, "DU/2005/1411"⟩, ⟨420, "DU/2001/1381"⟩, ⟨485, "DU/1997/926"⟩, ⟨511, "DU/1960/168"⟩, ⟨512, "DU/2018/646"⟩, ⟨537, "DU/1997/926"⟩, ⟨538, "DU/2018/646"⟩, ⟨639, "DU/2002/1204"⟩, ⟨640, "DU/2002/1204"⟩, ⟨753, "DU/1983/173"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨105, "DU/1997/117"⟩, ⟨106, "DU/1997/117"⟩, ⟨107, "DU/1997/117"⟩, ⟨778, "DU/2010/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_974
