import PlLaw.Ext

/-! DU/2006/1592: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1592
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1997/443" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | "DU/2024/1940" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/1998/1016"⟩, ⟨33, "DU/1981/101"⟩, ⟨36, "DU/2011/112"⟩, ⟨44, "DU/1982/214"⟩, ⟨45, "DU/2021/464"⟩, ⟨46, "DU/2021/464"⟩, ⟨47, "DU/2021/464"⟩, ⟨48, "DU/1974/141"⟩, ⟨49, "DU/1982/214"⟩, ⟨60, "DU/2018/1668"⟩, ⟨77, "DU/2004/2135"⟩, ⟨111, "DU/2016/1947"⟩, ⟨137, "DU/1998/1016"⟩, ⟨144, "DU/1998/1016"⟩, ⟨180, "DU/2018/1668"⟩, ⟨188, "DU/1984/24"⟩, ⟨274, "DU/1998/1016"⟩, ⟨301, "DU/2011/112"⟩, ⟨320, "DU/2011/112"⟩, ⟨355, "DU/1998/1016"⟩, ⟨372, "DU/2012/1529"⟩, ⟨373, "DU/1960/168"⟩, ⟨383, "DU/1960/168"⟩, ⟨387, "DU/2002/1270"⟩, ⟨408, "DU/2001/1070"⟩, ⟨422, "DU/1974/141"⟩, ⟨428, "DU/1982/214"⟩, ⟨429, "DU/2003/844"⟩, ⟨466, "DU/2006/1592"⟩, ⟨468, "DU/2008/1505"⟩, ⟨472, "DU/2009/1241"⟩, ⟨473, "DU/2024/1940"⟩, ⟨474, "DU/2024/1897"⟩, ⟨483, "DU/2019/125"⟩, ⟨485, "DU/1998/1016"⟩, ⟨486, "DU/1998/1016"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨72, "DU/2006/1217"⟩, ⟨104, "DU/2005/2104"⟩, ⟨451, "DU/1997/443"⟩, ⟨462, "DU/1997/443"⟩, ⟨483, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1592
