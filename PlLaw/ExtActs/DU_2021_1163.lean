import PlLaw.Ext

/-! DU/2021/1163: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1163
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1382" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/170" => .uchylony
  | "DU/2020/1842" => .uchylony
  | "DU/2020/1905" => .uchylony
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1132" => .uchylony
  | "DU/2021/1135" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/685" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/72" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | "DU/2021/815" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/694"⟩, ⟨0, "DU/2021/802"⟩, ⟨0, "DU/2004/535"⟩, ⟨124, "DU/1991/350"⟩, ⟨127, "DU/1992/86"⟩, ⟨130, "DU/2021/802"⟩, ⟨130, "DU/1995/702"⟩, ⟨131, "DU/1997/926"⟩, ⟨132, "DU/2020/2123"⟩, ⟨132, "DU/2020/2320"⟩, ⟨132, "DU/2021/255"⟩, ⟨132, "DU/1998/930"⟩, ⟨135, "DU/2021/802"⟩, ⟨135, "DU/2004/622"⟩, ⟨138, "DU/2018/723"⟩, ⟨139, "DU/2020/374"⟩, ⟨140, "DU/2020/2320"⟩, ⟨140, "DU/2021/72"⟩, ⟨140, "DU/2021/802"⟩, ⟨140, "DU/2021/1135"⟩, ⟨141, "DU/2021/815"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/685"⟩, ⟨124, "DU/2021/1128"⟩, ⟨127, "DU/2020/1406"⟩, ⟨130, "DU/2020/170"⟩, ⟨131, "DU/2020/1325"⟩, ⟨132, "DU/2020/1905"⟩, ⟨135, "DU/2020/1382"⟩, ⟨138, "DU/2021/1132"⟩, ⟨139, "DU/2020/1842"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1163
