import PlLaw.Ext

/-! DU/2021/815: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_815
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/796" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1639" => .obowiazujacy
  | "DU/2020/1643" => .uchylony
  | "DU/2020/1708" => .uchylony
  | "DU/2020/1896" => .uchylony
  | "DU/2020/1990" => .uchylony
  | "DU/2020/2059" => .uchylony
  | "DU/2020/2094" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2419" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/971" => .uchylony
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/187" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/422" => .uchylony
  | "DU/2021/432" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2021/680" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/875"⟩, ⟨0, "DU/2020/1086"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2021/187"⟩, ⟨0, "DU/2018/723"⟩, ⟨122, "DU/2021/11"⟩, ⟨122, "DU/2021/234"⟩, ⟨122, "DU/1997/741"⟩, ⟨125, "DU/2020/2320"⟩, ⟨125, "DU/2020/2419"⟩, ⟨125, "DU/2021/432"⟩, ⟨125, "DU/2021/680"⟩, ⟨125, "DU/1997/939"⟩, ⟨126, "DU/2002/1178"⟩, ⟨127, "DU/2021/680"⟩, ⟨127, "DU/2006/1119"⟩, ⟨128, "DU/2020/1639"⟩, ⟨128, "DU/2021/432"⟩, ⟨128, "DU/2012/855"⟩, ⟨129, "DU/2021/802"⟩, ⟨129, "DU/2009/1540"⟩, ⟨130, "DU/2021/464"⟩, ⟨130, "DU/2016/904"⟩, ⟨131, "DU/2021/464"⟩, ⟨131, "DU/2021/694"⟩, ⟨131, "DU/2021/802"⟩, ⟨131, "DU/2016/1947"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/971"⟩, ⟨122, "DU/2020/1990"⟩, ⟨125, "DU/2020/1896"⟩, ⟨126, "DU/2020/1708"⟩, ⟨127, "DU/2020/2059"⟩, ⟨128, "DU/2020/1643"⟩, ⟨129, "DU/2020/2094"⟩, ⟨130, "DU/2019/796"⟩, ⟨131, "DU/2021/422"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_815
