import PlLaw.Ext

/-! DU/2022/2640: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2640
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2010/44" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/446" => .uchylony
  | "DU/2021/2095" => .uchylony
  | "DU/2021/275" => .uchylony
  | "DU/2022/1302" => .uchylony
  | "DU/2022/1358" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1500" => .uchylony
  | "DU/2022/1523" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/187" => .uchylony
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2082" => .uchylony
  | "DU/2022/2089" => .obowiazujacy
  | "DU/2022/2180" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2277" => .uchylony
  | "DU/2022/2283" => .uchylony
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2342" => .uchylony
  | "DU/2022/2360" => .uchylony
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2587" => .uchylony
  | "DU/2022/479" => .uchylony
  | "DU/2022/660" => .uchylony
  | "DU/2022/872" => .obowiazujacy
  | "DU/2022/905" => .uchylony
  | "DU/2022/924" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1488"⟩, ⟨0, "DU/2015/1348"⟩, ⟨33, "DU/1966/151"⟩, ⟨35, "DU/2015/1348"⟩, ⟨37, "DU/1982/230"⟩, ⟨38, "DU/1992/86"⟩, ⟨39, "DU/1997/934"⟩, ⟨40, "DU/2022/2339"⟩, ⟨40, "DU/1997/939"⟩, ⟨41, "DU/2003/1152"⟩, ⟨42, "DU/2022/1488"⟩, ⟨42, "DU/2022/1933"⟩, ⟨42, "DU/2022/2185"⟩, ⟨42, "DU/2004/1546"⟩, ⟨43, "DU/2022/1488"⟩, ⟨43, "DU/2022/1933"⟩, ⟨43, "DU/2022/2185"⟩, ⟨43, "DU/2005/1538"⟩, ⟨44, "DU/2022/872"⟩, ⟨44, "DU/2022/1488"⟩, ⟨44, "DU/2022/1692"⟩, ⟨44, "DU/2022/2185"⟩, ⟨44, "DU/2022/2339"⟩, ⟨44, "DU/2006/1119"⟩, ⟨45, "DU/2022/2581"⟩, ⟨45, "DU/2007/331"⟩, ⟨46, "DU/2022/1358"⟩, ⟨46, "DU/2022/1488"⟩, ⟨46, "DU/2022/1933"⟩, ⟨46, "DU/2022/2339"⟩, ⟨46, "DU/2012/855"⟩, ⟨47, "DU/2010/44"⟩, ⟨54, "DU/2011/1175"⟩, ⟨55, "DU/2015/1844"⟩, ⟨56, "DU/2017/1089"⟩, ⟨57, "DU/2017/2486"⟩, ⟨58, "DU/2020/374"⟩, ⟨59, "DU/2022/1488"⟩, ⟨59, "DU/2022/2180"⟩, ⟨99, "DU/2022/2089"⟩, ⟨99, "DU/2017/2203"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/187"⟩, ⟨33, "DU/2022/479"⟩, ⟨38, "DU/2022/2587"⟩, ⟨39, "DU/2022/2342"⟩, ⟨40, "DU/2022/2324"⟩, ⟨41, "DU/2022/2277"⟩, ⟨42, "DU/2022/1523"⟩, ⟨43, "DU/2022/1500"⟩, ⟨44, "DU/2022/660"⟩, ⟨45, "DU/2021/275"⟩, ⟨46, "DU/2022/924"⟩, ⟨47, "DU/2020/446"⟩, ⟨54, "DU/2022/2360"⟩, ⟨55, "DU/2022/2283"⟩, ⟨56, "DU/2022/1302"⟩, ⟨57, "DU/2022/905"⟩, ⟨58, "DU/2021/2095"⟩, ⟨99, "DU/2022/2082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2640
