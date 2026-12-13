import PlLaw.Ext

/-! DU/2020/252: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_252
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2014/1373" => .uchylony
  | "DU/2015/693" => .obowiazujacy
  | "DU/2017/38" => .obowiazujacy
  | "DU/2018/128" => .uchylony
  | "DU/2018/1924" => .uchylony
  | "DU/2018/276" => .uchylony
  | "DU/2018/690" => .uchylony
  | "DU/2018/926" => .obowiazujacy
  | "DU/2019/1168" => .uchylony
  | "DU/2019/1205" => .uchylony
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1635" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/1726" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2173" => .uchylony
  | "DU/2019/2215" => .uchylony
  | "DU/2019/2473" => .obowiazujacy
  | "DU/2019/288" => .uchylony
  | "DU/2019/289" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/752" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | "DU/2019/992" => .obowiazujacy
  | "DU/2020/174" => .uchylony
  | "DU/2020/203" => .uchylony
  | "DU/2020/53" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1118"⟩, ⟨1, "DU/1974/117"⟩, ⟨2, "DU/2004/1252"⟩, ⟨6, "DU/2019/1622"⟩, ⟨6, "DU/2019/2473"⟩, ⟨20, "DU/1991/24"⟩, ⟨21, "DU/2019/730"⟩, ⟨21, "DU/2019/1635"⟩, ⟨21, "DU/2019/1726"⟩, ⟨21, "DU/1994/36"⟩, ⟨22, "DU/2019/730"⟩, ⟨22, "DU/2019/1635"⟩, ⟨22, "DU/1994/214"⟩, ⟨23, "DU/1998/1118"⟩, ⟨24, "DU/2002/1673"⟩, ⟨25, "DU/2004/1252"⟩, ⟨26, "DU/2018/926"⟩, ⟨26, "DU/2008/1507"⟩, ⟨27, "DU/2008/1656"⟩, ⟨28, "DU/2009/800"⟩, ⟨29, "DU/2012/637"⟩, ⟨29, "DU/2017/38"⟩, ⟨30, "DU/2019/303"⟩, ⟨32, "DU/1974/117"⟩, ⟨33, "DU/1982/19"⟩, ⟨34, "DU/2019/752"⟩, ⟨34, "DU/2019/2020"⟩, ⟨34, "DU/1991/75"⟩, ⟨35, "DU/2019/752"⟩, ⟨35, "DU/1994/537"⟩, ⟨36, "DU/1996/395"⟩, ⟨37, "DU/1998/1118"⟩, ⟨38, "DU/2019/730"⟩, ⟨38, "DU/2019/752"⟩, ⟨38, "DU/2019/992"⟩, ⟨38, "DU/2015/693"⟩, ⟨52, "DU/1982/19"⟩, ⟨53, "DU/1991/75"⟩, ⟨54, "DU/1994/214"⟩, ⟨55, "DU/1994/537"⟩, ⟨56, "DU/1996/395"⟩, ⟨57, "DU/1998/1118"⟩, ⟨58, "DU/2019/1622"⟩, ⟨58, "DU/2019/1649"⟩, ⟨58, "DU/2019/2020"⟩, ⟨58, "DU/2019/2473"⟩, ⟨58, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/53"⟩, ⟨1, "DU/2020/203"⟩, ⟨2, "DU/2019/2173"⟩, ⟨20, "DU/2020/174"⟩, ⟨21, "DU/2019/289"⟩, ⟨22, "DU/2019/288"⟩, ⟨24, "DU/2019/1205"⟩, ⟨27, "DU/2018/1924"⟩, ⟨28, "DU/2018/128"⟩, ⟨33, "DU/2019/2215"⟩, ⟨34, "DU/2018/276"⟩, ⟨35, "DU/2014/1373"⟩, ⟨36, "DU/2019/1168"⟩, ⟨38, "DU/2018/690"⟩, ⟨58, "DU/2019/869"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_252
