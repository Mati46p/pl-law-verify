import PlLaw.Ext

/-! DU/2007/1379: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1379
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/2037" => .uchylony
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/2071" => .obowiazujacy
  | "DU/2025/1822" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1994/591"⟩, ⟨15, "DU/2011/981"⟩, ⟨22, "DU/2009/1240"⟩, ⟨41, "DU/1998/887"⟩, ⟨41, "DU/2020/374"⟩, ⟨43, "DU/2019/1572"⟩, ⟨44, "DU/2019/1572"⟩, ⟨45, "DU/1992/86"⟩, ⟨59, "DU/2011/981"⟩, ⟨60, "DU/1992/86"⟩, ⟨71, "DU/2019/2019"⟩, ⟨96, "DU/1992/86"⟩, ⟨98, "DU/1994/591"⟩, ⟨100, "DU/1992/86"⟩, ⟨101, "DU/1992/86"⟩, ⟨102, "DU/1994/591"⟩, ⟨104, "DU/2011/981"⟩, ⟨107, "DU/2011/981"⟩, ⟨108, "DU/2011/981"⟩, ⟨110, "DU/1974/141"⟩, ⟨112, "DU/1974/141"⟩, ⟨114, "DU/1997/741"⟩, ⟨115, "DU/2003/592"⟩, ⟨118, "DU/2011/981"⟩, ⟨137, "DU/2003/844"⟩, ⟨151, "DU/2003/844"⟩, ⟨156, "DU/1998/1118"⟩, ⟨157, "DU/1998/1118"⟩, ⟨159, "DU/2008/1656"⟩, ⟨166, "DU/2005/565"⟩, ⟨179, "DU/2005/565"⟩, ⟨185, "DU/1997/553"⟩, ⟨186, "DU/2005/565"⟩, ⟨192, "DU/2008/1656"⟩, ⟨250, "DU/2003/844"⟩, ⟨297, "DU/2003/844"⟩, ⟨365, "DU/1996/561"⟩, ⟨370, "DU/1997/741"⟩, ⟨405, "DU/2000/1037"⟩, ⟨416, "DU/2009/1240"⟩, ⟨422, "DU/2000/1037"⟩, ⟨433, "DU/2009/1240"⟩, ⟨437, "DU/2016/2259"⟩, ⟨447, "DU/2025/1822"⟩, ⟨485, "DU/2021/2071"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨349, "DU/1990/19"⟩, ⟨441, "DU/1998/1112"⟩, ⟨441, "DU/2003/2037"⟩, ⟨443, "DU/2003/2037"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1379
