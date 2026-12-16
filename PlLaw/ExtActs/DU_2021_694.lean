import PlLaw.Ext

/-! DU/2021/694: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_694
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/2126" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1106" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/11"⟩, ⟨71, "DU/1997/926"⟩, ⟨108, "DU/1997/602"⟩, ⟨136, "DU/1982/230"⟩, ⟨147, "DU/1997/602"⟩, ⟨150, "DU/1997/926"⟩, ⟨153, "DU/1999/930"⟩, ⟨175, "DU/2004/535"⟩, ⟨175, "DU/2019/2019"⟩, ⟨176, "DU/2004/2135"⟩, ⟨177, "DU/2006/1200"⟩, ⟨185, "DU/2006/1635"⟩, ⟨185, "DU/2009/11"⟩, ⟨186, "DU/2015/222"⟩, ⟨187, "DU/2015/1916"⟩, ⟨192, "DU/2016/1947"⟩, ⟨193, "DU/2017/708"⟩, ⟨194, "DU/2018/2126"⟩, ⟨197, "DU/2020/374"⟩, ⟨206, "DU/2020/1106"⟩, ⟨209, "DU/2021/255"⟩, ⟨276, "DU/1982/230"⟩, ⟨276, "DU/2006/1200"⟩, ⟨276, "DU/2015/1916"⟩, ⟨276, "DU/2018/2126"⟩, ⟨276, "DU/2020/1106"⟩, ⟨276, "DU/2021/255"⟩, ⟨276, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨174, "DU/2003/1966"⟩, ⟨276, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_694
