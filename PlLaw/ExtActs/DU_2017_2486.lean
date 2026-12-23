import PlLaw.Ext

/-! DU/2017/2486: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2486
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1154" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/2015/1844"⟩, ⟨36, "DU/2018/649"⟩, ⟨44, "DU/2014/827"⟩, ⟨123, "DU/2014/827"⟩, ⟨130, "DU/2005/1538"⟩, ⟨131, "DU/2017/819"⟩, ⟨132, "DU/2011/1175"⟩, ⟨179, "DU/2018/646"⟩, ⟨199, "DU/2015/1348"⟩, ⟨200, "DU/2003/535"⟩, ⟨201, "DU/1964/93"⟩, ⟨230, "DU/1964/93"⟩, ⟨234, "DU/2003/1152"⟩, ⟨234, "DU/2015/1844"⟩, ⟨399, "DU/2003/535"⟩, ⟨466, "DU/1998/1118"⟩, ⟨586, "DU/2016/996"⟩, ⟨632, "DU/1997/769"⟩, ⟨632, "DU/2018/647"⟩, ⟨857, "DU/1960/168"⟩, ⟨860, "DU/2020/2320"⟩, ⟨871, "DU/2018/646"⟩, ⟨885, "DU/1964/93"⟩, ⟨921, "DU/1994/591"⟩, ⟨968, "DU/2015/1844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1005, "DU/2003/1154"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2486
